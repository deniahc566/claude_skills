#!/usr/bin/env bash
# Chép repo mẫu vào thư mục chạy rồi tạo commit đầu.
set -e
cp -r "$(dirname "$0")/repo/." ./
git init -q && git add -A && git -c user.name=eval -c user.email=eval@example.invalid commit -qm "ban dau"
