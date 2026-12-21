---
name: typst-book-zh
description: 'Chinese Typst book translation & typesetting quality contract. Use when translating a foreign book into a Chinese Typst PDF, generating pipeline_typst/<book>, or auditing a finished Chinese Typst book for layout/TeX/content defects.'
---

# Typst 中文书翻译与排版质量契约

把这份 skill 直接附给负责一本书的 subagent。**compile 0 errors 只是入场券，不是完成**；必须过视觉抽查、TeX 残留扫描、完整性审计。

## 1. 目录与硬规则

- 源码：`pipeline_typst/<book>/`（`main.typ`、`template.typ`、`chapters/`、`figures/`、`tables/`）。
- 中间物：`work/typst/<book>/`（`raw/`、`translated/`、`scratch/`）；**禁止写仓库根目录**。
- 成品：`out/<中文书名>（坟头草译）.pdf`（全角括号/冒号）。
- 原文 PDF/LaTeX/HTML 放 `work/typst/<book>/raw/`，翻译/校对时随时对照原文。
- 不要删除章节/习题/附录；不要用摘要代替翻译；不要以“后续补”收尾。

## 2. 统一版式契约（全部强制）

### 2.1 字体与段落
```typst
#let book(body) = {
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"))
  body
}
#show: book
```
- **`leading` 是行间附加空隙，不是行高倍数！** 正文 `0.82–0.9em`；图注/表注/引用/参考文献 `0.70–0.78em`；禁止 `leading: 1.3em` 以上（会翻倍行距）。
- 只设 `Noto Serif SC` 会导致西文弯引号、撇号出现怪间距；**西文字体必须在前**：`("Times New Roman", "Noto Serif SC")`。
- 首行缩进必须全局 2em；标题/图注/表/公式/列表内 `first-line-indent: 0pt`。
- **重要 Typst 作用域坑**：`style.typ` 顶层的 `#set/#show` 经 `#import "style.typ": *` **不会作用到导入方**。必须封装成 `#let book(body) = { set ...; show ...; body }` 并在 `main.typ` 写 `#show: book`（或把 set/show 直接放 `main.typ`）。完成后实测首行缩进（渲染 PNG 量 x 坐标差值 ≈ 2em）。

### 2.2 标题 / 目录 / 书签
- 标题样式一律 `heading(..., outlined: true, bookmarked: true)`；`main.typ` 设 `#set heading(numbering: "1.1")` 或手动编号，目录 `depth: 2`。
- **目录里的标题体必须是单行纯文本**：不要用多行 `block` 包住标题（否则目录条目会多行、带英文、点线错位）。视觉分两行用 `show heading` 样式做，heading body 只放一行 `[第 1 章　标题]`。
- 部分扉页/章扉页的英文副题放在 `heading` 之外，不进目录。
- 目录前页码用罗马数字，正文前 `#set page(numbering: "1"); #counter(page).update(1)`，目录页码对齐正文；书签数用 `len(doc.get_toc())` 检查覆盖全章/附录/参考文献。

### 2.3 图 / 表 / 图注
- 图注/表注：放在约 88% 宽的块里，`par(first-line-indent: 0pt, justify: true, leading: 0.72em)`，字号 9–9.4pt；**不要 `#align(center)[#caption]` 让多行图注逐行居中**。
- 图/表块 `breakable: false`（或整个图置于一页内），避免图注与图分页；多面板图必须整组同页，并保证每页能看到坐标/核/面板标签。
- 表格：用 `grid`/`table` 重建，禁止出现 `/ 操作 1 /` 这种角格；角格写 `操作 1` 或真对角线；表头/表注中文；跨页长表用 `table.header`。
- **禁止把原 PDF 裁图直接当插图**：裁图常带入页眉、正文、英文图注且被裁断。示意图/框图/流程图一律 CeTZ 重绘（中文标注、简洁、中文注释），导出 PNG 与原文页面图对照后再定稿；位图数据图可保留原图但必须紧边界裁切 + 中文图注。
- 图号/表号与原书一致；检查重复号、缺号、`#fig("")` 空号、`_fig-fallback` 占位。

### 2.4 列表 / 参考文献
- 列表项：`grid(columns: (auto, 1fr), column-gutter: 0.5em, align: (left + top, left + top), marker, body)`；禁止把 `1.` 写进正文却配 1.5–2.7em 悬挂缩进。
- 参考文献：`grid(columns: (auto, 1fr), column-gutter: 0.45em)` + 9.2–9.6pt + 西文 Times New Roman 优先；按组小标题；`[n]` 与正文引用一致，不能残留 `author-key`、`\ref`、`\bibitem`、`\relax`/`\vphantom`/`$\ell_1$`。
- 按原文语义处理 `Sec./Eq./Fig./page`：不要把所有交叉引用都译成“第 X 页”。译文不得出现 `第?节`/`第?页`/`图?`；编译后扫描 PDF 文本确认 0 个 `?` 占位（参考文献英文题名中的合法 `?` 除外）。

### 2.5 数学公式
- 行内/行间公式全部用 Typst math；禁止 Unicode 上下标近似、禁止 LaTeX 语法残留。
- 常见转换错误（必查）：
  - `#h(-1em)` 来自 LaTeX `\!` → 应为 `#h(-0.17em)`（否则括号/文字重叠）。
  - `"H" ""_(2) "O"` / `""^(-4)` 空基上下标 → 写 `"H"_2"O"`、`10^(-4) "K"`、`°"C"`。
  - `E[X])` 多余右括号 → Typst 里 `EE[X]`/`E[X]` 不加 `)`；但 `(X_t - EE[X_t])` 的 `)` 合法，改后用 compile 校验括号平衡。
  - `cases(U_n & "if" ..., max(...))` 必须补全 `cases(...)` 括号和分支分隔。
  - 尖括号分式：`chevron.l v/(220 "km s"^(-1)) chevron.r` 错（会变成 ⟨v⟩/分母）→ 用 `chevron.l frac(v, 220 "km s"^(-1)) chevron.r`。扫描全书 `chevron.r/|angle.r/|rangle/|bracket.r/`。
  - `\frac{a}{b}` → `frac(a, b)`；`\binom(n,r)` → `binom(n, r)`；`\{...\}` 集合在 Typst 里是 `\{...\}`（显示花括号）或 `{...}`（分组）；`\text{...}` → `"..."`。
  - 反引号/`\a r g`/`b e g i n` 之类拆字命令全部清理。
- **TeX 残留硬门禁**：任何一本书 PDF 文本不得出现 `\[A-Za-z]+` 命令（`\frac,\text,\ref,\emph,\mathrm,\begin,\end,\SA,\ell,\dots,\hat,\in,\times`…）、`$$`、`\begin{...}`、TikZ/tabbing/forest/xlisti 代码。代码块里合法的 `\n`,`\t`,`\r`，Lean 输入示例 `\fo`，和集合差 `\` 除外。

## 3. 翻译完整性（防止半成品）

- 先记录原书结构：章/节/习题/附录/参考文献数量、每章段落数、编号公式数、图/表数、总词数。
- 逐章翻译；**完成后用脚本对比**：译文字符/原文词数比例（中文/英文约 1.2–1.8 字符/词）、段落数、节数、`#eqn` 数量。出现某章比例骤降（如 <0.8）或 2–4 句摘要式小节 → 判为漏译/压缩，回原文逐段补全。
- 提取分块不能丢段：纯公式块、块级公式、脚注、列表、表格、图注都要发出；特别检查 `assemble.py` 是否吞掉 pure-math/display blocks（会留下 `i=1` 碎片或整段缺失）。
- 不要信任 PDF 文本抽取的下标/矩阵/分式还原，复杂公式回看原书页面或用原 LaTeX。
- 常见转换残缺：`策略（策略）`/`遗憾（遗憾）`重复括注；`学\n\n习者` 拆词；栏边界断句少字；中英混杂 `（stochastic 伯努利 赌博机）`、`formalism`、`side observations`；`[[待办：从商业版本中删除]]`、`TODO`、`【原书待补】`。全书扫描修复。
- `#fig("x", [caption]), [#figph("x")])` 少/多括号会导致 `, [`、`[图 1.1]` 括号泄露 → 正确写法 `#fig("x", [caption], [#figph("x")])`；同理 `#exer`/`#algo`/`#tab` 的参数逗号必须检查。
- 脚注用 Typst `#footnote[...]`，不要导成正文里的 `1 如果...`；图必须带真实图片/CeTZ 内容，不能只剩 caption 被当图片。

## 4. 交付前强制 QA（附给 subagent 的验收清单）

1. `typst compile main.typ "../../out/<书名>（坟头草译）.pdf"` → exit 0，stderr 为空（0 errors/warnings）。
2. PDF 文本扫描（pymupdf，逐页）：
   - 无 `\[A-Za-z]+` TeX 命令、`$$`、`\begin`/`\end`/`\ref`/`\cite`（代码/Lean 示例除外）；
   - 无 `第?`/`?节`/`?页`/`图?`；无 `, [` 括号泄漏、`[[待办`、`TODO`、`""_(`、`#h(-1em)`、`@ref`/`@fig`/`@sec`、`{{FN`；
   - 图题/表题中文、编号连续无重号；无 `Figure N:` 英文默认题注。
3. 结构统计：页数、`len(get_toc())`，一级书签覆盖全部章/附录/参考文献；对照原书章/图/表/公式数量（缺号给出说明）。
4. **实际渲染并查看≥8 类代表页**（用 pymupdf 导出 PNG，再用图像查看工具逐张看，不是只看文字提取）：
   - 封面 p1；目录（检查条目单行、页码对齐）；正文跨页（2em 缩进、行距、段距）；行间公式页（括号/分式/编号）；图页（每个 CeTZ/重绘页）；长图注页；表页；参考文献页。
   - 额外：随机抽中段 2–3 页 + 已知修复过的页面。
   - 检查：行距是否翻倍、段落缩进、文字/图/表是否越界/裁切/重叠、标题间距、图注是否逐行居中、英文残留、公式括号。
5. 子 agent 最终报告必须包含：**实际查看过的页码与发现**、编译结果、TeX/占位扫描结果、结构统计、已知局限。禁止只写“compile 0 errors / 已校验”。

## 5. 常见返工案例（速查）

| 现象 | 根因 | 修法 |
|---|---|---|
| 整本行距翻倍、段距巨大 | `leading: 1.5–1.65em` | 改 0.82–0.9em；图注 0.72em |
| PDF 完全没 2em 缩进、标题字号不对 | style.typ 顶层 set/show 未通过 `#show: book` 生效 | 封装 `book(body)` + `#show: book` |
| 图注逐行居中、长图注像诗 | 多行 caption 用 `align(center)` | 88% 宽 block + justify true + 0.72em |
| 列表换行错位 | 正文写 `1.` 又配 1.5–2.7em 悬挂缩进 | grid 两列或 1.05em |
| 参考文献撇号后有空格/点号前有空格 | 中文 Serif 字体在前 | `("Times New Roman", "Noto Serif SC")` |
| 目录条目多行/带英文/点线错位 | heading body 用了多行 block | heading body 单行，视觉用 show 规则 |
| 图 3.3 跨页后面板无标签 | 多面板图可断开 | 整组 `breakable: false` 放同一页 |
| 表 3.4 角格 `/ 操作 1 /` | 手写 `\/\ *操作1*\ /` | 单行“操作 1”或真对角线 |
| 图里带英文正文/图注、被裁断 | 直接裁原 PDF 图区域 | 紧边界重裁或 CeTZ 重绘 |
| 括号泄露 `, [` / `[图 1.1]` | `#fig(...), [...]` 括号错位 | 修正调用参数 |
| 公式 `E[∑X_t])` 多 `)` | 转换误删/误加括号 | 修正并用 compile 验括号平衡 |
| `⟨v⟩/220` 而非 `⟨v/220⟩` | `chevron.l v chevron.r/(...)` | `chevron.l frac(v, 220 ...) chevron.r` |
| 行距正常但符号重叠 | `#h(-1em)` | `#h(-0.17em)` |
| `H 2 O` 间距怪 | `"H" ""_(2) "O"` | `"H"_2"O"` |
| 某章 2–4 句摘要 | 配额耗尽/长文被压缩 | 回原文逐段补全并审计字数比例 |
| 图/公式缺碎片 | 提取/assemble 丢 pure-math block | 合并子片段并发 emitted formula，检查计数 |
| PDF 里 `\ref`/`\emph`/TikZ | 直译 ConTeXt/LaTeX | 转 Typst/CeTZ，扫描 `\[A-Za-z]+` |
| 目录页码与正文不一致 | 未重置 page counter | `#set page(numbering:"1"); counter(page).update(1)` |

## 6. 子 agent 任务模板（复制使用）

> 你负责把《原书名》(作者, 年份, 许可, 页数/章数, 图/表/公式数) 译成中文 Typst 书，源码放 `pipeline_typst/<book>/`，原始资料/临时文件只放 `work/typst/<book>/`，成品 `out/<中文书名>（坟头草译）.pdf`。先读 `~/.agents/skills/typst/SKILL.md` 与 `~/.agents/skills/typst-book-zh/SKILL.md`（或仓库 `skills/typst-book-zh/SKILL.md`）。遵守其中统一版式契约、TeX 零残留、完整性审计与 8 类页视觉抽查；关键示意图用 CeTZ 重绘并 PNG 对照原图。**交付前必须完成元信息自动化**：确保 `pipeline_typst/<book>/meta.json`（书名/原书名/作者/译者/原出版社/年份/ISBN/DOI/简介/关键词）已生成并人工核对明显异常，然后从仓库根目录运行 `python -X utf8 pipeline_typst/tools/book_meta.py sync --project <book> --all`，把 DocInfo+XMP 写入成品 PDF 并刷新 `out/metadata/` 汇总；有错先改 `meta.json` 或 `CURATED_FIXES` 再用 `apply --project <book> --all` 重导出。完成后报告：页数/书签、章节与图表公式统计、扫描结果、**实际查看过的页码与发现**、元信息字段覆盖与残余风险。
