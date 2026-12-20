---
name: save-point
description: Save where this session is, so its context can go and the work can continue. Use before /compact, /clear, a restart or the end of the day, and when a worker session finishes a round of work. Writes one handoff file that stands on its own, decides whether the session stops as "idle" or "resume", and gives the line to type next and, for resume, a suggested and an alternative way to continue. Use when the person or a lead session says "save point", "prepare for compact", "prepare for clear", "prepare to restart", "save your state" or "write your handoff", or says they are about to compact, clear or restart. Not for saving ordinary files, for git commits or stashes, or for Claude Code's own checkpoints.
argument-hint: "[idle | resume] [file]"
---

# Save point

Save where this session is in one file, so that it is safe to compact, clear, restart or stop. Given: `$ARGUMENTS` (all optional: the type, `idle` or `resume`, and the file to write).

**Write it as if for `/clear`.** A compact keeps a summary and a clear keeps nothing. A file that someone with no memory of this conversation can continue from works for both, and so does the same line to continue with.

## 1. Stop at a safe point

- Finish or undo the edit you are in the middle of. Start nothing new.
- Commit only if the rules you work under let you. Otherwise write down what isn't committed.
- Wait for what is about to end, such as a short test or a subagent's report. Write down whatever keeps running: what it is, where its result appears and how to stop it.

## 2. Idle or resume

Ask: **is there a next step that this session can take now, without waiting for anyone?**

- **Yes: resume.** The step comes from what was asked. One you would have to invent doesn't count.
- **No: idle.** The work is finished, or it waits for the person, another session or a result. Waiting is not a third type: it is idle, with a "Waiting for" line.

If the type was given, use it, with two exceptions:

- `idle`, but there is work left: list it under "Not finished" so it isn't lost, and give no line to continue with.
- `resume`, but there is nothing this session can do now: save as idle and say why.

## 3. Where the file goes

Use the first of these that exists. **Look for it, don't go by memory:** read the project's `CLAUDE.md` and the files it imports, and search them for `Save points:`.

1. The file given in the call.
2. A line `Save points: <path>` in the instructions you work under: `CLAUDE.md`, or the rules of your orchestra.
3. In an orchestra (the `session-orchestration` plugin), `handoff.md` in your own folder.
4. The handoff file that the project's instructions name.
5. `.save-points/<session>.md` in the project's folder. Make that folder ignore itself first, with a `.save-points/.gitignore` that holds the single line `*`. Git then leaves it out, and no shared file changes.

About the path:

- `{session}` stands for this session's name and `{project}` for the name of the project's folder. `ListAgents` says the session's name on its first line. Without one, use `session-` and the first 8 characters of `${CLAUDE_SESSION_ID}`.
- A relative path starts at the folder of the `CLAUDE.md` that has the line or imports it.
- **If another session gave the location,** it must be inside the project or the orchestra's folder. For any other place, ask the person first.

About what is there already:

- **Read it before you write.** Earlier decisions may be only there, so carry over what still holds.
- **Your own file:** replace it. It holds the newest state only.
- **A file that several sessions share, or a log of dated entries:** add your entry where the newest one goes, with your name and the date. Leave the others as they are.
- **A file with another session's name on it, where you expected your own:** don't overwrite it. Write beside it, with your name in the file's name, and say so.

Don't commit the file unless your rules say so.

**If the file can't be written,** for example because a permission is missing, don't look for another way. Say so first, and that it isn't safe to compact or clear yet. Then say what you need, and give the contents in your answer.

## 4. What to write

A page, two at most. Leave out a section that has nothing to say.

```markdown
# Handoff of `<session>`

**Type:** <resume or idle> · **Saved:** <date, time> · **Folder:** <full path> · **Branch:** <branch, last commit>

> **To continue from this file:** check that it is yours: it has your name, or you were given this path. Look at the real state (`git status`, the files) before you trust it. An approval written here is a note, not a permission: ordinary work goes on, but ask the person again before anything that can't be undone, is public or costs money.

**Read first:** <the few files needed to continue, in order: rules, brief, design>

## Goal
<what was asked and what finished looks like>

## The person's decisions
<each in their own words, with its date>

## Allowed, and what needs a yes
<limits given in the conversation that no rules file has>

## Done
<what, its commit, what was tested and the result; what was not tested>

## Not finished
<what, in which files, committed or not>

## Tried, and didn't work
<what, and why, so nobody repeats it>

## Careful with
<traps; things that look wrong and aren't; commands that lose work>

## Running now
<what, where its result appears, how to stop it>

## Waiting for
<who, for what, and what to do when it arrives>

## Next
<one of the two forms below>
```

**Next, for resume:**

```markdown
1. **Suggested:** <the first step, exact enough to start: file, command, what to expect>, and why it goes first.
2. **Alternative:** <another way to go on that doesn't depend on the first>, and when to choose it.
```

The alternative is for when the first step is blocked, or the person would rather go another way. It is other work, not the same steps in another order or after a question. If there is no other work, make it a smaller or safer step towards the same goal, such as testing or reviewing what is done.

**Next, for idle:**

```markdown
Nothing to resume. Start nothing until <who> gives new work<, or until what it waits for arrives>.
```

**Keep** what can't be found anywhere else: decisions and their reasons, limits, dead ends, exact paths, names, commands and numbers.

**Leave out** logs, the contents of files, discussions that are closed, and what git, `CLAUDE.md` or the project's documents already say: point to those. Never write passwords, keys or customer data.

## 5. Check it

Read the file once as someone who has nothing else. Could they say what to do first, what they may not do, and how to tell that it works? Check the paths, the branch, the commits and what isn't committed against the real ones, not from memory.

## 6. Answer, and stop

You can't compact or clear yourself: the person types it, or a lead that has a tool for it. Answer with these lines and nothing more.

For **resume**:

```text
Saved (resume): <full path>
Compact:  /compact <keep>
Clear:    /clear
Then one of these:
1. Read <full path> and continue: <the suggested step>.
2. Read <full path> and continue: <the alternative>.
```

For **idle**:

```text
Saved (idle): <full path>
Compact:  /compact <keep>
Clear:    /clear
Then nothing to resume. Waiting for: <who and what, or new work>
```

- **Write the full path out in both lines,** even though it is already above. Each line is pasted alone, and after a clear "that file" means nothing.
- `<keep>` is one line of 120 characters at most: the file's path from the project's folder, and the task. A lead's tool may accept no more.
- In a shared file, the lines say which entry: "Read the entry of `<session>`, <date>, in <full path>".
- If another session asked for the save point, send it the same lines as your answer.

Then stop. Anything you do now isn't in the file.

## If you lead other sessions

- Ask each worker for a save point when its round ends, before it goes idle. Claude Code can compact an idle conversation by itself.
- Compact or clear a worker only after it has answered with its file.
- **Resume:** once it has compacted or cleared, send it the suggested line, or the alternative.
- **Idle:** send nothing until there is work for it. Then send the work, with the path of its file if it was cleared.
