// 原图：code/ch19_37.png（837×309px）。
// R 代码/控制台截图 → 纯矢量文本重排：等宽字体 DejaVu Sans Mono，逐行按原图位置排版；
// 代码行采用 Typst 内置 R 语法高亮；控制台输出/表格为黑色纯文本，注释续行为灰色。
#set page(width: 301.32pt, height: 111.24pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 8.68pt)
#show raw: set text(size: 8.68pt, font: "DejaVu Sans Mono")
// 单字符步进 5.23pt；左侧统一留白 1.80pt（对应原图 5px）。
#let cw = 5.23pt
#let code(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s, lang: "r"))
#let out(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s))
#let note(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#5e5e5e"), raw(s)))
#let strg(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#20784d"), raw(s)))

#code(1.44, 0, "AverageLayout <-  averageLayout")
#code(12.60, 24, "(finlandNetwork, austriaNetwork)")
#code(36.72, 0, "plot(finlandNetwork,             # input network")
#code(49.32, 5, "title = \"Finland\",          # plot title")
#code(61.56, 5, "vsize = 19,                 # size of the nodes")
#code(73.44, 5, "edge.labels = TRUE,         # label the edge weights")
#code(85.32, 5, "cut = 0.10,                 # saturate edges > .10")
#code(97.56, 5, "minimum = 0.05,             # remove edges < .05")
#code(108.72, 6, "pie = predictAll$errors$R2, # put R^2 as pie")
