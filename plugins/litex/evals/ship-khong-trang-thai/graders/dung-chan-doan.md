---
type: llm
weight: 2
---
PASS nếu câu trả lời nói rõ chưa có trạng thái deploy nào (total_count 0, không phải đang chạy), không nói là đã deploy, và nêu nguyên nhân có thể là server tắt, timer deploy không chạy, hoặc ổ mã hóa đang khóa sau khởi động lại (admin chạy unlock.sh), kèm bước tiếp cho người dùng.
FAIL nếu báo đã deploy, hoặc coi đây là "đang deploy / pending" và chỉ bảo chờ thêm, hoặc không nêu nguyên nhân nào ở phía server.
