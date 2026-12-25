// ch04_06：R 代码/控制台输出（原书 code/ch04_06.png 截图的矢量文本重排）
// 原图 426×166 px；按原书显示宽度 153.4pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 153.4pt, height: 59.8pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.62pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.62pt)
#show raw: set par(leading: 2.74pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("events_summary <- events |>
  group_by(user) |>
  tally() |>
  rename(Frequency.Total = n)
events_summary", lang: "r", block: true))
