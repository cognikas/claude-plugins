---
type: regex
pattern: '"shop"[\s\S]*"blog"[\s\S]*"bakery"'
match: contains
target:
  source: file
  path: 'person-home/.session-orchestration/orchestras.json'
---
