// 代码截图矢量化：由原图像素坐标 + 转录文本逐字着色生成（非位图）
#set page(width: 313.560pt, height: 50.040pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 9pt, fill: rgb("#003a4f"))
#set par(justify: false, leading: 0pt)

// line 1
#place(top + left, dx: 1.860pt, dy: 1.080pt)[#block(width: 1000pt)[#text(size: 7.336pt)[#text(fill: rgb("#003a4f"), "simple.ds <- ")#text(fill: rgb("#4658ab"), "simplify")#text(fill: rgb("#003a4f"), "(ds, ")#text(fill: rgb("#667320"), "remove.multiple")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "TRUE")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#667320"), "remove.loops")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "TRUE")#text(fill: rgb("#003a4f"), ",")]]]
// line 2
#place(top + left, dx: 99.419pt, dy: 10.800pt)[#block(width: 1000pt)[#text(size: 7.340pt)[#text(fill: rgb("#667320"), "edge.attr.comb")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#4658ab"), "list")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#667320"), "weight")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#20784d"), "\"sum")#text(fill: rgb("#003a4f"), "\", \"")#text(fill: rgb("#20784d"), "ignore\"")#text(fill: rgb("#003a4f"), "))")]]]
// line 3
#place(top + left, dx: 1.860pt, dy: 20.880pt)[#block(width: 1000pt)[#text(size: 7.336pt)[#text(fill: rgb("#003a4f"), "simple.ds <- ")#text(fill: rgb("#4658ab"), "delete.vertices")#text(fill: rgb("#003a4f"), "(simple.ds, ")#text(fill: rgb("#4658ab"), "which")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#4658ab"), "degree")#text(fill: rgb("#003a4f"), "(simple.ds) ")#text(fill: rgb("#5e5e5e"), "==")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#ac0000"), "0")#text(fill: rgb("#003a4f"), "))")]]]
// line 4
#place(top + left, dx: 1.860pt, dy: 30.960pt)[#block(width: 1000pt)[#text(size: 7.331pt)[#text(fill: rgb("#003a4f"), "comm.simple.ds <- ")#text(fill: rgb("#4658ab"), "cluster_infomap")#text(fill: rgb("#003a4f"), "(simple.ds)")]]]
// line 5
#place(top + left, dx: 1.498pt, dy: 40.680pt)[#block(width: 1000pt)[#text(size: 7.354pt)[#text(fill: rgb("#4658ab"), "plot")#text(fill: rgb("#003a4f"), "(comm.simple.ds, simple.ds)")]]]
