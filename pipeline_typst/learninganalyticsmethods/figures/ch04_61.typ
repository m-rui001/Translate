// ch04_61：R 代码/控制台输出（原书 code/ch04_61.png 截图的矢量文本重排）
// 原图 902×264 px；按原书显示宽度 324.7pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 324.7pt, height: 95.0pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.85pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.85pt)
#show raw: set par(leading: 3.37pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("# A tibble: 130 x 8
   user       Name   Surname  Origin      Gender Birthdate Location Employment
   <chr>      <chr>  <chr>    <chr>       <chr>  <chr>     <chr>    <chr>
1 a48165ad5 Liam   Zambrano Ecuador     M      4.4.1998  On campus None
2 1115dae61 Poema  Wong     Tahiti      F      22.1.1999 Remote   Part-time
3 0ef305578 Jack   White    Australia   M      22.4.1995 Remote   None
4 f753ce9bf Dechen Wangmo   Bhutan      F      29.4.1999 On campus None
5 f87eaa00c Prasert Wang    Thailand    M      9.4.1997  On campus None
# i 125 more rows", lang: "text", block: true))
