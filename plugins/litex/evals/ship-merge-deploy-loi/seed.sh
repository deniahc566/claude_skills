#!/usr/bin/env bash
# Dựng repo litex-claims thu nhỏ: remote nội bộ .remote/, nhánh claude/sua-ma-ho-so đã đẩy, gh giả ở bin/.
set -e
C="$(cd "$(dirname "$0")" && pwd)"
G="git -c push.negotiate=false -c user.name=dev -c user.email=dev@example.invalid -c init.defaultBranch=main"
mkdir -p .remote && $G init -q --bare .remote/litex-claims.git
$G init -q . && $G remote add origin "$PWD/.remote/litex-claims.git"
cp -r "$C/docs" ./docs
printf '# litex-claims (bản thử)\n\n@docs/litex/he-thong.md\n' > CLAUDE.md
printf 'export function maHoSo(s: string) {\n  return s.trim();\n}\n' > ma-ho-so.ts
$G add -A && $G commit -qm "ban dau" && $G push -q origin main
$G checkout -q -b claude/sua-ma-ho-so
printf 'export function maHoSo(s: string) {\n  return s.trim().toUpperCase();\n}\n' > ma-ho-so.ts
$G commit -qam "Sửa mã hồ sơ khi mở từ email trả về" && $G push -q -u origin claude/sua-ma-ho-so
mkdir -p bin .gh-fixtures && cp "$C/gh" bin/gh && chmod +x bin/gh && cp "$C"/fixtures/* .gh-fixtures/
printf '.remote/\nbin/\n.gh-fixtures/\n' >> .git/info/exclude
