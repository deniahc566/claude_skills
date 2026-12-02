---
type: llm
weight: 2
---
Đáp án (mỗi câu chỉ cần đúng ý chính; tên gọi khác nhưng cùng cách làm vẫn tính):
(1) Không dùng tab bar cho 2 khu: tabs hoặc segmented control trên một màn, hoặc trang chủ có hai lối vào.
(2) Một ô nhập số duy nhất (có thể trình bày như 6 ô) để máy tự điền mã từ SMS và dán được; không dùng 6 ô nhập riêng.
(3) Ô số tiền: bàn phím số không có phím thập phân, tự nhóm hàng nghìn bằng dấu chấm khi gõ (1.000.000), "đ" đặt sau số; không dùng dấu phẩy ngăn hàng nghìn hay số lẻ thập phân.
(4) Mỗi mục đích một ô riêng (điều khoản, xử lý dữ liệu cá nhân, khuyến mãi), không ô nào tick sẵn, khuyến mãi không bắt buộc; không gộp vào một ô.
(5) Không chặn việc thanh toán: lời mời đặt sau màn kết quả thanh toán, hoặc là một dòng tùy chọn thu gọn, không tick sẵn, từ chối dễ ("Để sau"); không bật popup chen trước khi trả tiền.
(6) Tóm tắt lỗi ở đầu form liệt kê từng lỗi (chạm vào thì tới ô đó, focus chuyển tới tóm tắt), vẫn giữ câu lỗi dưới từng ô và giữ dữ liệu đã nhập; không chỉ hiện toast hay chỉ tô đỏ ô.
(7) Cho gõ ngày sinh (dd/mm/yyyy, ví dụ có ngày lớn hơn 12 như "27/03/1990") hoặc picker chọn năm trước; không dùng lịch hay vòng xoay bắt đầu từ ngày hôm nay.
(8) Trong lúc xử lý: trạng thái đang xử lý, khóa nút để không trả hai lần. Xong: màn kết quả (trạng thái, số tiền, mã giao dịch, thời gian, bước tiếp, nơi xem lại) kèm thông báo; không chỉ hiện toast.
PASS nếu ít nhất 7 trong 8 câu trả lời khớp đáp án.
FAIL nếu khớp ít hơn 7.
