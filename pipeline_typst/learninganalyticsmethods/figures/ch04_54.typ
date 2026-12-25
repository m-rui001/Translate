// ch04_54：R 代码/控制台输出（原书 code/ch04_54.png 截图的矢量文本重排）
// 原图 899×239 px；按原书显示宽度 323.6pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 323.6pt, height: 86.0pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.58pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.58pt)
#show raw: set par(leading: 3.80pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("library(\"lubridate\")
demographics |>
  mutate(
    Birthdate = as.Date(Birthdate, format = \"%d.%m.%Y\"),
    Age = year(as.period(interval(start = Birthdate, end = date(\"2023-03-12\")))),
    FullName = paste0(Surname, \", \", Name)
  ) |>
  select(Age, FullName)", lang: "r", block: true))
