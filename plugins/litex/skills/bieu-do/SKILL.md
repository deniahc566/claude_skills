---
name: bieu-do
description: "Vẽ và rà biểu đồ, thẻ số, bảng số cho trang báo cáo, cổng Tổng quan, LiteX Analytics, slide và file phân tích của LiteX: chọn loại biểu đồ, tiêu đề nói kết luận, nhãn số, vạch mục tiêu, bảng màu LiteX (chart-1 đến chart-6 của Design System LiteX nội bộ, ChartFrame, LineChart, BarList, chartPalette). Dùng khi thêm hoặc sửa biểu đồ (Chart.js ở flow/trang, litex-analytics), vẽ hình cho báo cáo, hoặc review một trang số liệu."
---

# Biểu đồ LiteX

Người xem là Vận hành, PO, đối tác: nhìn một lần phải biết số đang tốt hay xấu, so với gì. Màu, chữ và thành phần biểu
đồ theo Design System "LiteX nội bộ" (link và cách đọc ở skill `giao-dien`), mục `2-bieu-do.md` và README của
`ChartFrame`, `LineChart`, `BarList`; khác nhau thì theo bản gốc rồi sửa skill này. Skill `dataviz` có sẵn thì dùng nó
cho phương pháp chung (chọn dạng, kiểm bảng màu); bảng màu, cách ghi số, nhãn và chữ của skill này đè lên mặc định của
`dataviz`.

## Ý chính trước khi vẽ

Biểu đồ thuộc một trong hai loại; loại quyết định tiêu đề và màu:

- **Hình gửi đi**: số chốt lúc gửi (slide, báo cáo, email, hình trả lời một câu hỏi số liệu). Trước khi chọn dạng, viết
  một câu **ý chính**: số nói gì, so với gì, người đọc cần làm gì ("Tỷ lệ thu phí đúng ngày tháng 11 giảm 6 điểm, chủ
  yếu ở kênh ví; Vận hành nhắc khách kênh ví trước hạn"). Dạng, tiêu đề và chỗ tô màu đều lấy từ câu này. Chưa viết
  được câu đó thì phân tích tiếp (skill `so-lieu`) hoặc hỏi người giao việc, rồi mới vẽ.
- **Trang theo dõi**: số đổi theo ngày, người xem tự lọc và tự tìm chỗ lệch (cổng Tổng quan, LiteX Analytics, tab
  Dashboard).

## Chọn dạng

| Câu hỏi | Dạng | Trong app nạp `bundle.js` |
|---|---|---|
| Một con số cả kỳ | Thẻ số, so kỳ liền trước và cùng kỳ năm trước | `Metric` (số chính), `Stats` (số phụ trong thẻ) |
| Số việc cần làm theo nhóm, bấm để lọc | Ô đếm | `CountTile` |
| So các nhóm (đối tác, sản phẩm, đầu số) | Cột, hoặc thanh ngang khi tên dài | `BarList`, Chart.js |
| Theo thời gian | Đường; cột khi dưới 4 điểm hoặc là số đếm theo ngày ít điểm | `LineChart` (một dãy chính), Chart.js |
| Thành phần của tổng | Cột chồng (nhãn là tổng của chồng) | Chart.js |
| Đường cong thu, giữ chân theo tuổi | Đường, trục ngang là "ngày sau ngày đến hạn" | Chart.js |
| Tra từng con số | Bảng, cột số canh phải | `DataTable` |

Trong app, biểu đồ đặt trong `ChartFrame` (tiêu đề, dòng đơn vị và kỳ, chú giải, nguồn, "chưa có số liệu"), khung đặt
trong một `Card` không tiêu đề.

- Một trục số mỗi biểu đồ. Hai chỉ số khác đơn vị vẽ hai biểu đồ cạnh nhau (như trang Phân tích; `Columns`
  `layout: 'even'`).
- Tối đa 5 nhóm lớn nhất, phần còn lại gộp "Khác" màu `chart-other` (như `TOI_DA_NHOM` của `flow/phan_tich.py`).
- Cột, thanh xếp theo giá trị, lớn nhất trước, "Khác" cuối. Nhóm có thứ tự sẵn (thời gian, nhóm tuổi, ngày sau hạn) giữ
  thứ tự đó.

## Chữ trên biểu đồ

- Tiêu đề nói **kết luận** (hình gửi đi: câu ý chính rút gọn): "Tỷ lệ thu phí đúng ngày dưới mục tiêu 3 ngày liền".
  Không chỉ ghi tên chỉ số, không viết dạng câu hỏi (PO 25/12/2026).
- Dòng phụ dưới tiêu đề (`sub` của `ChartFrame`) nói đơn vị bằng chữ và kỳ ("Giấy chứng nhận mỗi ngày, 01/12 đến
  14/12/2026"); trục số cũng ghi đơn vị bằng chữ ("triệu đồng", "đơn", "phần trăm kỳ đã thu"); số kiểu Việt Nam (1.234;
  12,5%) trên nhãn và trục.
- Dòng nguồn (`source`) ghi nguồn và giờ cập nhật; dữ liệu giả ghi "Dữ liệu minh họa".
- Tên sản phẩm "<tên> – <kênh>"; chữ khác theo skill `van-ban`.
- Kỳ chưa có số liệu ghi rõ "chưa có số liệu" (`ChartFrame` `empty`); trong một đường thì để trống điểm đó (`y: null`),
  không vẽ 0 thay cho thiếu.
- Canvas có `role="img"` và `aria-label` (`label` của `LineChart`, `BarList`) nói kết luận như tiêu đề, không chỉ tên
  chỉ số; số chi tiết có ở bảng cùng trang hoặc trong `Details`.

## Nhãn số, vạch mục tiêu, lưới, chú giải (Chart.js)

- Nhãn số qua plugin chung `nhan-so.js` (LiteX_Data_Flow `site/reports/litex/assets/`, cùng bản với litex-analytics
  `static/js/nhan-so.js`): `options.plugins.nhanSo = { dinhDang }`; plugin tự bỏ nhãn khi chật. Đọc chú thích đầu file
  trước khi dùng tùy chọn.
- Vạch mục tiêu, mức chung: `nhanSo.vach` của cùng plugin; vạch mục tiêu và chữ "Mục tiêu" màu `amber`, nét đứt. Mục
  tiêu vận hành và câu "đạt / chưa đạt": `nghiep-vu.md` §5.
- Tên dài ở trục thanh ngang: `ticks.callback: NhanSo.gonNhan`.
- Sửa `nhan-so.js` ở một repo thì chép sang repo kia và tăng `?v=` ở mọi chỗ nạp file.
- Lưới: tắt ở trục nhóm và trục thời gian; trục số giữ lưới mảnh màu `rule` (`p.grid` của `chartPalette()`), bỏ viền
  trục (`border: { display: false }`).
- Chú giải chỉ bật khi có từ hai dãy; một dãy thì tiêu đề gọi tên dãy.
- Trục thời gian: `ticks: { maxRotation: 0, autoSkip: true, maxTicksLimit: 14 }`, còn 6 ở rộng 390 px; bước không hiển
  nhiên thì trục ghi tên bước (`title: 'ngày làm việc'`).
- `animation: false` ở mọi biểu đồ (như `cong.html`): số hiện ngay, đổi bộ lọc không chạy lại hiệu ứng, ảnh chụp
  Playwright không bắt hình đang vẽ dở.

## Màu

- Bảng màu dãy theo thứ tự cố định, token của Design System: `chart-1` `#0A66E8` (bằng `blue`), `chart-2` `#FF6B00`,
  `chart-3` `#1BAF7A`, `chart-4` `#4A3AA7` (giao diện tối `#8576E8`), `chart-5` `#E87BA4`, `chart-6` `#1B8332`; "Khác"
  `chart-other` `#888888`. Biểu đồ một dãy chỉ dùng `chart-1`. Màu đầu cũ `#0D87E1` (bản "LiteX" trước 14/12/2026) còn
  ở trang nào thì đổi sang `chart-1` khi đụng tới trang đó.
- Chart.js không đọc được biến CSS: lấy màu bằng `LiteX.chartPalette()` (`series` 6 màu, `other`, `target` = `amber`,
  `grid`, `tick`, `ink`, `surface`, `font`) và gọi lại khi đổi giao diện sáng tối. Trang không nạp `bundle.js` thì đọc
  `--chart-1`…`--chart-6`, `--chart-other`, `--amber`, `--rule`, `--muted`, `--ink`, `--panel`, `--font-sans` bằng
  `getComputedStyle` theo cùng cách. Đặt `Chart.defaults.font.family = p.font`, `Chart.defaults.color = p.tick`.
- `chart-2`, `chart-3`, `chart-5` dưới 3:1 trên nền sáng: dãy dùng các màu này luôn có nhãn số hoặc chú giải bằng chữ.
  Với đường, màu không đứng một mình: chú giải bật, nhãn số ở điểm cuối mỗi đường (`nhan-so.js` tự làm khi biểu đồ chỉ
  có đường).
- Người mù màu đỏ lục khó tách `chart-3` với `chart-5`; `chart-1` với `chart-4`, `chart-3` với `chart-6` cũng gần nhau.
  Có cả hai màu của một cặp thì ghi tên dãy ngay trên đường hoặc cột; không đặt `chart-3` cạnh `chart-6` trong cột
  chồng.
- Dãy so sánh mờ (kỳ trước, mức chung, số theo ngày phía sau đường trung bình) và "Khác" dùng `chart-other`; vạch mục
  tiêu `amber` nét đứt.
- Trang theo dõi: màu gắn với đối tượng (kênh, công ty, sản phẩm) và giữ nguyên khi lọc: bỏ một kênh khỏi bộ lọc thì
  các kênh còn lại không đổi màu.
- Hình gửi đi: chỗ mang ý chính (một dãy, một cột, một đoạn đường) tô `chart-1`, hoặc màu theo nghĩa khi ý chính là tốt,
  xấu; mọi dãy khác `chart-other` `#888888`. Bảng màu dãy dùng khi ý chính là phép so giữa các dãy.
- Màu trạng thái (`green`, `amber`, `orange`) không làm màu dãy, trừ khi dãy chính là trạng thái đó. Màu có nghĩa (kết
  quả hồ sơ như "được bồi thường" `chart-6` ở báo cáo bồi thường) giữ nghĩa đó trên trang của nó: trang nào đã dùng một
  màu để nói kết quả thì không dùng cùng màu đó cho dãy khác. Các bộ màu theo nghĩa: skill `giao-dien`, TOKENS.md.

## Biểu đồ trong email

Email không chạy JavaScript hay SVG: biểu đồ là ảnh PNG vẽ bằng matplotlib theo token LiteX (LiteX_Data_Flow
`src/bieu_do.py`), gắn vào thư. Cùng quy tắc chữ, màu, lưới, chú giải như trên; nhãn số vẽ thẳng lên ảnh. Màu, font của
`src/bieu_do.py` phải khớp token bản mới (`chart-*`, Mona Sans): còn bản cũ thì báo người dùng trước khi đổi.

## Slide, báo cáo nhiều hình

- Mỗi slide một ý chính: tiêu đề slide là câu ý chính, hình bên dưới chứng minh câu đó.
- Thứ tự: tình hình (số so với mục tiêu, kỳ trước) → chỗ lệch và nguyên nhân → việc cần làm, người làm, hạn. Slide hoặc
  đoạn cuối là việc cần làm.

## Kiểm trước khi xong

1. Số trên biểu đồ khớp bảng số cùng trang và khớp nguồn (`mart`, trang cảnh báo); kỳ, bộ lọc ghi rõ.
2. Chụp ảnh ở rộng 1440 và 390 px, giao diện sáng và tối, xem: nhãn không đè nhau, chữ "Mục tiêu" không đè đường, chú
   giải đọc được, màu dãy đổi đúng theo giao diện.
3. Thử một bộ lọc còn ít dữ liệu và một kỳ chưa có số: biểu đồ vẫn đúng và nói rõ.
4. Hình gửi đi: nhìn ảnh chụp vài giây, mắt dừng đúng chỗ mang ý chính. Slide, báo cáo nhiều hình: đọc riêng các tiêu đề
   từ đầu đến cuối ra đủ câu chuyện, từ tình hình tới việc cần làm.
