// 原图：code/ch13_07.png（897×92px）；人工逐行录入的 R 代码/控制台输出。
// 页面按原图尺寸 × 0.36pt/px 还原；行距 22.3px、字号 10.4pt；RStudio 配色。
#set page(width: 322.92pt, height: 33.12pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 10.35pt, lang: "en")
#let tk(s, col: rgb("#003a4f")) = text(fill: col)[#raw(s)]
#place(top + left, dx: 1.80pt, dy: -0.99pt)[#tk("achievement_levels <- ", col: rgb("#003a4f"))#tk("c", col: rgb("#4658ab"))#tk("(", col: rgb("#003a4f"))#tk("\"High\"", col: rgb("#20784d"))#tk(", ", col: rgb("#003a4f"))#tk("\"Low\"", col: rgb("#20784d"))#tk(")", col: rgb("#003a4f"))]
#place(top + left, dx: 2.16pt, dy: 15.09pt)[#tk("coloursA <- ", col: rgb("#003a4f"))#tk("c", col: rgb("#4658ab"))#tk("(", col: rgb("#003a4f"))#tk("\"#003049\"", col: rgb("#20784d"))#tk(", ", col: rgb("#003a4f"))#tk("\"#F77F00\"", col: rgb("#20784d"))#tk(")", col: rgb("#003a4f"))]
#place(top + left, dx: 1.80pt, dy: 23.13pt)[#tk("ach_seq <- ", col: rgb("#003a4f"))#tk("seqdef", col: rgb("#4658ab"))#tk("(ach_seq_df , ", col: rgb("#003a4f"))#tk("2", col: rgb("#cc0000"))#tk(":", col: rgb("#003a4f"))#tk("9", col: rgb("#cc0000"))#tk(", ", col: rgb("#003a4f"))#tk("alphabet", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" achievement_levels, ", col: rgb("#003a4f"))#tk("cpal", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" coloursA)", col: rgb("#003a4f"))]
