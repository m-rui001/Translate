// ch04_37：R 代码/控制台输出（原书 code/ch04_37.png 截图的矢量文本重排）
// 原图 256×158 px；按原书显示宽度 92.2pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 92.2pt, height: 56.9pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.72pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.72pt)
#show raw: set par(leading: 2.06pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("# A tibble: 2 x 2
  Name  Surname
  <chr> <chr>
1 Hamza Hodžić
2 Davud Delić", lang: "text", block: true))
