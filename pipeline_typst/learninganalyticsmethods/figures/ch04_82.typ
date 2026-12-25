// ch04_82：R 代码/控制台输出（原书 code/ch04_82.png 截图的矢量文本重排）
// 原图 548×161 px；按原书显示宽度 197.3pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 197.3pt, height: 58.0pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 7.02pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 7.02pt)
#show raw: set par(leading: 3.97pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("imp2 <- mice(events_types_mis, method = \"pmm\",
m = 10, maxit = 100, print = FALSE)
fit2 <- with(imp2, lm(Ethics ~ Practicals))
pool_fit <- pool(fit2)
# Multiple imputation", lang: "r", block: true))
