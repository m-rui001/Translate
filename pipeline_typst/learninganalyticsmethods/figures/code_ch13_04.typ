// 原图：code/ch13_04.png（900×70px）；人工逐行录入的 R 代码/控制台输出。
// 页面按原图尺寸 × 0.36pt/px 还原；行距 22.0px、字号 8.5pt；RStudio 配色。
#set page(width: 324.00pt, height: 25.20pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 8.51pt, lang: "en")
#let tk(s, col: rgb("#003a4f")) = text(fill: col)[#raw(s)]
#place(top + left, dx: 2.16pt, dy: -0.62pt)[#tk("engagement_levels <- ", col: rgb("#003a4f"))#tk("c", col: rgb("#4658ab"))#tk("(", col: rgb("#003a4f"))#tk("\"Active\"", col: rgb("#20784d"))#tk(", ", col: rgb("#003a4f"))#tk("\"Average\"", col: rgb("#20784d"))#tk(", ", col: rgb("#003a4f"))#tk("\"Disengaged\"", col: rgb("#20784d"))#tk(")", col: rgb("#003a4f"))]
#place(top + left, dx: 2.16pt, dy: 7.30pt)[#tk("colours <- ", col: rgb("#003a4f"))#tk("c", col: rgb("#4658ab"))#tk("(", col: rgb("#003a4f"))#tk("\"#28a41f\"", col: rgb("#20784d"))#tk(", ", col: rgb("#003a4f"))#tk("\"#FFDF3C\"", col: rgb("#20784d"))#tk(", ", col: rgb("#003a4f"))#tk("\"#e01a4f\"", col: rgb("#20784d"))#tk(")", col: rgb("#003a4f"))]
#place(top + left, dx: 2.16pt, dy: 15.22pt)[#tk("eng_seq <- ", col: rgb("#003a4f"))#tk("seqdef", col: rgb("#4658ab"))#tk("(eng_seq_df , ", col: rgb("#003a4f"))#tk("2", col: rgb("#cc0000"))#tk(":", col: rgb("#003a4f"))#tk("9", col: rgb("#cc0000"))#tk(", ", col: rgb("#003a4f"))#tk("alphabet", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" engagement_levels, ", col: rgb("#003a4f"))#tk("cpal", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" colours)", col: rgb("#003a4f"))]
