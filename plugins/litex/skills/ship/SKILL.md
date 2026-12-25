---
name: ship
description: Merge một PR rồi theo nó tới khi chạy trên server LiteX và báo kết quả deploy. Dùng khi người dùng nói "merge", "oke merge", "ship", hoặc hỏi deploy xong chưa, đã lên server chưa.
effort: low
---

# Ship: merge và theo deploy

Việc chỉ **xong** khi biết kết quả deploy: thành công, thành công nhưng cần làm tay, lỗi kèm lý do, hoặc nói rõ chưa
đọc được trạng thái. Câu "server tự deploy sau khoảng 2 phút" chưa phải kết quả.

Đọc trước `docs/litex/he-thong.md`, mục "Đường đi của một thay đổi": tên trạng thái deploy, repo nào tự deploy, cách
chạy lại deploy; lệnh cập nhật và log của từng repo ở `docs/litex/he-thong-chi-tiet.md`, mục "Deploy từng repo". Ở
litex-server, hai file đó nằm trong `context/`.

PR đã merge (người dùng chỉ hỏi deploy xong chưa): lấy SHA commit merge trên `main`, sang thẳng bước 3.

## 1. Kiểm PR

- Đúng PR: PR của nhánh đang làm, hoặc số người dùng nêu. Nhiều repo: liệt kê từng PR, merge theo thứ tự phụ thuộc
  (bên cung cấp API, danh mục, cấu hình chung trước; bên dùng sau).
- Sẵn sàng: PR mở, không nháp, không xung đột, kiểm tra trên PR (nếu có) xanh, `git status` sạch, nhánh đã đẩy hết.
- Số thứ tự migration và id "Có gì mới" của PR chưa có trên `main` mới nhất (fetch `main` rồi so).
- Thiếu điều nào: sửa trên nhánh và đẩy lên, hoặc báo người dùng; merge sau khi đủ.

## 2. Merge

- Merge đúng PR người dùng vừa bảo merge trong cuộc trò chuyện này.
- Squash merge, tiêu đề là tiêu đề PR. Ghi lại SHA commit merge trên `main`.
- litex-claims khi người dùng muốn thử trước: đẩy nhánh sang `staging` theo he-thong.md thay cho merge. Trạng thái bản thử
  nằm trên chính commit vừa đẩy (commit cuối của PR), đọc được bằng GitHub MCP `pull_request_read` `get_status`.

## 3. Theo deploy

Cách `deploy.sh` của litex-server chạy, mỗi 2 phút:

- Fetch `main`, gắn trạng thái `deploy/<máy>` lên **commit mới nhất của `main` lúc đó**: pending, rồi success hoặc
  failure. Hai PR merge sát nhau thì commit trước có thể không bao giờ có trạng thái; commit sau mang kết quả cho cả hai.
- Lệnh cập nhật chạy tối đa 30 phút, rồi chờ health URL thêm 2 phút.
- Ổ mã hóa đang khóa (sau khi khởi động lại) hoặc server tắt: không có trạng thái nào được gắn.

Đọc trạng thái, thử lần lượt:

1. `gh api repos/<owner>/<repo>/commits/<sha>/status -q '.statuses[]'` ở nơi `gh` gọi được API GitHub.
2. SHA chưa có trạng thái: đọc trạng thái của `main` (`commits/main/status`) và kiểm SHA nằm trong `main` đó
   (`gh api repos/<owner>/<repo>/compare/<sha>...main -q .status` ra `ahead` hoặc `identical`).
3. Không gọi được API trạng thái: ghi "chưa đọc được trạng thái deploy" và đưa link commit cho người dùng xem.

Chờ bằng công cụ chờ của môi trường (Monitor, hẹn giờ, đánh thức lại). Kiểm lần đầu sau khoảng 3 phút.

- Sau khoảng 6 phút vẫn không có trạng thái nào: báo người dùng, thường do server tắt hoặc ổ mã hóa đang khóa (admin
  chạy `unlock.sh`, lần deploy sau tự chạy).
- Pending: chờ tiếp tới khoảng 35 phút, rồi báo là vẫn đang chạy.

## 4. Báo kết quả

- **Thành công**: "<repo> <sha 7 ký tự> đã chạy trên server", thêm một dòng nên thử gì trên web (trang nào, bấm gì,
  thấy gì), lấy từ thay đổi của PR.
- **Thành công, cần làm tay**: mô tả trạng thái có "a manual step is needed, see <log>". Báo nguyên câu đó và việc phải
  làm (dòng `MANUAL:` của `scripts/update-kit.sh`, bước tương ứng trong RUNBOOK của litex-server).
- **Lỗi**: mô tả trong trạng thái, đường log deploy trên server, bước tiếp: PR sửa mới, hoặc sửa trên server rồi chạy
  lại deploy cho repo đó (lệnh ở he-thong.md). Deploy lỗi không tự thử lại cùng commit.
- **Chưa đọc được**: như 3.3.

## 5. Sau khi merge

- Làm tiếp trên nhánh đã squash: dựng lại nhánh từ `main` mới theo quy tắc git của phiên.
- Cảnh báo của hook kiểu "còn commit chưa đẩy", "nhánh không có trên GitHub" sau squash merge là bình thường: trả lời
  bằng một dòng giải thích, giữ nguyên lịch sử (không commit rỗng, không force-push chỉ để cảnh báo im).
