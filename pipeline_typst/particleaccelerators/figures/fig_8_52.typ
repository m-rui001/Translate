// 图 8.52  Zgoubi 输入：五个粒子（D=1.01、1.00、0.99 及 Z0=5cm、20cm 偏移）
// 原图 1107×238 px，等宽终端文本
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15.6cm, height: 3.05cm, margin: 0pt)
#let W = 1107
#let H = 238
#let u = 17 / 1327
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, sz: 7.4pt) = draw.content(P(x, y), anchor: "north-west",
  text(font: ("Courier New", "Consolas"), size: sz, raw(s)))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  L(4, 2, "'OBJET'")
  L(4, 22, "1.03527036749193e3")
  L(780, 22, "! 参考 Bρ: 50 MeV 质子.")
  L(4, 42, "2")
  L(780, 42, "! Create 粒子 individually,")
  L(4, 62, "5 1")
  L(950, 62, "! five 粒子.")
  L(4, 82, "+36.85e-1 0. 0. 0. 0. 1.01 'p'")
  L(360, 82, "! 色差 轨道 坐标 用于 D=1.01 相对 刚度.")
  L(4, 102, "0. 0. 0. 0. 0. 1.   'o'")
  L(960, 102, "! 在-动量 闭合轨道.")
  L(4, 122, "-36.85e-1 0. 0. 0. 0. 0.99 'm'")
  L(360, 122, "! 色差 轨道 坐标 用于 D=0.99 相对 刚度.")
  L(4, 142, "0. 0. 5. 0. 0. 1.   'm'")
  L(720, 142, "! 初始 垂直 excursion 为 Z0= 5 cm off-mid-平面.")
  L(4, 162, "0. 0. 20. 0. 0. 1.  'm'")
  L(720, 162, "! 初始 垂直 excursion 为 Z0=20 cm off-mid-平面.")
  L(4, 182, "1 1 1 1 1")
})
