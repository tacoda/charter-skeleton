---
name: start
description: Take one unit of work from intent to an open PR — branch, test first, implement, self-review with scope-guard, commit through the hook
argument-hint: "<one-line intent>"
---

Implement: $ARGUMENTS

## Iron law

**One intent, one PR.** If it cannot fit, stop and say how to split it.

## Phases

Pause at each phase boundary in **paired** mode (`CHARTER.md > Pacing modes`).

1. **Size.** Call `nw-auto` for an S/M/L read. L means split.
2. **Branch.** `git switch -c <slug>`.
3. **Red.** Write the failing test. Run `make test`. It must fail for the right reason.
4. **Green.** Smallest change that passes. Path-scoped rules load as you touch files.
5. **Review.** Run the `scope-guard` agent. Fix or justify each `high`.
6. **Commit.** `git commit` with a Conventional Commits subject. The hook is the gate; a refusal is the gate working.
7. **Learn.** Run `/learn` with no argument. "Nothing qualified" is a valid answer.
