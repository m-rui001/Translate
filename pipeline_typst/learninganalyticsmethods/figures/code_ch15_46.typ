// 原图：code/ch15_46.png（794×133px）；人工逐行录入的 R 代码/控制台输出。
// 页面按原图尺寸 × 0.36pt/px 还原；行距 34.0px、字号 9.4pt；RStudio 配色。
#set page(width: 285.84pt, height: 47.88pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 9.40pt, lang: "en")
#let tk(s, col: rgb("#003a4f")) = text(fill: col)[#raw(s)]
#place(top + left, dx: 2.52pt, dy: -0.80pt)[#tk("Centdf <- tibble::", col: rgb("#003a4f"))#tk("tibble", col: rgb("#4658ab"))#tk("(", col: rgb("#003a4f"))#tk("name", col: rgb("#667320"))#tk("=", col: rgb("#5e5e5e"))#tk("V", col: rgb("#4658ab"))#tk("(DLT1)", col: rgb("#003a4f"))#tk("$", col: rgb("#5e5e5e"))#tk("name,", col: rgb("#003a4f"))]
#place(top + left, dx: 2.16pt, dy: 11.44pt)[#tk("Closeness_In, Closeness_Out, Closeness_total,", col: rgb("#003a4f"))]
#place(top + left, dx: 2.16pt, dy: 23.68pt)[#tk("Betweenness, Eigen, Pagerank, Diffusion.degree,", col: rgb("#003a4f"))]
#place(top + left, dx: 2.88pt, dy: 35.92pt)[#tk("Cross_clique_connectivity)", col: rgb("#003a4f"))#tk("print", col: rgb("#4658ab"))#tk("(Centdf)", col: rgb("#003a4f"))]
