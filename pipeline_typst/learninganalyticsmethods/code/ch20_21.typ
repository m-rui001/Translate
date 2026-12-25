// 原图：code/ch20_21.png（474×309px）。
// R 代码/控制台截图 → 纯矢量文本重排：等宽字体 DejaVu Sans Mono，逐行按原图位置排版；
// 代码行采用 Typst 内置 R 语法高亮；控制台输出/表格为黑色纯文本，注释续行为灰色。
#set page(width: 170.64pt, height: 111.24pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 8.69pt)
#show raw: set text(size: 8.69pt, font: "DejaVu Sans Mono")
// 单字符步进 5.23pt；左侧统一留白 1.80pt（对应原图 5px）。
#let cw = 5.23pt
#let code(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s, lang: "r"))
#let out(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s))
#let note(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#5e5e5e"), raw(s)))
#let strg(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#20784d"), raw(s)))

#code(1.44, 0, "CFA_model <-'")
#strg(13.68, 0, "#  Regressing items on factors")
#strg(25.56, 0, "TSC =~ TSC1 + TSC2 + TSC3 + TSC5")
#strg(37.44, 0, "TE  =~ TE1  + TE2  + TE3  + TE5")
#strg(49.68, 0, "EE  =~ EE1  + EE2  + EE3  + EE4")
#strg(61.56, 0, "DE  =~ DE1  + DE2  + DE3")
#strg(73.44, 0, "RPA =~ RPA1 + RPA2 + RPA3 + RPA4")
#strg(97.56, 0, "# Correlations between factors")
#strg(109.44, 0, "TSC ~~ TE")
