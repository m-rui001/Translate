// 原图：code/ch13_17.png（790×66px）；人工逐行录入的 R 代码/控制台输出。
// 页面按原图尺寸 × 0.36pt/px 还原；行距 33.0px、字号 11.2pt；RStudio 配色。
#set page(width: 284.40pt, height: 23.76pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 11.16pt, lang: "en")
#let tk(s, col: rgb("#003a4f")) = text(fill: col)[#raw(s)]
#place(top + left, dx: 2.16pt, dy: -1.15pt)[#tk("Cuts <- ", col: rgb("#003a4f"))#tk("cutree", col: rgb("#4658ab"))#tk("(Clustered, ", col: rgb("#003a4f"))#tk("k", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("6", col: rgb("#cc0000"))#tk(")", col: rgb("#003a4f"))]
#place(top + left, dx: 1.80pt, dy: 10.73pt)[#tk("Groups <- ", col: rgb("#003a4f"))#tk("factor", col: rgb("#4658ab"))#tk("(Cuts, ", col: rgb("#003a4f"))#tk("labels", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("paste", col: rgb("#4658ab"))#tk("(", col: rgb("#003a4f"))#tk("\"Cluster\"", col: rgb("#20784d"))#tk(", ", col: rgb("#003a4f"))#tk("1", col: rgb("#cc0000"))#tk(":", col: rgb("#003a4f"))#tk("6", col: rgb("#cc0000"))#tk("))", col: rgb("#003a4f"))]
