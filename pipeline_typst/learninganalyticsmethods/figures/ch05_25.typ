// ch05_25：R 代码/控制台输出（原书 code/ch05_25.png 截图的矢量文本重排）
// 原图 812×336 px；按原书显示宽度 292.3pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 292.3pt, height: 121.0pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.16pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.16pt)
#show raw: set par(leading: 4.56pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("report(ttest_one)

Warning: Unable to retrieve data from htest object.
  Returning an approximate effect size using t_to_d().

Effect sizes were labelled following Cohen’s (1988) recommendations.

The One Sample t-test testing the difference between Frequency.Total (mean =
735.58) and mu = 600 suggests that the effect is positive, statistically
significant, and small (difference = 135.58, 95% CI [657.85, 813.32], t(129) =
3.45, p < .001; Cohen’s d = 0.30, 95% CI [0.13, 0.48])", lang: "r", block: true))
