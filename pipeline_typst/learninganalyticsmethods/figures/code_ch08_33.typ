// 原图：code/ch08_33.png（775×167px）。R 代码/输出截图重绘为矢量文本，逐行人工录入。
// 代码行配色沿用原图（正文 #003a4f、函数 #4658ab、字符串 #20784d、数字 #ac0000、注释 #5e5e5e）；输出行为黑色。
#set page(width: 279.00pt, height: 60.12pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 8.49pt)
#place(top + left, dy: 2.16pt, dx: 2.16pt, rect(width: 3.60pt, height: 5.40pt, fill: rgb("#2d5d6e"), stroke: none))
#place(top + left, dy: 26.28pt, dx: 4.68pt, rect(width: 1.08pt, height: 1.80pt, fill: rgb("#e7ecee"), stroke: none))
#place(top + left, dy: 28.80pt, dx: 1.80pt, rect(width: 3.96pt, height: 2.88pt, fill: rgb("#184d60"), stroke: none))
#place(top + left, dy: 50.40pt, dx: 4.68pt, rect(width: 1.08pt, height: 1.80pt, fill: rgb("#e7ecee"), stroke: none))
#place(top + left, dy: 52.92pt, dx: 1.80pt, rect(width: 3.96pt, height: 2.88pt, fill: rgb("#184d60"), stroke: none))
#place(top + left, dx: 1.80pt, dy: 0.54pt)[#box[#text(font: "Courier New")[#text(fill: rgb("#003a4f"), "dist_euclidean")#text(fill: rgb("#003a4f"), " <- ")#text(fill: rgb("#4658ab"), "dist")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#003a4f"), "sdf")#text(fill: rgb("#003a4f"), ")")]]]
#place(top + left, dx: 1.80pt, dy: 24.66pt)[#box[#text(font: "Courier New")[#text(fill: rgb("#003a4f"), "dist_manhattan")#text(fill: rgb("#003a4f"), " <- ")#text(fill: rgb("#4658ab"), "dist")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#003a4f"), "sdf")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#667320"), "method")#text(fill: rgb("#003a4f"), "=")#text(fill: rgb("#20784d"), "\"manhattan\"")#text(fill: rgb("#003a4f"), ")")]]]
#place(top + left, dx: 1.80pt, dy: 48.78pt)[#box[#text(font: "Courier New")[#text(fill: rgb("#003a4f"), "dist_minkowski3")#text(fill: rgb("#003a4f"), " <- ")#text(fill: rgb("#4658ab"), "dist")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#003a4f"), "sdf")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#667320"), "method")#text(fill: rgb("#003a4f"), "=")#text(fill: rgb("#20784d"), "\"minkowski\"")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#667320"), "p")#text(fill: rgb("#003a4f"), "=")#text(fill: rgb("#ac0000"), "3")#text(fill: rgb("#003a4f"), ")")]]]
