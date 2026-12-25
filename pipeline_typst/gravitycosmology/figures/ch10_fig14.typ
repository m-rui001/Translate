// 图 10.14：双曲坐标中 AdS3 的 Poincaré 圆盘等时切片
#set page(width: 8cm, height: (8 * 353 / 296) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 296
#let H = 353
#let u = 8 / W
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
  // Poincaré 圆盘
  let cx = 148
  let cy = 175
  let R = 110
  draw.circle(P(cx, cy), radius: R * u, fill: white, stroke: 1.2pt + ink)
  // 右半阴影（与 x_z>0 对应的区域）
  let pts = ()
  for k in range(0, 30) { let th = -90deg + k * 6deg; pts.push(P(cx + R * calc.cos(th), cy + R * calc.sin(th))) }
  draw.line(..pts, stroke: 0.6pt + rgb("#4a90c2"), close: true, fill: rgb("#d6e8f0"))
  // 常数 r 线（实线经线）
  for k in range(-2, 3) {
    let xx = k * 38
    let hh = calc.sqrt(calc.max(0, R * R - xx * xx))
    draw.catmull(P(cx + xx, cy - hh), P(cx + xx * 0.8, cy - hh * 0.4), P(cx + xx * 0.75, cy), P(cx + xx * 0.8, cy + hh * 0.4), P(cx + xx, cy + hh), stroke: 1.2pt + ink)
  }
  // 常数 x_z 线（虚线纬线）
  for k in range(-2, 3) {
    let yy = k * 42
    let ww = calc.sqrt(calc.max(0, R * R - yy * yy))
    draw.line(P(cx - ww, cy + yy), P(cx + ww, cy + yy), stroke: (paint: ink, thickness: 1pt, dash: "dashed"))
  }
  // 中央竖直线
  draw.line(P(cx, cy - R), P(cx, cy + R), stroke: 1.4pt + ink)
  draw.content(P(cx - 18, cy - 30), text(size: 9pt, rotate(-90deg, reflow: true)[$r$]))
  draw.content(P(cx - 18, cy + 30), text(size: 9pt, rotate(-90deg, reflow: true)[$r_+$]))
  draw.content(P(cx + 40, cy - R - 16), text(size: 10pt)[$x_z = infinity$])
  draw.content(P(cx + 40, cy + R + 22), text(size: 10pt)[$x_z = -infinity$])
})
