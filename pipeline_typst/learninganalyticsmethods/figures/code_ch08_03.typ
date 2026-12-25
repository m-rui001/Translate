// 原图：code/ch08_03.png（702×166px）。R 代码/输出截图重绘为矢量文本，逐行人工录入。
// 代码行配色沿用原图（正文 #003a4f、函数 #4658ab、字符串 #20784d、数字 #ac0000、注释 #5e5e5e）；输出行为黑色。
#set page(width: 252.72pt, height: 59.76pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 8.03pt)
#place(top + left, dy: 2.16pt, dx: 2.16pt, rect(width: 6.48pt, height: 5.40pt, fill: rgb("#2d5d6e"), stroke: none))
#place(top + left, dy: 14.04pt, dx: 1.80pt, rect(width: 6.48pt, height: 6.48pt, fill: rgb("#8fa8b2"), stroke: none))
#place(top + left, dy: 50.04pt, dx: 1.80pt, rect(width: 6.48pt, height: 6.48pt, fill: rgb("#8fa8b2"), stroke: none))
#place(top + left, dx: 1.80pt, dy: 0.54pt)[#box[#text(font: "Courier New")[#text(fill: rgb("#003a4f"), "demog")#text(fill: rgb("#003a4f"), " <- ")#text(fill: rgb("#4658ab"), "import")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#4658ab"), "paste0")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#003a4f"), "URL")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#20784d"), "\"DLT1%20Nodes.csv\"")#text(fill: rgb("#003a4f"), "))")]]]
#place(top + left, dx: 1.80pt, dy: 12.42pt)[#box[#text(font: "Courier New")[#text(fill: rgb("#003a4f"), "demog")#text(fill: rgb("#003a4f"), " <- ")#text(fill: rgb("#003a4f"), "demog")#text(fill: rgb("#003a4f"), " |>")]]]
#place(top + left, dx: 12.60pt, dy: 24.66pt)[#box[#text(font: "Courier New")[#text(fill: rgb("#4658ab"), "select")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#003a4f"), "UID")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#003a4f"), "experience")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#003a4f"), "gender")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#003a4f"), "region")#text(fill: rgb("#003a4f"), ") |>")]]]
#place(top + left, dx: 11.88pt, dy: 36.54pt)[#box[#text(font: "Courier New")[#text(fill: rgb("#4658ab"), "mutate_at")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#4658ab"), "vars")#text(fill: rgb("#003a4f"), "(-")#text(fill: rgb("#003a4f"), "UID")#text(fill: rgb("#003a4f"), "), ")#text(fill: rgb("#003a4f"), "as.factor")#text(fill: rgb("#003a4f"), ")")]]]
#place(top + left, dx: 1.80pt, dy: 49.14pt)[#box[#text(font: "Courier New")[#text(fill: rgb("#003a4f"), "demog")]]]
