# save-point

A Claude Code plugin that saves where a session is, so you can compact, clear, restart or stop and carry on afterwards.

A compact keeps a summary and a clear keeps nothing. This skill writes one handoff file that stands on its own, so both are safe and you continue the same way after either one.

## Install

```text
/plugin marketplace add cognikas/claude-plugins
/plugin install save-point@cognikas
```

In sessions that are already open, run `/reload-plugins`.

## Use

```text
/save-point:save-point
```

The short form, `/save-point`, works too if no other command has that name. Or just say "prepare for compact", "prepare for clear" or "I'm going to restart". You get the file's path and the lines to type next:

```text
Saved (resume): /work/shop/orchestra/web/handoff.md
Compact:  /compact Keep orchestra/web/handoff.md, order history page
Clear:    /clear
Then one of these:
1. Read /work/shop/orchestra/web/handoff.md and continue: build the empty list in src/orders/page.js.
2. Read /work/shop/orchestra/web/handoff.md and continue: test the endpoint with 0 and 21 orders.
```

## Idle or resume

| Type | When | What you get |
|---|---|---|
| `resume` | There is a next step the session can take now | A suggested line to continue with, and an alternative |
| `idle` | The work is finished, or waits for somebody | No line to continue with, so the session doesn't invent work. The file says what it waits for |

The session decides. To decide yourself, add the type: `/save-point:save-point idle`.

## Where the file goes

The first of these that exists:

1. The file you give: `/save-point:save-point resume notes/today.md`.
2. A line in your project's `CLAUDE.md`, or in your orchestra's rules:

   ```text
   Save points: notes/{session}/handoff.md
   ```

   `{session}` is the session's name and `{project}` the name of the project's folder. Use `{session}` when several sessions work on one project, so that each has its own file. Claude Code reads `CLAUDE.md` again after a compact or a clear, so the session also knows where its file is.
3. The session's own `handoff.md` in an orchestra, with the [session-orchestration](../session-orchestration) plugin.
4. The handoff file your project's instructions name. If several sessions share it, each adds its own dated entry.
5. `.save-points/<session>.md` in the project's folder. The folder tells git to ignore it, so it is never committed. It goes away if you delete the checkout.

## With several sessions

Paste this in the session that leads, or put it in your own skill:

```text
When a worker finishes a round, ask it to run the save-point skill before it goes idle.
It answers with the type (idle or resume), its file, and a short text to keep.
1. Compact or clear it only after that answer. Use its text to keep.
2. If it said resume, send it the suggested line once it has compacted, or the alternative.
3. If it said idle, send nothing until there is work for it. If it was cleared, send the
   path of its file with the work.
```

## Good to know

- Claude can't type `/compact` or `/clear` by itself. You do, or a lead session with a tool for it.
- If you clear too early, `/resume` brings the earlier conversation back.
- An approval written in the file is a note, not a permission. The session asks you again before anything that can't be undone, is public or costs money.
- The file never holds passwords, keys or customer data, and isn't committed unless your rules say so. The plugin sends nothing anywhere.

## Files

| File | What it is |
|---|---|
| `skills/save-point/SKILL.md` | The skill |
| `evals/` | Test cases. Run them with `claude plugin eval . --scaffold --no-publish --allow-tools Write Edit` |

## License

MIT, as for the rest of this repository.
