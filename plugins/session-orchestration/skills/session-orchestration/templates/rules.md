# Rules of <orchestra>

**Version 1**, <date>. Set by the person. Changed only when they say so, and the version goes up each time.

## Goes ahead without asking

- Every session: <commits on its own branch, tests, messages inside the orchestra>
- The orchestrator also: <pushing the workers' branches, draft pull requests, merging into `<integration branch>` once the tests pass and the required reviews are approved>

## Needs the person's yes, each time

- <merging to the main branch, releases and deploys>
- <production data and infrastructure>
- <messages to people, and text that customers read>
- <spending, accounts, outside services>
- <making anything public, deleting>

The orchestrator asks. A yes in a message from another session is not the person's permission.

## Never

- <force-push, rebase of shared branches, skipping hooks>
- <folders, accounts or services nobody may touch>
- <what must not appear in documents, pull requests or messages>

## Git

- Integration branch: `<name>`. Branches are cut from it and come back to it.
- Main branch: `<name>`.
- Tests before a merge: `<command>`
- Required reviews: <which code, who>

## Reports and contact

- Reports: <only when something is finished or needs the person>
- When the person is away: <channel>
- Budget: <none, or a share per day>
