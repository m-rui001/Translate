// 原图：code/ch15_19.png（889×168px）；人工逐行录入的 R 代码/控制台输出。
// 页面按原图尺寸 × 0.36pt/px 还原；行距 28.0px、字号 23.2pt；RStudio 配色。
#set page(width: 320.04pt, height: 60.48pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 23.20pt, lang: "en")
#let tk(s, col: rgb("#003a4f")) = text(fill: col)[#raw(s)]
#place(top + left, dx: 2.16pt, dy: -3.56pt)[#tk("Degree_cent <- ", col: rgb("#003a4f"))#tk("centr_degree", col: rgb("#4658ab"))#tk("(DLT1, ", col: rgb("#003a4f"))#tk("mode", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("\"total\"", col: rgb("#20784d"))#tk(",", col: rgb("#003a4f"))]
#place(top + left, dx: 1.80pt, dy: 6.52pt)[#tk("normalized", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("TRUE", col: rgb("#8f5803"))#tk(")", col: rgb("#003a4f"))]
#place(top + left, dx: 2.16pt, dy: 16.60pt)[#tk("InDegree_cent <- ", col: rgb("#003a4f"))#tk("centr_degree", col: rgb("#4658ab"))#tk("(DLT1, ", col: rgb("#003a4f"))#tk("mode", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("\"in\"", col: rgb("#20784d"))#tk(",", col: rgb("#003a4f"))]
#place(top + left, dx: 1.80pt, dy: 26.68pt)[#tk("normalized", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("TRUE", col: rgb("#8f5803"))#tk(")", col: rgb("#003a4f"))]
#place(top + left, dx: 2.16pt, dy: 36.76pt)[#tk("OutDegree_cent <- ", col: rgb("#003a4f"))#tk("centr_degree", col: rgb("#4658ab"))#tk("(DLT1, ", col: rgb("#003a4f"))#tk("mode", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("\"out\"", col: rgb("#20784d"))#tk(",", col: rgb("#003a4f"))]
#place(top + left, dx: 1.80pt, dy: 46.84pt)[#tk("normalized", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("TRUE", col: rgb("#8f5803"))#tk(")", col: rgb("#003a4f"))]
