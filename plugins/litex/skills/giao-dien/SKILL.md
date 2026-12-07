---
name: giao-dien
description: Làm, sửa hoặc rà giao diện app LiteX và mockup theo LiteX Design System, tránh kiểu "trông như AI làm", kiểm trên màn hình thật trước khi xong. Dùng khi viết HTML, CSS, template, thiết kế màn mới, làm mock, hoặc review giao diện của claims, Đối soát, trang báo cáo, cổng Tổng quan, Analytics, Listening.
---

# Giao diện LiteX

Nhân viên dùng các app này cả ngày để làm việc: màn hình cần rõ việc chính, đọc nhanh số liệu, ít chữ thừa. Giao diện
**xong** khi đúng Design System, qua bảng "kiểu AI" dưới đây và đã được xem trên ảnh chụp thật.

## Nguồn

- Bản gốc: Design System "LiteX" trên claude.ai (https://claude.ai/artifact/5t7e1YSSKCok6rDaeiojFy; đọc bằng công cụ
  Artifact, `tokens.json` và `components/bundle.css`). Mỗi app chép thành file CSS có biến mang đúng tên token: Đối soát
  `src/litex_doisoat/static/design.css`; trang báo cáo và cổng của LiteX_Data_Flow có token ở đầu mỗi mẫu `flow/trang/`.
  Tóm tắt token, thành phần và chỗ các app khác nhau: [TOKENS.md](TOKENS.md).
- Code dùng biến CSS của app đó. Cần giá trị mới thì thêm token; chỗ nào lệch Design System có chủ ý thì ghi ở đầu file
  CSS như Đối soát.
- Chữ trên màn: skill `van-ban`, mục "Chữ trên giao diện".

## Bố cục

1. Mỗi màn một việc chính và một nút chính (`.btn.primary`); các nút khác là nút viền.
2. Mỗi màn một thứ lớn nhất (con số hoặc bảng chính). Làm mờ ảnh chụp vẫn thấy thứ tự đọc.
3. Khoảng cách theo thang `--space-*`; trong nhóm hẹp hơn giữa các nhóm.
4. Dữ liệu nhiều dòng là bảng (`.tbl`): cột số canh phải, `tabular-nums`, tiêu đề dính. Thẻ (`.card`) cho một đối tượng
   hoặc một nhóm điều khiển. Menu, popover mở từ một dòng của bảng dùng `<dialog>`, thuộc tính `popover` hoặc
   `position: fixed`: `.tbl-wrap` có `overflow: auto`, thứ gì đặt tuyệt đối bên trong đều bị cắt.
5. Trạng thái là chip chấm màu kèm chữ (`.pill`), màu theo nghĩa của Design System (TOKENS.md, mục "Màu theo nghĩa").
6. Việc khó hoàn tác (chốt, xóa, gửi, ký) qua hộp xác nhận (`dialog.dlg`). Trong lúc gửi, nút đó khóa, hiện `.spin` và
   giữ nguyên độ rộng, để không chốt hai lần. Toast báo việc đã xong; lỗi người dùng phải sửa nằm ở `.alert` hoặc cạnh ô,
   còn đó tới khi sửa xong.
7. Mọi thứ bấm được có hover, focus-visible, disabled; mỗi vùng dữ liệu có trạng thái đang tải, trống, lỗi.
8. Bộ lọc, sắp xếp, trang đang xem ghi trên URL (`?trang_thai=cho_bo_sung&trang=2`): tải lại, Back, gửi link cho đồng
   nghiệp đều ra đúng chỗ.
9. Màn có ô đã sửa chưa lưu (`.field.sua`): rời trang thì hỏi trước (`beforeunload`); không có gì chưa lưu thì không hỏi.

## Kiểu AI và cách làm thay

| Dấu hiệu | Làm thay |
|---|---|
| Gradient, quầng sáng khắp nơi | Gradient chỉ ở chỗ Design System cho phép (TOKENS.md, mục "Gradient"); mọi chỗ khác màu đặc. Quầng nhẹ của chip trạng thái (`.pill`) là của Design System, giữ nguyên |
| Emoji làm icon | Icon SVG nét đơn, cùng bộ của app |
| Lưới thẻ giống hệt nhau, mọi thứ canh giữa | Bảng hoặc danh sách canh trái, một khối nổi bật |
| Hero, khẩu hiệu, đoạn giới thiệu trên màn làm việc | Tên trang và nút chính; giải thích sang trang Hướng dẫn |
| Font hệ thống, font thiếu dấu tiếng Việt | Outfit (bản SVN, đủ dấu) cho chữ, Quicksand viết hoa cho tiêu đề (TOKENS.md, mục "Chữ") |
| Dữ liệu mẫu "John Doe", "Lorem ipsum" | Người giả tiếng Việt, số giả hợp lý theo sản phẩm thật |
| Viền, bóng, đổi nền cùng lúc trên một thẻ | Viền mảnh cho cấu trúc; bóng chỉ cho thứ nổi (hộp thoại, toast, menu) hoặc khi rê chuột |
| Thẻ nằm trong thẻ | Một lớp thẻ; nhóm bên trong tách bằng khoảng cách hoặc đường kẻ mảnh |
| Vạch màu dọc một bên hộp bo góc | Nền tint kèm chấm màu (`.alert`, `.pill`) |
| Nhãn nhỏ viết hoa nằm trên tiêu đề trang | Chỉ tiêu đề trang; ngữ cảnh (app, mục) ở thanh đầu hoặc breadcrumb |
| `transition: all`, hiệu ứng lặp, nảy | Chuyển động 150–300 ms trên thuộc tính cụ thể, theo `prefers-reduced-motion` |
| Chú thích dưới bảng, "kết luận" từng dòng | Theo skill `van-ban` |

Có skill `craft` (bộ design-skills trên laptop) thì chạy phần chấm của nó; những chỗ bảng trên giữ nguyên thì không tính
là lỗi.

## Kiểm trước khi xong

1. Chạy app bằng dữ liệu giả: máy thử của repo (ví dụ Đối soát `huong_dan/may_thu.py`) hoặc bản demo
   (LiteX_Data_Flow `/demo/...`); luôn trên dữ liệu giả. Màn có bảng hoặc thẻ số chạy thêm một bộ dữ liệu xấu mà vẫn có
   thật: tên doanh nghiệp dài tới giới hạn cột, email và mã giao dịch dài, số tiền hàng tỷ, ô trống, mọi giá trị trạng
   thái mà cột cho phép, ghi chú có dấu `<`, 0 dòng và trên 1.000 dòng.
2. Chụp màn hình bằng Playwright ở rộng 1440 và 390 px, giao diện sáng và tối nếu app có; xem từng ảnh.
3. Đi lại bảng "Kiểu AI" và mục Bố cục trên từng ảnh; kiểm tương phản chữ (từ 4.5:1), vòng focus, đi bằng bàn phím.
   Ảnh của bộ dữ liệu xấu: mọi ô hiện đúng giá trị hoặc ô trống có chủ ý (không `null`, `undefined`, `NaN`, `1/1/1970`),
   ghi chú hiện nguyên văn cả dấu `<`, chữ dài xuống dòng hoặc cắt kèm `title`, số tiền, ngày, mã hiện đủ, nút cuối dòng
   vẫn tới được.
4. Gửi người dùng ảnh chụp kèm các điểm cần chốt, mỗi điểm một dòng.

## Mockup

HTML một file dùng đúng token và font của [TOKENS.md](TOKENS.md), số liệu giả hợp lý, gửi kèm ảnh chụp. Điểm cần chốt
ghi ngắn ngay trên mock.
