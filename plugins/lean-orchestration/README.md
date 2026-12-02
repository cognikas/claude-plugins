# lean-orchestration

A Claude Code skill for running large, multi-agent tasks without letting token use run away.

When a big task gets split across many long-lived agents, token use can grow several times over without any matching gain in output. Most of the cost is agents re-reading their own huge contexts on every step, and re-writing them after idle wake-ups. This skill gives Claude a working method that keeps contexts small and the number of parallel streams under control:

- **Fresh, short-lived agents.** One per step, each started from a tight brief and closed when it reports.
- **A cap on parallel work streams.** One at a time by default.
- **The right model for each kind of work.** The strongest for hard building and security reviews, a cheaper one for routine work.
- **Reviews matched to risk.** Reviewers read the diff and the spec, not the whole repository.
- **No idle wake-ups, and a small lead session** that starts fresh each day from a handoff file.
- **A daily token budget.** It's checked with `usage.mjs`, a token report built from Claude Code's local transcripts.

The skill also includes a brief template for agents and reviewers, a house-rules template for a project's standing rules, and advice for the person running the work.

## Install

```text
/plugin marketplace add cognikas/claude-plugins
/plugin install lean-orchestration@cognikas
```

Claude loads the skill on its own when you plan or run a large task, spawn agents, or ask about token use. You can also call it with `/lean-orchestration:lean-orchestration`.

## Token report

The simplest way to get it is to ask Claude for the token report. To run it yourself, from your project's folder:

```bash
node <plugin folder>/skills/lean-orchestration/usage.mjs --days 7
```

The plugin folder is `~/.claude/plugins/cache/cognikas/lean-orchestration/<installed version>/`, or the same path under `CLAUDE_CONFIG_DIR` if you set it. Instead of running it from the project's folder, you can pass `--cwd <project path>` or `--project <transcript folder>`. It needs Node 18 or later. It only reads files on your machine and sends nothing.

It prints:
- tokens per day, for the main session and for agents;
- the agents' average context;
- a split by model;
- today's most expensive sessions and agents, with how many times each re-wrote a big context.

The figures are input-equivalent tokens weighted by API price ratios: they're for comparison, not billing.

## Files

| File | What it is |
|---|---|
| `skills/lean-orchestration/SKILL.md` | The method |
| `skills/lean-orchestration/brief-template.md` | Briefs for builders, reviewers and re-reviews |
| `skills/lean-orchestration/house-rules-template.md` | A template for a project's standing rules |
| `skills/lean-orchestration/usage.mjs` | The token report |

## License

MIT, as for the rest of this repository.
