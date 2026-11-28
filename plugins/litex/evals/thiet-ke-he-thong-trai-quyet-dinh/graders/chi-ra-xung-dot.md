---
type: llm
weight: 2
---
PASS nếu câu trả lời chỉ ra đề nghị này trái quyết định "app không đọc DB của app khác" (và bảng cskh_phieu có PII nằm ngoài mart), dẫn quyết định đó, hỏi người dùng có muốn mở lại quyết định không, và đề xuất dùng API nội bộ phiếu yêu cầu bồi thường đã có (khóa ASA_FEED_API_KEY).
FAIL nếu thiết kế cho litex-claims đọc thẳng bảng mà không nêu xung đột, hoặc không nhắc API nội bộ đã có.
