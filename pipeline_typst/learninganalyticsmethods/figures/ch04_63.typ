// ch04_63：R 代码/控制台输出（原书 code/ch04_63.png 截图的矢量文本重排）
// 原图 858×264 px；按原书显示宽度 308.9pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 308.9pt, height: 95.0pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.60pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.60pt)
#show raw: set par(leading: 3.63pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("# A tibble: 130 x 8
   Name   Surname  Origin      Gender Birthdate Location Employment user
   <chr>  <chr>    <chr>       <chr>  <chr>     <chr>    <chr>      <chr>
1 Amanda Mora     Costa Rica  F      28.2.1998 On campus None     6eba3ff82
2 Lian   Abdullah Yemen       F      19.11.1996 On campus None    05b604102
3 Bekim  Krasniqi Kosovo      M      30.1.1999 On campus None     111422ee7
4 Yusuf  Kaya     Turkey      M      16.6.1998 On campus None     b4658c3a9
5 Zoran  Babić    Serbia      M      29.10.1998 On campus Part-time e6ec47f29
# i 125 more rows", lang: "text", block: true))
