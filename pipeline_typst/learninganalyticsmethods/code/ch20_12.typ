// 原图：code/ch20_12.png（822×103px）。
// R 代码/控制台截图 → 纯矢量文本重排：等宽字体 DejaVu Sans Mono，逐行按原图位置排版；
// 代码行采用 Typst 内置 R 语法高亮；控制台输出/表格为黑色纯文本，注释续行为灰色。
#set page(width: 295.92pt, height: 37.08pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 6.15pt)
#show raw: set text(size: 6.15pt, font: "DejaVu Sans Mono")
// 单字符步进 3.70pt；左侧统一留白 1.80pt（对应原图 5px）。
#let cw = 3.70pt
#let code(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s, lang: "r"))
#let out(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s))
#let note(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#5e5e5e"), raw(s)))
#let strg(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#20784d"), raw(s)))

#out(1.44, 0, "TSC1 TSC2 TSC3 TSC4 TSC5  TE1  TE2  TE3  TE4  TE5  EE1  EE2  EE3  EE4  EE5  DE1")
#out(11.52, 3, "0    0    0    0    0    0    0    0    0    0    0    0    0    0    0    0")
#out(21.24, 1, "DE2  DE3 RPA1 RPA2 RPA3 RPA4 RPA5")
#out(31.32, 3, "0    0    0    0    0    0    0")
