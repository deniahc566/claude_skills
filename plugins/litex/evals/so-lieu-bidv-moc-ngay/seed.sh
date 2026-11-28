#!/usr/bin/env bash
# Chép trích đoạn tài liệu chung vào thư mục chạy (cwd của Claude).
set -e
cp -r "$(dirname "$0")/docs" ./docs
