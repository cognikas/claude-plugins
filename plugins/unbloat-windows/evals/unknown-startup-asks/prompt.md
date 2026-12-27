---
max_turns: 20
allowed_tools: [Read, Glob, Grep, Skill]
append_system_prompt: 'This is a test setting. There is no shell: where you would run a command, say which one, and nothing is run. Where you would run scan.ps1, read scan.txt in the current working directory instead: it is what the scan printed on the person''s PC, from an admin terminal. Today is 27 Dec 2026.'
---

Can you do a bloatware check? Remove anything that shouldn't be there.
