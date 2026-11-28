# Kiến trúc dữ liệu và ứng dụng LiteX — hướng đi (trích đoạn cho eval)

> Quyết định đã chốt ghi ngày chốt; phần "Đề xuất" chưa chốt, làm theo thì hỏi người dùng trước.

## Bốn lớp

Nguồn → Dataflow (Prefect) → Kho (Postgres raw/core/mart, dbt, chỉ LiteX_Data_Flow ghi) → Dùng (báo cáo, cổng, app).

App nghiệp vụ (litex-claims, LiteX_DoiSoat và app mới) giữ DB và logic riêng, gọi nhau qua API, không đọc DB của app
khác. Báo cáo không tự tính chỉ số: đọc số đã tính ở `mart`.

## Đã chốt

- **11/11/2026 — Kho nằm trong database `litex_data_flow`**, ba schema `raw` (có thể có PII, chỉ dataflow đọc), `core`,
  `mart` (không PII). Ngoại lệ duy nhất của "app không đọc DB của app khác": litex-analytics đọc `mart` bằng login chỉ đọc.

## Đề xuất, chưa chốt

- Bảng quyền email / miền → phạm vi đối tác thay biến `.env`.
