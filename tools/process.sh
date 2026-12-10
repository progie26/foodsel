#!/bin/bash
# 把 art/raw/*.png 抠图、缩到 560px、转成透明底 webp，放进 img/
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$DIR"; mkdir -p art/cut img
for f in art/raw/*.png; do
  id=$(basename "$f" .png)
  [ -f "img/$id.webp" ] && [ "img/$id.webp" -nt "$f" ] && continue
  tools/cutout "$f" "art/cut/$id.png" >/dev/null || { echo "CUT FAIL $id"; continue; }
  sips -Z 560 "art/cut/$id.png" --out "art/cut/$id.s.png" >/dev/null
  cwebp -quiet -q 80 -alpha_q 90 "art/cut/$id.s.png" -o "img/$id.webp" && rm "art/cut/$id.s.png"
done
ls img | wc -l; du -sh img
