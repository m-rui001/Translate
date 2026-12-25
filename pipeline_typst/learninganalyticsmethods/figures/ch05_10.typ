// ch05_10：R 代码/控制台输出（原书 code/ch05_10.png 截图的矢量文本重排）
// 原图 528×100 px；按原书显示宽度 190.1pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 190.1pt, height: 36.0pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.64pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.64pt)
#show raw: set par(leading: 2.37pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("all_combined |>
  summarise(
    mode_gender = stat_mode(Gender),", lang: "r", block: true))
