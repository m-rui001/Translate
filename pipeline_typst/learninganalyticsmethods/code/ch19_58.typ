// 原图：code/ch19_58.png（792×263px）。
// R 代码/控制台截图 → 纯矢量文本重排：等宽字体 DejaVu Sans Mono，逐行按原图位置排版；
// 代码行采用 Typst 内置 R 语法高亮；控制台输出/表格为黑色纯文本，注释续行为灰色。
#set page(width: 285.12pt, height: 94.68pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 8.63pt)
#show raw: set text(size: 8.63pt, font: "DejaVu Sans Mono")
// 单字符步进 5.19pt；左侧统一留白 1.80pt（对应原图 5px）。
#let cw = 5.19pt
#let code(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s, lang: "r"))
#let out(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s))
#let note(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#5e5e5e"), raw(s)))
#let strg(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#20784d"), raw(s)))

#code(1.44, 0, "for(i in 1:6){")
#code(13.68, 2, "for(j in 1:6) {")
#code(25.56, 4, "vector <- c(getWmat(finlandNetwork)[i, j], getWmat")
#code(37.44, 28, "(austriaNetwork)[i, j])")
#code(49.68, 4, "edgeMeanJoint[i, j] <- mean(vector)")
#code(61.56, 4, "edgeSDJoint[i, j] <- sd(vector)")
#code(73.44, 2, "}")
#code(85.68, 0, "}")
