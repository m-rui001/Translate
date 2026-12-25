// 图 10.3：从复制流形上的 zeta 到轨形 z 的坐标变换
#set page(width: 15cm, height: (15 * 181 / 1133) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 1133
#let H = 181
#let u = 15 / W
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
  // 左：zeta 平面上的矩形区域（灰色）
  draw.rect(P(40, 35), P(310, 175), fill: rgb("#d9d9d9"), stroke: 1.2pt + ink)
  draw.line(P(40, 105), P(310, 105), stroke: 1.4pt + ink)
  draw.content(P(20, 105), text(size: 12pt)[$zeta$])
  draw.content(P(100, 105), text(size: 10pt)[$x_1$])
  draw.content(P(260, 105), text(size: 10pt)[$x_2$])
  draw.content(P(175, 20), text(size: 10pt)[$cal(M)_n$])
  // 中：w = (zeta - x1)/(x2 - zeta) 平面，圆盘割线
  draw.circle(P(600, 105), radius: 70 * u, fill: rgb("#d9d9d9"), stroke: 1.2pt + ink)
  draw.line(P(530, 105), P(670, 105), stroke: 1.4pt + ink)
  draw.content(P(575, 105), text(size: 10pt)[0])
  draw.content(P(620, 105), text(size: 10pt)[1])
  draw.content(P(600, 20), text(size: 11pt)[$w = (zeta - x_1) slash (x_2 - zeta)$])
  // 右：z 平面上的轨形（n 个披萨片）
  let cx = 1010
  let cy = 105
  for k in range(0, 6) {
    let a0 = k * 60deg
    draw.line(P(cx, cy), P(cx + 68 * calc.cos(a0), cy + 68 * calc.sin(a0)), stroke: 1.1pt + ink)
  }
  draw.circle(P(cx, cy), radius: 68 * u, fill: rgb("#d9d9d9"), stroke: 1.2pt + ink)
  for k in range(0, 6) {
    let a0 = k * 60deg
    draw.line(P(cx, cy), P(cx + 68 * calc.cos(a0), cy + 68 * calc.sin(a0)), stroke: 1.1pt + ink)
  }
  draw.content(P(cx, 20), text(size: 11pt)[$z = w^(1 slash n)$])
  draw.content(P(cx + 80, 105), anchor: "west", text(size: 10pt)[$n = 6$])
  draw.content(P(600, 175), text(size: 10pt)[$x = 1 slash n$（轨形）])
})
