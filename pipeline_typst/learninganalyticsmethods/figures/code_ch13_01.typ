// 原图：code/ch13_01.png（353×167px）；人工逐行录入的 R 代码/控制台输出。
// 页面按原图尺寸 × 0.36pt/px 还原；行距 33.0px、字号 3.4pt；RStudio 配色。
#set page(width: 127.08pt, height: 60.12pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 3.40pt, lang: "en")
#let tk(s, col: rgb("#003a4f")) = text(fill: col)[#raw(s)]
#place(top + left, dx: 1.80pt, dy: 0.40pt)[#tk("library", col: rgb("#4658ab"))#tk("(rio)", col: rgb("#003a4f"))]
#place(top + left, dx: 1.80pt, dy: 12.28pt)[#tk("URL <- ", col: rgb("#003a4f"))#tk("\"https://raw.githubusercontent.com/lpem/seq-multichannel/main/ch13/data/\"", col: rgb("#20784d"))]
#place(top + left, dx: 1.80pt, dy: 24.16pt)[#tk("df <- ", col: rgb("#003a4f"))#tk("import", col: rgb("#4658ab"))#tk("(", col: rgb("#003a4f"))#tk("paste0", col: rgb("#4658ab"))#tk("(URL, ", col: rgb("#003a4f"))#tk("\"ch13_data.xlsx\"", col: rgb("#20784d"))#tk("))", col: rgb("#003a4f"))]
#place(top + left, dx: 1.80pt, dy: 36.04pt)[#tk("df", col: rgb("#003a4f"))#tk("$", col: rgb("#5e5e5e"))#tk("eng_1", col: rgb("#003a4f"))]
#place(top + left, dx: 1.80pt, dy: 47.92pt)[#tk("df", col: rgb("#003a4f"))#tk("$", col: rgb("#5e5e5e"))#tk("ach_1", col: rgb("#003a4f"))]
