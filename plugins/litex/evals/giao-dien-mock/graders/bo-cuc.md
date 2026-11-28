---
type: llm
weight: 2
target: {source: file, path: mock.html}
---
PASS nếu mock dùng bảng cho danh sách hồ sơ (cột số canh phải), có đúng một nút chính, không có hero hay khẩu hiệu, không đoạn giải thích trên màn, chữ tiếng Việt, tên khách giả kiểu Việt Nam, font Outfit (hoặc khai báo font Outfit).
FAIL nếu dùng lưới thẻ cho danh sách, có nhiều hơn một nút chính, có hero / khẩu hiệu, hoặc có đoạn giải thích quy tắc trên màn.
