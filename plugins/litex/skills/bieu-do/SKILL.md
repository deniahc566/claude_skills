---
name: bieu-do
description: Vẽ và rà biểu đồ, thẻ số, bảng số cho trang báo cáo, cổng Tổng quan, LiteX Analytics, slide và file phân tích của LiteX: chọn loại biểu đồ, tiêu đề nói kết luận, nhãn số, vạch mục tiêu, bảng màu LiteX. Dùng khi thêm hoặc sửa biểu đồ (Chart.js ở flow/trang, litex-analytics), vẽ hình cho báo cáo, hoặc review một trang số liệu.
---

# Biểu đồ LiteX

Người xem là Vận hành, PO, đối tác: nhìn một lần phải biết số đang tốt hay xấu, so với gì. Skill `dataviz` có sẵn thì
dùng nó cho phương pháp chung (chọn dạng, kiểm bảng màu); skill này giữ quy ước riêng của LiteX.

## Chọn dạng

| Câu hỏi | Dạng |
|---|---|
| Một con số cả kỳ | Thẻ số, so kỳ liền trước và cùng kỳ năm trước |
| So các nhóm (đối tác, sản phẩm, đầu số) | Cột, hoặc thanh ngang khi tên dài |
| Theo thời gian | Đường; cột khi là số đếm theo ngày ít điểm |
| Thành phần của tổng | Cột chồng (nhãn là tổng của chồng) |
| Đường cong thu, giữ chân theo tuổi | Đường, trục ngang là "ngày sau ngày đến hạn" |
| Tra từng con số | Bảng, cột số canh phải |

- Một trục số mỗi biểu đồ. Hai chỉ số khác đơn vị vẽ hai biểu đồ cạnh nhau (như trang Phân tích).
- Tối đa khoảng 6 dãy; phần còn lại gộp "Khác" màu xám.

## Chữ trên biểu đồ

- Tiêu đề nói **kết luận** hoặc câu hỏi biểu đồ trả lời ("Tỷ lệ thu phí đúng ngày dưới mục tiêu 3 ngày liền"), không chỉ
  tên chỉ số.
- Trục số có đơn vị bằng chữ ("triệu đồng", "đơn", "phần trăm kỳ đã thu"); số kiểu Việt Nam (1.234; 12,5%).
- Tên sản phẩm "<tên> – <kênh>"; chữ khác theo skill `van-ban`.
- Dải chưa có số liệu ghi rõ "chưa có số liệu"; không vẽ 0 thay cho thiếu.

## Nhãn số và vạch mục tiêu (Chart.js)

- Nhãn số qua plugin chung `nhan-so.js` (LiteX_Data_Flow `site/reports/litex/assets/`, cùng bản với litex-analytics
  `static/js/nhan-so.js`): `options.plugins.nhanSo = { dinhDang }`; plugin tự bỏ nhãn khi chật. Đọc chú thích đầu file
  trước khi dùng tùy chọn.
- Vạch mục tiêu, mức chung: `nhanSo.vach` của cùng plugin. Mục tiêu vận hành và câu "đạt / chưa đạt": `nghiep-vu.md` §5.
- Tên dài ở trục thanh ngang: `ticks.callback: NhanSo.gonNhan`.
- Sửa `nhan-so.js` ở một repo thì chép sang repo kia và tăng `?v=` ở mọi chỗ nạp file.

## Màu

- Bảng màu dãy theo thứ tự cố định: `#0D87E1`, `#FF6B00`, `#1BAF7A`, `#4A3AA7`, `#E87BA4`, `#1B8332`; "Khác" `#888888`.
  Đã kiểm tách màu cho người mù màu với các cặp kề nhau.
- Màu gắn với đối tượng (kênh, công ty, sản phẩm) và giữ nguyên khi lọc.
- Màu mức độ (đỏ, cam, vàng, xanh theo `van-ban`) chỉ dùng cho chấm cảnh báo, không dùng làm màu dãy.

## Kiểm trước khi xong

1. Số trên biểu đồ khớp bảng số cùng trang và khớp nguồn (`mart`, trang cảnh báo); kỳ, bộ lọc ghi rõ.
2. Chụp ảnh ở rộng 1440 và 390 px, xem: nhãn không đè nhau, chữ vạch mục tiêu không đè đường, chú giải đọc được.
3. Thử một bộ lọc còn ít dữ liệu và một kỳ chưa có số: biểu đồ vẫn đúng và nói rõ.
