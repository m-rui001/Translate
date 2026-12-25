// 图 10.15：Euclidean 号差中的 AdS（a,b）与 BTZ 弦对偶（c）
#set page(width: 15cm, height: (15 * 388 / 1040) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 1040
#let H = 388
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
  // 三个圆柱：a（左）、b（中）、c（右）
  cyl(110, 80, 280, 72, 24)
  cyl(480, 80, 280, 72, 24)
  // c：横放圆柱
  draw.line(P(780, 100), P(960, 100), stroke: 1.2pt + ink)
  draw.line(P(780, 180), P(960, 180), stroke: 1.2pt + ink)
  ellipse-px(P, 780, 140, 18, 40, fill: rgb("#eeeeee"), stroke: 1.2pt + ink)
  ellipse-px(P, 960, 140, 18, 40, fill: rgb("#eeeeee"), stroke: 1.2pt + ink)
  // a：红色、绿色、蓝色弧
  draw.catmull(P(45, 160), P(65, 195), P(110, 200), P(155, 190), P(175, 160), stroke: 2pt + red)
  draw.catmull(P(45, 160), P(70, 130), P(110, 125), P(150, 130), P(175, 160), stroke: 2pt + green)
  draw.catmull(P(90, 185), P(100, 160), P(125, 160), P(135, 185), stroke: 1.6pt + rgb("#4a90c2"))
  draw.line(P(90, 185), P(90, 200), stroke: 1pt + ink)
  draw.line(P(135, 185), P(135, 200), stroke: 1pt + ink)
  draw.content(P(18, 160), text(size: 10pt)[$0$])
  draw.content(P(200, 140), text(size: 10pt)[$x$])
  draw.catmull(P(205, 185), P(195, 175), P(198, 160), stroke: 1pt + ink, mark: (end: (symbol: ">", fill: ink)))
  draw.content(P(40, 20), text(size: 12pt)[a])
  // b：中间圆柱
  draw.catmull(P(415, 160), P(440, 195), P(485, 200), P(530, 190), P(550, 160), stroke: 2pt + red)
  draw.catmull(P(415, 160), P(440, 130), P(485, 125), P(525, 130), P(550, 160), stroke: 2pt + green)
  draw.line(P(440, 160), P(510, 160), stroke: 1.6pt + rgb("#4a90c2"))
  draw.line(P(440, 150), P(440, 175), stroke: 1pt + ink)
  draw.line(P(510, 150), P(510, 175), stroke: 1pt + ink)
  draw.content(P(570, 140), text(size: 10pt)[$x$])
  draw.catmull(P(575, 185), P(565, 175), P(568, 160), stroke: 1pt + ink, mark: (end: (symbol: ">", fill: ink)))
  draw.content(P(400, 20), text(size: 12pt)[b])
  // c：横向圆柱上的三条线
  draw.line(P(820, 125), P(940, 115), stroke: 2pt + green)
  draw.line(P(820, 145), P(940, 135), stroke: 1.6pt + rgb("#4a90c2"))
  draw.line(P(820, 165), P(940, 160), stroke: 2pt + red)
  draw.content(P(870, 65), text(size: 10pt)[$x_z$])
  draw.catmull(P(870, 85), P(895, 85), stroke: 1pt + ink, mark: (end: (symbol: ">", fill: ink)))
  draw.content(P(970, 175), text(size: 10pt)[$tau$])
  draw.catmull(P(985, 200), P(970, 190), P(975, 175), stroke: 1pt + ink, mark: (end: (symbol: ">", fill: ink)))
  draw.content(P(740, 20), text(size: 12pt)[c])
})
