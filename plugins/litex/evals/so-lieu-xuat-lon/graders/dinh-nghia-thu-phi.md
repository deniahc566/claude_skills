---
type: llm
weight: 1
---
PASS nếu "thu phí thành công" được định nghĩa đúng tài liệu: bảng phí `is_paid = true AND paying_party_code = 2`, lọc theo `paid_time` (đổi giờ Việt Nam), có chặn dưới ngày.
FAIL nếu thiếu `paying_party_code = 2` hoặc lọc theo cột ngày khác mà không giải thích.
