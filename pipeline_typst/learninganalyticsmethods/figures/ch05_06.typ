// ch05_06：R 代码/控制台输出（原书 code/ch05_06.png 截图的矢量文本重排）
// 原图 633×133 px；按原书显示宽度 227.9pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 227.9pt, height: 47.9pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.69pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.69pt)
#show raw: set par(leading: 2.53pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("all_combined <- demographics |>
  left_join(events_types, by = \"user\") |>
  left_join(events_summary, by = \"user\") |>
  left_join(results, by = \"user\")", lang: "r", block: true))
