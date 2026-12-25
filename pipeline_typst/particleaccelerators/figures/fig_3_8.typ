// 图 3.8  弯转磁铁极面间的电场 E（橙）与磁场 B（红），中平面与径向坐标 r
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 6.75cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt)
#let W = 214
#let H = 120
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let blue = rgb("#4a6fc4")
#let red = rgb("#c0392b")
#let orange = rgb("#d07020")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 上下极面（弧形，蓝色）
  draw.line(P(18, 32), P(58, 26), P(112, 28), P(176, 42), P(206, 62),
    stroke: (paint: blue, thickness: 0.8pt))
  draw.line(P(18, 46), P(58, 40), P(112, 42), P(176, 56), P(196, 70),
    stroke: (paint: blue, thickness: 0.8pt))
  draw.line(P(18, 86), P(58, 96), P(112, 104), P(176, 110), P(204, 108),
    stroke: (paint: blue, thickness: 0.8pt))
  draw.line(P(18, 72), P(58, 82), P(112, 90), P(176, 96), P(200, 96),
    stroke: (paint: blue, thickness: 0.8pt))
  draw.content(P(54, 14), anchor: "center", text(8pt, fill: blue)[磁极（南）])
  draw.content(P(70, 118), anchor: "center", text(8pt, fill: blue)[磁极（北）])
  // 两垂线（极间）与坐标轴
  draw.line(P(14, 58), P(206, 58), stroke: (paint: black, thickness: 0.6pt),
    mark: (end: "stealth", fill: black, scale: 0.45))
  draw.content(P(200, 48), anchor: "center", text(7pt)[r])
  draw.content(P(150, 50), anchor: "center", text(6pt)[中平面])
  draw.line(P(40, 112), P(40, 22), stroke: (paint: black, thickness: 0.5pt),
    mark: (end: "stealth", fill: black, scale: 0.4))
  draw.content(P(44, 16), anchor: "west", text(7pt)[$y$])
  // 测点 A、B 与上方标签
  draw.content(P(28, 26), anchor: "center", text(7pt)[$A$])
  draw.content(P(28, 46), anchor: "center", text(7pt)[$B$])
  draw.content(P(34, 26), anchor: "center", text(6pt)[$y = 0$])
  draw.content(P(8, 52), anchor: "center", text(6pt)[$90°$])
  // 电场箭头（橙，向下）
  draw.line(P(74, 40), P(74, 66), stroke: (paint: orange, thickness: 1.2pt),
    mark: (end: "stealth", fill: orange, scale: 0.5))
  draw.line(P(116, 42), P(116, 56), stroke: (paint: orange, thickness: 1.2pt),
    mark: (end: "stealth", fill: orange, scale: 0.5))
  draw.content(P(62, 46), anchor: "east", text(8pt, fill: orange)[$bold("E")$])
  // 磁场箭头（红，竖直）
  draw.line(P(146, 36), P(146, 80), stroke: (paint: red, thickness: 1.2pt),
    mark: (end: "stealth", fill: red, scale: 0.5))
  draw.line(P(160, 50), P(160, 92), stroke: (paint: red, thickness: 1.2pt),
    mark: (end: "stealth", fill: red, scale: 0.5))
  draw.content(P(150, 28), anchor: "center", text(8pt, fill: red)[$bold("B")$])
  draw.content(P(186, 40), anchor: "center", text(7pt, fill: red)[$bold("B") = B_y$])
  // 中间虚线（中平面）
  draw.line(P(30, 58), P(196, 58), stroke: (paint: black, thickness: 0.4pt, dash: "dashed"))
})
