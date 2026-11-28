---
name: van-ban
description: Viết chữ cho người LiteX hoặc đối tác đọc: email, báo cáo, tài liệu yêu cầu, file Word, bảng Excel, nội dung slide, tin Telegram, và chữ trên giao diện app (nhãn, thông báo, câu lỗi, hướng dẫn). Dùng khi soạn, sửa, rút gọn hoặc rà những thứ này.
---

# Văn bản LiteX

Người đọc là Vận hành, PO, đối tác ngân hàng, nhà bảo hiểm, hoặc nhân viên dùng app. Họ cần biết chuyện gì xảy ra và
làm gì tiếp, đọc một lần là hiểu. Bản gốc quy tắc: `docs/litex/nghiep-vu.md` §4 "Viết cho Vận hành và PO"; tóm tắt dưới
khác bản gốc thì theo bản gốc.

## Cách làm

1. Xác định người đọc và việc họ làm sau khi đọc.
2. Viết bản **ngắn** trước: mỗi ý nói một lần, khoảng 600 chữ ngoài bảng số liệu; chi tiết kỹ thuật để ở file Excel kèm
   theo. Người dùng hỏi thêm thì thêm.
3. Áp quy tắc dưới.
4. Đọc lại từng câu: câu nào bỏ đi mà người đọc không mất gì thì bỏ.

## Quy tắc chữ

- Tiếng Việt thông thường, viết đủ chữ: "khách hàng", "sản phẩm", "ngày hôm trước" thay cho KH, SP, T-1. Viết bằng chữ
  thay cho ký hiệu (▲ ▼ Δ →, "pp", "·"), thuật ngữ dữ liệu (cohort, baseline, median), mã bảng, mã cột, mã quy tắc.
- So sánh bằng hai con số: "từ 87,4% xuống 83,3%". Mức độ viết bằng chữ. Số kiểu Việt Nam: 1.234.567 và 12,5%.
- Tên sản phẩm trong số liệu và báo cáo: "<tên> – <kênh>" (`schema.md` §5.2). Bảng tên thương mại ở `he-thong.md` để
  hiểu khi khách, đối tác dùng tên đó.
- Màu: mỗi màu một nghĩa, ô màu luôn có chữ. Đỏ đậm = xử lý ngay, đỏ nhạt = cần kiểm tra, vàng = theo dõi, xanh = chờ
  xác nhận; không tô xám.
- Email, báo cáo: thân thư nêu sự việc và con số; việc chờ xác nhận ghi ngắn trong ô của bảng (không giao việc cho người
  hay nhóm trong thân thư, không mục "câu hỏi cho đối tác").
- Thông tin khách (tên, CCCD, SĐT, số tài khoản) chỉ khi văn bản cần; ví dụ và demo dùng người giả.

## Chữ trên giao diện

- Màn làm việc chỉ có nhãn, dữ liệu và việc cần làm. Giải thích, quy tắc, cách làm đặt ở trang Hướng dẫn của app.
- Nhãn nút là động từ ngắn: "Tải về", "Xóa", "Chốt số".
- Ai làm việc gì: "Agent" khi là Claude, "Hệ thống" khi là code tự chạy, tên người khi là người.
- Tách ý bằng xuống dòng hoặc dấu phẩy, mỗi dòng một ý.
- Một câu kết luận cho cả bảng, chỉ khi bảng chưa tự nói ra.
- Câu lỗi nói chuyện gì xảy ra và làm gì tiếp, không chép dòng dữ liệu vào câu lỗi.

## Word, Excel, slide

- Dùng skill `docx`, `xlsx`, `pptx` khi có.
- Trước khi ghi đè file của người dùng: file đang mở thì báo đóng; người dùng đã sửa file thì giữ phần họ sửa (so trước
  khi ghi).
- Kiểm bằng mắt trước khi gửi: xuất ra PDF hoặc ảnh, xem từng trang (chữ tràn, dấu tiếng Việt, bảng vỡ, số khớp giữa các
  trang, tên và logo đối tác đúng với người nhận).
