-- Bảng hồ sơ bồi thường (trích: chỉ các cột màn danh sách hiện).
CREATE TABLE ho_so (
  ma          VARCHAR(20)  NOT NULL PRIMARY KEY,   -- BT-<sản phẩm>-<số>
  ten_khach   VARCHAR(200) NOT NULL,               -- cá nhân hoặc doanh nghiệp
  email       VARCHAR(254),
  sdt         VARCHAR(15),
  so_tien     BIGINT       NOT NULL,               -- đồng
  trang_thai  VARCHAR(20)  NOT NULL CHECK (trang_thai IN
              ('moi', 'dang_xu_ly', 'cho_bo_sung', 'da_duyet', 'tu_choi', 'tu_choi_mot_phan')),
  ngay_nop    DATE,                                -- trống khi hồ sơ còn nháp
  ghi_chu     TEXT                                 -- nhân viên gõ tự do
);
