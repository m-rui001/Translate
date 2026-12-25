// ch04_27：R 代码/控制台输出（原书 code/ch04_27.png 截图的矢量文本重排）
// 原图 441×64 px；按原书显示宽度 158.8pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 158.8pt, height: 23.0pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.63pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.63pt)
#show raw: set par(leading: 1.39pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("results |>
  select(starts_with(\"Grade\"))", lang: "r", block: true))
