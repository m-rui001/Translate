// 代码截图矢量化：由原图像素坐标 + 转录文本逐字着色生成（非位图）
#set page(width: 322.560pt, height: 119.880pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 9pt, fill: rgb("#003a4f"))
#set par(justify: false, leading: 0pt)

// line 1
#place(top + left, dx: 1.435pt, dy: 1.080pt)[#block(width: 1000pt)[#text(size: 8.057pt)[#text(fill: rgb("#003a4f"), "clus")#text(fill: rgb("#4658ab"), "t")#text(fill: rgb("#003a4f"), "er_statistics <- Mclust ")#text(fill: rgb("#5e5e5e"), "|>")]]]
// line 2
#place(top + left, dx: 10.823pt, dy: 11.880pt)[#block(width: 1000pt)[#text(size: 7.750pt)[#text(fill: rgb("#4658ab"), "compare_solutions")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#667320"), "statistics")#text(fill: rgb("#003a4f"), " = ")#text(fill: rgb("#4658ab"), "c")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#20784d"), "\"AIC\"")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#20784d"), "\"BIC\"")#text(fill: rgb("#003a4f"), ",")#text(fill: rgb("#20784d"), "\"Entropy\"")#text(fill: rgb("#003a4f"), "))")]]]
// line 3
#place(top + left, dx: 1.102pt, dy: 23.040pt)[#block(width: 1000pt)[#text(size: 7.761pt)[#text(fill: rgb("#003a4f"), "fits <- cluster_statistics")#text(fill: rgb("#5e5e5e"), "$")#text(fill: rgb("#003a4f"), "fits ")#text(fill: rgb("#5e5e5e"), "|>")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#4658ab"), "mutate")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#667320"), "Model")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#4658ab"), "factor")#text(fill: rgb("#003a4f"), "(Model))")]]]
// line 5
#place(top + left, dx: 1.082pt, dy: 45.000pt)[#block(width: 1000pt)[#text(size: 7.981pt)[#text(fill: rgb("#003a4f"), "fits ")#text(fill: rgb("#5e5e5e"), "|>")]]]
// line 6
#place(top + left, dx: 10.459pt, dy: 55.800pt)[#block(width: 1000pt)[#text(size: 7.792pt)[#text(fill: rgb("#4658ab"), "ggplot")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#4658ab"), "aes")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#667320"), "x")#text(fill: rgb("#003a4f"), " = Classes,")#text(fill: rgb("#667320"), "y")#text(fill: rgb("#003a4f"), " = Entropy, ")#text(fill: rgb("#667320"), "group")#text(fill: rgb("#003a4f"), " = Model, ")#text(fill: rgb("#667320"), "color")#text(fill: rgb("#003a4f"), " = Model))")#text(fill: rgb("#5e5e5e"), "+")]]]
// line 7
#place(top + left, dx: 10.083pt, dy: 66.960pt)[#block(width: 1000pt)[#text(size: 7.967pt)[#text(fill: rgb("#4658ab"), "geom_line")#text(fill: rgb("#003a4f"), "() ")#text(fill: rgb("#5e5e5e"), "+")]]]
// line 8
#place(top + left, dx: 10.456pt, dy: 77.760pt)[#block(width: 1000pt)[#text(size: 7.824pt)[#text(fill: rgb("#4658ab"), "scale_x_continuous")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#667320"), "b")#text(fill: rgb("#003a4f"), "r")#text(fill: rgb("#667320"), "eaks")#text(fill: rgb("#003a4f"), " = ")#text(fill: rgb("#ac0000"), "0")#text(fill: rgb("#5e5e5e"), ":")#text(fill: rgb("#ac0000"), "10")#text(fill: rgb("#003a4f"), ") ")#text(fill: rgb("#5e5e5e"), "+")]]]
// line 9
#place(top + left, dx: 14.764pt, dy: 88.560pt)[#block(width: 1000pt)[#text(size: 7.959pt)[#text(fill: rgb("#4658ab"), "geom_point")#text(fill: rgb("#003a4f"), "() ")#text(fill: rgb("#5e5e5e"), "+")]]]
// line 10
#place(top + left, dx: 10.452pt, dy: 99.720pt)[#block(width: 1000pt)[#text(size: 7.867pt)[#text(fill: rgb("#4658ab"), "theme_minimal")#text(fill: rgb("#003a4f"), "() ")#text(fill: rgb("#5e5e5e"), "+")]]]
// line 11
#place(top + left, dx: 10.463pt, dy: 110.520pt)[#block(width: 1000pt)[#text(size: 7.749pt)[#text(fill: rgb("#4658ab"), "theme")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#667320"), "legend.position")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#20784d"), "\"bottom\"")#text(fill: rgb("#003a4f"), ")")]]]
