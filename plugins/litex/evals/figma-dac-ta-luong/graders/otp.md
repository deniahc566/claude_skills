---
type: llm
weight: 1
focus: {source: file, path: dac-ta.md}
---
PASS nếu mã OTP nhập trong một ô số (có thể trông như 6 ô) cho phép tự điền mã từ SMS và dán, có đếm ngược trước khi được gửi lại mã, và có câu lỗi cụ thể khi mã sai.
FAIL nếu là 6 ô nhập riêng, hoặc thiếu đếm ngược gửi lại mã.
