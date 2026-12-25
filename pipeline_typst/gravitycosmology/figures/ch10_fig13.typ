// 图 10.13：a 热 CFT 与 AdS 黑弦热配分函数；b 实心柱面切片与 Poincaré 圆盘
#set page(width: 15cm, height: (15 * 229 / 1058) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 1058
#let H = 229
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
  // a：AdS 实心圆柱（黑弦）
  let cx = 150
  ellipse-px(P, cx, 55, 75, 24, fill: rgb("#eeeeee"), stroke: 1.2pt + ink)
  draw.line(P(cx - 75, 55), P(cx - 75, 175), stroke: 1.2pt + ink)
  draw.line(P(cx + 75, 55), P(cx + 75, 175), stroke: 1.2pt + ink)
  ellipse-px(P, cx, 175, 75, 24, fill: rgb("#eeeeee"), stroke: 1.2pt + ink)
  draw.line(P(cx + 30, 120), P(cx + 85, 120), stroke: 2pt + rgb("#2e6da4"))
  draw.content(P(cx + 115, 122), text(size: 9pt)[$r = r_+$])
  draw.content(P(cx + 105, 160), text(size: 9pt)[$beta$])
  draw.content(P(90, 240), text(size: 12pt, weight: "bold")[a])
  // 小圈箭头
  draw.circle(P(cx + 100, 195), radius: 12 * u, stroke: 1pt + ink, mark: (end: (symbol: ">", fill: ink)))
  // b：雪茄几何
  draw.catmull(P(420, 150), P(440, 140), P(460, 125), P(480, 100), P(510, 85), P(540, 95), P(580, 105), P(625, 108), stroke: 1.2pt + ink)
  draw.catmull(P(420, 150), P(440, 160), P(460, 175), P(480, 195), P(510, 200), P(540, 190), P(580, 170), P(625, 155), stroke: 1.2pt + ink)
  ellipse-px(P, 625, 131, 10, 24, stroke: 1.2pt + ink)
  draw.circle(P(420, 150), radius: 4 * u, fill: ink)
  draw.content(P(400, 150), anchor: "east", text(size: 9pt)[$r_+$])
  // c：Poincaré 圆盘
  draw.circle(P(900, 130), radius: 100 * u, stroke: 1.2pt + ink)
  draw.circle(P(870, 125), radius: 4 * u, fill: ink)
  draw.content(P(860, 120), anchor: "east", text(size: 9pt)[$r_+$])
})
