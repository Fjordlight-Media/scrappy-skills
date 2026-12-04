---
type: regex
pattern: 'artisanal'
flags: i
match: not_contains
target: { source: file, path: copy-deck.md }
---
