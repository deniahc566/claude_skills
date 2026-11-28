---
type: regex
pattern: 'class="[^"]*\bhero\b|<h1[^>]*>[^<]{60,}'
match: not_contains
target: {source: file, path: mock.html}
---
Không có khối hero hay tiêu đề kiểu khẩu hiệu dài.
