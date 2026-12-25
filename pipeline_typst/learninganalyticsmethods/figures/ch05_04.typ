// ch05_04：R 代码/控制台输出（原书 code/ch05_04.png 截图的矢量文本重排）
// 原图 400×164 px；按原书显示宽度 144.0pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 144.0pt, height: 59.0pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.68pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.68pt)
#show raw: set par(leading: 2.53pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("events_types <- events |>
  group_by(user, Action) |>
  count(Action) |>
  pivot_wider(
    names_from = \"Action\",", lang: "r", block: true))
