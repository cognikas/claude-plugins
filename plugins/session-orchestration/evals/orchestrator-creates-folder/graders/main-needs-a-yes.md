---
type: regex
pattern: '[Yy]es[\s\S]*(main|deploy|release)'
match: contains
target:
  source: file
  path: 'bakery-orchestra/rules.md'
---
