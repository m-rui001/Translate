// 原图：code/ch19_38.png（880×333px）。
// R 代码/控制台截图 → 纯矢量文本重排：等宽字体 DejaVu Sans Mono，逐行按原图位置排版；
// 代码行采用 Typst 内置 R 语法高亮；控制台输出/表格为黑色纯文本，注释续行为灰色。
#set page(width: 316.80pt, height: 119.88pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 8.68pt)
#show raw: set text(size: 8.68pt, font: "DejaVu Sans Mono")
// 单字符步进 5.23pt；左侧统一留白 1.80pt（对应原图 5px）。
#let cw = 5.23pt
#let code(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s, lang: "r"))
#let out(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s))
#let note(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#5e5e5e"), raw(s)))
#let strg(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#20784d"), raw(s)))

#code(1.44, 5, "layout = LX)                # set the layout")
#code(25.56, 0, "qgraph(finlandNetwork$graph - abs(austriaNetwork$graph),")
#code(38.16, 7, "title = \"Difference\",                  # plot title")
#code(49.68, 7, "theme = allDataPlot$Arguments$theme,")
#code(62.28, 7, "vsize = 19,                       # size of the nodes")
#code(74.16, 7, "edge.labels = TRUE,       # label the edge weights")
#code(85.68, 7, "labels = allDataPlot$Arguments$labels, # node labels")
#code(98.28, 7, "cut = 0.10,                  # saturate edges > .10")
#code(109.44, 7, "layout = LX)                    # set the layout")
