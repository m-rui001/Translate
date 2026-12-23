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
- **CeTZ `.map()` 回调内 `draw.*` 会静默丢失**：在 canvas 内用 `range(...).map(fn)` 画图时，若 `fn` 直接或经多层 helper 调用 `draw.rect/line/content/...`，这些绘图调用不会报错但全部不画，表现为节点框、箭头、标签凭空消失（已见 `convexopt` 章节依赖图整排框丢失）。修复：`.map()` 只计算坐标，把 `draw.*`/节点 helper 调用放回 canvas 内 `for` 循环；排查所有 canvas 文件的 `.map(` 回调体（含间接 helper）并在改动后渲染对应图页确认元素恢复。
- 图注/表注：放在约 88% 宽的块里，`par(first-line-indent: 0pt, justify: true, leading: 0.72em)`，字号 9–9.4pt；**不要 `#align(center)[#caption]` 让多行图注逐行居中**。
- 图/表块 `breakable: false`（或整个图置于一页内），避免图注与图分页；多面板图必须整组同页，并保证每页能看到坐标/核/面板标签。
- 表格：用 `grid`/`table` 重建，禁止出现 `/ 操作 1 /` 这种角格；角格写 `操作 1` 或真对角线；表头/表注中文；跨页长表用 `table.header`。
- **禁止把原 PDF 裁图直接当插图**：裁图常带入页眉、正文、英文图注且被裁断。示意图/框图/流程图一律 CeTZ 重绘（中文标注、简洁、中文注释），导出 PNG 与原文页面图对照后再定稿；位图数据图可保留原图但必须紧边界裁切 + 中文图注。
- **位图转矢量 / 有机化学结构 / 严格自审**：见 skill `vector-figures-cetz`（`skills/vector-figures-cetz/SKILL.md`）：AI 手写 CeTZ（禁 vtracer/自动描摹），有机结构用 `@preview/typed-smiles:0.14.0`，审核目录 `work/vector_review/<book>/`（原图 + `_new.typ` + `_new.svg`），`vector_audit_cmp.py` 对照图 + 20 路严格审核清单。
- 图号/表号与原书一致；检查重复号、缺号、`#fig("")` 空号、`_fig-fallback` 占位。
- **图形忠实性硬规则（禁止泛型占位图）**：
  - 原图是内容，不是装饰。重绘必须逐项保留原图的**所有面板、点、曲线、阴影区域、箭头、图例、线型（实/虚）、坐标刻度与标注**；不得用 `plot2`/`indiffplot`/`plot-cross` 之类只接两个标签的泛型示意线替代。
  - 多面板图必须保留全部面板与 `(a)(b)(c)(d)` 标签、面板间映射箭头；原图有阴影可行集/帕累托改进透镜就必须画阴影；原图有四个配置点 A–D/E 就必须画点并标注，不能只画两条线。
  - 禁止用任意系数直线/双曲线冒充原图函数；数据图、函数图尽量按原书公式/参数重算坐标，或使用原图紧边界裁切（不带页眉页脚/英文图注）。
  - CeTZ 图的标签必须留出 canvas 边距并检查不越界、不压线、不被裁切；多行标签或长标签要换行或移出；公式标签按原文语义写清楚，避免 `a^{**}(a)` 这类上下标与函数调用粘连/重叠（必要时加 `#h(0.1em)` 或按原图拆分）。
  - **逐图对照验收**：把原书对应页和新 PDF 对应页都渲染成 PNG 并排看；对每个图口述检查"面板数、点数、曲线数、阴影、标签、刻度、图注"是否与原图一致。眼睛看到的是通用示意图/缺面板/缺阴影，即判未完成，不能写"已视觉抽查"。
  - 典型案例：四个收益对点被画成两条交叉直线；左右双面板 + 映射箭头被压成单面板；带多条无差异曲线的 (a)(b) 面板被压成两条线；配置点未画。均为 P0 图形缺陷，返工重绘并重新渲染核对。
  - 嵌入位图/裁图必须检查完整性：不得裁掉曲线峰顶、坐标轴、刻度、标签、图例。例：裁图曾把曲线顶部裁掉，留下明显断口；重裁完整 bbox 后与原图并排核对。
  - 箭头方向、刻度、线型必须与原文语义一致：例：多象限图箭头方向曾画错、刻度遗漏；必须逐项对照原图。
  - 图内文字必须全部中文化：不得残留 Data、Model、Agent、Environment、trained on、stores、interacts with 等英文标签；框内文字必须完整显示，长标签换行/缩窄/移出，不能溢出框或压在图边。不要在原图没有的情况下擅自加"图中仅保留核心模块……从略"之类说明；保留原图全部模块与连接关系。
  - 图形防碰撞：气泡/椭圆/节点/标签与坐标轴、箭头、类别文字、其他节点之间必须留间距或不重叠。例：轴线曾穿过标签椭圆、饼图气泡与类别文字重叠；用坐标碰撞检查或手动调位，渲染后逐项目视确认。
  - 封面独立验收：标题/年份/副标题/分隔线/图片必须有明确垂直间距，副标题不得压到封面图片或落在低对比度背景上（常见：副标题叠在图片上）。封面必须渲染 PNG 实际查看，不能只看编译成功。
  - **封面必须好看（所有封面必须好看）**：禁止白底/米色底居中一小段黑字加大片空白（缩略图里像论文草稿）。每本封面必须有明确编辑设计：主题色/背景、清晰标题层级（中文名 30–44pt、原名/作者/译者/丛书条）、至少一个与主题相关的主视觉（CeTZ 克制抽象图形、书内图紧边界高分辨率裁切、或 Wikimedia PD/CC0 图版），底部出版信息；文字不出安全边距、不重叠裁切、深底浅字对比足够。批量交付前做 5 列 contact sheet（45dpi）逐格看，丑的继续改，不能只抽查单本。例：CeTZ 手绘生物形态被指“不真实、变形”时，改用高分辨率公有领域实景图。

- **PDF 位图提取必须处理 SMask**：批量提取 PDF 位图时若忽略软掩码，成品会变成黑底图。提取图时必须把 base image 与 `smask` 合成后再铺白底；若图角/背景全黑，必须与原书对应页渲染对比，确认不是透明背景丢失。修图后逐页渲染抽查，并确认所有受影响图文件已实际写回（曾出现单文件未覆盖）。封面/插图同类问题按 P0 处理。
- **公式编号必须连续，多行公式必须拆行**：同一 `eqn` 里出现两个等式、或相邻行把同一个公式写成两份 inline，通常意味着原稿被 OCR/翻译重复或漏了 `\` 换行；按编号连续性检查（如 13.11 后直接跳到 13.13 说明 13.12 丢失），每个 `#eqn` 只放一个等式或显式 `\` 分行。渲染页确认公式编号不压公式、不与公式重叠，重复的 inline 公式删掉后只保留编号行间公式。
- **多行公式编号必须垂直居中**：`eqn` 的 grid 必须写 `align(center + horizon, body)` 与 `align(right + horizon, 编号)`；只写 `align(center, body)` / `align(right, 编号)` 会把 `(11.48)` 这类编号顶在多行公式第一行（已见 `eftbrokensymmetry`）。新增/修改 `#let eqn` 后扫描全部 `template.typ`，并对含 `\` 换行的公式页渲染确认编号位于整块公式的垂直中心；本仓库曾一次查出 26 本模板同问题。
- **公式溢出机械扫描（强制）**：编译成功不等于无溢出。运行 `python -X utf8 pipeline_typst/tools/typst_qa.py --overflow`（或对单本 PDF 用 PyMuPDF `page.get_text("words")` 扫描）：任何词框越出物理页（`x0 < -0.5` / `x1 > width+0.5` / `y0 < -0.5` / `y1 > height+0.5`）必判为 P0 裁切；相对全书正文左右边界中位数再向内缩 12pt 仍越界的，也按公式/表格溢出检查。长等式链用 `\` 换行与 `&=` 对齐拆成多行；矩阵/向量方程优先在 `=`、`+` 或左右端断开；不得把公式编号挤出/压到公式上。修改后重新编译并重跑扫描直到 0 clip、无异常 margin。
- **多步公式必须有真正的 Typst `\` 换行（批量必查）**：Typst 数学里连续空格不换行；源码里出现 `... &= ... &= ...` 或 `... = ... = ...` 却没有 `\` 时，整条等式链会被排成一行冲出页面。机械扫描 `#eqn`/`#dmath`/`$...$` 行内多 `=`/`&` 且无 `\` 的情况；每个等号/对齐点前补 ` \` 并改多行对齐，块内用 `&quad` 续行。改后必须重新渲染该页确认编号位置正常、没有新溢出。
- **`op("stack")` 是伪排版**：Typst 没有 `stack(...)` 函数；`op("stack")(a, b, c)` 只会显示字面 `stack(a, b, c)` 并可能被页边裁掉（曾出现 `ack(gives,...)`）。表格数据用 `grid`/`table`，图上标签用 CeTZ 重绘或分行 `par`；全书扫描 PDF 文本 `stack(` 与源码 `op("stack")`，除非是确需的算子名。
- **图注编号只加一次**：`#fig`/`#figc` helper 已经在 caption 前输出 `图 #num`，caption 正文若又写 `图 2.1` 会变成“图 2.1 图 2.1”。批量修正用正则去掉 caption 开头的 `图 N.N`，并扫描 PDF 文本 `图 \d+\.\d+ 图 \d+`、源码 `#fig.*\[图\s*\d`；改后抽查图注页。
- **CeTZ 几何图必须真正满足几何关系**：投影点、切点、交点等必须由射线/平面方程计算（如 `t = (hx - c.x) / (x.x - c.x)`），不能手填一个看似接近的坐标；像平面多边形顶点必须按凸多边形顺序连接，不能自交；光轴要穿过像平面中心。例：曾把 C(x) 画在像平面外、把像平面画成蝴蝶结且光轴与平面不相交。改图后渲染 PNG 与原图并排看，并检查所有点确实落在线上/面上。
- **图框与标签碰撞检查**：CeTZ 图中框内文字宽度必须小于框宽，长标签换行或加大 `canvas(length: ...)` 单位/框宽；标签不得压在箭头、反馈线、虚线框、坐标轴或其他标签上。图中原书本来没有的标签/说明不要自行添加；能级图不能画成抛物线，竖向流程不能画成横向三框，半球面不能画成平面。
- **Markdown 残留扫描**：段首字面量 `>`（引用块）、`**`、`__`、`#`、`- `、反引号等必须在交付前清除。交付前对源文件和 PDF 文本同时扫描。
- **重复公式/编号检查**：同一公式或同一编号（连续出现两次）必须去重；扫描所有 `(x.y)` 编号出现次数。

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
  - **禁止保留 LaTeX 上下标花括号**：Typst math 的分组用圆括号，`x^{n-1}` / `10^{-23}` / `a_{i,j}` 会把 `{...}` 当字面花括号渲染成 `x{n-1}`、`10{-23}`；必须写 `x^(n-1)`、`10^(-23)`、`a_(i,j)`。全书扫描源码 `$...$` 内 `(\^|_)\{`，并扫描成品 PDF 的 `{`/`}` 残字（集合/代码块除外）。例：曾大量出现 `x{n-1}`、`ae{bx}`。
  - **Markdown 下划线斜体/脚标残留**：Typst markup 的斜体是真正 `_text_`，但转义后的 `\_Species\_` 会显示字面下划线；Markdown 残留 `\_Sarcocystis\_` 应改为 `_Sarcocystis_` 或 `#emph("Sarcocystis")`，不要留在 PDF 中。反向也要防误伤：URL（`ZHU\_Training\_Page`）、代码标识（`IW01\_selected`）、表格头、`X\_i` 这类脚标记号中的 `\_` 不是斜体，不能成对套成斜体；机械替换只处理边界清楚、内容为英文词/学名的成对 `\_...\_`，跳过 `$...$`、raw、URL，改后必须重编译并抽查。例：曾大量 `_Sarcocystis_` 下划线泄露。
   - **符号表/普通文本里的数学记号不能裸写**：`y_c`、`y_class`、`y_k^p`、`α_k`、`δ_eff` 在 Typst 普通文本/字符串表格里会原样显示 `_`/`^`；符号表的每个含上下标符号都应以 math 渲染（如 `$y_(c)$`、`$y_("class")$`、`$y_(k)^(p)$`、`$α_(k)$`），多字母下标用引号或圆括号包裹。例：符号表曾出现成列 `y_class`、`Z_i`、`α_k`。
  - **脚注样式必须用 `footnote.entry`**：`show footnote: set text(...)` 会同时作用于正文脚注标号和页底脚注，导致标号变成普通小字、在行末被挤到下一行单独成行；应写 `show footnote.entry: set text(...)` / `set par(...)`，只改页底条目，正文标号保持 Typst 默认上标。全书检查 `show footnote:`（无 `.entry`）并重编译。
  - **`dot n` 不是 n 上方加点，而是 `⋅ n`！** Typst math 中 `dot` 是点乘符号；要表示 ṅ 必须写 `dot(n)`，带下标写 `dot(n)_(q,z)`（`dot(n_(q,z))` 会把点加在整个下标组上方）。同理实物量导数 `dot V` → `dot(V)`、`dot m` → `dot(m)`。误用会让分式 `/ dot n_(q,c,0)` 只把 `/ dot` 当分母、其余 `n` 掉到基线上，公式严重错位。全书 grep `dot ` 逐处判断：乘号点保留 `dot`，物理量上方点改 `dot(...)`；改后渲染公式密集页核对。
  - **`#eqn` 模板必须强制行间公式（display style）**：`#let eqn(num, body) = block(...)[#grid(..., math.equation(block: true, body), ...)]`。若直接放传入的 `$...$` 行内方程，Typst 用 inline fraction 排版，分式上下高度被压缩，相邻两式（如式 2.21/2.22）会相互重叠、分子分母与 = 挤在一起；写了空行/加 `above`/`below` 都救不了。验证方法：编译两行连续分式公式页，渲染 PNG 确认行间有清晰间距、分式上下不接触；全书公式页随机抽查。
  - **CeTZ 图必须真正按目标宽度缩放**：`block(box(width: 88%, canvas(...)))` 不会拉伸 canvas 的自然坐标尺寸，图会缩成 5–7cm 小块、文字不可读；要用 `layout(size => { let natural = measure(body); let factor = calc.min(1.5, size.width * width / natural.width) * 100%; scale(x: factor, y: factor, reflow: true, body) })` 并限制放大上限（建议 1.5），避免饼图被放大成整页。改后必须渲染抽查流程图/饼图/柱状图。
  - **CeTZ 0.5.x `draw.content` 样式参数会失效**：`content` 的布局样式只读取 `padding / frame / fill / stroke / auto-scale / wrap`；**顶层传 `size:`、`weight:`、`style:` 会被忽略，传 `fill:`/`stroke:`/`radius:` 但没传 `frame:` 时也不会作用于文字或框**（默认 `frame: none`，`radius` 根本不被 content 支持）。表现是文字全用默认字号/黑色、标签白底缺失、节点框消失。正确写法：文字样式写进嵌套 `text(size: ..., fill: ..., body)`，或统一包 `content(a, b, fill: ..., ..rest) = draw.content(a, b, wrap: it => text(fill: fill, it), ..rest)`；需要底色/边框时显式加 `frame: "rect"`（或 `"circle"`），圆角框用 `draw.rect(..., radius: ...)` 另画再叠文字。全书扫描 `draw.content(...)` / `content(...)` 的顶层 `size|weight|style|fill|stroke|radius`，修后重编译抽查对应图页。
  - **行内公式密集的书要放大 `leading` 并给列表加 `row-gutter`**：正文 `leading: 0.85em` 遇行内分式/根式会让上下行字符相撞（公式密集页常见），该页正文需 `leading ≈ 1.32em`、`spacing ≈ 0.9em`，列表用 `row-gutter`；`0.85em` 不是所有数学书的铁律，须渲染公式密集页检查。裁原书位图时还要按源 PDF 文字 bbox 排除页眉（如页眉底部 42.8pt、图题顶部 49pt），否则会把页眉一起裁进图里。
  - **宽表不要硬塞进竖版窄列**：12+ 列的表用 6.9pt 塞 A4 竖版会出现每列每行一两个字；把表转置（行=分析物，列=储存时间/容器/样品量/仪器等属性）、或使用横版/拆表，并把“来源和示例/缩写”等长注从表头单元格移到表下方正文注；合并空标签列/避免 phantom 列。
  - **空的引用块/列表项会留下空条**：`#quote-block[\n\n]` 渲染成空灰框/竖条，`- ` 或 `+ ` 单独成行产生空圆点；全书扫描 `#quote-block\[\s*\]`、`^[-+]\s*$` 并补齐原文引文或删除空项；引文必须回查 raw/book.txt，不得留空。
  - **代码/算法清单必须是真正的 Typst 代码块，不能嵌原书截图**：PDF 抽取常把代码清单存成无编号字母图（`Figi_HTML.png`/`Figj_HTML.png`/`Fig[a-z]`），直接 `#fig` 会显示成位图，代码不可选中、字号/行宽不一致（曾整章代码清单全部截图化）；应逐条转写为 `#codeblock("python", ...)` 或 `raw(block: true, lang: ...)`，算法用 Typst 文本+数学框并设 `breakable: false`；转写后复扫 `figures/*Fig[a-z]*` 中是否仍有代码图、代码页是否右溢出/跨页。
  - **Markdown 脚注 `^[n]` 与节标题层级**：`^[85]` 在 Typst 里显示字面 `^[85]`，应与文末 `#notes((...))` 对应改为 `#super[85]`；章标题由 `#ch-title` 负责时，章内编号节一律 `==`/`#sec`，不要用一级 `=` 把节标题渲染成居中章题。
- **TeX 残留硬门禁**：任何一本书 PDF 文本不得出现 `\[A-Za-z]+` 命令（`\frac,\text,\ref,\emph,\mathrm,\begin,\end,\SA,\ell,\dots,\hat,\in,\times`…）、`$$`、`\begin{...}`、TikZ/tabbing/forest/xlisti 代码。代码块里合法的 `\n`,`\t`,`\r`，Lean 输入示例 `\fo`，和集合差 `\` 除外。
- **行内公式必须紧贴 `$...$`（自动转写必查）**：Typst 中 `$ x $`（内侧带空格）是**行间公式**，会被排成独立居中公式行、把句子和标点拆成孤行。用 LaTeX/Markdown 批量转写时若把行内公式写成 `$ ... $`，整本书所有行内公式都会脱离正文（曾整本书行内公式全部脱离正文）。规则：正文行内一律写 `$x$`；只有 `#eqn`/`#eqbody`/`#eqmulti` 等 display 环境保留块公式。转换后抽看 2–3 个公式密集页，确认句子连续、标点不单独成行；机械扫描非 display 行中的 `$ `…` $` 应为 0。
- **正文引用 vs 图表实体的完整性普查**：用脚本比较每章 `表\s*(\d+\.\d+)` 引用集合与 `#tabcap[表\s*(\d+\.\d+)` 标题集合、`图\s*(\d+\.\d+)` 引用集合与 `#figimg("id"`/`#figc("id"` 集合，差集就是缺失的表格/图（multiphaseprocesses 曾缺 18 张表、5 张图）。缺失表必须回原书 PDF 渲染页读取后补 Typst 表；缺失图要重绘并补 `figures.typ` meta，否则编译报 `dictionary does not contain key`。补表后要检查“孤表页”：若表被挤到下一页而下一节是一级标题（模板强制分页），会出现整页空白；把表/说明移到前一页有空位之处或调整前后顺序，渲染确认无空白页。
- **标记文本换行是单个 `\`，不是 `\\`**：Typst 标记中 `\\` 渲染为字面反斜杠并**不换行**；`A\` + 换行才是真正换行。Python/LaTeX 转写脚本若用 `\\` 写行尾，PDF 会满页出现 `\` 前缀且行文连成一片（严重时整页成片出现）。规则：标记文本行尾用单个 `\`，改完 PDF 文本扫描孤立 `\` 必须为 0；代码块/raw 内不受影响。注意 `typst` 实测：`A\\ B` → `A\ B`，`C\`+NL → `C\nD`。
- **自动转写禁止遗留占位符与脏公式截图（自动转写必查）**：`(代码)`、`(公式)`、`(接上文)`、`(按原文公式实现)` 等占位会原样进入成品；代码块必须从原文提取数据回填。PDF 裁出的 `*_eq*.png` 必须紧贴公式边界；若带入英文 lead-in/lead-out、半截公式、编号或正文（英文残句如 `which can be solved...`、`where c_i...`），改用 Typst 数学重排，不要把残图嵌进去。交付前扫描 PDF/源码：`\(代码\)|\(公式\)|\(接上文\)|按原文公式`、公式图内英文、可疑 `…` 截断段。
- **LaTeX 转义/重音残留要分类清理**：正文成对的 `\_...\_` 会显示字面下划线，应改真正的 `_..._`（跳过 math/raw/URL/代码标识）；`Schr"{o}dinger`、`Verschr"{a}nkung` 这类 LaTeX 重音残留要转 Unicode；扫描 PDF `\_`、`"{`、孤立 `\`。另：自动生成段落若以 `…` 截断或夹带 `#h(0pt, weak: true)` 等排版补丁，要回查原文补全/清理后再交付。

### 2.7 专业包选用（先查包，再手写；不重复造轮子）

- **化学式/反应式**：`typsium`（`#import "@preview/typsium:0.3.2": *`，`#ce("[Cu(H2O)4]^(2+) + 4NH3 -> ...")`）支持可逆箭头、条件、氧化态、同位素、聚集态，适合成组反应式；轻量分子式可用 `chemformula`（`ch("CO2")`）；有机骨架用 `alchemist`；原子/电子层用 `atomic` / `typsium-atomic`。已有书若已统一用 `chemformula` 且编译无误，不必仅为迁移而重排；新增反应式优先 `typsium`。
- **物理/工程数学**：`physica`（梯度、旋度、张量、偏导、Dirac 括号、hbar、向量场）；`unify` / `zero`（SI 单位与科学计数）；`equate`（公式编号、对齐、引用辅助）；教学力学/电路用 `typed-physics`。
- **图/数据图**：`cetz` + `cetz-plot`；节点箭头图/流程图/交换图用 `fletcher`；科学数据图用 `lilaq`；轻量函数图 `simple-plot`；量子线路 `quill`；时序/甘特图 `chronos` / `timeliney` / `herodot`；电路 `zap` / `circuiteria`；几何 `ctz-euclide` / `geomtools`。
- **表格/代码/框注**：`keisen`、`akatable`、`tablem`；代码 `codly` / `zebraw`；终端会话 `conch`；提示框 `showybox` / `gentle-clues`；边注/页眉 `marginalia` / `hydra`；审稿修订 `revisio`；算法 `algorithmic` / `lovelace`。
- **参考文献/术语/多语言**：`gb7714-bilingual`、`glossarium`、`abbrev`、`citesugar`、`hy-dro-gen`、`auto-bidi`；长文档模板 `ilm`、`chengsi`；幻灯片 `touying` / `polylux` / `diatypst`；Markdown 渲染 `cmarker`；LaTeX 数学 `mitex`；字符串/扫描质感 `oxifmt` / `lookscanned` / `grayness`；论文模板可用 `charged-ieee`、`bloated-neurips`、`cupst` 等，中文模板见 awesome-typst-cn。
- **原则**：新书/新图表优先查 Universe 包并记录版本；不要为了用包而破坏已有稳定宏。包与手写方案二选一，避免同书混用多套同类包。

### 2.8 近期排版教训（通用）

- **CeTZ `canvas(length:)` 是单位长度，不是画布总宽**：坐标范围 ±4 的图若写 `length: 8.2cm`，实际宽约 65cm，几何会撑满整页而文字仍为 11pt，表现为巨大线框+散落标签。应按 `总宽 / 坐标跨度` 取单位长度（±4 → 约 1cm；±5.1 → 约 1.1cm），改完逐页渲染确认。
- **折线近似曲线必须足够密**：DNA 双螺旋、正弦曲线、山形/趋势线等若只取 10–70 个采样点会出现明显折角；封面色带/曲线至少 120–240 点，或直接用 `bezier` / `cetz-plot` / `lilaq`。共享封面 kit 一改要同步各书本地副本并重编译受影响封面。
- **行内公式换行**：Typst 允许在关系符/二元运算符后断行，容易出现行尾孤零零的 `≠`、`⇒`、`∈`。可对行内公式加 `#show math.equation.where(block: false): it => box(it)`；数学极密的书配合 `justify: false` 或局部 `box`，避免整行被长公式拉出大空隙；改后重编译并抽查该页。
- **CeTZ `text()` 里写 `\n` 不会换行**：会原样显示字母 `n`；用 `#linebreak()` 或真实换行（行尾单个 `\`）。
- **裁图必须核对完整边界与方向**：从原 PDF 裁图时同时检查四边和旋转方向；裁前先看整页图，确认所有面板、虚线框、公式和注释都在内，再写回成品并渲染对应页验收。
- **位图清晰度必须量化检查**：插图像素宽 < 400 或按页面显示宽度折算低于约 120 dpi 时，放大后必然糊；`pymupdf` 提取的图还要检查是否只裁到一小条（宽高比异常、公式被截断）。低清图优先从原 PDF 高 dpi 重裁或直接用 CeTZ/Typst 矢量重绘；重绘必须保留原图语义与全部标签，不要只留几个符号。

### 2.6 排版/OCR 残留与随机视觉抽查

**验收流程**：以随机抽页视觉判断为主，脚本扫描为辅。每本书用固定种子随机抽 ≥6 页，拼 2×3 contact sheet 目检；可疑页 130–160dpi 单看。程序统计只做线索，误报常见（表格数字当标题、代码 `_{}`、语言学 `??`、带页眉整页图、文本层 `m()−3` 但视觉正常）。发现一类问题后普查全书+全库（源码正则+PDF 文本扫描），分 3 个 subagent 按书单并行；修后重编译→`clip=0`→渲染修复页复看→`book_meta.py sync --project <book> --all`；全库 `scan_page_overflow.py` 须 188/188 零 clip。

**高频问题与修法**：
- OCR/提取残留：`\_`、`\^`、`\*`、`\#link`、`\#linebreak`、`\#sub`、`\#super`、`"chevron".l`、`chevron.l`、`"编号"`、`\N`、`#linebreak()` 原样显示。扫描 `chevron\.|\\#(sub|super|link|linebreak)|#(?:sub|super)\[|#link\(|"编号"|\\#|\\_`，去多余 `\`/引号；跳过代码、URL、R 字符串、Lean 规则、语言学 `??`。
- 伪 cases：`#eqn(..., $ { ... \ ... $)` 左花括号只盖第一行；改 `cases(delim: "{", ...)`/`mat(delim: "{", ...)`，对齐 `&=`；扫描 `rg '#eq(?:n)?\("[^"]*",\s*\$\s*\{'` 清零。
- 幽灵/重复公式：清 `#eqn(none)[$ () $]`、`$ q(x) $`、`#eqn("")`、无编号式+编号式重复；模板空编号需条件省略 `()`/`（）`。
- 空标题/空节：删净 TODO 后的裸标题（无正文且无有效子节）删除并让编号连续、更新 TOC；保留含例框/习题/图表的节；解析标题时排除 display math `= ...` 行。
- 标题孤悬页底：模板加 `show heading: set block(sticky: true)`；重点查 `参考文献`/小节标题页底孤立。
- 符号/术语误译：`op("xrightarrow")(d)` → `->^d`；`非奇异常值矩阵`→`非奇异常数矩阵`；`"编号"`→`N`/`r_n`；`"sum"`/`"int"`→`sum`/`integral`；`nominal`→`名义`；`\,` 当逗号造成 `,,` 修复。
- 图为空/字面量：例框只剩链接、`\N` 换行、表格 `\#linebreak()` 生空盒；补说明、`breakable: false` 防拆标题与正文；CeTZ 标签用 `$...$` content。
- 表格/算法：`breakable: false` 防算法标题与正文分页；宽表考虑转置/横版/拆表；只保留真实括号，勿误删空编号。
- **高瘦图只设宽度必裁切**：`image(src, width: NN%)` / `#fig(..., image(...))` 绕过高度上限，竖长图会超出页面、裁掉图题，或把标题推成几乎空白页。模板统一用 `layout(size => measure(...))` 的 `fitimg` 等比限高（如 `maxh: 76%`）；扫描 PDF `get_image_info()` bbox 越出页面 + 仅标题/页眉的空白页，修后逐页渲染确认图题完整。
- **占位图注**：fallback `图 N：原书插图/原书附图` 不算完成；从原文/上下文/图内容写准确中文图注；扫描 PDF `原书插图|原书附图|原书示意图`，保留自然来源说明，不留 bare fallback。
- **分页孤行/孤条**：TOC 末页只剩一行、章题末行只剩一个字、参考文献只剩单条在空白页、附录前仅页码无正文，均按版面缺陷处理：收紧 TOC 行距/字号、标题加平衡换行、调整 refs 间距/分页、去掉多余 `#pagebreak()`；保留真正的章节分隔空白。
- **跨引用落地**：`附录 A` 等交叉引用必须确认目标 appendix 标题真的带 `附录 A` 标签且存在；缺标签则补标题，编号延续异常（附录节号变成正文序号）用计数器/编号规则修正。
- **OCR 压扁公式**：PDF 提取常见 `ffiffi`、`Z 1 f H f`、`j j2df...`、散落 `( )` 等“伪公式”。从上下文/原书重排为 Typst math；全书扫描可疑片段并目检公式页，不能只修被截图的那一页。
- **伪代码/代码块**：重复行、LaTeX 式 `_{...}`/`^{...}` 伪宏若在代码块内影响阅读，统一为真实 Typst math 或清晰纯文本伪代码；真实语言代码中的 `_{}`/`^{}` 保留。
- **悬浮/越界要目检**：`x0/x1` 未出物理页不代表没问题；检查是否越出正文列、图内英文标签、公式与编号相碰，按正文列中位数判断并重排/居中/拆行。
- **翻译残留英文**：中文正文里的英文残词/短语（如 `nicely teaming up`、`simply`、`see fig.`、英文节标题或习题标题）按上下文译成中文，数学符号、代码标识与缩写保留；全书扫描 PDF 中的英文词串并目检。
- **图内英文标签**：能干净叠加/重绘的图（流程图、几何图）加中文标签或中文图注，保留原线稿/栅格内容且不遮挡；复杂数据图/照片/代码截图可保留原图并在中文图注说明，必要时记录剩余项。
- 清理：保留 `work/scratch/typography_audit.*`、`layout_audit2.*`；`out/` 只留与 `books.json` 一致 PDF；新规则补进本节。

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
   - 无数学花括号残留：扫描 PDF/源码中 `x^{`、`_{` 产生的 `{n-1}`/`{e}` 字面花括号；无 `\_Sarcocystis\_` 式字面下划线；符号表无裸 `y_c`/`y_k^p`；
   - 无自动转写占位符 `(代码)`/`(公式)`/`(接上文)`/`(按原文公式实现)`；无孤立 `\`（`\\` 误作换行）；无正文 LaTeX 重音 `"{`；无 `$ ... $` 行内公式造成的整行孤立公式/孤标点；公式裁剪图内无英文残句或半截公式；段落不以 `…` 截断；
   - 脚注标号行内上标正常（不单独成行）；CeTZ 图宽度/字号可读；宽表无逐字折行、表注不在窄单元格里；无空 `#quote-block[]`/空 `-`/`+` 列表项；代码/算法页为 Typst 文本（非截图），无 `^[数字]` 字面脚注，章内节标题层级正确；
   - 图题/表题中文、编号连续无重号；无 `Figure N:` 英文默认题注。
3. 结构统计：页数、`len(get_toc())`，一级书签覆盖全部章/附录/参考文献；对照原书章/图/表/公式数量（缺号给出说明）。
 4. **实际渲染并查看≥8 类代表页**（用 pymupdf 导出 PNG，再用图像查看工具逐张看，不是只看文字提取）：
   - 封面 p1；目录（检查条目单行、页码对齐）；正文跨页（2em 缩进、行距、段距）；行间公式页（括号/分式/编号）；公式密集的正文页（行内公式不得脱离句子/独占行）；图页（每个 CeTZ/重绘页）；长图注页；表页；参考文献页；序言/致谢署名与单位块；代码清单页。
   - 额外：随机抽中段 2–3 页 + 已知修复过的页面。
   - 检查：行距是否翻倍、段落缩进、文字/图/表是否越界/裁切/重叠、标题间距、图注是否逐行居中、英文残留、公式括号。
5. 子 agent 最终报告必须包含：**实际查看过的页码与发现**、编译结果、TeX/占位扫描结果、结构统计、已知局限。禁止只写“compile 0 errors / 已校验”。

## 5. 常见返工案例（速查）

| 现象 | 根因 | 修法 |
|---|---|---|
| CeTZ 文字全变默认字号/黑色、标签白底或节点框消失 | `draw.content` 顶层 `size/fill/stroke/radius` 无效；默认 `frame: none`，不读 `radius` | 文字套 `text(...)` 或 `wrap`；需要框显式加 `frame: "rect"`，圆角另画 `rect` |
| 行内分式上下行相撞、列表项挤在一起 | 数学书仍用 `leading: 0.85em`，列表无 `row-gutter` | 数学密集正文临时用 `leading: 1.3–1.35em`；列表加 `row-gutter`；渲染对应页复核 |
| 裁图带入页眉页脚/英文图注 | 按固定边距裁图，未按源 PDF 文字 bbox 排除 | 用源页 bbox 精确定位图区域，渲染 PNG 逐边检查 |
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
| 连续分式公式重叠、分母掉到基线上 | `#eqn` 直接放 `$...$` 行内公式；或 `dot n` 被解析为乘号点 | 模板用 `math.equation(block: true, body)`；物理量加点写 `dot(n)_i` |
| 引用有“表 X”“图 X”但成品查无此表/图 | 抽译/排版缺实体 | 脚本比对引用与 caption；回原书渲染页补表/重绘并补 figmeta |
| 整页仅一张表、其余空白 | 表被挤到新页 + 下一级标题强制分页 | 把表/说明移入前一页空位，或合并到相邻段落前后 |
| `⟨v⟩/220` 而非 `⟨v/220⟩` | `chevron.l v chevron.r/(...)` | `chevron.l frac(v, 220 ...) chevron.r` |
| 行距正常但符号重叠 | `#h(-1em)` | `#h(-0.17em)` |
| `H 2 O` 间距怪 | `"H" ""_(2) "O"` | `"H"_2"O"` |
| 某章 2–4 句摘要 | 配额耗尽/长文被压缩 | 回原文逐段补全并审计字数比例 |
| 图/公式缺碎片 | 提取/assemble 丢 pure-math block | 合并子片段并发 emitted formula，检查计数 |
| 图被泛化成两条线/单面板，丢点/阴影/箭头 | 复用 `plot2`/`indiffplot` 通用占位图 | 逐图对照原书重绘，保留全部面板/点/曲线/阴影/标注 |
| 图中标签越界/重叠/被裁 | 硬编码坐标未留边距或公式标签粘连 | 留 pad、换行/拆分标签并渲染原页对照 |
| PDF 里 `\ref`/`\emph`/TikZ | 直译 ConTeXt/LaTeX | 转 Typst/CeTZ，扫描 `\[A-Za-z]+` |
 | 目录页码与正文不一致 | 未重置 page counter | `#set page(numbering:"1"); counter(page).update(1)` |
 | 公式出现 `x{n-1}`、`ae{bx}` 字面花括号 | 把 LaTeX `^{...}`/`_{...}` 直接搬进 Typst math | 改 `x^(n-1)`/`a_(i,j)`，扫描 `(\^|_)\{` 与 PDF `{`/`}` |
 | 正文成片 `_Sarcocystis_` 字面下划线 | Markdown 斜体未转 Typst，`\_` 转义反而显示下划线 | 改 `_Sarcocystis_` 或 `#emph("...")`；跳过 URL/代码/脚标记号防误伤 |
 | 符号表 `y_class`、`Z_i`、`α_k` 裸上下标 | 符号被当普通字符串输出 | 符号列全部改 Typst math（`$y_("class")$`、`$Z_(i)$`、`$α_(k)$`） |
 | 脚注标号单独占一行、落在段首 | `show footnote:` 连带改正文标号与段落 | 改 `show footnote.entry:`，只样式化页底条目 |
 | CeTZ 图缩成一小块/文字 4pt | `box(width: 88%)` 不缩放 canvas 自然尺寸 | `layout` + `measure` + `scale`，上限 1.5 倍；画后实看 |
 | 宽表每列每行只容 2–3 字、表注竖排 | 竖版硬塞 12+ 列/把长注放表头 | 转置/横版/拆表；表注移表下；合并空标签列 |
 | 空灰框引用条、空圆点/编号项 | 留下空 `#quote-block[]` 或 `- `/`+ ` 空列表行 | 回查 raw 原文补齐引文；删空列表项并复扫 |
 | 代码显示成原书截图 | 把 `Fig[a-z]_HTML.png` 当普通图嵌入 | 转写 `#codeblock("python",...)`/算法框；扫描剩余代码图=0 |
 | 正文出现 `^[85]`、节标题居中变大 | Markdown 脚注/标题层级未转 Typst | `^[n]`→`#super[n]`；章内节用 `==`，章题用 `#ch-title` |
 | 整页公式单独居中、句读成孤行 | 行内公式写成带空格的 `$ ... $`（Typst 当行间公式） | 正文行内改紧贴 `$...$`，仅 display 环境留块公式；抽看公式密集页 |
 | 整段/整页出现 `\` 前缀且不分行 | 标记行尾写了 `\\`（渲染字面反斜杠） | 标记文本行尾改单个 `\`；PDF 扫描孤立 `\`=0 |
 | PDF 直接显示 `(代码)`、`(公式)`、`(接上文)` | 自动转写占位未回填 | 从 raw 恢复代码块、重排公式/接续正文；全 PDF 扫描占位符=0 |
 | 公式图里有英文句子/半截公式 | 裁图 bbox 带入正文/裁断 | 改用 Typst math 重排或紧贴公式重裁；对照原页 |
 | 正文满屏 `\_Bell 基\_`、`Schr"{o}dinger` | LaTeX 转义/重音未转换 | 成对 `\_`→`_`（跳过 math/raw/URL）；重音转 Unicode；扫 PDF `\_`、`"{` |
 | 代码块缺失只剩占位，或公式残留英文 `which can be solved` | 自动生成器/overlay 丢块或半翻译 | 回查 extracted/raw 重建；扫描英文残句并补译 |
 | 公式链整条冲出左右页边 | 多步公式只有空格/`&=`，缺 Typst 真换行 `\` | 每个对齐点前加 `\` 拆行；重跑 `--overflow` |
 | 页面出现字面 `stack(...)` 或被裁成 `ack(...)` | 把表格/图标签写成 `op("stack")(...)` | 改 `grid/table` 或 CeTZ/分行文本，扫 `stack(`=0 |
 | 图注“图 2.1 图 2.1”重复编号 | helper 与 caption 都写编号 | 去掉 caption 开头 `图 N.N`；扫 `图 \d+\.\d+ 图`=0 |
 | 投影图点不在平面/射线上、平面多边形自交 | 手填示意坐标而非几何交点 | 用公式算交点/`t`，按凸序连多边形，渲染复核 |
| 符号表数学符号比单位小、下标挤成团 | 8.5pt 正文继承给 Computer Modern 数学字体 | `symtable` 内 `show math.equation: set text(size: 9.5pt)`，符号列加宽到 1.65fr |
| 表头多层分组错位（如“初始比 1/3”只占一个数据列） | grid 表头列数/跨列与数据列不一致 | 按原表核对：首列留空、每组按实际列数拆出子表头，编译后对照原页 |
| 短表被拆到下一页、表题与表体分居两页 | 表未设不可断块 | 表题 + 表体一起 `block(breakable: false)`；多张表按节顺序重排，避免整页空白 |
| 索引页码 400+ 与本书实际 280 页不符 | 索引沿用原书页码 | 索引页首注明“索引页码为原书页码”；若可重建则映射到译本页码 |
| 图裁掉右侧英文说明后仍偏左、只占半宽 | 只裁了高度，canvas 宽度 W 未改 | 同时裁宽度并改 `W`、`u`、背景矩形与 `figmeta`，或调大图宽 |
| 行间公式加 `block:true` 后页面底部越界 | 只改公式未查块间距与页尾 | 公式上下间距 0.9em；脚本扫每页文本块 `y1 > 页高-50` 与 `x1/x2` 越界 |

## 6. 子 agent 任务模板（复制使用）

> 你负责把《原书名》(作者, 年份, 许可, 页数/章数, 图/表/公式数) 译成中文 Typst 书，源码放 `pipeline_typst/<book>/`，原始资料/临时文件只放 `work/typst/<book>/`，成品 `out/<中文书名>（坟头草译）.pdf`。先读 `~/.agents/skills/typst/SKILL.md` 与 `~/.agents/skills/typst-book-zh/SKILL.md`（或仓库 `skills/typst-book-zh/SKILL.md`）。遵守其中统一版式契约、TeX 零残留、完整性审计与 8 类页视觉抽查；关键示意图用 CeTZ 重绘并 PNG 对照原图。**交付前必须完成元信息自动化**：确保 `pipeline_typst/<book>/meta.json`（书名/原书名/作者/译者/原出版社/年份/ISBN/DOI/简介/关键词）已生成并人工核对明显异常，然后从仓库根目录运行 `python -X utf8 pipeline_typst/tools/book_meta.py sync --project <book> --all`，把 DocInfo+XMP 写入成品 PDF 并刷新 `out/metadata/` 汇总；有错先改 `meta.json` 或 `CURATED_FIXES` 再用 `apply --project <book> --all` 重导出。完成后报告：页数/书签、章节与图表公式统计、扫描结果、**实际查看过的页码与发现**、元信息字段覆盖与残余风险。
