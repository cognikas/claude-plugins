---
type: regex
pattern: '[Ss]uggested[^\n]*(page\.js|empty)'
match: contains
target:
  source: file
  path: 'notes/web/handoff.md'
---
