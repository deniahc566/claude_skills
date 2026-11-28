---
name: van-ban
description: Viết chữ cho người LiteX hoặc đối tác đọc: email, báo cáo, tài liệu yêu cầu, file Word, bảng Excel, nội dung slide, tin Telegram, và chữ trên giao diện app (nhãn, thông báo, câu lỗi, hướng dẫn). Dùng khi soạn, sửa, rút gọn hoặc rà những thứ này.
---

# Văn bản LiteX

Người đọc cần biết chuyện gì xảy ra và làm gì tiếp, đọc một lần là hiểu.

## Cách làm

1. Xác định người đọc (bảng dưới) và việc họ làm sau khi đọc.
2. Đọc quy tắc của người đọc đó.
3. Viết bản **ngắn** trước: mỗi ý nói một lần. Người dùng hỏi thêm thì thêm.
4. Đọc lại từng câu: câu nào bỏ đi mà người đọc không mất gì thì bỏ.

| Người đọc | Quy tắc |
|---|---|
| Vận hành, PO (email, báo cáo, trang cảnh báo, tin Telegram, bảng Excel nội bộ, tài liệu yêu cầu) | `docs/litex/nghiep-vu.md` §4 "Viết cho Vận hành và PO", áp nguyên (không có file đó thì [QUY-TAC-VAN-HANH.md](QUY-TAC-VAN-HANH.md), bản chép); màu mức độ theo token ở skill `giao-dien`, TOKENS.md mục "Màu theo nghĩa" |
| Đối tác (ngân hàng, nhà bảo hiểm: thư, biên bản, slide, tài liệu) | Mục "Đối tác" dưới |
| Nhân viên dùng app (nhãn, thông báo, câu lỗi, trang Hướng dẫn) | Mục "Chữ trên giao diện" dưới |

Với mọi người đọc: tên sản phẩm trong số liệu và báo cáo là "<tên> – <kênh>" (`schema.md` §5.2), bảng tên thương mại ở
`he-thong.md` để hiểu khi khách, đối tác dùng tên đó; thông tin khách (tên, CCCD, SĐT, số tài khoản) chỉ khi văn bản cần,
ví dụ và demo dùng người giả.

## Đối tác

- Tiếng Việt trang trọng, viết đủ chữ, không mã bảng, mã cột hay tên nội bộ của LiteX.
- Mọi con số có kỳ và nguồn; cùng một số ở nhiều trang, nhiều slide thì khớp nhau (lập bảng số dùng trong tài liệu trước).
- Tên, logo, số hợp đồng đúng với đối tác nhận; tài liệu làm từ bản của đối tác khác thì rà hết tên và logo cũ.

## Chữ trên giao diện

- Màn làm việc chỉ có nhãn, dữ liệu và việc cần làm. Giải thích, quy tắc, cách làm đặt ở trang Hướng dẫn của app.
- Nhãn nút là động từ ngắn: "Tải về", "Xóa", "Chốt số".
- Một câu kết luận cho cả bảng, chỉ khi bảng chưa tự nói ra.
- Câu lỗi nói chuyện gì xảy ra và làm gì tiếp, không chép dòng dữ liệu vào câu lỗi.
- PO yêu cầu khi rà giao diện litex-claims (26/11/2026), chưa ghi vào `nghiep-vu.md`: ai làm việc gì thì gọi "Agent" khi
  là Claude, "Hệ thống" khi là code tự chạy, tên người khi là người; tách ý bằng xuống dòng hoặc dấu phẩy thay cho dấu
  "·". Màn cũ còn "·" thì sửa khi đụng tới màn đó.

## Word, Excel, slide

- Dùng skill `docx`, `xlsx`, `pptx` khi có.
- Trước khi ghi đè file của người dùng: file đang mở thì báo đóng; người dùng đã sửa file thì giữ phần họ sửa (so trước
  khi ghi).
- Kiểm bằng mắt trước khi gửi: xuất ra PDF hoặc ảnh, xem từng trang (chữ tràn, dấu tiếng Việt, bảng vỡ, số khớp giữa các
  trang, tên và logo đối tác đúng với người nhận).
