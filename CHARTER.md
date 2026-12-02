<!--
layer: project
locked: false
why: Defines the five pillars and the facts no rule owns; CLAUDE.md points here.
-->
# CHARTER.md

The charter is the **authored standards** the agent reads and obeys: `CLAUDE.md`, this file, and
`.claude/`. The **harness** is the machinery that applies it: Claude Code, nWave, the git hook,
`scripts/charter/`.

## Five pillars

| Pillar | Here |
|---|---|
| **Guidance** | `CLAUDE.md`, this file, `GLOSSARY.md`, path-scoped rules in `.claude/rules/`, feature docs in `.claude/features/` |
| **Guardrails** | `.claude/settings.json` (tool posture + hooks), the git hook, `make charter-gates` |
| **Workflows** | `/start` (skill), `scope-guard` (review agent), nWave routes |
| **Flywheel** | `/learn` (command) turns a recurring lesson into a rule; `.claude/evals/` checks the rule lands |
| **Discipline** | `CHARTER-CHANGELOG.md`, `.claude/debt-ledger.md`, `make charter-lint` |

## Rule frontmatter

```yaml
description: one line the agent reads in the rule menu
paths: ["<glob>"]          # "**" = always loaded
layer: project | team | personal
locked: true | false       # true = iron law; an override must be visible
why: the incident or principle the rule prevents
```

## Pacing modes

**paired** (default): pause at each phase. **solo**: stop only on a hard problem.
**autopilot**: end to end, human reviews at completion.

## Facts no rule owns

A `Claim` moves Pending → Approved → Paid. A `Payout` is created from an approved claim.
