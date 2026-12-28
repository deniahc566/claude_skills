---
name: giao-dien
description: Làm, sửa hoặc rà giao diện app LiteX và mockup theo Design System "LiteX nội bộ" (Mona Sans, một màu xanh, cam báo lỗi), tránh kiểu "trông như AI làm", kiểm trên màn hình thật ở giao diện sáng và tối trước khi xong. Dùng khi viết HTML, CSS, template, thiết kế màn mới, làm mock, chuyển app sang token mới, hoặc review giao diện và dashboard của claims (Bồi thường), Đối soát, trang báo cáo, cổng Tổng quan, Analytics, Listening; mọi màn và dashboard nội bộ của LiteX dùng skill này thay cho design-taste-frontend.
---

# Giao diện LiteX

Nhân viên dùng các app này cả ngày để làm việc: màn hình cần rõ việc chính, đọc nhanh số liệu, ít chữ thừa. Giao diện
**xong** khi đúng Design System, qua bảng "Kiểu AI" dưới đây và đã được xem trên ảnh chụp thật, sáng và tối.

## Nguồn

- Bản gốc: Design System "LiteX nội bộ" trên claude.ai (https://claude.ai/artifact/Hww2aGaxYV8Ez8ogNfHUhg), thay bản
  "LiteX" cũ (Outfit, Quicksand, gradient). Đọc bằng công cụ Artifact (`list_files`, `read_file`): `project/README.md`
  trước, rồi mục cần cho việc đang làm: `1-mau-tuong-tac.md` (trang danh sách, chọn nhiều dòng, biểu mẫu, xác nhận, tải
  file, đang tải, thông báo, màn chi tiết), `2-bieu-do.md`, `3-tro-nang.md`, `4-phien-ban.md`, `tokens.json`,
  `components/<Tên>/README.md`, `components/bundle.css`. Tóm tắt token, thành phần và bảng đổi từ bản cũ:
  [TOKENS.md](TOKENS.md).
- App có CSS riêng (Đối soát, Bồi thường, trang báo cáo và cổng của LiteX_Data_Flow, Analytics) chép token vào file CSS
  của app, giữ đúng tên biến (`--blue`, `--space-4`, `--duration-quick`); đầu file ghi ngày của bản đã chép và các chỗ
  lệch có chủ ý. Cần giá trị chưa có thì đề xuất token mới cho Design System (mục "Phiên bản và đóng góp"), không viết số
  thẳng vào CSS.
- App còn token bản cũ (`--brand-600`, Outfit, `--gradient-brand`): sửa nhỏ trên một màn thì theo file CSS hiện có, không
  trộn hai hệ trên một màn. Chuyển cả app sang bản mới là một việc riêng: hỏi người dùng trước, đổi cả file CSS một lần
  theo bảng "Đổi từ bản cũ" của TOKENS.md, chụp so trước và sau.
- Màn mẫu của Design System (`ManDoiSoat`, `ManKenh`, `ManHangDoi`, `ManHoSo`, `ManTongQuan`): mở `preview.html` của màn
  cùng loại trước khi làm.
- Chữ trên màn: mục "Chữ trên giao diện" của Design System và của skill `van-ban`.
- Skill `design-taste-frontend` (website giới thiệu, landing page) không dùng cho màn hay dashboard của app LiteX, kể cả
  khi mô tả của nó nói "dashboard": hero, ảnh lớn, hiệu ứng của nó ngược với Design System này.

## Bố cục

1. Mỗi màn một việc chính và một nút chính (`Button` mặc định, `.lx-btn`); các nút khác `ghost` hoặc `quiet`. Không đặt
   hai nút xanh đặc cạnh nhau. Nút trong dòng bảng là `quiet` (chữ, không viền). Màn chi tiết: thao tác phụ gom vào
   `Menu` "Thao tác", thao tác khó hoàn tác cuối menu.
2. Mỗi màn một thứ lớn nhất (con số hoặc bảng chính). Làm mờ ảnh chụp vẫn thấy thứ tự đọc.
3. Khung: `AppShell` (thanh trên 64px, cột điều hướng 232px) và `PageHeader` (tên trang, một dòng phụ nói phạm vi hoặc
   giờ cập nhật, nút). Vùng nội dung chia bằng `Columns`; dưới 1100px thành một cột, thứ quan trọng nhất đặt trước trong
   code. Các trang cùng nhóm của một báo cáo (Tổng quan, Hàng đợi hồ sơ) là `Tabs` gạch chân, kể cả khi mỗi tab một địa
   chỉ riêng.
4. Khoảng cách theo `space-*`, trong nhóm hẹp hơn giữa các nhóm; lớp chồng chỉ `z-*`; thời lượng `duration-*`. Bo góc
   theo vai (PO 22/12/2026): tròn hai đầu chỉ cho nút hành động; ô nhập, ô chọn, bộ lọc bo 10px; nhãn trạng thái bo 6px
   (TOKENS.md, mục "Khoảng cách, bo góc").
5. Trang danh sách, từ trên xuống: `PageHeader`, `CountTile.Group` (việc cần làm ngay, bấm để lọc), `Toolbar` (tối đa 5
   ô), `ActiveFilters`, `DataTable`, `Pagination` (50 dòng một trang). Bộ lọc trông như ô chọn: cùng bo, cùng viền 1,5px,
   có mũi tên xuống. Bộ lọc đang bật là chip `.lx-chip` kèm icon `close`, không mượn lớp `.lx-btn`. Lọc áp ngay khi chọn,
   không có nút "Lọc"; đổi bộ lọc thì về trang 1 và bỏ chọn. Bảng xếp theo việc cần làm trước (quá hạn lên đầu).
6. Dữ liệu nhiều dòng là bảng (`DataTable`): cột số canh phải với `.lx-num`, tiêu đề dính, đơn vị ở tiêu đề cột ("Phí
   (đ)"), trạng thái ở cột `Pill`, không tô màu cả dòng. Thẻ (`Card`) cho một đối tượng hoặc một nhóm điều khiển. Menu,
   lịch mở từ một dòng của bảng dùng `Menu`, `DatePicker` của Design System hoặc `position: fixed`, thuộc tính `popover`:
   `.lx-table-wrap` có `overflow: auto`, thứ gì đặt tuyệt đối bên trong đều bị cắt.
7. Trạng thái là `Pill` có chữ, tông theo nghĩa (TOKENS.md, mục "Màu theo nghĩa"): xanh lá chỉ cho việc đã xong, cam là
   lỗi, quá hạn. Đỏ chỉ có ở bốn mức cảnh báo (xử lý ngay, cần kiểm tra, theo dõi, chờ xác nhận), cũng ở mục đó.
8. Việc khó hoàn tác (gửi, xóa, ký, chốt số, hủy hợp đồng) qua `Dialog`: tiêu đề là câu hỏi về đúng việc, hậu quả trong
   một câu, nút an toàn đứng trước, nút chính lặp lại việc kèm người hoặc số lượng ("Gửi thư cho Nguyễn Thị Lan"); xóa,
   hủy dùng `tone: 'danger'` và nút `danger`. Trong lúc gửi, nút ở trạng thái `busy` (khóa, giữ độ rộng, "Đang gửi") để
   không gửi hai lần. `Toast` báo việc đã xong; lỗi người dùng phải sửa nằm dưới ô hoặc ở `Alert`, còn đó tới khi sửa.
9. Biểu mẫu: nhãn luôn thấy được, định dạng ở `hint`; kiểm khi rời ô và khi lưu, không theo từng phím; lưu mà còn lỗi
   thì focus về ô lỗi đầu tiên. Ngày dùng `DatePicker` (gõ `dd/mm/yyyy`, không dùng `type="date"`), kỳ tháng dùng
   `MonthPicker`; ô tiền nhận cả "66000" lẫn "66.000". Sửa số trong bảng dùng `CellInput` có `aria-label` nói dòng và cột.
10. Mọi thứ bấm được có hover, focus (viền `focus` 3px, cách 3px, chỉ khi dùng bàn phím) và disabled kèm lý do thấy được;
    mỗi vùng dữ liệu có đang tải, trống, lỗi (`EmptyState`, `Spinner`), lỗi của một thẻ chỉ thẻ đó báo.
11. Bộ lọc, sắp xếp, trang đang xem ghi trên URL (`?trang_thai=cho_bo_sung&trang=2`): tải lại, Back, gửi link cho đồng
    nghiệp đều ra đúng chỗ.
12. Màn có thay đổi chưa lưu: rời trang trong app thì hỏi bằng `Dialog` "Bỏ thay đổi chưa lưu?" (nút "Bỏ thay đổi", "Ở
    lại"), đóng tab thì `beforeunload`; không có gì chưa lưu thì không hỏi.
13. Có cả giao diện sáng và tối, theo `data-theme` hoặc lựa chọn của hệ điều hành.

## Kiểu AI và cách làm thay

| Dấu hiệu | Làm thay |
|---|---|
| Gradient, quầng sáng khắp nơi (kể cả nút chính, chip trạng thái, chữ tiêu đề) | Gradient chỉ trong logo và `LightField`; mọi chỗ khác màu đặc. Quầng `halo-now` chỉ quanh bước đang làm của `Steps` |
| Nút, bộ lọc, tab, nhãn trạng thái đều hình viên thuốc | Viên thuốc chỉ cho nút hành động; thứ khác bo theo vai (TOKENS.md, mục "Khoảng cách, bo góc") |
| Emoji hoặc ký tự (✕, ✓) làm icon, icon tô đặc, trộn bộ icon | Bộ `Icon` của Design System (nét 1.75, lưới 24px, `currentColor`); icon mới vẽ cùng lưới và nét |
| Lưới thẻ giống hệt nhau, mọi thứ canh giữa | `DataTable` hoặc danh sách canh trái, một khối nổi bật |
| Hero, khẩu hiệu, đoạn giới thiệu trên màn làm việc | `PageHeader` với tên trang và nút chính; giải thích sang trang Hướng dẫn. `LightField` chỉ ở màn đăng nhập, chào, chờ khởi động |
| Font hệ thống, Inter, font thiếu dấu tiếng Việt, font mono cho mã | Mona Sans, tiêu đề kéo rộng `wdth` 118; mã dùng `.lx-num` (TOKENS.md, mục "Chữ") |
| Tiêu đề hoặc nhãn viết hoa cả cụm | Viết hoa chữ đầu câu và tên riêng |
| Viền, bóng, đổi nền cùng lúc trên một thẻ | Chọn một. Thẻ, bảng, thông báo không có bóng; bóng chỉ cho `Dialog`, `Assistant` (`shadow-lift`), `Toast`, `Menu`, lịch (`shadow-pop`) |
| Thẻ nằm trong thẻ | Một lớp thẻ; nhóm bên trong tách bằng khoảng cách hoặc đường kẻ `rule` |
| Vạch màu dọc một bên hộp bo góc | Nền `*-soft` kèm icon (`Alert`, `Pill`); thẻ số cần chú ý dùng `Metric` `tone: 'attention'` |
| Đỏ cho lỗi, xanh lá cho "đã tạo" | Cam `orange` cho lỗi; xanh lá chỉ cho việc đã xong |
| Chữ, link màu `blue` | `blue-ink` (`blue` chỉ đạt 3,5:1 trên nền tối) |
| Màu là cách duy nhất nói trạng thái | `Pill` có chữ, dấu tick, x, chấm than kèm chữ cho trình đọc màn hình |
| Nhãn nhỏ viết hoa nằm trên tiêu đề trang | Đường dẫn của `PageHeader` hoặc thanh trên |
| `transition: all`, hiệu ứng lặp, nảy, khung xương lấp lánh | `duration-*` trên thuộc tính cụ thể; `Spinner` là chuyển động lặp duy nhất; theo `prefers-reduced-motion` |
| Số, màu, z-index viết thẳng trong CSS | Token; chưa có thì đề xuất token mới |
| Dấu "·", mũi tên nối ý; chú thích dưới bảng, "kết luận" từng dòng | Theo skill `van-ban` |
| Tiêu đề, nhãn dạng câu hỏi; hai vế câu dán bằng ":" hay ";" | Gọi thẳng tên ("Thời hạn khách chọn mua"); tách thành hai câu hoặc nối bằng "nên", "và". Tiêu đề hộp xác nhận giữ dạng hỏi; ":" sau nhãn ("Nguồn: kho dữ liệu, 07:30") thì được |

Có skill `craft` (bộ design-skills trên laptop) thì chạy phần chấm của nó; những chỗ bảng trên giữ nguyên thì không tính
là lỗi.

## Kiểm trước khi xong

1. Chạy app bằng dữ liệu giả: máy thử của repo (ví dụ Đối soát `huong_dan/may_thu.py`) hoặc bản demo
   (LiteX_Data_Flow `/demo/...`); luôn trên dữ liệu giả. Màn có bảng hoặc thẻ số chạy thêm một bộ dữ liệu xấu mà vẫn có
   thật: tên doanh nghiệp dài tới giới hạn cột, email và mã giao dịch dài, số tiền hàng tỷ, ô trống, mọi giá trị trạng
   thái mà cột cho phép, ghi chú có dấu `<`, 0 dòng và trên 1.000 dòng.
2. Chụp màn hình bằng Playwright ở rộng 1440 và 390 px, giao diện sáng và tối; xem từng ảnh.
3. Đi lại bảng "Kiểu AI" và mục Bố cục trên từng ảnh; kiểm tương phản (chữ từ 4,5:1, viền ô nhập, vòng focus, chấm trạng
   thái từ 3:1, ở cả hai giao diện), đi hết màn bằng bàn phím, bật giảm chuyển động, phóng to 200%. Ảnh của bộ dữ liệu
   xấu: mọi ô hiện đúng giá trị hoặc ô trống có chủ ý (không `null`, `undefined`, `NaN`, `1/1/1970`), ghi chú hiện nguyên
   văn cả dấu `<`, chữ dài xuống dòng hoặc cắt kèm `title`, số tiền, ngày, mã hiện đủ, nút cuối dòng vẫn tới được.
4. Gửi người dùng ảnh chụp kèm các điểm cần chốt, mỗi điểm một dòng.

## Mockup

HTML một file: chép biến từ `tokens.css` của Design System (cả khối `[data-theme="dark"]`) và các lớp `.lx-*` cần dùng từ
`components/bundle.css` vào `<style>`, nạp Mona Sans từ Google Fonts (TOKENS.md, mục "Chữ"); mock cần tương tác thì nạp
thêm React 18 và `bundle.js` rồi dùng `window.LiteX`. Số liệu giả hợp lý theo sản phẩm thật, người giả tên Việt, ghi
"Dữ liệu minh họa"; thông tin chưa có nguồn (tên đối tác, con số, đường dẫn) đặt `Placeholder` "LiteX bổ sung", không
bịa. Gửi kèm ảnh chụp; điểm cần chốt ghi ngắn ngay trên mock.
