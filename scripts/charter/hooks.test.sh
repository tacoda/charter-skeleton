#!/usr/bin/env bash
# Probes every Claude Code hook script with a fixture payload and checks the exit code.
set -uo pipefail
cd "$(git rev-parse --show-toplevel)"
fails=0
export CHARTER_SEEN_FILE; CHARTER_SEEN_FILE=$(mktemp)

probe() {  # name, expected exit, script, payload
  local got
  printf '%s' "$4" | bash "$3" >/dev/null 2>&1; got=$?
  if [ "$got" = "$2" ]; then echo "ok   $1"; else echo "FAIL $1 (want $2, got $got)"; fails=1; fi
}

probe "banned token refused"       2 scripts/charter/check-banned-tokens.sh '{"tool_name":"Write","tool_input":{"file_path":"src/payout.py","content":"breakpoint()"}}'
probe "clean edit passes"          0 scripts/charter/check-banned-tokens.sh '{"tool_name":"Edit","tool_input":{"file_path":"src/payout.py","new_string":"x = 1"}}'
probe "allow marker passes"        0 scripts/charter/check-banned-tokens.sh '{"tool_name":"Edit","tool_input":{"file_path":"src/payout.py","new_string":"print(x)  # charter:allow"}}'
probe "bad commit subject refused" 2 scripts/charter/check-commit-msg.sh  '{"tool_input":{"command":"git commit -m \"stuff\""}}'
probe "attribution refused"        2 scripts/charter/check-commit-msg.sh  '{"tool_input":{"command":"git commit -m \"fix: x\" -m \"Co-Authored-By: Claude <noreply@anthropic.com>\""}}'
probe "-am form refused"          2 scripts/charter/check-commit-msg.sh  '{"tool_input":{"command":"git commit -am \"added fee\""}}'
probe "good commit passes"         0 scripts/charter/check-commit-msg.sh  '{"tool_input":{"command":"git commit -m \"fix(payout): keep remainder\""}}'

ctx=$(printf '%s' '{"session_id":"t","tool_input":{"file_path":"'"$PWD"'/src/payout.py"}}' | bash scripts/charter/load-feature-docs.sh)
if grep -q 'payout-flow.md' <<<"$ctx"; then echo "ok   feature doc loads on match"; else echo "FAIL feature doc loads on match"; fails=1; fi
ctx=$(printf '%s' '{"session_id":"t","tool_input":{"file_path":"'"$PWD"'/src/payout.py"}}' | bash scripts/charter/load-feature-docs.sh)
if [ -z "$ctx" ]; then echo "ok   feature doc loads once per session"; else echo "FAIL feature doc loads once per session"; fails=1; fi

rm -f "$CHARTER_SEEN_FILE"
exit "$fails"
