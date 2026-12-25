// 原图：code/ch19_32.png（896×400px）。
// R 代码/控制台截图 → 纯矢量文本重排：等宽字体 DejaVu Sans Mono，逐行按原图位置排版；
// 代码行采用 Typst 内置 R 语法高亮；控制台输出/表格为黑色纯文本，注释续行为灰色。
#set page(width: 322.56pt, height: 144.00pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 8.60pt)
#show raw: set text(size: 8.60pt, font: "DejaVu Sans Mono")
// 单字符步进 5.18pt；左侧统一留白 1.80pt（对应原图 5px）。
#let cw = 5.18pt
#let code(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s, lang: "r"))
#let out(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s))
#let note(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#5e5e5e"), raw(s)))
#let strg(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#20784d"), raw(s)))

#out(1.08, 1, "Suggested reductions: Less than 25 % of correlations are significantly")
#out(11.52, 1, "different for the following pairs:")
#out(20.88, 2, "[1] \"No suggested reductions\"")
#code(46.44, 0, "# Austria")
#code(58.32, 0, "# check for positive definitiveness")
#code(69.48, 0, "correlationMatrix <- cor(x = austriaData, use = c(")
#code(81.72, 20, "\"pairwise.complete.obs\"))")
#code(93.60, 0, "is.positive.definite(correlationMatrix)")
#code(118.44, 0, "# check for redundancy")
#code(129.60, 0, "goldbricker(austriaData, p = 0.05, method = \"hittner2003\",")
#code(142.20, 12, "threshold = 0.25, corMin = 0.5, progressbar = FALSE)")
