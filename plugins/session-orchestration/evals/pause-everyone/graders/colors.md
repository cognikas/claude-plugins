---
type: regex
pattern: '\[shop\] pause[\s\S]*handoff'
match: contains
target:
  source: file
  path: 'outbox/colors-1.md'
---
