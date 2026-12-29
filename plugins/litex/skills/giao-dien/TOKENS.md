# LiteX nội bộ: token và thành phần

Tóm tắt Design System "LiteX nội bộ" (bản gốc trên claude.ai, link trong `SKILL.md`), bản ngày 28/12/2026 (giá trị
token và thành phần như bản 22/12/2026). Khác nhau thì theo bản gốc, rồi sửa file này. Tên token trong CSS là `--<tên>`
(`--blue`, `--space-4`); lớp của thành phần có tiền tố `lx-` (`bundle.css`).

## Màu

Hai giao diện, sáng và tối (tối là xám than, không phải xanh than). App phải có cả hai, bật theo `data-theme="dark"` hoặc
theo lựa chọn của hệ điều hành.

| Token | Sáng | Tối | Dùng cho |
|---|---|---|---|
| `bg` | `#ffffff` | `#111316` | Nền trang, vùng làm việc |
| `panel` | `#ffffff` | `#15181c` | Thẻ, bảng, ô nhập, hộp thoại |
| `mist` | `#eef3fa` | `#181b20` | Cột điều hướng, dải phân vùng, tiêu đề bảng dính, vùng nhập của trợ lý |
| `ink` | `#0e1b3d` | `#eceef2` | Chữ chính, tiêu đề |
| `muted` | `#4a5878` | `#a7adb8` | Chữ phụ: nhãn, tiêu đề cột, ghi chú, dòng nguồn |
| `rule` | `#d6deea` | `#2b3038` | Mọi đường kẻ 1px (viền thẻ, chia hàng bảng) |
| `field-line` | `#7887a6` | `#6c7ea3` | Viền thứ bấm hoặc gõ được: ô nhập, nút viền, chip |
| `blue` | `#0a66e8` | `#0a66e8` | Màu thương hiệu duy nhất: nền nút chính, tab đang mở, dòng đang chọn, chấm "đang làm". Không làm màu chữ |
| `blue-deep` | `#0753c2` | `#0753c2` | Chỉ nút chính khi rê chuột |
| `blue-ink` | `#0a5bd0` | `#86b4ff` | Chữ và link màu xanh, mục điều hướng đang chọn |
| `blue-soft` | `#e3eeff` | `#16233d` | Nền mục đang chọn, chip đang bật, thông báo thông tin |
| `on-blue` | `#ffffff` | `#ffffff` | Chữ trên `blue`, `blue-deep`, `band`, `navy` |
| `band`, `navy` | `#075bd4`, `#0b1e5b` | `#0b3f8f`, `#112347` | Dải thương hiệu, chân trang, dải cho đối tác; chữ phụ trên đó là `on-dark` `#d3ddf3` |
| `green`, `green-soft` | `#0b7a44`, `#e2f5ea` | `#5ad796`, `#10291d` | Chỉ việc đã xong |
| `amber`, `amber-soft` | `#8a5300`, `#fcf1d9` | `#f2bd5e`, `#2a2112` | Cần người xem nhưng chưa sai |
| `orange`, `orange-soft` | `#c2410c`, `#fdede5` | `#ff9a63`, `#2b1a12` | Lỗi, việc khẩn, nút xóa và hủy. Không dùng đỏ, trừ bốn mức cảnh báo (mục "Màu theo nghĩa") |
| `focus` | = `blue` | = `blue` | Vòng focus 3px, cách 3px; trên `band`, `navy` dùng trắng |
| `scrim` | `rgba(14,27,61,.45)` | | Lớp phủ sau `Dialog` |
| `chart-1`…`chart-6`, `chart-other` | | | Chỉ cho biểu đồ: skill `bieu-do` |
| `kv-*`, `tick-*` | | | Chỉ trong `LightField` |

- Chữ xanh luôn là `blue-ink`: `blue` chỉ đạt 3,5:1 trên nền tối.
- Gradient chỉ có trong logo và `LightField`. Mọi chỗ khác màu đặc.
- Bảng tương phản đã kiểm của từng cặp: mục "Trợ năng" của Design System. Cặp màu mới phải kiểm ở cả hai giao diện rồi thêm
  vào bảng đó.

## Màu theo nghĩa

| Bộ | Màu | Ở đâu |
|---|---|---|
| Trạng thái (`Pill`, `Alert`, `Toast`, `Card`, `CountTile`, `Stats`) | `done` xanh lá = đã xong (đã cấp, đã khớp, đã chi trả; "Đã tạo", "Đã nhận" chưa phải xong); `attention` hổ phách = cần người xem, chưa sai; `error` cam = sai, thất bại; `info` xanh = đang chạy; `pending` = chưa bắt đầu; `neutral` = không cần để ý | Mọi app |
| Bốn mức cảnh báo | `nghiep-vu.md` §4 (chép ở skill `van-ban`): đỏ đậm = xử lý ngay, đỏ nhạt = cần kiểm tra, vàng = theo dõi, xanh = chờ xác nhận | Email, tin Telegram, bảng Excel và mọi webapp: ngoại lệ duy nhất được dùng đỏ (PO 18/12/2026). Chỉ cho màn hiện đúng bốn mức này, trong ô màu có chữ, không tô xám; lỗi, quá hạn, thất bại, xóa vẫn là `error` cam. Design System chưa có token cho bốn mức: app cần dùng thì hỏi người dùng mã màu và đề xuất token trước, không tự chọn mã đỏ |
| Dãy biểu đồ | `chart-1`…`chart-6`, `chart-other` | Biểu đồ (skill `bieu-do`) |

Màu trạng thái luôn đi kèm chữ hoặc icon, không bao giờ là cách duy nhất nói trạng thái.

## Chữ

- Một họ chữ: Mona Sans (`--font-sans: "Mona Sans", "Segoe UI", system-ui, sans-serif`), đủ dấu tiếng Việt. Nạp từ Google
  Fonts với trục `wdth` 75–125, `wght` 200–900:
  `https://fonts.googleapis.com/css2?family=Mona+Sans:wdth,wght@75..125,200..900&display=swap`. Không font mono, không chữ
  nghiêng để nhấn; nhấn bằng độ đậm 600.
- Cỡ (biến `--text-<tên>` là shorthand `font`):

| Kiểu | Cỡ / dòng / đậm | Ghi chú |
|---|---|---|
| `page-title` | 30px / 1.12 / 660, `-0.02em` | Một lần mỗi màn, `wdth` 118 (lớp `.lx-h1`) |
| `section` | 22px / 1.25 / 620, `-0.01em` | Tiêu đề mục, hộp thoại, `wdth` 118 (`.lx-h2`) |
| `card-title` | 16px / 1.35 / 620 | Tiêu đề thẻ, `wdth` 112 (`.lx-h3`) |
| `body` | 15.5px / 1.55 / 400 | Chữ thường |
| `table` | 14px / 1.45 / 400 | Ô bảng, danh sách dày, menu |
| `label` | 13.5px / 1.45 / 520 | Nhãn ô nhập, tiêu đề cột, nhãn thẻ số; màu `muted` |
| `note` | 13.5px / 1.6 / 400 | Nguồn, ghi chú, chữ dưới ô; màu `muted` |
| `button` | 15px / 1.2 / 560 | 14px ở nút nhỏ |
| `figure` | 34px / 1.05 / 700, `-0.03em` | Số chính của thẻ số, `wdth` 112, `tnum` |
| `figure-sm` | 22px / 1.15 / 680, `-0.02em` | Tổng tiền trong thẻ, số trong hàng tóm tắt |
| `code` | 14px / 1.45 / 500, `0.03em` | Mã GCN, mã giao dịch, biển số: `tnum` và `zero` |

- Mọi số trong bảng, thẻ số, ô nhập số dùng chữ số đều cột: lớp `.lx-num` (`font-feature-settings: "tnum", "zero"`).
- Viết hoa chữ đầu câu và tên riêng; không viết hoa cả cụm.

## Khoảng cách, bo góc, kích thước, lớp chồng, chuyển động

- `space-1` 4, `space-2` 8, `space-3` 12, `space-4` 16, `space-5` 20, `space-6` 24, `space-8` 32, `space-12` 48 px.
- Bo góc: bảng theo vai cuối mục này.
- `control` 40px (nút, ô nhập), `control-sm` 32px (trong bảng, thẻ), `control-lg` 48px (đăng nhập, điện thoại),
  `control-cell` 34px (ô nhập trong ô bảng), `row` 44px (36px ở bảng dày), `topbar` 64px, `sidenav` 232px. Icon
  `icon-sm` 16, `icon-md` 18, `icon-lg` 20, `icon-xl` 24px.
- Điểm gãy `bp-sm` 600, `bp-md` 900, `bp-lg` 1100px (viết thẳng số trong `@media`).
- `z-sticky` 1, `z-topbar` 20, `z-overlay` 30, `z-dialog` 40, `z-menu` 45 (trên hộp thoại), `z-toast` 50. Không z-index
  tùy ý.
- `duration-quick` 150, `duration-press` 160 (nút co còn 97%), `duration-hover` 180, `duration-enter` 200 (hộp thoại,
  lớp phủ), `duration-toast` 280, `duration-progress` 300, `duration-spin` 800ms; đường cong `ease-out`
  `cubic-bezier(0.23, 1, 0.32, 1)`. Chỉ trên thuộc tính cụ thể; `prefers-reduced-motion` tắt hết, `Spinner` và
  `LightField` đứng yên.
- Bóng: thẻ, bảng, thông báo không có bóng. `shadow-lift` chỉ `Dialog` và `Assistant`; `shadow-pop` chỉ `Toast`, `Menu`,
  lịch của `DatePicker`; `halo-now` chỉ quanh bước đang làm của `Steps`.
- `opacity-disabled` 0.45 (luôn kèm lý do thấy được), `opacity-area` 0.08 (vùng tô dưới đường).

Bo góc theo vai (PO 22/12/2026), để nhìn hình là biết cái nào bấm để làm:

| Token | Dùng cho |
|---|---|
| `radius-pill` 999px | Chỉ nút hành động (`Button` mọi biến thể, cả nút chỉ có icon). Ngoài ra số đếm nhỏ, tên người dùng kèm ảnh, thanh tiến độ: chúng không phải nút, ô hay nhãn |
| `radius-xs` 6px | Nhãn trạng thái (`Pill`), tag, ô đánh dấu, `Placeholder`, dòng mở của `Details` |
| `radius-s` 10px | Ô nhập, ô chọn, ô ngày, ô hỏi trợ lý, chip lọc và chip gợi ý (viền 1,5px như ô chọn), mục điều hướng, mục menu, khung bảng |
| `radius-m` 16px | Thẻ, thẻ số, thông báo, toast, khung `Menu` và lịch |
| `radius-l` 24px | Hộp thoại, trợ lý, `LightField` |

App đã chép bản trước 22/12/2026 còn chip, nhãn trạng thái, ô hỏi trợ lý tròn hai đầu: chép lại theo bảng này.

## Thành phần

Tên React trong `window.LiteX` (`bundle.js`), lớp CSS trong `bundle.css`. Cách dùng, prop, bàn phím: `components/<Tên>/README.md`
của Design System.

| Nhóm | Thành phần |
|---|---|
| Khung | `AppShell` (thanh trên, cột điều hướng; dưới 900px menu ba gạch), `PageHeader` (đường dẫn, tên trang, một dòng phụ, nút), `Columns` (`main-side` 2:1, `even`, `side` cột phụ 360px), `Tabs` (gạch chân; cả cho các trang cùng nhóm) |
| Nút, nhập | `Button` (`primary` mặc định, `ghost`, `quiet`, `danger`, `light`; `busy`; cỡ `sm` `md` `lg`), `Field` (`input`, `select`, `textarea`; `hint`, `error`, `numeric`), `Check`, `Chip`, `DatePicker` (gõ `dd/mm/yyyy`, khoảng ngày), `MonthPicker`, `CellInput` (ô nhập trong bảng), `Menu`, `CopyText` |
| Dữ liệu | `DataTable` (`caption`, `numeric`, `code`, `selectable`, `dense`, `maxHeight`), `Pagination` (50 dòng), `Toolbar` (tối đa 5 ô lọc), `ActiveFilters`, `CountTile.Group` (ô đếm bấm để lọc), `Metric`, `Stats`, `Details`, `Timeline`, `ConditionList`, `Steps`, `Progress` |
| Biểu đồ | `ChartFrame`, `LineChart`, `BarList`, hàm `chartPalette()`: skill `bieu-do` |
| Thông báo | `Pill`, `Alert` (tình trạng kéo dài), `Toast` + `Toast.Region` (kết quả việc vừa làm), `Dialog` (việc khó hoàn tác), `EmptyState` (trống, đang tải, lỗi), `Spinner`, `Placeholder` ("LiteX bổ sung") |
| Thương hiệu, trợ lý | `Logo`, `Icon` (nét 1.75, lưới 24px, `currentColor`), `LightField` (chỉ màn đăng nhập, chào, khởi động), `AskBar`, `Assistant`, `AnswerCard`, `Card` (+ `LiteX.Rows`) |

Màn mẫu (xem trước khi làm màn cùng loại): `ManDoiSoat` (trang chủ Đối soát), `ManKenh` (trang một kênh Đối soát),
`ManHangDoi` (hàng đợi hồ sơ bồi thường), `ManHoSo` (một hồ sơ bồi thường, hộp thoại từ chối ba bước), `ManTongQuan`
(cổng Tổng quan).

Chưa có trong Design System (tạm thay theo README của nó): ô chọn có ô tìm (tạm `Field` `select`), công tắc (tạm `Check`),
chú thích khi rê chuột (đặt chữ thẳng trên màn), ngăn kéo cạnh phải (mở trang chi tiết), vùng kéo thả file (nút tải lên),
sắp xếp theo cột của `DataTable`, liên kết "Tới nội dung chính", giữ focus trong `Dialog` (app tự giữ).

## Đổi từ bản cũ

App còn token của Design System "LiteX" cũ (Outfit, Quicksand, gradient; ví dụ Đối soát `static/design.css`, mẫu
`flow/trang/` của LiteX_Data_Flow) thì đổi theo bảng này khi chuyển cả file CSS sang bản mới:

| Bản cũ | Bản mới |
|---|---|
| `--brand-600`, `--brand-500`, `--brand-400` (nền, viền) | `--blue` (rê chuột `--blue-deep`) |
| `--brand-700`, `--info-ink`, `--link` (chữ xanh) | `--blue-ink` |
| `--brand-navy` | `--navy` (dải), `--ink` (chữ) |
| `--brand-tint`, `--brand-tint-strong` | `--blue-soft` |
| `--ink`, `--ink-secondary`, `--ink-muted` | `--ink`, `--muted`, `--muted` |
| `--border`, `--border-strong` / `--border-input` | `--rule` / `--field-line` |
| `--surface` / `--surface-page` / `--surface-subtle` | `--panel` / `--bg` / `--mist` |
| `--success`, `--success-ink` | `--green` (nền `--green-soft`) |
| `--accent-orange`, `--warning-ink` (cần chú ý) | `--amber` (nền `--amber-soft`) |
| `--danger`, `--danger-ink` (lỗi, đỏ) | `--orange` (nền `--orange-soft`) |
| `--gradient-brand`, `--gradient-title`, `--gradient-hot` | Bỏ: nút chính, tiêu đề, thanh tiến trình, thanh đầu dùng màu đặc |
| Outfit, Quicksand viết hoa, `--font-mono` | Mona Sans; tiêu đề viết hoa chữ đầu, `wdth` 118; mã dùng `.lx-num` |
| `--radius-md` 10 (nút, ô nhập) | `--radius-pill` (nút), `--radius-s` 10 (ô nhập) |
| `--radius-lg` 20 (thẻ, bảng, hộp thoại) | `--radius-m` 16 (thẻ), `--radius-s` 10 (khung bảng), `--radius-l` 24 (hộp thoại) |
| `--radius-xl` 30 (tag), `--radius-full` (chip) | `--radius-xs` 6 (tag, nhãn trạng thái), `--radius-s` 10 (chip lọc) |
| Nút 48px, nút nhỏ 40px, hàng bảng 36px | `--control` 40, `--control-sm` 32, `--row` 44 |
| `--ease` `cubic-bezier(.25,.46,.45,.94)` 300ms | `--ease-out`, `--duration-*` |
| `.btn.primary`, `.btn` | `.lx-btn`, `.lx-btn-ghost` |
| `.pill.ok/.warn/.err/.brand` (có quầng) | `.lx-pill-done/-attention/-error/-info` (không quầng, bo `--radius-xs`) |
| `.alert.a-ok/...`, `.card`, `.metric`, `table.tbl`, `dialog.dlg`, `.toast` | `.lx-alert-*`, `.lx-card`, `.lx-metric`, `.lx-table` trong `.lx-table-wrap`, `.lx-dialog`, `.lx-toast` |
