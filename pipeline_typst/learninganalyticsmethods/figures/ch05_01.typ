// ch05_01：R 代码/控制台输出（原书 code/ch05_01.png 截图的矢量文本重排）
// 原图 760×129 px；按原书显示宽度 273.6pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 273.6pt, height: 46.4pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.65pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.65pt)
#show raw: set par(leading: 2.21pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("install.packages(
  c(\"car\", \"rio\", \"see\", \"dplyr\", \"tidyr\",
    \"broom\", \"report\", \"correlation\", \"performance\")
)", lang: "r", block: true))
