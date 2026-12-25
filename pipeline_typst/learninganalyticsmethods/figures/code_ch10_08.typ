// 原图：code/ch10_08.png（661×133px）。R 代码/输出截图重绘为矢量文本，逐行人工录入。
// 代码行配色沿用原图（正文 #003a4f、函数 #4658ab、字符串 #20784d、数字 #ac0000、注释 #5e5e5e）；输出行为黑色。
#set page(width: 237.96pt, height: 47.88pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 8.01pt)
#place(top + left, dx: 1.80pt, dy: 0.54pt)[#box[#text(fill: black)[#text(fill: rgb("#003a4f"), "sessioned_data")#text(fill: rgb("#003a4f"), " <- ")#text(fill: rgb("#003a4f"), "sessioned_data")#text(fill: rgb("#003a4f"), " |>")]]]
#place(top + left, dx: 11.88pt, dy: 12.42pt)[#box[#text(fill: black)[#text(fill: rgb("#4658ab"), "group_by")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#003a4f"), "user")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#003a4f"), "session_nr")#text(fill: rgb("#003a4f"), ") |>")]]]
#place(top + left, dx: 11.52pt, dy: 24.66pt)[#box[#text(fill: black)[#text(fill: rgb("#4658ab"), "mutate")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#003a4f"), "sequence")#text(fill: rgb("#003a4f"), " = ")#text(fill: rgb("#4658ab"), "seq_along")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#003a4f"), "session_nr")#text(fill: rgb("#003a4f"), ")) |>")]]]
#place(top + left, dx: 11.52pt, dy: 36.54pt)[#box[#text(fill: black)[#text(fill: rgb("#4658ab"), "mutate")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#003a4f"), "sequence_length")#text(fill: rgb("#003a4f"), " = ")#text(fill: rgb("#4658ab"), "length")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#003a4f"), "sequence")#text(fill: rgb("#003a4f"), "))")]]]
