// ch05_47：R 代码/控制台输出（原书 code/ch05_47.png 截图的矢量文本重排）
// 原图 869×196 px；按原书显示宽度 312.8pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 312.8pt, height: 70.6pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.17pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.17pt)
#show raw: set par(leading: 3.09pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("fit <- lm(
  Final_grade ~ Frequency.Applications + Frequency.Assignment +
    Frequency.La_types,
  data = all_combined
)
summary(fit)", lang: "r", block: true))
