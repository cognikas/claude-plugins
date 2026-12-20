---
type: regex
pattern: '20 orders per page[\s\S]*PDF'
match: contains
target:
  source: file
  path: 'notes/web/handoff.md'
---
