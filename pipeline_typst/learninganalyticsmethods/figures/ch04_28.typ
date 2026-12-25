// ch04_28：R 代码/控制台输出（原书 code/ch04_28.png 截图的矢量文本重排）
// 原图 844×143 px；按原书显示宽度 303.8pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 303.8pt, height: 51.5pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.94pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.94pt)
#show raw: set par(leading: 2.75pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("# A tibble: 130 x 13
   Grade.SNA_1 Grade.SNA_2 Grade.Review Grade.Group_self Grade.Group_All
         <dbl>       <dbl>        <dbl>            <dbl>           <dbl>
1            0           0         6.67                5               4
2            8          10         6.67                1               3", lang: "text", block: true))
