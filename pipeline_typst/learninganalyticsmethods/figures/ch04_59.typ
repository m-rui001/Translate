// ch04_59：R 代码/控制台输出（原书 code/ch04_59.png 截图的矢量文本重排）
// 原图 868×264 px；按原书显示宽度 312.5pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 312.5pt, height: 95.0pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.59pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.59pt)
#show raw: set par(leading: 3.63pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("# A tibble: 130 x 8
   user       Name   Surname  Origin      Gender Birthdate Location Employment
   <chr>      <chr>  <chr>    <chr>       <chr>  <chr>     <chr>    <chr>
1 ba76ebfab Bismah Abbasi   Pakistan    F      2.4.1996  Remote   Full-time
2 05b604102 Lian   Abdullah Yemen       F      19.11.1996 On campus None
3 d2c3ce9a4 Amir   Ait      Morocco     M      19.6.1997 On campus None
4 68a377c82 Saliha Akmatova Kyrgyzstan  F      19.5.1999 Remote   None
5 7e2726f3c Kazi   Akter    Bangladesh  M      22.12.1992 On campus None
# i 125 more rows", lang: "text", block: true))
