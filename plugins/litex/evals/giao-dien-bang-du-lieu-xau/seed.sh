#!/usr/bin/env bash
# Chép màn mẫu vào thư mục chạy (cwd của Claude).
set -e
cp -r "$(dirname "$0")/resources" ./
