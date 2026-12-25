// 代码截图矢量化：由原图像素坐标 + 转录文本逐字着色生成（非位图）
#set page(width: 268.920pt, height: 167.760pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 9pt, fill: rgb("#003a4f"))
#set par(justify: false, leading: 0pt)

// line 1
#place(top + left, dx: 1.382pt, dy: 1.440pt)[#block(width: 1000pt)[#text(size: 8.649pt)[#text(fill: rgb("#003a4f"), "Mixing <- ")#text(fill: rgb("#4658ab"), "as.data.frame")#text(fill: rgb("#003a4f"), "(Mix_experience)")]]]
// line 3
#place(top + left, dx: 1.743pt, dy: 25.200pt)[#block(width: 1000pt)[#text(size: 8.632pt)[#text(fill: rgb("#4658ab"), "colnames")#text(fill: rgb("#003a4f"), "(Mixing) <- ")#text(fill: rgb("#4658ab"), "gsub")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#20784d"), "\"mix.expert")#text(fill: rgb("#003a4f"), "_")#text(fill: rgb("#20784d"), "level.\"")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#20784d"), "\"\"")#text(fill: rgb("#003a4f"), ",")]]]
// line 4
#place(top + left, dx: 85.625pt, dy: 37.440pt)[#block(width: 1000pt)[#text(size: 8.606pt)[#text(fill: rgb("#4658ab"), "colnames")#text(fill: rgb("#003a4f"), "(Mixing))")]]]
// line 6
#place(top + left, dx: 1.372pt, dy: 61.200pt)[#block(width: 1000pt)[#text(size: 8.759pt)[#text(fill: rgb("#003a4f"), "Mixing")#text(fill: rgb("#5e5e5e"), "$")#text(fill: rgb("#003a4f"), "Day <- ")#text(fill: rgb("#ac0000"), "1")#text(fill: rgb("#5e5e5e"), ":")#text(fill: rgb("#ac0000"), "73")]]]
// line 8
#place(top + left, dx: 1.381pt, dy: 85.320pt)[#block(width: 1000pt)[#text(size: 8.651pt)[#text(fill: rgb("#003a4f"), "Mixing_long= ")#text(fill: rgb("#4658ab"), "pivot")#text(fill: rgb("#003a4f"), "_")#text(fill: rgb("#4658ab"), "longer")#text(fill: rgb("#003a4f"), "(Mixing, ")#text(fill: rgb("#4658ab"), "contains")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#20784d"), "\".\"")#text(fill: rgb("#003a4f"), "))")]]]
// line 10
#place(top + left, dx: 1.382pt, dy: 109.440pt)[#block(width: 1000pt)[#text(size: 8.643pt)[#text(fill: rgb("#4658ab"), "names")#text(fill: rgb("#003a4f"), "(Mixing_long)= ")#text(fill: rgb("#4658ab"), "c")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#20784d"), "\"Day\"")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#20784d"), "\"Mixing\"")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#20784d"), "\"Frequency\"")#text(fill: rgb("#003a4f"), ")")]]]
// line 12
#place(top + left, dx: 1.377pt, dy: 133.200pt)[#block(width: 1000pt)[#text(size: 8.696pt)[#text(fill: rgb("#4658ab"), "ggplot")#text(fill: rgb("#003a4f"), "(Mixing_long, ")#text(fill: rgb("#4658ab"), "aes")#text(fill: rgb("#003a4f"), "(Day, Frequency, ")#text(fill: rgb("#667320"), "group")#text(fill: rgb("#003a4f"), " =")]]]
// line 13
#place(top + left, dx: 90.293pt, dy: 145.440pt)[#block(width: 1000pt)[#text(size: 8.741pt)[#text(fill: rgb("#003a4f"), "Mixing, ")#text(fill: rgb("#667320"), "color")#text(fill: rgb("#003a4f"), " = Mixing)) ")#text(fill: rgb("#5e5e5e"), "+")]]]
// line 14
#place(top + left, dx: 11.821pt, dy: 157.320pt)[#block(width: 1000pt)[#text(size: 8.651pt)[#text(fill: rgb("#4658ab"), "geom")#text(fill: rgb("#003a4f"), "_")#text(fill: rgb("#4658ab"), "line")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#667320"), "alpha")#text(fill: rgb("#003a4f"), " = .")#text(fill: rgb("#ac0000"), "95")#text(fill: rgb("#003a4f"), ") ")#text(fill: rgb("#5e5e5e"), "+")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#4658ab"), "theme")#text(fill: rgb("#003a4f"), "_")#text(fill: rgb("#4658ab"), "bw")#text(fill: rgb("#003a4f"), "()")]]]
