// 图 2.17  双电位透镜：两管 V1、V2，长度 L1、L2，间距 D
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 10cm, height: 6.08cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let W = 171
#let H = 104
#let u = 10 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 管 1（左）
  draw.line(P(10, 30), P(70, 30), stroke: (paint: rgb("#2a4f8f"), thickness: 0.8pt))
  draw.line(P(10, 70), P(70, 70), stroke: (paint: rgb("#2a4f8f"), thickness: 0.8pt))
  draw.line(P(10, 30), P(6, 42), P(6, 58), P(10, 70), stroke: (paint: rgb("#2a4f8f"), thickness: 0.7pt))
  draw.line(P(70, 30), P(74, 42), P(74, 58), P(70, 70), stroke: (paint: rgb("#2a4f8f"), thickness: 0.7pt))
  draw.content(P(40, 50), anchor: "center", text(10pt)[$V_1$])
  // 管 2（右）
  draw.line(P(96, 30), P(156, 30), stroke: (paint: rgb("#2a4f8f"), thickness: 0.8pt))
  draw.line(P(96, 70), P(156, 70), stroke: (paint: rgb("#2a4f8f"), thickness: 0.8pt))
  draw.line(P(96, 30), P(92, 42), P(92, 58), P(96, 70), stroke: (paint: rgb("#2a4f8f"), thickness: 0.7pt))
  draw.line(P(156, 30), P(160, 42), P(160, 58), P(156, 70), stroke: (paint: rgb("#2a4f8f"), thickness: 0.7pt))
  draw.content(P(126, 50), anchor: "center", text(10pt)[$V_2$])
  // 轴线
  draw.line(P(0, 50), P(170, 50), stroke: (paint: black, thickness: 0.5pt, dash: "dashed"),
    mark: (end: "stealth", fill: black, scale: 0.5))
  draw.content(P(168, 42), anchor: "center", text(8pt)[$z$])
  // 半径 R0
  draw.line(P(74, 50), P(74, 30), stroke: 0.4pt)
  draw.content(P(80, 38), anchor: "west", text(8pt)[$R_0$])
  // 长度标注
  draw.line(P(10, 76), P(10, 90), stroke: 0.4pt)
  draw.line(P(70, 76), P(70, 90), stroke: 0.4pt)
  draw.line(P(10, 86), P(70, 86), stroke: 0.4pt)
  draw.content(P(40, 98), anchor: "center", text(9pt)[$L_1$])
  draw.line(P(74, 76), P(74, 90), stroke: 0.4pt)
  draw.line(P(92, 76), P(92, 90), stroke: 0.4pt)
  draw.line(P(74, 86), P(92, 86), stroke: 0.4pt)
  draw.content(P(83, 98), anchor: "center", text(9pt)[$D$])
  draw.line(P(96, 76), P(96, 90), stroke: 0.4pt)
  draw.line(P(156, 76), P(156, 90), stroke: 0.4pt)
  draw.line(P(96, 86), P(156, 86), stroke: 0.4pt)
  draw.content(P(126, 98), anchor: "center", text(9pt)[$L_2$])
})
