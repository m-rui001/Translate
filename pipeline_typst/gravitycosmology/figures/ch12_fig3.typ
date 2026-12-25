// 图 12.3：瞬子计算相关的势型示意图
#set page(width: 10cm, height: (10 * 342 / 419) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 419
#let H = 342
#let u = 10 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 势型示意图：Minkowski 势与平直空间中的小势垒
  let x0 = 40
  let x1 = 390
  let y0 = 30
  let y1 = 315
  let Xp = (v) => x0 + (v + 1.2) / 2.4 * (x1 - x0)
  let Yp = (v) => y0 + (2.0 - v) / 2.0 * (y1 - y0)
  axis-box(P, x0, y0, x1, y1, (-1, 0, 1), (-0.5, 0, 0.5, 1, 1.5), xlab: $phi$, ylab: $V (phi)$, fs: 8pt)
  // 两条势曲线：黑色（负标高平台）与红色（正标势阱）
  plot-line(Xp, Yp, P, ((-1.1, 1.95), (-0.8, 1.2), (-0.5, 0.35), (-0.25, 0.06), (0, 0.05), (0.3, 0.12), (0.6, 0.5), (0.9, 0.95), (1.1, 1.15)), ink, smooth: true, w: 1.4pt)
  plot-line(Xp, Yp, P, ((-1.1, 1.1), (-0.8, 0.55), (-0.5, 0.0), (-0.25, -0.36), (0, -0.42), (0.25, -0.37), (0.5, 0.0), (0.8, 0.55), (1.1, 0.95)), red, smooth: true, w: 1.4pt)
  // 虚线/箭头标注
  draw.line(P(Xp(-1.0), Yp(1.2)), P(Xp(1.0), Yp(1.2)), stroke: (paint: gray, thickness: 0.7pt, dash: "dashed"))
  draw.content(P(Xp(0.1), Yp(1.55)), text(size: 8pt)[Minkowski])
  draw.content(P(Xp(0.1), Yp(-0.15)), text(size: 8pt)[flat-space])
})
