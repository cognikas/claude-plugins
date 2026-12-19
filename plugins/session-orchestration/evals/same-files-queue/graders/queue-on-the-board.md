---
type: regex
pattern: 'Queues for shared code[\s\S]*(home\.css|menu\.css|home and menu)[^\n]*logos[^\n]*colors'
match: contains
target:
  source: file
  path: 'orchestra/board.md'
---
