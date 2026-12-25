// 原图：code/ch19_57.png（836×109px）。
// R 代码/控制台截图 → 纯矢量文本重排：等宽字体 DejaVu Sans Mono，逐行按原图位置排版；
// 代码行采用 Typst 内置 R 语法高亮；控制台输出/表格为黑色纯文本，注释续行为灰色。
#set page(width: 300.96pt, height: 46.00pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 8.64pt)
#show raw: set text(size: 8.64pt, font: "DejaVu Sans Mono")
// 单字符步进 5.20pt；左侧统一留白 1.80pt（对应原图 5px）。
#let cw = 5.20pt
#let code(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s, lang: "r"))
#let out(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s))
#let note(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#5e5e5e"), raw(s)))
#let strg(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#20784d"), raw(s)))

#code(1.44, 0, "# Construct a network where edges are standard deviations")
#note(13.68, 25, "across edge weights of networks")
#code(24.84, 0, "edgeMeanJoint <- matrix(0, 6, 6)")
#code(36.72, 1, "edgeSDJoint <- matrix(0, 6, 6)")
