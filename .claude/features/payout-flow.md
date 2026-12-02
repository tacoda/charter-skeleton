---
description: Payout flow — how an approved claim becomes a payout, with the split rule
paths:
  - "src/payout*.py"
layer: project
---

# Payout flow

Claude Code path-loads only `.claude/rules/`. The `load-feature-docs.sh` hook loads this doc the
first time in a session the agent touches a matching file.

```mermaid
sequenceDiagram
    Caller->>payout: split_cents(total, parts)
    payout-->>Caller: list of parts, remainder on the first
```

Entry point: `src/payout.py:split_cents`. The remainder goes to the first part so the parts always
sum to the total.
