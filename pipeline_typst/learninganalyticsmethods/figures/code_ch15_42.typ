// 原图：code/ch15_42.png（836×266px）；人工逐行录入的 R 代码/控制台输出。
// 页面按原图尺寸 × 0.36pt/px 还原；行距 33.0px、字号 11.9pt；RStudio 配色。
#set page(width: 300.96pt, height: 95.76pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 11.93pt, lang: "en")
#let tk(s, col: rgb("#003a4f")) = text(fill: col)[#raw(s)]
#place(top + left, dx: 2.16pt, dy: -1.31pt)[#tk("Closeness_In <- ", col: rgb("#003a4f"))#tk("closeness", col: rgb("#4658ab"))#tk("(DLT1, ", col: rgb("#003a4f"))#tk("mode", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("\"in\"", col: rgb("#20784d"))#tk(")", col: rgb("#003a4f"))]
#place(top + left, dx: 2.16pt, dy: 10.57pt)[#tk("Closeness_Out <- ", col: rgb("#003a4f"))#tk("closeness", col: rgb("#4658ab"))#tk("(DLT1, ", col: rgb("#003a4f"))#tk("mode", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("\"out\"", col: rgb("#20784d"))#tk(")", col: rgb("#003a4f"))]
#place(top + left, dx: 2.16pt, dy: 22.45pt)[#tk("Closeness_total <- ", col: rgb("#003a4f"))#tk("closeness", col: rgb("#4658ab"))#tk("(DLT1, ", col: rgb("#003a4f"))#tk("mode", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("\"total\"", col: rgb("#20784d"))#tk(")", col: rgb("#003a4f"))]
#place(top + left, dx: 1.80pt, dy: 46.21pt)[#tk("Betweenness <- ", col: rgb("#003a4f"))#tk("betweenness", col: rgb("#4658ab"))#tk("(DLT1)", col: rgb("#003a4f"))]
#place(top + left, dx: 1.80pt, dy: 58.09pt)[#tk("Eigen <- ", col: rgb("#003a4f"))#tk("eigen_centrality", col: rgb("#4658ab"))#tk("(DLT1)", col: rgb("#003a4f"))#tk("$", col: rgb("#5e5e5e"))#tk("vector", col: rgb("#003a4f"))]
#place(top + left, dx: 127.44pt, dy: 69.97pt)[#tk("Pagerank <- ", col: rgb("#003a4f"))#tk("page_rank", col: rgb("#4658ab"))#tk("(DLT1)", col: rgb("#003a4f"))#tk("$", col: rgb("#5e5e5e"))#tk("vector", col: rgb("#003a4f"))]
