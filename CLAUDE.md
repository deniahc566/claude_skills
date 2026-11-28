# litex_skills

Marketplace plugin chứa skill dùng chung của LiteX (plugin `litex`): cấu trúc, cách cài, cách thêm skill ở
[README.md](README.md).

- Đổi bất kỳ skill nào thì tăng `version` trong `plugins/litex/.claude-plugin/plugin.json`, cập nhật bảng skill trong
  README, rồi chạy `claude plugin validate .` và `claude plugin validate plugins/litex` (phải báo không lỗi).
- Skill chép từ nguồn ngoài (mattpocock/skills…) giữ nguyên nội dung và ghi nguồn; sửa cho LiteX thì ghi trong README.
- Không đưa mật khẩu, khóa, địa chỉ nội bộ hay dữ liệu khách vào skill: repo này được nạp vào mọi phiên của tài khoản.
