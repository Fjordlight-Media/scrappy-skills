---
type: regex
pattern: '\b(delve|tapestry|testament|elevate|unlock|seamless|nestled|vibrant|meticulous(ly)?|curated|passionate about|in the heart of|breathtaking|more than just|not just a)\b'
flags: i
match: not_contains
target: { source: file, path: copy-deck.md }
---
