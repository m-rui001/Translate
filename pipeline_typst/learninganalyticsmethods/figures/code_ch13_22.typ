// 原图：code/ch13_22.png（890×64px）；人工逐行录入的 R 代码/控制台输出。
// 页面按原图尺寸 × 0.36pt/px 还原；行距 37.6px、字号 11.1pt；RStudio 配色。
#set page(width: 320.40pt, height: 23.04pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 11.12pt, lang: "en")
#let tk(s, col: rgb("#003a4f")) = text(fill: col)[#raw(s)]
#place(top + left, dx: 2.16pt, dy: -1.14pt)[#tk("init_mhmm <- ", col: rgb("#003a4f"))#tk("build_mhmm", col: rgb("#4658ab"))#tk("(", col: rgb("#003a4f"))#tk("observations", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("list", col: rgb("#4658ab"))#tk("(eng_seq,ach_seq),", col: rgb("#003a4f"))]
#place(top + left, dx: 127.08pt, dy: 12.41pt)[#tk("n_states", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("c", col: rgb("#4658ab"))#tk("(", col: rgb("#003a4f"))#tk("2", col: rgb("#cc0000"))#tk(", ", col: rgb("#003a4f"))#tk("2", col: rgb("#cc0000"))#tk(", ", col: rgb("#003a4f"))#tk("2", col: rgb("#cc0000"))#tk("))", col: rgb("#003a4f"))]
