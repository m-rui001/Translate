// 原图：code/ch13_53.png（809×697px）；人工逐行录入的 R 代码/控制台输出。
// 页面按原图尺寸 × 0.36pt/px 还原；行距 33.0px、字号 11.1pt；RStudio 配色。
#set page(width: 291.24pt, height: 250.92pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 11.12pt, lang: "en")
#let tk(s, col: rgb("#003a4f")) = text(fill: col)[#raw(s)]
#place(top + left, dx: 2.16pt, dy: -1.14pt)[#tk("Covariate effects :", col: rgb("#000000"))]
#place(top + left, dx: 2.16pt, dy: 10.74pt)[#tk("LowEngLowAch is the reference.", col: rgb("#000000"))]
#place(top + left, dx: 2.16pt, dy: 34.50pt)[#tk("HighEngHighAch :", col: rgb("#000000"))]
#place(top + left, dx: 69.84pt, dy: 46.38pt)[#tk("Estimate  Std. error", col: rgb("#000000"))]
#place(top + left, dx: 3.60pt, dy: 58.26pt)[#tk("(Intercept)     -6.253        1.220", col: rgb("#000000"))]
#place(top + left, dx: 2.16pt, dy: 70.14pt)[#tk("Prev_grade       0.817        0.159", col: rgb("#000000"))]
#place(top + left, dx: 2.16pt, dy: 93.90pt)[#tk("LowEngHighAch :", col: rgb("#000000"))]
#place(top + left, dx: 69.84pt, dy: 105.78pt)[#tk("Estimate  Std. error", col: rgb("#000000"))]
#place(top + left, dx: 3.60pt, dy: 117.66pt)[#tk("(Intercept)     -1.486        0.960", col: rgb("#000000"))]
#place(top + left, dx: 2.16pt, dy: 129.54pt)[#tk("Prev_grade       0.158        0.139", col: rgb("#000000"))]
#place(top + left, dx: 2.16pt, dy: 153.30pt)[#tk("Log-likelihood: -1708.843  BIC: 3614.673", col: rgb("#000000"))]
#place(top + left, dx: 2.16pt, dy: 177.06pt)[#tk("Means of prior cluster probabilities :", col: rgb("#000000"))]
#place(top + left, dx: 12.60pt, dy: 188.94pt)[#tk("LowEngLowAch HighEngHighAch  LowEngHighAch", col: rgb("#000000"))]
#place(top + left, dx: 54.36pt, dy: 200.82pt)[#tk("0.40         0.34           0.26", col: rgb("#000000"))]
#place(top + left, dx: 2.16pt, dy: 224.58pt)[#tk("Most probable clusters :", col: rgb("#000000"))]
#place(top + left, dx: 28.08pt, dy: 236.46pt)[#tk("LowEngLowAch  HighEngHighAch  LowEngHighAch", col: rgb("#000000"))]
