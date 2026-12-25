// ch04_57：R 代码/控制台输出（原书 code/ch04_57.png 截图的矢量文本重排）
// 原图 803×300 px；按原书显示宽度 289.1pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 289.1pt, height: 108.0pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 7.79pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 7.79pt)
#show raw: set par(leading: 2.71pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("events_summary <- events_summary |>
  mutate(
    ActivityGroup = factor(
      case_when(
        ntile(Frequency.Total, 3) == 1 ~ \"Low activity\",
        ntile(Frequency.Total, 3) == 2 ~ \"Moderate activity\",
        ntile(Frequency.Total, 3) == 3 ~ \"High activity\"
      )
    )
  )", lang: "r", block: true))
