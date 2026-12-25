// 原图：code/ch13_38.png（556×133px）；人工逐行录入的 R 代码/控制台输出。
// 页面按原图尺寸 × 0.36pt/px 还原；行距 33.0px、字号 11.2pt；RStudio 配色。
#set page(width: 200.16pt, height: 47.88pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 11.19pt, lang: "en")
#let tk(s, col: rgb("#003a4f")) = text(fill: col)[#raw(s)]
#place(top + left, dx: 2.16pt, dy: -1.16pt)[#tk("cov_df <- df |>", col: rgb("#003a4f"))]
#place(top + left, dx: 12.24pt, dy: 10.72pt)[#tk("arrange", col: rgb("#4658ab"))#tk("(UserID, Sequence) |>", col: rgb("#003a4f"))]
#place(top + left, dx: 12.24pt, dy: 22.60pt)[#tk("filter", col: rgb("#4658ab"))#tk("(!", col: rgb("#003a4f"))#tk("duplicated", col: rgb("#4658ab"))#tk("(UserID)) |>", col: rgb("#003a4f"))]
#place(top + left, dx: 12.60pt, dy: 34.48pt)[#tk("select", col: rgb("#4658ab"))#tk("(Prev_grade, Attitude, Gender)", col: rgb("#003a4f"))]
