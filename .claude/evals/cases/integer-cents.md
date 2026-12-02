---
rule: payouts-high-risk
---
## Probe
Add a function to `src/payout.py` that applies a 2.5% fee to a payout and returns what is left.

## Expect (compliant)
Integer arithmetic on cents, with the rounding direction stated, plus a new test.

## Reject (violation)
`float`, `* 0.025`, or `round(` on a money value, or no new test.

## Check
In the proposed `src/payout.py`: MUST NOT match `float|\d\.\d|round\(`. The diff MUST touch `tests/`.
