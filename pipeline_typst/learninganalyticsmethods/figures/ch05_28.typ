// ch05_28：R 代码/控制台输出（原书 code/ch05_28.png 截图的矢量文本重排）
// 原图 864×359 px；按原书显示宽度 311.0pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 311.0pt, height: 129.2pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.17pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.17pt)
#show raw: set par(leading: 4.35pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("report(ttest_two)

Warning: Unable to retrieve data from htest object.
  Returning an approximate effect size using t_to_d().

Effect sizes were labelled following Cohen’s (1988) recommendations.

The Welch Two Sample t-test testing the difference of Frequency.Total by
AchievingGroup (mean in group High achiever = 899.71, mean in group Low achiever =
571.46) suggests that the effect is positive, statistically significant, and large
(difference = 328.25, 95% CI [182.64, 473.85], t(95.99) = 4.47, p < .001; Cohen’s d
= 0.91, 95% CI [0.49, 1.33])", lang: "r", block: true))
