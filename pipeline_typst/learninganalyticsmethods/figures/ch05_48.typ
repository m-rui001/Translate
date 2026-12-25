// ch05_48：R 代码/控制台输出（原书 code/ch05_48.png 截图的矢量文本重排）
// 原图 882×546 px；按原书显示宽度 317.5pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 317.5pt, height: 196.5pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 7.80pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 7.80pt)
#show raw: set par(leading: 2.95pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("Call:
lm(formula = Final_grade ~ Frequency.Applications +
    Frequency.Assignment + Frequency.La_types, data = all_combined)

Residuals:
    Min      1Q  Median      3Q     Max
-7.0382 -0.8872  0.3665  1.2372  3.4422

Coefficients:
                        Estimate Std. Error t value Pr(>|t|)    
(Intercept)              5.800211   0.405963  14.288  < 2e-16 ***
Frequency.Applications   0.076516   0.022294   3.432 0.000811 ***
Frequency.Assignment  -0.005049   0.005734  -0.881 0.380225    
Frequency.La_types       0.088252   0.027314   3.231 0.001574 ** 
---
Signif. codes:  0 ’***’ 0.001 ’**’ 0.01 ’*’ 0.05 ’.’ 0.1 ’ ’ 1

Residual standard error: 1.914 on 126 degrees of freedom", lang: "r", block: true))
