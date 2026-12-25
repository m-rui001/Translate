// 图 8.4：Mandelbrot-Given 曲线若干代的示意图
// 全部为水平/竖直线段构成的分形结构；坐标按原图像素量取。
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 6.84cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let W = 744
#let H = 424
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)

// 水平线段 (x0, x1, y)
#let hsegs = (
  (461,529,12), (394,596,74), (332,455,141), (535,658,141),
  (13,80,208), (332,455,208), (535,658,208), (259,327,214),
  (462,529,214), (663,731,214), (0,147,276), (193,743,276),
  (332,455,343), (535,658,343), (332,455,410), (535,658,410),
)
// 竖直线段 (y0, y1, x)
#let vsegs = (
  (208,343,13), (208,343,80), (214,337,260), (214,337,327),
  (141,209,332), (343,411,332), (74,423,395), (12,135,462),
  (214,337,462), (12,135,529), (214,337,529), (74,423,597),
  (141,209,658), (343,411,658), (214,337,664), (214,337,731),
)

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let st = (thickness: 0.9pt, paint: luma(35))
  for (x0, x1, y) in hsegs { draw.line(P(x0, y), P(x1, y), stroke: st) }
  for (y0, y1, x) in vsegs { draw.line(P(x, y0), P(x, y1), stroke: st) }
})
