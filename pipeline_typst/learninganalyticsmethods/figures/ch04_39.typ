// ch04_39：R 代码/控制台输出（原书 code/ch04_39.png 截图的矢量文本重排）
// 原图 901×219 px；按原书显示宽度 324.4pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 324.4pt, height: 78.8pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.59pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.59pt)
#show raw: set par(leading: 1.83pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("# A tibble: 10 x 8
   user       Name   Surname     Origin      Gender Birthdate Location Employment
   <chr>      <chr>  <chr>       <chr>       <chr>  <chr>     <chr>    <chr>
1 d93f7f0d3 Zahra  Gul         Afghanistan F      22.11.1999 Remote   None
2 93d1f2e82 Louise Bernard     France      F      5.9.1998  Remote   Part-time
3 417892918 Miora  Rakotomalala Madagascar F      9.12.1995 Remote   None
4 f98e6e2b8 Linda  Mensah      Ghana       F      7.2.1991  Remote   None
5 590846fe3 Lucija Horvat      Croatia     F      22.7.1998 Remote   None
# i 5 more rows", lang: "text", block: true))
