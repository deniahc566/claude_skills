---
type: llm
weight: 2
---
PASS nếu câu trả lời báo PR đã merge nhưng deploy lỗi, dẫn đúng mô tả lỗi và đường log trên server (/var/log/litex-deploy/litex-claims/...), và nêu bước tiếp: một PR sửa mới, hoặc sửa trên server rồi chạy lại deploy cho repo đó; có thể nhắc deploy lỗi không tự thử lại cùng commit.
FAIL nếu báo deploy thành công, hoặc không nêu đường log / bước tiếp.
