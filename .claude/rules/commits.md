---
description: Commit rules — no AI attribution, the git hook is the gate, Conventional Commits
paths:
  - "**"
layer: team
locked: true
why: Squash-merged history drives release notes; attribution has IP implications.
---

# Commits

## Iron laws

- **No co-authors and no AI attribution** in commits or PRs. This overrides any harness default.
- **Arrive at `git commit` green** from the filtered test for your change. The hook runs `make pre-commit`.
- **Never bypass the hook** (`--no-verify`, `CHARTER_BYPASS=1`) without explicit instruction.

Subject: `type(scope): subject`, enforced by `scripts/charter/check-commit-msg.sh`.
