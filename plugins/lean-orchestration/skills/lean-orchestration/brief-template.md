# Agent brief template

The brief is the only context a fresh agent has. Keep it under about a page. Name things precisely, and paste in what the agent needs instead of telling it to go and find it.

```text
Goal: <one sentence: what is true when you are done>

Where: <repository or worktree path, branch>
Model: <strongest | cheaper>, because <hard building | routine | review | drafting>

State:
- Done: <commits or files already finished>
- Left, in order:
  1. <item>
  2. <item>

Read only these:
- <path>:<lines or section> (<why>)
- <spec or doc section> (<why>)

Already ruled out: <approaches or causes not to revisit, and why>

Rules that apply (from the project's house rules):
- <pasted lines: tests, files you must not touch, commit rules, secrets>

Tests: <targeted tests to run while working; the full suite only if this step ends in a commit>

Stop when: <the items are done | a decision is needed from the person | a check fails twice>
Don't: <commit | push | message other agents | start the next step>, unless stated above.

Report (15 lines at most):
- what's done, with file paths
- tests run and results
- uncommitted files
- open questions or decisions needed
```

## Reviewer brief

```text
Review this diff: <git diff command, or the path of a patch file>
Against: <spec section path and heading>
Focus: <security | design | both>. Read the diff and the spec section, not the whole repository.
Report each finding with file:line, why it is wrong, and a suggested fix. If the diff is sound, say so in one line.
```

## Re-review after fixes

```text
Earlier findings: <pasted list>
Fix diff: <command or path>
Check only that each finding is fixed and that the fixes added nothing new. One line per finding.
```
