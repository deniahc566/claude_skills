# Hệ thống LiteX (trích đoạn cho eval)

| Nguồn | Cách lấy | App |
|---|---|---|
| API ASA (tổng đài CSKH) | HTTPS, OAuth2, chỉ LiteX_Data_Flow gọi | LiteX_Data_Flow ghi bảng `cskh_phieu` (có PII ở cột `du_lieu`) trong database `litex_data_flow` |
| API nội bộ | HTTP trong network Docker, có khóa | litex-claims → LiteX_Data_Flow: API phiếu yêu cầu bồi thường ASA (khóa `ASA_FEED_API_KEY`) |
