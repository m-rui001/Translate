// ch04_66：R 代码/控制台输出（原书 code/ch04_66.png 截图的矢量文本重排）
// 原图 760×33 px；按原书显示宽度 273.6pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 273.6pt, height: 11.9pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.65pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.65pt)
#show raw: set par(leading: 0.23pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("left_join(demographics, events_summary, by = \"user\")", lang: "r", block: true))
