// ch05_51：R 代码/控制台输出（原书 code/ch05_51.png 截图的矢量文本重排）
// 原图 884×119 px；按原书显示宽度 318.2pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 318.2pt, height: 42.8pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 7.82pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 7.82pt)
#show raw: set par(leading: 2.14pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("# Draw the quantiles of the residuals and the theoretical quantiles
qqnorm(resid(fit))
# Add a line through the theoretical quantiles
qqline(resid(fit))", lang: "r", block: true))
