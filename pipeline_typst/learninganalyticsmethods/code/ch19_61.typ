// 原图：code/ch19_61.png（809×426px）。
// R 代码/控制台截图 → 纯矢量文本重排：等宽字体 DejaVu Sans Mono，逐行按原图位置排版；
// 代码行采用 Typst 内置 R 语法高亮；控制台输出/表格为黑色纯文本，注释续行为灰色。
#set page(width: 291.24pt, height: 153.36pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 8.62pt)
#show raw: set text(size: 8.62pt, font: "DejaVu Sans Mono")
// 单字符步进 5.19pt；左侧统一留白 1.80pt（对应原图 5px）。
#let cw = 5.19pt
#let code(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s, lang: "r"))
#let out(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s))
#let note(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#5e5e5e"), raw(s)))
#let strg(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#20784d"), raw(s)))

#code(1.08, 36, "TRUE,")
#code(12.24, 5, "cut = 0.10, minimum = 0.05, layout = LX)")
#code(36.36, 0, "plot(femaleNetwork, title = \"Female\", vsize = 9,")
#code(48.96, 24, "edge.labels = TRUE,")
#code(60.48, 5, "cut = 0.10, minimum = 0.05, layout = LX)")
#code(84.24, 0, "qgraph(femaleNetwork$graph - maleNetwork$graph, title =")
#code(97.20, 24, "\"Difference\", cut = 0.1,")
#code(108.36, 7, "labels = allDataPlot$Arguments$labels, vsize = 9")
#code(120.96, 33, ",minimum = 0.01,")
#code(133.20, 7, "edge.labels = TRUE, layout = LX, theme =")
#code(144.36, 32, "\"colorblind\")")
