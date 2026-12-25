// 代码截图矢量化：由原图像素坐标 + 转录文本逐字着色生成（非位图）
#set page(width: 300.240pt, height: 159.480pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 9pt, fill: rgb("#003a4f"))
#set par(justify: false, leading: 0pt)

// line 1
#place(top + left, dx: 1.852pt, dy: 1.080pt)[#block(width: 1000pt)[#text(size: 7.423pt)[#text(fill: rgb("#4658ab"), "set.seed")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#ac0000"), "1")#text(fill: rgb("#003a4f"), ")")]]]
// line 2
#place(top + left, dx: 1.489pt, dy: 11.160pt)[#block(width: 1000pt)[#text(size: 7.455pt)[#text(fill: rgb("#003a4f"), "trans_probs <- ")#text(fill: rgb("#4658ab"), "simulate")#text(fill: rgb("#003a4f"), "_")#text(fill: rgb("#4658ab"), "transition")#text(fill: rgb("#003a4f"), "_")#text(fill: rgb("#4658ab"), "probs")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#ac0000"), "12")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#ac0000"), "4")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#667320"), "diag_c")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#ac0000"), "5")#text(fill: rgb("#003a4f"), ")")]]]
// line 3
#place(top + left, dx: 1.850pt, dy: 21.240pt)[#block(width: 1000pt)[#text(size: 7.448pt)[#text(fill: rgb("#003a4f"), "init_probs <- ")#text(fill: rgb("#4658ab"), "as.numeric")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#4658ab"), "prop.table")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#4658ab"), "table")#text(fill: rgb("#003a4f"), "(seq_data_all[,")#text(fill: rgb("#ac0000"), "1")#text(fill: rgb("#003a4f"), "])[")#text(fill: rgb("#ac0000"), "1")#text(fill: rgb("#5e5e5e"), ":")#text(fill: rgb("#ac0000"), "12")#text(fill: rgb("#003a4f"), "]))")]]]
// line 4
#place(top + left, dx: 1.850pt, dy: 30.960pt)[#block(width: 1000pt)[#text(size: 7.444pt)[#text(fill: rgb("#003a4f"), "init_probs <- ")#text(fill: rgb("#4658ab"), "replicate")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#ac0000"), "4")#text(fill: rgb("#003a4f"), ", init_probs, ")#text(fill: rgb("#667320"), "simplify")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "FALSE")#text(fill: rgb("#003a4f"), ")")]]]
// line 6
#place(top + left, dx: 1.121pt, dy: 51.120pt)[#block(width: 1000pt)[#text(size: 7.544pt)[#text(fill: rgb("#003a4f"), "builtseqLMS <- ")#text(fill: rgb("#4658ab"), "build")#text(fill: rgb("#003a4f"), "_")#text(fill: rgb("#4658ab"), "mmm")#text(fill: rgb("#003a4f"), "(")]]]
// line 7
#place(top + left, dx: 10.854pt, dy: 61.920pt)[#block(width: 1000pt)[#text(size: 7.395pt)[#text(fill: rgb("#003a4f"), "seq_data_all,")]]]
// line 8
#place(top + left, dx: 10.490pt, dy: 71.640pt)[#block(width: 1000pt)[#text(size: 7.447pt)[#text(fill: rgb("#667320"), "transition_probs")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " trans_probs,")]]]
// line 9
#place(top + left, dx: 10.846pt, dy: 81.720pt)[#block(width: 1000pt)[#text(size: 7.485pt)[#text(fill: rgb("#667320"), "initial_probs")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " init_probs")]]]
// line 10
#place(top + left, dx: 1.849pt, dy: 91.080pt)[#block(width: 1000pt)[#text(size: 7.455pt)[#text(fill: rgb("#003a4f"), ")")]]]
// line 12
#place(top + left, dx: 1.483pt, dy: 110.880pt)[#block(width: 1000pt)[#text(size: 7.527pt)[#text(fill: rgb("#003a4f"), "fitLMS <- ")#text(fill: rgb("#4658ab"), "fit")#text(fill: rgb("#003a4f"), "_")#text(fill: rgb("#4658ab"), "model")#text(fill: rgb("#003a4f"), "(")]]]
// line 13
#place(top + left, dx: 10.129pt, dy: 121.680pt)[#block(width: 1000pt)[#text(size: 7.459pt)[#text(fill: rgb("#003a4f"), "builtseqLMS,")]]]
// line 14
#place(top + left, dx: 10.490pt, dy: 131.400pt)[#block(width: 1000pt)[#text(size: 7.445pt)[#text(fill: rgb("#667320"), "global_step")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "TRUE")#text(fill: rgb("#003a4f"), ",")]]]
// line 15
#place(top + left, dx: 10.847pt, dy: 141.120pt)[#block(width: 1000pt)[#text(size: 7.473pt)[#text(fill: rgb("#667320"), "control")#text(fill: rgb("#003a4f"), "_")#text(fill: rgb("#667320"), "global")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#4658ab"), "list")#text(fill: rgb("#003a4f"), "(")]]]
// line 16
#place(top + left, dx: 19.129pt, dy: 151.560pt)[#block(width: 1000pt)[#text(size: 7.457pt)[#text(fill: rgb("#667320"), "maxtime")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#ac0000"), "3600")#text(fill: rgb("#003a4f"), ",")]]]
