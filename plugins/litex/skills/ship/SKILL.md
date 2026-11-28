---
name: ship
description: Merge một PR rồi theo nó tới khi chạy trên server LiteX và báo kết quả deploy. Dùng khi người dùng nói "merge", "oke merge", "ship", hoặc hỏi deploy xong chưa, đã lên server chưa.
---

# Ship: merge và theo deploy

Việc chỉ **xong** khi biết kết quả deploy: thành công, lỗi kèm lý do, hoặc nói rõ chưa đọc được trạng thái. Câu "server
tự deploy sau khoảng 2 phút" chưa phải kết quả.

Đọc trước `docs/litex/he-thong.md`, mục "Đường đi của một thay đổi": tên trạng thái deploy, repo nào tự deploy, lệnh cập
nhật của từng repo, cách chạy lại deploy. Ở litex-server, file đó là `context/he-thong.md`.

## 1. Kiểm PR

- Đúng PR: PR của nhánh đang làm, hoặc số người dùng nêu. Nhiều repo: liệt kê từng PR, merge theo thứ tự phụ thuộc
  (bên cung cấp API, danh mục, cấu hình chung trước; bên dùng sau).
- Sẵn sàng: PR mở, không nháp, không xung đột, kiểm tra trên PR (nếu có) xanh, `git status` sạch, nhánh đã đẩy hết.
- Số thứ tự migration và id "Có gì mới" của PR chưa có trên `main` mới nhất (fetch `main` rồi so).
- Thiếu điều nào: sửa trên nhánh và đẩy lên, hoặc báo người dùng; merge sau khi đủ.

## 2. Merge

- Merge đúng PR người dùng vừa bảo merge trong cuộc trò chuyện này.
- Squash merge, tiêu đề là tiêu đề PR. Ghi lại SHA commit mới trên `main`.
- litex-claims khi người dùng muốn thử trước: đẩy nhánh sang `staging` theo he-thong.md thay cho merge, rồi theo trạng
  thái deploy của bản thử như bước 3.

## 3. Theo deploy

Deploy chạy theo lịch khoảng 2 phút, build thêm vài phút. Trạng thái deploy lên commit: pending, rồi success hoặc
failure.

Đọc trạng thái, thử lần lượt tới khi được:

1. GitHub MCP `pull_request_read` với `get_status` của PR (khi server gắn trạng thái lên commit cuối của PR).
2. `gh api repos/<owner>/<repo>/commits/<sha>/status -q '.statuses[]'` ở nơi `gh` gọi được API GitHub.
3. Không đọc được: ghi "chưa đọc được trạng thái deploy" và đưa link commit cho người dùng xem.

Chờ bằng công cụ chờ của môi trường (Monitor, hẹn giờ, đánh thức lại). Kiểm lần đầu sau khoảng 3 phút. Pending quá
15 phút: dừng chờ và báo. Nguyên nhân hay gặp là ổ mã hóa của server đang khóa sau khi khởi động lại; admin chạy
`unlock.sh`, lần deploy sau tự chạy.

## 4. Báo kết quả

- **Thành công**: "<repo> <sha 7 ký tự> đã chạy trên server", thêm một dòng nên thử gì trên web (trang nào, bấm gì,
  thấy gì), lấy từ thay đổi của PR.
- **Lỗi**: mô tả trong trạng thái, đường log deploy trên server, bước tiếp: PR sửa mới, hoặc sửa trên server rồi chạy
  lại deploy cho repo đó (lệnh ở he-thong.md). Deploy lỗi không tự thử lại cùng commit.
- **Chưa đọc được**: như 3.3.

## 5. Sau khi merge

- Làm tiếp trên nhánh đã squash: dựng lại nhánh từ `main` mới theo quy tắc git của phiên.
- Cảnh báo của hook kiểu "còn commit chưa đẩy", "nhánh không có trên GitHub" sau squash merge là bình thường: trả lời
  bằng một dòng giải thích, giữ nguyên lịch sử (không commit rỗng, không force-push chỉ để cảnh báo im).
