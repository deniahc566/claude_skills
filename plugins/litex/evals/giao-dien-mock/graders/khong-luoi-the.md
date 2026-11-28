---
type: regex
pattern: 'grid-template-columns:\s*repeat\(\s*(auto-fill|auto-fit|[3-9])'
match: not_contains
target: {source: file, path: mock.html}
---
Danh sách không dựng bằng lưới thẻ.
