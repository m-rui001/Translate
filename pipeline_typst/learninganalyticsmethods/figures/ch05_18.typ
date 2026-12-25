// ch05_18：R 代码/控制台输出（原书 code/ch05_18.png 截图的矢量文本重排）
// 原图 820×311 px；按原书显示宽度 295.2pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 295.2pt, height: 112.0pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.67pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.67pt)
#show raw: set par(leading: 3.44pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("all_combined |>
  summarise(
    cov_grade_total = cov(Final_grade, Frequency.Total),
    cor_grade_total = cor(Final_grade, Frequency.Total),
  )
# A tibble: 1 x 2
  cov_grade_total cor_grade_total
            <dbl>           <dbl>
1            504.           0.513", lang: "r", block: true))
