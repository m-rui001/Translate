// ch04_64：R 代码/控制台输出（原书 code/ch04_64.png 截图的矢量文本重排）
// 原图 469×366 px；按原书显示宽度 168.8pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 168.8pt, height: 131.7pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.61pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.61pt)
#show raw: set par(leading: 3.09pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("library(\"tidyr\")
events_types <- events |>
  group_by(user, Action) |>
  count(Action) |>
  pivot_wider(
    names_from = \"Action\",
    names_prefix = \"Frequency.\",
    values_from = \"n\",
    values_fill = 0
  )
events_types", lang: "r", block: true))
