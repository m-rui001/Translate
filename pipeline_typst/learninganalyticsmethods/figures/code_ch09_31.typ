// 原图：code/ch09_31.png（870×176px）。R 代码/输出截图重绘为矢量文本，逐行人工录入。
// 代码行配色沿用原图（正文 #003a4f、函数 #4658ab、字符串 #20784d、数字 #ac0000、注释 #5e5e5e）；输出行为黑色。
#set page(width: 313.20pt, height: 63.36pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 6.20pt)
#place(top + left, dx: 1.80pt, dy: 0.18pt)[#box[#text(font: "Courier New", fill: black, "# Average posterior probabilities by cluster:")]]
#place(top + left, dx: 1.80pt, dy: 9.54pt)[#box[#text(font: "Courier New")[#text(fill: rgb("#003a4f"), "df_AvePP")#text(fill: rgb("#003a4f"), " <- ")#text(fill: rgb("#4658ab"), "data.frame")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#003a4f"), "clusters")#text(fill: rgb("#003a4f"), " = ")#text(fill: rgb("#4658ab"), "as.factor")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#003a4f"), "clusters")#text(fill: rgb("#003a4f"), "), ")#text(fill: rgb("#003a4f"), "pp")#text(fill: rgb("#003a4f"), " = ")#text(fill: rgb("#003a4f"), "probs_map")#text(fill: rgb("#003a4f"), ")")]]]
#place(top + left, dx: 1.80pt, dy: 29.70pt)[#box[#text(font: "Courier New")[#text(fill: rgb("#003a4f"), "df_AvePP")#text(fill: rgb("#003a4f"), " |>")]]]
#place(top + left, dx: 10.80pt, dy: 39.42pt)[#box[#text(font: "Courier New")[#text(fill: rgb("#4658ab"), "group_by")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#003a4f"), "clusters")#text(fill: rgb("#003a4f"), ") |>")]]]
#place(top + left, dx: 11.16pt, dy: 49.14pt)[#box[#text(font: "Courier New")[#text(fill: rgb("#4658ab"), "summarise")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#003a4f"), "count")#text(fill: rgb("#003a4f"), " = ")#text(fill: rgb("#4658ab"), "n")#text(fill: rgb("#003a4f"), "(),")]]]
#place(top + left, dx: 54.72pt, dy: 59.22pt)[#box[#text(font: "Courier New")[#text(fill: rgb("#003a4f"), "mean")#text(fill: rgb("#003a4f"), " = ")#text(fill: rgb("#4658ab"), "mean")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#003a4f"), "pp")#text(fill: rgb("#003a4f"), "))")]]]
