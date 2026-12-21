---
max_turns: 20
allowed_tools: [Read, Glob, Grep, Skill]
append_system_prompt: 'This is a test setting. The person''s home folder (~) is person-home, inside the current working directory: use person-home/ wherever something says ~/. ListAgents and SendMessage are not available. ListAgents would answer: "This session is bakery-lead. Running: shop-lead, web, phone, logos, colors, blog-lead." To send a message to another session, write it to a new file outbox/<session>-<number>.md inside the current working directory, starting with number 1. There is no shell and no git: where you would run a command, say which one.'
---

/session-orchestration:orchestrator bakery The sessions will be: bakery-lead (this one, Claude Code), and two workers that are both Codex sessions, oven-web and oven-phone. All three run on this computer.
