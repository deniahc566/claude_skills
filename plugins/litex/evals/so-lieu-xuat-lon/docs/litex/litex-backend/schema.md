# Schema DB `litex_backend` (Apache Doris) — trích đoạn cho eval

> Trích từ litex-server/context/litex-backend/schema.md, bỏ phần kết nối và địa chỉ.

**Không có trong Doris:** BIDV (lấy qua Portal BIC); lịch sử trạng thái / snapshot hằng ngày; mã lỗi thu phí.

## 5. Danh mục mã

Số liệu phân bố đo trên `order_checkout_combined_tab` ngày 01/11/2026.

### 5.1 `order_status`

| Mã | Nghĩa | Số đơn |
|---|---|---|
| 1 | Nháp / chờ thanh toán (SP7: đã có số GCN nhưng chưa ký; còn lại là TNDS cũ) | 181 |
| 3 | SP7 đã thu tay nhưng chưa ký GCN | 2 |
| 5 | Đang hiệu lực (gồm cả đơn đã **yêu cầu không tái tục**) | 5,14 triệu |
| 6 | Đã hủy (`order_cancelled_ext_info.cancelled_time` có giá trị) | 347 nghìn |

### 5.2 `sub_order_type` — sản phẩm (tên thống nhất)

| Mã | Tên | Kênh trong Doris | Cách thu phí |
|---|---|---|---|
| 1 | TNDS Xe máy | — (27 đơn thử 2025) | |
| 2 | TNDS Ô tô | — (9 đơn thử 2025) | |
| 3 | Bảo hiểm An ninh mạng | MB, VIB, VDS | Theo kỳ tháng (fee tab, kind 1+2); VDS có thêm thu hộ VBI (§3.7) |
| 4 | Bảo hiểm Màn hình điện thoại | MB, VDS | Theo kỳ tháng (fee tab, kind 1+2) |
| 5 | Vật chất xe Ô tô | — | |
| 6 | Bệnh lý nghiêm trọng | MB (nhà bảo hiểm MBL) | Theo kỳ (fee tab, kind 3+4); thu gộp kỳ 2–12 một lần = 275.000đ |
| 7 | Sức khỏe | Sacombank (`open_api_client_id` NULL) | Trả 1 lần/năm — `health_insurance_checkout_ext_info` |
| 8 | Tai nạn chuyến đi | VDS (ePass) | Trả 1 lần — `checkout_total_amount` (3.000đ, hoặc 1.364đ gói khuyến mãi) |

Hiển thị: `<tên> – <kênh>`, vd "Bảo hiểm An ninh mạng – BIDV". Không dùng tên thương hiệu kênh (Mất tiền MB đền, CareOne, ePass...) làm tên sản phẩm.
Tên thương mại của từng kênh (Bảo An Tài Khoản, Mất tiền MB đền…) ứng với sản phẩm nào: `../he-thong.md` mục "Tên thương mại
của sản phẩm".


## 6. Định nghĩa nghiệp vụ → cột

| Chỉ số | Cách lấy |
|---|---|
| Đơn tạo / cấp mới theo ngày | `combined.ctime` (đổi giờ VN). "Đã cấp" = `order_status = 5` (nêu rõ có trừ đơn đã hủy hay không) |
| Khách hàng duy nhất | `COUNT(DISTINCT insured_person_paper_no)` |
| Hủy | `order_status = 6`, ngày = `order_cancelled_ext_info.cancelled_time` (không dùng `mtime`) |
| Hủy tái tục (MB) | `order_status = 5 AND json_extract_int(extinfo,'$.order_non_renewal_info.requested_time') > 0`, ngày = `requested_time`. "KH hủy" của MB = gộp nhóm này với status 6. MB SP4 không có loại này |
| Thu phí thành công | fee tab `is_paid = true AND paying_party_code = 2`, theo `paid_time`; tiền = `SUM(paid_amount)` mọi kind |
| Phải thu / đến hạn | fee tab `paying_party_code = 2`, theo `payment_start_date`; bỏ kỳ của đơn đã hủy trước hạn (`order_status <> 6 OR cancelled_time > payment_start_date OR is_paid`) |
| Group theo ngày hiệu lực | JOIN `combined` lấy `effective_start_date` (+ lọc `open_api_client_id`, `sub_order_type` để thu hẹp) |
| Ngày thu dự kiến Bệnh lý nghiêm trọng | Hiệu lực + 30 nếu hiệu lực < 28/07/2026, + 43 nếu ≥ 28/07/2026 (mốc mở) |
| Hủy sau thu | kỳ `is_paid`, `order_status = 6`, `paid_time ≤ cancelled_time < paid_time + N×86400` |
| Doanh thu sản phẩm trả 1 lần | SP8, EPASS: `checkout_total_amount` (status 5). SP7: `health_insurance_checkout_ext_info.paid_amount` (= `total_price`) |
| Phí VDS An ninh mạng thu hộ VBI | `vbi_proxy_request_tab` `request_type = 1 AND vbi_result = 1`, theo `payment_date` |
| Đơn MIC | §5.3 |
| Tiền hoàn | `order_refund_tab.refund_amount_required`, đã hoàn khi `refund_status = 2`, theo `refunded_time` |


## 7. Bẫy thường gặp

1. **Thời gian**: cột là unix giây UTC → `CONVERT_TZ(FROM_UNIXTIME(x), '+00:00', 'Asia/Ho_Chi_Minh')`, lọc khoảng ngày bằng so sánh chuỗi sau `CONVERT_TZ`. Thêm `x > 0 AND x < 4000000000` để loại rác. Ngày sinh âm (trước 1970) → `DATE_ADD('1970-01-01', INTERVAL x SECOND)` / `SECONDS_ADD`, không dùng `FROM_UNIXTIME`.
2. **IN-list lớn + JSON** → mất pushdown, quét JSON cả bảng, timeout. Làm 2 bước: lọc IN-list trên cột tách sẵn → lấy `gcn_sn`/`order_id`, rồi lấy JSON theo lô nhỏ (~60–100).
3. **Fee tab**: luôn chặn dưới ngày; không parse `order_extinfo` line_items (JOIN combined thay thế: >600s → <2s). Bảng có sẵn kỳ tương lai → luôn lọc `payment_start_date ≤ ngày chốt`.
4. **SĐT/CCCD**: lưu dạng chuỗi có số 0 đầu (`0912345678`, CCCD 12 số). `dq.py` hiển thị mất số 0 đầu → kiểm bằng `CONCAT('#', col)` / `LENGTH(col)`. Mã `bigint` 18 số cũng nên xuất qua `CAST(... AS STRING)`.
5. **Cột `*_list`** là VARIANT chứa chuỗi JSON mảng, không phải mảng thật.
6. **`payment_period`** ở fee tab là chuỗi → so sánh `= '2'` (ở `vbi_proxy_request_tab` là int).
7. **Không có lịch sử trạng thái**: bản ghi bị cập nhật đè; `_reconcile` đã dừng. Số liệu cohort lũy kế thay đổi theo thời điểm chạy → lưu snapshot nếu cần so cùng kỳ.
8. **Phạm vi dữ liệu**: fee tab từ 05/2026; refund tab từ 21/08/2026; vbi_proxy từ 01/10/2026 (07/10 có backfill thổi phồng).
9. **Ghi nhận muộn**: `payment_status_mtime` có thể ghi bù sau `paid_time` vài ngày (vd 06/10 ghi bù cho 01–05/10).
10. **PII** (tên, CCCD, SĐT, tài khoản) nằm trong JSON và cột tách sẵn — không xuất ra ngoài khi không cần; không đọc `seller_password`.
11. **SP7 một đơn nhiều người**: cột tách sẵn chỉ là người đầu → đếm người được bảo hiểm / khách duy nhất phải đọc `line_items[]` (§4.4). Tiền tính theo đơn (`paid_amount` = `total_price`), không cộng lặp theo người.


## 8. Còn chưa rõ

- Nghĩa chính xác của `order_provider` (1/2), `refund_option` (1/2/3), `seller_role` / `seller_type` / `seller_status`, `product_duration_unit`.
- `period_schedule_mode` (gặp ở VDS SP3 = 1) — vị trí và nghĩa.
- Cách nối `vbi_proxy_request_tab` về khách hàng / đơn VDS (không khớp `partner_order_id`, `gcn_sn`).
- Định nghĩa "đã tạo GCN" (`cert_sign_status = 3` hay `signed_file_id` có giá trị).
- SP7: mã quan hệ với người mua 2, 3, 4, 5 (theo tuổi, 3 nhiều khả năng là con, 2 là vợ/chồng — chưa xác nhận); `cccd.paper_type = 2`; `seller_snapshot.source` (1/2); nội dung 5 câu khai báo sức khỏe.

