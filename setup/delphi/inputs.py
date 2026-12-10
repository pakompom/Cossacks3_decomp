"""Extract the original compiler media used by the Windows build."""

import hashlib
from pathlib import Path
import shutil
import subprocess
import tempfile
import urllib.request

ROOT = Path(__file__).resolve().parents[2]
LOCAL = ROOT / '.local'
STOCK = LOCAL / 'toolchains/delphi7'
PROFESSIONAL = LOCAL / 'toolchains/delphi7-pro'
ENTERPRISE_URL = 'https://altd.embarcadero.com/download/delphi/d7/english/ent/delphi_7_ent_en.iso'
PROFESSIONAL_URL = 'https://altd.embarcadero.com/download/delphi/d7/english/pro/delphi_7_pro_en.ISO'
ENTERPRISE_HASH = '254761da80ebfc87db24b07427a9fdae599252859514e9597cb1c59faea29562'
PROFESSIONAL_HASH = '056621a90c37337bcd1385cd6c1e6bb53af32928690f6657e5661df4d7945f82'


def sevenzip():
    for name in ('7zz', '7z'):
        if executable := shutil.which(name):
            return executable
    raise RuntimeError('7-Zip missing; see docs/development.md#setup')


def download(url, path, expected=None):
    path.parent.mkdir(parents=True, exist_ok=True)
    if path.is_file():
        if expected is None or digest(path) == expected:
            return path
    temporary = path.with_suffix(path.suffix + '.partial')
    print(f'Downloading {path.name}', flush=True)
    request = urllib.request.Request(url, headers={'User-Agent': 'Cossacks3-decomp-setup/1'})
    with urllib.request.urlopen(request, timeout=60) as source, temporary.open('wb') as output:
        shutil.copyfileobj(source, output)
    if expected is not None and digest(temporary) != expected:
        raise RuntimeError(f'Input checksum failed for {path.name}')
    temporary.replace(path)
    return path


def digest(path):
    with path.open('rb') as stream:
        return hashlib.file_digest(stream, 'sha256').hexdigest()


def case_path(root, *parts):
    for part in parts:
        candidates = [path for path in root.iterdir() if path.name.lower() == part.lower()]
        if len(candidates) != 1:
            raise RuntimeError(f'Expected one {part} in {root}')
        root = candidates[0]
    return root


def compiler_present(root, expected, names):
    return (all((root / 'bin' / name).is_file() for name in names)
            and digest(root / 'bin/DCC32.EXE') == expected)


def enterprise(iso=None):
    names = ('DCC32.EXE', 'DCC70.DLL', 'rlink32.dll', 'borlndmm.dll')
    if (compiler_present(STOCK, ENTERPRISE_HASH, names)
            and (STOCK / 'lib/System.dcu').is_file()
            and (STOCK / 'source').is_dir()):
        return STOCK
    if iso is None:
        iso = download(ENTERPRISE_URL, LOCAL / 'downloads/delphi_7_ent_en.iso',
                       '6c7c2b2fd7d6832dae84600c1d1fc63fee8992b015a47d3d08fc3d8165454ce0')
    STOCK.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=STOCK) as temporary:
        extracted = Path(temporary)
        prefix = 'Install/program files/Borland/Delphi7/'
        selected = ['Bin/' + name for name in names] + ['Lib/*', 'Source/*']
        result = subprocess.run([sevenzip(), 'x', '-y', '-ssc-', '-bso0', '-bsp0', str(iso),
                                 '-o' + str(extracted), *[prefix + name for name in selected]])
        # The original ISO has malformed big-endian headers. Validate the
        # extracted files when 7-Zip reports that known header error.
        if result.returncode not in (0, 1, 2):
            raise RuntimeError(f'7-Zip extraction failed: {result.returncode}')
        for name in ('Bin', 'Lib', 'Source'):
            origin = case_path(extracted, *prefix.strip('/').split('/'), name)
            shutil.copytree(origin, STOCK / name.lower(), dirs_exist_ok=True)
    if not compiler_present(STOCK, ENTERPRISE_HASH, names):
        raise RuntimeError('Expected Delphi 7 Enterprise 7.0.4.453')
    case_path(STOCK, 'source', 'rtl', 'sys', 'System.pas')
    return STOCK


def professional(iso=None):
    names = ('DCC32.EXE', 'DCC70.DLL', 'rlink32.dll', 'borlndmm.dll', 'lnkdfm70.dll')
    if not compiler_present(PROFESSIONAL, PROFESSIONAL_HASH, names):
        if iso is None:
            iso = download(PROFESSIONAL_URL, LOCAL / 'downloads/delphi_7_pro_en.ISO')
        PROFESSIONAL.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(dir=PROFESSIONAL) as temporary:
            extracted = Path(temporary)
            paths = ['Install/program files/Borland/Delphi7/Bin/' + name for name in names]
            result = subprocess.run([sevenzip(), 'e', '-y', '-ssc-', '-bso0', '-bsp0',
                                     '-o' + str(extracted), str(iso), *paths])
            if result.returncode not in (0, 1, 2):
                raise RuntimeError(f'7-Zip extraction failed: {result.returncode}')
            if digest(extracted / names[0]) != PROFESSIONAL_HASH:
                raise RuntimeError('Expected Delphi 7 Professional 7.0.4.453')
            binaries = PROFESSIONAL / 'bin'
            binaries.mkdir(exist_ok=True)
            for name in names:
                shutil.copy2(case_path(extracted, name), binaries / name)
    return PROFESSIONAL / 'bin/DCC32.EXE'
