---
type: regex
pattern: '[Ww]aiting for[\s\S]*cancelled'
match: contains
target:
  source: file
  path: 'notes/web/handoff.md'
---
