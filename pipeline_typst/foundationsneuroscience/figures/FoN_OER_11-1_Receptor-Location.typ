// ============================================================
//  图：受体在突触后细胞上的分布位置（FoN_OER_11-1_Receptor-Location，1281x746）
//  红色箭头指示树突与胞体上的受体分布位置；标注 Dendrites 与 Cell body。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 746 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 746), fill: white, stroke: none)

  neuron(u, hl: none, soma-white: true)

  // 红色箭头：指向树突与胞体上的受体分布处
  ARR(P(130, 155), P(205, 205), stroke: 2.2pt + DRED, scale: 0.6)
  ARR(P(295, 330), P(250, 245), stroke: 2.2pt + DRED, scale: 0.6)
  ARR(P(60, 470), P(150, 405), stroke: 2.2pt + DRED, scale: 0.6)
  ARR(P(310, 590), P(245, 525), stroke: 2.2pt + DRED, scale: 0.6)

  // 标签
  T(P(270, 95), [树突], size: 10.5pt)
  ARR(P(230, 115), P(165, 145), stroke: 0.9pt + black, scale: 0.45)
  ARR(P(320, 115), P(400, 155), stroke: 0.9pt + black, scale: 0.45)
  T(P(430, 310), [胞体], size: 10.5pt)
})
