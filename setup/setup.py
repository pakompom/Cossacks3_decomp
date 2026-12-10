#!/usr/bin/env python3
"""Prepare the matching Delphi compiler and shared reconstruction CLI."""

import argparse
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tomllib

from delphi import inputs

PEFILE_URL = 'https://files.pythonhosted.org/packages/54/16/12b82f791c7f50ddec566873d5bdd245baa1491bac11d15ffb98aecc8f8b/pefile-2024.8.26-py3-none-any.whl'
PEFILE_HASH = '76f8b485dcd3b1bb8166f1128d395fa3d87af26360c2358fb75b80019b957c6f'


def runner(args):
    config = tomllib.loads((inputs.ROOT / 'project.toml').read_text())['compiler']
    wibo = args.wibo or os.environ.get('WIBO') or config.get('wibo')
    wine = args.wine or os.environ.get('WINE') or config.get('wine', 'wine')
    if args.wine:
        wibo = None
    command = shutil.which(str(Path(wibo or wine).expanduser()))
    if command is None:
        raise RuntimeError(f'Compiler runner missing: {wibo or wine}')
    if wibo:
        return [command]
    os.environ.setdefault('WINEDEBUG', '-all')
    os.environ['WINEDLLOVERRIDES'] = 'mspatcha=n;mscoree,mshtml='
    bottle = args.bottle or config.get('bottle')
    if bottle:
        return [command, '--bottle', bottle]
    prefix = Path(config.get('prefix', '.local/wineprefix')).expanduser()
    if not prefix.is_absolute():
        prefix = inputs.ROOT / prefix
    os.environ['WINEPREFIX'] = str(prefix)
    return [command]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    hosts = parser.add_mutually_exclusive_group()
    hosts.add_argument('--wibo', help='wibo executable, also selected by WIBO')
    hosts.add_argument('--wine', help='Wine or CrossOver executable, also selected by WINE')
    parser.add_argument('--bottle', help='CrossOver bottle for compiler preparation')
    parser.add_argument('--enterprise-iso', type=Path, help='Existing Delphi 7 Enterprise English ISO')
    parser.add_argument('--professional-iso', type=Path, help='Existing Delphi 7 Professional English ISO')
    args = parser.parse_args()
    toolchain = Path(os.environ.get('PASMATCH_HOME', inputs.ROOT / 'pasmatch')).expanduser().resolve()
    if not (toolchain / 'Cargo.toml').is_file():
        parser.error('Initialize the toolchain submodule or set PASMATCH_HOME to its checkout')
    for command in ('cargo', 'clang', 'patch'):
        if not shutil.which(command):
            parser.error(f'{command} missing; see docs/development.md#setup')
    inputs.sevenzip()
    host = runner(args)
    inputs.LOCAL.mkdir(exist_ok=True)
    python = inputs.LOCAL / 'python/bin/python3'
    if Path(sys.prefix).resolve() != python.parent.parent.resolve():
        if not python.exists():
            subprocess.run([sys.executable, '-m', 'venv', python.parent.parent], check=True)
        wheel = inputs.download(PEFILE_URL, inputs.LOCAL / 'downloads/pefile-2024.8.26-py3-none-any.whl', PEFILE_HASH)
        subprocess.run([python, '-m', 'pip', 'install', '--disable-pip-version-check', '--no-cache-dir',
                        '--no-index', '--no-deps', wheel], check=True)
        os.execv(str(python), [str(python), str(Path(__file__)), *sys.argv[1:]])
    from delphi.prepare import prepare
    prepare(host, args.enterprise_iso.resolve() if args.enterprise_iso else None,
            args.professional_iso.resolve() if args.professional_iso else None)
    subprocess.run(['cargo', 'build', '--manifest-path', toolchain / 'Cargo.toml',
                    '--locked', '--release', '--bin', 'pasmatch'], check=True)
    print('Toolchain ready. Run ./pasmatch/pasmatch verify', flush=True)


if __name__ == '__main__':
    try:
        main()
    except (OSError, RuntimeError, subprocess.CalledProcessError) as error:
        sys.exit(f'Setup failed: {error}')
