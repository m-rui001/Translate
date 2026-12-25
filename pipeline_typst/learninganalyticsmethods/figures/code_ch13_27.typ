// 原图：code/ch13_27.png（500×410px）；人工逐行录入的 R 代码/控制台输出。
// 页面按原图尺寸 × 0.36pt/px 还原；行距 33.0px、字号 11.1pt；RStudio 配色。
#set page(width: 180.00pt, height: 147.60pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 11.05pt, lang: "en")
#let tk(s, col: rgb("#003a4f")) = text(fill: col)[#raw(s)]
#place(top + left, dx: 2.16pt, dy: -1.13pt)[#tk("plot", col: rgb("#4658ab"))#tk("(mhmm_fit", col: rgb("#003a4f"))#tk("$", col: rgb("#5e5e5e"))#tk("model,", col: rgb("#003a4f"))]
#place(top + left, dx: 28.44pt, dy: 10.75pt)[#tk("vertex.size", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("60", col: rgb("#cc0000"))#tk(",", col: rgb("#003a4f"))]
#place(top + left, dx: 28.80pt, dy: 22.63pt)[#tk("cpal", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" coloursM,", col: rgb("#003a4f"))]
#place(top + left, dx: 28.80pt, dy: 34.51pt)[#tk("label.color", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("\"black\"", col: rgb("#20784d"))#tk(",", col: rgb("#003a4f"))]
#place(top + left, dx: 28.44pt, dy: 46.39pt)[#tk("vertex.label.color", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("\"black\"", col: rgb("#20784d"))#tk(",", col: rgb("#003a4f"))]
#place(top + left, dx: 28.80pt, dy: 58.27pt)[#tk("edge.color", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("\"lightgray\"", col: rgb("#20784d"))#tk(",", col: rgb("#003a4f"))]
#place(top + left, dx: 28.80pt, dy: 70.15pt)[#tk("edge.label.color", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("\"black\"", col: rgb("#20784d"))#tk(",", col: rgb("#003a4f"))]
#place(top + left, dx: 28.08pt, dy: 82.03pt)[#tk("ncol.legend", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("1", col: rgb("#cc0000"))#tk(",", col: rgb("#003a4f"))]
#place(top + left, dx: 28.08pt, dy: 93.91pt)[#tk("ncol", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("3", col: rgb("#cc0000"))#tk(",", col: rgb("#003a4f"))]
#place(top + left, dx: 28.44pt, dy: 105.79pt)[#tk("rescale", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("FALSE", col: rgb("#8f5803"))#tk(",", col: rgb("#003a4f"))]
#place(top + left, dx: 28.80pt, dy: 117.67pt)[#tk("interactive", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("FALSE", col: rgb("#8f5803"))#tk(",", col: rgb("#003a4f"))]
#place(top + left, dx: 28.80pt, dy: 129.55pt)[#tk("combine.slices", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("0.05", col: rgb("#cc0000"))#tk(",", col: rgb("#003a4f"))]
#place(top + left, dx: 44.28pt, dy: 141.43pt)[#tk("interactive", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("FALSE", col: rgb("#8f5803"))#tk(")", col: rgb("#003a4f"))]
