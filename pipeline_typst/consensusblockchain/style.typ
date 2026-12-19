// 样式与定理环境定义
#let c-thm = rgb("#1f4e79")
#let c-lem = rgb("#0f6b5c")
#let c-rem = rgb("#6b5b3e")
#let c-exe = rgb("#3e5f8a")
#let c-fact = rgb("#5a3e7a")
#let c-def = rgb("#7a3e3e")

#let _env(kind, num, title, color, body) = block(
  width: 100%,
  above: 9pt,
  below: 9pt,
  inset: (left: 9pt, right: 6pt, y: 5pt),
  stroke: (left: 1.4pt + color),
  breakable: true,
  {
    text(weight: "bold", fill: color)[#kind #num#(if title != none [（#title）])]
    [。#h(0.35em)]
    body
  },
)

#let theorem(num, title: none, body) = _env("定理", num, title, c-thm, body)
#let lemma(num, title: none, body) = _env("引理", num, title, c-lem, body)
#let remark(num, title: none, body) = _env("注记", num, title, c-rem, body)
#let exercise(num, body) = _env("练习", num, none, c-exe, body)
#let fact(num, title: none, body) = _env("事实", num, title, c-fact, body)
#let definition(num, title: none, body) = _env("定义", num, title, c-def, body)

#let proof(body) = block(
  above: 5pt,
  below: 9pt,
  inset: (left: 9pt, right: 0pt),
  breakable: true,
)[
  #text(weight: "bold")[证明。]#h(0.35em)#body#h(0.5em)#box[∎]
]

// 协议 / 算法伪代码框
#let protocol(title, body) = block(
  width: 100%,
  above: 10pt,
  below: 10pt,
  inset: 10pt,
  stroke: 0.7pt + luma(175), radius: 3pt,
  breakable: true,
)[
  #align(center, text(weight: "bold")[#title])
  #v(3pt)
  #body
]

// 定理、证明中常用的符号简写
#let hn(x) = $angle.l #x angle.r$
#let emptyset = $emptyset$
