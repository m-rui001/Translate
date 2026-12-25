// ch05_08：R 代码/控制台输出（原书 code/ch05_08.png 截图的矢量文本重排）
// 原图 617×322 px；按原书显示宽度 222.1pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 222.1pt, height: 115.9pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.67pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.67pt)
#show raw: set par(leading: 3.88pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("all_combined |>
  summarise(
    median_grade = median(Final_grade),
    median_total = median(Frequency.Total)
  )
# A tibble: 1 x 2
  median_grade median_total
         <dbl>        <dbl>
1         7.95          606", lang: "r", block: true))
