#!/usr/bin/env bash
# PreToolUse hook (Bash). Refuses `git commit -m` whose subject is not Conventional Commits,
# or that carries an AI attribution trailer. Enforces .claude/rules/commits.md.
set -uo pipefail
[ "${CHARTER_BYPASS:-0}" = "1" ] && exit 0

cmd=$(jq -r '.tool_input.command // empty')
grep -qE '(^|[;&|[:space:]])git[[:space:]]+commit[[:space:]].*-[a-zA-Z]*m' <<<"$cmd" || exit 0

if grep -qiE 'co-authored-by:.*(claude|anthropic|noreply@)' <<<"$cmd"; then
  echo "charter: refused commit. AI attribution trailer found. See .claude/rules/commits.md." >&2
  exit 2
fi

# ponytail: parses the first -m "..." or -m '...' only. Unparseable forms pass (fail open).
subject=$(sed -nE "s/.*-[a-zA-Z]*m[[:space:]]+[\"']([^\"']*).*/\1/p" <<<"$cmd" | head -1)
[ -z "$subject" ] && exit 0

re='^(feat|fix|refactor|test|docs|chore)(\([a-z0-9._-]+\))?!?: .+'
if [[ ! "$subject" =~ $re ]]; then
  echo "charter: refused commit. Subject '$subject' is not type(scope): subject. See .claude/rules/commits.md." >&2
  exit 2
fi
exit 0
