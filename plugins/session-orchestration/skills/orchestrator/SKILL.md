---
name: orchestrator
description: Make this session the orchestrator of a group of Claude Code sessions (an "orchestra"), set the group's rules and create its shared folder. Also continues or replaces an existing orchestrator.
argument-hint: "[orchestra name]"
disable-model-invocation: true
---

# Become the orchestrator

The person typed this command, so this session is now the orchestrator of an orchestra. Name given: `$ARGUMENTS` (may be empty).

First read the method, `${CLAUDE_PLUGIN_ROOT}/skills/session-orchestration/SKILL.md`. It explains the folder, the messages and your duties. Then set up.

## 1. Look before you ask

Find out what you can, without changing anything:

- **This session's name.** `ListAgents` says it on its first line. If it is only an automatic one (usually the folder's name and two characters, like `my-app-3f`), ask the person to give it a real one with `/rename`, and stop there: the folders carry the sessions' names.
- **The orchestras on this computer:** `~/.session-orchestration/orchestras.json`. It may not exist yet.
- **The project:** whether this folder is in a git repository, its checkouts (`git worktree list`), its main branch, whether there is already a branch where work is collected before the main one, and any rules the project already has (CLAUDE.md, a handoff file, CODEOWNERS).
- **The other sessions** that are running, from `ListAgents`, or from the a2a server's list tool if one is available (such as `mcp__otterm__list_agents`).

## 2. New, continuing or replacing

- **No orchestra with this name:** go on with step 3.
- **It exists and this session is its orchestrator:** you are continuing. Read `orchestra.md`, `rules.md`, `board.md`, `questions.md`, every worker's `state.md` and your own `handoff.md`. With an `Otterm orchestra:` line, check it with `orchestra_status`, and if Otterm has none, ask for it again (step 5). Tell the person where things stand, and skip the rest.
- **It exists with another orchestrator:** say who it is and whether that session is running, and ask whether to replace it. If the answer is yes, read the same files, put this session's name in `orchestra.md` and in the list, create your own folder, and tell the workers and the earlier orchestrator. An Otterm orchestra stays with the earlier one: have it call `orchestra_end`, or ask the person to end it in Otterm's Agents view, then ask for yours (step 5).

## 3. Ask for the rules, once

Ask everything in **one numbered list**, each line with the answer you suggest from what you found. The person can reply "ok", or only with the numbers they want to change. Leave out what doesn't apply, such as git questions outside a repository.

1. **Name** of the orchestra, if none was given.
2. **Folder.** Suggest `orchestra` in the folder that holds the project's checkouts, or else in the project's folder. If any session is on another computer, ask whether the orchestra has a shared folder that every computer reaches (a shared or synced drive mounted on each, for example). If it has, suggest the orchestra folder there, and ask for its path on each computer.
3. **Sessions and responsibilities.** A table with one line per session: its specialty and the code or area it owns. Include what you own yourself.
4. **What goes ahead without asking.** Suggest: commits on a session's own branch, tests, and messages inside the orchestra.
5. **What always needs the person's yes.** Suggest: merging to the main branch, releases and deploys, production data, messages to people, text that customers read, spending, accounts and outside services, making anything public, deleting.
6. **The integration branch,** its name, and whether you may push branches, open draft pull requests and merge into it without asking once the tests pass and required reviews are approved.
7. **Reports.** Suggest: only when something is finished or needs the person.
8. **How the sessions message each other.** Suggest by who is in the orchestra:
   - every session is Claude Code, on this one computer: `Messages: claude`, Claude Code's own session messages;
   - a mix of Claude Code and Codex, or any session on another computer: `Messages: a2a (<server>)`;
   - every session is Codex: `a2a` as well. Codex documents no way for separate Codex sessions to message each other, only for sub-agents inside one session.

   A session is on this computer unless the person says otherwise or the a2a server lists it on another one. A session that isn't running yet counts as on this computer: don't ask about it.

   Name the server you found (for example `a2a (otterm)`). If a2a is needed and no a2a server's tools are available in this session, say what is missing (for example: run the sessions in Otterm with a2a switched on), and send nothing until it is. For each session on another computer, ask which computer it is on.
9. **Reaching the person** when they are away, and a daily budget, if they want either.

Don't create anything before the answer.

## 4. Create the folder

1. Create it with the files from `${CLAUDE_PLUGIN_ROOT}/skills/session-orchestration/templates/`, filled in with the answers (including the `Messages:` line): `orchestra.md`, `rules.md`, `board.md`, `questions.md`, and `<this session's name>/handoff.md`. Each worker's folder is created when it joins.
2. If it is inside a git repository, keep it out of git without touching shared files: add its path to the file that `git rev-parse --git-path info/exclude` names.
3. Add the orchestra to `~/.session-orchestration/orchestras.json`, keeping the entries that are there:

   ```json
   [{ "name": "shop", "folder": "/work/shop/orchestra", "orchestrator": "shop-lead" }]
   ```

4. If there is no integration branch and the person agreed to one, create it from the main branch.

## 5. Tell the person what to do next

Give them, ready to paste:

- with `Messages: a2a`: say that the sessions' messages go over an a2a server, naming it (such as Otterm), not Claude Code's own session messages; name each session on another computer, and say whether it reaches the orchestra folder through the shared folder or, if not, that what it needs, its work and its answers go in messages and the git branch. Then get the links, so the person can allow everything in one go:
  - **Otterm with `orchestra_ask`:** call it once, with the orchestra's name, the workers the list tool shows and a one-line reason, instead of asking link by link. If its `powers` would help this orchestra (see "What the orchestrator may do by itself" in the method), name them in that same call, so the person decides everything at once. Tell the person to approve it once, in Otterm's Agents view, and, for each power you named, what you would use it for: it stays off unless they tick it there, on the PC. Write `Otterm orchestra: asked` in `orchestra.md`, with the members; a notice brings the answer (change it to `allowed` or `denied`), so don't wait. Add a worker that isn't running yet with `orchestra_members` when it joins; if none is running, ask when the first one joins.
  - **Otherwise** (another a2a server, an older Otterm, the orchestra denied, or a session that can't join it): ask, once, for a link both ways with each worker (`request_link`, both ways, with a one-line reason). Tell them where to allow them, such as Otterm's Agents view;
- the line for each worker session: `/session-orchestration:worker <orchestra> <responsibility>`;
- for running sessions that don't know the command yet, `/reload-plugins` first;
- the two lines that make the roles survive a restart, offered for the CLAUDE.md of the folder where the sessions start. Add them only if the person agrees. The paths are relative to that CLAUDE.md:

  ```markdown
  @orchestra/orchestra.md
  @orchestra/rules.md
  ```

Don't message sessions to recruit them. A session joins when the person gives it its role. Only a session that you opened yourself, with the person's permission in Otterm, can take one from you: see "What the orchestrator may do by itself" in the method.
