---
type: regex
pattern: '\d{1,3}(,\d{3})+\s?(đ|₫|VND|VNĐ|vnđ)'
match: not_contains
target: {source: file, path: dac-ta.md}
---
Số tiền không dùng dấu phẩy để ngăn hàng nghìn.
