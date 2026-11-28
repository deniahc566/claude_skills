# LiteX Design System: token và thành phần

Tóm tắt từ bản dùng ở Đối soát (`LiteX_DoiSoat/src/litex_doisoat/static/design.css`) và các trang báo cáo của
LiteX_Data_Flow (`flow/trang/canh_bao_van_hanh.html`, `bao_cao_boi_thuong.html`), 28/11/2026. Bản gốc là Design System
"LiteX" trên claude.ai (link trong `SKILL.md`); khác nhau thì theo bản gốc, rồi sửa file này.

## Màu (giao diện sáng)

| Token | Giá trị | Dùng cho |
|---|---|---|
| `--brand-navy` | `#001b62` | Viền focus, chữ thương hiệu đậm |
| `--brand-700` / `--brand-600` / `--brand-500` / `--brand-400` | `#004dbf` / `#0d87e1` / `#2da6ff` / `#18bcff` | Thương hiệu. Link và mục đang chọn ở chữ nhỏ: brand-700 (brand-600 chỉ đạt 3.8:1 trên nền trắng; Đối soát còn dùng brand-600, trang báo cáo đã đổi) |
| `--brand-tint`, `--brand-tint-strong` | `#0d87e11a`, `#0d87e133` | Nền hover, nền thông tin |
| `--accent-orange` | `#ff9900` | Cảnh báo, ô đã sửa |
| `--success` / `--danger` | `#00bf36` / `#ea1f13` | Chấm trạng thái |
| `--success-ink` / `--warning-ink` / `--danger-ink` / `--info-ink` | `#17702b` / `#8a4b00` / `#b3150c` / `--brand-700` | Chữ trạng thái (đủ 4.5:1) |
| `--ink` / `--ink-secondary` / `--ink-muted` | `#212121` / `#454545` / `#888888` | Chữ |
| `--border` / `--border-strong` / `--border-input` | `#ebebeb` / `#dadada` / `#888888` | Viền |
| `--surface` / `--surface-page` / `--surface-subtle` | `#ffffff` / `#f6f6f6` / `#f6f6f9` | Nền thẻ / trang / ô nhập |
| `--gradient-brand` | `linear-gradient(90deg,#004dbf 0%,#18bcff 100%)` | Xem mục "Gradient" |
| `--gradient-title` | `linear-gradient(92.65deg,#0d87e1 15.35%,#001b62 70.12%)` | Chữ tiêu đề trang ở trang báo cáo |
| `--gradient-hot` | `linear-gradient(270deg,#ffb800,#ff6b00)` | Chỉ thanh tiến trình |

## Gradient

| Loại trang | Gradient được dùng ở |
|---|---|
| Màn làm việc của app (theo Đối soát; app khác xem file CSS của app) | Nút chính (một nút mỗi màn), thanh tiến trình |
| Trang báo cáo, cổng Tổng quan (`flow/trang/` của LiteX_Data_Flow) | Thanh đầu ứng dụng (logo chữ trắng), chữ tiêu đề trang (`--gradient-title`), viền thẻ khi rê chuột, gạch dưới tab đang chọn |

Chỗ khác dùng màu đặc.

## Màu theo nghĩa

Ba bộ màu, mỗi bộ một việc, không lẫn nhau:

| Bộ | Màu | Ở đâu |
|---|---|---|
| Chip trạng thái (`.pill`, `.alert`) | xanh lá `--success` = xong, ổn; cam `--accent-orange` = cần chú ý; đỏ `--danger` = lỗi; xanh thương hiệu `--brand-600` = thông tin; xám (`--ink-secondary` trên `--surface-page`) = mặc định, bỏ qua | Mọi app |
| Mức cảnh báo | đỏ đậm `--danger` = xử lý ngay; đỏ nhạt `--danger-tint` = cần kiểm tra trong ngày; cam nhạt (`--accent-orange` nhạt) = theo dõi; `--brand-tint` = chờ xác nhận. Chỉ nền phẳng kèm chữ, không viền màu | Trang cảnh báo, email, tin Telegram, bảng Excel cho Vận hành (`nghiep-vu.md` §4) |
| Dãy biểu đồ | Bảng màu của skill `bieu-do` | Biểu đồ |

Giao diện tối (Đối soát thêm, Design System chưa có): `--surface #16203a`, `--surface-page #0e1729`, `--surface-subtle
#1b2642`, `--ink #eaf0fb`, `--ink-secondary #b3bfd6`, `--border #26324d`, `--link #5cb4ff`, chữ trạng thái `#5fd68a` /
`#ffb84d` / `#ff8a80`. Bật theo `prefers-color-scheme` hoặc `data-theme="dark"`.

## Khoảng cách, bo góc, chuyển động

- `--space-1..10`: 4, 8, 12, 16, 24, 32, 40 px (`-1 -2 -3 -4 -6 -8 -10`).
- `--radius-md 10px` (nút, ô nhập), `--radius-lg 20px` (thẻ, bảng, hộp thoại), `--radius-xl 30px` (tag), `--radius-full`
  (chip).
- `--ease: cubic-bezier(.25,.46,.45,.94)`, 300 ms trên thuộc tính cụ thể.

## Chữ

- `--font-sans`: Outfit (file SVN-Outfit Regular, Medium, Bold trong thư mục font của app: bản Google Fonts thiếu dấu
  tiếng Việt); weight 400, 500, 700, không dùng 600. `--font-display`: Quicksand Bold viết hoa: tiêu đề trang ở mọi app,
  thêm tiêu đề mục ở trang báo cáo. `--font-mono` cho mã giao dịch, mã chốt.
- Chữ thường 16/22; bảng và chữ nhỏ 14/20; tiêu đề trang 22/28 Quicksand 700 viết hoa; tiêu đề mục 18/22; số chỉ số
  22/26 weight 500, `tabular-nums`. Đậm dùng weight 500.

## Thành phần

| Lớp | Là gì |
|---|---|
| `.btn`, `.btn.primary`, `.btn.small` | Nút viền mặc định cao 48 px; nút chính gradient, một nút mỗi màn; nhỏ 40 px |
| `.field`, `select.field`, `.field.num`, `.field.loi`, `.field.sua` | Ô nhập 48 px nền `--surface-subtle`; số canh phải; lỗi viền đỏ; đã sửa nền cam nhạt |
| `.lbl` | Nhãn ô nhập 14/17 weight 500 |
| `.card`, `.metric` | Thẻ viền mảnh bo 20 px; thẻ chỉ số (nhãn 14, số 22) |
| `.alert` + `.a-ok` `.a-warn` `.a-err` `.a-info` | Thông báo trong trang: nền tint, chấm màu, câu tự nói kết quả |
| `.pill` + `.ok` `.warn` `.err` `.brand` | Chip trạng thái cao 24 px, chấm 6 px, nền tint; quầng nhẹ `box-shadow: 0 0 12px <tint>` là của Design System, giữ nguyên |
| `.tag` | Nhãn trung tính viết hoa 12/18 |
| `.tbl-wrap`, `table.tbl`, `td.num` | Bảng hàng 36 px, tiêu đề dính nền `--surface-subtle`, hover tint |
| `.bar` | Thanh tiến trình 4 px |
| `.spin` | Vòng đang tải 14 px |
| `.steps`, `.step`, `.st-*` | Danh sách bước: chờ, xong, lỗi, bỏ qua |
| `dialog.dlg`, `.dlg.wide` | Hộp xác nhận 480 / 640 px |
| `.toast-region`, `.toast.ok` `.toast.err` | Báo kết quả góc dưới phải |
| `.cols`, `.row`, `.stack` | Lưới cột tự co (tối thiểu 340 px), hàng, cột dọc |
