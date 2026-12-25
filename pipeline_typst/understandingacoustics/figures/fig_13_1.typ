// 图 13.1 矩形房间的几何尺寸 Lx × Lz
#set page(width: 12.4cm, height: 7.28cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 717
#let H = 421
#let u = 12.4 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 房间矩形
  draw.rect(P(140, 70), P(590, 340), fill: none, stroke: 1.6pt + ink)
  // 尺寸标注 Lx（底部）
  draw.line(P(140, 372), P(590, 372), stroke: 1.2pt + ink, mark: (start: "stealth", end: "stealth", fill: ink, scale: 0.75))
  draw.line(P(140, 345), P(140, 388), stroke: 1.1pt + ink)
  draw.line(P(590, 345), P(590, 388), stroke: 1.1pt + ink)
  draw.content(P(365, 400), anchor: "center", text(size: 13pt, style: "italic")[$L_x$])
  // 尺寸标注 Lz（右侧）
  draw.line(P(622, 70), P(622, 340), stroke: 1.2pt + ink, mark: (start: "stealth", end: "stealth", fill: ink, scale: 0.75))
  draw.line(P(595, 70), P(638, 70), stroke: 1.1pt + ink)
  draw.line(P(595, 340), P(638, 340), stroke: 1.1pt + ink)
  draw.content(P(650, 205), anchor: "center", text(size: 13pt, style: "italic")[$L_z$])
})
