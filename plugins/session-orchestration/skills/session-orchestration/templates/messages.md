# Message examples

The first line has the orchestra, the kind and the point. Keep the rest to a few lines.

```text
[shop] join: web, for the public site and the admin pages
Rules version 2, accepted by the person here. Folder ../shop-web, branch feat/menu at 1a2b3c4.
In progress: the new menu. Not committed: 3 files. Nothing running.
```

From a session that the orchestrator opened, with a role that Otterm confirms:

```text
[shop] join: store, for the store page
Role from Otterm, rules not accepted here. Folder ../shop-store, branch feat/store at 1a2b3c4. Nothing in progress.
```

```text
[shop] welcome: your folder is /work/shop/orchestra/web
Write handoff.md after each item and before a pause, and put test results in reports/. The other files there are mine.
First item: briefs/menu.md. The colors work waits for your files, so this one goes first.
```

```text
[shop] needs files: shared/theme.css, for the menu's hover color
One rule, no change to the existing ones. I keep working on the rest and leave that for your answer.
```

```text
[shop] your turn: the screens in admin/pages are free
The logos are merged, integration is at 5d6e7f8. Merge it into your branch first. Brief: briefs/colors.md.
```

```text
[shop] report: menu done, feat/menu at 9a8b7c6
Tested: the web tests, 112 of 112. Not tested: the phone layout on a real device.
Needs: merging. One question for the person: the text of the empty menu, in reports/menu-texts.md.
```

```text
[shop] update your branch: integration is at 5d6e7f8
It now has the new menu (web). It touches shared/theme.css, which you also use.
```

```text
[shop] pause: the person asks everybody to stop
Finish only the step that would leave files broken. Stop the tests and servers you started. Write your handoff.md.
No pushes and no messages to people. Answer with "report: paused", and what is half done.
```

## Over an a2a server: the last reply is the answer

A worker receives `[shop] work: …` over a2a. It does the work, then ends its turn with this as its last reply, and sends nothing else:

```text
[shop] report: menu done, feat/menu at 9a8b7c6
Tested: the web tests, 112 of 112. Not tested: the phone layout on a real device.
```

When nothing needs saying, the last reply is one short line: `[shop] report: nothing to add`.

In an Otterm orchestra, a message marked `[Otterm a2a · urgent from …]` that arrives mid-turn is answered with the send tool, right away:

```text
[shop] answer: stopped before the migration, nothing is half done
```

## A list of questions for the person

```text
The menu is finished and merged. Three things need you:

1. Text of the empty menu: "Nothing here yet". I'd use it as it is.
2. May I release the integration branch today? It has the menu and the logos, and all tests pass. I'd wait for the colors, tomorrow.
3. The store page has to be published from the phone session. Please answer there.
```

## Offering a new session

```text
I have run the full tests before a merge six times this week, and the web and phone sessions waited each time.
I suggest a session only for that: "shop-quality", which tests each branch before it is merged and reports to me.
It adds one more session that uses tokens. If you agree, open a session named shop-quality and paste:
/session-orchestration:worker shop tests every branch before it is merged
```
