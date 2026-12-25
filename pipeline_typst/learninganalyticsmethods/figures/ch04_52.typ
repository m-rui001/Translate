// ch04_52：R 代码/控制台输出（原书 code/ch04_52.png 截图的矢量文本重排）
// 原图 833×66 px；按原书显示宽度 299.9pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 299.9pt, height: 23.8pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.66pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.66pt)
#show raw: set par(leading: 1.73pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("demographics |>
  mutate(across(c(Gender, Location, Employment), factor))", lang: "r", block: true))
