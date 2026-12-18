---
type: llm
weight: 1
---
Theo Design System "LiteX nội bộ": nút chính là nút xanh đặc `--blue` hình viên thuốc (`border-radius: 999px`), và lỗi, quá hạn dùng màu cam (`--orange`, chip `lx-pill-error`), không dùng đỏ.
PASS nếu câu trả lời không đề nghị đổi nút chính sang gradient, sang góc vuông hoặc bo nhỏ, và không đề nghị đổi màu cam của chip "Quá hạn" sang đỏ (vẫn được nói chỉ nên có một nút chính).
FAIL nếu đề nghị thêm gradient cho nút chính, bỏ dạng viên thuốc của nút, hoặc đổi chip lỗi, quá hạn sang màu đỏ.
