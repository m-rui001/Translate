// ch05_21：R 代码/控制台输出（原书 code/ch05_21.png 截图的矢量文本重排）
// 原图 705×340 px；按原书显示宽度 253.8pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 253.8pt, height: 122.4pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.04pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.04pt)
#show raw: set par(leading: 5.90pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("results |>
  select(Grade.SNA_1:Grade.Group_self) |>
  summary()
 Grade.SNA_1       Grade.SNA_2       Grade.Review    Grade.Group_self
 Min.   : 0.000    Min.   : 0.000    Min.   : 0.000    Min.   : 0.000
 1st Qu.: 8.000    1st Qu.: 9.000    1st Qu.: 6.670    1st Qu.: 9.000
 Median : 9.000    Median :10.000    Median : 8.000    Median :10.000
 Mean   : 8.346    Mean   : 9.262    Mean   : 7.724    Mean   : 8.085
 3rd Qu.:10.000    3rd Qu.:10.000    3rd Qu.: 9.670    3rd Qu.:10.000
 Max.   :10.000    Max.   :10.000    Max.   :10.000    Max.   :10.000", lang: "r", block: true))
