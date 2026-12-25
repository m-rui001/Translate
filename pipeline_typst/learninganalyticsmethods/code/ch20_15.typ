// 原图：code/ch20_15.png（837×54px）。
// R 代码/控制台截图 → 纯矢量文本重排：等宽字体 DejaVu Sans Mono，逐行按原图位置排版；
// 代码行采用 Typst 内置 R 语法高亮；控制台输出/表格为黑色纯文本，注释续行为灰色。
#set page(width: 301.32pt, height: 19.44pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 7.40pt)
#show raw: set text(size: 7.40pt, font: "DejaVu Sans Mono")
// 单字符步进 4.46pt；左侧统一留白 1.80pt（对应原图 5px）。
#let cw = 4.46pt
#let code(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s, lang: "r"))
#let out(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s))
#let note(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#5e5e5e"), raw(s)))
#let strg(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#20784d"), raw(s)))

#out(1.08, 0, "Parallel analysis suggests that the number of factors =  5  and the")
#out(10.80, 41, "number of components =  NA")
