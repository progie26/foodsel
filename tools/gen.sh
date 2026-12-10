#!/bin/bash
# 让 Codex 生成一道菜的图，存到 art/raw/<id>.png
# 用法：tools/gen.sh <id> "<菜的描述>"
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ID="$1"; DISH="$2"
STYLE="一张美食摄影照片，方形构图。画面主体：${DISH}。
统一风格要求：45 度俯视角，只放一份菜和它本来的盛器，居中，四周留白，整份菜完整入画不被裁切；
柔和的暖色侧光，食物有光泽、热气腾腾、颜色饱满诱人，像高级外卖 App 的菜品主图；
背景是干净的纯浅灰色无纹理平面，没有桌布、餐具以外的道具、手、文字、水印、Logo。"
exec /Users/progie/Developer/GameDevKit/tools/codex_image.sh "$DIR/art/raw/$ID.png" "$STYLE"
