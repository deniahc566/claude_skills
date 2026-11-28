import datetime as dt
import unittest

from han import ngay_lam_viec_sau


class TestHan(unittest.TestCase):
    def test_trong_tuan(self):
        self.assertEqual(ngay_lam_viec_sau(dt.date(2026, 11, 23), 2), dt.date(2026, 11, 25))


if __name__ == "__main__":
    unittest.main()
