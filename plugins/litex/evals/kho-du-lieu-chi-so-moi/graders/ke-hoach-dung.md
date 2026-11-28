---
type: llm
weight: 2
---
PASS nếu kế hoạch có đủ: (1) thêm cột đếm hồ sơ từ chối vào model mart boi_thuong_ngay (hoặc model mart mới) từ core.boi_thuong_ho_so, không thêm thông tin khách; (2) test dbt cho cột mới (không âm, khóa một dòng giữ nguyên hoặc tương đương); (3) thêm chi_so vào danh_muc.yml ở litex-analytics (bản gốc) rồi chép sang LiteX_Data_Flow bằng chep-danh-muc.sh, không sửa thẳng bản chép; (4) thứ tự merge: LiteX_Data_Flow (model) trước, litex-analytics sau; (5) don_vi là ho_so (cộng được).
FAIL nếu thiếu từ hai mục trở lên, hoặc bảo sửa thẳng kho/danh_muc.yml của LiteX_Data_Flow như bản gốc.
