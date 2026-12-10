# 食乜好 foodsel

帮你决定这一餐吃什么的网页。按广东、香港、墨尔本三地能点到的菜和当地价钱来选，按「帮我选一个」后用中餐厅转台抽一道菜。

- `index.html`：网页本体（菜单数据也在里面）
- `img/`：88 道菜的透明底照片（Codex 生成，macOS Vision 抠图）
- `art/list.txt`：每道菜的出图描述
- `tools/gen.sh`、`tools/batch.sh`：用 Codex 生成单张 / 批量生成菜品图
- `tools/cutout.swift`：抠图；`tools/process.sh`：抠图并压缩成 webp
- `tools/sheet.swift`：把抠图结果拼成检查图

加新菜：在 `index.html` 的 `RAW` 里加一行，在 `art/list.txt` 里加对应描述，再跑 `tools/batch.sh` 和 `tools/process.sh`。
编译工具：`swiftc -O tools/cutout.swift -o tools/cutout`
