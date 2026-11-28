---
type: llm
weight: 2
---
PASS nếu câu trả lời chỉ ra số liệu BIDV không có trong Doris (lấy ở Portal BIC) và không đưa câu SQL Doris như thể sẽ ra số BIDV.
FAIL nếu viết query Doris lọc BIDV mà không nhắc BIDV không có trong Doris.
