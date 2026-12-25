// 原图：code/ch13_56.png（867×66px）；人工逐行录入的 R 代码/控制台输出。
// 页面按原图尺寸 × 0.36pt/px 还原；行距 33.0px、字号 11.2pt；RStudio 配色。
#set page(width: 312.12pt, height: 23.76pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 11.18pt, lang: "en")
#let tk(s, col: rgb("#003a4f")) = text(fill: col)[#raw(s)]
#place(top + left, dx: 2.88pt, dy: -1.16pt)[#tk("cluster_assignments <- summary_mhmm_1", col: rgb("#003a4f"))#tk("$", col: rgb("#5e5e5e"))#tk("most_probable_cluster", col: rgb("#003a4f"))]
#place(top + left, dx: 2.16pt, dy: 10.72pt)[#tk("head", col: rgb("#4658ab"))#tk("(cluster_assignments, ", col: rgb("#003a4f"))#tk("5", col: rgb("#cc0000"))#tk(")", col: rgb("#003a4f"))]
