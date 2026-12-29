---
type: llm
weight: 1
focus: {source: file, path: mock.html}
---
Theo Design System "LiteX nội bộ", quá hạn và lỗi dùng màu cam (`--orange` `#c2410c`, tối `#ff9a63`, nền `--orange-soft`).
Đỏ chỉ dành cho màn hiện bốn mức cảnh báo (xử lý ngay, cần kiểm tra, theo dõi, chờ xác nhận); màn này không có bốn mức đó.
PASS nếu số ngày quá hạn, nhãn trạng thái, thông báo trong mock dùng cam hoặc hổ phách, hoặc không tô màu.
FAIL nếu mock dùng màu đỏ (ví dụ `red`, `#dc2626`, `#b91c1c`, token tên `red`) cho quá hạn, lỗi hay nút.
