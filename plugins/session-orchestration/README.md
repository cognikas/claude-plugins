# session-orchestration

A Claude Code plugin for running one project across several sessions that are open at the same time.

Several sessions on one project soon get in each other's way. They ask you the same question twice, change the same files, merge without telling the others, and each keeps its notes somewhere else. This plugin gives them roles, rules and a shared folder:

- **One orchestrator.** You mark one session as the orchestrator and set the rules there. It keeps the state, orders the work and brings it together.
- **Specialized workers.** You mark the other sessions as workers, each with one responsibility. They take only their own work, while there is some.
- **One place for your approvals.** Questions come to you in one list, from the orchestrator. A "yes" passed on by another session never counts as yours.
- **A shared folder.** `orchestra/` holds the rules, the board, every session's state and every session's handoff, so work survives a restart.
- **A queue for shared code.** If two pieces of work touch the same files, the second one starts from the first one's result.
- **An integration branch.** Finished branches go in one at a time, tested on the merged result, and collect there until you decide to ship.
- **Less to do by hand, if you want it.** In [Otterm](https://otterm.net) you can let the orchestrator link members, open sessions, give those sessions their role, and clear and stop members. Each is off until you turn it on.
- **Suggestions.** When the orchestrator keeps repeating the same kind of work, such as tests before a merge or security reviews, it offers you a specialized session for it.

## Install

```text
/plugin marketplace add cognikas/claude-plugins
/plugin install session-orchestration@cognikas
```

In sessions that are already open, run `/reload-plugins`.

## Use

1. Give your sessions names, with `claude --name shop-lead` or `/rename shop-lead`. Each session's folder carries its name.
2. In one session:

   ```text
   /session-orchestration:orchestrator shop
   ```

   It asks for the rules in one list, with suggested answers. Reply "ok", or only with what you want to change.
3. In each of the others, with its responsibility:

   ```text
   /session-orchestration:worker shop the public site and the admin pages
   ```

   It shows you the rules, you accept them there once, and it joins.

From then on, talk to the orchestrator: "what needs me?", "pause everybody", "put the logo before the colors".

Only you can give a role: Claude can't run these two commands by itself. There is one exception, in Otterm: if you let the orchestrator open sessions and give roles, a session that it opened takes its role without you typing it. It does so only when Otterm itself confirms the role, never because of a message, and its first answer says which role it took and from whom. Until you accept the rules in that session, it may only work and commit on its own branch in its own folder, run tests, send messages inside the orchestra, and write its handoff and reports in the orchestra's folder. For anything more it asks you.

Several orchestras can run on one computer, each with its own name, orchestrator and folder.

## The folder

```text
orchestra/
├── orchestra.md          name, orchestrator, each session and its responsibility
├── rules.md              your rules, with a version number
├── board.md              ready work in order, queues, merge order, repeated work
├── questions.md          what waits for you, and what you answered
├── shop-lead/
│   └── handoff.md
└── web/                  one folder per worker
    ├── role.md           its responsibility, code, checkouts and limits
    ├── state.md          what it is doing, what is next, what it waits for
    ├── briefs/           work given to it
    ├── handoff.md        where it stopped and how to continue
    └── reports/          test results and notes
```

Each file has one writer. Inside a git repository, the folder is excluded locally, so it isn't committed. Besides it, the plugin keeps one small file in your home folder, `~/.session-orchestration/orchestras.json`, with the name, folder and orchestrator of each orchestra. It sends nothing anywhere.

## Good to know

- **Two ways to message.** Each orchestra has a `Messages:` line, asked once at setup, with a suggestion from who is in it:
  - `claude`: Claude Code's own session messages. They need a Claude Code version in which sessions on the same computer can message each other. Suggested when every session is Claude Code on this one computer.
  - `a2a (<server>)`: an a2a server, an MCP server that lets agents in separate sessions, on other computers and in other tools (Claude Code, Codex), find each other and exchange messages. Suggested for a mix of Claude Code and Codex, for any session on another computer, and for all-Codex orchestras, because Codex documents no way for separate sessions to message each other. An example is [Otterm](https://otterm.net): run the sessions in it with a2a switched on, and the first message to an agent asks that agent's person to allow the link. A session's last reply goes back to the sender by itself, so a worker answers by finishing its turn. Sessions on another computer can't read the orchestra folder unless it is in a shared folder they reach, so what they need goes in the message or the git branch. An Otterm that has orchestras does more: the orchestrator asks for one and you allow it once, instead of each link; its messages aren't held by the loop guard; and the orchestrator can see each member's state, message all of them, interrupt one that is at work, and pause the messages. On the orchestra's card, on the PC, you can also turn on what the orchestrator may do by itself.
- To work with other people's computers with Claude Code's own messages, see [collab-channel](https://github.com/cognikas/collab-plugin).
- The rules tell Claude how to work. They don't replace your permission settings, and you may still see permission prompts.
- More open sessions use more tokens. For subagents inside one session and for measuring token use, see [lean-orchestration](../lean-orchestration).

## Files

| File | What it is |
|---|---|
| `skills/orchestrator/SKILL.md` | The command that makes a session the orchestrator |
| `skills/worker/SKILL.md` | The command that makes a session a worker |
| `skills/session-orchestration/SKILL.md` | The method both follow |
| `skills/session-orchestration/templates/` | Templates for the shared folder, briefs and messages |
| `evals/` | Test cases. Run them with `claude plugin eval . --scaffold --allow-tools Write Edit` |

## License

MIT, as for the rest of this repository.
