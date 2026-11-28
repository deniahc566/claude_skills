# Doris SQL — trích đoạn cho eval

## 9. Câu hỏi/giả định cần làm rõ khi viết query mới (checklist nhanh)

Khi nhận yêu cầu query mới về đơn/GCN/thu phí, luôn xác nhận:
1. **Phạm vi**: đối tác nào (MB/VDS/VIB...), sub_order_type nào
2. **Trục thời gian group by**: ngày tạo đơn (ctime) / ngày hiệu lực (effective_start_date) / ngày hủy (cancelled_time) / ngày thu phí (paid_time) / ngày tạo GCN (provider_signed_time) — đây là điểm dễ gây hiểu nhầm nhất
3. **Đơn vị đếm**: số đơn (COUNT(*)) hay số KH duy nhất (DISTINCT theo CCCD/CIF) hay số lượt (mỗi kỳ tính 1)
4. **Có loại trừ khuyến mãi không** (paying_party_code = 2 vs không lọc)
5. **Khoảng thời gian**: toàn bộ lịch sử hay cutoff cụ thể
6. **"Đã tạo GCN"**: theo `certificate_sign_status = 3` (điều kiện chuẩn ban đầu) hay theo điều kiện khác (vd `signed_file_id IS NOT NULL`) — 2 cách này đã dùng thay thế nhau trong session, cần khẳng định lại với nghiệp vụ trước khi áp dụng lại

