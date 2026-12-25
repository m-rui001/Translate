// ch04_05：R 代码/控制台输出（原书 code/ch04_05.png 截图的矢量文本重排）
// 原图 359×258 px；按原书显示宽度 129.2pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 129.2pt, height: 92.9pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.39pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.39pt)
#show raw: set par(leading: 2.84pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("# A tibble: 4 x 3
# Groups:   Gender [2]
  Gender Location       n
  <chr>  <chr>      <int>
1 F      On campus     55
2 F      Remote        10
3 M      On campus     51
4 M      Remote        14", lang: "text", block: true))
