// ch05_31：R 代码/控制台输出（原书 code/ch05_31.png 截图的矢量文本重排）
// 原图 864×336 px；按原书显示宽度 311.0pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 311.0pt, height: 120.9pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.17pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.17pt)
#show raw: set par(leading: 4.56pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("report(ttest_paired)

Warning: Unable to retrieve data from htest object.
  Returning an approximate effect size using t_to_d().

Effect sizes were labelled following Cohen’s (1988) recommendations.

The Paired t-test testing the difference of Frequency.Total by AchievingGroup (mean
difference = 328.25) suggests that the effect is positive, statistically
significant, and medium (difference = 328.25, 95% CI [178.30, 478.19], t(64) =
4.37, p < .001; Cohen’s d = 0.55, 95% CI [0.28, 0.81])", lang: "r", block: true))
