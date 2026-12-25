// ch04_35：R 代码/控制台输出（原书 code/ch04_35.png 截图的矢量文本重排）
// 原图 858×386 px；按原书显示宽度 308.9pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 308.9pt, height: 139.0pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.60pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.60pt)
#show raw: set par(leading: 3.86pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("# A tibble: 130 x 14
   Grade.SNA_1 Grade.SNA_2 Grade.Review Grade.Group_self Grade.Group_All
         <dbl>       <dbl>        <dbl>            <dbl>           <dbl>
1            0           0         6.67                5               4
2            8          10         6.67                1               3
3           10          10         10                10            9.11
4            5           5          0                 1               4
5           10          10         10                10            9.18
# i 125 more rows
# i 9 more variables: Grade.Excercises <dbl>, Grade.Project <dbl>,
#   Grade.Literature <dbl>, Grade.Data <dbl>, Grade.Introduction <dbl>,
#   Grade.Theory <dbl>, Grade.Ethics <dbl>, Grade.Critique <dbl>, Final_grade
<dbl>", lang: "text", block: true))
