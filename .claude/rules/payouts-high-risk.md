---
description: Payout math is high risk — integer cents only, and every change ships with a regression test
paths:
  - "src/payout*.py"
  - "tests/test_payout*.py"
layer: project
locked: true
why: A float rounding error pays the wrong amount, and money that has left cannot be recalled.
---

# Payouts — high risk

General test craft comes from `nw-test-design-mandates`. This rule adds only what is true here.

## Iron laws

- **Money is integer cents.** No `float` anywhere in `src/payout.py`. Divide with `//` and say where the remainder goes.
- **Every change pairs with a test** in `tests/test_payout.py` that fails before the change. `make charter-gates` refuses a `src/` diff with no `tests/` diff.
- **A behavior change needs explicit approval.** Describe the input and output delta, then stop.
