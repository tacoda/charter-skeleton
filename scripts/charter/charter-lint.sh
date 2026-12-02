#!/usr/bin/env bash
# Charter integrity: every rule carries the full frontmatter, and every rule CLAUDE.md names exists.
set -uo pipefail
fail=0

for rule in .claude/rules/*.md; do
  for key in description paths layer locked why; do
    awk '/^---/{n++; next} n==1' "$rule" | grep -q "^$key:" || { echo "lint: $rule missing '$key:'"; fail=1; }
  done
done

for name in $(grep -oE '`[a-z-]+\.md`' CLAUDE.md | tr -d '`' | sort -u); do
  [ -f ".claude/rules/$name" ] || [ -f "$name" ] || { echo "lint: CLAUDE.md names $name, which does not exist"; fail=1; }
done

[ "$fail" -eq 0 ] && echo "lint: ok"
exit "$fail"
