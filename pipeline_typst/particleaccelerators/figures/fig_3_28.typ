// 图 3.28  两幅线图：左：两条近线性曲线（黑/红）；右：蓝色凸曲线
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 5.79cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5pt)
#let W = 284
#let H = 137
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let red = rgb("#c0392b")
#let blue = rgb("#2f5fc0")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左图
  draw.rect(P(30, 18), P(136, 108), stroke: 0.5pt, fill: none)
  for k in range(5) {
    let x = 30 + k * 26.5
    draw.line(P(x, 108), P(x, 103), stroke: 0.4pt)
    draw.content(P(x, 116), anchor: "center", text(4pt)[#(k * 5)])
    let y = 108 - k * 22.5
    draw.line(P(30, y), P(35, y), stroke: 0.4pt)
    draw.content(P(26, y), anchor: "east", text(4pt)[#(k * 10)])
  }
  draw.line(P(32, 106), P(134, 20), stroke: (paint: rgb("#222"), thickness: 0.6pt))
  draw.line(P(32, 86), P(134, 20), stroke: (paint: red, thickness: 0.6pt))
  for k in range(8) {
    draw.circle(P(38 + k * 13, 98 - k * 11), radius: 0.6 * u, fill: red, stroke: none)
  }
  draw.content(P(84, 128), anchor: "center", text(4.5pt)[$Z$ [m]])
  draw.content(P(14, 62), anchor: "center", text(4.5pt, rotate(-90deg)[$B$ [mT]]))
  // 右图
  draw.rect(P(168, 18), P(272, 108), stroke: 0.5pt, fill: none)
  for k in range(5) {
    let x = 168 + k * 26
    draw.line(P(x, 108), P(x, 103), stroke: 0.4pt)
    draw.content(P(x, 116), anchor: "center", text(4pt)[#(k * 6)])
    let y = 108 - k * 22.5
    draw.line(P(168, y), P(173, y), stroke: 0.4pt)
    draw.content(P(164, y), anchor: "east", text(4pt)[#(k * 200)])
  }
  let pts = ()
  for k in range(31) {
    let t = k / 30
    pts.push(P(170 + t * 100, 106 - 88 * calc.sqrt(t)))
  }
  draw.line(..pts, stroke: (paint: blue, thickness: 0.7pt))
  draw.content(P(220, 128), anchor: "center", text(4.5pt)[$x$ [m]])
  draw.content(P(152, 62), anchor: "center", text(4.5pt, rotate(-90deg)[$B$ [mT]]))
  // 标题
  draw.content(P(84, 8), anchor: "center", text(4.5pt)[$B(x)$])
  draw.content(P(220, 8), anchor: "center", text(4.5pt)[$B(x)$])
})
