// 原图：code/ch21_11.png（677×258px）。
// R 代码/控制台截图 → 纯矢量文本重排：等宽字体 DejaVu Sans Mono，逐行按原图位置排版；
// 代码行采用 Typst 内置 R 语法高亮；控制台输出/表格为黑色纯文本，注释续行为灰色。
#set page(width: 243.72pt, height: 92.88pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 8.68pt)
#show raw: set text(size: 8.68pt, font: "DejaVu Sans Mono")
// 单字符步进 5.23pt；左侧统一留白 1.80pt（对应原图 5px）。
#let cw = 5.23pt
#let code(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s, lang: "r"))
#let out(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, raw(s))
#let note(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#5e5e5e"), raw(s)))
#let strg(y, n, s) = place(top + left, dx: 1.80pt + n * cw, dy: y * 1pt, text(fill: rgb("#20784d"), raw(s)))

#out(1.08, 2, "outcome predictor std estimate    se p-value")
#out(13.32, 0, "1     TSC        TE        0.693 0.121       0")
#out(24.84, 0, "2     TSC        EE        0.547  0.17       0")
#out(36.72, 0, "3     TSC        DE          0.4 0.143       0")
#out(48.96, 0, "4     TSC       RPA        0.413 0.111       0")
#out(60.84, 0, "5      TE        EE         0.32 0.114       0")
#out(73.08, 0, "6      TE        DE        0.293 0.088   0.001")
#out(84.96, 0, "7      TE       RPA        0.326 0.084       0")
