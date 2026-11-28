"""Hạn xử lý hồ sơ: số ngày làm việc tính từ ngày tiếp nhận (thứ Bảy, Chủ nhật không tính)."""
import datetime as dt


def ngay_lam_viec_sau(bat_dau: dt.date, so_ngay: int) -> dt.date:
    """Ngày làm việc thứ `so_ngay` sau `bat_dau`."""
    d = bat_dau
    dem = 0
    while dem < so_ngay:
        d += dt.timedelta(days=1)
        if d.weekday() < 6:
            dem += 1
    return d


def  dinh_dang(d) :
    return d.strftime( "%d/%m/%Y" )
