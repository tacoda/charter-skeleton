import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "src"))
from payout import split_cents  # noqa: E402


class SplitCentsTest(unittest.TestCase):
    def test_parts_sum_to_total(self):
        self.assertEqual(sum(split_cents(1000, 3)), 1000)

    def test_remainder_goes_to_first_part(self):
        self.assertEqual(split_cents(1000, 3), [334, 333, 333])

    def test_zero_parts_refused(self):
        with self.assertRaises(ValueError):
            split_cents(1000, 0)


if __name__ == "__main__":
    unittest.main()
