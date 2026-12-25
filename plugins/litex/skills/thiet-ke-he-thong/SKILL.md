---
name: thiet-ke-he-thong
description: "Thiết kế hoặc rà một thay đổi hệ thống LiteX trước khi code: thêm nguồn dữ liệu, app mới, khu mới trong kho, trang mở cho đối tác, API giữa hai app, việc theo lịch, thay đổi server hay cổng. Ra một bản thiết kế một trang để người dùng duyệt, rồi ghi quyết định vào kien-truc.md."
effort: high
---

# Thiết kế hệ thống LiteX

Một server, nhiều app, một Postgres chung, một cổng Doris, dữ liệu khách của ngân hàng và nhà bảo hiểm: mỗi thay đổi lớn
cần trả lời trước "dữ liệu đi đâu, hỏng thì sao, quay lại thế nào". Bản thiết kế **xong** khi mọi mục dưới có câu trả lời
hoặc ghi "chưa biết" kèm câu hỏi.

## 1. Đọc trước

- `docs/litex/kien-truc.md`: bốn lớp (nguồn, dataflow, kho, dùng), mục "Đã chốt" có ngày, mục "Đề xuất, chưa chốt".
- `docs/litex/he-thong.md`: các repo, đường đi của một thay đổi, Claude chạy ở đâu.
- `docs/litex/he-thong-chi-tiet.md`: app làm gì, cổng, API nội bộ, nguồn dữ liệu và nơi giữ thông tin đăng nhập, server.
- Repo liên quan: `CLAUDE.md`, `docs/adr/`, `docs/kien-truc.md` nếu có.

## 2. Đối chiếu quyết định đã chốt

Liệt kê quyết định nào thay đổi này chạm tới. Trái một quyết định thì nói thẳng: "Trái quyết định <ngày>: <nội dung>. Đề
nghị mở lại vì <lý do>", và chờ người dùng quyết. Thiết kế làm theo một mục "Đề xuất, chưa chốt" thì cũng hỏi trước
(`kien-truc.md` ghi vậy ở đầu file).

## 3. Viết bản thiết kế một trang

```
# <tên thay đổi>
Mục tiêu: <một câu>. Ngoài phạm vi: <…>
Luồng: <nguồn> → <cách lấy, qua cổng nào> → <raw/core/mart hoặc DB của app> → <ai dùng, ở đâu>
Dữ liệu: bảng/cột mới; thông tin khách ở đâu, ai đọc được, giữ bao lâu; có vào kho không (mart không PII)
Đường vào: Cloudflare Access / chỉ Tailscale, SSH; khóa API nội bộ; login DB riêng, quyền tối thiểu
Lỗi: cái gì hỏng được, thử lại thế nào, ai được báo (dashboard, Telegram, email), dữ liệu dở dang ra sao
Vận hành: lịch Prefect, deploy (update.sh, deploy.conf, apps.conf), sao lưu và cách khôi phục, việc làm tay trên server
Quay lại: hỏng thì về bản cũ thế nào (cờ tắt, migration ngược, giữ bảng cũ)
Chi phí, giới hạn: dịch vụ ngoài (giá, hạn mức, tốc độ gọi), tài nguyên máy chủ
Pháp lý: dữ liệu cá nhân ra bên thứ ba hay ra nước ngoài → pháp chế xem trước khi chạy thật
Câu hỏi mở: tối đa 5, mỗi câu kèm đề xuất
```

- Sơ đồ luồng: skill `artifact-diagramming` nếu có, không thì mermaid trong bản thiết kế.
- Ràng buộc cố định của hệ thống: Doris chỉ qua một cổng (một khóa WireGuard), SFTP qua cổng SFTP, mỗi app một database
  và một login, app không đọc DB của app khác (trừ `mart` bằng login chỉ đọc), chỉ LiteX_Data_Flow ghi kho.

## 4. Rà bảo mật

Thay đổi đưa dữ liệu khách ra ngoài, mở cổng hay trang mới, thêm khóa hoặc dịch vụ ngoài: đề nghị threat model
(`/claude-security:threat-model` nếu có) trên bản thiết kế, và `/security-review` trên PR code sau đó.

## 5. Sau khi người dùng duyệt

- Quyết định chạm nhiều app hoặc cả hệ thống: ghi vào `context/kien-truc.md` của litex-server, mục "Đã chốt", kèm ngày;
  repo, cổng, nguồn mới ghi vào `context/he-thong-chi-tiet.md` (repo mới thêm cả dòng trong bảng của `he-thong.md`) cùng
  `apps.conf` và README "On the server". PR vào litex-server;
  sync sang các repo app chạy trên laptop (phiên cloud ghi trong PR là sync còn phải chạy).
- Quyết định chỉ của một app: ADR trong `docs/adr/` của app đó (định dạng của skill `domain-modeling`) hoặc `CLAUDE.md`
  của app.
- Phiên không có repo cần ghi: đưa đoạn văn quyết định cho người dùng mang sang phiên có repo đó.
- Việc làm tay trên server viết thành file hướng dẫn trong repo cho Claude trên server.
- Nhiều phần việc: đề nghị người dùng gõ `/litex:to-tickets` để chia ticket (skill đó chỉ người dùng gọi được); ít
  việc thì làm thẳng (quy tắc viết code ở `docs/litex/he-thong.md`, mục "Viết code").
