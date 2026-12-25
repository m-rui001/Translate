// 图 8.48  Zgoubi 输入：三个粒子（D=1.001、1.000、0.999）的 OBJET 定义
// 原图 1107×188 px，等宽终端文本
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15.6cm, height: 2.41cm, margin: 0pt)
#let W = 1107
#let H = 188
#let u = 17 / 1327
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, sz: 7.4pt) = draw.content(P(x, y), anchor: "north-west",
  text(font: ("Courier New", "Consolas"), size: sz, raw(s)))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  L(4, 2, "'OBJET'")
  L(4, 20, "1.03527036749193e3")
  L(780, 20, "! 参考 Bρ: 50 MeV 质子.")
  L(4, 38, "2")
  L(780, 38, "! Create 粒子 individually,")
  L(4, 56, "3 1")
  L(950, 56, "! three 粒子.")
  L(4, 76, "+36.85e-1 0. 0. 0. 0. 1.001 'p'")
  L(270, 76, "! 色差 轨道 坐标 Y0 与 T0 用于 D=1.001 相对 刚度.")
  L(4, 96, "0. 0. 0. 0. 0. 1.   'o'")
  L(960, 96, "! 在-动量 轨道.")
  L(4, 116, "-36.85e-1 0. 0. 0. 0. 0.999 'm'")
  L(270, 116, "! 色差 轨道 坐标 Y0 与 T0 用于 D=0.999 相对 刚度.")
  L(4, 136, "1 1 1")
})
