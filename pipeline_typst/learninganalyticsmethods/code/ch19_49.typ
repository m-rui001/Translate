// 原图：code/ch19_49.png（812×186px）。
// R 代码/控制台截图 → 纯矢量文本重排：等宽字体 DejaVu Sans Mono，逐行按原图位置排版；
// 代码行采用 Typst 内置 R 语法高亮；控制台输出/表格为黑色纯文本，注释续行为灰色。
#set page(width: 292.32pt, height: 66.96pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 6.16pt)
#show raw: set text(size: 6.16pt, font: "DejaVu Sans Mono")
// 单字符步进 3.71pt；左侧统一留白 1.80pt（对应原图 5px）。
#let cw = 3.71pt
#let code(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s, lang: "r"))
#let out(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s))
#let note(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#5e5e5e"), raw(s)))
#let strg(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#20784d"), raw(s)))

#out(1.44, 12, "Relatedness Competence   Autonomy    Emotion Motivation        SRL")
#out(11.52, 0, "Relatedness  0.00000000 0.06812689 0.09520436 0.04142711 0.13714460 0.04672616")
#out(21.60, 0, "Competence   0.06812689 0.00000000 0.13478602 0.17130636 0.16045438 0.12581888")
#out(31.32, 0, "Autonomy     0.09520436 0.13478602 0.00000000 0.07667907 0.08758119 0.01228288")
#out(41.40, 0, "Emotion      0.04142711 0.17130636 0.07667907 0.00000000 0.12873747 0.05299023")
#out(51.48, 0, "Motivation   0.13714460 0.16045438 0.08758119 0.12873747 0.00000000 0.03062823")
#out(61.20, 0, "SRL          0.04672616 0.12581888 0.01228288 0.05299023 0.03062823 0.00000000")
