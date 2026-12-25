// 原图：code/ch13_55.png（892×58px）；人工逐行录入的 R 代码/控制台输出。
// 页面按原图尺寸 × 0.36pt/px 还原；行距 27.0px、字号 10.7pt；RStudio 配色。
#set page(width: 321.12pt, height: 20.88pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 10.69pt, lang: "en")
#let tk(s, col: rgb("#003a4f")) = text(fill: col)[#raw(s)]
#place(top + left, dx: 2.16pt, dy: -1.06pt)[#tk("prior_prob <- summary_mhmm_1", col: rgb("#003a4f"))#tk("$", col: rgb("#5e5e5e"))#tk("prior_cluster_probabilities", col: rgb("#003a4f"))]
#place(top + left, dx: 2.16pt, dy: 8.66pt)[#tk("posterior_prob <- summary_mhmm_1", col: rgb("#003a4f"))#tk("$", col: rgb("#5e5e5e"))#tk("posterior_cluster_probabilities", col: rgb("#003a4f"))]
