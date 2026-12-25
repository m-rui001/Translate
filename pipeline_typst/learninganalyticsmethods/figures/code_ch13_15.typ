// 原图：code/ch13_15.png（893×233px）；人工逐行录入的 R 代码/控制台输出。
// 页面按原图尺寸 × 0.36pt/px 还原；行距 33.0px、字号 11.1pt；RStudio 配色。
#set page(width: 321.48pt, height: 83.88pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 11.12pt, lang: "en")
#let tk(s, col: rgb("#003a4f")) = text(fill: col)[#raw(s)]
#place(top + left, dx: 2.88pt, dy: -1.14pt)[#tk("channels <- ", col: rgb("#003a4f"))#tk("list", col: rgb("#4658ab"))#tk("(", col: rgb("#003a4f"))#tk("engagement", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" eng_seq, ", col: rgb("#003a4f"))#tk("achievement", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ach_seq)", col: rgb("#003a4f"))]
#place(top + left, dx: 1.80pt, dy: 22.62pt)[#tk("mc_dist <- ", col: rgb("#003a4f"))#tk("seqMD", col: rgb("#4658ab"))#tk("(channels,", col: rgb("#003a4f"))]
#place(top + left, dx: 91.44pt, dy: 34.50pt)[#tk("sm", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" sub_mats,", col: rgb("#003a4f"))]
#place(top + left, dx: 91.08pt, dy: 46.38pt)[#tk("what", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("\"diss\"", col: rgb("#20784d"))#tk(",", col: rgb("#003a4f"))]
#place(top + left, dx: 91.08pt, dy: 58.26pt)[#tk("method", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("\"OM\"", col: rgb("#20784d"))#tk(",", col: rgb("#003a4f"))]
#place(top + left, dx: 91.80pt, dy: 70.14pt)[#tk("cweight", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("c", col: rgb("#4658ab"))#tk("(", col: rgb("#003a4f"))#tk("1", col: rgb("#cc0000"))#tk(", ", col: rgb("#003a4f"))#tk("1", col: rgb("#cc0000"))#tk("))", col: rgb("#003a4f"))]
