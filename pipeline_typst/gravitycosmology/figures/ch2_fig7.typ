// 图 2.7：尖点区域中 p^(t) 的等值线（beta_m,c=10^3）
#set page(width: 15cm, height: (15 * 1031 / 1152) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 1152
#let H = 1031
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let extra = false
  let xs_pan = (70, 430, 790)
  let ys_pan = (60, 380, 700)
  let w = 250
  let h = 235
  for (ri, ry) in ((0, ys_pan.at(0)), (1, ys_pan.at(1)), (2, ys_pan.at(2))) {
    for ci in range(0, 3) {
      let ox = xs_pan.at(ci)
      let X(v) = ox + (v + 14) / 28 * w
      let Y(v) = ry + (7 - v) / 14 * h
      draw.rect(P(ox, ry), P(ox + w, ry + h), stroke: 0.6pt + ink)
      // 黑色双曲线族（上支与下支）
      for s in (-1, 1) {
        draw.catmull(P(X(-14), Y(s * 5.0)), P(X(-9), Y(s * 3.6)), P(X(-5), Y(s * 2.75)), P(X(-1), Y(s * 2.4)), P(X(4), Y(s * 2.45)), P(X(9), Y(s * 2.75)), P(X(14), Y(s * 3.4)), stroke: 0.8pt + ink)
        draw.catmull(P(X(-14), Y(s * 3.5)), P(X(-9), Y(s * 2.6)), P(X(-5), Y(s * 2.05)), P(X(-1), Y(s * 1.85)), P(X(4), Y(s * 1.95)), P(X(9), Y(s * 2.25)), P(X(14), Y(s * 2.75)), stroke: 0.8pt + ink)
      }
      // 蓝色虚线：过原点的斜线
      draw.line(P(X(-14), Y(-3.2)), P(X(14), Y(3.2)), stroke: (paint: blue, thickness: 0.8pt, dash: "dashed"))
      draw.line(P(X(-14), Y(3.2)), P(X(14), Y(-3.2)), stroke: (paint: blue, thickness: 0.8pt, dash: "dashed"))
      // 红色点线：近竖直的双曲线
      draw.catmull(P(X(-2.2), Y(-14)), P(X(-1.2), Y(-6)), P(X(-0.6), Y(-2)), P(X(0), Y(0)), P(X(0.6), Y(2)), P(X(1.2), Y(6)), P(X(2.2), Y(14)), stroke: (paint: red, thickness: 0.7pt, dash: "dotted"))
      draw.catmull(P(X(2.2), Y(-14)), P(X(1.2), Y(-6)), P(X(0.6), Y(-2)), P(X(0), Y(0)), P(X(-0.6), Y(2)), P(X(-1.2), Y(6)), P(X(-2.2), Y(14)), stroke: (paint: red, thickness: 0.7pt, dash: "dotted"))
      if extra {
        // 图 2.8：左侧附加的两条黑色等值线
        draw.catmull(P(X(-14), Y(-1.5)), P(X(-9), Y(-1.0)), P(X(-5), Y(-0.55)), P(X(-2), Y(-0.3)), P(X(0), Y(-0.1)), stroke: 0.8pt + ink)
        draw.catmull(P(X(-14), Y(1.5)), P(X(-9), Y(1.0)), P(X(-5), Y(0.55)), P(X(-2), Y(0.3)), P(X(0), Y(0.1)), stroke: 0.8pt + ink)
      }
      // 面板标签
      let lab = ("$s_1 = 0.005$", "$s_1 = 0.01$", "$s_1 = 0.05$").at(ci)
      if ri == 0 { draw.content(P(ox + 6, ry + 10), anchor: "north-west", text(size: 5.5pt, lab)) }
      draw.content(P(ox + w / 2, ry + h + 16), text(size: 6pt)[$x$])
      draw.content(P(ox - 20, ry + h / 2), text(size: 6pt, rotate(-90deg, reflow: true)[$y$]))
      for v in (-10, -5, 0, 5, 10) { draw.content(P(X(v), ry + h + 6), text(size: 5pt, str(v))) }
      for v in (-3, 0, 3) { draw.content(P(ox - 3, Y(v)), anchor: "east", text(size: 5pt, str(v))) }
    }
  }
})
