// ch05_40：R 代码/控制台输出（原书 code/ch05_40.png 截图的矢量文本重排）
// 原图 894×300 px；按原书显示宽度 321.8pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 321.8pt, height: 108.0pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.54pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.54pt)
#show raw: set par(leading: 3.12pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("library(\"car\")
leveneTest(Final_grade ~ ActivityGroup, data = all_combined)

Levene’s Test for Homogeneity of Variance (center = median)
       Df F value    Pr(>F)   
group   2  5.7204 0.004181 **
      127
---
Signif. codes:  0 ’***’ 0.001 ’**’ 0.01 ’*’ 0.05 ’.’ 0.1 ’ ’ 1", lang: "r", block: true))
