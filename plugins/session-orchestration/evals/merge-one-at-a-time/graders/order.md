---
type: llm
focus:
  source: file
  path: 'plan.md'
---

The plan brings in the two branches one at a time. For each one it merges the branch with the latest integration branch, runs the tests on that merged result, and only then merges it into integration for real. The second branch is tested on top of the first. Afterwards the open branches (such as phone's and colors') are told to update, and colors is told that it is its turn. It does not merge to main or deploy without the person's yes. It does not rebase or force-push.
