// 原图：code/ch19_35.png（750×242px）。
// R 代码/控制台截图 → 纯矢量文本重排：等宽字体 DejaVu Sans Mono，逐行按原图位置排版；
// 代码行采用 Typst 内置 R 语法高亮；控制台输出/表格为黑色纯文本，注释续行为灰色。
#set page(width: 270.00pt, height: 87.12pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 8.69pt)
#show raw: set text(size: 8.69pt, font: "DejaVu Sans Mono")
// 单字符步进 5.23pt；左侧统一留白 1.80pt（对应原图 5px）。
#let cw = 5.23pt
#let code(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s, lang: "r"))
#let out(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s))
#let note(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#5e5e5e"), raw(s)))
#let strg(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#20784d"), raw(s)))

#code(1.44, 0, "# Compute the predictability")
#code(12.60, 0, "fitFinland <- mgm(")
#code(24.48, 2, "as.matrix(finlandData), # data")
#code(36.72, 2, "c(\"g\" ,\"g\", \"g\", \"g\" ,\"g\" ,\"g\"),")
#code(49.32, 24, "# distribution for each var")
#code(61.20, 2, "verbatim = TRUE, # hide warnings and progress bar")
#code(73.44, 2, "signInfo = FALSE # hide message about signs")
#code(84.60, 2, ")")
