---
name: bieu-do
description: "Vẽ và rà biểu đồ, thẻ số, bảng số cho trang báo cáo, cổng Tổng quan, LiteX Analytics, slide và file phân tích của LiteX: chọn loại biểu đồ, tiêu đề nói kết luận, nhãn số, vạch mục tiêu, bảng màu LiteX. Dùng khi thêm hoặc sửa biểu đồ (Chart.js ở flow/trang, litex-analytics), vẽ hình cho báo cáo, hoặc review một trang số liệu."
---

# Biểu đồ LiteX

Người xem là Vận hành, PO, đối tác: nhìn một lần phải biết số đang tốt hay xấu, so với gì. Skill `dataviz` có sẵn thì
dùng nó cho phương pháp chung (chọn dạng, kiểm bảng màu); bảng màu, cách ghi số, nhãn và chữ của skill này đè lên mặc
định của `dataviz`.

## Ý chính trước khi vẽ

Biểu đồ thuộc một trong hai loại; loại quyết định tiêu đề và màu:

- **Hình gửi đi**: số chốt lúc gửi (slide, báo cáo, email, hình trả lời một câu hỏi số liệu). Trước khi chọn dạng, viết
  một câu **ý chính**: số nói gì, so với gì, người đọc cần làm gì ("Tỷ lệ thu phí đúng ngày tháng 11 giảm 6 điểm, chủ
  yếu ở kênh ví; Vận hành nhắc khách kênh ví trước hạn"). Dạng, tiêu đề và chỗ tô màu đều lấy từ câu này. Chưa viết
  được câu đó thì phân tích tiếp (skill `so-lieu`) hoặc hỏi người giao việc, rồi mới vẽ.
- **Trang theo dõi**: số đổi theo ngày, người xem tự lọc và tự tìm chỗ lệch (cổng Tổng quan, LiteX Analytics, tab
  Dashboard).

## Chọn dạng

| Câu hỏi | Dạng |
|---|---|
| Một con số cả kỳ | Thẻ số, so kỳ liền trước và cùng kỳ năm trước |
| So các nhóm (đối tác, sản phẩm, đầu số) | Cột, hoặc thanh ngang khi tên dài |
| Theo thời gian | Đường; cột khi dưới 4 điểm hoặc là số đếm theo ngày ít điểm |
| Thành phần của tổng | Cột chồng (nhãn là tổng của chồng) |
| Đường cong thu, giữ chân theo tuổi | Đường, trục ngang là "ngày sau ngày đến hạn" |
| Tra từng con số | Bảng, cột số canh phải |

- Một trục số mỗi biểu đồ. Hai chỉ số khác đơn vị vẽ hai biểu đồ cạnh nhau (như trang Phân tích).
- Tối đa 5 nhóm lớn nhất, phần còn lại gộp "Khác" màu xám (như `TOI_DA_NHOM` của `flow/phan_tich.py`).
- Cột, thanh xếp theo giá trị, lớn nhất trước, "Khác" cuối. Nhóm có thứ tự sẵn (thời gian, nhóm tuổi, ngày sau hạn) giữ
  thứ tự đó.

## Chữ trên biểu đồ

- Tiêu đề nói **kết luận** (hình gửi đi: câu ý chính rút gọn) hoặc câu hỏi biểu đồ trả lời ("Tỷ lệ thu phí đúng ngày
  dưới mục tiêu 3 ngày liền"), không chỉ tên chỉ số.
- Trục số có đơn vị bằng chữ ("triệu đồng", "đơn", "phần trăm kỳ đã thu"); số kiểu Việt Nam (1.234; 12,5%).
- Tên sản phẩm "<tên> – <kênh>"; chữ khác theo skill `van-ban`.
- Dải chưa có số liệu ghi rõ "chưa có số liệu"; không vẽ 0 thay cho thiếu.
- Canvas có `role="img"` và `aria-label` nói kết luận như tiêu đề, không chỉ tên chỉ số.

## Nhãn số, vạch mục tiêu, lưới, chú giải (Chart.js)

- Nhãn số qua plugin chung `nhan-so.js` (LiteX_Data_Flow `site/reports/litex/assets/`, cùng bản với litex-analytics
  `static/js/nhan-so.js`): `options.plugins.nhanSo = { dinhDang }`; plugin tự bỏ nhãn khi chật. Đọc chú thích đầu file
  trước khi dùng tùy chọn.
- Vạch mục tiêu, mức chung: `nhanSo.vach` của cùng plugin. Mục tiêu vận hành và câu "đạt / chưa đạt": `nghiep-vu.md` §5.
- Tên dài ở trục thanh ngang: `ticks.callback: NhanSo.gonNhan`.
- Sửa `nhan-so.js` ở một repo thì chép sang repo kia và tăng `?v=` ở mọi chỗ nạp file.
- Lưới: tắt ở trục nhóm và trục thời gian; trục số giữ lưới nét liền mảnh màu `--chart-grid` (`#E6E8EE` trên nền sáng).
- Chú giải chỉ bật khi có từ hai dãy; một dãy thì tiêu đề gọi tên dãy.
- Trục thời gian: `ticks: { maxRotation: 0, autoSkip: true, maxTicksLimit: 14 }`, còn 6 ở rộng 390 px; bước không hiển
  nhiên thì trục ghi tên bước (`title: 'ngày làm việc'`).
- `animation: false` ở mọi biểu đồ (như `cong.html`): số hiện ngay, đổi bộ lọc không chạy lại hiệu ứng, ảnh chụp
  Playwright không bắt hình đang vẽ dở.

## Màu

- Bảng màu dãy theo thứ tự cố định: `#0D87E1`, `#FF6B00`, `#1BAF7A`, `#4A3AA7`, `#E87BA4`, `#1B8332`; "Khác" `#888888`.
  Trang cảnh báo ghi đã kiểm tách màu cho người mù màu với các cặp kề nhau (chú thích CSS tab Dashboard của
  `flow/trang/canh_bao_van_hanh.html`); đổi bảng màu thì kiểm lại bằng công cụ của skill `dataviz`.
- `#FF6B00`, `#1BAF7A`, `#E87BA4` chỉ đạt 2,7–2,9:1 trên nền trắng: đủ cho cột, thanh, vùng tô. Với đường, màu không
  đứng một mình: chú giải bật, nhãn số ở điểm cuối mỗi đường (`nhan-so.js` tự làm khi biểu đồ chỉ có đường), dãy so
  sánh (kỳ trước, mục tiêu, mức chung) nét đứt `borderDash: [6, 4]`, dãy chính nét liền.
- Trang theo dõi: màu gắn với đối tượng (kênh, công ty, sản phẩm) và giữ nguyên khi lọc.
- Hình gửi đi: chỗ mang ý chính (một dãy, một cột, một đoạn đường) tô `#0D87E1`, hoặc màu theo nghĩa khi ý chính là tốt,
  xấu; mọi dãy khác xám `#888888`. Bảng màu dãy dùng khi ý chính là phép so giữa các dãy.
- Màu có nghĩa (mức cảnh báo; kết quả hồ sơ như "được bồi thường" `#1B8332` ở báo cáo bồi thường) giữ nghĩa đó trên
  trang của nó: trang nào đã dùng một màu để nói kết quả thì không dùng cùng màu đó cho dãy khác. Các bộ màu: skill
  `giao-dien`, TOKENS.md mục "Màu theo nghĩa".

## Biểu đồ trong email

Email không chạy JavaScript hay SVG: biểu đồ là ảnh PNG vẽ bằng matplotlib theo token LiteX (LiteX_Data_Flow
`src/bieu_do.py`), gắn vào thư. Cùng quy tắc chữ, màu, lưới, chú giải như trên; nhãn số vẽ thẳng lên ảnh.

## Slide, báo cáo nhiều hình

- Mỗi slide một ý chính: tiêu đề slide là câu ý chính, hình bên dưới chứng minh câu đó.
- Thứ tự: tình hình (số so với mục tiêu, kỳ trước) → chỗ lệch và nguyên nhân → việc cần làm, người làm, hạn. Slide hoặc
  đoạn cuối là việc cần làm.

## Kiểm trước khi xong

1. Số trên biểu đồ khớp bảng số cùng trang và khớp nguồn (`mart`, trang cảnh báo); kỳ, bộ lọc ghi rõ.
2. Chụp ảnh ở rộng 1440 và 390 px, xem: nhãn không đè nhau, chữ vạch mục tiêu không đè đường, chú giải đọc được.
3. Thử một bộ lọc còn ít dữ liệu và một kỳ chưa có số: biểu đồ vẫn đúng và nói rõ.
4. Hình gửi đi: nhìn ảnh chụp vài giây, mắt dừng đúng chỗ mang ý chính. Slide, báo cáo nhiều hình: đọc riêng các tiêu đề
   từ đầu đến cuối ra đủ câu chuyện, từ tình hình tới việc cần làm.
