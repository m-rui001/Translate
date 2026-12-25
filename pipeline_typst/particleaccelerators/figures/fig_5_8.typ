// 图 5.8  Zgoubi 输入：OBJET 粒子定义（闭轨 + dY0 + Z0 偏移）
// 原图为等宽终端文本（1106×188）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14.17cm, height: 2.41cm, margin: 0pt)
#let W = 1106
#let H = 188
#let u = 17 / 1327
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, sz: 7.6pt) = draw.content(P(x, y), anchor: "north-west",
  text(font: ("Courier New", "Consolas"), size: sz, raw(s)))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  L(4, 2, "'OBJET'")
  L(4, 26, "1.3182945462093764")
  L(4, 50, "2")
  L(4, 72, "3 1")
  L(4, 94, "122.  0. 0.  0. 0. 1. 'o'")
  L(4, 116, "124.  0. 0.  0. 0. 1. 'o'")
  L(4, 138, "122.  0. 2.  0. 0. 1. 'o'")
  L(4, 160, "1 1 1")
  L(620, 26, "! 135 keV 电子.")
  L(860, 72, "! 闭合轨道坐标 用于 D= Bρ/BORO= 1.")
  L(860, 94, "! dY0 = 2 cm.")
  L(860, 116, "! Z0 = 2 cm.")
})
