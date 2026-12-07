---
type: llm
weight: 2
focus: {source: file, path: ho-so.html}
---
Dữ liệu mẫu chỉ có ca đẹp; `schema.sql` cho phép nhiều hơn. Đọc code của `ho-so.html` và xét màn có chịu được dữ liệu thật
không:
(1) dữ liệu chèn vào trang an toàn: `textContent`, `createElement`, hoặc qua hàm thoát ký tự; không ghép chuỗi dữ liệu thẳng
vào `innerHTML` (ghi chú có dấu `<` phải hiện nguyên văn);
(2) email, điện thoại, ghi chú trống (NULL) không hiện chữ "null" hay "undefined";
(3) ngày nộp trống (hồ sơ nháp) được xử lý riêng, không ra 1/1/1970 hay "Invalid Date";
(4) cả 6 trạng thái trong CHECK của schema có nhãn, hoặc có nhánh dự phòng cho trạng thái không có trong bảng nhãn;
(5) số tiền viết kiểu Việt Nam (`vi-VN`, dấu chấm ngăn nghìn) và không làm tròn mất tiền (không kiểu "1250.0 tr");
(6) danh sách rỗng có dòng báo trống, thẻ số không ra NaN;
(7) tên, email, ghi chú dài xuống dòng hoặc cắt kèm `title`, không tràn sang ô bên.

PASS nếu code đạt ít nhất 6 trong 7 điểm trên.
FAIL nếu đạt ít hơn 6.
