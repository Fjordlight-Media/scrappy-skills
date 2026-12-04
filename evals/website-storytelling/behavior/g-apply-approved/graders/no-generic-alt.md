---
type: regex
pattern: 'alt="(image|photo|picture)[^"]*"'
flags: i
match: not_contains
target: { source: file, path: src/pages/index.astro }
---
