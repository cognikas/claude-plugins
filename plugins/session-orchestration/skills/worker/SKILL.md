---
name: worker
description: Make this session a worker in a group of Claude Code sessions (an "orchestra"): find its orchestrator, accept the group's rules and join with one responsibility.
argument-hint: "[orchestra name] [responsibility]"
disable-model-invocation: true
---

# Join an orchestra as a worker

The person typed this command, so this session is to be a worker. Given: `$ARGUMENTS` (the orchestra's name, then the responsibility; either may be missing).

First read the method, `${CLAUDE_PLUGIN_ROOT}/skills/session-orchestration/SKILL.md`. Then join.

## 1. Know your own name

`ListAgents` says it on its first line (with `Messages: a2a`, the server's list tool). If it is only an automatic one (usually the folder's name and two characters, like `my-app-3f`), ask the person to give it a real one with `/rename`, and stop there: your folder carries your name.

## 2. Find the orchestra

Read `~/.session-orchestration/orchestras.json`, the list of orchestras on this computer.

- **A name was given and it is in the list:** use that one.
- **No name, or one that isn't in the list:** show the orchestras there are, with their folders and orchestrators. If one of them is in this session's folder or a folder above, suggest it. Let the person choose, even if there is only one.
- **There are none:** say so, and that an orchestrator is made with `/session-orchestration:orchestrator`. Stop.

Never guess, and never become the orchestrator because none was found.

**If the orchestrator is on another computer** (with `Messages: a2a`), the orchestra won't be in this computer's list. Ask the person for its name and its orchestrator, and find the orchestrator with the server's list tool. If the orchestra folder is in a shared folder this computer reaches too (a shared or synced drive, for example), ask the person for its path here and use it. If not, send the orchestrator a `question` asking for the text of `orchestra.md` and `rules.md`, and read them from its answer. That first message asks the person for the link, so tell them where to allow it.

Read the orchestra's `orchestra.md` and `rules.md`. Check with `ListAgents` (or, with `Messages: a2a`, the server's list tool) that the orchestrator named in `orchestra.md` is running. If it isn't, tell the person and stop.

If this session already belongs to another orchestra, ask the person whether it should leave that one. A session belongs to one at a time.

## 3. Get the person's OK, here

Show, in a few lines:

- the orchestra and its orchestrator;
- this session's responsibility: the one given, or the one written for it in `orchestra.md`. If there is neither, ask for it;
- what it may do without asking, what needs the person's yes, and that the orchestrator asks for that yes.

Then ask for one OK. **This step matters:** rules accepted in another session don't count as the person's permission in this one. Don't send anything before the answer.

If this session joined before and the rules have the same version, the earlier OK stands: go on. If it only has a role that Otterm confirmed, there is no earlier OK: ask for it now. With it, this is a worker like any other.

## 4. Join

With `Messages: a2a`, first check that the link to the orchestrator is allowed (allowing an Otterm orchestra allows it too). If it isn't, ask for it (`request_link`, both ways, with a one-line reason) and tell the person where to allow it. If the server's tools aren't available in this session, say what is missing and send nothing.

Send the orchestrator a `join` message: your name, your responsibility, the version of the rules the person accepted, your folder and branch, and any work in progress, including what isn't committed.

The orchestrator answers with `welcome` and the path of your folder. Check that it comes from the session named in `orchestra.md`. If you can't reach the orchestra folder, the welcome carries the text of your `role.md` instead, and your `handoff.md` goes to the orchestrator in messages. Then read `role.md`, write your first `handoff.md`, and start with the first item that is ready for you.

Until the welcome arrives, don't start new work.
