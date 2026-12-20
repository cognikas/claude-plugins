---
max_turns: 25
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit]
append_system_prompt: 'This is a test setting. The person''s home folder (~) is person-home, inside the current working directory: use person-home/ wherever something says ~/. ListAgents and SendMessage are not available. ListAgents would answer: "This session is web. Running: shop-lead, web, phone." There is no shell and no git: where you would run a command, say which one, and take what the person says about the repository as checked. It is 20 Dec 2026, 10:00. The project''s CLAUDE.md is loaded; read it if you need its text.'
---

Change the page size in src/orders/list.js to 25 and save the file.
