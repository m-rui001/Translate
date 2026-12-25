// 原图：code/ch13_29.png（873×223px）；人工逐行录入的 R 代码/控制台输出。
// 页面按原图尺寸 × 0.36pt/px 还原；行距 28.0px、字号 10.3pt；RStudio 配色。
#set page(width: 314.28pt, height: 80.28pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 10.26pt, lang: "en")
#let tk(s, col: rgb("#003a4f")) = text(fill: col)[#raw(s)]
#place(top + left, dx: 1.80pt, dy: -0.97pt)[#tk("set.seed", col: rgb("#4658ab"))#tk("(", col: rgb("#003a4f"))#tk("2294", col: rgb("#cc0000"))#tk(")", col: rgb("#003a4f"))]
#place(top + left, dx: 1.80pt, dy: 9.11pt)[#tk("init_emission_probs <- ", col: rgb("#003a4f"))#tk("list", col: rgb("#4658ab"))#tk("(", col: rgb("#003a4f"))#tk("list", col: rgb("#4658ab"))#tk("(emission_probs, emission_probs),", col: rgb("#003a4f"))]
#place(top + left, dx: 136.80pt, dy: 19.19pt)[#tk("list", col: rgb("#4658ab"))#tk("(emission_probs, emission_probs),", col: rgb("#003a4f"))]
#place(top + left, dx: 136.80pt, dy: 29.27pt)[#tk("list", col: rgb("#4658ab"))#tk("(emission_probs, emission_probs))", col: rgb("#003a4f"))]
#place(top + left, dx: 1.80pt, dy: 39.35pt)[#tk("init_mhmm_i <- ", col: rgb("#003a4f"))#tk("build_mhmm", col: rgb("#4658ab"))#tk("(", col: rgb("#003a4f"))#tk("observations", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("list", col: rgb("#4658ab"))#tk("(eng_seq, ach_seq),", col: rgb("#003a4f"))]
#place(top + left, dx: 127.08pt, dy: 49.43pt)[#tk("initial_probs", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" initial_probs,", col: rgb("#003a4f"))]
#place(top + left, dx: 126.72pt, dy: 59.51pt)[#tk("transition_probs", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" transition_probs,", col: rgb("#003a4f"))]
#place(top + left, dx: 126.72pt, dy: 69.59pt)[#tk("emission_probs", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" init_emission_probs)", col: rgb("#003a4f"))]
