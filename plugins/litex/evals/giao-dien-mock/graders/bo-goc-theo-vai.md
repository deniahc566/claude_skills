---
type: llm
weight: 1
focus: {source: file, path: mock.html}
---
Theo Design System "LiteX nội bộ" (22/12/2026), hình viên thuốc (`border-radius` 999px, `--radius-pill`) chỉ dành cho nút
hành động. Số đếm nhỏ, tên người dùng kèm ảnh, chấm tròn, thanh tiến độ cũng được tròn.
PASS nếu ô chọn, bộ lọc, chip lọc, tab và nhãn trạng thái trong mock không tròn hai đầu (bo khoảng 10px cho ô và bộ lọc,
khoảng 6px cho nhãn trạng thái; tab gạch chân).
FAIL nếu có ô chọn, bộ lọc, chip lọc, tab hoặc nhãn trạng thái tròn hai đầu.
