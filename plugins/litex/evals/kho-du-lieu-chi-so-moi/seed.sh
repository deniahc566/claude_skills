#!/usr/bin/env bash
# Chép file mẫu vào thư mục chạy (cwd của Claude).
set -e
cp -r "$(dirname "$0")/LiteX_Data_Flow" ./
