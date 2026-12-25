// 图 5.6  Zgoubi 输入列表：OBJET / INCLUDE / TWISS（135 keV 电子，TWISS 计算）
// 原图为等宽终端文本（1107×338），左列代码、右列注释
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14.18cm, height: 4.33cm, margin: 0pt)
#let W = 1107
#let H = 338
#let u = 17 / 1327
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, sz: 7.4pt) = draw.content(P(x, y), anchor: "north-west",
  text(font: ("Courier New", "Consolas"), size: sz, raw(s)))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  L(4, 4, "贝塔特隆. a Twiss computation.")
  L(4, 24, "'OBJET'")
  L(4, 43, "1.3182945462093764")
  L(4, 62, "5")
  L(4, 81, ".001 .01 .001 .01 .0 .0001")
  L(4, 100, "122. 0. 0. 0. 0. 1.")
  L(4, 119, "'INCLUDE'")
  L(4, 138, "1")
  L(4, 157, "72 * 5dInductionSector.inc[#S_Scaling:#E_CAVITE]")
  L(4, 176, "'Twiss'")
  L(4, 195, "2 1. 1.")
  L(4, 214, "'END'")
  // 右列注释
  L(618, 43, "! 135 keV 电子.")
  L(618, 81, "! 13-粒子 set sampling.")
  L(618, 100, "! 闭合轨道坐标 用于 D= Bρ/BORO= 1.")
})
