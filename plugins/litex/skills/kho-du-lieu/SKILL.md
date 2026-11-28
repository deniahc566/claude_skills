---
name: kho-du-lieu
description: Làm việc với data platform LiteX: thêm nguồn vào kho, viết model dbt ở raw/core/mart, test dữ liệu, thêm chỉ số vào danh mục cho cổng Tổng quan và LiteX Analytics, flow Prefect nạp dữ liệu, backfill. Dùng khi đụng tới kho/ của LiteX_Data_Flow, flow/kho.py, danh_muc.yml, schema mart, hoặc khi một chỉ số mới cần lên trang.
---

# Kho dữ liệu LiteX

Nguồn → flow Prefect nạp `raw` → dbt dựng `core`, `mart` → báo cáo, cổng Tổng quan, LiteX Analytics, bản tin. Mỗi chỉ số
có **một** định nghĩa, nằm ở model dbt và danh mục; trang nào cũng đọc từ đó.

## Đọc trước

- `docs/litex/kien-truc.md`: bốn lớp, quyết định đã chốt (Prefect, dbt, ba schema, danh mục chỉ số, không SQL tự do), đề
  xuất còn mở.
- LiteX_Data_Flow: `CLAUDE.md` mục kho, `deploy/README.md` mục "Kho dữ liệu" (bảng nào, ai ghi, kiểm tra dữ liệu),
  `kho/models/sources.yml`, `schema.yml` của thư mục model, `kho/tests/generic/kiem_tra.sql`.
- Chỉ số và chiều: `danh_muc.yml` (bản gốc ở litex-analytics; LiteX_Data_Flow `kho/danh_muc.yml` là bản chép nguyên văn).
- Cú pháp và cách làm dbt chung: các skill của dbt Labs trong plugin này (`using-dbt-for-analytics-engineering`,
  `adding-dbt-unit-test`, `maintaining-dbt-documentation`, `running-dbt-commands`, `fetching-dbt-docs`; đã sửa cho LiteX,
  xem README). In vài dòng (`dbt show`, `head`) chỉ trên model `mart`; ở `raw`, `core` thì kiểm bằng đếm, tổng, giá trị
  khác nhau của cột mã, không in dòng, kể cả dòng đã bỏ vài cột đoán là thông tin khách. Cột JSON (ví dụ `du_lieu`) xem bằng
  tên khóa và kiểu (`jsonb_object_keys`, `jsonb_typeof`), chỉ đếm giá trị của khóa mã ít giá trị.

## Quy tắc của kho

- `raw`: chép nguyên từ nguồn, có thể có PII, chỉ dataflow đọc. Bước nạp ghi đè cả bảng, mọi bảng trong một
  transaction; bản chụp theo ngày thì xóa rồi ghi lại đúng ngày đó. Mỗi nguồn ghi `raw.nap` (số liệu đến hết ngày nào).
- `core`: làm sạch, thống nhất mã (seed `san_pham`, `doi_tac`, `dau_so`…). Mã mới có trong nguồn thì thêm dòng seed.
- `mart`: chỉ số theo ngày × chiều, **không PII**; báo cáo, cổng, Analytics chỉ đọc ở đây. Bảng làm nguồn của danh mục
  có cột `ngay` (date) và một dòng trong `mart.do_moi` (số liệu đến hết ngày nào).
- Chỉ LiteX_Data_Flow ghi kho. App khác gửi số qua API nội bộ có khóa; LiteX_Data_Flow kéo vào `raw`.
- Dữ liệu có nội dung người đăng hoặc thông tin khách không dùng cho chỉ số thì không vào kho.

## Thêm một nguồn hoặc một chỉ số

1. **Thiết kế**: nguồn mới, khu mới trong kho: chạy skill `thiet-ke-he-thong` trước, người dùng duyệt.
2. **Nạp raw**: bảng `raw` mới qua migration `db/migrations/` (số kế tiếp sau khi fetch `main`), khai trong
   `sources.yml`; bước nạp trong `flow/kho.py` ghi bảng và `raw.nap`. Lỗi một nguồn thì ghi nhật ký lần chạy, nguồn khác
   vẫn nạp, giữ số lần trước.
3. **Model**: `core` rồi `mart`. Định nghĩa chỉ số viết ở đầu file SQL bằng một câu tiếng Việt; khớp định nghĩa đang dùng
   ở trang cảnh báo hoặc báo cáo (test đối chiếu như `tests/test_kho.py`).
4. **Test dbt** (mức cảnh báo, như các test hiện có): khóa một dòng (`mot_dong_moi_khoa`), ngày trong khoảng
   (`ngay_trong_khoang`, `du_ngay` khi phải có ngày cuối), số không âm (`khong_am`), `relationships` tới seed, tổng hai
   bảng khớp nhau khi là hai cách cắt của cùng một số; độ mới nguồn qua `raw.nap`.
5. **Danh mục**: thêm `chi_so` (và `nguon`, `chieu` nếu cần) ở `danh_muc.yml` của litex-analytics trên một nhánh, rồi
   chép sang LiteX_Data_Flow bằng `scripts/chep-danh-muc.sh ../litex-analytics` (cần checkout litex-analytics bên cạnh;
   sau đó chạy `python -m pytest -q tests/test_phan_tich.py`), cùng PR với model. `don_vi` đúng loại (cộng được hay
   không), `cuoi_ky` cho số tại một thời điểm. Merge LiteX_Data_Flow trước để `mart` có cột, rồi litex-analytics.
6. **Kiểm**: chạy test của repo (cần Postgres thử và dbt theo `CLAUDE.md`), số của chỉ số mới so với nguồn cũ trên vài
   ngày. Deploy có đổi `kho/`, `flow/kho.py`, `db/migrations/` thì server tự dựng lại kho; chỉ số cần số Doris mới có
   sau lần cảnh báo kế tiếp.

## Backfill và sửa định nghĩa

- Đổi cách tính một chỉ số đã có: ghi lý do và ngày đổi ở đầu file SQL, báo người dùng các trang nào sẽ đổi số.
- Nạp lại lịch sử: viết thành lệnh chạy được nhiều lần (xóa rồi ghi theo khoảng ngày). Chạy tay trên server qua
  deployment Prefect `kho-du-lieu/chay-tay` (ô `bo_nap` = chỉ chạy dbt) hoặc file hướng dẫn trong repo; ghi số dòng trước
  và sau vào nhật ký.

## Truy vấn kho

Đọc `mart` bằng login chỉ đọc; số cho người dùng theo skill `so-lieu` (khối Định nghĩa dùng lấy từ `mo_ta` của danh mục).
