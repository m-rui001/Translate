// ch05_27：R 代码/控制台输出（原书 code/ch05_27.png 截图的矢量文本重排）
// 原图 730×323 px；按原书显示宽度 262.8pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 262.8pt, height: 116.3pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.17pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.17pt)
#show raw: set par(leading: 4.13pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("   Welch Two Sample t-test

data:  Frequency.Total by AchievingGroup
t = 4.4749, df = 95.988, p-value = 2.102e-05
alternative hypothesis:
true difference in means between group 1 and group 2 is not equal to 0
95 percent confidence interval:
 182.6427 473.8496
sample estimates:
mean in group High achiever  mean in group Low achiever
                   899.7077                    571.4615", lang: "text", block: true))
