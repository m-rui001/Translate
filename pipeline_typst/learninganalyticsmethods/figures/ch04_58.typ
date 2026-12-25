// ch04_58：R 代码/控制台输出（原书 code/ch04_58.png 截图的矢量文本重排）
// 原图 354×67 px；按原书显示宽度 127.4pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 127.4pt, height: 24.1pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.61pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.61pt)
#show raw: set par(leading: 1.94pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("demographics |>
  arrange(Surname, Name)", lang: "r", block: true))
