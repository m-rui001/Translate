// 原图：code/ch19_54.png（605×225px）。
// R 代码/控制台截图 → 纯矢量文本重排：等宽字体 DejaVu Sans Mono，逐行按原图位置排版；
// 代码行采用 Typst 内置 R 语法高亮；控制台输出/表格为黑色纯文本，注释续行为灰色。
#set page(width: 217.80pt, height: 81.00pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 8.68pt)
#show raw: set text(size: 8.68pt, font: "DejaVu Sans Mono")
// 单字符步进 5.22pt；左侧统一留白 1.80pt（对应原图 5px）。
#let cw = 5.22pt
#let code(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s, lang: "r"))
#let out(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s))
#let note(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#5e5e5e"), raw(s)))
#let strg(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#20784d"), raw(s)))

#out(1.44, 15, "strength expectedInfluence")
#out(12.96, 0, "Relatedness  0.10476808        0.10476808")
#out(24.84, 0, "Competence   0.07001173        0.07001173")
#out(37.44, 0, "Autonomy    -0.22860961       -0.22860961")
#out(48.96, 0, "Emotion      0.12670208        0.21366531")
#out(61.20, 0, "Motivation  -0.20900022       -0.20900022")
#out(73.08, 0, "SRL          0.08803084        0.17499406")
