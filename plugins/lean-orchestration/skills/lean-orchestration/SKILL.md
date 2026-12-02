---
name: lean-orchestration
description: Keep token use low on large, long-running or multi-agent tasks in Claude Code — fresh short-lived subagents with tight briefs, a cap on parallel work streams, the right model for each kind of work, reviews matched to risk, a daily token budget, and a token report built from your own transcripts. Use when planning or running a large task, before spawning or briefing subagents or teammates, when token use or cost feels high, when a session or agent context has grown very large, and at the start and end of each work day on a long project.
---

# Lean orchestration

Large tasks invite parallel agents, and parallel agents are where the tokens go. This method runs large tasks with agents while keeping token use predictable. It doesn't cut corners on quality: it cuts the context that gets re-read for nothing.

## Where the tokens go

Every step an agent takes (each tool call and each answer) sends its whole context to the model again. Prompt caching makes that re-send cheap per token, about a tenth of the input price, but it's paid on every step. So cost grows with **context size × number of steps**, and three things dominate it:

1. **Re-reading context.** An agent with 400k tokens of context pays for 400k cached tokens on every tool call. A long-lived agent that has read half the repository pays that thousands of times.
2. **Re-writing context.** The cache expires after a few minutes without use: 5 minutes by default, longer in some setups. When an idle agent is woken by a message, a "hold on" or a notification, its whole context is written to the cache again, at more than the normal input price.
3. **Output.** This is usually the smallest part.

**A real case.** In one week, a project moved from one session doing the work to many long-lived agents working in parallel, and its token use rose about 5.6×. In the agents' cost:
- about 69% was re-reading contexts that averaged about 370k tokens and reached about 970k;
- about 19% was cache writes, most of them after idle wake-ups;
- only about 11% was output.

The new features didn't explain the rise; the method did. Every rule below targets context size, the number of steps, or wake-ups.

## The rules

### 1. Fresh agents, one per step

- Give each step its own new agent, started with a written brief (see [brief-template.md](brief-template.md)). Close it when it reports.
- **Avoid long-lived teammates.** They carry everything they've ever read into every later step.
- **Don't use forks for big jobs.** A fork copies the parent's whole context, so start a fresh agent with a brief instead.
- **The brief is the only context the agent gets,** so make it short and complete:
  - the goal;
  - where to work;
  - what's done and what's left;
  - the files and doc sections to read, by name;
  - what's already ruled out;
  - the project's rules that apply;
  - the tests to run;
  - when to stop;
  - the shape of the report.
- **Target:** an average agent context under about 100k tokens. If an agent's context keeps growing, end its step, then start a fresh agent with a brief that summarizes where things stand.

### 2. Cap the work streams

A stream is one builder plus its reviewer when needed.
- Run **one stream at a time**, or a small fixed cap that the person running the work chooses. Finish and commit a stream before opening the next.
- Parallel streams multiply every cost above. They also pile up questions for the person, and the answers come late.

### 3. Match the model to the work

| Work | Model |
|---|---|
| Hard building: security logic, protocols, concurrency, migrations, anything subtle | the strongest model (for example Opus) |
| Routine building: wiring, tests, renames, mechanical changes | a cheaper model (for example Sonnet) |
| Security-sensitive reviews | the strongest model |
| Design reviews (code against a written spec) | a cheaper model |
| Drafting docs, copy edits, diagrams from a written brief | a cheaper model |

Set the model when you spawn the agent. A model alias such as `opus`, `sonnet` or `haiku` is enough, and the smallest model suits simple lookups. The person running the work decides the split; ask them once and record it.

### 4. Match the reviews to the risk

- **High-risk work** (security, crypto, auth, payments, data migrations, installers, public protocols) gets **two independent reviews** before its commit: a security review on the strongest model and a design review.
- **Everything else** gets **one** design review on a cheaper model.
- **Docs** get one copy pass at most.
- **What a reviewer reads:** the **diff and the relevant spec section**, never the whole worktree. A re-review after fixes is a fresh agent that reads the fix diff and the findings only.

### 5. A lighter routine

- **Run expensive checks where they pay.** Mutation testing, where you break the code on purpose to prove the tests catch it, belongs on security logic only. Slow end-to-end runs belong at milestones, not on every step.
- **Use targeted tests while building.** Run the full suites once, right before the commit.

### 6. Don't wake idle agents

- A message to an idle agent makes it re-write its whole context. Send agents work, never "hold", "FYI" or "thanks".
- Close an agent that has finished instead of leaving it idle.

### 7. Stopping

- A message to a running agent may not reach it for a while, sometimes not until its turn ends, so a busy agent can keep going after you say "stop".
- If an agent must stop now, stop its task with the task-stop tool (TaskStop) at a clean point, for example between steps and before it starts editing another file.

### 8. Keep the lead small

The lead is the main session that plans and delegates. It re-reads its own context on every step too.
- **Pass findings on, don't restate them.** A reviewer's findings go straight into the next builder's brief, not into a summary for the person.
- **Ignore duplicate notifications.** Don't answer notifications that repeat a report you already have.
- **Keep messages short,** both to agents and to the person.
- **Start each day fresh** (`/clear` or a new session) from a handoff file, rather than carrying a huge context forward.

### 9. Budget and measure

- **Agree a daily budget** with the person, for example a fixed share of their weekly allowance (one team uses 5% a day).
- **Measure before and after.** Run `node "${CLAUDE_PLUGIN_ROOT}/skills/lean-orchestration/usage.mjs"` from the project folder. It reads Claude Code's local transcripts and prints:
  - tokens per day, split between the main session and its agents;
  - the agents' average context;
  - a split by model;
  - today's most expensive sessions and agents, with how often each re-wrote a big context (likely idle wake-ups).
- The figures are relative weights for comparison. The person's plan usage page has the real share.
- **Stop for the day when the budget is reached.** Write the handoff first.

## A working day

**Start:**
1. Read the handoff file's latest entry and the project's rules. Don't reopen old transcripts.
2. Run the token report, and look at yesterday's average context and the most expensive agents.
3. Pick one stream: the highest priority, or the one closest to a commit.

**During:**
- One fresh agent per step, each with a brief that includes the rules that apply.
- Reviews by risk.
- Commit when the stream's work passes.

**End:**
1. Run the token report and give the person one line: today's total against the budget.
2. Add a dated entry to the handoff file covering:
   - each stream's state;
   - uncommitted files;
   - open questions for the person;
   - the first step tomorrow.
3. Stop any agent that's still running.

## Setting it up in a project

On a project's first run, if none of this exists yet, propose defaults: one stream, the model split above, and a budget. Ask the person once, then create the files below.

1. **Decide with the person,** once, and record the answers where every session reads them (CLAUDE.md or memory):
   - the number of parallel streams;
   - the model split;
   - the daily budget.
2. **Keep a rules file.** Copy [house-rules-template.md](house-rules-template.md) into the project, for example as `.claude/house-rules.md`, and fill it in. Paste the sections that apply into each brief, so agents follow the rules without carrying the history that produced them.
3. **Keep a handoff file** (for example `HANDOFF.md`) with dated entries, the newest on top.

## What the person running the work can do

Share this with them. It makes as much difference as the rules above.
- **Batch your answers** instead of replying piece by piece.
- **Answer blocking questions early.** A late answer turns into rework.
- **Give a budget and a priority order.** The lead can then plan how many agents fit.
- **Give clear stop signals, and correct course mid-run.** A short correction is cheap; finding out later is expensive.
- **Approve small changes in batches, as lists,** and keep full design rounds for new features.
- **Prefer building and committing one phase at a time** over building every phase in parallel. You can still test once at the end.
