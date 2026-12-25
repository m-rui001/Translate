// ch05_03：R 代码/控制台输出（原书 code/ch05_03.png 截图的矢量文本重排）
// 原图 863×311 px；按原书显示宽度 310.7pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 310.7pt, height: 112.0pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.38pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.38pt)
#show raw: set par(leading: 2.51pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("events_summary <- events |>
  group_by(user) |>
  tally() |>
  rename(Frequency.Total = n) |>
  mutate(
    ActivityGroup = factor(
      case_when(
        ntile(Frequency.Total, 3) == 1 ~ \"Low activity\",
        ntile(Frequency.Total, 3) == 2 ~ \"Moderate activity\",
        ntile(Frequency.Total, 3) == 3 ~ \"High activity\"", lang: "r", block: true))
