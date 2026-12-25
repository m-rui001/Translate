// 原图：code/ch19_51.png（793×358px）。
// R 代码/控制台截图 → 纯矢量文本重排：等宽字体 DejaVu Sans Mono，逐行按原图位置排版；
// 代码行采用 Typst 内置 R 语法高亮；控制台输出/表格为黑色纯文本，注释续行为灰色。
#set page(width: 285.48pt, height: 128.88pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 8.68pt)
#show raw: set text(size: 8.68pt, font: "DejaVu Sans Mono")
// 单字符步进 5.23pt；左侧统一留白 1.80pt（对应原图 5px）。
#let cw = 5.23pt
#let code(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s, lang: "r"))
#let out(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s))
#let note(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#5e5e5e"), raw(s)))
#let strg(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#20784d"), raw(s)))

#out(1.44, 10, "Var1       Var2     p-value Test statistic E")
#out(12.96, 0, "7  Relatedness Competence 0.017982018       0.06812689")
#out(24.84, 0, "13 Relatedness   Autonomy 0.001998002       0.09520436")
#out(37.08, 0, "14  Competence   Autonomy 0.000999001       0.13478602")
#out(48.96, 0, "19 Relatedness    Emotion 0.165834166       0.04142711")
#out(60.84, 0, "20  Competence    Emotion 0.000999001       0.17130636")
#out(73.08, 0, "21    Autonomy    Emotion 0.009990010       0.07667907")
#out(84.96, 0, "25 Relatedness Motivation 0.000999001       0.13714460")
#out(96.84, 0, "26  Competence Motivation 0.000999001       0.16045438")
#out(109.08, 0, "27    Autonomy Motivation 0.003996004       0.08758119")
#out(120.96, 0, "28     Emotion Motivation 0.001998002       0.12873747")
