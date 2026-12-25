// ch04_65：R 代码/控制台输出（原书 code/ch04_65.png 截图的矢量文本重排）
// 原图 899×419 px；按原书显示宽度 323.6pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 323.6pt, height: 150.8pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.58pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.58pt)
#show raw: set par(leading: 3.98pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("# A tibble: 130 x 13
# Groups:   user [130]
   user    Frequency.Applications Frequency.Assignment Frequency.Course_view
   <chr>                    <int>                <int>                <int>
1 00a05cc62                   2                  121                  103
2 042b07ba1                   0                   62                  294
3 046c35846                   0                   41                   53
4 05b604102                   0                   44                   49
5 0604ff3d3                   0                    9                  119
# i 125 more rows
# i 9 more variables: Frequency.Feedback <int>, Frequency.General <int>,
#   Frequency.Group_work <int>, Frequency.Instructions <int>,
#   Frequency.La_types <int>, Frequency.Practicals <int>, Frequency.Social <int>,
#   Frequency.Ethics <int>, Frequency.Theory <int>", lang: "text", block: true))
