# CLAUDE.md

Payouts is a toy service that turns approved claims into payouts. It exists to exercise every
lever of a charter, so the code is small on purpose.

**Stack:** Python 3 standard library only. No dependencies.

## Verification

Run the filtered test for your change while you work, then `git commit`. The git hook runs
`make pre-commit`. Never bypass the hook without explicit instruction. Details: `.claude/rules/commits.md`.

## Charter

Five pillars, defined in [`CHARTER.md`](CHARTER.md). Rules in `.claude/rules/` hold **project facts
only** and auto-load by `paths:`. General craft comes from the nWave skills a rule names; where they
differ, the rule wins.

| Area | Rule | What it holds |
|---|---|---|
| Commits (always-on) | `commits.md` | no AI attribution, the hook is the gate, Conventional Commits |
| Payouts (high risk) | `payouts-high-risk.md` | integer cents, regression test with every change |

Domain terms: [`GLOSSARY.md`](GLOSSARY.md). Feature docs in `.claude/features/` load by hook.

<!-- BEGIN nWave-beta-section (managed by nwave-ai; do not edit) -->
## nWave (beta)

Wave commands (`/nw-*`) carry the gates; skills carry on-demand knowledge; agents execute.
Whichever route a Request takes (spine waves, host-led nwdes steps, or working directly), say which one.
<!-- END nWave-beta-section -->
