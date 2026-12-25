// 原图：code/ch19_65.png（795×344px）。
// R 代码/控制台截图 → 纯矢量文本重排：等宽字体 DejaVu Sans Mono，逐行按原图位置排版；
// 代码行采用 Typst 内置 R 语法高亮；控制台输出/表格为黑色纯文本，注释续行为灰色。
#set page(width: 286.20pt, height: 123.84pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 8.68pt)
#show raw: set text(size: 8.68pt, font: "DejaVu Sans Mono")
// 单字符步进 5.22pt；左侧统一留白 1.80pt（对应原图 5px）。
#let cw = 5.22pt
#let code(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s, lang: "r"))
#let out(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s))
#let note(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#5e5e5e"), raw(s)))
#let strg(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#20784d"), raw(s)))

#code(1.44, 0, "nCores <- parallel::detectCores() - 1")
#code(14.04, 0, "# Non-parametric bootstrap for stability of edges")
#note(26.28, 29, "and of edge differences")
#code(49.32, 0, "allBoot <-  bootnet(")
#code(62.28, 2, "allNetwork,                # network input")
#code(74.16, 2, "default = \"EBICglasso\",    # method")
#code(86.04, 2, "nCores = nCores,           # number of cores for")
#note(98.28, 39, "parallelization")
#code(110.16, 2, "computeCentrality = FALSE, # estimate centrality?")
#code(122.04, 3, "statistics = \"edge\"        # what statistics do we want?")
