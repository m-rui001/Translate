// ch05_30：R 代码/控制台输出（原书 code/ch05_30.png 截图的矢量文本重排）
// 原图 910×324 px；按原书显示宽度 327.6pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 327.6pt, height: 116.6pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.70pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.70pt)
#show raw: set par(leading: 2.66pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("        Paired t-test

data:  Frequency.Total by AchievingGroup
t = 4.3733, df = 64, p-value = 4.599e-05
alternative hypothesis: true mean difference is not equal to 0
95 percent confidence interval:
 178.3014 478.1910
sample estimates:
mean difference
       328.2462", lang: "text", block: true))
