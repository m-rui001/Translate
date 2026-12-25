// 原图：code/ch20_32.png（844×712px）。
// R 代码/控制台截图 → 纯矢量文本重排：等宽字体 DejaVu Sans Mono，逐行按原图位置排版；
// 代码行采用 Typst 内置 R 语法高亮；控制台输出/表格为黑色纯文本，注释续行为灰色。
#set page(width: 303.84pt, height: 256.32pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 6.32pt)
#show raw: set text(size: 6.32pt, font: "DejaVu Sans Mono")
// 单字符步进 3.81pt；左侧统一留白 1.80pt（对应原图 5px）。
#let cw = 3.81pt
#let code(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s, lang: "r"))
#let out(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s))
#let note(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#5e5e5e"), raw(s)))
#let strg(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#20784d"), raw(s)))

#out(1.44, 0, "Results------------------------------------------------------------------------")
#out(20.88, 0, "Chi-Square (142) = 339.7732 with p-value")
#out(31.32, 10, "= 0")
#out(51.12, 0, "CFI = 0.9429698")
#out(70.92, 0, "RMSEA = 0.05639005; lower bound = 0.04898985;")
#out(81.00, 6, "upper bound = 0.06383685")
#out(100.80, 0, "SRMR = 0.04161716")
#out(121.32, 0, "Interpretations---------------------------------------------------------------")
#out(140.76, 0, "The hypothesis of perfect fit *is* rejected according to the Chi-")
#out(150.84, 10, "Square test statistics because the p-value is smaller than 0.05")
#out(170.64, 0, "The hypothesis of approximate model fit *is not* rejected according")
#out(180.72, 10, "to the CFI because the value is larger than 0.9.")
#out(200.52, 0, "The hypothesis of approximate model fit *is* rejected according")
#out(210.60, 9, "to the RMSEA because the point estimate is larger or equal to")
#out(220.32, 9, "0.05.")
#out(240.48, 0, "The hypothesis of approximate model fit *is not* rejected according")
#out(250.20, 9, "to the SRMR because the value is smaller than 0.08.")
