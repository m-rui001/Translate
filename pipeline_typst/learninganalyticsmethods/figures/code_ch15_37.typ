// 原图：code/ch15_37.png（790×100px）；人工逐行录入的 R 代码/控制台输出。
// 页面按原图尺寸 × 0.36pt/px 还原；行距 33.0px、字号 13.1pt；RStudio 配色。
#set page(width: 284.40pt, height: 36.00pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 13.06pt, lang: "en")
#let tk(s, col: rgb("#003a4f")) = text(fill: col)[#raw(s)]
#place(top + left, dx: 1.80pt, dy: -1.53pt)[#tk("Degree_df <- tibble::", col: rgb("#003a4f"))#tk("tibble", col: rgb("#4658ab"))#tk("(", col: rgb("#003a4f"))#tk("name", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("V", col: rgb("#4658ab"))#tk("(DLT1)", col: rgb("#003a4f"))#tk("$", col: rgb("#5e5e5e"))#tk("name,", col: rgb("#003a4f"))]
#place(top + left, dx: 27.72pt, dy: 10.35pt)[#tk("InDegree, OutDegree, Degree)", col: rgb("#003a4f"))]
#place(top + left, dx: 27.72pt, dy: 22.23pt)[#tk("print", col: rgb("#4658ab"))#tk("(Degree_df)", col: rgb("#003a4f"))]
