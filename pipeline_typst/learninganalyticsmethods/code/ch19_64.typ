// 原图：code/ch19_64.png（779×492px）。
// R 代码/控制台截图 → 纯矢量文本重排：等宽字体 DejaVu Sans Mono，逐行按原图位置排版；
// 代码行采用 Typst 内置 R 语法高亮；控制台输出/表格为黑色纯文本，注释续行为灰色。
#set page(width: 280.44pt, height: 177.12pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 8.69pt)
#show raw: set text(size: 8.69pt, font: "DejaVu Sans Mono")
// 单字符步进 5.23pt；左侧统一留白 1.80pt（对应原图 5px）。
#let cw = 5.23pt
#let code(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s, lang: "r"))
#let out(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s))
#let note(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#5e5e5e"), raw(s)))
#let strg(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#20784d"), raw(s)))

#out(1.08, 0, "7  Relatedness Competence 0.10889111       0.04185543")
#out(13.32, 0, "13 Relatedness   Autonomy 0.05394605       0.05347524")
#out(25.20, 0, "14 Competence    Autonomy 0.99400599       0.00010546")
#out(37.08, 0, "19 Relatedness    Emotion 0.72127872       0.01087833")
#out(49.32, 0, "20 Competence     Emotion 0.42757243       0.01989769")
#out(61.20, 0, "21 Autonomy       Emotion 0.18981019       0.03229342")
#out(73.08, 0, "25 Relatedness Motivation 0.08791209       0.04844325")
#out(85.32, 0, "26 Competence  Motivation 0.63736264       0.01271230")
#out(97.20, 0, "27 Autonomy    Motivation 0.20779221       0.03390618")
#out(109.08, 0, "28 Emotion     Motivation 0.47552448       0.01965116")
#out(121.32, 0, "31 Relatedness        SRL 0.73426573       0.00892731")
#out(133.20, 0, "32 Competence         SRL 0.56543457       0.01648147")
#out(145.08, 0, "33 Autonomy           SRL 0.92907093       0.00250644")
#out(157.32, 0, "34 Emotion            SRL 1.00000000       0.00000000")
#out(169.20, 0, "35 Motivation         SRL 0.34965035       0.02428596")
