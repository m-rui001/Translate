// ch05_53：R 代码/控制台输出（原书 code/ch05_53.png 截图的矢量文本重排）
// 原图 833×119 px；按原书显示宽度 299.9pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 299.9pt, height: 42.8pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 7.05pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 7.05pt)
#show raw: set par(leading: 2.91pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("fit_logistic <- glm(
  # Use the I() function to construct a binary response in the formula
  I(AchievingGroup == \"High achiever\") ~ Frequency.Applications +
    Frequency.Assignment + Frequency.La_types,", lang: "r", block: true))
