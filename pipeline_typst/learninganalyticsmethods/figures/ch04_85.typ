// ch04_85：R 代码/控制台输出（原书 code/ch04_85.png 截图的矢量文本重排）
// 原图 823×127 px；按原书显示宽度 296.3pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 296.3pt, height: 45.7pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 7.86pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 7.86pt)
#show raw: set par(leading: 0.00pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("# Without missingness
summary(lm(Ethics ~ Practicals, events_types))[\"coefficients\"]
$coefficients
                 Estimate Std. Error   t value    Pr(>|t|)
(Intercept) 1.05409529 2.17821479 0.4839262 0.6292651258
Practicals   0.08891892 0.02590313 3.4327482 0.0008053447", lang: "r", block: true))
