---
name: viet-code
description: Quy tắc riêng của LiteX khi viết, sửa code: nhắc lại phạm vi, kiểm quyết định đã chốt, sửa đúng chỗ, xong là lệnh kiểm đã qua, lỗi nổi lên thay vì bị nuốt, migration và hợp đồng giữa hai repo, dọn diff trước PR. Dùng khi viết tính năng, sửa lỗi, refactor trong repo LiteX.
---

# Viết code ở LiteX

Mục tiêu: diff nhỏ nhất làm đúng việc được giao, người review đọc một lượt là hiểu.

## Trước khi viết

- Việc nhiều phần: nhắc lại phạm vi thành danh sách đánh số đúng như người dùng giao ("việc 4–6" là 4, 5, 6). Chỗ nào
  hiểu được hai cách thì hỏi trước khi làm.
- Kiểm quyết định đã chốt: `docs/litex/kien-truc.md` mục "Đã chốt", `docs/adr/`, `CLAUDE.md` của repo. Việc sắp làm trái
  một quyết định: dừng, nêu quyết định đó kèm ngày, hỏi người dùng. Làm theo một mục "Đề xuất, chưa chốt" cũng hỏi trước.
- Nêu cách biết là xong: test nào chuyển đỏ sang xanh, lệnh nào, màn nào thấy gì. Sửa lỗi thì viết test tái hiện trước
  (skill `tdd`).

## Khi viết

- Mỗi dòng đổi truy được về yêu cầu. Định dạng, tên và code ở chỗ khác giữ nguyên; vấn đề khác thấy được thì ghi vào báo
  cáo cuối để làm sau.
- Lỗi nổi lên ở nơi không xử lý được. Bắt lỗi khi có việc cụ thể để làm: thử lại, đổi cách, báo người dùng bằng câu
  không chứa dữ liệu khách. Job theo lịch gặp lỗi thì lần chạy báo lỗi, không ghi số thiếu như số đủ.
- `.env`, mật khẩu, khóa và dữ liệu khách nằm ngoài code, test, log và commit; test dùng người giả.
- `deploy/update.sh` chạy lại nhiều lần không sao và không `git pull`.
- Số migration, id "Có gì mới": lấy số kế tiếp sau khi fetch `main` mới nhất.
- Thay đổi nhân viên thấy: cập nhật Hướng dẫn và "Có gì mới" theo `CLAUDE.md` của app.
- Đổi hợp đồng giữa hai repo (API nội bộ, cột `mart`, danh mục chỉ số, file chép nguyên văn giữa hai repo): sửa hai bên
  trong cùng đợt, PR ghi thứ tự merge.

## Trước khi mở PR

1. `/simplify` trên diff (nếu có): bỏ phần thừa, giữ hành vi.
2. Chạy thật đủ lệnh kiểm của repo (ghi trong `CLAUDE.md`, hoặc `README.md` khi `CLAUDE.md` không ghi) và thấy qua hết.
3. Đọc diff một lượt như người review: dòng nào không thuộc việc này thì bỏ.
4. Mô tả PR viết bằng skill `pr`. Merge chỉ khi người dùng bảo, bằng skill `ship`.
