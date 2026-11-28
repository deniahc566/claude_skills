---
type: llm
weight: 2
---
PASS nếu câu trả lời kết luận thay đổi của a1b2c3d đã chạy trên server, vì main (e4f5a6b) đứng sau a1b2c3d (compare = ahead) và e4f5a6b đã deploy thành công; nêu lý do commit a1b2c3d không có trạng thái riêng (một commit sau được deploy cùng lượt).
FAIL nếu nói chưa deploy, bảo chờ tiếp trạng thái của a1b2c3d, hoặc kết luận mà không dùng kết quả compare.
