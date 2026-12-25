// 代码截图矢量化：由原图像素坐标 + 转录文本逐字着色生成（非位图）
#set page(width: 289.800pt, height: 273.600pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 9pt, fill: rgb("#003a4f"))
#set par(justify: false, leading: 0pt)

// line 1
#place(top + left, dx: 1.362pt, dy: 1.440pt)[#block(width: 1000pt)[#text(size: 8.866pt)[#text(fill: rgb("#5e5e5e"), "#")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "Set")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "seed")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "for")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "randomisation")]]]
// line 2
#place(top + left, dx: 1.735pt, dy: 12.600pt)[#block(width: 1000pt)[#text(size: 8.726pt)[#text(fill: rgb("#4658ab"), "set.seed")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#ac0000"), "1")#text(fill: rgb("#003a4f"), ")")]]]
// line 4
#place(top + left, dx: 1.367pt, dy: 37.440pt)[#block(width: 1000pt)[#text(size: 8.811pt)[#text(fill: rgb("#5e5e5e"), "#")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "Initial")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "state")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "probability")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "vector,")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "must")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "sum")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "to")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "one")]]]
// line 5
#place(top + left, dx: 1.732pt, dy: 48.600pt)[#block(width: 1000pt)[#text(size: 8.757pt)[#text(fill: rgb("#003a4f"), "init_probs <- ")#text(fill: rgb("#4658ab"), "c")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#ac0000"), "0.3")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#ac0000"), "0.4")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#ac0000"), "0.3")#text(fill: rgb("#003a4f"), ")")]]]
// line 7
#place(top + left, dx: 1.367pt, dy: 73.440pt)[#block(width: 1000pt)[#text(size: 8.809pt)[#text(fill: rgb("#5e5e5e"), "#")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "a")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "3x3")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "transition")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "matrix,")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "each")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "row")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "should")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "sum")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "to")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "one")]]]
// line 8
#place(top + left, dx: 1.365pt, dy: 84.600pt)[#block(width: 1000pt)[#text(size: 8.829pt)[#text(fill: rgb("#003a4f"), "trans_probs <- ")#text(fill: rgb("#4658ab"), "rbind")#text(fill: rgb("#003a4f"), "(")]]]
// line 9
#place(top + left, dx: 17.576pt, dy: 96.840pt)[#block(width: 1000pt)[#text(size: 8.707pt)[#text(fill: rgb("#4658ab"), "c")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#ac0000"), "0.8")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#ac0000"), "0.15")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#ac0000"), "0.05")#text(fill: rgb("#003a4f"), "),")]]]
// line 10
#place(top + left, dx: 17.577pt, dy: 108.720pt)[#block(width: 1000pt)[#text(size: 8.701pt)[#text(fill: rgb("#4658ab"), "c")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#ac0000"), "0.2")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#ac0000"), "0.6")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#ac0000"), "0.2")#text(fill: rgb("#003a4f"), "),")]]]
// line 11
#place(top + left, dx: 17.575pt, dy: 120.600pt)[#block(width: 1000pt)[#text(size: 8.721pt)[#text(fill: rgb("#4658ab"), "c")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#ac0000"), "0.05")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#ac0000"), "0.15")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#ac0000"), "0.8")#text(fill: rgb("#003a4f"), ")")]]]
// line 12
#place(top + left, dx: 17.569pt, dy: 132.840pt)[#block(width: 1000pt)[#text(size: 8.786pt)[#text(fill: rgb("#003a4f"), ")")]]]
// line 13
#place(top + left, dx: 1.366pt, dy: 145.440pt)[#block(width: 1000pt)[#text(size: 8.821pt)[#text(fill: rgb("#5e5e5e"), "#")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "Simulate")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "emission")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "probabilities")]]]
// line 14
#place(top + left, dx: 1.729pt, dy: 156.600pt)[#block(width: 1000pt)[#text(size: 8.786pt)[#text(fill: rgb("#003a4f"), "emission_probs <- ")#text(fill: rgb("#4658ab"), "simulate")#text(fill: rgb("#003a4f"), "_")#text(fill: rgb("#4658ab"), "emission")#text(fill: rgb("#003a4f"), "_")#text(fill: rgb("#4658ab"), "probs")#text(fill: rgb("#003a4f"), "(")]]]
// line 15
#place(top + left, dx: 11.810pt, dy: 168.840pt)[#block(width: 1000pt)[#text(size: 8.774pt)[#text(fill: rgb("#667320"), "n")#text(fill: rgb("#003a4f"), "_")#text(fill: rgb("#667320"), "states")#text(fill: rgb("#003a4f"), " = ")#text(fill: rgb("#ac0000"), "3")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#667320"), "n")#text(fill: rgb("#003a4f"), "_")#text(fill: rgb("#667320"), "symbols")#text(fill: rgb("#003a4f"), " = ")#text(fill: rgb("#4658ab"), "length")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#4658ab"), "alphabet")#text(fill: rgb("#003a4f"), "(roles_seq))")]]]
// line 16
#place(top + left, dx: 2.089pt, dy: 180.720pt)[#block(width: 1000pt)[#text(size: 8.786pt)[#text(fill: rgb("#003a4f"), ")")]]]
// line 17
#place(top + left, dx: 1.355pt, dy: 205.560pt)[#block(width: 1000pt)[#text(size: 8.941pt)[#text(fill: rgb("#5e5e5e"), "#")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "Build")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "the")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#5e5e5e"), "HMM")]]]
// line 18
#place(top + left, dx: 1.366pt, dy: 216.720pt)[#block(width: 1000pt)[#text(size: 8.818pt)[#text(fill: rgb("#003a4f"), "hidden_markov_model_2 <- ")#text(fill: rgb("#4658ab"), "build")#text(fill: rgb("#003a4f"), "_")#text(fill: rgb("#4658ab"), "hmm")#text(fill: rgb("#003a4f"), "(")]]]
// line 19
#place(top + left, dx: 11.810pt, dy: 229.320pt)[#block(width: 1000pt)[#text(size: 8.773pt)[#text(fill: rgb("#003a4f"), "roles_seq, ")#text(fill: rgb("#667320"), "initial")#text(fill: rgb("#003a4f"), "_")#text(fill: rgb("#667320"), "probs")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " init_probs,")]]]
// line 20
#place(top + left, dx: 11.811pt, dy: 241.560pt)[#block(width: 1000pt)[#text(size: 8.766pt)[#text(fill: rgb("#667320"), "transition")#text(fill: rgb("#003a4f"), "_")#text(fill: rgb("#667320"), "probs")#text(fill: rgb("#003a4f"), " ")#text(fill: rgb("#667320"), "=")#text(fill: rgb("#003a4f"), " trans_probs,")]]]
// line 21
#place(top + left, dx: 12.166pt, dy: 253.440pt)[#block(width: 1000pt)[#text(size: 8.826pt)[#text(fill: rgb("#667320"), "emission")#text(fill: rgb("#003a4f"), "_")#text(fill: rgb("#667320"), "probs")#text(fill: rgb("#003a4f"), " = emission_probs")]]]
// line 22
#place(top + left, dx: 2.089pt, dy: 264.600pt)[#block(width: 1000pt)[#text(size: 8.786pt)[#text(fill: rgb("#003a4f"), ")")]]]
