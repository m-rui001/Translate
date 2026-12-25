// ============================================================
//  图：树突与树突棘（FoN_OER_1-2_Dendrites，1281x735）
//  绿色高亮树突树；右上放大框显示树突干上的树突棘。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 735 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 735), fill: white, stroke: none)

  // 标准神经元，树突绿色高亮
  neuron(u, hl: "dendrites", soma-white: true)

  // 放大框（右上）
  draw.rect(P(930, 55), P(1265, 315), fill: white, stroke: 1.2pt + black)
  // 两条放大引线：自树突干（树突分支处）指向放大框左下/右下角
  draw.line(P(545, 180), P(930, 60), stroke: 1pt + DGRAY)
  draw.line(P(540, 235), P(930, 315), stroke: 1pt + DGRAY)
  // 高亮的取样小框
  draw.rect(P(525, 170), P(560, 245), fill: none, stroke: 1.2pt + black)

  // 放大框内：垂直树突干
  draw.line(P(1108, 70), P(1108, 300), stroke: 2.4pt + rgb("#3a3a3a"))
  // 两侧树突棘（小蘑菇状突起）
  for i in range(15) {
    let y = 80 + i * 15
    for s in (-1, 1) {
      let bx = 1108 + s * 6
      let tx = 1108 + s * 26
      draw.line(P(bx, y), P(tx, y - 2), stroke: 1.3pt + rgb("#3a3a3a"))
      draw.circle(P(tx + s * 5, y - 3), radius: 0.065, fill: white, stroke: 1.2pt + rgb("#3a3a3a"))
    }
  }

  // 标签
  T(P(210, 100), [树突], size: 10pt)
  ARR(P(205, 125), P(160, 160), stroke: 0.9pt + black, scale: 0.45)
  ARR(P(255, 125), P(320, 190), stroke: 0.9pt + black, scale: 0.45)
  T(P(1090, 100), [树突棘], size: 10pt, anchor: "start")
  ARR(P(1085, 100), P(1135, 100), stroke: 0.9pt + black, scale: 0.45)
})
