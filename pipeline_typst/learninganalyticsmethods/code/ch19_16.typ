// 原图：code/ch19_16.png（896×131px）。
// R 代码/控制台截图 → 纯矢量文本重排：等宽字体 DejaVu Sans Mono，逐行按原图位置排版；
// 代码行采用 Typst 内置 R 语法高亮；控制台输出/表格为黑色纯文本，注释续行为灰色。
#set page(width: 322.56pt, height: 47.16pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 8.69pt)
#show raw: set text(size: 8.69pt, font: "DejaVu Sans Mono")
// 单字符步进 5.23pt；左侧统一留白 1.80pt（对应原图 5px）。
#let cw = 5.23pt
#let code(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s, lang: "r"))
#let out(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s))
#let note(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#5e5e5e"), raw(s)))
#let strg(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#20784d"), raw(s)))

#code(1.44, 0, "# Compute the predictability")
#code(12.96, 0, "predictAll <- predict(fitAllData, na.omit(allData))")
#code(24.84, 0, "predictAll$errors$R2")
#code(37.44, 20, "# Check  predictability for all variables")
