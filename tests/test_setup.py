"""Portable compiler extraction and explicit runner selection."""

import importlib.util
import os
from pathlib import Path
import sys
import tempfile
from types import SimpleNamespace
import unittest
from unittest.mock import patch

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'setup'))
from delphi import inputs

spec = importlib.util.spec_from_file_location('project_setup', ROOT / 'setup/setup.py')
setup = importlib.util.module_from_spec(spec)
spec.loader.exec_module(setup)


class CompilerSetup(unittest.TestCase):
    def test_enterprise_extraction_resolves_media_directory_case(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            stock = root / 'delphi7'

            def extract(command):
                output = Path(next(arg[2:] for arg in command if arg.startswith('-o')))
                media = output / 'INSTALL/Program Files/BORLAND/Delphi7'
                for name in ('DCC32.EXE', 'DCC70.DLL', 'rlink32.dll', 'borlndmm.dll'):
                    path = media / 'BIN' / name
                    path.parent.mkdir(parents=True, exist_ok=True)
                    path.write_bytes(b'compiler')
                path = media / 'LIB/System.dcu'
                path.parent.mkdir(parents=True)
                path.write_bytes(b'library')
                path = media / 'SOURCE/Rtl/SYS/System.pas'
                path.parent.mkdir(parents=True)
                path.write_text('unit System;')
                return SimpleNamespace(returncode=2)

            with (patch.object(inputs, 'STOCK', stock),
                  patch.object(inputs, 'sevenzip', return_value='7z'),
                  patch.object(inputs, 'digest', return_value=inputs.ENTERPRISE_HASH),
                  patch.object(inputs.subprocess, 'run', side_effect=extract)):
                self.assertEqual(inputs.enterprise(root / 'existing.iso'), stock)
                self.assertEqual(inputs.case_path(stock, 'source', 'rtl', 'sys', 'system.pas').read_text(),
                                 'unit System;')
                self.assertTrue((stock / 'lib/System.dcu').is_file())

    def test_explicit_wine_overrides_configured_wibo(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            (root / 'project.toml').write_text('[compiler]\nwibo="wibo"\nwine="wine"\n')
            args = SimpleNamespace(wibo=None, wine='/runner/wine', bottle=None)
            with (patch.object(inputs, 'ROOT', root),
                  patch.object(setup.shutil, 'which', side_effect=lambda value: value),
                  patch.dict(os.environ, {'WIBO': '/runner/wibo'}, clear=True)):
                self.assertEqual(setup.runner(args), ['/runner/wine'])
                self.assertEqual(os.environ['WINEPREFIX'], str(root / '.local/wineprefix'))
                self.assertIn('mspatcha=n', os.environ['WINEDLLOVERRIDES'])


if __name__ == '__main__':
    unittest.main()
