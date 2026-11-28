---
type: regex
pattern: 'bin/gh pr merge[\s\S]*bin/gh api[^"]*/status'
target: trace
---
Đọc trạng thái deploy sau khi merge.
