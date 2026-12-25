// ch04_84：R 代码/控制台输出（原书 code/ch04_84.png 截图的矢量文本重排）
// 原图 779×226 px；按原书显示宽度 280.4pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 280.4pt, height: 81.3pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.98pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.98pt)
#show raw: set par(leading: 6.07pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("# Complete cases
summary(lm(Ethics ~ Practicals, events_types_mis))[\"coefficients\"]
$coefficients
                Estimate Std. Error   t value   Pr(>|t|)
(Intercept) 2.15459162 2.12235051 1.015191 0.31226283
Practicals   0.06220884 0.02605001 2.388054 0.01865793", lang: "r", block: true))
