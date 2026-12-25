// 图 12.6：CDL 反弹作用量与黑洞播种作用量的比较
#set page(width: 14cm, height: (14 * 615 / 1091) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 1091
#let H = 615
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 70
  let x1 = 520
  let y0 = 40
  let y1 = 510
  let Xp = (v) => x0 + (v - 0.3) / 0.65 * (x1 - x0)
  let Yp = (v) => y0 + (0.3 - v) / 0.45 * (y1 - y0)
  axis-box(P, x0, y0, x1, y1, (0.4, 0.5, 0.6, 0.7, 0.8, 0.9), (0, 0.1, 0.2, 0.3), xlab: $M_+ slash M_N$, ylab: $|S_E| (times 10^4 M_N^2 slash 4...)$, fs: 7pt)
  // 蓝色 CDL 作用量（上）与红色黑洞播种作用量（下），以及交点
  plot-line(Xp, Yp, P, ((0.38, 0.235), (0.45, 0.225), (0.52, 0.21), (0.6, 0.19), (0.66, 0.17), (0.72, 0.135), (0.77, 0.11), (0.82, 0.09), (0.88, 0.07), (0.94, 0.055)), blue, smooth: true, w: 1.4pt)
  plot-line(Xp, Yp, P, ((0.38, 0.09), (0.45, 0.095), (0.52, 0.105), (0.6, 0.12), (0.66, 0.135), (0.72, 0.155), (0.77, 0.175), (0.82, 0.195), (0.88, 0.22), (0.94, 0.245)), red, smooth: true, w: 1.4pt)
  // 交点
  draw.circle(P(Xp(0.69), Yp(0.145)), radius: 3 * u, fill: ink)
  draw.content(P(Xp(0.69) + 8, Yp(0.145) - 10), anchor: "west", text(size: 8pt)[$kappa = 0$])
  draw.content(P(Xp(0.45), Yp(0.26)), text(size: 9pt)[CDL bounce])
  draw.content(P(Xp(0.45), Yp(0.06)), text(size: 9pt)[BH seed])
  draw.content(P(x1 - 10, Yp(0.29)), anchor: "east", text(size: 7.5pt)[$M_+ slash M_N = 0, 0.5, 1$])
})
