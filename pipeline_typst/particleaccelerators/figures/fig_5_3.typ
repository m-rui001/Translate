// 图 5.3  Zgoubi 输出：FAISCEAU / TRACE DU FAISCEAU（220 号元素，1 条轨迹）
// 原图为终端等宽文本截图（1327×192），逐行按像素坐标排版重现
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 17cm, height: 2.46cm, margin: 0pt)
#set text(font: ("Courier New", "Consolas"), size: 8pt, lang: "en")
#let W = 1327
#let H = 192
#let u = 17 / W
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, sz: 8pt) = draw.content(P(x, y), anchor: "north-west",
  text(font: ("Courier New", "Consolas"), size: sz, raw(s)))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  L(4, 2, "o  220  Keyword, 标签(s) :  FAISCEAU")
  L(258, 26, "TRACE DU FAISCEAU")
  L(195, 50, "(follows element #    219)")
  L(650, 50, "1 轨迹")
  L(310, 74, "OBJET")
  L(870, 74, "FAISCEAU")
  L(90, 98, "D        Y(cm)     T(mr)      Z(cm)     P(mr)      S(cm)   D-1       Y(cm)     T(mr)      Z(cm)     P(mr)     S(cm)")
  L(2, 120, "o  1  1.0000  122.000      0.000      0.000     0.000     0.0000  0.0000  122.000   -0.000     0.000     0.000   7.665486E+02   1")
  L(320, 162, "飞行时间 (μs) :  4.17943566E-02  质量 (MeV/c²) :   0.510999")
})
