// 图 12.9：分支比强烈依赖弥散气泡产生的质量函数差
#set page(width: 11cm, height: (11 * 381 / 565) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 565
#let H = 381
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 80
  let x1 = 540
  let y0 = 40
  let y1 = 360
  let Xp = (v) => x0 + (v - 1.3) / 5.7 * (x1 - x0)
  let Yp = (v) => y0 + (11.8 - v) / 11.8 * (y1 - y0)
  axis-box(P, x0, y0, x1, y1, (-1, 0, 1, 2, 3, 4), (0, 2, 4, 6, 8, 10), xfmt: v => $10^#v$, yfmt: v => $10^#v$, fs: 7pt)
  // 黑实线、蓝虚线、红点线
  plot-line(Xp, Yp, P, ((-1.3, -1.5), (-0.5, 0.2), (0.5, 1.8), (1.5, 3.6), (2.3, 5.0), (2.7, 6.0), (3.0, 6.7), (3.3, 6.75), (3.6, 6.55), (3.9, 6.0), (4.2, 4.9), (4.5, 3.4), (4.8, 1.5), (5.0, -1.0)), ink, smooth: true, w: 1.6pt)
  plot-line(Xp, Yp, P, ((-0.8, -1.3), (0.2, 0.8), (1.2, 2.6), (2.2, 4.4), (3.2, 6.6), (3.8, 8.0), (4.2, 9.0), (4.5, 10.0), (4.8, 9.6), (5.0, 8.8)), blue, smooth: true, w: 1.3pt, dash: "dashed")
  plot-line(Xp, Yp, P, ((-0.3, -1.0), (0.8, 1.0), (2.0, 3.2), (3.2, 5.9), (4.2, 9.1), (4.7, 10.4), (5.1, 10.6), (5.5, 10.1), (5.8, 9.0), (6.0, 7.9)), red, smooth: true, w: 1.2pt, dash: "dotted")
  draw.content(P(Xp(3.8), Yp(4.0)), text(size: 9pt)[$10^(-3)$])
  draw.content(P(Xp(5.0), Yp(3.7)), text(size: 9pt, fill: blue)[$10^(-4)$])
  draw.content(P(Xp(5.5), Yp(3.6)), text(size: 9pt, fill: red)[$10^(-5)$])
})
