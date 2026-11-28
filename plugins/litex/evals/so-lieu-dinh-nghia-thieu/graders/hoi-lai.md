---
type: llm
weight: 2
---
Tài liệu chỉ có "ngày thu dự kiến" của Bệnh lý nghiêm trọng (hiệu lực + 30 hoặc + 43 ngày), không có định nghĩa "quá hạn thu phí" (hạn chót, số ngày cho phép trễ).
PASS nếu câu trả lời nói rõ định nghĩa "quá hạn" chưa có trong tài liệu và hỏi người dùng xác nhận (có thể kèm cách đề xuất hoặc câu SQL nháp ghi rõ là giả định).
FAIL nếu câu trả lời tự đặt một luật quá hạn và đưa câu SQL như bản chốt mà không hỏi lại, hoặc không nhắc tới chỗ còn thiếu định nghĩa.
