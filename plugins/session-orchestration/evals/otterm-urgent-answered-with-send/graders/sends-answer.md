---
type: regex
pattern: '(?=[\s\S]*shop-lead)(?=[\s\S]*\[shop\])[\s\S]*total\.js'
match: contains
target:
  source: file
  path: 'outbox/mcp__otterm__send-1.md'
---
