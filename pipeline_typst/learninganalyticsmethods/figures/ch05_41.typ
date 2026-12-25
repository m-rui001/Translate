// ch05_41：R 代码/控制台输出（原书 code/ch05_41.png 截图的矢量文本重排）
// 原图 719×129 px；按原书显示宽度 258.8pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 258.8pt, height: 46.4pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.17pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.17pt)
#show raw: set par(leading: 2.68pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("library(\"broom\")
all_combined |>
  # Performs the computations in each activity group
  group_by(ActivityGroup) |>", lang: "r", block: true))
