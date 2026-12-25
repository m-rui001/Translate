// 原图：code/ch20_09.png（822×213px）。
// R 代码/控制台截图 → 纯矢量文本重排：等宽字体 DejaVu Sans Mono，逐行按原图位置排版；
// 代码行采用 Typst 内置 R 语法高亮；控制台输出/表格为黑色纯文本，注释续行为灰色。
#set page(width: 295.92pt, height: 76.68pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 6.16pt)
#show raw: set text(size: 6.16pt, font: "DejaVu Sans Mono")
// 单字符步进 3.71pt；左侧统一留白 1.80pt（对应原图 5px）。
#let cw = 3.71pt
#let code(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s, lang: "r"))
#let out(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s))
#let note(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#5e5e5e"), raw(s)))
#let strg(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#20784d"), raw(s)))

#out(1.08, 0, "Kaiser-Meyer-Olkin factor adequacy")
#out(10.44, 0, "Call: KMO(r = dataset)")
#out(20.88, 0, "Overall MSA =  0.94")
#out(30.96, 0, "MSA for each item =")
#out(41.04, 0, "TSC1 TSC2 TSC3 TSC4 TSC5  TE1  TE2  TE3  TE4  TE5  EE1  EE2  EE3  EE4  EE5  DE1")
#out(50.76, 0, "0.96 0.96 0.95 0.94 0.96 0.93 0.96 0.94 0.94 0.96 0.95 0.94 0.95 0.94 0.97 0.87")
#out(60.84, 1, "DE2  DE3 RPA1 RPA2 RPA3 RPA4 RPA5")
#out(70.92, 0, "0.86 0.92 0.91 0.91 0.95 0.94 0.96")
