#!/usr/bin/env bash
# Diff gate: blast radius. The mechanical half of the scope-guard agent.
# Warn past CHARTER_DIFF_WARN files, refuse past CHARTER_DIFF_MAX.
set -uo pipefail
[ "${CHARTER_BYPASS:-0}" = "1" ] && exit 0

warn="${CHARTER_DIFF_WARN:-8}"
max="${CHARTER_DIFF_MAX:-20}"
count=$(git diff --cached --name-only | wc -l | tr -d ' ')

if [ "$count" -gt "$max" ]; then
  echo "charter: blast-radius gate. $count staged files (ceiling $max). Split it, or CHARTER_BYPASS=1 for a deliberate sweep." >&2
  exit 2
fi
[ "$count" -gt "$warn" ] && echo "charter: blast-radius warning. $count staged files (soft limit $warn)." >&2
exit 0
