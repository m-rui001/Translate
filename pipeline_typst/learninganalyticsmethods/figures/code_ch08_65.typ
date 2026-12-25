// 原图：code/ch08_65.png（647×233px）。R 代码/输出截图重绘为矢量文本，逐行人工录入。
// 代码行配色沿用原图（正文 #003a4f、函数 #4658ab、字符串 #20784d、数字 #ac0000、注释 #5e5e5e）；输出行为黑色。
#set page(width: 232.92pt, height: 83.88pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 6.37pt)
#place(top + left, dy: 2.16pt, dx: 1.80pt, rect(width: 6.84pt, height: 6.48pt, fill: rgb("#8fa8b2"), stroke: none))
#place(top + left, dx: 1.80pt, dy: 0.54pt)[#box[#text(font: "Courier New")[#text(fill: rgb("#003a4f"), "df")#text(fill: rgb("#003a4f"), " |>")]]]
#place(top + left, dx: 12.24pt, dy: 12.42pt)[#box[#text(font: "Courier New")[#text(fill: rgb("#4658ab"), "group_by")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#667320"), "clusters")#text(fill: rgb("#003a4f"), "=")#text(fill: rgb("#003a4f"), "final_pam")#text(fill: rgb("#5e5e5e"), "$")#text(fill: rgb("#003a4f"), "clustering")#text(fill: rgb("#003a4f"), ") |>")]]]
#place(top + left, dx: 12.60pt, dy: 24.66pt)[#box[#text(font: "Courier New")[#text(fill: rgb("#4658ab"), "select")#text(fill: rgb("#003a4f"), "(-")#text(fill: rgb("#003a4f"), "name")#text(fill: rgb("#003a4f"), ") |>")]]]
#place(top + left, dx: 12.60pt, dy: 36.54pt)[#box[#text(font: "Courier New")[#text(fill: rgb("#4658ab"), "summarise_all")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#003a4f"), "mean")#text(fill: rgb("#003a4f"), ") |>")]]]
#place(top + left, dx: 11.88pt, dy: 48.42pt)[#box[#text(font: "Courier New")[#text(fill: rgb("#4658ab"), "mutate_if")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#003a4f"), "is.numeric")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#003a4f"), "round")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#ac0000"), "2")#text(fill: rgb("#003a4f"), ") |>")]]]
#place(top + left, dx: 11.88pt, dy: 60.66pt)[#box[#text(font: "Courier New")[#text(fill: rgb("#4658ab"), "pivot_longer")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#667320"), "cols")#text(fill: rgb("#003a4f"), "=-")#text(fill: rgb("#003a4f"), "clusters")#text(fill: rgb("#003a4f"), ",")]]]
#place(top + left, dx: 79.92pt, dy: 72.54pt)[#box[#text(font: "Courier New")[#text(fill: rgb("#667320"), "names_to")#text(fill: rgb("#003a4f"), "=")#text(fill: rgb("#20784d"), "\"centrality\"")#text(fill: rgb("#003a4f"), ") |>")]]]
