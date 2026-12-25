// ch04_78：R 代码/控制台输出（原书 code/ch04_78.png 截图的矢量文本重排）
// 原图 608×117 px；按原书显示宽度 218.9pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 218.9pt, height: 42.1pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 7.80pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 7.80pt)
#show raw: set par(leading: 1.98pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("imp <- mice(events_types_mis, method = \"mean\",
m = 1, maxit = 1 , print = FALSE)
complete(imp) |>
  head()", lang: "r", block: true))
