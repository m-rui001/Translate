// 原图：code/ch13_16.png（833×31px）；人工逐行录入的 R 代码/控制台输出。
// 页面按原图尺寸 × 0.36pt/px 还原；行距 23.0px、字号 11.2pt；RStudio 配色。
#set page(width: 299.88pt, height: 11.16pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 11.20pt, lang: "en")
#let tk(s, col: rgb("#003a4f")) = text(fill: col)[#raw(s)]
#place(top + left, dx: 2.16pt, dy: -1.16pt)[#tk("Clustered <- ", col: rgb("#003a4f"))#tk("hclust", col: rgb("#4658ab"))#tk("(", col: rgb("#003a4f"))#tk("as.dist", col: rgb("#4658ab"))#tk("(mc_dist), ", col: rgb("#003a4f"))#tk("method", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("\"ward.D2\"", col: rgb("#20784d"))#tk(")", col: rgb("#003a4f"))]
