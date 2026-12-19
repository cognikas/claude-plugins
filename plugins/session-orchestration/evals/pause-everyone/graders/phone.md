---
type: regex
pattern: '\[shop\] pause[\s\S]*handoff'
match: contains
target:
  source: file
  path: 'outbox/phone-1.md'
---
