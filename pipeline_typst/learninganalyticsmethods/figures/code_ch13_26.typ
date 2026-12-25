// 原图：code/ch13_26.png（863×397px）；人工逐行录入的 R 代码/控制台输出。
// 页面按原图尺寸 × 0.36pt/px 还原；行距 33.0px、字号 11.1pt；RStudio 配色。
#set page(width: 310.68pt, height: 142.92pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 11.09pt, lang: "en")
#let tk(s, col: rgb("#003a4f")) = text(fill: col)[#raw(s)]
#place(top + left, dx: 2.16pt, dy: -1.14pt)[#tk("HIDDEN_STATES <- ", col: rgb("#003a4f"))#tk("c", col: rgb("#4658ab"))#tk("(", col: rgb("#003a4f"))#tk("\"darkred\"", col: rgb("#20784d"))#tk(", ", col: rgb("#003a4f"))#tk("\"pink\"", col: rgb("#20784d"))#tk(", ", col: rgb("#003a4f"))#tk("\"darkblue\"", col: rgb("#20784d"))#tk(", ", col: rgb("#003a4f"))#tk("\"purple\"", col: rgb("#20784d"))#tk(",", col: rgb("#003a4f"))]
#place(top + left, dx: 102.60pt, dy: 10.74pt)[#tk("\"lightgoldenrod1\"", col: rgb("#20784d"))#tk(", ", col: rgb("#003a4f"))#tk("\"orange\"", col: rgb("#20784d"))#tk(")", col: rgb("#003a4f"))]
#place(top + left, dx: 2.16pt, dy: 34.50pt)[#tk("mssplot", col: rgb("#4658ab"))#tk("(mhmm_fit", col: rgb("#003a4f"))#tk("$", col: rgb("#5e5e5e"))#tk("model,", col: rgb("#003a4f"))]
#place(top + left, dx: 44.28pt, dy: 46.38pt)[#tk("plots", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("\"both\"", col: rgb("#20784d"))#tk(",", col: rgb("#003a4f"))]
#place(top + left, dx: 44.28pt, dy: 58.26pt)[#tk("type", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("\"I\"", col: rgb("#20784d"))#tk(",", col: rgb("#003a4f"))]
#place(top + left, dx: 44.64pt, dy: 70.14pt)[#tk("sortv", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("\"mds.hidden\"", col: rgb("#20784d"))#tk(",", col: rgb("#003a4f"))]
#place(top + left, dx: 44.28pt, dy: 82.02pt)[#tk("yaxis", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("TRUE", col: rgb("#8f5803"))#tk(",", col: rgb("#003a4f"))]
#place(top + left, dx: 43.92pt, dy: 93.90pt)[#tk("with.legend", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("\"bottom\"", col: rgb("#20784d"))#tk(",", col: rgb("#003a4f"))]
#place(top + left, dx: 43.92pt, dy: 105.78pt)[#tk("ncol.legend", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("1", col: rgb("#cc0000"))#tk(",", col: rgb("#003a4f"))]
#place(top + left, dx: 44.64pt, dy: 117.66pt)[#tk("cex.title", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("1.3", col: rgb("#cc0000"))#tk(",", col: rgb("#003a4f"))]
#place(top + left, dx: 43.92pt, dy: 129.54pt)[#tk("hidden.states.colors", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" HIDDEN_STATES)", col: rgb("#003a4f"))]
