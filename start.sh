#!/usr/bin/env bash
set -euo pipefail

site_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
port="${PORT:-1412}"

if ! command -v python3 >/dev/null 2>&1; then
  printf '本地预览需要 Python 3。\n' >&2
  exit 1
fi

printf '德宽官网本地预览：http://localhost:%s\n' "$port"
printf '按 Ctrl+C 停止服务。\n'
python3 -m http.server "$port" --bind 127.0.0.1 --directory "$site_dir"
