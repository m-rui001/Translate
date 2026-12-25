// ch04_86：R 代码/控制台输出（原书 code/ch04_86.png 截图的矢量文本重排）
// 原图 780×121 px；按原书显示宽度 280.8pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 280.8pt, height: 43.6pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 7.82pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 7.82pt)
#show raw: set par(leading: 2.32pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("library(\"stringr\")
demographics |>
  filter(str_detect(string = Surname, pattern = \"sen$\")) |>
  pull(Surname)", lang: "r", block: true))
