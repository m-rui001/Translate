// 图 4.23  两面板：Tune 随能量变化（来自 zgoubi.MATRIX.out）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 4.46cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4pt)
#let W = 326
#let H = 104
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let red = rgb("#c0392b")
#let blue = rgb("#2f5fc0")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let panel(ox, ttl) = {
    draw.rect(P(ox, 20), P(ox + 140, 88), stroke: 0.4pt, fill: none)
    draw.content(P(ox + 70, 8), anchor: "center", text(3.6pt)[#ttl])
    // 横轴 Kinetic E [MeV] 0.5..6
    for k in range(5) {
      let x = ox + 6 + k * 32
      draw.line(P(x, 88), P(x, 84), stroke: 0.3pt)
      draw.content(P(x, 94), anchor: "center", text(3.4pt)[#(0.5 + k * 1.5)])
    }
    // 左轴 0.85..1.05
    for k in range(5) {
      let y = 88 - k * 17
      draw.line(P(ox, y), P(ox + 3, y), stroke: 0.3pt)
      draw.content(P(ox - 2, y), anchor: "east", text(3.2pt)[#(0.85 + k * 0.05)])
    }
    // 右轴 0.1..0.5
    for k in range(5) {
      let y = 88 - k * 17
      draw.content(P(ox + 143, y), anchor: "west", text(3.2pt)[#(0.1 + k * 0.1)])
    }
    draw.content(P(ox + 70, 100), anchor: "center", text(3.4pt)[动能 E [MeV]])
  }
  panel(8, [工作点随能量的变化， 来自 zgoubi.MATRIX.out])
  panel(174, [工作点随能量的变化， 来自 zgoubi.MATRIX.out])
  // 左图：黑点水平、红虚线下降、蓝实线下降
  for k in range(9) {
    draw.circle(P(18 + k * 15, 36), radius: 0.7 * u, fill: rgb("#222"), stroke: none)
  }
  for k in range(9) {
    let t = k / 8
    draw.circle(P(18 + t * 120, 34 + t * 8), radius: 0.7 * u, fill: red, stroke: none)
    draw.circle(P(18 + t * 120, 86 - t * 34), radius: 0.7 * u, fill: blue, stroke: none)
  }
  draw.line(P(18, 34), P(138, 42), stroke: (paint: red, thickness: 0.4pt, dash: "dashed"))
  draw.line(P(18, 86), P(138, 52), stroke: (paint: blue, thickness: 0.4pt))
  // 右图：黑点、蓝虚线下降、红/绿上升
  for k in range(9) {
    let t = k / 8
    draw.circle(P(184 + t * 120, 40 + t * 26), radius: 0.7 * u, fill: rgb("#222"), stroke: none)
    draw.circle(P(184 + t * 120, 84 - t * 44), radius: 0.7 * u, fill: blue, stroke: none)
    draw.circle(P(184 + t * 120, 80 - t * 30), radius: 0.7 * u, fill: red, stroke: none)
  }
  draw.line(P(184, 84), P(304, 42), stroke: (paint: blue, thickness: 0.4pt, dash: "dashed"))
  draw.line(P(184, 40), P(304, 66), stroke: (paint: rgb("#222"), thickness: 0.4pt, dash: "dashed"))
})
