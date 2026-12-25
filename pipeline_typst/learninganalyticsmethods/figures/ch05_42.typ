// ch05_42：R 代码/控制台输出（原书 code/ch05_42.png 截图的矢量文本重排）
// 原图 898×530 px；按原书显示宽度 323.3pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 323.3pt, height: 190.8pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.19pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.19pt)
#show raw: set par(leading: 3.55pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("  # Apply a function in each group
  group_modify(~{
    # Apply the Shapiro test in each group and create tidy output
    shapiro.test(.$Final_grade) |>
      tidy()
  }) |>
  # Selection of variables to keep in the output
  select(ActivityGroup, statistic, p.value)

# A tibble: 3 x 3
# Groups:   ActivityGroup [3]
  ActivityGroup    statistic  p.value
  <fct>                <dbl>    <dbl>
1 High activity       0.918  0.00448
2 Low activity        0.909  0.00215
3 Moderate activity   0.862  0.000103", lang: "r", block: true))
