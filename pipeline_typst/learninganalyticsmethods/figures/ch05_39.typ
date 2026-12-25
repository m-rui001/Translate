// ch05_39：R 代码/控制台输出（原书 code/ch05_39.png 截图的矢量文本重排）
// 原图 840×247 px；按原书显示宽度 302.4pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 302.4pt, height: 88.9pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.14pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.14pt)
#show raw: set par(leading: 4.60pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("report(fit)

The ANOVA (formula: Final_grade ~ ActivityGroup) suggests that:

  - The main effect of ActivityGroup is statistically significant and large (F(2,
127) = 25.11, p < .001; Eta2 = 0.28, 95% CI [0.17, 1.00])

Effect sizes were labelled following Field’s (2013) recommendations.", lang: "r", block: true))
