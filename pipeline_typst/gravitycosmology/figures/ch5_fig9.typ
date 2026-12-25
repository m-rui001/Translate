// 图 5.9：Lyapunov 特征指数（LCE）随 epsilon 的变化
#set page(width: 13cm, height: (13 * 760 / 829) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 829
#let H = 760
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 60
  let x1 = 780
  let y0 = 40
  let y1 = 640
  let Xp = (v) => x0 + v * (x1 - x0)
  let Yp = (v) => y0 + (5 - v) / 5 * (y1 - y0)
  axis-box(P, x0, y0, x1, y1, (0, 0.2, 0.4, 0.6, 0.8, 1.0), (0, 1, 2, 3, 4, 5), xlab: $epsilon$, ylab: $angle Delta_"max" angle$, fs: 9pt)
  draw.content(P(x0 + 10, y0 - 18), anchor: "west", text(size: 10pt)[$times 10^(-3)$])
  // 黑色实线：mu1=mu2=0.001（锯齿状）
  plot-line(Xp, Yp, P, ((0.01, 0.05), (0.03, 0.9), (0.06, 1.1), (0.1, 1.45), (0.13, 2.3), (0.16, 2.0), (0.19, 2.6), (0.22, 2.1), (0.25, 2.4), (0.28, 3.1), (0.31, 2.2), (0.35, 4.35), (0.38, 2.5), (0.42, 3.95), (0.46, 2.8), (0.49, 3.0), (0.52, 2.5), (0.56, 2.9), (0.60, 3.95), (0.64, 2.2), (0.68, 3.7), (0.72, 2.6), (0.76, 3.0), (0.80, 2.2), (0.83, 4.2), (0.86, 3.4), (0.88, 4.7), (0.91, 3.2), (0.94, 2.5), (0.97, 2.9), (1.0, 2.3)), ink, smooth: false, w: 0.9pt)
  // 点划线：mu1=mu2=0.5
  plot-line(Xp, Yp, P, ((0.01, 0.45), (0.03, 0.3), (0.06, 0.25), (0.09, 0.75), (0.12, 0.55), (0.16, 0.65), (0.19, 0.9), (0.22, 1.25), (0.26, 1.45), (0.30, 1.55), (0.35, 1.68), (0.40, 1.55), (0.44, 1.8), (0.48, 1.65), (0.51, 3.75), (0.55, 3.4), (0.58, 2.7), (0.61, 1.85), (0.64, 3.65), (0.68, 2.9), (0.71, 2.6), (0.75, 2.0), (0.78, 2.95), (0.81, 2.7), (0.84, 2.1), (0.87, 3.15), (0.90, 2.6), (0.94, 3.25), (0.97, 2.95), (1.0, 2.3)), ink, smooth: false, w: 0.9pt, dash: "dash-dotted")
  // 图例框
  draw.rect(P(470, 60), P(750, 165), fill: white, stroke: 0.6pt + ink)
  draw.line(P(485, 95), P(545, 95), stroke: 0.9pt + ink)
  draw.content(P(555, 95), anchor: "west", text(size: 9pt)[$mu_1 = mu_2 = 0.001$])
  draw.line(P(485, 135), P(545, 135), stroke: (paint: ink, thickness: 0.9pt, dash: "dash-dotted"))
  draw.content(P(555, 135), anchor: "west", text(size: 9pt)[$mu_1 = mu_2 = 0.5$])
})
