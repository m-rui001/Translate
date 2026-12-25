// 图 5.15  Zgoubi 输出：同步辐射蒙特卡罗统计（平均能量损失、临界能量、平均光子能量）
// 原图为等宽终端文本（1075×158）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13.8cm, height: 2.02cm, margin: 0pt)
#let W = 1075
#let H = 158
#let u = 17 / 1327
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, sz: 7.2pt) = draw.content(P(x, y), anchor: "north-west",
  text(font: ("Courier New", "Consolas"), size: sz, raw(s)))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  L(2, 2, "* Monte Carlo S.R. statistics, 来自 beginning 的 structure,")
  L(40, 20, "10000 粒子,  a 总计 的       8640000 integration 步长 :")
  L(2, 40, "  平均能量损失 每 粒子 每 圈次 :        0.7252923      keV.")
  L(2, 60, "  Critical 能量 光子 (平均) :        5.7107747E-02 keV")
  L(2, 80, "  平均 能量 辐射光子 :        1.7725422E-02 keV")
})
