#!/usr/bin/env bash
# PreToolUse hook (Read|Edit|Write|MultiEdit). Claude Code path-loads only .claude/rules/,
# so this hook does the same for .claude/features/: the first time in a session the agent
# touches a file that matches a doc's `paths:`, the doc goes into context.
# Advisory: never blocks. Exit 0 always.
set -uo pipefail
[ "${CHARTER_BYPASS:-0}" = "1" ] && exit 0

payload=$(cat)
file=$(jq -r '.tool_input.file_path // empty' <<<"$payload")
session=$(jq -r '.session_id // "nosession"' <<<"$payload")
[ -z "$file" ] && exit 0

root="$(git rev-parse --show-toplevel 2>/dev/null)" || exit 0
rel="${file#"$root"/}"
case "$rel" in /*|.claude/*) exit 0 ;; esac

seen="${CHARTER_SEEN_FILE:-${TMPDIR:-/tmp}/charter-docs-$session}"

out=""
for doc in "$root"/.claude/features/*.md; do
  [ -f "$doc" ] || continue
  grep -qxF "$doc" "$seen" 2>/dev/null && continue
  # paths: list items between the first two --- lines
  globs=$(awk '/^---/{n++; next} n==1 && /^paths:/{p=1; next} n==1 && /^[a-z]+:/{p=0} n==1 && p {gsub(/^[ -]+"?|"$/, ""); print}' "$doc")
  while IFS= read -r g; do
    # ponytail: bash pattern match, so `*` also crosses `/`. Port a glob-to-regex if a doc needs one-segment `*`.
    # shellcheck disable=SC2053
    if [ -n "$g" ] && [[ "$rel" == $g ]]; then
      echo "$doc" >>"$seen"
      out+=$'\n'"--- Feature doc ${doc#"$root"/} (you touched $rel) ---"$'\n'"$(cat "$doc")"
      break
    fi
  done <<<"$globs"
done

[ -z "$out" ] && exit 0
jq -n --arg ctx "$out" '{hookSpecificOutput: {hookEventName: "PreToolUse", additionalContext: $ctx}}'
