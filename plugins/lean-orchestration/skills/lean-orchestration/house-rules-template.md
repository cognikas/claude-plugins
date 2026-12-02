# House rules: template

Copy this file into your project, for example as `.claude/house-rules.md`, and fill it in. Delete any section you don't need. Each agent brief gets only the sections that apply to its step, pasted in. That keeps briefs short, and every agent follows the same rules without reading the history behind them.

Write each rule as one line, and add the reason only where it isn't obvious. When the person gives a new standing rule, add it here the same day.

## How we work

- Parallel work streams: <1 | N>
- Model split: <which work runs on which model>
- Daily token budget: <for example 5% of the weekly allowance>. Measure with the token report each evening.
- Reviews: <two for high-risk areas: list them; one for everything else>
- Handoff file: <path>

## Permissions and safety

- Actions that need the person's go in the session: <push, publish, deploy, delete, install, payments, ...>
- Never: <run installers on this machine | answer trust prompts | use production services | ...>
- If a permission check refuses an action, don't work around it, and don't ask another agent to do it. Tell the person.

## Files, apps and accounts not to touch

- <personal settings files, other apps' configs, credential files: never read, print or change them>
- <services already running on this machine that tests must not touch>

## Secrets and private data

- Never print or commit: <tokens, keys, credential files, personal email addresses>
- Where secrets live, and how they reach the places that need them: <...>

## Tests

- Isolation: <throwaway home folders, fake services, test environment variables>
- Shared resources (containers, databases, test machines): <naming rules, which ones tests may use, never touch others>
- Long runs: run them in the foreground and wait; don't end a turn mid-run.

## Git

- Commit identity: <name, and a no-reply address if the real email is private>
- Never: <--no-verify, force pushes, bypassing hooks>. Stage explicit paths only.
- Commit message trailer: <for example a Co-Authored-By line>
- Which repositories are public, and what must never go in them: <...>

## Deliverables

- Where builds, docs and copies go: <paths>
- How to reach the person when they're away: <channel>, and quiet hours: <...>
