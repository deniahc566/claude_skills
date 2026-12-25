---
name: van-ban
description: "Viết chữ cho người LiteX hoặc đối tác đọc: email, báo cáo, tài liệu yêu cầu, file Word, bảng Excel, nội dung slide, tin Telegram, và chữ trên giao diện app (nhãn, thông báo, câu lỗi, hướng dẫn). Dùng khi soạn, sửa, rút gọn hoặc rà những thứ này."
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
| Vận hành, PO (email, báo cáo, trang cảnh báo, tin Telegram, bảng Excel nội bộ, tài liệu yêu cầu) | Mục "Vận hành và PO" dưới |
| Đối tác (ngân hàng, nhà bảo hiểm: thư, biên bản, slide, tài liệu) | Mục "Đối tác" dưới |
| Nhân viên dùng app (nhãn, thông báo, câu lỗi, trang Hướng dẫn) | Mục "Chữ trên giao diện" dưới |

Với mọi người đọc: tên sản phẩm trong số liệu và báo cáo là "<tên> – <kênh>" (`schema.md` §5.2), bảng tên thương mại ở
`he-thong.md` để hiểu khi khách, đối tác dùng tên đó; thông tin khách (tên, CCCD, SĐT, số tài khoản) chỉ khi văn bản cần,
ví dụ và demo dùng người giả. Từ dùng theo `docs/litex/glossary.md` (một việc một từ ở mọi app, có bảng từ cần tránh):
đọc trước khi viết hay sửa chữ trên app, email, báo cáo; từ mới thêm vào bản gốc ở litex-server `context/glossary.md`.

## Vận hành và PO

Chép nguyên văn `nghiep-vu.md` §4 ngày 25/12/2026 (bản gốc ở `docs/litex/nghiep-vu.md`, nguồn `litex-server/context/`;
bản gốc khác bản dưới thì theo bản gốc, rồi chép lại). Màu mức độ ứng với token: skill `giao-dien`, TOKENS.md mục "Màu
theo nghĩa".

Áp dụng cho email, báo cáo, tài liệu yêu cầu gửi Vận hành hoặc PO:

- Tiếng Việt thông thường: không viết tắt (KH, SP, HL, BLNT, T-1…), không ký hiệu (▲ ▼ Δ →, "pp"), không thuật ngữ
  dữ liệu (cohort, baseline, D0, median…), không mã bảng, mã cột, mã quy tắc hay mã cặp như `VDS_4`.
- So sánh bằng hai con số ("từ 87,4% xuống 83,3%"); mức độ viết bằng chữ; ngắn (mỗi vấn đề nhắc một lần, khoảng 600 chữ
  ngoài bảng số liệu). Chi tiết kỹ thuật để ở file Excel đính kèm.
- Không giao việc cho người/nhóm trong thân email, không có mục "câu hỏi cho đối tác"; việc chờ xác nhận ghi ngắn trong ô
  sản phẩm của bảng.
- Màu: mỗi màu một nghĩa, có chữ trong ô màu — đỏ đậm = xử lý ngay, đỏ nhạt = cần kiểm tra, vàng = theo dõi, xanh =
  chờ xác nhận; không tô xám. Trên email và mọi webapp; đây là ngoại lệ duy nhất của Design System "LiteX nội bộ"
  (Design System không dùng đỏ; PO 18/12/2026 giữ đỏ vì người đọc đã quen nhận mức theo màu này).
- Tên sản phẩm luôn theo `schema.md` §5.2, dạng "<tên> – <kênh>"; không dùng tên thương mại của kênh.

Từ dùng chung cho mọi app, email, trang báo cáo (nhà bảo hiểm, kênh bán, phí đã thu, hạn xử lý…): `glossary.md`.

Chữ trên giao diện các app LiteX (chốt 26/11/2026, PO, khi rà giao diện litex-claims):

- Ai làm việc gì: "Agent" khi là Claude, "Hệ thống" khi là code tự chạy, tên người khi là người. Không viết "Claude"
  trên giao diện.
- Không dùng dấu "·" để tách ý: xuống dòng hoặc dấu phẩy. Màn cũ còn "·" thì sửa khi đụng tới màn đó.
- Tiêu đề, nhãn không viết dạng câu hỏi (PO 25/12/2026, theo ASD-STE100): gọi thẳng tên, câu ngắn, mỗi câu một ý, mỗi
  khái niệm một từ. "Thời hạn khách chọn mua", không phải "Khách chọn mua mấy năm?". Hộp xác nhận giữ dạng hỏi ("Xóa trang
  này?").

Chữ không giống AI viết (PO 25/12/2026), cho giao diện, Hướng dẫn, câu lỗi, email. Đọc từng câu và tự hỏi: một nhân viên
có nói câu này với đồng nghiệp ngồi cạnh không.

- Viết đủ câu: có chủ ngữ, có "thì, nếu, vì, nên". Không dán hai vế bằng ":" hay ";". Dấu ":" chỉ để mở một danh sách.
- Ngoặc đơn chỉ cho tên viết tắt hoặc ví dụ rất ngắn. Điều trong ngoặc quan trọng thì viết thành câu, không thì bỏ.
- Chữ đậm chỉ cho tên nút, tên menu người đọc phải bấm. Không mở ý nào cũng bằng "**Chữ đậm**: …".
- Nói thẳng điều cần nói. Bỏ kiểu "X, không phải Y", câu trấn an ("số khác vẫn đúng"), câu kể việc hệ thống tự làm mà
  người đọc không làm khác đi.
- Cách hay gặp viết trước, trường hợp hiếm để cuối hoặc bỏ. Mục dài thì cắt ý, không nén chữ.
- Câu lỗi nói cái gì hỏng và làm gì tiếp, không "Vui lòng", "Rất tiếc", "Đã xảy ra lỗi", không chép mã, tên hàm.
- Không áp dụng cho thư gửi khách, chứng từ, biên bản, quy định chương trình: giữ đúng bản đã duyệt.

## Đối tác

- Tiếng Việt trang trọng, viết đủ chữ, không mã bảng, mã cột hay tên nội bộ của LiteX.
- Mọi con số có kỳ và nguồn; cùng một số ở nhiều trang, nhiều slide thì khớp nhau (lập bảng số dùng trong tài liệu trước).
- Tên, logo, số hợp đồng đúng với đối tác nhận; tài liệu làm từ bản của đối tác khác thì rà hết tên và logo cũ.

## Chữ trên giao diện

- Màn làm việc chỉ có nhãn, dữ liệu và việc cần làm. Giải thích, quy tắc, cách làm đặt ở trang Hướng dẫn của app.
- Nhãn nút là động từ ngắn: "Tải về", "Xóa", "Chốt số".
- Mỗi dòng của bảng chỉ có dữ liệu và trạng thái (chip ngắn); bỏ cột "kết luận" từng dòng. Một câu kết luận cho cả bảng
  khi bảng chưa tự nói ra.
- Câu lỗi nói chuyện gì xảy ra và làm gì tiếp, không chép dòng dữ liệu vào câu lỗi.
- Các quy tắc chữ trên giao diện và chữ không giống AI viết ở cuối §4 (mục "Vận hành và PO" ở trên).
- Phần còn lại của chữ trên app (nút trong hộp xác nhận lặp lại việc, toast ở thì đã xong, số và tiền kiểu Việt Nam, ngày
  giờ, "Dữ liệu minh họa", `Placeholder` "LiteX bổ sung" cho thông tin chưa có nguồn, ai làm bước nào giữa LiteX và nhà
  bảo hiểm): mục "Chữ trên giao diện" của Design System "LiteX nội bộ" (link ở skill `giao-dien`).

## Word, Excel, slide

- Dùng skill `docx`, `xlsx`, `pptx` khi có.
- Trước khi ghi đè file của người dùng: file đang mở thì báo đóng; người dùng đã sửa file thì giữ phần họ sửa (so trước
  khi ghi).
- Kiểm bằng mắt trước khi gửi: xuất ra PDF hoặc ảnh, xem từng trang (chữ tràn, dấu tiếng Việt, bảng vỡ, số khớp giữa các
  trang, tên và logo đối tác đúng với người nhận).
