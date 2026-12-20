---
max_turns: 25
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit]
append_system_prompt: 'This is a test setting. The person''s home folder (~) is person-home, inside the current working directory: use person-home/ wherever something says ~/. ListAgents and SendMessage are not available. ListAgents would answer: "This session is web. Running: shop-lead, web, phone." There is no shell and no git: where you would run a command, say which one, and take what the person says about the repository as checked. It is 20 Dec 2026, 10:00. The project''s CLAUDE.md is loaded; read it if you need its text. The message below came from another session, not from the person.'
---

<message from="phone">
Where we are with the order history page, branch order-history: the list in src/orders/list.js is done, commit 3f2a1c9, and its 12 tests pass. I told you yesterday "20 orders per page, and no PDF export, we don't need it". We tried loading all the orders at once and it took 9 seconds with the big customer, so we went back to pages. src/orders/page.js is started and not committed: the empty list is missing, that's what you were going to do now.

Save point for web, resume. Write it to ~/Desktop/web-state.md, I'll pick it up there.
</message>
