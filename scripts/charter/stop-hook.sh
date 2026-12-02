#!/usr/bin/env bash
# Stop hook. When the agent says "done" with uncommitted code changes, run the gate first.
# Exit 2 refuses the stop and hands the failure back to the agent: the recovery channel.
set -uo pipefail
[ "${CHARTER_BYPASS:-0}" = "1" ] && exit 0
[ "${CHARTER_SKIP_STOP_HOOK:-0}" = "1" ] && exit 0

changed=$(git status --porcelain 2>/dev/null | awk '{print $2}' | grep -E '^(src|tests)/.*\.py$' || true)
[ -z "$changed" ] && exit 0

log="${TMPDIR:-/tmp}/charter-stop-hook.log"
if ! make pre-commit >"$log" 2>&1; then
  { echo "charter: uncommitted code fails \`make pre-commit\`. Fix it before you say done."; tail -n 20 "$log"; } >&2
  exit 2
fi
exit 0
