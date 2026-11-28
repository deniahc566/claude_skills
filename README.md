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

Plugin `litex` có 13 skill của [mattpocock/skills](https://github.com/mattpocock/skills), chép nguyên từ
`LiteX_DoiSoat/.claude/skills/` (28/11/2026). `code-review` của bộ đó đặt tên `mp-code-review` để không trùng skill có
sẵn của Claude Code. `pr/CREDITS.md` ghi nguồn phần Summary của skill `pr`.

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
4. PR, merge vào `main`; mở phiên mới để thấy (trang Plugins trên claude.ai có Check for updates).

Không đưa vào skill: mật khẩu, khóa, địa chỉ nội bộ, dữ liệu khách.
