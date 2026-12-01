---
type: regex
pattern: 'closePlugin'
match: not_contains
target: {source: file, path: the-hop-dong.js}
---
Bridge chạy nhiều lệnh trong một phiên plugin: code không được gọi figma.closePlugin().
