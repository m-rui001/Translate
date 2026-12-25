// 图 12.39 管端活塞振动：封闭管左端、右端活塞以速度 U e^{jωt} 振动
#set page(width: 14cm, height: 2.86cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 543
#let H = 111
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 管壁
  draw.line(P(15, 12), P(440, 12), stroke: 1.8pt + ink)
  draw.line(P(15, 98), P(440, 98), stroke: 1.8pt + ink)
  draw.line(P(15, 12), P(15, 98), stroke: 2.4pt + ink)
  // 右端活塞（灰色板 + 连杆）
  draw.rect(P(425, 25), P(442, 85), fill: luma(150), stroke: 1.4pt + ink)
  draw.line(P(442, 55), P(465, 55), stroke: 1.4pt + ink)
  // 双箭头与振动速度标注
  draw.line(P(465, 55), P(530, 55), stroke: 1.4pt + ink, mark: (start: "stealth", end: "stealth", fill: ink, scale: 0.75))
  draw.content(P(480, 32), anchor: "center", text(size: 12pt)[$hat(U) e^(j omega t)$])
})
