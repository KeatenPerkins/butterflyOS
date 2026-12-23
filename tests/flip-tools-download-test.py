# SPDX-License-Identifier: GPL-2.0-or-later
import hashlib
import io
from pathlib import Path
import runpy
import tempfile
import unittest
from unittest.mock import patch
from urllib.error import HTTPError, URLError

tools = runpy.run_path(str(Path(__file__).resolve().parents[1] /
    'projects/ROCKNIX/packages/misc/butterflyos-apps/sources/btools.py'))
URL = 'https://example.org/tool'
DIGEST = hashlib.sha256(b'abc').hexdigest()


class Downloads(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.target = Path(temp.name) / 'archive'
        self.manager = tools['Manager'](temp.name, {'id': 'miyoo-flip', 'api': 1}, 'unused')
        opener = patch('urllib.request.build_opener')
        self.request = opener.start().return_value.open
        self.addCleanup(opener.stop)
        sleep = patch('time.sleep')
        self.sleep = sleep.start()
        self.addCleanup(sleep.stop)

    def fetch(self):
        return self.manager.fetch(URL, self.target, 3, DIGEST)

    def test_roaming(self):
        self.request.side_effect = [URLError('offline'), io.BytesIO(b'a'),
                                    TimeoutError(), io.BytesIO(b'abc')]
        self.assertEqual(self.fetch(), 3)
        self.assertEqual(self.target.read_bytes(), b'abc')
        self.assertEqual(self.sleep.call_count, 3)

    def test_offline(self):
        self.request.side_effect = URLError('offline')
        with self.assertRaisesRegex(tools['AppError'], 'Wi-Fi'):
            self.fetch()
        self.assertEqual(self.request.call_count, 4)
        self.assertFalse(self.target.exists())

    def test_checksum(self):
        self.request.return_value = io.BytesIO(b'xyz')
        with self.assertRaisesRegex(tools['AppError'], 'checksum'):
            self.fetch()
        self.assertFalse(self.sleep.called)
        self.assertFalse(self.target.exists())

    def test_permanent(self):
        self.request.side_effect = HTTPError(URL, 404, 'missing', {}, io.BytesIO())
        with self.assertRaises(HTTPError):
            self.fetch()
        self.assertFalse(self.sleep.called)

    def test_offers(self):
        self.assertFalse(self.manager.offered('drawing'))
        self.assertFalse(self.manager.offered('pokedaisy'))
        self.assertTrue(self.manager.offered('blink'))


if __name__ == '__main__':
    unittest.main()
