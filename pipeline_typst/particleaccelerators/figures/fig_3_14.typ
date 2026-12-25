// 图 3.14  极坐标网格上的自旋/轨道矢量分布（同心环状点阵）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 11cm, height: 11cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.5pt)
#let W = 256
#let H = 256
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标框 -0.8..0.8
  draw.rect(P(26, 22), P(230, 226), stroke: (paint: rgb("#333"), thickness: 0.5pt), fill: none)
  for k in range(9) {
    let t = k / 8
    draw.line(P(26 + t * 204, 226), P(26 + t * 204, 221), stroke: 0.4pt)
    draw.content(P(26 + t * 204, 236), anchor: "center", text(5pt)[#(-0.8 + t * 1.6)])
    draw.line(P(26, 226 - t * 204), P(31, 226 - t * 204), stroke: 0.4pt)
    draw.content(P(20, 226 - t * 204), anchor: "east", text(5pt)[#(-0.8 + t * 1.6)])
  }
  draw.content(P(128, 250), anchor: "center", text(6pt)[$X_("Lab")$ [m]])
  draw.content(P(10, 124), anchor: "center", text(6pt, rotate(-90deg)[$Y_("Lab")$ [m]]))
  // 同心环与径向点（形成圆形点阵）
  for r in range(1, 14) {
    let rr = r * 7.4
    let n = calc.max(6, int(r * 6))
    for k in range(n) {
      let a = 2 * calc.pi * k / n + r * 0.12
      draw.circle(P(128 + rr * calc.cos(a), 124 + rr * calc.sin(a)), radius: 0.65 * u, fill: rgb("#2a3d33"), stroke: none)
    }
  }
  // 中央十字
  draw.line(P(128, 32), P(128, 216), stroke: (paint: rgb("#c0392b"), thickness: 0.5pt))
  draw.line(P(36, 124), P(220, 124), stroke: (paint: rgb("#c0392b"), thickness: 0.5pt))
  draw.circle(P(128, 124), radius: 2 * u, fill: white, stroke: (paint: rgb("#333"), thickness: 0.5pt))
})
