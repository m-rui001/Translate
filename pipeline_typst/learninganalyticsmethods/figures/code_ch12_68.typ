// 代码截图矢量化：由原图像素坐标 + 转录文本逐字着色生成（非位图）
#set page(width: 287.280pt, height: 248.400pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 9pt, fill: rgb("#003a4f"))
#set par(justify: false, leading: 0pt)

// line 1
#place(top + left, dx: 1.489pt, dy: 1.080pt)[#block(width: 1000pt)[#text(size: 7.456pt)[#text(fill: rgb("#4658ab"), "par")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#667320"), "mfrow=")#text(fill: rgb("#4658ab"), "c")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#ac0000"), "1")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#ac0000"), "2")#text(fill: rgb("#003a4f"), "))")]]]
// line 3
#place(top + left, dx: 1.485pt, dy: 21.960pt)[#block(width: 1000pt)[#text(size: 7.497pt)[#text(fill: rgb("#5e5e5e"), "#extract")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "transition")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "probabilities")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "of")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "each")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "cluster")]]]
// line 4
#place(top + left, dx: 1.485pt, dy: 31.320pt)[#block(width: 1000pt)[#text(size: 7.496pt)[#text(fill: rgb("#003a4f"), "Highprobs <- high_mm")#text(fill: rgb("#5e5e5e"), "$")#text(fill: rgb("#003a4f"), "transition_probs")]]]
// line 5
#place(top + left, dx: 1.484pt, dy: 41.400pt)[#block(width: 1000pt)[#text(size: 7.511pt)[#text(fill: rgb("#003a4f"), "Lowprobs <- low_mm")#text(fill: rgb("#5e5e5e"), "$")#text(fill: rgb("#003a4f"), "transition_probs")]]]
// line 7
#place(top + left, dx: 1.485pt, dy: 61.560pt)[#block(width: 1000pt)[#text(size: 7.500pt)[#text(fill: rgb("#5e5e5e"), "#extract")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "initial")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "probabilities")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "of")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "each")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "cluster")]]]
// line 8
#place(top + left, dx: 1.484pt, dy: 71.280pt)[#block(width: 1000pt)[#text(size: 7.508pt)[#text(fill: rgb("#003a4f"), "Highinit <- high_mm")#text(fill: rgb("#5e5e5e"), "$")#text(fill: rgb("#003a4f"), "initial_probs")]]]
// line 9
#place(top + left, dx: 1.461pt, dy: 81.360pt)[#block(width: 1000pt)[#text(size: 7.762pt)[#text(fill: rgb("#003a4f"), "Lowinit <- low_mm")#text(fill: rgb("#5e5e5e"), "$")#text(fill: rgb("#003a4f"), "initial_probs")]]]
// line 11
#place(top + left, dx: 1.488pt, dy: 100.800pt)[#block(width: 1000pt)[#text(size: 7.462pt)[#text(fill: rgb("#003a4f"), "Averagelayout <- ")#text(fill: rgb("#4658ab"), "averageLayout")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#4658ab"), "list")#text(fill: rgb("#003a4f"), "(Highprobs, Lowprobs))")]]]
// line 13
#place(top + left, dx: 1.484pt, dy: 120.600pt)[#block(width: 1000pt)[#text(size: 7.510pt)[#text(fill: rgb("#003a4f"), "Highplot <- ")#text(fill: rgb("#4658ab"), "qgraph")#text(fill: rgb("#003a4f"), "(")]]]
// line 14
#place(top + left, dx: 10.129pt, dy: 131.400pt)[#block(width: 1000pt)[#text(size: 7.459pt)[#text(fill: rgb("#003a4f"), "Highprobs, ")#text(fill: rgb("#667320"), "cut")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#ac0000"), "0")#text(fill: rgb("#003a4f"), ".")#text(fill: rgb("#ac0000"), "15")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#667320"), "minimum")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#ac0000"), "0.05")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#667320"), "labels")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " Labelx,")]]]
// line 15
#place(top + left, dx: 10.489pt, dy: 141.480pt)[#block(width: 1000pt)[#text(size: 7.452pt)[#text(fill: rgb("#667320"), "edge.labels")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "TRUE")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#667320"), "edge.label.cex")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#ac0000"), "0")#text(fill: rgb("#003a4f"), ".")#text(fill: rgb("#ac0000"), "65")#text(fill: rgb("#003a4f"), ",")]]]
// line 16
#place(top + left, dx: 10.850pt, dy: 150.480pt)[#block(width: 1000pt)[#text(size: 7.440pt)[#text(fill: rgb("#667320"), "color")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#4658ab"), "cpal")#text(fill: rgb("#003a4f"), "(seq_data_all), ")#text(fill: rgb("#667320"), "layout")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " Averagelayout,")]]]
// line 17
#place(top + left, dx: 10.127pt, dy: 161.280pt)[#block(width: 1000pt)[#text(size: 7.474pt)[#text(fill: rgb("#667320"), "pie")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " Highinit, ")#text(fill: rgb("#667320"), "theme")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " \"")#text(fill: rgb("#20784d"), "colorblind")#text(fill: rgb("#003a4f"), "\", ")#text(fill: rgb("#667320"), "title")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " \"")#text(fill: rgb("#20784d"), "High")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#20784d"), "achievers")#text(fill: rgb("#003a4f"), "\"")]]]
// line 18
#place(top + left, dx: 1.847pt, dy: 170.640pt)[#block(width: 1000pt)[#text(size: 7.473pt)[#text(fill: rgb("#003a4f"), ")")]]]
// line 20
#place(top + left, dx: 1.446pt, dy: 190.440pt)[#block(width: 1000pt)[#text(size: 7.935pt)[#text(fill: rgb("#003a4f"), "Lowplot <- ")#text(fill: rgb("#4658ab"), "qgraph")#text(fill: rgb("#003a4f"), "(")]]]
// line 21
#place(top + left, dx: 10.490pt, dy: 201.240pt)[#block(width: 1000pt)[#text(size: 7.448pt)[#text(fill: rgb("#003a4f"), "Lowprobs, ")#text(fill: rgb("#667320"), "cut=")#text(fill: rgb("#ac0000"), "0")#text(fill: rgb("#003a4f"), ".")#text(fill: rgb("#ac0000"), "15")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#667320"), "minimum")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#ac0000"), "0.05")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#667320"), "labels")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " Labelx,")]]]
// line 22
#place(top + left, dx: 10.489pt, dy: 210.960pt)[#block(width: 1000pt)[#text(size: 7.452pt)[#text(fill: rgb("#667320"), "edge.labels")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "TRUE")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#667320"), "edge.label.cex")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#ac0000"), "0")#text(fill: rgb("#003a4f"), ".")#text(fill: rgb("#ac0000"), "65")#text(fill: rgb("#003a4f"), ",")]]]
// line 23
#place(top + left, dx: 10.489pt, dy: 220.320pt)[#block(width: 1000pt)[#text(size: 7.452pt)[#text(fill: rgb("#667320"), "color")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#4658ab"), "cpal")#text(fill: rgb("#003a4f"), "(seq_data_all), ")#text(fill: rgb("#667320"), "layout")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " Averagelayout,")]]]
// line 24
#place(top + left, dx: 10.128pt, dy: 231.120pt)[#block(width: 1000pt)[#text(size: 7.472pt)[#text(fill: rgb("#667320"), "pie")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " Lowinit, ")#text(fill: rgb("#667320"), "theme")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#20784d"), "\"colorblind\"")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#667320"), "title")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#20784d"), "\"Low")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#20784d"), "achievers\"")]]]
// line 25
#place(top + left, dx: 1.847pt, dy: 240.480pt)[#block(width: 1000pt)[#text(size: 7.473pt)[#text(fill: rgb("#003a4f"), ")")]]]
