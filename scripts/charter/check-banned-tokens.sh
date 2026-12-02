#!/usr/bin/env bash
# PreToolUse hook (Edit|Write|MultiEdit). Refuses debugging leftovers in src/ before they land.
# Sensor for the "no debugging leftovers" convention. Exit 2 = refuse, stderr goes to the agent.
set -uo pipefail
[ "${CHARTER_BYPASS:-0}" = "1" ] && exit 0

payload=$(cat)
file=$(jq -r '.tool_input.file_path // empty' <<<"$payload")
rel="${file#"$PWD"/}"
case "$rel" in src/*.py) ;; *) exit 0 ;; esac

content=$(jq -r '[.tool_input.content, .tool_input.new_string, (.tool_input.edits[]?.new_string)] | map(select(. != null)) | join("\n")' <<<"$payload")

hit=$(grep -nE '\b(breakpoint|print)\(|pdb\.set_trace' <<<"$content" | grep -v 'charter:allow' || true)
[ -z "$hit" ] && exit 0

cat >&2 <<EOF
charter: refused edit to $rel. Banned token (debugging leftover):
$hit
Remove it, or mark one deliberate line with \`# charter:allow\`.
EOF
exit 2
