// ch04_26：R 代码/控制台输出（原书 code/ch04_26.png 截图的矢量文本重排）
// 原图 562×292 px；按原书显示宽度 202.3pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 202.3pt, height: 105.1pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.72pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.72pt)
#show raw: set par(leading: 2.63pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("# A tibble: 130 x 4
   user       Name   Surname  Origin
   <chr>      <chr>  <chr>    <chr>
1 6eba3ff82 Amanda Mora     Costa Rica
2 05b604102 Lian   Abdullah Yemen
3 111422ee7 Bekim  Krasniqi Kosovo
4 b4658c3a9 Yusuf  Kaya     Turkey
5 e6ec47f29 Zoran  Babić    Serbia
# i 125 more rows", lang: "text", block: true))
