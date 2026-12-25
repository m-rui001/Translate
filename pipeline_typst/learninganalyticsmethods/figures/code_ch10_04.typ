// 原图：code/ch10_04.png（489×84px）。R 代码/输出截图重绘为矢量文本，逐行人工录入。
// 代码行配色沿用原图（正文 #003a4f、函数 #4658ab、字符串 #20784d、数字 #ac0000、注释 #5e5e5e）；输出行为黑色。
#set page(width: 176.04pt, height: 30.24pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 6.75pt)
#place(top + left, dx: 1.80pt, dy: 0.54pt)[#box[#text(fill: black)[#text(fill: rgb("#003a4f"), "sessioned_data")#text(fill: rgb("#003a4f"), " <- ")#text(fill: rgb("#003a4f"), "Seqdatas")#text(fill: rgb("#003a4f"), " |>")]]]
#place(top + left, dx: 6.12pt, dy: 9.90pt)[#box[#text(fill: black)[#text(fill: rgb("#4658ab"), "arrange")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#003a4f"), "timecreated")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#003a4f"), "user")#text(fill: rgb("#003a4f"), ") |> ")#text(fill: rgb("#5e5e5e"), "# Step 1")]]]
#place(top + left, dx: 5.76pt, dy: 19.98pt)[#box[#text(fill: black)[#text(fill: rgb("#4658ab"), "group_by")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#003a4f"), "user")#text(fill: rgb("#003a4f"), ") |> ")#text(fill: rgb("#5e5e5e"), "# Step 2")]]]
