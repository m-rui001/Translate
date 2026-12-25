// 原图：code/ch20_24.png（822×157px）。
// R 代码/控制台截图 → 纯矢量文本重排：等宽字体 DejaVu Sans Mono，逐行按原图位置排版；
// 代码行采用 Typst 内置 R 语法高亮；控制台输出/表格为黑色纯文本，注释续行为灰色。
#set page(width: 295.92pt, height: 56.52pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 6.15pt)
#show raw: set text(size: 6.15pt, font: "DejaVu Sans Mono")
// 单字符步进 3.70pt；左侧统一留白 1.80pt（对应原图 5px）。
#let cw = 3.70pt
#let code(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s, lang: "r"))
#let out(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s))
#let note(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#5e5e5e"), raw(s)))
#let strg(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#20784d"), raw(s)))

#out(1.08, 0, "Results------------------------------------------------------------------------")
#out(20.16, 0, "Chi-Square (142) = 318.8407 with p-value")
#out(30.96, 10, "= 1.332268e-15")
#out(50.76, 0, "CFI = 0.9476614")
