// ch04_88：R 代码/控制台输出（原书 code/ch04_88.png 截图的矢量文本重排）
// 原图 803×182 px；按原书显示宽度 289.1pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 289.1pt, height: 65.5pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 7.79pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 7.79pt)
#show raw: set par(leading: 2.63pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("demographics |>
  mutate(Surname = str_replace(
    string = Surname, pattern = \"sen$\", replacement = \"ssen\")
  ) |>
  filter(str_detect(string = Surname, pattern = \"sen$\")) |>
  pull(Surname)", lang: "r", block: true))
