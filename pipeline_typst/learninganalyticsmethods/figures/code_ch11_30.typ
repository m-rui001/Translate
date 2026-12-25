// 代码截图矢量化：由原图像素坐标 + 转录文本逐字着色生成（非位图）
#set page(width: 313.560pt, height: 40.320pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 9pt, fill: rgb("#003a4f"))
#set par(justify: false, leading: 0pt)

// line 1
#place(top + left, dx: 1.128pt, dy: 1.080pt)[#block(width: 1000pt)[#text(size: 7.471pt)[#text(fill: rgb("#003a4f"), "mvad.seqe <- ")#text(fill: rgb("#4658ab"), "seqecreate")#text(fill: rgb("#003a4f"), "(clus_seq)")]]]
// line 2
#place(top + left, dx: 1.489pt, dy: 10.800pt)[#block(width: 1000pt)[#text(size: 7.454pt)[#text(fill: rgb("#003a4f"), "fsubseq <- ")#text(fill: rgb("#4658ab"), "seqefsub")#text(fill: rgb("#003a4f"), "(mvad.seqe, ")#text(fill: rgb("#667320"), "pmin.support")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#ac0000"), "0.05")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#667320"), "max.k")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#ac0000"), "2")#text(fill: rgb("#003a4f"), ")")]]]
// line 3
#place(top + left, dx: 1.489pt, dy: 20.880pt)[#block(width: 1000pt)[#text(size: 7.457pt)[#text(fill: rgb("#003a4f"), "discr <- ")#text(fill: rgb("#4658ab"), "seqecmpgroup")#text(fill: rgb("#003a4f"), "(fsubseq, ")#text(fill: rgb("#667320"), "group")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " trajectories, ")#text(fill: rgb("#667320"), "method")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " \"")#text(fill: rgb("#20784d"), "chisq")#text(fill: rgb("#003a4f"), "\")")]]]
// line 4
#place(top + left, dx: 1.488pt, dy: 30.960pt)[#block(width: 1000pt)[#text(size: 7.468pt)[#text(fill: rgb("#4658ab"), "plot")#text(fill: rgb("#003a4f"), "(discr[")#text(fill: rgb("#ac0000"), "1")#text(fill: rgb("#5e5e5e"), ":")#text(fill: rgb("#ac0000"), "10")#text(fill: rgb("#003a4f"), "])")]]]
