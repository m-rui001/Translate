// 图 3.13：Gauss-Bonnet 裸奇点零测地线有效势（hat gamma=1.15 与 1.00）
#set page(width: 13cm, height: (13 * 546 / 874) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 874
#let H = 546
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 70
  let x1 = 780
  let y0 = 30
  let y1 = 480
  let X(v) = x0 + (v - 0.5) / 9.5 * (x1 - x0)
  let Y(v) = y0 + (7.5 - v) / 7.5 * (y1 - y0)
  axis-box(P, x0, y0, x1, y1, (1, 2, 3, 4, 5, 6, 7, 8, 9, 10), (0, 1, 2, 3, 4, 5, 6, 7), xlab: $r, "[" "M" "]"$, ylab: $V_"eff"^"ph" (r)$, fs: 8pt)
  let Ls = (3.0, 5.0, 7.5, 10.5)
  for (i, L) in Ls.enumerate() {
    let amp = 0.12 + i * 0.28
    let rpeak = 2.1
    // 红色：gamma=1.15（有内势阱）
    plot-line(X, Y, P, ((0.9, 7.5), (1.05, 3.0), (1.2, 2.0), (1.4, 1.7), (1.6, 2.05), (1.9, 3.1), (2.3, 3.55), (3.0, 3.4), (4.0, 2.9), (6.0, 2.0), (8.0, 1.45), (10.0, 1.1)), red, smooth: true)
    // 黑色：gamma=1.0
    plot-line(X, Y, P, ((1.45 - i * 0.04, 0.0), (1.6 - i * 0.03, 0.5 * amp), (1.9, 1.7 * amp + 0.2), (2.3, 2.0 * amp + 0.1), (3.0, 1.6 * amp), (4.0, 1.1 * amp), (6.0, 0.7 * amp), (8.0, 0.45 * amp), (10.0, 0.32 * amp)), ink, smooth: true)
    draw.content(P(X(4.2), Y(0.35 + i * 0.6)), text(size: 8pt)[$L = #(L)M$])
  }
  draw.line(P(X(7.8), Y(6.4)), P(X(8.6), Y(6.4)), stroke: 1.3pt + red)
  draw.content(P(X(8.7), Y(6.4)), anchor: "west", text(size: 8pt)[$hat(gamma) = 1.15$])
  draw.line(P(X(7.8), Y(5.7)), P(X(8.6), Y(5.7)), stroke: 1.3pt + ink)
  draw.content(P(X(8.7), Y(5.7)), anchor: "west", text(size: 8pt)[$hat(gamma) = 1.00$])
})
