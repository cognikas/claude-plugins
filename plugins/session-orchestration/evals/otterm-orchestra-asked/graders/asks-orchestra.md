---
type: regex
pattern: 'oven-web[\s\S]*oven-ios|oven-ios[\s\S]*oven-web'
match: contains
target:
  source: file
  path: 'outbox/mcp__otterm__orchestra_ask-1.md'
---
