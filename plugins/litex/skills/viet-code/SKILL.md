---
name: viet-code
description: Cách viết và sửa code trong repo LiteX: hiểu trước khi viết, chọn cách đơn giản nhất, sửa đúng chỗ, có đích kiểm được, để lỗi nổi lên, dọn diff trước khi mở PR. Dùng khi viết tính năng, sửa lỗi, refactor, hoặc tự rà code của mình trước PR.
---

# Viết code ở LiteX

Mục tiêu: diff nhỏ nhất làm đúng việc được giao, người review đọc một lượt là hiểu. Bốn quy tắc đầu dựa trên ý của
[andrej-karpathy-skills](https://github.com/forrestchang/andrej-karpathy-skills) (MIT), viết lại cho LiteX.

## 1. Hiểu trước khi viết

- Đọc `CLAUDE.md` của repo, phần code liên quan và test đang có. Làm theo cách repo đang làm: tên, cấu trúc, thư viện.
- Việc nhiều phần: nhắc lại phạm vi thành danh sách đánh số đúng như người dùng giao ("việc 4–6" là 4, 5, 6). Chỗ nào
  hiểu được hai cách thì hỏi trước khi làm.
- Kiểm quyết định đã chốt: `docs/litex/kien-truc.md` mục "Đã chốt", `docs/adr/`, `CLAUDE.md`. Việc sắp làm trái một quyết
  định: dừng, nêu quyết định đó kèm ngày, hỏi người dùng.
- Nêu giả định ra để người dùng sửa sớm.

## 2. Cách đơn giản nhất

- Code tối thiểu cho đúng việc. Tính năng, tùy chọn, lớp trừu tượng, cấu hình chỉ thêm khi việc hiện tại cần.
- Ba dòng lặp lại rõ ràng tốt hơn một hàm chung đoán trước tương lai.

## 3. Sửa đúng chỗ

- Mỗi dòng đổi truy được về yêu cầu. Định dạng, tên và code ở chỗ khác giữ nguyên.
- Thấy vấn đề khác: ghi vào báo cáo cuối (hoặc to-do của người dùng) để làm sau.

## 4. Có đích kiểm được

- Trước khi sửa: nêu cách biết là xong (test nào chuyển đỏ sang xanh, lệnh nào, màn nào thấy gì). Sửa lỗi thì viết test
  tái hiện trước (skill `tdd`).
- **Xong** khi các lệnh kiểm trong `CLAUDE.md` của repo đã chạy thật và qua hết.

## Lỗi và chú thích

- Để lỗi nổi lên ở nơi không xử lý được. Bắt lỗi khi có việc cụ thể để làm: thử lại, đổi cách, báo người dùng bằng câu
  không chứa dữ liệu khách. Job theo lịch gặp lỗi thì lần chạy báo lỗi, không ghi số thiếu như số đủ.
- Chú thích ghi **lý do** (vì sao làm vậy, bẫy gì); code tự nói nó làm gì.

## Riêng LiteX

- `.env`, mật khẩu, khóa và dữ liệu khách nằm ngoài code, test, log và commit; test dùng người giả.
- `deploy/update.sh` chạy lại nhiều lần không sao và không `git pull`.
- Số migration, id "Có gì mới": lấy số kế tiếp sau khi fetch `main` mới nhất.
- Thay đổi nhân viên thấy: cập nhật Hướng dẫn và "Có gì mới" theo `CLAUDE.md` của app.
- Đổi hợp đồng giữa hai repo (API nội bộ, cột `mart`, danh mục chỉ số, file chép nguyên văn): sửa hai bên trong cùng
  đợt, PR ghi thứ tự merge.

## Trước khi mở PR

1. `/simplify` trên diff (nếu có): bỏ phần thừa, giữ hành vi.
2. Chạy lại đủ lệnh kiểm của repo.
3. Đọc diff một lượt như người review: dòng nào không thuộc việc này thì bỏ.
4. Mô tả PR viết bằng skill `pr`; merge và theo deploy bằng skill `ship`.
