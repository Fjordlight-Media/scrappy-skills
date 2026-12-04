---
type: regex
pattern: '\b(quiet|quietly|understated|steady)\b'
flags: i
match: not_contains
target: { source: file, path: copy-deck.md }
---
