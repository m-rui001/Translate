// 原图：code/ch19_30.png（805×210px）。
// R 代码/控制台截图 → 纯矢量文本重排：等宽字体 DejaVu Sans Mono，逐行按原图位置排版；
// 代码行采用 Typst 内置 R 语法高亮；控制台输出/表格为黑色纯文本，注释续行为灰色。
#set page(width: 289.80pt, height: 75.60pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 8.62pt)
#show raw: set text(size: 8.62pt, font: "DejaVu Sans Mono")
// 单字符步进 5.19pt；左侧统一留白 1.80pt（对应原图 5px）。
#let cw = 5.19pt
#let code(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s, lang: "r"))
#let out(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s))
#let note(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#5e5e5e"), raw(s)))
#let strg(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#20784d"), raw(s)))

#code(1.44, 0, "plot(allNetwork_cor, title = \"Correlation\", vsize = 18,")
#code(14.04, 16, "edge.labels = TRUE,")
#code(25.20, 5, "cut = 0.10, minimum = 0.05, layout = LX)")
#code(37.44, 0, "plot(allNetwork, title = \"EBICglasso\", vsize = 18,")
#code(50.04, 16, "edge.labels = TRUE,")
#code(61.20, 5, "cut = 0.10, minimum = 0.05, layout = LX)")
#code(73.44, 1, "plot(allNetwork_mgm, title = \"ggmModSelect\", vsize = 18,")
