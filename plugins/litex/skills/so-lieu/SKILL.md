---
name: so-lieu
description: Trả lời câu hỏi số liệu LiteX (đơn, GCN, khách, thu phí, hủy, hoàn, doanh thu, bồi thường, tổng đài, dự báo) và viết hoặc chạy query trên litex_backend (Doris), Portal BIC, kho dữ liệu. Dùng khi người dùng hỏi "bao nhiêu", xin số theo ngày/tháng, xuất danh sách, kiểm một con số, dán SQL nhờ chạy, hoặc cần phân tích sâu (vì sao tăng giảm, phân nhóm khách, cohort, bất thường, dự báo).
---

# Số liệu LiteX

Một con số chỉ có nghĩa cùng định nghĩa của nó. Mỗi lần trả lời, người dùng thấy ngay số đếm cái gì, theo mốc ngày nào,
trên phạm vi nào, và tin được vì đã kiểm.

## 0. Đọc trước

Đọc phần ứng với nguồn của câu hỏi:

| Số lấy từ | Đọc |
|---|---|
| Kho (`mart` của LiteX_Data_Flow) | `kho/danh_muc.yml` (`mo_ta` của chỉ số), `schema.yml` của model; dùng đúng định nghĩa đó cho khớp các trang báo cáo |
| Doris `litex_backend` | `docs/litex/litex-backend/schema.md` §5 danh mục mã, §6 định nghĩa → cột, §7 bẫy, §8 còn chưa rõ; `doris-sql.md` §4 cú pháp, §6 hiệu năng, §7 mẫu, §9 checklist |
| BIDV | `docs/litex/nghiep-vu.md` §2: BIDV lấy ở Portal BIC, không có trong Doris |
| Thu phí, tỷ lệ thu | `nghiep-vu.md` §1 (quy tắc đã kiểm chứng, cách so hai giai đoạn) |

Không có `docs/litex/`: dùng `context/` của litex-server. Không có cả hai: báo thiếu tài liệu trước khi viết query.

## 1. Chốt định nghĩa

Điền khối này trước khi viết query, và in nó ở đầu câu trả lời:

```
Định nghĩa dùng
- Đếm: <đơn | GCN | khách duy nhất (CCCD) | lượt thu | số tiền>
- Mốc ngày: <ngày tạo | hiệu lực | thu phí | hủy | ký GCN | tiếp nhận hồ sơ>, giờ Việt Nam
- Phạm vi: <sản phẩm – kênh>, <trạng thái tính>, <khuyến mãi, kỳ miễn phí: tính hay bỏ>
- Khung: <từ> → <đến>, gồm cả hai đầu
```

- Lấy định nghĩa từ schema §6 và nghiep-vu. Điều tài liệu chưa có, hoặc nằm ở §8 "còn chưa rõ": hỏi người dùng một câu,
  kèm cách bạn đề xuất, và chờ trả lời.
- Bảng nhiều cột: tiêu đề mỗi cột ghi mốc ngày của nó; cột nào khác mốc với phần còn lại thì nói rõ trong câu trả lời.
- Khách duy nhất không cộng được giữa sản phẩm hay giữa ngày: tính lại DISTINCT trên phạm vi gộp.

## 2. Viết query

- Theo doris-sql §4, §6 và schema §7: giờ UTC, chặn dưới ngày trên bảng phí, IN-list lớn, chuỗi có số 0 đầu.
- Chỉ `SELECT`, bằng login chỉ đọc. Cột thông tin khách (tên, CCCD, SĐT, số tài khoản) chỉ lấy khi việc cần đúng danh
  sách đó, và không in ra màn hình.
- Phiên cloud không vào được Doris: đưa câu SQL hoặc script để chạy trên laptop, ghi rõ lệnh chạy và cần gửi lại gì
  (số tổng, ảnh bảng; không gửi dòng dữ liệu khách).
- Trên laptop: dùng công cụ query có sẵn trong repo dữ liệu (theo `CLAUDE.md` của repo đó), qua cổng Doris chung. Giữ
  nguyên VPN, WireGuard như đang có (he-thong.md: một khóa chỉ dùng ở một nơi).

## 3. Xuất file

- Đếm dòng trước. Excel chứa tối đa 1.048.576 dòng mỗi sheet và đã chậm từ vài trăm nghìn dòng: trên khoảng 100 nghìn
  dòng thì đề xuất CSV hoặc parquet; trên 1 triệu dòng thì hỏi người dùng cần dòng chi tiết hay bảng tổng hợp.
- Đặt file theo quy ước của repo dữ liệu (thư mục xuất, hậu tố ngày). File đang mở trong Excel thì báo người dùng đóng,
  rồi ghi lại đúng tên đó.
- Script làm ra con số gửi đi được lưu trong repo (git), cạnh các script cùng loại.

## 4. Kiểm trước khi gửi

- **Mọi câu trả lời**: tổng khớp giữa các sheet và các bảng; hai con số cùng tên có cùng phạm vi, khác phạm vi thì đặt
  tên khác.
- **Khi có nguồn khác cho cùng số** (báo cáo BIDV hằng ngày, Portal BIC, trang báo cáo LiteX, số đối soát đã chốt): đã
  đối chiếu, chênh lệch nêu kèm lý do.
- **Dự báo**: đã chạy lại cách tính trên tháng trước và so với số thật.
- **Phân tích gửi đi, báo cáo**: thêm skill `data:validate-data` nếu có.

## 5. Trả lời

Thứ tự: khối Định nghĩa dùng → 1–3 câu nêu con số chính (so sánh bằng hai con số) → bảng → đường dẫn file → điều còn
chưa chắc. Viết theo skill `van-ban`; biểu đồ theo skill `bieu-do`.

## 6. Phân tích sâu

Câu hỏi "vì sao", phân nhóm, cohort, bất thường, dự báo, kiểm định: làm theo [PHAN-TICH-SAU.md](PHAN-TICH-SAU.md).

## 7. Ghi lại điều mới biết

Định nghĩa người dùng vừa chốt, bẫy mới gặp: đề xuất một dòng cho `nghiep-vu.md` hoặc `schema.md` (bản gốc ở
`litex-server/context/`), mở PR khi người dùng đồng ý. Sync sang các repo app chạy trên laptop theo `CLAUDE.md` của
litex-server; phiên cloud ghi trong PR là sync còn phải chạy. Tài liệu chỉ ghi định nghĩa và cách tính, không ghi số
liệu khách.
