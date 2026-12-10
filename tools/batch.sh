#!/bin/bash
# 批量出图：读 art/list.txt（每行 id|描述），6 张并行，已有的跳过。
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$DIR"
grep -v '^\s*$' art/list.txt | while IFS='|' read -r id desc; do
  [ -f "art/raw/$id.png" ] || printf '%s\0%s\0' "$id" "$desc"
done | xargs -0 -n 2 -P 6 bash -c '
  tools/gen.sh "$0" "$1" >/dev/null 2>&1
  test -f "art/raw/$0.png" && echo "OK   $0" || echo "FAIL $0"
'
