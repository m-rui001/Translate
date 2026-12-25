// ch05_46：R 代码/控制台输出（原书 code/ch05_46.png 截图的矢量文本重排）
// 原图 574×166 px；按原书显示宽度 206.6pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 206.6pt, height: 59.7pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.67pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.67pt)
#show raw: set par(leading: 2.67pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("library(\"see\")
corrs |>
  # Also include redundant correlations
  summary(redundant = TRUE) |>
  plot()", lang: "r", block: true))
