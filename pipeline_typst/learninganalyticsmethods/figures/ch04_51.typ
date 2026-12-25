// ch04_51：R 代码/控制台输出（原书 code/ch04_51.png 截图的矢量文本重排）
// 原图 913×265 px；按原书显示宽度 328.7pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 328.7pt, height: 95.4pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.94pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.94pt)
#show raw: set par(leading: 3.33pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("# A tibble: 130 x 8
   user       Name   Surname  Origin      Gender Birthdate Location Employment
   <chr>      <chr>  <chr>    <chr>       <fct>  <chr>     <fct>    <fct>
1 6eba3ff82 Amanda Mora     Costa Rica  F      28.2.1998 On campus None
2 05b604102 Lian   Abdullah Yemen       F      19.11.1996 On campus None
3 111422ee7 Bekim  Krasniqi Kosovo      M      30.1.1999 On campus None
4 b4658c3a9 Yusuf  Kaya     Turkey      M      16.6.1998 On campus None
5 e6ec47f29 Zoran  Babić    Serbia      M      29.10.1998 On campus Part-time
# i 125 more rows", lang: "text", block: true))
