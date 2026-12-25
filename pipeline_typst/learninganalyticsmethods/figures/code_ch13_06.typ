// 原图：code/ch13_06.png（904×47px）；人工逐行录入的 R 代码/控制台输出。
// 页面按原图尺寸 × 0.36pt/px 还原；行距 22.0px、字号 8.1pt；RStudio 配色。
#set page(width: 325.44pt, height: 16.92pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 8.07pt, lang: "en")
#let tk(s, col: rgb("#003a4f")) = text(fill: col)[#raw(s)]
#place(top + left, dx: 1.80pt, dy: -0.53pt)[#tk("ach_seq_df <- df |> ", col: rgb("#003a4f"))#tk("arrange", col: rgb("#4658ab"))#tk("(UserID,Sequence) |>", col: rgb("#003a4f"))]
#place(top + left, dx: 9.36pt, dy: 7.39pt)[#tk("pivot_wider", col: rgb("#4658ab"))#tk("(", col: rgb("#003a4f"))#tk("id_cols", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("\"UserID\"", col: rgb("#20784d"))#tk(", ", col: rgb("#003a4f"))#tk("names_from", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("\"Sequence\"", col: rgb("#20784d"))#tk(", ", col: rgb("#003a4f"))#tk("values_from", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk("\"Achievement\"", col: rgb("#20784d"))#tk(")", col: rgb("#003a4f"))]
