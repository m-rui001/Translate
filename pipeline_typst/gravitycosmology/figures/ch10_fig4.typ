// 图 10.4：柱面 phi=Sigma（左）与 tau=beta（右）上的有限尺寸/有限温度公式
#set page(width: 14cm, height: (14 * 252 / 766) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 766
#let H = 252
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
  // 左：phi = Sigma 柱面
  let cyl1(cx, y0, y1, rx, ry) = {
    ellipse-px(P, cx, y1, rx, ry, fill: rgb("#e8e8e8"), stroke: 1.1pt + ink)
    draw.line(P(cx - rx, y0), P(cx - rx, y1), stroke: 1.1pt + ink)
    draw.line(P(cx + rx, y0), P(cx + rx, y1), stroke: 1.1pt + ink)
    ellipse-px(P, cx, y0, rx, ry, fill: rgb("#e8e8e8"), stroke: 1.1pt + ink)
    draw.line(P(cx - rx, y0), P(cx - rx, y1), stroke: 1.1pt + ink)
    draw.line(P(cx + rx, y0), P(cx + rx, y1), stroke: 1.1pt + ink)
  }
  cyl1(170, 90, 55, 85, 22)
  // 圆柱上的区间 u-v（红）与到边界的虚线
  draw.line(P(105, 110), P(155, 110), stroke: 3pt + rgb("#c0392b"))
  draw.line(P(185, 110), P(235, 110), stroke: 3pt + rgb("#c0392b"))
  draw.line(P(105, 110), P(105, 50), stroke: (paint: ink, thickness: 0.7pt, dash: "dashed"))
  draw.line(P(105, 110), P(105, 160), stroke: (paint: ink, thickness: 0.7pt, dash: "dashed"))
  draw.content(P(130, 130), text(size: 9pt)[$u$])
  draw.content(P(210, 130), text(size: 9pt)[$v$])
  draw.content(P(40, 210), text(size: 9pt)[$phi = Sigma$])
  draw.content(P(120, 30), text(size: 9pt)[$S_A = (c slash 3) log((Sigma slash pi) sin(pi(v - u) slash Sigma))$])
  // 右：tau = beta 柱面
  cyl1(570, 90, 55, 85, 22)
  draw.line(P(505, 110), P(555, 110), stroke: 3pt + rgb("#c0392b"))
  draw.line(P(585, 110), P(635, 110), stroke: 3pt + rgb("#c0392b"))
  draw.line(P(505, 110), P(505, 50), stroke: (paint: ink, thickness: 0.7pt, dash: "dashed"))
  draw.line(P(505, 110), P(505, 160), stroke: (paint: ink, thickness: 0.7pt, dash: "dashed"))
  draw.content(P(530, 130), text(size: 9pt)[$u$])
  draw.content(P(610, 130), text(size: 9pt)[$v$])
  draw.content(P(440, 210), text(size: 9pt)[$tau = beta$])
  draw.content(P(520, 30), text(size: 9pt)[$S_A = (c slash 3) log((beta slash pi) sinh(pi(v - u) slash beta))$])
})
