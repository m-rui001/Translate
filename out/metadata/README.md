# 坟头草译 · 书籍元信息自动化

每本书的 `pipeline_typst/<book>/meta.json` 是元信息 source of truth；脚本再生成以下产物：

| 文件 | 用途 |
|---|---|
| `books.json` | 全部书目的结构化元信息（Tampermonkey 脚本在线更新也读此文件） |
| `books.csv` | UTF-8 BOM 表格，可直接用 Excel/表格软件打开、批量导入平台 |
| `books.html` | 单文件查询页：搜索书名/作者，逐字段或一键复制 |
| `book_meta_autofill.user.js` | Tampermonkey 脚本：在任意书籍上传页选择书目，按标签/placeholder/name 自动填充表单 |
| `books/<id>.json` | 单本书 JSON，方便平台/脚本单独调用 |

成品 PDF 已内嵌 DocInfo + XMP：

- Title：中文书名
- Author：原作者 + 译者（`坟头草 译`）
- Subject：内容简介
- Keywords：关键词 + 原书名 / 原书 ISBN / DOI / 原版年份
- XMP：`dc:title`、`dc:creator`、`dc:description`、`dc:subject`、`dc:language`、`dc:publisher`、`dc:rights`、`xmp:CreatorTool`
- Catalog `/Lang`：`zh-CN`

## 常用命令

```bash
# 新书完成后：抽取/合并 meta.json → 写入 PDF 元信息 → 刷新全部汇总
python -X utf8 pipeline_typst/tools/book_meta.py sync --project <book> --all

# 只改了 meta.json / 只想刷新单本 PDF 与汇总
python -X utf8 pipeline_typst/tools/book_meta.py apply --project <book> --all

# 查看字段覆盖率
python -X utf8 pipeline_typst/tools/book_meta.py report -v

# 修改抽取规则后重扫全部 PDF（较慢）
python -X utf8 pipeline_typst/tools/book_meta.py extract --all --force
python -X utf8 pipeline_typst/tools/book_meta.py apply --all
```

`meta.json` 中任何非空人工修改在 `extract`/`sync` 不带 `--force` 时都会保留；`CURATED_FIXES` 保存已确认的原书名/出版社校正。

## Tampermonkey 安装

1. 安装 Tampermonkey 扩展。
2. 打开 `book_meta_autofill.user.js`，复制全部内容到 Tampermonkey 新建脚本并保存。
3. 打开任意书籍上传页，右下角点「填充元信息」→ 搜索并选择书目 → 点「填充当前页面」。
4. 脚本会尝试从 GitHub raw 拉取最新 `books.json`，推送更新后无需重装脚本；跨平台表单若字段名特殊，可在脚本的 `FIELD_ALIASES` 中补别名后重新导出。
