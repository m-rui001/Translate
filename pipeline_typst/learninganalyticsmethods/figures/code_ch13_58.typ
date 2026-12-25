// 原图：code/ch13_58.png（750×96px）；人工逐行录入的 R 代码/控制台输出。
// 页面按原图尺寸 × 0.36pt/px 还原；行距 34.0px、字号 11.2pt；RStudio 配色。
#set page(width: 270.00pt, height: 34.56pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 11.19pt, lang: "en")
#let tk(s, col: rgb("#003a4f")) = text(fill: col)[#raw(s)]
#place(top + left, dx: 2.16pt, dy: -1.16pt)[#tk("df", col: rgb("#003a4f"))#tk("$", col: rgb("#5e5e5e"))#tk("HiddenState <- ", col: rgb("#003a4f"))#tk("hidden_paths", col: rgb("#4658ab"))#tk("(mhmm_fit_1", col: rgb("#003a4f"))#tk("$", col: rgb("#5e5e5e"))#tk("model) |>", col: rgb("#003a4f"))]
#place(top + left, dx: 12.60pt, dy: 11.08pt)[#tk("pivot_longer", col: rgb("#4658ab"))#tk("(", col: rgb("#003a4f"))#tk("everything", col: rgb("#4658ab"))#tk("()) |> ", col: rgb("#003a4f"))#tk("pull", col: rgb("#4658ab"))#tk("(value)", col: rgb("#003a4f"))]
#place(top + left, dx: 2.16pt, dy: 23.32pt)[#tk("head", col: rgb("#4658ab"))#tk("(df", col: rgb("#003a4f"))#tk("$", col: rgb("#5e5e5e"))#tk("HiddenState)", col: rgb("#003a4f"))]
