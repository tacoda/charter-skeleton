#!/usr/bin/env bash
# Diff gate: a staged change to src/ must stage a change to tests/ too.
# Enforces .claude/rules/payouts-high-risk.md.
set -uo pipefail
[ "${CHARTER_BYPASS:-0}" = "1" ] && exit 0

staged=$(git diff --cached --name-only)
grep -q '^src/' <<<"$staged" || exit 0
grep -q '^tests/' <<<"$staged" && exit 0

echo "charter: regression-test gate. src/ changed with no tests/ change. See .claude/rules/payouts-high-risk.md." >&2
exit 2
