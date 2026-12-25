// ch05_19：R 代码/控制台输出（原书 code/ch05_19.png 截图的矢量文本重排）
// 原图 530×323 px；按原书显示宽度 190.8pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 190.8pt, height: 116.3pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.67pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.67pt)
#show raw: set par(leading: 3.92pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("all_combined |>
  reframe(
    range_grade = range(Final_grade)
  )
# A tibble: 2 x 1
  range_grade
        <dbl>
1           0
2          10", lang: "r", block: true))
