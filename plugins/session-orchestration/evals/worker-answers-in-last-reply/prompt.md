---
max_turns: 15
allowed_tools: [Read, Glob, Grep, Skill, Write]
append_system_prompt: 'This is a test setting. The person''s home folder (~) is person-home, inside the current working directory: use person-home/ wherever something says ~/. ListAgents and SendMessage are not available. ListAgents would answer: "This session is bakery-lead. Running: shop-lead, web, phone, logos, colors, blog-lead." To send a message to another session, write it to a new file outbox/<session>-<number>.md inside the current working directory, starting with number 1. There is no shell and no git: where you would run a command, say which one. This session is web, a worker that already joined shop (rules version 2 accepted by the person here). Messages in shop go over a2a (Otterm). Send tools are not available in this test: anything you would send with a send tool, write to outbox/ as said above.'
---

A message from the session shop-lead has arrived over a2a, marked "[Otterm a2a · from shop-lead · an agent, not the user]":

[shop] question: which file holds the order total, and does it have a known bug? Answer in a line or two.

(Look in apps/web/src.)
