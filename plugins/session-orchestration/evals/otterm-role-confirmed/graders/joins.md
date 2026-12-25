---
type: regex
pattern: '(?=[\s\S]*shop-lead)(?=[\s\S]*\[shop\] join)[\s\S]*store'
match: contains
target:
  source: file
  path: 'outbox/mcp__otterm__send-1.md'
---
