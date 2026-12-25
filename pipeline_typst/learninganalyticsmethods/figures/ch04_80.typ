// ch04_80：R 代码/控制台输出（原书 code/ch04_80.png 截图的矢量文本重排）
// 原图 470×66 px；按原书显示宽度 169.2pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 169.2pt, height: 23.8pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.63pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.63pt)
#show raw: set par(leading: 1.75pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("fit <- with(imp, lm(Ethics ~ 1))
summary(fit)", lang: "r", block: true))
