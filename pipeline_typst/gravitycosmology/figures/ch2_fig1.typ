// 图 2.1：赤道面有效势与 Kepler 角动量、平衡时的闭合等压面
#set page(width: 15cm, height: (15 * 554 / 1064) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 1064
#let H = 554
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左面板：上为 lk(r)，下为 W(r)
  let x0 = 91
  let x1 = 523
  let ytop0 = 60
  let ytop1 = 260
  let ybot0 = 278
  let ybot1 = 482
  let xmin = 0.0
  let xmax = 25.0
  let X(v) = x0 + (v - xmin) / (xmax - xmin) * (x1 - x0)
  // 上图坐标轴
  axis-box(P, x0, ytop0, x1, ytop1, (0, 5, 10, 15, 20, 25), (0, 2, 4, 6, 8), fs: 7pt)
  let Yt(v) = ytop0 + (8 - v) / 8 * (ytop1 - ytop0)
  // l_k 曲线：先陡降后在 3.8 附近缓升
  plot-line(X, Yt, P, ((1.2, 9.0), (2.0, 6.4), (2.8, 4.9), (3.5, 4.2), (4.4, 3.82), (6.0, 3.85), (8.0, 3.95), (12.0, 4.35), (18.0, 5.05), (24.0, 5.7)), ink, smooth: true)
  draw.line(P(x0, Yt(3.8)), P(x1, Yt(3.8)), stroke: 1pt + ink)
  draw.content(P(x0 + 20, Yt(3.35)), anchor: "west", text(size: 7pt)[$l = 3.8$])
  // 上图顶部分界标注
  draw.content(P(x0 + 0.42 * (x1 - x0), 22), text(size: 7pt)[$l_"ms" < l = 3.8 < l_"mb"$])
  // 特征半径竖线：r_h, r_mb, r_ms，以及与 center 对应的竖线
  let rlines = ((1.9, "dotted"), (3.35, "dotted"), (4.7, "dashed"), (7.4, "solid"))
  for (rv, st) in rlines {
    draw.line(P(X(rv), ytop0), P(X(rv), ybot1), stroke: (paint: ink, thickness: 0.7pt, dash: st))
  }
  // 下图坐标轴
  axis-box(P, x0, ybot0, x1, ybot1, (0, 5, 10, 15, 20, 25), (-0.1, -0.08, -0.06, -0.04, -0.02, 0), fs: 7pt)
  let Yb(v) = ybot0 + (0 - v) / 0.1 * (ybot1 - ybot0)
  // W(r) 曲线：在 cusp 处达到平台，在 center 处取极小后缓慢上升
  plot-line(X, Yb, P, ((2.5, -0.1), (3.0, -0.085), (3.4, -0.065), (3.9, -0.047), (4.3, -0.043), (5.0, -0.0445), (6.0, -0.05), (7.4, -0.051), (9.0, -0.05), (12.0, -0.044), (18.0, -0.036), (24.0, -0.031)), ink, smooth: true)
  draw.line(P(x0, Yb(-0.043)), P(x1, Yb(-0.043)), stroke: 1pt + ink)
  draw.line(P(x0, Yb(-0.05)), P(x1, Yb(-0.05)), stroke: 1pt + ink)
  draw.content(P(x1 - 4, Yb(-0.038)), anchor: "east", text(size: 7pt)[cusp])
  draw.content(P(x1 - 4, Yb(-0.058)), anchor: "east", text(size: 7pt)[center])
  // 竖排标签
  for (rv, lab) in ((1.9, $r_h$), (3.35, $r_"mb"$), (4.7, $r_"ms"$)) {
    draw.content(P(X(rv), Yt(0.45)), anchor: "north", text(size: 6pt, lab))
  }
  draw.content(P(X(4.3), ybot1 - 10), text(size: 6.5pt, rotate(-90deg, reflow: true)[cusp]))
  draw.content(P(X(7.4), ybot1 - 12), text(size: 6.5pt, rotate(-90deg, reflow: true)[center]))
  draw.content(P((x0 + x1) / 2, 512), text(size: 8pt)[$r slash r_g$])
  draw.content(P(x0 + 16, (ytop0 + ytop1) / 2), text(size: 8pt, rotate(-90deg, reflow: true)[$l_k(r)$]))
  draw.content(P(x0 + 16, (ybot0 + ybot1) / 2), text(size: 8pt, rotate(-90deg, reflow: true)[$W(r)$]))
  // 右面板：赤道面闭合等压面
  let rx0 = 610
  let rx1 = 1042
  let ry0 = 40
  let ry1 = 482
  let Xr(v) = rx0 + v / 26 * (rx1 - rx0)
  let Yr(v) = ry0 + (12 - v) / 24 * (ry1 - ry0)
  axis-box(P, rx0, ry0, rx1, ry1, (0, 5, 10, 15, 20, 25), (-10, -5, 0, 5, 10), fs: 7pt)
  // 中心黑区与左侧尖点黑区
  draw.catmull(P(Xr(0), Yr(0)), P(Xr(1.2), Yr(2.2)), P(Xr(2.4), Yr(1.6)), P(Xr(2.9), Yr(0.8)), P(Xr(2.95), Yr(0)), P(Xr(2.9), Yr(-0.8)), P(Xr(2.4), Yr(-1.6)), P(Xr(1.2), Yr(-2.2)), P(Xr(0), Yr(0)), stroke: 0.8pt + ink, fill: ink, close: true)
  draw.catmull(P(Xr(0), Yr(0)), P(Xr(0.9), Yr(1.9)), P(Xr(1.5), Yr(2.1)), P(Xr(2.5), Yr(1.6)), P(Xr(2.95), Yr(0.7)), P(Xr(3.05), Yr(0)), P(Xr(2.95), Yr(-0.7)), P(Xr(2.5), Yr(-1.6)), P(Xr(1.5), Yr(-2.1)), P(Xr(0.9), Yr(-1.9)), P(Xr(0), Yr(0)), stroke: 0.8pt + ink, close: true)
  draw.line(P(Xr(0), Yr(0)), P(Xr(0.9), Yr(2.0)), P(Xr(2.0), Yr(2.5)), P(Xr(2.6), Yr(1.8)), P(Xr(3.0), Yr(0.8)), stroke: 0.7pt + ink, close: true, fill: white)
  // 嵌套闭合等压面
  for k in range(0, 12) {
    let xc = 4.7 + k * 0.42
    let xr = 7.0 + k * 1.35
    let hh = 2.6 + k * 0.62
    let pts = ()
    for j in range(0, 31) {
      let th = j / 30 * 2 * calc.pi
      let xx = xc + (xr - xc) * (1 - calc.cos(th)) / 2
      let yy = hh * calc.sin(th) * (0.55 + 0.45 * (1 - calc.cos(th)) / 2) * 0.95
      pts.push((xx, yy))
    }
    draw.line(..pts.map(p => P(Xr(p.at(0)), Yr(p.at(1)))), stroke: 0.65pt + ink, close: true)
  }
  // 最内层小椭圆核
  for k in range(0, 3) {
    draw.circle(P(Xr(5.6 + k * 0.35), Yr(0)), radius: (0.9 - k * 0.25) * u * 35, stroke: 0.7pt + ink)
  }
  // 中央黑点与较粗的一条等压线
  draw.circle(P(Xr(5.7), Yr(0)), radius: 1.5 * u, fill: ink)
  draw.line(P(Xr(2.95), Yr(0)), P(Xr(4.0), Yr(0)), stroke: 0.8pt + ink)
  draw.content(P((rx0 + rx1) / 2, 512), text(size: 8pt)[$x slash r_g$])
  draw.content(P(rx0 + 18, (ry0 + ry1) / 2), text(size: 8pt, rotate(-90deg, reflow: true)[$y slash r_g$]))
})
