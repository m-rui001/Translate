// 图 5.11  Zgoubi 输出：浓度椭圆（Concentration ellipses），135 keV 初始分布（末尾残留 {\tiny）
// 原图为等宽终端文本（1281×117）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16.4cm, height: 1.5cm, margin: 0pt)
#let W = 1281
#let H = 117
#let u = 17 / 1327
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, sz: 7.6pt) = draw.content(P(x, y), anchor: "north-west",
  text(font: ("Courier New", "Consolas"), size: sz, raw(s)))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  L(4, 2, "-----------------  集中椭圆 :")
  L(28, 26, "表面/π")
  L(260, 26, "α")
  L(430, 26, "β")
  L(590, 24, "<X>")
  L(760, 24, "<XP>")
  L(880, 20, "粒子数")
  L(880, 42, "椭圆内、椭圆外")
  L(1080, 26, "比值")
  L(1170, 26, "空间")
  L(28, 68, "5.0000E-07 [m.rad]")
  L(290, 68, "1.5176E-16")
  L(430, 68, "1.2860E+00")
  L(580, 68, "1.220000E+00")
  L(760, 68, "2.222614E-19")
  L(940, 68, "30")
  L(1020, 68, "30")
  L(1090, 68, "1.000")
  L(1190, 68, "(Y,T)")
  L(4, 96, "{\\tiny")
})
