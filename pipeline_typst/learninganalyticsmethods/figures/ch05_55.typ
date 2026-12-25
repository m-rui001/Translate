// ch05_55：R 代码/控制台输出（原书 code/ch05_55.png 截图的矢量文本重排）
// 原图 657×452 px；按原书显示宽度 236.5pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 236.5pt, height: 162.7pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.06pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.06pt)
#show raw: set par(leading: 4.58pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("                        Estimate Std. Error z value Pr(>|z|)    
(Intercept)            -0.66272    0.62914  -1.053  0.29217    
Frequency.Applications  0.30443    0.07778   3.914 9.07e-05 ***
Frequency.Assignment   -0.04477    0.01402  -3.193  0.00141 ** 
Frequency.La_types      0.12245    0.04710   2.600  0.00933 ** 
---
Signif. codes:  0 ’***’ 0.001 ’**’ 0.01 ’*’ 0.05 ’.’ 0.1 ’ ’ 1

(Dispersion parameter for binomial family taken to be 1)

    Null deviance: 180.22  on 129  degrees of freedom
Residual deviance: 120.21  on 126  degrees of freedom
AIC: 128.21

Number of Fisher Scoring iterations: 6", lang: "text", block: true))
