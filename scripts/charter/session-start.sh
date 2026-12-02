#!/usr/bin/env bash
# SessionStart hook: a short orientation banner. Every line costs tokens every session.
set -uo pipefail

branch="$(git branch --show-current 2>/dev/null || echo '?')"
dirty="$(git status --porcelain 2>/dev/null | wc -l | tr -d ' ')"
echo "charter: branch=${branch} · uncommitted=${dirty} file(s) · /learn adds a rule"

hooks="$(git rev-parse --git-path hooks 2>/dev/null)/pre-commit"
[ -x "$hooks" ] || echo "charter: NO git pre-commit hook. Commits are unverified. Run \`make install-hooks\`."
exit 0
