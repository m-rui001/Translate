// 代码截图矢量化：由原图像素坐标 + 转录文本逐字着色生成（非位图）
#set page(width: 270.000pt, height: 146.000pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 9pt, fill: rgb("#003a4f"))
#set par(justify: false, leading: 0pt)

// line 1
#place(top + left, dx: 1.007pt, dy: 1.440pt)[#block(width: 1000pt)[#text(size: 8.811pt)[#text(fill: rgb("#003a4f"), "df ")#text(fill: rgb("#5e5e5e"), "|>")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#4658ab"), "pivot")#text(fill: rgb("#003a4f"), "_")#text(fill: rgb("#4658ab"), "longer")#text(fill: rgb("#003a4f"), "(Freq_Course_View")#text(fill: rgb("#5e5e5e"), ":")#text(fill: rgb("#003a4f"), "Active_Days) ")#text(fill: rgb("#5e5e5e"), "|>")]]]
// line 2
#place(top + left, dx: 11.083pt, dy: 13.320pt)[#block(width: 1000pt)[#text(size: 8.852pt)[#text(fill: rgb("#4658ab"), "mutate")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#667320"), "State")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#4658ab"), "factor")#text(fill: rgb("#003a4f"), "(State)) ")#text(fill: rgb("#5e5e5e"), "|>")]]]
// line 3
#place(top + left, dx: 11.446pt, dy: 25.200pt)[#block(width: 1000pt)[#text(size: 8.821pt)[#text(fill: rgb("#4658ab"), "filter")#text(fill: rgb("#003a4f"), "(name ")#text(fill: rgb("#5e5e5e"), "%in%")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#4658ab"), "names")#text(fill: rgb("#003a4f"), "(to_cluster)) ")#text(fill: rgb("#5e5e5e"), "|>")]]]
// line 4
#place(top + left, dx: 11.083pt, dy: 37.440pt)[#block(width: 1000pt)[#text(size: 8.853pt)[#text(fill: rgb("#4658ab"), "mutate")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#667320"), "name")#text(fill: rgb("#003a4f"), " = ")#text(fill: rgb("#4658ab"), "gsub")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#20784d"), "\"")#text(fill: rgb("#003a4f"), "_")#text(fill: rgb("#20784d"), "\"")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#20784d"), "\"")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#20784d"), "\"")#text(fill: rgb("#003a4f"), ", name)) ")#text(fill: rgb("#5e5e5e"), "|>")]]]
// line 5
#place(top + left, dx: 11.443pt, dy: 49.320pt)[#block(width: 1000pt)[#text(size: 8.858pt)[#text(fill: rgb("#4658ab"), "group")#text(fill: rgb("#003a4f"), "_")#text(fill: rgb("#4658ab"), "by")#text(fill: rgb("#003a4f"), "(name, State) ")#text(fill: rgb("#5e5e5e"), "|>")]]]
// line 6
#place(top + left, dx: 11.805pt, dy: 61.200pt)[#block(width: 1000pt)[#text(size: 8.829pt)[#text(fill: rgb("#4658ab"), "summarize")#text(fill: rgb("#003a4f"), "_")#text(fill: rgb("#4658ab"), "if")#text(fill: rgb("#003a4f"), "(is.double, mean) -> long_mean")]]]
// line 8
#place(top + left, dx: 1.358pt, dy: 85.320pt)[#block(width: 1000pt)[#text(size: 8.910pt)[#text(fill: rgb("#003a4f"), "long_mean ")#text(fill: rgb("#5e5e5e"), "|>")]]]
// line 9
#place(top + left, dx: 11.446pt, dy: 97.200pt)[#block(width: 1000pt)[#text(size: 8.820pt)[#text(fill: rgb("#4658ab"), "ggplot")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#4658ab"), "aes")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#667320"), "fill")#text(fill: rgb("#003a4f"), " = name, ")#text(fill: rgb("#667320"), "y")#text(fill: rgb("#003a4f"), " = value, ")#text(fill: rgb("#667320"), "x")#text(fill: rgb("#003a4f"), " = State)) ")#text(fill: rgb("#5e5e5e"), "+")]]]
// line 10
#place(top + left, dx: 11.443pt, dy: 109.080pt)[#block(width: 1000pt)[#text(size: 8.858pt)[#text(fill: rgb("#4658ab"), "geom")#text(fill: rgb("#003a4f"), "_")#text(fill: rgb("#4658ab"), "col")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#667320"), "position")#text(fill: rgb("#003a4f"), " = ")#text(fill: rgb("#20784d"), "\"dodge\"")#text(fill: rgb("#003a4f"), ") ")#text(fill: rgb("#5e5e5e"), "+")]]]
// line 11
#place(top + left, dx: 11.807pt, dy: 121.320pt)[#block(width: 1000pt)[#text(size: 8.813pt)[#text(fill: rgb("#4658ab"), "scale")#text(fill: rgb("#003a4f"), "_")#text(fill: rgb("#4658ab"), "fill")#text(fill: rgb("#003a4f"), "_")#text(fill: rgb("#4658ab"), "brewer")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#20784d"), "\"\"")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#667320"), "type")#text(fill: rgb("#003a4f"), " = ")#text(fill: rgb("#20784d"), "\"qual\"")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#667320"), "palette")#text(fill: rgb("#003a4f"), "=")#text(fill: rgb("#ac0000"), "8")#text(fill: rgb("#003a4f"), ") ")#text(fill: rgb("#5e5e5e"), "+")]]]
// line 12
#place(top + left, dx: 12.437pt, dy: 133.200pt)[#block(width: 1000pt)[#text(size: 9.806pt)[#text(fill: rgb("#4658ab"), "t")#text(fill: rgb("#003a4f"), "heme_")#text(fill: rgb("#4658ab"), "m")#text(fill: rgb("#003a4f"), "i")#text(fill: rgb("#4658ab"), "n")#text(fill: rgb("#003a4f"), "i")#text(fill: rgb("#4658ab"), "m")#text(fill: rgb("#003a4f"), "al(")#text(fill: rgb("#5e5e5e"), ")")]]]
