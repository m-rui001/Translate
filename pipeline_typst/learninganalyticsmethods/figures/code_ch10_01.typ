// 原图：code/ch10_01.png（353×300px）。R 代码/输出截图重绘为矢量文本，逐行人工录入。
// 代码行配色沿用原图（正文 #003a4f、函数 #4658ab、字符串 #20784d、数字 #ac0000、注释 #5e5e5e）；输出行为黑色。
#set page(width: 127.08pt, height: 108.00pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 7.34pt)
#place(top + left, dx: 1.80pt, dy: 0.54pt)[#box[#text(fill: black)[#text(fill: rgb("#4658ab"), "library")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#003a4f"), "TraMineR")#text(fill: rgb("#003a4f"), ")")]]]
#place(top + left, dx: 1.80pt, dy: 12.78pt)[#box[#text(fill: black)[#text(fill: rgb("#4658ab"), "library")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#003a4f"), "tidyverse")#text(fill: rgb("#003a4f"), ")")]]]
#place(top + left, dx: 1.80pt, dy: 24.66pt)[#box[#text(fill: black)[#text(fill: rgb("#4658ab"), "library")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#003a4f"), "rio")#text(fill: rgb("#003a4f"), ")")]]]
#place(top + left, dx: 1.80pt, dy: 36.54pt)[#box[#text(fill: black)[#text(fill: rgb("#4658ab"), "library")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#003a4f"), "RColorBrewer")#text(fill: rgb("#003a4f"), ")")]]]
#place(top + left, dx: 1.80pt, dy: 48.78pt)[#box[#text(fill: black)[#text(fill: rgb("#4658ab"), "library")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#003a4f"), "PWFSLSmoke")#text(fill: rgb("#003a4f"), ")")]]]
#place(top + left, dx: 1.80pt, dy: 60.66pt)[#box[#text(fill: black)[#text(fill: rgb("#4658ab"), "library")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#003a4f"), "dplyr")#text(fill: rgb("#003a4f"), ")")]]]
#place(top + left, dx: 1.80pt, dy: 72.54pt)[#box[#text(fill: black)[#text(fill: rgb("#4658ab"), "library")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#003a4f"), "stringr")#text(fill: rgb("#003a4f"), ")")]]]
#place(top + left, dx: 1.80pt, dy: 84.78pt)[#box[#text(fill: black)[#text(fill: rgb("#4658ab"), "library")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#003a4f"), "magrittr")#text(fill: rgb("#003a4f"), ")")]]]
#place(top + left, dx: 1.80pt, dy: 96.66pt)[#box[#text(fill: black)[#text(fill: rgb("#4658ab"), "library")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#003a4f"), "colorspace")#text(fill: rgb("#003a4f"), ")")]]]
