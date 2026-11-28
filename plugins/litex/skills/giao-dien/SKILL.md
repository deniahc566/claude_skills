---
name: giao-dien
description: Làm, sửa hoặc rà giao diện app LiteX và mockup theo LiteX Design System, tránh kiểu "trông như AI làm", kiểm trên màn hình thật trước khi xong. Dùng khi viết HTML, CSS, template, thiết kế màn mới, làm mock, hoặc review giao diện của claims, Đối soát, trang báo cáo, Analytics, Listening.
---

# Giao diện LiteX

Nhân viên dùng các app này cả ngày để làm việc: màn hình cần rõ việc chính, đọc nhanh số liệu, ít chữ thừa. Giao diện
**xong** khi đúng Design System, qua danh sách "kiểu AI" dưới đây và đã được xem trên ảnh chụp thật.

## Nguồn

- Bản gốc: Design System "LiteX" trên claude.ai (`tokens.json`, `components/bundle.css`). Mỗi app chép thành một file CSS
  có biến mang đúng tên token, ví dụ Đối soát `src/litex_doisoat/static/design.css`. Tóm tắt token và thành phần:
  [TOKENS.md](TOKENS.md).
- Code dùng biến CSS của file đó. Cần giá trị mới thì thêm token; chỗ nào lệch Design System có chủ ý thì ghi ở đầu file
  CSS như Đối soát.
- Chữ trên màn: skill `van-ban`, mục "Chữ trên giao diện".

## Bố cục

1. Mỗi màn một việc chính và một nút chính (`.btn.primary`); các nút khác là nút viền.
2. Mỗi màn một thứ lớn nhất (con số hoặc bảng chính). Làm mờ ảnh chụp vẫn thấy thứ tự đọc.
3. Khoảng cách theo thang `--space-*`; trong nhóm hẹp hơn giữa các nhóm.
4. Dữ liệu nhiều dòng là bảng (`.tbl`): cột số canh phải, `tabular-nums`, tiêu đề dính. Thẻ (`.card`) cho một đối tượng
   hoặc một nhóm điều khiển.
5. Trạng thái là chip chấm màu kèm chữ (`.pill`), chữ màu `--*-ink` (đủ tương phản 4.5:1); mỗi màu một nghĩa như skill
   `van-ban`.
6. Việc khó hoàn tác (chốt, xóa, gửi, ký) qua hộp xác nhận (`dialog.dlg`); kết quả báo bằng toast.
7. Mọi thứ bấm được có hover, focus-visible, disabled; mỗi vùng dữ liệu có trạng thái đang tải, trống, lỗi.

## Kiểu AI và cách làm thay

| Dấu hiệu | Làm thay |
|---|---|
| Gradient, quầng sáng khắp nơi | Gradient chỉ ở nút chính và thanh tiến trình như Design System; mọi chỗ khác màu đặc |
| Emoji làm icon | Icon SVG nét đơn, cùng bộ của app |
| Lưới thẻ giống hệt nhau, mọi thứ canh giữa | Bảng hoặc danh sách canh trái, một khối nổi bật |
| Hero, khẩu hiệu, đoạn giới thiệu trên màn làm việc | Tên trang và nút chính; giải thích sang trang Hướng dẫn |
| Font hệ thống, font thiếu dấu tiếng Việt | Outfit (bản SVN, đủ dấu) cho chữ, Quicksand chỉ cho tiêu đề trang |
| Dữ liệu mẫu "John Doe", "Lorem ipsum" | Người giả tiếng Việt, số giả hợp lý theo sản phẩm thật |
| Viền, bóng, đổi nền cùng lúc trên một thẻ | Viền mảnh cho cấu trúc; bóng chỉ cho thứ nổi (hộp thoại, toast, menu) |
| `transition: all`, hiệu ứng lặp, nảy | Chuyển động 150–300 ms trên thuộc tính cụ thể, theo `prefers-reduced-motion` |
| Chú thích dưới bảng, "kết luận" từng dòng, dấu "·" | Theo skill `van-ban` |

Skill `craft` có sẵn thì chạy phần chấm của nó. Gradient của nút chính, thanh tiến trình và quầng nhẹ của chip trạng
thái là của Design System, không tính là lỗi.

## Kiểm trước khi xong

1. Chạy app bằng dữ liệu giả: máy thử của repo (ví dụ Đối soát `huong_dan/may_thu.py`) hoặc bản demo; luôn trên dữ liệu
   giả.
2. Chụp màn hình bằng Playwright ở rộng 1440 và 390 px, giao diện sáng và tối nếu app có; xem từng ảnh.
3. Đi lại bảng "Kiểu AI" và mục Bố cục trên từng ảnh; kiểm tương phản, vòng focus, đi bằng bàn phím (skill
   `accessibility` nếu có).
4. Gửi người dùng ảnh chụp kèm các điểm cần chốt, mỗi điểm một dòng.

## Mockup

HTML một file dùng đúng token và font của [TOKENS.md](TOKENS.md), số liệu giả hợp lý, gửi kèm ảnh chụp. Điểm cần chốt
ghi ngắn ngay trên mock.
