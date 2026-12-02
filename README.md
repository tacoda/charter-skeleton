# charter-skeleton

A minimal charter for a coding agent, one of each lever, around a 10-line toy service.
Modeled on a production nWave charter with the business details removed.

```sh
git init && make install-hooks
make charter-hooks-test   # probe every Claude Code hook
make charter-lint         # frontmatter + references
make test                 # the toy domain
```

| Pillar | Lever | File |
|---|---|---|
| Guidance | root instructions | `CLAUDE.md`, `AGENTS.md` |
| Guidance | charter definition + facts | `CHARTER.md`, `GLOSSARY.md` |
| Guidance | always-on rule | `.claude/rules/commits.md` |
| Guidance | path-scoped iron law | `.claude/rules/payouts-high-risk.md` |
| Guidance | feature doc (hook-loaded) | `.claude/features/payout-flow.md` |
| Guardrails | tool posture | `.claude/settings.json` `permissions` |
| Guardrails | session banner | `scripts/charter/session-start.sh` |
| Guardrails | doc loader | `scripts/charter/load-feature-docs.sh` |
| Guardrails | edit-time sensor | `scripts/charter/check-banned-tokens.sh` |
| Guardrails | command-time sensor | `scripts/charter/check-commit-msg.sh` |
| Guardrails | stop-time gate | `scripts/charter/stop-hook.sh` |
| Guardrails | commit-time gate | `scripts/hooks/pre-commit` → `make pre-commit` |
| Guardrails | diff gates | `check-diff-size.sh`, `check-regression-test.sh` |
| Workflows | skill | `.claude/skills/start/SKILL.md` |
| Workflows | review agent | `.claude/agents/scope-guard.md` |
| Workflows | framework | `.nwave/config.json` |
| Flywheel | lesson → rule | `.claude/commands/learn.md` |
| Flywheel | does the rule land? | `.claude/evals/cases/integer-cents.md` |
| Discipline | history | `CHARTER-CHANGELOG.md` |
| Discipline | known debt | `.claude/debt-ledger.md` |
| Discipline | integrity | `scripts/charter/charter-lint.sh` |
