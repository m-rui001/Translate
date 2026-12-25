// ch05_38：R 代码/控制台输出（原书 code/ch05_38.png 截图的矢量文本重排）
// 原图 894×267 px；按原书显示宽度 321.8pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 321.8pt, height: 96.1pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.54pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.54pt)
#show raw: set par(leading: 3.09pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("fit <- aov(Final_grade ~ ActivityGroup, data = all_combined)
summary(fit)

             Df Sum Sq Mean Sq F value   Pr(>F)
ActivityGroup  2  175.7   87.87   25.11 6.47e-10 ***
Residuals    127  444.4    3.50
---
Signif. codes:  0 ’***’ 0.001 ’**’ 0.01 ’*’ 0.05 ’.’ 0.1 ’ ’ 1", lang: "r", block: true))
