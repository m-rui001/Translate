// 原图：code/ch13_40.png（900×189px）；人工逐行录入的 R 代码/控制台输出。
// 页面按原图尺寸 × 0.36pt/px 还原；行距 33.0px、字号 8.7pt；RStudio 配色。
#set page(width: 324.00pt, height: 68.04pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 8.71pt, lang: "en")
#let tk(s, col: rgb("#003a4f")) = text(fill: col)[#raw(s)]
#place(top + left, dx: 1.80pt, dy: -0.66pt)[#tk("init_mhmm_3 <- ", col: rgb("#003a4f"))#tk("build_mhmm", col: rgb("#4658ab"))#tk("(", col: rgb("#003a4f"))#tk("observations", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("list", col: rgb("#4658ab"))#tk("(eng_seq, ach_seq),", col: rgb("#003a4f"))]
#place(top + left, dx: 108.00pt, dy: 11.22pt)[#tk("initial_probs", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" mhmm_fit_i", col: rgb("#003a4f"))#tk("$", col: rgb("#5e5e5e"))#tk("model", col: rgb("#003a4f"))#tk("$", col: rgb("#5e5e5e"))#tk("initial_probs,", col: rgb("#003a4f"))]
#place(top + left, dx: 107.64pt, dy: 23.10pt)[#tk("transition_probs", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" mhmm_fit_i", col: rgb("#003a4f"))#tk("$", col: rgb("#5e5e5e"))#tk("model", col: rgb("#003a4f"))#tk("$", col: rgb("#5e5e5e"))#tk("transition_probs,", col: rgb("#003a4f"))]
#place(top + left, dx: 107.64pt, dy: 34.98pt)[#tk("emission_probs", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" mhmm_fit_i", col: rgb("#003a4f"))#tk("$", col: rgb("#5e5e5e"))#tk("model", col: rgb("#003a4f"))#tk("$", col: rgb("#5e5e5e"))#tk("emission_probs,", col: rgb("#003a4f"))]
#place(top + left, dx: 107.64pt, dy: 46.86pt)[#tk("data", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" cov_df,", col: rgb("#003a4f"))]
#place(top + left, dx: 107.64pt, dy: 58.74pt)[#tk("formula", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ~ Gender)", col: rgb("#003a4f"))]
