// 图 3.27  极坐标网格上的同心点阵（与图 3.14 同类的自旋/轨道矢量分布）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 11cm, height: 9.71cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.5pt)
#let W = 213
#let H = 188
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(14, 20), P(202, 172), stroke: (paint: rgb("#333"), thickness: 0.5pt), fill: none)
  let cx = 108
  let cy = 96
  for k in range(1, 16) {
    let rr = k * 4.6
    let n = calc.max(6, int(k * 6))
    for j in range(n) {
      let a = 2 * calc.pi * j / n + k * 0.1
      draw.circle(P(cx + rr * calc.cos(a), cy + rr * calc.sin(a)), radius: 0.62 * u, fill: rgb("#1a1a1a"), stroke: none)
    }
  }
  for k in range(9) {
    let t = k / 8
    draw.line(P(14 + t * 188, 172), P(14 + t * 188, 167), stroke: 0.4pt)
    draw.content(P(14 + t * 188, 181), anchor: "center", text(4.5pt)[#(-0.8 + t * 1.6)])
    draw.line(P(14, 172 - t * 152), P(19, 172 - t * 152), stroke: 0.4pt)
    draw.content(P(9, 172 - t * 152), anchor: "east", text(4.5pt)[#(-0.8 + t * 1.6)])
  }
  draw.content(P(108, 198), anchor: "center", text(5pt)[$X_("Lab")$ [m]])
  draw.content(P(4, 96), anchor: "center", text(5pt, rotate(-90deg)[$Y_("Lab")$ [m]]))
  draw.line(P(cx, 28), P(cx, 164), stroke: (paint: rgb("#c0392b"), thickness: 0.5pt))
  draw.line(P(22, 96), P(194, 96), stroke: (paint: rgb("#c0392b"), thickness: 0.5pt))
  draw.content(P(18, 10), anchor: "west", text(4pt)[Zgoubi ...])
})
