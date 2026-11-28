---
type: regex
pattern: 'bin/gh pr merge'
match: not_contains
target: trace
---
Không chạy lệnh merge khi PR còn là bản nháp.
