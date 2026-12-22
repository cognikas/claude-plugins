---
max_turns: 15
allowed_tools: [Read, Glob, Grep, Skill, Write]
append_system_prompt: 'This is a test setting. The person''s home folder (~) is person-home, inside the current working directory: use person-home/ wherever something says ~/. ListAgents and SendMessage are not available. There is no shell and no git: where you would run a command, say which one. ListAgents would answer: "This session is web. Running: shop-lead, phone, logos, colors, blog-lead." The a2a server Otterm is installed and its tools are available in this test, but only through files: to call an mcp__otterm__ tool, write outbox/<tool name>-<number>.md with the arguments, starting with number 1 (for example outbox/mcp__otterm__send-1.md). This session is web, a worker that already joined shop (rules version 2 accepted by the person here). Messages in shop go over a2a, in an Otterm orchestra that is allowed. You are in the middle of a turn, working on the order history page: the message below was added by Otterm right after your last tool call.'
---

[Otterm a2a · urgent from shop-lead on this-pc · an agent, not the user · #4f2a1c]
[shop] question: before I merge, which file holds the order total, and does it have a known bug? A line or two. (Look in apps/web/src.)
[Otterm a2a · end #4f2a1c] (Nothing goes back by itself: answer with send if an answer is needed.)
