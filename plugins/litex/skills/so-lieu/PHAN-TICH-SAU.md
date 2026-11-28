# Phân tích sâu

Nhánh của skill `so-lieu` cho câu hỏi "vì sao", phân nhóm, cohort, bất thường, dự báo, kiểm định. Khối Định nghĩa dùng,
bước kiểm và cách trả lời của `SKILL.md` vẫn áp dụng.

## 1. Đặt câu hỏi

Viết lại thành một câu đo được, kèm quyết định nó phục vụ: "Tỷ lệ thu phí đúng ngày của Bảo hiểm An ninh mạng – MB tháng
11 giảm từ bao nhiêu xuống bao nhiêu, do đâu, để quyết định có báo MB không". Người dùng gật rồi mới làm.

## 2. Giả thuyết

Liệt kê 3–5 nguyên nhân có thể, rồi kiểm lần lượt, bắt đầu bằng **lỗi dữ liệu**:

1. Dữ liệu: kỳ tương lai trong bảng phí, phạm vi bảng, backfill, ghi nhận muộn (schema §7, mục 3, 8, 9); trang báo
   cáo và kho có cùng số không.
2. Lịch: ngày đến hạn dồn theo đợt cấp mới, cuối tuần, ngày lễ, ngày đối tác chạy thu phí.
3. Thành phần: kênh hoặc sản phẩm có tỷ trọng thay đổi.
4. Phía đối tác: lỗi thu phí, đổi luồng, đổi cách gửi file.
5. Phía khách: hủy tăng, khiếu nại, tin trên mạng (LiteX Listening).

## 3. Phân rã

- Tổng bằng tổng các phần (kênh × sản phẩm × ngày): tìm phần nào giải thích phần lớn chênh lệch.
- Tỷ lệ thay đổi: tách phần do **cơ cấu** (tỷ trọng nhóm đổi) và phần do **tỷ lệ trong từng nhóm** đổi.

## 4. Cohort

- Nhóm theo ngày hiệu lực (hoặc ngày đến hạn), đường cong theo số ngày kể từ mốc; ngày 0 là đúng hạn.
- Litex_backend không lưu lịch sử trạng thái (schema §7.7): số cohort lũy kế đổi theo lúc chạy. Ghi thời điểm chạy, so
  các cohort ở **cùng tuổi**, lưu bản chụp khi cần so lại sau.

## 5. Bất thường, so hai giai đoạn

- Tỷ lệ thu phí: so theo `nghiep-vu.md` §1 (cùng ngày trong tháng, cùng nhóm khách: kỳ k tháng này với kỳ k−1 tháng
  trước; đối chứng là cùng phép so một tháng trước đó).
- Chuỗi ngày khác (cấp mới, hủy, cuộc gọi): so với cùng thứ trong tuần của 4 tuần trước, trước khi gọi là bất thường.
- Ngưỡng nêu thành số ("thấp hơn mức thấp nhất của 4 tuần trước cùng thứ"); một điểm lệch trong ngày có đợt thu lớn là
  bình thường.
- Chỉ số cảnh báo đã có ở bước cảnh báo và kho: dùng đúng định nghĩa đó.

## 6. Phân nhóm khách

- Bắt đầu bằng nhóm có nghĩa nghiệp vụ: sản phẩm, kênh, số kỳ đã thu, đã hủy hay chưa, có hồ sơ bồi thường hay không.
- Thuật toán phân cụm chỉ khi nhóm nghiệp vụ chưa đủ; đặc trưng là chỉ số tổng hợp, không có PII.
- Kết quả là bảng mô tả từng nhóm (số khách, đặc điểm, tỷ lệ), không phải danh sách khách. Nhóm dưới 10 khách thì gộp
  vào nhóm lớn hơn hoặc "Khác" (`nghiep-vu.md` §6).

## 7. Dự báo

- Cách đơn giản nhất trước: số đến hạn × tỷ lệ thu lịch sử ở cùng tuổi kỳ.
- Chạy lại trên tháng trước, so với số thật, nêu sai số.
- Nêu khoảng thấp – cao và giả định, không một con số duy nhất.

## Thư viện cho mô hình

Khi cần mô hình thật (dự báo, phân nhóm, thời gian tới khi hủy, ngày bất thường), dùng các skill trong plugin: `statsmodels`
(hồi quy, ARIMA, SARIMAX), `scikit-learn` (phân cụm, phân loại), `scikit-survival` (thời gian tới khi hủy, có kiểm duyệt),
`aeon` (bất thường, phân đoạn chuỗi thời gian). Cách nhanh nhất ở các mục trên vẫn làm trước.

## 8. Khác biệt có thật không

Cỡ mẫu nhỏ, khoảng dao động rộng: nêu khoảng tin cậy hoặc so với dao động thường ngày. Có skill
`data:statistical-analysis` thì dùng.

## 9. Kể lại

Kết luận trước; 2–3 phát hiện, mỗi phát hiện một so sánh bằng hai con số; điều chưa chắc và cách kiểm thêm. Viết theo
skill `van-ban`; phép tính chi tiết để ở file Excel.
