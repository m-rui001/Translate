// 图 3.57  两面板：左：密集圆形点阵；右：随时间的衰减散点（黑/红）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 5.82cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5pt)
#let W = 327
#let H = 136
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let red = rgb("#c0392b")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左：密集圆形点阵
  draw.rect(P(8, 10), P(150, 118), stroke: 0.45pt, fill: none)
  let cx = 79
  let cy = 64
  for k in range(1, 18) {
    let rr = k * 3.5
    let n = calc.max(8, int(k * 5))
    for j in range(n) {
      let a = 2 * calc.pi * j / n + k * 0.1
      draw.circle(P(cx + rr * calc.cos(a), cy + rr * calc.sin(a)), radius: 0.55 * u, fill: rgb("#111"), stroke: none)
    }
  }
  for k in range(5) {
    let x = 8 + k * 35.5
    draw.line(P(x, 118), P(x, 114), stroke: 0.35pt)
    draw.content(P(x, 125), anchor: "center", text(4pt)[#(-600 + k * 300)])
    let y = 64 - k * 22
    draw.line(P(8, y), P(12, y), stroke: 0.35pt)
    draw.content(P(4, y), anchor: "east", text(3.6pt)[#(k * 0.3)])
  }
  draw.content(P(79, 134), anchor: "center", text(4.5pt)[$X_("Lab")$ [m]])
  draw.content(P(160, 64), anchor: "west", text(4.5pt, rotate(-90deg)[$Y_("Lab")$ (m)]))
  // 右：衰减散点图
  draw.rect(P(178, 10), P(318, 112), stroke: 0.45pt, fill: none)
  for k in range(6) {
    let x = 178 + k * 28
    draw.line(P(x, 112), P(x, 108), stroke: 0.35pt)
    draw.content(P(x, 120), anchor: "center", text(3.8pt)[#(k * 2)])
    let y = 112 - k * 20
    draw.line(P(178, y), P(182, y), stroke: 0.35pt)
    draw.content(P(174, y), anchor: "east", text(3.6pt)[#(k * 2)])
  }
  // 黑色方块（衰减慢）与红色圆点（衰减快）
  for k in range(16) {
    let t = k / 15
    let x = 184 + t * 128
    let y = 28 + 70 * calc.exp(-t * 2.4)
    draw.rect(P(x - 1.1, y - 1.1), P(x + 1.1, y + 1.1), fill: rgb("#111"), stroke: none)
    draw.circle(P(x, 34 + 66 * calc.exp(-t * 3.8)), radius: 1.0 * u, fill: red, stroke: none)
  }
  draw.content(P(248, 132), anchor: "center", text(4.5pt)[$t$ [s] (x 10$mu$s)] )
})
