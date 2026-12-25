// ch05_20：R 代码/控制台输出（原书 code/ch05_20.png 截图的矢量文本重排）
// 原图 399×323 px；按原书显示宽度 143.6pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 143.6pt, height: 116.2pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.65pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.65pt)
#show raw: set par(leading: 3.93pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("all_combined |>
  summarise(
    min = min(Final_grade),
    max = max(Final_grade)
  )
# A tibble: 1 x 2
    min   max
  <dbl> <dbl>
1     0    10", lang: "r", block: true))
