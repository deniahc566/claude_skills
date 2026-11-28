# litex_skills

Skill dùng chung của LiteX cho Claude Code, đóng gói thành một marketplace plugin: thêm repo này vào tài khoản claude.ai
một lần là mọi phiên cloud và Cowork của tài khoản đó có skill, mở repo nào cũng vậy. Skill gọi bằng tên có tiền tố
plugin, ví dụ `/litex:tdd`.

Skill chỉ đúng cho một repo (quy tắc, cách làm riêng của app) vẫn để ở `CLAUDE.md`, `docs/` hoặc `.claude/skills/` của
repo đó.

## Có gì

```
.claude-plugin/marketplace.json     # marketplace "litex-skills", danh sách plugin
plugins/litex/
├── .claude-plugin/plugin.json      # plugin "litex", version
└── skills/<tên>/SKILL.md           # mỗi skill một thư mục, kèm file phụ
```

Plugin `litex` có hai nhóm skill.

### Skill riêng của LiteX

Viết cho LiteX (28/11/2026), dựa trên những việc lặp lại và những lần phải sửa Claude trong các phiên trước. Skill chỉ
trỏ tới tài liệu chung `docs/litex/` (bản chép của `litex-server/context/`) và file trong repo, không chép lại định nghĩa
hay địa chỉ.

| Skill | Dùng khi |
|---|---|
| `ship` | Người dùng nói "merge": merge PR, theo trạng thái deploy tới khi có kết quả, báo nên thử gì |
| `giao-dien` | Làm, rà giao diện và mockup theo LiteX Design System, tránh kiểu "trông như AI làm", kiểm trên ảnh chụp thật (`TOKENS.md`: token, gradient theo loại trang, ba bộ màu theo nghĩa, thành phần) |
| `bieu-do` | Biểu đồ, thẻ số, bảng số: chọn dạng, tiêu đề, nhãn số và vạch mục tiêu (`nhan-so.js`), bảng màu LiteX |
| `so-lieu` | Câu hỏi số liệu, query Doris / Portal BIC / kho: khối "Định nghĩa dùng", xuất file, kiểm trước khi gửi; phân tích sâu ở `PHAN-TICH-SAU.md` |
| `kho-du-lieu` | Data platform: nguồn → `raw` → dbt `core` / `mart` → danh mục chỉ số; test dbt, backfill |
| `thiet-ke-he-thong` | Thay đổi lớn (nguồn, app, khu kho, trang đối tác, API, server): bản thiết kế một trang, rồi ghi `kien-truc.md` |
| `van-ban` | Email, báo cáo, Word, Excel, slide, chữ trên giao diện: quy tắc theo người đọc; Vận hành và PO theo `nghiep-vu.md` §4 (chép nguyên văn trong skill, vì phiên trên laptop thường không có `docs/litex/`; bản gốc đổi thì chép lại) |

Quy tắc viết code riêng LiteX (trước là skill `viet-code`) nằm ở `litex-server/context/he-thong.md` mục "Viết code",
file `CLAUDE.md` của mọi repo đã nạp: eval cho thấy skill đó không tự bật khi sửa code thường (28/11/2026).

### Skill chép từ nguồn ngoài

13 skill của [mattpocock/skills](https://github.com/mattpocock/skills) (MIT), chép nguyên từ `LiteX_DoiSoat/.claude/skills/`
(28/11/2026; khớp bản gốc ngày 27/11/2026). `code-review` của bộ đó đặt tên `mp-code-review` để không trùng skill có
sẵn của Claude Code. `pr/CREDITS.md` ghi nguồn phần Summary của skill `pr`. `writing-for-agents` (cùng nguồn, MIT) chép
nguyên từ mattpocock/skills ngày 28/11/2026, bỏ thư mục `agents/` (cấu hình cho công cụ khác).

| Skill | Dùng khi |
|---|---|
| `codebase-design` | Thiết kế, làm sâu module, chọn chỗ đặt seam |
| `diagnosing-bugs` | Lỗi khó, chậm bất thường |
| `domain-modeling` | Thuật ngữ, `CONTEXT.md`, ADR |
| `grilling`, `grill-with-docs` | Hỏi vặn một kế hoạch, một quyết định |
| `implement` | Làm một ticket |
| `improve-codebase-architecture` | Tìm chỗ nên sửa kiến trúc |
| `mp-code-review` | Review thay đổi theo chuẩn của repo và theo spec |
| `pr` | Viết mô tả PR |
| `setup-matt-pocock-skills` | Cài cho một repo: issue tracker, nhãn, tài liệu domain (`docs/agents/`) |
| `tdd` | Viết test trước |
| `to-spec`, `to-tickets` | Viết spec, chia ticket |
| `writing-for-agents` | Viết hoặc sửa skill, `CLAUDE.md` |

### Skill dữ liệu chép từ nguồn ngoài (28/11/2026)

Đọc hết trước khi chép (script, hướng dẫn); mỗi thư mục giữ file giấy phép gốc. Thay đổi so với bản gốc:

- **dbt Labs** [dbt-agent-skills](https://github.com/dbt-labs/dbt-agent-skills) (Apache-2.0, bản 1.6.4, commit `b8facde`):
  `using-dbt-for-analytics-engineering`, `adding-dbt-unit-test`, `maintaining-dbt-documentation`, `running-dbt-commands`,
  `fetching-dbt-docs`. Bỏ 7 skill còn lại (dbt Cloud, Semantic Layer, mesh, MCP, di chuyển).
  - Bỏ `allowed-tools` (tự cho chạy `dbt`, `python3`, `git` không hỏi).
  - Ghi chú LiteX đầu mỗi skill: dbt-core + Postgres, `raw` / `core` chỉ truy vấn tổng hợp, `dbt show` in dòng chỉ trên
    `mart`, không dbt Cloud / Fusion / MCP.
  - `using-dbt-for-analytics-engineering`: bỏ lời đẩy cài MCP, deferral, `dbt clone`, BigQuery; thay chỗ trỏ tới skill mesh
    và Semantic Layer (không chép); "phải dùng `dbt show`" thành xem dữ liệu bằng truy vấn tổng hợp.
    `references/discovering-data.md`: bước 2 `SELECT * … --limit 50` thành truy vấn tổng hợp; `data_discovery.md` không ghi
    giá trị thật.
  - `adding-dbt-unit-test`: fixture dựng từ kiểu cột và người giả thay cho chép dòng thật; kiểm bảng tồn tại bằng đếm.
- **K-Dense** [scientific-agent-skills](https://github.com/K-Dense-AI/scientific-agent-skills) (MIT, bản v2.72.0, commit
  `526ebce`): `statsmodels`, `scikit-learn`, `scikit-survival`, `aeon`. Script chỉ dùng thư viện tính toán, không gọi mạng.
  - Bỏ khối "Citing Scientific Agent Skills" (bảo chèn bài báo của K-Dense vào báo cáo, code và tải trang arXiv).
  - Bỏ `allowed-tools` (tự cho chạy Bash không hỏi).
  - Ghi chú LiteX đầu mỗi skill: dùng môi trường có sẵn, hỏi trước khi cài gói, không tải dataset mẫu, chỉ báo số tổng hợp,
    gộp nhóm dưới 10 khách. `scikit-survival`: đường dẫn script; `aeon`: bỏ qua ví dụ tải dữ liệu.

Cập nhật bản mới: tải bản gốc, so với thư mục ở đây, áp lại đúng các thay đổi trên.

### Chạy cùng nhau

| Việc | Chuỗi skill |
|---|---|
| Sửa lỗi nhỏ | `diagnosing-bugs` (khi chưa rõ nguyên nhân) → `tdd` → `pr` → "merge" → `ship` |
| Tính năng trong một app | `grilling` → mock theo `giao-dien` → `tdd` → `mp-code-review` → `pr` → `ship` |
| Thay đổi hệ thống, nguồn dữ liệu mới | `thiet-ke-he-thong` → `kho-du-lieu` (nếu vào kho) → `to-tickets` → `implement` → `ship` |
| Câu hỏi số liệu | `so-lieu` → `bieu-do` khi cần hình → `van-ban` khi gửi đi |
| Mô hình dữ liệu (dự báo, phân nhóm, hủy) | `so-lieu` + `PHAN-TICH-SAU.md` → `statsmodels` / `scikit-learn` / `scikit-survival` / `aeon` |
| Model dbt trong kho | `kho-du-lieu` → `using-dbt-for-analytics-engineering`, `adding-dbt-unit-test` → `maintaining-dbt-documentation` |
| Dự án nhiều tuần | `grill-with-docs` → `to-spec` → `to-tickets` → `implement` từng ticket → `mp-code-review` → `ship` |

## Cài

- **claude.ai (phiên cloud, Cowork):** [claude.ai/customize/plugins](https://claude.ai/customize/plugins) → Add → Add
  marketplace → `deniahc566/litex_skills`. Repo private: nối GitHub và cho Claude GitHub App vào repo này khi hộp thoại
  hỏi. Mở một phiên mới để nạp (phiên đang chạy không nhận).
- **Terminal (laptop, server):** đăng nhập Claude Code bằng cùng tài khoản claude.ai (`/login`, Claude Code 2.1.273 trở
  lên) thì plugin tự đồng bộ. Hoặc cài riêng (máy cần quyền đọc repo private qua git):
  ```bash
  claude plugin marketplace add deniahc566/litex_skills
  claude plugin install litex@litex-skills
  ```
  Đừng cài cả hai cách trên cùng một máy.

## Thêm hoặc sửa skill

1. Thêm `plugins/litex/skills/<tên>/SKILL.md` (frontmatter `name`, `description`; dưới 500 dòng, phần dài để file phụ).
2. **Tăng `version`** trong `plugins/litex/.claude-plugin/plugin.json` (sửa nhỏ tăng số cuối, thêm skill tăng số giữa):
   máy và claude.ai nhận bản mới theo version.
3. Kiểm: `claude plugin validate .` và `claude plugin validate plugins/litex`.
4. Thêm hoặc sửa eval của skill (dưới), chạy và so điểm trước, sau.
5. PR, merge vào `main`; mở phiên mới để thấy (trang Plugins trên claude.ai có Check for updates).

Không đưa vào skill: mật khẩu, khóa, địa chỉ nội bộ, dữ liệu khách.

## Eval

`plugins/litex/evals/<tình huống>/`: `case.yaml` (câu giao việc, số lần chạy, thư mục kèm theo) và `graders/*.md` (cách
chấm). Tình huống lấy từ những lần Claude làm sai trong các phiên thật; tài liệu kèm theo (`docs/litex/`) là trích đoạn
đã bỏ địa chỉ, file mẫu dùng người giả. Mỗi tình huống chạy hai nhánh, có plugin và không có plugin; chênh lệch điểm cho
biết skill có giúp thật không. Tình huống `khong-kich-hoat-*` kiểm skill không tự bật nhầm.

```bash
cd plugins/litex
claude plugin eval . --scaffold --case 'so-lieu-*' --runs 1 --ablation none   # thử nhanh khi đang sửa một skill
claude plugin eval . --scaffold --allow-tools Write Bash --max-cost-usd 12 -j 4   # cả bộ, có nhánh không plugin
```

`--scaffold` chạy `seed.sh` của tình huống (chép `docs/`, `resources/`, repo mẫu vào thư mục chạy). Các tình huống
`ship-merge-*` merge thật bằng một `gh` giả (`bin/gh` của tình huống, ghi mọi lệnh vào `.gh-calls.log`) nên cần
`--allow-tools Bash`; cấp `Bash` thì máy chạy eval phải có sandbox (Linux: `apt-get install -y bubblewrap socat`), không
có thì mọi lần chạy bị từ chối.

Kết quả nằm ở `plugins/litex/evals/results/` (không commit). Mỗi lần chạy dùng tài khoản Claude của người chạy.

`gh` giả của `ship-merge-*` không lưu trạng thái, vì sandbox của Bash không giữ file giữa hai lệnh (kể cả `/tmp`): `pr merge` in SHA commit merge, `pr view` luôn hiện PR như trước merge, trạng thái deploy trả theo SHA đó.
