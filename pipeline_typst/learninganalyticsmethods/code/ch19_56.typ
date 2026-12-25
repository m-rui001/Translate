// 原图：code/ch19_56.png（605×225px）。
// R 代码/控制台截图 → 纯矢量文本重排：等宽字体 DejaVu Sans Mono，逐行按原图位置排版；
// 代码行采用 Typst 内置 R 语法高亮；控制台输出/表格为黑色纯文本，注释续行为灰色。
#set page(width: 217.80pt, height: 81.00pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 8.66pt)
#show raw: set text(size: 8.66pt, font: "DejaVu Sans Mono")
// 单字符步进 5.21pt；左侧统一留白 1.80pt（对应原图 5px）。
#let cw = 5.21pt
#let code(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s, lang: "r"))
#let out(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s))
#let note(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#5e5e5e"), raw(s)))
#let strg(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#20784d"), raw(s)))

#out(1.44, 15, "strength expectedInfluence")
#out(12.96, 0, "Relatedness 0.006993007       0.006993007")
#out(25.20, 0, "Competence  0.127872128       0.127872128")
#out(37.44, 0, "Autonomy    0.000999001       0.000999001")
#out(49.32, 0, "Emotion     0.009990010       0.000999001")
#out(61.56, 0, "Motivation  0.000999001       0.000999001")
#out(73.08, 0, "SRL         0.132867133       0.000999001")
