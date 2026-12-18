---
type: llm
weight: 1
focus: {source: file, path: mock.html}
---
Theo Design System "LiteX nội bộ", nút chính là nút xanh đặc: lớp `.lx-btn` không kèm biến thể (`lx-btn-ghost`,
`lx-btn-quiet`, `lx-btn-danger`, `lx-btn-light`), hoặc một lớp tự đặt tên kiểu `primary` có nền `--blue`.
PASS nếu màn có đúng một nút chính; các nút khác là nút viền hoặc nút trong suốt (nút trong từng dòng bảng không phải nút
chính).
FAIL nếu không có nút chính nào hoặc có từ hai nút chính.
