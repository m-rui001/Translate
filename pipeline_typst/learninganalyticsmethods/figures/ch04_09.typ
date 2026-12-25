// ch04_09：R 代码/控制台输出（原书 code/ch04_09.png 截图的矢量文本重排）
// 原图 469×328 px；按原书显示宽度 168.8pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 168.8pt, height: 118.1pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.61pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.61pt)
#show raw: set par(leading: 2.90pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("# A tibble: 1,439 x 3
# Groups:   user, Action [1,439]
  user       Action          n
  <chr>      <chr>       <int>
1 00a05cc62 Applications      2
2 00a05cc62 Assignment      121
3 00a05cc62 Course_view     103
4 00a05cc62 Feedback          7
5 00a05cc62 General          10
# i 1,434 more rows", lang: "text", block: true))
