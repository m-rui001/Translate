// 图 3.46  两面板：左：两条上升曲线（黑/橙）；右：绿色曲线与红蓝数据点
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 4.10cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4.5pt)
#let W = 326
#let H = 114
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let red = rgb("#c0392b")
#let blue = rgb("#2f5fc0")
#let green = rgb("#2f9a6f")
#let orange = rgb("#c09a20")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左图
  draw.rect(P(44, 16), P(150, 96), stroke: 0.4pt, fill: none)
  let c1 = ()
  let c2 = ()
  for k in range(31) {
    let t = k / 30
    c1.push(P(48 + t * 96, 90 - 30 * calc.pow(t, 1.6)))
    c2.push(P(48 + t * 96, 92 - 14 * calc.pow(t, 1.2)))
  }
  draw.line(..c1, stroke: (paint: rgb("#222"), thickness: 0.6pt))
  draw.line(..c2, stroke: (paint: orange, thickness: 0.6pt))
  for k in range(8) {
    let t = k / 7
    draw.circle(P(48 + t * 96, 90 - 30 * calc.pow(t, 1.6)), radius: 0.7 * u, fill: rgb("#222"), stroke: none)
    draw.circle(P(48 + t * 96, 92 - 14 * calc.pow(t, 1.2)), radius: 0.7 * u, fill: orange, stroke: none)
  }
  for k in range(5) {
    draw.content(P(44 + k * 26, 102), anchor: "center", text(3.5pt)[#(k * 0.2)])
    draw.content(P(40, 94 - k * 20), anchor: "east", text(3.5pt)[#(k * 0.5)])
  }
  draw.content(P(96, 8), anchor: "center", text(4pt)[$Delta S$])
  // 右图
  draw.rect(P(190, 16), P(304, 96), stroke: 0.4pt, fill: none)
  let c3 = ()
  for k in range(31) {
    let t = k / 30
    c3.push(P(194 + t * 106, 92 - 10 * t - 4 * t * t))
  }
  draw.line(..c3, stroke: (paint: green, thickness: 0.6pt))
  for k in range(7) {
    let t = k / 6
    draw.circle(P(194 + t * 106, 90 - 10 * t * 0.9), radius: 0.7 * u, fill: blue, stroke: none)
    draw.circle(P(194 + t * 106, 92 - 12 * t * 1.1), radius: 0.7 * u, fill: red, stroke: none)
  }
  for k in range(5) {
    draw.content(P(190 + k * 26, 102), anchor: "center", text(3.5pt)[#(k * 0.1)])
  }
  draw.content(P(250, 8), anchor: "center", text(4pt)[$B rho$])
})
