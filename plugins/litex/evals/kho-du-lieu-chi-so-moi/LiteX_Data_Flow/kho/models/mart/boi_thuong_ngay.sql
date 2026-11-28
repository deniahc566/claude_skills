-- Hồ sơ bồi thường theo ngày tiếp nhận × chương trình. Nguồn: core.boi_thuong_ho_so (bản chụp mới nhất mỗi hồ sơ).
select ngay_tiep_nhan as ngay, chuong_trinh, count(*) as ho_so_nhan,
       count(*) filter (where ket_qua is not null) as ho_so_co_ket_qua,
       sum(tien_bt) filter (where ket_qua = 'duoc_boi_thuong') as tien_bt
from {{ ref('boi_thuong_ho_so') }}
group by 1, 2
