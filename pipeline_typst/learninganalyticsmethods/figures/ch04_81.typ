// ch04_81：R 代码/控制台输出（原书 code/ch04_81.png 截图的矢量文本重排）
// 原图 754×119 px；按原书显示宽度 271.4pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 271.4pt, height: 42.8pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 7.82pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 7.82pt)
#show raw: set par(leading: 2.13pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("# A tibble: 1 x 6
  term        estimate std.error statistic  p.value  nobs
  <chr>          <dbl>     <dbl>     <dbl>    <dbl> <int>
1 (Intercept)     7.55     0.811      9.32 4.20e-16   130", lang: "text", block: true))
