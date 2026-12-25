// 代码截图矢量化：由原图像素坐标 + 转录文本逐字着色生成（非位图）
#set page(width: 310.680pt, height: 131.040pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 9pt, fill: rgb("#003a4f"))
#set par(justify: false, leading: 0pt)

// line 1
#place(top + left, dx: 1.362pt, dy: 1.440pt)[#block(width: 1000pt)[#text(size: 8.866pt)[#text(fill: rgb("#5e5e5e"), "#")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "Set")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "seed")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "for")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "randomisation")]]]
// line 2
#place(top + left, dx: 1.735pt, dy: 12.600pt)[#block(width: 1000pt)[#text(size: 8.726pt)[#text(fill: rgb("#4658ab"), "set.seed")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#ac0000"), "1")#text(fill: rgb("#003a4f"), ")")]]]
// line 4
#place(top + left, dx: 1.367pt, dy: 37.440pt)[#block(width: 1000pt)[#text(size: 8.807pt)[#text(fill: rgb("#5e5e5e"), "#")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "Build")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "and")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "estimate")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "a")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "HMM")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "with")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "four")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "states")]]]
// line 5
#place(top + left, dx: 1.370pt, dy: 48.600pt)[#block(width: 1000pt)[#text(size: 8.773pt)[#text(fill: rgb("#003a4f"), "hidden_markov_model_3 <- ")#text(fill: rgb("#4658ab"), "build")#text(fill: rgb("#003a4f"), "_")#text(fill: rgb("#4658ab"), "hmm")#text(fill: rgb("#003a4f"), "(roles_seq, ")#text(fill: rgb("#667320"), "n")#text(fill: rgb("#003a4f"), "_")#text(fill: rgb("#667320"), "states")#text(fill: rgb("#003a4f"), " = ")#text(fill: rgb("#ac0000"), "4")#text(fill: rgb("#003a4f"), ")")]]]
// line 7
#place(top + left, dx: 1.371pt, dy: 72.720pt)[#block(width: 1000pt)[#text(size: 8.764pt)[#text(fill: rgb("#003a4f"), "fit_hmm_3 <- ")#text(fill: rgb("#4658ab"), "fit")#text(fill: rgb("#003a4f"), "_")#text(fill: rgb("#4658ab"), "model")#text(fill: rgb("#003a4f"), "(hidden_markov_model_3,")]]]
// line 8
#place(top + left, dx: 12.171pt, dy: 84.600pt)[#block(width: 1000pt)[#text(size: 8.770pt)[#text(fill: rgb("#667320"), "control")#text(fill: rgb("#003a4f"), "_")#text(fill: rgb("#667320"), "em")#text(fill: rgb("#003a4f"), " = ")#text(fill: rgb("#4658ab"), "list")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#667320"), "restart")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#4658ab"), "list")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#667320"), "times")#text(fill: rgb("#003a4f"), " = ")#text(fill: rgb("#ac0000"), "100")#text(fill: rgb("#003a4f"), "))")]]]
// line 9
#place(top + left, dx: 2.090pt, dy: 96.840pt)[#block(width: 1000pt)[#text(size: 8.773pt)[#text(fill: rgb("#003a4f"), ")")]]]
// line 11
#place(top + left, dx: 1.367pt, dy: 120.600pt)[#block(width: 1000pt)[#text(size: 8.815pt)[#text(fill: rgb("#003a4f"), "fit_hmm_3")#text(fill: rgb("#5e5e5e"), "$")#text(fill: rgb("#003a4f"), "em_results")#text(fill: rgb("#5e5e5e"), "$")#text(fill: rgb("#003a4f"), "best_opt_restart")]]]
