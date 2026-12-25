// ch05_11：R 代码/控制台输出（原书 code/ch05_11.png 截图的矢量文本重排）
// 原图 574×229 px；按原书显示宽度 206.6pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 206.6pt, height: 82.4pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.67pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.67pt)
#show raw: set par(leading: 4.56pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("    mode_location = stat_mode(Location)
  )
# A tibble: 1 x 2
  mode_gender mode_location
  <chr>       <chr>
1 F           On campus", lang: "r", block: true))
