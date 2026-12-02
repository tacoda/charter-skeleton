"""Payout math. Money is integer cents (.claude/rules/payouts-high-risk.md)."""


def split_cents(total: int, parts: int) -> list[int]:
    """Split total cents into parts that sum to total. The remainder goes to the first part."""
    if parts < 1:
        raise ValueError("parts must be at least 1")
    share, remainder = divmod(total, parts)
    return [share + remainder] + [share] * (parts - 1)
