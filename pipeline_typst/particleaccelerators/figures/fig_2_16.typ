// 图 2.16  静电 N 电极透镜（N = 3）：L1、L2、L3 三管，V1/V2 电压，间距 D
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 4.35cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt)
#let W = 284
#let H = 103
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 三根圆管（左右端以椭圆弧表示）
  // 管 1
  draw.line(P(14, 28), P(74, 28), stroke: (paint: rgb("#2a4f8f"), thickness: 0.7pt))
  draw.line(P(14, 70), P(74, 70), stroke: (paint: rgb("#2a4f8f"), thickness: 0.7pt))
  draw.line(P(14, 28), P(10, 40), P(10, 58), P(14, 70), stroke: (paint: rgb("#2a4f8f"), thickness: 0.6pt))
  draw.line(P(74, 28), P(78, 40), P(78, 58), P(74, 70), stroke: (paint: rgb("#2a4f8f"), thickness: 0.6pt))
  draw.content(P(44, 48), anchor: "center", text(9pt)[$V_1$])
  // 管 2
  draw.line(P(104, 30), P(164, 30), stroke: (paint: rgb("#2a4f8f"), thickness: 0.7pt))
  draw.line(P(104, 68), P(164, 68), stroke: (paint: rgb("#2a4f8f"), thickness: 0.7pt))
  draw.line(P(104, 30), P(100, 42), P(100, 56), P(104, 68), stroke: (paint: rgb("#2a4f8f"), thickness: 0.6pt))
  draw.line(P(164, 30), P(168, 42), P(168, 56), P(164, 68), stroke: (paint: rgb("#2a4f8f"), thickness: 0.6pt))
  draw.content(P(134, 48), anchor: "center", text(9pt)[$V_2$])
  // 管 3
  draw.line(P(194, 28), P(254, 28), stroke: (paint: rgb("#2a4f8f"), thickness: 0.7pt))
  draw.line(P(194, 70), P(254, 70), stroke: (paint: rgb("#2a4f8f"), thickness: 0.7pt))
  draw.line(P(194, 28), P(190, 40), P(190, 58), P(194, 70), stroke: (paint: rgb("#2a4f8f"), thickness: 0.6pt))
  draw.line(P(254, 28), P(258, 40), P(258, 58), P(254, 70), stroke: (paint: rgb("#2a4f8f"), thickness: 0.6pt))
  draw.content(P(224, 48), anchor: "center", text(9pt)[$V_1$])
  // 轴线
  draw.line(P(0, 49), P(280, 49), stroke: (paint: black, thickness: 0.4pt, dash: "dashed"),
    mark: (end: "stealth", fill: black, scale: 0.5))
  draw.content(P(280, 40), anchor: "center", text(7pt)[$z$])
  // 标注线
  draw.line(P(14, 74), P(14, 86), stroke: 0.4pt)
  draw.line(P(74, 74), P(74, 86), stroke: 0.4pt)
  draw.line(P(14, 82), P(74, 82), stroke: 0.4pt)
  draw.content(P(44, 94), anchor: "center", text(8pt)[$L_1$])
  draw.line(P(78, 74), P(78, 86), stroke: 0.4pt)
  draw.line(P(100, 74), P(100, 86), stroke: 0.4pt)
  draw.line(P(78, 82), P(100, 82), stroke: 0.4pt)
  draw.content(P(89, 94), anchor: "center", text(8pt)[$D$])
  draw.line(P(104, 74), P(104, 86), stroke: 0.4pt)
  draw.line(P(164, 74), P(164, 86), stroke: 0.4pt)
  draw.line(P(104, 82), P(164, 82), stroke: 0.4pt)
  draw.content(P(134, 94), anchor: "center", text(8pt)[$L_2$])
  draw.line(P(168, 74), P(168, 86), stroke: 0.4pt)
  draw.line(P(190, 74), P(190, 86), stroke: 0.4pt)
  draw.line(P(168, 82), P(190, 82), stroke: 0.4pt)
  draw.content(P(179, 94), anchor: "center", text(8pt)[$D$])
  draw.line(P(194, 74), P(194, 86), stroke: 0.4pt)
  draw.line(P(254, 74), P(254, 86), stroke: 0.4pt)
  draw.line(P(194, 82), P(254, 82), stroke: 0.4pt)
  draw.content(P(224, 94), anchor: "center", text(8pt)[$L_3$])
  // 半径 R0 标注
  draw.line(P(78, 49), P(78, 28), stroke: 0.4pt)
  draw.content(P(84, 38), anchor: "west", text(7pt)[$R_0$])
})
