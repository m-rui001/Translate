// 图 10.6：态在 zeta、w 与 z 几何之间共形映射下的约化密度矩阵
#set page(width: 15cm, height: (15 * 749 / 1215) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 1215
#let H = 749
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
  // a：zeta 几何
  draw.rect(P(40, 40), P(360, 200), fill: rgb("#f2d9d9"), stroke: 1pt + ink)
  draw.line(P(40, 120), P(360, 120), stroke: (paint: ink, thickness: 0.8pt, dash: "dashed"))
  draw.circle(P(105, 120), radius: 3 * u, fill: ink)
  draw.circle(P(265, 120), radius: 3 * u, fill: ink)
  draw.line(P(105, 180), P(265, 180), stroke: 1.4pt + (rgb("#3a9a3a")), mark: (end: (symbol: ">", fill: rgb("#3a9a3a"))))
  draw.content(P(60, 90), text(size: 10pt)[$zeta$])
  draw.content(P(40, 230), text(size: 12pt, weight: "bold")[a])
  // b：w 几何
  draw.rect(P(470, 40), P(790, 200), fill: rgb("#e8f0f0"), stroke: 1pt + ink)
  draw.line(P(470, 120), P(790, 120), stroke: 1.2pt + ink)
  draw.circle(P(630, 120), radius: 3 * u, fill: ink)
  draw.line(P(540, 120), P(720, 120), stroke: 1.4pt + (rgb("#3a9a3a")), mark: (end: (symbol: ">", fill: rgb("#3a9a3a"))))
  draw.content(P(500, 90), text(size: 10pt)[$w$])
  draw.content(P(470, 230), text(size: 12pt, weight: "bold")[b])
  // c：z 几何（圆形轨形）
  draw.circle(P(1000, 120), radius: 85 * u, fill: rgb("#f2d9d9"), stroke: 1pt + ink)
  draw.line(P(915, 120), P(1085, 120), stroke: 1pt + ink)
  draw.line(P(1000, 35), P(1000, 205), stroke: 1pt + ink)
  draw.line(P(940, 175), P(1060, 175), stroke: 1.4pt + (rgb("#3a9a3a")), mark: (end: (symbol: ">", fill: rgb("#3a9a3a"))))
  draw.content(P(950, 100), text(size: 10pt)[$z$])
  draw.content(P(920, 230), text(size: 12pt, weight: "bold")[c])
  draw.content(P(1150, 120), text(size: 10pt)[$z = w^(1 slash n)$])
})
