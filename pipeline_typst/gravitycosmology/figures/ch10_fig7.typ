// 图 10.7：Z(1) 与 Z(n)
#set page(width: 14cm, height: (14 * 245 / 1075) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 1075
#let H = 245
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ell(cx, cy, rx, ry, col: ink, w: 1pt, dash: none, fill: none) = {
    let st = if dash == none { (paint: col, thickness: w) } else { (paint: col, thickness: w, dash: dash) }
    ellipse-px(P, cx, cy, rx, ry, fill: fill, stroke: st)
  }
  let cyl(cx, y0, y1, rx, ry, col: ink, w: 1.2pt, fill: none, back: true) = {
    if back { draw.line(P(cx - rx, y0), P(cx - rx, y1), stroke: w + col); draw.line(P(cx + rx, y0), P(cx + rx, y1), stroke: w + col) }
    ellipse-px(P, cx, y1, rx, ry, fill: fill, stroke: w + col)
    draw.line(P(cx - rx, y0), P(cx - rx, y1), stroke: w + col)
    draw.line(P(cx + rx, y0), P(cx + rx, y1), stroke: w + col)
    ellipse-px(P, cx, y0, rx, ry, fill: white, stroke: w + col)
  }
  // Z(1) 小圆柱
  cyl(160, 95, 50, 92, 24)
  draw.line(P(70, 120), P(250, 120), stroke: 1pt + rgb("#2e6da4"))
  draw.line(P(70, 120), P(250, 120), stroke: 2pt + rgb("#2e6da4"))
  draw.content(P(160, 150), text(size: 9pt)[$beta$])
  draw.content(P(160, 200), text(size: 12pt)[$Z(1)$])
  // Z(n) 较大圆柱，带 n 个小圈
  cyl(650, 110, 45, 150, 32)
  for k in range(0, 5) {
    let xx = 560 + k * 40
    draw.circle(P(xx, 95), radius: 9 * u, stroke: 0.9pt + ink)
  }
  draw.content(P(650, 220), text(size: 12pt)[$Z(n)$])
  draw.content(P(650, 140), text(size: 9pt)[$beta$])
})
