// ch04_83：R 代码/控制台输出（原书 code/ch04_83.png 截图的矢量文本重排）
// 原图 784×180 px；按原书显示宽度 282.2pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 282.2pt, height: 64.8pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 7.03pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 7.03pt)
#show raw: set par(leading: 13.57pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("       term    estimate  std.error statistic      df     p.value
1 (Intercept) 1.62080372 2.18285149 0.7425167 101.7304 0.459485402
2  Practicals 0.08049328 0.02616765 3.0760606 106.0802 0.002668431", lang: "text", block: true))
