# Nghiệp vụ LiteX — trích đoạn cho eval

## 1. Thu phí theo kỳ

- **MB An ninh mạng / Màn hình điện thoại (SP3, SP4) — thu ngay khi khách đủ tiền** từ 0h 25/09/2026 (trước đó thu
  theo lịch). Cửa sổ thu lại bình thường 15 ngày (độ trễ 0–14 ngày sau ngày đến hạn).
- **SP3 `payment_start_date` có giờ trong ngày** (giờ mua); khoảng 27% kỳ được thu trước mốc đó vài giờ cùng ngày →
  tính độ trễ bằng `DATEDIFF` theo ngày và `GREATEST(…, 0)`.
- Kỳ chưa thu có `payment_status_mtime` NULL: không xem được các lần thử thu.
- Kỳ chưa thu **không** làm hủy đơn: đơn vẫn `order_status = 5`, khoảng 37% trả lại ở kỳ sau (MB SP3, 12/10/2026).
- **Bệnh lý nghiêm trọng (SP6):** kỳ 1 khuyến mãi; khi thu thì thu gộp kỳ 2–12 cùng lúc (275.000đ). Hủy sau thu tập
  trung trong 3 ngày sau ngày thu (đo 30/10/2026). Tổng tiền lệch giữa các báo cáo thường do có hoặc không loại đơn đã
  hủy.
- **So sánh tỷ lệ thu giữa hai giai đoạn:** so cùng ngày trong tháng (cuối tháng tự nhiên thấp hơn đầu tháng) và cùng
  nhóm khách (kỳ k tháng này với kỳ k−1 tháng trước); đối chứng là cùng phép so một tháng trước đó.
- Ngày thu phí có thể được **ghi bù** (`payment_status_mtime` sau `paid_time` vài ngày): snapshot buổi sáng có thể thấy
  "không thu" rồi số liệu tự đổi sau. Kéo lại trước khi kết luận MB dừng thu.


## 2. Nguồn số liệu ngoài Doris

BIDV: số đơn, thu phí lấy ở Portal BIC (API), không có trong Doris.

## 4. Viết cho Vận hành và PO

Áp dụng cho email, báo cáo, tài liệu yêu cầu gửi Vận hành hoặc PO:

- Tiếng Việt thông thường: không viết tắt (KH, SP, HL, BLNT, T-1…), không ký hiệu (▲ ▼ Δ →, "pp"), không thuật ngữ
  dữ liệu (cohort, baseline, D0, median…), không mã bảng, mã cột, mã quy tắc hay mã cặp như `VDS_4`.
- So sánh bằng hai con số ("từ 87,4% xuống 83,3%"); mức độ viết bằng chữ; ngắn (mỗi vấn đề nhắc một lần, khoảng 600 chữ
  ngoài bảng số liệu). Chi tiết kỹ thuật để ở file Excel đính kèm.
- Không giao việc cho người/nhóm trong thân email, không có mục "câu hỏi cho đối tác"; việc chờ xác nhận ghi ngắn trong ô
  sản phẩm của bảng.
- Màu: mỗi màu một nghĩa, có chữ trong ô màu — đỏ đậm = xử lý ngay, đỏ nhạt = cần kiểm tra, vàng = theo dõi, xanh =
  chờ xác nhận; không tô xám.
- Tên sản phẩm luôn theo `schema.md` §5.2, dạng "<tên> – <kênh>"; không dùng tên thương mại của kênh.

## 5. Mục tiêu vận hành

Chốt 19/11/2026 (PO). Các trang báo cáo vẽ vạch mục tiêu và câu kết luận ghi "đạt" hay "chưa đạt"; đổi mục tiêu thì sửa
hằng số ở trang tương ứng (LiteX_Data_Flow `flow/trang/`) và dòng ở đây.

| Chỉ số | Mục tiêu | Cách tính | Trang (hằng số) |
|---|---|---|---|
| Nghe trong 20 giây | 90% | Cuộc tổng đài viên nghe trong 20 giây đầu, trên cuộc vào hàng đợi chờ tổng đài viên | Báo cáo chăm sóc khách hàng (`MUC_TIEU_20S`) |
| Hồ sơ bồi thường có kết quả trong hạn | 95% | Kết quả đầu tiên đến khách trong hạn trả kết quả của sản phẩm, ngày làm việc, không tính thời gian chờ khách bổ sung (đồng hồ của litex-claims) | Báo cáo bồi thường (`MUC_TIEU_HAN`) |
| Tỷ lệ thu phí đúng ngày | 80% | Kỳ phí thu được không muộn hơn ngày đến hạn (chỉ số cảnh báo K06, điểm ngày 0 của đường cong thu) | Dashboard trang cảnh báo (`MUC_TIEU_DUNG_NGAY`) |

## 6. Xuất số liệu ra file

Chốt 28/11/2026 (PO). Áp dụng cho file Claude hoặc script phân tích xuất ra (danh sách, bảng số); nút xuất Excel có sẵn
trong các app giữ nguyên.

- Luôn xuất **CSV**, kể cả file nhỏ. Mã hóa UTF-8 có BOM (`utf-8-sig`) để Excel hiện đúng dấu tiếng Việt; số để nguyên,
  không chèn dấu ngăn nghìn.
- Excel mở CSV tự đổi mã dài thành số: `order_id` 18 số, số GCN, mã có số 0 đầu mất chữ số. Khi file có cột như vậy,
  nhắc người nhận mở bằng Data → From Text/CSV và chọn kiểu Text cho các cột mã.
- Phân nhóm khách trong phân tích: nhóm dưới 10 khách thì gộp vào nhóm lớn hơn hoặc nhóm "Khác", để không nhận ra được
  từng người.
