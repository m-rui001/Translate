// 图 2.18  20 keV 质子双势透镜会聚轨迹（Y 随 S 的变化，红竖线为透镜区间）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 11cm, height: 7.84cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6pt)
#let W = 284
#let H = 144
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
// 像素坐标（图像内绘图区）：x: 40..250, y: 22..122
#let X(s) = 40 + s * 21.0
#let Y(v) = 72 - v * 25.0
#let P2(x, y) = P(X(x), Y(y))
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(40, 22), P(250, 122), stroke: (paint: black, thickness: 0.6pt), fill: none)
  // 坐标刻度与标签
  for k in range(6) {
    draw.line(P(X(k * 2), 122), P(X(k * 2), 118), stroke: 0.4pt)
    draw.content(P2(k * 2, -0.25), anchor: "north", text(6pt)[#(k * 2)])
  }
  for k in range(-2, 3) {
    if calc.rem(k, 1) == 0 {
      draw.line(P(40, Y(k)), P(44, Y(k)), stroke: 0.4pt)
      draw.content(P(36, Y(k)), anchor: "east", text(6pt)[#k])
    }
  }
  draw.content(P(145, 8), anchor: "center", text(6pt)[S (m)])
  draw.content(P(14, 72), anchor: "center", text(6pt, rotate(-90deg)[Y (cm)]))
  draw.content(P(40, 16), anchor: "west", text(5pt)[Zgoubi ...])
  // 水平轴线
  draw.line(P(40, Y(0)), P(250, Y(0)), stroke: (paint: black, thickness: 0.35pt, dash: "dotted"))
  // 透镜区域红竖线
  draw.line(P(X(0.9), 22), P(X(0.9), 122), stroke: (paint: rgb("#c0392b"), thickness: 0.6pt))
  draw.line(P(X(1.2), 22), P(X(1.2), 122), stroke: (paint: rgb("#c0392b"), thickness: 0.6pt))
  draw.line(P(X(1.5), 22), P(X(1.5), 122), stroke: (paint: rgb("#c0392b"), thickness: 0.6pt))
  // 质子轨迹：三条初始 Y = -2, 0, +2（cm），在 S ≈ 8 m 会聚
  let ray(y0) = {
    let pts = ()
    for k in range(51) {
      let s = k / 5
      // 透镜前直线，透镜中过渡，之后线性会聚于 s = 8.2
      let y = if s < 1 { y0 } else { y0 * (8.2 - s) / (8.2 - 1) }
      pts.push(P2(s, y))
    }
    pts
  }
  for y0 in (-2, -1, 0, 1, 2) {
    draw.line(..ray(y0), stroke: (paint: rgb("#2f5fd0"), thickness: 0.6pt))
  }
  // 红色文字标注
  draw.content(P2(1.0, 1.75), anchor: "center", text(5pt, fill: rgb("#c0392b"))[透镜])
})
