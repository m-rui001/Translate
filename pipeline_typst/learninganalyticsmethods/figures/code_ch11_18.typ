// 代码截图矢量化：由原图像素坐标 + 转录文本逐字着色生成（非位图）
#set page(width: 315.360pt, height: 39.960pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 9pt, fill: rgb("#003a4f"))
#set par(justify: false, leading: 0pt)

// line 1
#place(top + left, dx: 1.874pt, dy: 1.080pt)[#block(width: 1000pt)[#text(size: 7.180pt)[#text(fill: rgb("#003a4f"), "sm <- ")#text(fill: rgb("#4658ab"), "seqsubm")#text(fill: rgb("#003a4f"), "(clus_seq, ")#text(fill: rgb("#667320"), "method")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " \"")#text(fill: rgb("#20784d"), "CONSTANT")#text(fill: rgb("#003a4f"), "\")")]]]
// line 2
#place(top + left, dx: 1.152pt, dy: 11.160pt)[#block(width: 1000pt)[#text(size: 7.199pt)[#text(fill: rgb("#003a4f"), "mvad.lcss <- ")#text(fill: rgb("#4658ab"), "seqdist")#text(fill: rgb("#003a4f"), "(clus_seq, ")#text(fill: rgb("#667320"), "method")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#20784d"), "\"LCS")#text(fill: rgb("#003a4f"), "\", ")#text(fill: rgb("#667320"), "sm")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " sm, ")#text(fill: rgb("#667320"), "with.missing")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " T)")]]]
// line 3
#place(top + left, dx: 1.874pt, dy: 21.240pt)[#block(width: 1000pt)[#text(size: 7.180pt)[#text(fill: rgb("#003a4f"), "clusterward2 <- ")#text(fill: rgb("#4658ab"), "agnes")#text(fill: rgb("#003a4f"), "(mvad.lcss, ")#text(fill: rgb("#667320"), "diss")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "TRUE")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#667320"), "method")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " \"")#text(fill: rgb("#20784d"), "ward\"")#text(fill: rgb("#003a4f"), ")")]]]
// line 4
#place(top + left, dx: 1.874pt, dy: 31.320pt)[#block(width: 1000pt)[#text(size: 7.180pt)[#text(fill: rgb("#4658ab"), "seq_heatmap")#text(fill: rgb("#003a4f"), "(clus_seq, clusterward2)")]]]
