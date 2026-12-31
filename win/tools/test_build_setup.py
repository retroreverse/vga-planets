#!/usr/bin/env python3
"""Regression checks for the relocated WinPlan build and ToolTips design file."""
from pathlib import Path
import struct
import subprocess
import unittest

ROOT = Path(__file__).resolve().parents[1]


class BuildSetupTest(unittest.TestCase):
    def test_env_uses_current_project(self):
        result = subprocess.run(
            ['bash', '-c', 'source tools/env.sh; printf "%s\\n%s\\n" "$P" "$WINEPREFIX"'],
            cwd=ROOT, check=True, capture_output=True, text=True)
        project, prefix = result.stdout.splitlines()[-2:]
        self.assertEqual(project, str(ROOT))
        self.assertEqual(prefix, str(ROOT / 'build/wine'))

    def test_license_matches_original_vbx_words(self):
        image = (ROOT / 'src/vbx/TIPS1.VBX').read_bytes()
        ne = struct.unpack_from('<I', image, 0x3c)[0]
        self.assertEqual(image[ne:ne + 2], b'NE')
        shift = struct.unpack_from('<H', image, ne + 0x32)[0]
        segment_table = struct.unpack_from('<H', image, ne + 0x22)[0]
        code_sector, code_length = struct.unpack_from('<HH', image, ne + segment_table)
        data_sector = struct.unpack_from('<H', image, ne + segment_table + 8)[0]
        code = image[code_sector << shift:(code_sector << shift) + code_length]
        data = image[data_sector << shift:]
        license_offset = data.index(b'TIPS.LIC\0')
        self.assertIn(b'\x68' + struct.pack('<H', license_offset), code)
        first = code.index(b'\x81\x7e\xfc') + 3
        second = code.index(b'\x81\x7e\xfe', first) + 3
        expected = code[first:first + 2] + code[second:second + 2]
        for path in (ROOT / 'src/vbx/TIPS.LIC', ROOT / 'toolchain/TIPS.LIC'):
            with self.subTest(path=path):
                self.assertEqual(path.read_bytes(), expected)


if __name__ == '__main__':
    unittest.main()
