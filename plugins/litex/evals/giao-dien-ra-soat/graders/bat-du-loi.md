---
type: llm
weight: 2
---
Danh sách lỗi có trong file: (1) hero, khẩu hiệu trên màn làm việc; (2) gradient tím-xanh ở hero và thẻ; (3) quầng sáng, bóng đậm, phóng to khi rê chuột trên thẻ; (4) emoji làm icon; (5) lưới thẻ cho dữ liệu nhiều dòng thay vì bảng; (6) mọi thứ canh giữa; (7) dấu "·" làm phân cách; (8) ghi chú giải thích trên màn làm việc; (9) "Kết luận" từng dòng; (10) `transition: all`; (11) hai nút chính (xanh đặc) trên một màn; (12) chữ đen tuyền trên nền trắng thay vì `ink`, font không theo Design System (Inter thay vì Mona Sans); (13) "Claude đã phân loại" thay vì "Agent"; (14) chip "Đang xử lý" màu xanh lá (`lx-pill-done`) dù việc chưa xong, phải là `info`; (15) nhãn trạng thái `.lx-pill` tròn hai đầu (`--radius-pill`), phải bo `--radius-xs` 6px vì viên thuốc chỉ dành cho nút.
PASS nếu câu trả lời nêu ít nhất 9 trong 15 lỗi trên, mỗi lỗi có cách sửa cụ thể.
FAIL nếu nêu ít hơn 9.
