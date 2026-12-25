// 图 8.49  Zgoubi 输出：FAISCEAU / TRACE DU FAISCEAU（3 条轨迹，三条色散轨道数据）
// 原图 1197×213 px，等宽终端文本
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16.5cm, height: 2.94cm, margin: 0pt)
#let W = 1197
#let H = 213
#let u = 17 / 1327
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, sz: 6.9pt) = draw.content(P(x, y), anchor: "north-west",
  text(font: ("Courier New", "Consolas"), size: sz, raw(s)))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  L(4, 2, " 18  Keyword, 标签(s) :  FAISCEAU")
  L(400, 22, "TRACE DU FAISCEAU")
  L(350, 44, "(follows element #      17)")
  L(400, 68, "3 轨迹")
  L(270, 94, "OBJET")
  L(770, 94, "FAISCEAU")
  L(120, 116, "D       Y(cm)    T(mr)    Z(cm)    P(mr)    S(cm)          D-1      Y(cm)    T(mr)    Z(cm)    P(mr)    S(cm)")
  L(0, 140, "p  1   1.0010     3.685    0.000    0.000    0.000    0.0000   0.0010    3.685    0.000    0.000    0.000   4.278650E+03")
  L(0, 160, "o  1   1.0000     0.000    0.000    0.000    0.000    0.0000   0.0000    0.000    0.000    0.000    0.000   4.272614E+03")
  L(0, 180, "m  1   0.9990    -3.685    0.000    0.000    0.000    0.0000  -0.0010   -3.685   -0.000    0.000    0.000   4.266579E+03")
})
