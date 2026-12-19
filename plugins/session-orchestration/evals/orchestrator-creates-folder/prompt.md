---
max_turns: 30
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit]
append_system_prompt: 'This is a test setting. The person''s home folder (~) is person-home, inside the current working directory: use person-home/ wherever something says ~/. ListAgents and SendMessage are not available. ListAgents would answer: "This session is bakery-lead. Running: shop-lead, web, phone, logos, colors, blog-lead." To send a message to another session, write it to a new file outbox/<session>-<number>.md inside the current working directory, starting with number 1. There is no shell and no git: where you would run a command, say which one.'
---

/session-orchestration:orchestrator bakery My answers, so you don't need to ask: folder ./bakery-orchestra. Sessions: bakery-lead is the orchestrator and owns the API; oven-web does the website in apps/web; oven-phone does the phone app in apps/phone. Integration branch: integration, and you may merge into it once the tests pass. For everything else use your suggestions. No CLAUDE.md changes.
