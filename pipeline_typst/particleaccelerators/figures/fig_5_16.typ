// 图 5.16  Zgoubi 输出：辐射光子 rms 能量、最小/最大光子、光子总数与每圈/每步平均数
// 原图为等宽终端文本（1219×157）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15.6cm, height: 2.01cm, margin: 0pt)
#let W = 1219
#let H = 157
#let u = 17 / 1327
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, sz: 7.2pt) = draw.content(P(x, y), anchor: "north-west",
  text(font: ("Courier New", "Consolas"), size: sz, raw(s)))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  L(2, 2, "辐射光子的均方根能量 :                    3.2685214E-02 keV")
  L(2, 24, "Smallest, BIGEST 光子 :                     1.2536E-14    9.8729E+03   keV")
  L(2, 46, "数量 光子 辐射 - 总计 :                        409182.0")
  L(320, 68, "- 每 粒子 每 圈次 :                      40.91820")
  L(320, 90, "- 每 粒子, 每 步长 :                    4.7359028E-02")
})
