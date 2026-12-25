// 原图：code/ch13_50.png（660×298px）；人工逐行录入的 R 代码/控制台输出。
// 页面按原图尺寸 × 0.36pt/px 还原；行距 33.5px、字号 11.1pt；RStudio 配色。
#set page(width: 237.60pt, height: 107.28pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 11.08pt, lang: "en")
#let tk(s, col: rgb("#003a4f")) = text(fill: col)[#raw(s)]
#place(top + left, dx: 2.16pt, dy: -1.14pt)[#tk("mssplot", col: rgb("#4658ab"))#tk("(mhmm_fit_1", col: rgb("#003a4f"))#tk("$", col: rgb("#5e5e5e"))#tk("model,", col: rgb("#003a4f"))]
#place(top + left, dx: 43.92pt, dy: 10.92pt)[#tk("plots", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("\"both\"", col: rgb("#20784d"))#tk(",", col: rgb("#003a4f"))]
#place(top + left, dx: 44.28pt, dy: 22.98pt)[#tk("type", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("\"I\"", col: rgb("#20784d"))#tk(",", col: rgb("#003a4f"))]
#place(top + left, dx: 44.64pt, dy: 35.04pt)[#tk("sortv", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("\"mds.hidden\"", col: rgb("#20784d"))#tk(",", col: rgb("#003a4f"))]
#place(top + left, dx: 44.28pt, dy: 47.10pt)[#tk("yaxis", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("TRUE", col: rgb("#8f5803"))#tk(",", col: rgb("#003a4f"))]
#place(top + left, dx: 44.28pt, dy: 59.16pt)[#tk("with.legend", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("\"bottom\"", col: rgb("#20784d"))#tk(",", col: rgb("#003a4f"))]
#place(top + left, dx: 43.92pt, dy: 71.22pt)[#tk("ncol.legend", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("1", col: rgb("#cc0000"))#tk(",", col: rgb("#003a4f"))]
#place(top + left, dx: 44.64pt, dy: 83.28pt)[#tk("cex.title", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("0.8", col: rgb("#cc0000"))#tk(",", col: rgb("#003a4f"))]
#place(top + left, dx: 43.92pt, dy: 95.34pt)[#tk("hidden.states.colors", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" HIDDEN_STATES)", col: rgb("#003a4f"))]
