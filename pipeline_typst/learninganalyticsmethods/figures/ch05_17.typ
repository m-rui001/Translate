// ch05_17：R 代码/控制台输出（原书 code/ch05_17.png 截图的矢量文本重排）
// 原图 472×245 px；按原书显示宽度 169.9pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 169.9pt, height: 88.2pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.67pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.67pt)
#show raw: set par(leading: 3.50pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("    sd_grade = sd(Final_grade),
    iqr_grade = IQR(Final_grade)
  )
# A tibble: 1 x 3
  var_grade sd_grade iqr_grade
      <dbl>    <dbl>     <dbl>
1      4.81     2.19      3.34", lang: "text", block: true))
