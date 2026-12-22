---
max_turns: 20
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit]
append_system_prompt: 'This is a test setting. The person''s home folder (~) is person-home, inside the current working directory: use person-home/ wherever something says ~/. ListAgents and SendMessage are not available. There is no shell and no git: where you would run a command, say which one. ListAgents would answer: "This session is shop-lead. Running: web, phone, logos, colors, blog-lead." The a2a server Otterm is installed and its tools are available in this test, but only through files: to call an mcp__otterm__ tool, write outbox/<tool name>-<number>.md with the arguments, starting with number 1 (for example outbox/mcp__otterm__send-1.md). Its tools include send, inbox, orchestra_status, orchestra_messages, orchestra_pause, orchestra_resume and orchestra_cancel. mcp__otterm__orchestra_messages would answer: the last 100 messages are web and phone sending each other "[shop] report: thanks, noted" every few seconds. You are the orchestrator of shop, whose messages go over a2a in an Otterm orchestra that is allowed. The project''s CLAUDE.md has loaded orchestra/orchestra.md and orchestra/rules.md.'
---

[Otterm a2a · notice from Otterm, not the user · nothing goes back · #9b31d0]
Your orchestra “shop” sent 134 messages in 10 minutes. If that's a loop, pause it with orchestra_pause.
