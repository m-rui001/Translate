// 图 5.10  Zgoubi 输入：OBJET 采样 / FAISCEAU / FAISTORE
// 原图为等宽终端文本（1106×192）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14.17cm, height: 2.46cm, margin: 0pt)
#let W = 1106
#let H = 192
#let u = 17 / 1327
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, sz: 7.6pt) = draw.content(P(x, y), anchor: "north-west",
  text(font: ("Courier New", "Consolas"), size: sz, raw(s)))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  L(4, 2, "'OBJET'")
  L(4, 24, "1.3182945462093764")
  L(4, 45, "5")
  L(4, 66, ".001 .01 .001 .01 .0 .0001")
  L(4, 87, "122. 0. 0. 0. 0. 1.")
  L(4, 108, "1 1 0")
  L(4, 129, "'FAISCEAU'")
  L(4, 150, "'FAISTORE'")
  L(4, 171, "zgoubi.fai")
  L(4, 186, "1")
  L(615, 24, "! 135 keV 电子.")
  L(615, 66, "! 13-粒子 set sampling.")
  L(615, 87, "! 闭合轨道坐标 用于 D= Bρ/BORO= 1.")
})
