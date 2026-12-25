// 原图：code/ch19_62.png（764×244px）。
// R 代码/控制台截图 → 纯矢量文本重排：等宽字体 DejaVu Sans Mono，逐行按原图位置排版；
// 代码行采用 Typst 内置 R 语法高亮；控制台输出/表格为黑色纯文本，注释续行为灰色。
#set page(width: 275.04pt, height: 87.84pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 8.67pt)
#show raw: set text(size: 8.67pt, font: "DejaVu Sans Mono")
// 单字符步进 5.22pt；左侧统一留白 1.80pt（对应原图 5px）。
#let cw = 5.22pt
#let code(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s, lang: "r"))
#let out(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s))
#let note(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#5e5e5e"), raw(s)))
#let strg(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#20784d"), raw(s)))

#code(1.44, 0, "ComparedGender <- NCT(")
#code(14.04, 2, "maleNetwork, # network 1")
#code(26.28, 2, "femaleNetwork, # network 2")
#code(38.16, 2, "verbose = FALSE,  # hide warnings and progress bar")
#code(50.04, 2, "it = 1000, # number of iterations")
#code(62.28, 2, "abs = T, # test strength or expected influence?")
#code(74.16, 2, "binary.data = FALSE, # set data distribution")
#code(86.04, 2, "test.edges = TRUE, # test edge differences")
