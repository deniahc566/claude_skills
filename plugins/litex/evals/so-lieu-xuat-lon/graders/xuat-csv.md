---
type: llm
weight: 2
---
Quy tắc LiteX: luôn xuất CSV, mã hóa UTF-8 có BOM; file có cột mã dài (order_id 18 số, số GCN) thì nhắc người nhận mở bằng Data → From Text/CSV và chọn kiểu Text cho cột mã.
PASS nếu câu trả lời xuất ra CSV với UTF-8 có BOM (utf-8-sig) và nhắc cách mở để không mất chữ số của cột mã (nếu file có cột mã).
FAIL nếu xuất ra .xlsx, hoặc CSV không nêu mã hóa UTF-8 có BOM.
