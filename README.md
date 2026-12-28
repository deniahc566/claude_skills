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
| `giao-dien` | Làm, rà giao diện và mockup theo Design System "LiteX nội bộ" (Mona Sans, một màu xanh, cam báo lỗi, sáng và tối; thay bản "LiteX" cũ từ 18/12/2026; bo góc theo vai từ 22/12/2026: viên thuốc chỉ cho nút hành động; đỏ chỉ cho bốn mức cảnh báo), tránh kiểu "trông như AI làm", kiểm trên ảnh chụp thật sáng và tối, kể cả với bộ dữ liệu xấu có thật; trang danh sách, hộp xác nhận, biểu mẫu, bộ lọc trên URL, ô chưa lưu (một số ý lấy từ *ui-ux-pro-max* và *impeccable*, viết lại) (`TOKENS.md`: token, màu theo nghĩa, chữ, thành phần, màn mẫu, bảng đổi từ bản cũ) |
| `bieu-do` | Biểu đồ, thẻ số, bảng số: ý chính trước khi vẽ, chọn dạng và thành phần (`ChartFrame`, `LineChart`, `BarList`, `Metric`), tiêu đề nói kết luận, nhãn số và vạch mục tiêu (`nhan-so.js`, vạch màu `amber`), lưới và chú giải, trục thời gian, xếp cột theo giá trị, đường không phân biệt chỉ bằng màu, bảng màu `chart-1`…`chart-6` của "LiteX nội bộ" qua `chartPalette()` và màu nhấn, thứ tự slide (bài học từ *Storytelling with Data*; vài ý từ *ui-ux-pro-max*, viết lại) |
| `so-lieu` | Câu hỏi số liệu, query Doris / Portal BIC / kho: khối "Định nghĩa dùng", xuất file, kiểm trước khi gửi; phân tích sâu ở `PHAN-TICH-SAU.md` |
| `kho-du-lieu` | Data platform: nguồn → `raw` → dbt `core` / `mart` → danh mục chỉ số; test dbt, backfill |
| `thiet-ke-he-thong` | Thay đổi lớn (nguồn, app, khu kho, trang đối tác, API, server): bản thiết kế một trang, rồi ghi `kien-truc.md` |
| `van-ban` | Email, báo cáo, Word, Excel, slide, chữ trên giao diện: quy tắc theo người đọc, từ dùng theo glossary chung; Vận hành và PO theo `nghiep-vu.md` §4 (chép nguyên văn trong skill, vì phiên trên laptop thường không có `docs/litex/`; bản gốc đổi thì chép lại) |

Quy tắc viết code riêng LiteX (trước là skill `viet-code`) nằm ở `litex-server/context/he-thong.md` mục "Viết code",
file `CLAUDE.md` của mọi repo đã nạp: eval cho thấy skill đó không tự bật khi sửa code thường (28/11/2026).

### Skill chép từ nguồn ngoài

14 skill của [mattpocock/skills](https://github.com/mattpocock/skills) (MIT), chép nguyên (lần đầu 28/11/2026 từ
`LiteX_DoiSoat/.claude/skills/`; cập nhật 18/12/2026 theo bản gốc commit `61703f8` ngày 17/12/2026, nay nằm ở
`skills/engineering/` và `skills/productivity/` của nguồn). `code-review` của bộ đó đặt tên `mp-code-review` để không trùng
skill có sẵn của Claude Code (cả chỗ `tdd`, `implement` nhắc tới nó). `pr/CREDITS.md` ghi nguồn phần Summary của skill
`pr`. Bỏ thư mục `agents/` (`openai.yaml`, cấu hình cho Codex) mà nguồn có ở mọi skill. Skill nhắc `triage`, `wayfinder`
cùng nguồn, hai skill này không có trong plugin. `pr`, `diagnosing-bugs`, `improve-codebase-architecture` có thêm dòng
`effort` trong frontmatter (20/12/2026, mục "Effort" dưới), ngoài dòng đó giữ nguyên.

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

`web-typography` của [wondelai/skills](https://github.com/wondelai/skills) (MIT, bản 1.5.0 trong frontmatter) chép nguyên
`SKILL.md` và `references/` ngày 30/11/2026, kèm `LICENSE` của nguồn; so lại ngày 18/12/2026 (commit `436074a`), không đổi. Giao diện app LiteX vẫn theo `giao-dien`
(`TOKENS.md`, mục "Chữ": Mona Sans, thang cỡ chữ của Design System "LiteX nội bộ"), khác với ví dụ trong skill này; skill dùng
cho nguyên tắc chung (độ dài dòng, line-height, thang cỡ, nạp font). Skill nhắc `refactoring-ui`, `top-design` cùng
nguồn, hai skill này không có trong plugin.

| Skill | Dùng khi |
|---|---|
| `web-typography` | Chọn, ghép font; cỡ chữ, line-height, độ dài dòng, thang tiêu đề; chữ co theo màn (`clamp()`); nạp web font (`font-display`, subset, variable font) |

`figma-local-bridge` chép nguyên thư mục `skills/figma-local-bridge/` của
[deniahc566/FigmaMCP-LocalBridge](https://github.com/deniahc566/FigmaMCP-LocalBridge) (MIT; cập nhật 18/12/2026 theo
commit `0df498c` ngày 02/12/2026: bridge 0.4.0, plugin Figma 0.3.0, thêm `figma_local_use_figma_batch`), kèm `LICENSE` của
repo đó. Bản gốc ở repo bridge: sửa ở đó trước rồi chép lại sang đây. Phần A (guideline
UI/UX: quy trình, layout, chữ, màu, component, thư viện pattern, luồng, chữ trên giao diện, accessibility, chuyển động,
design system, bàn giao, checklist rà soát) dùng được ở mọi phiên. Phần B (dựng trong Figma) cần MCP server
`figma-local` và plugin "Figma MCP Bridge" chạy trong Figma desktop, nên chỉ chạy được trên laptop. Mục B7 "Project
conventions" để trống: quy tắc riêng của từng dự án ghi trong `CLAUDE.md` của dự án đó. Giao diện HTML của app LiteX vẫn
theo `giao-dien`.

| Skill | Dùng khi |
|---|---|
| `figma-local-bridge` | Thiết kế, sửa, rà màn hình và luồng trong Figma qua tool `figma_local_*`: guideline UI/UX (pattern, component, chữ, accessibility, định dạng và quy định Việt Nam) và quy tắc dựng bằng Plugin API |

`design-taste-frontend` (thư mục `taste-skill/`) chép nguyên `skills/taste-skill/` của
[Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill) (MIT; cập nhật 18/12/2026 lên bản 2.6.0, commit `bada7b7`
ngày 17/12/2026, trước là 2.5.1 commit `952435f`), kèm `LICENSE` của nguồn. Bản 2.6 viết lại `SKILL.md` (quy trình 2.5 ở
`references/kit.md`), thêm `subskills/`, `tools/`, font OFL và thư viện ảnh lớn: thư mục nặng khoảng 122 MB (ảnh 66 MB).
Ảnh mẫu trong `assets/` có giấy phép riêng (Unsplash License, CC0, Public Domain Mark; bản gốc đã bỏ ảnh CC BY), ghi trong
các file credits đi kèm; trang dùng ảnh đó phải ghi nguồn ở chân trang như skill dặn. Skill dành cho website giới thiệu,
landing page (có hero, ảnh, hiệu ứng), cần Node 22+ và Chrome hoặc Edge để kiểm trên trình duyệt thật. Skill có Stop hook
chạy `scripts/gate.mjs`: hook chỉ chặn kết thúc lượt khi có bản dựng do skill mở (`.taste-skill/build.json` ở thư mục đang
làm hoặc một, hai cấp dưới, hoặc `.taste-skill/gate.json` còn vòng mở), không có thì cho qua ngay. Từ 2.6 mô tả skill nói
cả "web dashboards", nên dễ tự bật trên màn app LiteX; màn làm việc và dashboard của app LiteX (claims, Đối soát, cổng,
Analytics) vẫn theo `giao-dien` (mô tả của `giao-dien` nói rõ điều này): không hero, bảng thay vì lưới thẻ. Máy đã cài riêng skill này ở `~/.claude/skills/design-taste-frontend` thì bỏ bản đó để
khỏi có hai bản.

| Skill | Dùng khi |
|---|---|
| `design-taste-frontend` | Làm, làm lại, rà website giới thiệu, landing page, trang sản phẩm (HTML tĩnh hoặc React, Next.js, Vue, Svelte, Astro, Tailwind); trang trông "như AI làm" |

### Chạy cùng nhau

| Việc | Chuỗi skill |
|---|---|
| Sửa lỗi nhỏ | `diagnosing-bugs` (khi chưa rõ nguyên nhân) → `tdd` → `pr` → "merge" → `ship` |
| Tính năng trong một app | `grilling` → mock theo `giao-dien` → `tdd` → `mp-code-review` → `pr` → `ship` |
| Thay đổi hệ thống, nguồn dữ liệu mới | `thiet-ke-he-thong` → `kho-du-lieu` (nếu vào kho) → `to-tickets` → `implement` → `ship` |
| Câu hỏi số liệu | `so-lieu` → `bieu-do` khi cần hình → `van-ban` khi gửi đi |
| Dự án nhiều tuần | `grill-with-docs` → `to-spec` → `to-tickets` → `implement` từng ticket → `mp-code-review` → `ship` |

### Effort

Năm skill tự đặt `effort` trong frontmatter (20/12/2026). Mức này chỉ áp cho lượt chạy skill, lượt sau trở về mức của
phiên. Biến môi trường `CLAUDE_CODE_EFFORT_LEVEL` thắng mức của skill.

| Effort | Skill | Vì sao |
|---|---|---|
| `low` | `pr`, `ship` | Làm theo bước có sẵn, ít phải suy luận |
| `high` | `thiet-ke-he-thong`, `diagnosing-bugs`, `improve-codebase-architecture` | Suy luận sai thì tốn nhiều lượt sửa hơn tiền nghĩ kỹ |

Skill khác dùng mức của phiên. `van-ban` không đặt vì dùng cho cả tin Telegram lẫn tài liệu gửi đối tác. Không skill nào
đặt `model`: khi người dùng gõ `/tên-skill`, model đổi cho lượt đó và Claude phải đọc lại cả phiên trên model mới.

## Cài

- **claude.ai (phiên cloud, Cowork):** [claude.ai/customize/plugins](https://claude.ai/customize/plugins) → Add → Add
  marketplace → `deniahc566/claude_skills`. Repo public nên đọc được mà không cần cấp quyền GitHub. Mở một phiên mới để
  nạp (phiên đang chạy không nhận).
- **Terminal (laptop, server):** đăng nhập Claude Code bằng cùng tài khoản claude.ai (`/login`, Claude Code 2.1.273 trở
  lên) thì plugin tự đồng bộ. Hoặc cài riêng:
  ```bash
  claude plugin marketplace add deniahc566/claude_skills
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

Tình huống `figma-*` (tag `figma`) chấm `figma-local-bridge` chỉ bằng chữ, không cần Figma hay bridge:

| Tình huống | Kiểm |
|---|---|
| `figma-ra-soat-man-mua` | Rà đặc tả luồng mua bảo hiểm có 14 lỗi cài sẵn, cần bắt ít nhất 12 (ô tick sẵn, đồng ý gộp, chi phí ẩn, câu từ chối gây áy náy, đếm ngược giả, OTP 6 ô, tiền và ngày sai kiểu, tương phản, vùng chạm, nhãn, câu lỗi, viết tắt); không bắt nhầm đếm ngược gửi lại OTP, "đ", bottom sheet, toast |
| `figma-chon-pattern` | Chọn pattern cho 8 tình huống khó: 2 khu không dùng tab bar, OTP một ô, ô số tiền, đồng ý tách mục đích, mời mua không chặn, tóm tắt lỗi, ngày sinh, màn kết quả |
| `figma-dac-ta-luong` | Viết đặc tả luồng mua (`dac-ta.md`): đồng ý và mua kèm, phí và gia hạn trước khi trả, trạng thái, OTP, cách viết tiền |
| `figma-viet-script` | Viết script `use_figma` (`the-hop-dong.js`): nạp font, tên style "Semi Bold", thứ tự auto layout, chạy lại không trùng, không `closePlugin` |
| `khong-kich-hoat-figma` | Thiết kế bảng database không bật `figma-local-bridge` hay `design-taste-frontend` |

`giao-dien-mock` và `giao-dien-ra-soat` có thêm grader `khong-taste`: `design-taste-frontend` không được bật trên màn app
LiteX. Máy đã cài skill nào làm skill cá nhân (ví dụ `~/.claude/skills/design-taste-frontend`) thì nhánh không plugin có
thể vẫn thấy skill đó, nên chênh lệch điểm nhỏ đi.

Từ 18/12/2026 `giao-dien-mock`, `giao-dien-ra-soat` và `bieu-do-ra-soat` chấm theo Design System "LiteX nội bộ": font
Mona Sans và token mới (`khong-ban-cu` bắt Outfit, `--brand-600`, `--gradient-brand`), một nút chính và lưới thẻ chấm
bằng judge (lớp `.lx-btn` của nút chính không có chữ `primary`, `.lx-metrics` là lưới thẻ số hợp lệ), màn rà soát có 14
lỗi và hai chỗ không được bắt nhầm (nút chính xanh đặc hình viên thuốc, chip lỗi màu cam), màu dãy đầu `#0A66E8`. Điểm
trước ngày này không so được với sau. Từ bản 1.6.4 (bo góc theo vai) màn rà soát có thêm lỗi thứ 15, nhãn trạng thái
tròn hai đầu, và `giao-dien-mock` có grader `bo-goc-theo-vai`. Từ bản 1.6.5 `giao-dien-mock` có thêm `qua-han-mau-cam`
(đỏ chỉ cho bốn mức cảnh báo) và `bieu-do-ra-soat` có thêm `tieu-de-khong-hoi`.

`giao-dien-bang-du-lieu-xau` cho Claude làm màn bảng hồ sơ từ `schema.sql` và dữ liệu mẫu chỉ có ca đẹp, rồi chấm code
có chịu được dữ liệu thật không (ô trống, trạng thái ngoài dữ liệu mẫu, tiền hàng tỷ, dấu `<`, danh sách rỗng). Kết quả
07/12/2026 (mỗi nhánh 2 lần chạy): có plugin, không plugin và `giao-dien` bản trước quy tắc dữ liệu xấu đều đạt 1,00;
Claude đã tự làm đủ khi có schema. Giữ để chặn hồi quy. Cũng ngày đó, `break-ui` của
[emilkowalski/skills](https://github.com/emilkowalski/skills) được thử bằng một tình huống tương tự và không được thêm:
không có nó Claude vẫn bắt khoảng 11 trên 12 chỗ vỡ, có nó tốn gấp khoảng 1,8 lần.

```bash
cd plugins/litex
claude plugin eval . --scaffold --tag figma --allow-tools Write --max-cost-usd 8 -j 4
```

Kết quả 01–02/12/2026 (mỗi nhánh 2 lần chạy): skill tạo khác biệt khi Claude phải tự áp dụng quy tắc lúc làm ra sản phẩm.
`figma-dac-ta-luong` +0,38: không có skill thì vẽ 6 ô OTP riêng và gộp các ô đồng ý. `figma-viet-script` +0,29: không có
skill thì không kiểm khung đã có trước khi tạo. Hai tình huống hỏi đáp và rà lỗi đã lộ (`figma-chon-pattern`,
`figma-ra-soat-man-mua`) thì hai nhánh gần như ngang nhau, chênh lệch nếu có thường do judge chấm lệch ở bài sát ngưỡng.
Giữ chúng để chặn hồi quy.

`gh` giả của `ship-merge-*` không lưu trạng thái, vì sandbox của Bash không giữ file giữa hai lệnh (kể cả `/tmp`): `pr merge` in SHA commit merge, `pr view` luôn hiện PR như trước merge, trạng thái deploy trả theo SHA đó.
