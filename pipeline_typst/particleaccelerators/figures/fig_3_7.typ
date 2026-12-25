// 图 3.7  移动参考系、弯转轨道与磁场方向（r(s)、R0、C、M、M0）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 11cm, height: 7.4cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt)
#let W = 141
#let H = 95
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 圆弧轨道（参考轨迹）
  draw.line(P(16, 86), P(40, 58), P(72, 38), P(110, 30), P(136, 34),
    stroke: (paint: black, thickness: 0.8pt))
  // 中心 C 与半径 R0
  draw.circle(P(8, 92), radius: 0.8 * u, fill: black, stroke: none)
  draw.content(P(14, 98), anchor: "center", text(8pt)[$C$])
  draw.line(P(8, 92), P(72, 38), stroke: (paint: black, thickness: 0.5pt, dash: "dashed"))
  draw.line(P(8, 92), P(40, 58), stroke: (paint: black, thickness: 0.5pt, dash: "dashed"))
  draw.content(P(24, 62), anchor: "center", text(8pt)[$R_0$])
  draw.content(P(56, 74), anchor: "center", text(7pt)[$r(s)$])
  // M0 点与局部分解
  draw.circle(P(82, 36), radius: 0.8 * u, fill: black, stroke: none)
  draw.content(P(82, 26), anchor: "center", text(8pt)[$M_0$])
  draw.line(P(82, 36), P(82, 8), stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.45))
  draw.content(P(84, 6), anchor: "west", text(8pt)[$y$])
  draw.line(P(82, 36), P(128, 20), stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.45))
  draw.content(P(132, 18), anchor: "west", text(8pt)[$x$])
  // s 切向箭头
  draw.line(P(82, 36), P(122, 58), stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.45))
  draw.content(P(126, 60), anchor: "west", text(8pt)[$s$])
  // 上游点 M 与参考轨迹
  draw.circle(P(48, 52), radius: 0.8 * u, fill: black, stroke: none)
  draw.content(P(46, 42), anchor: "center", text(8pt)[$M$])
  draw.line(P(48, 52), P(94, 44), stroke: 0.5pt, mark: (end: "stealth", fill: black, scale: 0.4))
  draw.content(P(96, 42), anchor: "west", text(7pt)[$bold("v")$])
  draw.line(P(38, 58), P(72, 38), P(110, 30), stroke: (paint: black, thickness: 0.5pt, dash: "dashed"))
  draw.content(P(26, 40), anchor: "center", text(6pt)[参考])
  // 磁场 B 向上（粗箭头）
  draw.line(P(74, 94), P(74, 66), stroke: (paint: black, thickness: 1.6pt),
    mark: (end: "stealth", fill: black, scale: 0.55))
  draw.content(P(82, 84), anchor: "west", text(9pt)[$bold("B")$])
})
