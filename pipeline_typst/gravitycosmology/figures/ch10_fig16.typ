// 图 10.16：Lorentz 号差中的 AdS（a,b）与 BTZ 弦对偶（c）及纠缠楔
#set page(width: 15cm, height: (15 * 422 / 1032) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 1032
#let H = 422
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
  // a：左圆柱 + Penrose 菱形
  cyl(100, 80, 310, 74, 22)
  draw.line(P(100, 110), P(158, 210), P(100, 310), P(42, 210), close: true, fill: rgb("#e8e8e8"), stroke: 1.2pt + ink)
  draw.line(P(42, 210), P(158, 210), stroke: 0.7pt + ink)
  draw.line(P(100, 110), P(100, 310), stroke: 0.7pt + ink)
  draw.catmull(P(50, 175), P(75, 150), P(100, 142), P(125, 150), P(150, 175), stroke: 2pt + green)
  draw.catmull(P(50, 175), P(75, 192), P(100, 198), P(125, 192), P(150, 175), stroke: 2pt + red)
  draw.line(P(78, 175), P(78, 195), stroke: 1pt + ink)
  draw.line(P(122, 175), P(122, 195), stroke: 1pt + ink)
  draw.catmull(P(90, 185), P(95, 165), P(105, 162), P(112, 180), stroke: 1.6pt + rgb("#4a90c2"))
  draw.content(P(175, 165), text(size: 10pt)[$x$])
  draw.catmull(P(185, 190), P(170, 180), P(175, 160), stroke: 1pt + ink, mark: (end: (symbol: ">", fill: ink)))
  draw.content(P(30, 20), text(size: 12pt)[a])
  // b：中圆柱
  cyl(400, 80, 310, 74, 22)
  draw.line(P(400, 110), P(458, 210), P(400, 310), P(342, 210), close: true, fill: rgb("#e8e8e8"), stroke: 1.2pt + ink)
  draw.line(P(342, 210), P(458, 210), stroke: 0.7pt + ink)
  draw.line(P(400, 110), P(400, 310), stroke: 0.7pt + ink)
  draw.catmull(P(350, 175), P(375, 150), P(400, 142), P(425, 150), P(450, 175), stroke: 2pt + green)
  draw.catmull(P(350, 175), P(375, 192), P(400, 198), P(425, 192), P(450, 175), stroke: 2pt + red)
  draw.line(P(378, 175), P(378, 195), stroke: 1pt + ink)
  draw.line(P(422, 175), P(422, 195), stroke: 1pt + ink)
  draw.line(P(380, 170), P(418, 185), stroke: 1.6pt + rgb("#4a90c2"))
  // 黑色 x 标记与浅蓝阴影楔
  draw.line(P(372, 188), P(384, 200), stroke: 1.2pt + ink)
  draw.line(P(384, 188), P(372, 200), stroke: 1.2pt + ink)
  draw.line(P(450, 175), P(380, 180), P(380, 190), close: true, fill: rgb("#cfe6f2"), stroke: none)
  draw.content(P(475, 165), text(size: 10pt)[$x$])
  draw.catmull(P(485, 190), P(470, 180), P(475, 160), stroke: 1pt + ink, mark: (end: (symbol: ">", fill: ink)))
  draw.content(P(330, 20), text(size: 12pt)[b])
  // c：右圆柱，含灰色管与视界面
  cyl(800, 70, 330, 78, 24)
  // 内部灰管
  draw.rect(P(782, 88), P(818, 300), fill: rgb("#7a7a7a"), stroke: 1pt + ink)
  ellipse-px(P, 800, 88, 18, 8, fill: rgb("#4a4a4a"), stroke: 1pt + ink)
  // 中部水平截面（蓝环 + 红边）
  ellipse-px(P, 800, 180, 78, 24, fill: rgb("#d6e8f0"), stroke: 1.6pt + red)
  ellipse-px(P, 800, 180, 22, 9, fill: rgb("#4a90c2"), stroke: 1pt + ink)
  draw.content(P(800, 20), text(size: 10pt)[$r = r_+$])
  draw.line(P(800, 45), P(800, 65), stroke: 1pt + ink, mark: (end: (symbol: ">", fill: ink)))
  draw.content(P(700, 110), text(size: 10pt)[$t_S$])
  draw.line(P(700, 145), P(700, 120), stroke: 1pt + ink, mark: (end: (symbol: ">", fill: ink)))
  draw.content(P(950, 300), text(size: 10pt)[$x_z$])
  draw.catmull(P(970, 330), P(955, 320), P(960, 305), stroke: 1pt + ink, mark: (end: (symbol: ">", fill: ink)))
  draw.content(P(680, 20), text(size: 12pt)[c])
})
