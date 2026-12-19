# 证明、论证与零知识 —— Typst 构建说明

## 来源
- 原书：Justin Thaler, *Proofs, Arguments, and Zero-Knowledge*, 2023-07-18 draft, 329 pp.
  https://people.cs.georgetown.edu/jthaler/ProofsArgsAndZK.pdf
- 原始 PDF、按页提取文本与整本 layout 文本位于 `work/typst/zkproofs/raw/`：
  - `ProofsArgsAndZK.pdf`（原书）
  - `full.txt`（`pdftotext -layout`）
  - `pages/001.txt` … `pages/329.txt`
- 逐块中文初译位于 `work/typst/zkproofs/translated/chNN/`。

## 成品
- 主文件：`pipeline_typst/zkproofs/main.typ`
- 模板：`template.typ`
- 前置部分：`frontmatter.typ`（摘要、前言与致谢）
- 19 章：`ch01.typ` … `ch19.typ`
- 参考文献：`bibliography.typ`（从原书 Bibliography 提取的 262 条英文条目）
- 插图：`figures/figX.Y.png`（共 33 幅，按原 PDF 图注上方矢量/位图区域裁剪，220 dpi；`figures/manifest.json` 记录页码与裁剪框）
- 输出：`out/证明、论证与零知识（坟头草译）.pdf`

## 素材与脚本
- `tools/extract_figures.py`：按图注 bbox 与图形/文字区域自动裁剪插图（部分横向标注图使用手工校正框后重新渲染）。
- `tools/translate_chunks.py`：读取 `raw/pages/`，按 2 页一块调用 hc `glm-5.3-flash` 翻译为 Typst 片段（提示词固定术语表、数学与定理编号约定）。
- `tools/assemble_chapters.py`：合并块文件、统一章节/节标题层级、清洗模型输出、展开图占位符，并生成 `chNN.typ`。
- `tools/fix_tables.py`：补全/规范表 4.1–4.5、16.1、17.1–17.2 的 Typst 表格。
- `tools/make_bibliography.py`：从 `raw/full.txt` 提取参考文献并转义成 Typst。
- `tools/extract_text.py`：辅助检查上下标提取。

## 复现构建
```bash
cd E:/Translate
python -X utf8 pipeline_typst/zkproofs/tools/assemble_chapters.py 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19
python -X utf8 pipeline_typst/zkproofs/tools/fix_tables.py
python -X utf8 pipeline_typst/zkproofs/tools/make_bibliography.py
typst compile pipeline_typst/zkproofs/main.typ "out/证明、论证与零知识（坟头草译）.pdf"
```
（`fix_tables.py` 需在 `assemble_chapters.py` 之后运行；如需重译，先运行 `translate_chunks.py`。）

## 结构与排版说明
- A4 版式，正文 Noto Serif SC，标题 Noto Sans SC，数学字体 New Computer Modern Math。
- 扉页、中文目录（Typst `outline`，章节与节两级）、摘要、前言与致谢、19 章、参考文献。
- 定理/引理/事实/定义/命题/推论/注/证明保留原书编号（如“定理 2.3”“事实 2.1”），公式编号保留为式 (x.y)。
- 伪代码/协议块使用 `#raw`/```` ```text ```` 等宽块；表格为 Typst `#table`；图注格式为“图 X.Y：……”。
- 术语：交互式证明、论证、证明者、验证者、见证、零知识、简洁、非交互式、可靠性、完备性、知识可靠性、公共硬币、承诺、求和检验协议、多线性扩展、低次扩展、Schwartz–Zippel 引理、拉格朗日插值、Fiat–Shamir 变换、随机预言机模型、算术电路、布尔电路、Merkle 树、提取器、忽略等。

## 核验记录
- `typst compile` 成功生成 276 页 PDF（原书 329 页，A4 中文排版页数不同）。
- 正文含 19 个 `= 第 N 章` 标题；33 幅图全部嵌入；无 `figure-placeholder`/`figcaption`/`PDF PAGE` 残留。
- 目检：扉页、目录、第 2/4 章正文与公式、表 4.2、参考文献末尾。
- 参考文献 262 条，保留英文原条目；条目键与正文引用一致。

## 已知局限
- 数学公式由原 PDF 文本提取（上下标被 PDF 文本层压平）后按上下文重建为 Typst 数学，极少数复杂公式的上下标或符号可能需对照原书复核。
- 部分协议/伪代码块（尤其第 12、14 章）在初译时被模型译成了中文步骤，虽保持等宽原始格式但并非逐字符英文原文；其余协议块多数保留英文原格式。
- 插图以原 PDF 页面裁剪的位图保留（未逐图改用 CeTZ 重绘）；裁剪后去除了原英文图注，中文图注由译文生成。
- 尚未做逐页人工校对；参考文献和原书脚注中的少量特殊符号在 Typst 转义后可能有显示差异。
