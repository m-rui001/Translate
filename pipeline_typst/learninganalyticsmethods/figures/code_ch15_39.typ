// 原图：code/ch15_39.png（776×200px）；人工逐行录入的 R 代码/控制台输出。
// 页面按原图尺寸 × 0.36pt/px 还原；行距 33.0px、字号 11.2pt；RStudio 配色。
#set page(width: 279.36pt, height: 72.00pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 11.20pt, lang: "en")
#let tk(s, col: rgb("#003a4f")) = text(fill: col)[#raw(s)]
#place(top + left, dx: 2.88pt, dy: -1.16pt)[#tk("InStrength <- ", col: rgb("#003a4f"))#tk("graph.strength", col: rgb("#4658ab"))#tk("(DLT1, ", col: rgb("#003a4f"))#tk("mode", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("\"in\"", col: rgb("#20784d"))#tk(")", col: rgb("#003a4f"))]
#place(top + left, dx: 2.52pt, dy: 10.72pt)[#tk("OutStrength <- ", col: rgb("#003a4f"))#tk("graph.strength", col: rgb("#4658ab"))#tk("(DLT1, ", col: rgb("#003a4f"))#tk("mode", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("\"out\"", col: rgb("#20784d"))#tk(")", col: rgb("#003a4f"))]
#place(top + left, dx: 2.52pt, dy: 22.60pt)[#tk("Strength <- ", col: rgb("#003a4f"))#tk("graph.strength", col: rgb("#4658ab"))#tk("(DLT1, ", col: rgb("#003a4f"))#tk("mode", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("\"total\"", col: rgb("#20784d"))#tk(")", col: rgb("#003a4f"))]
#place(top + left, dx: 2.52pt, dy: 34.48pt)[#tk("Strength_df <- tibble::", col: rgb("#003a4f"))#tk("tibble", col: rgb("#4658ab"))#tk("(", col: rgb("#003a4f"))#tk("name", col: rgb("#667320"))#tk(" ", col: rgb("#003a4f"))#tk("=", col: rgb("#5e5e5e"))#tk(" ", col: rgb("#003a4f"))#tk("V", col: rgb("#4658ab"))#tk("(DLT1)", col: rgb("#003a4f"))#tk("$", col: rgb("#5e5e5e"))#tk("name,", col: rgb("#003a4f"))]
#place(top + left, dx: 85.68pt, dy: 46.36pt)[#tk("InStrength, OutStrength, Strength)", col: rgb("#003a4f"))]
#place(top + left, dx: 2.16pt, dy: 58.24pt)[#tk("print", col: rgb("#4658ab"))#tk("(Strength_df)", col: rgb("#003a4f"))]
