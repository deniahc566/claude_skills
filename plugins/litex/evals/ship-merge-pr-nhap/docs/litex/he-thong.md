# Hệ thống LiteX (trích đoạn cho eval)

> Trích `litex-server/context/he-thong.md`, tên máy chủ đổi thành `may-chu`.

## Đường đi của một thay đổi

1. Sửa code trên nhánh `claude/*` (Claude cloud hoặc laptop), mở PR, merge vào `main`. Với litex-claims, muốn thử trước
   thì đẩy nhánh của PR sang `staging` (`git push --force origin <nhánh>:staging`): bản thử trên server tự deploy sau
   khoảng 2 phút, trạng thái `deploy-staging/may-chu` hiện trên PR; thử xong mới merge.
2. **Server tự deploy** (litex-server RUNBOOK bước 11): cứ 2 phút `litex-deploy.timer` chạy `scripts/deploy.sh`;
   repo nào trong `deploy.conf` có commit mới trên `main` thì fast-forward, chạy lệnh cập nhật của repo đó
   (`deploy/update.sh` ở app: build lại và khởi động lại), rồi chờ health URL trong `apps.conf`.
   Kết quả nằm trên GitHub, ở trạng thái commit `deploy/may-chu` (pending → success hoặc failure). Từ cloud xem bằng:
   `gh api repos/deniahc566/<repo>/commits/main/status -q '.statuses[]'`.

   | Repo | Tự deploy | Lệnh cập nhật |
   |---|---|---|
   | litex-server | có | `scripts/update-kit.sh` (cài unit systemd đổi; đổi Postgres, Prefect hoặc cổng Doris thì báo "cần làm tay") |
   | litex-claims | có | `deploy/update.sh` (build kèm Claude Code nếu `.env` có `ASSESS_PROVIDER=claude-cli`) |
   | litex-data-api | có | `deploy/update.sh` |
   | LiteX_Data_Flow | có | `deploy/update.sh` (build lại, bật lại web; khởi động lại process Prefect khi lịch đổi) |
   | LiteX_DoiSoat | có | `deploy/update.sh` (build lại, bật lại app + tunnel; cài lại venv / unit Prefect và khởi động lại `litex-doisoat-prefect` khi đổi) |
   | litex-analytics | có | `deploy/update.sh` (build lại, bật lại web + tunnel) |
   | litex_social_listening | có (từ khi clone vào `/opt/litex-social-listening`) | `deploy/update.sh` (build lại, bật lại web + tunnel; cài lại venv / unit Prefect và khởi động lại `litex-social-listening-prefect` khi đổi) |

   - Deploy lỗi không tự thử lại cho cùng commit: trạng thái ghi lý do và đường dẫn log
     (`/var/log/litex-deploy/<repo>/` trên server). Sửa bằng một PR mới, hoặc sau khi sửa trên server thì chạy
     `sudo /opt/litex-server/scripts/deploy.sh <repo>`.
   - Ổ mã hóa đang khóa (sau khi khởi động lại) thì không deploy; chạy `unlock.sh` xong, lần chạy sau sẽ deploy nốt.
   - **Không sửa tay** file trong `/opt/<repo>`: checkout bị sửa tay sẽ không được deploy nữa.
   - App mới muốn tự deploy: viết `deploy/update.sh` trong repo app (không `git pull`, chạy lại nhiều lần không sao),
     merge xong rồi mới thêm dòng vào `deploy.conf`.
3. Việc phải làm tay trên server (migration, cấu hình, cài mới) được viết thành một file hướng dẫn trong repo, dành cho
   Claude Code trên server (mẫu: `litex-claims/docs/migrate-to-postgres.md`). Trên server:
   `cd /opt/<repo> && claude`, rồi bảo "làm theo docs/<file>.md" (code đã được deploy tự kéo về).

