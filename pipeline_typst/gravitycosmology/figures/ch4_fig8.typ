// 图 4.8：三种不同归一化强度分布（Model I、II、III）
#set page(width: 10cm, height: (10 * 1264 / 577) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 577
#let H = 1264
#let u = 10 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let xs = 70
  let x1 = 540
  let Y = (oy, w, h, ymax) => ((v) => oy + (ymax - v) / ymax * h)
  let X = (ox, w) => ((v) => ox + (v - 1) / 13 * w)
  // 三个面板（Model I / II / III）
  let panels = (
    (30, 150, 1.0, "Model I", "ISCO", 6.0,
      ((6.0, 0.0), (6.1, 0.95), (6.5, 0.72), (7.0, 0.55), (8.0, 0.36), (9.0, 0.25), (10.0, 0.18), (12.0, 0.09), (14.0, 0.05))),
    (430, 150, 1.0, "Model II", "PS", 3.0,
      ((3.0, 1.0), (3.2, 0.72), (3.5, 0.48), (4.0, 0.24), (4.5, 0.13), (5.0, 0.08), (6.0, 0.04), (8.0, 0.01), (14.0, 0.0))),
    (830, 150, 1.0, "Model III", "Horizon", 2.0,
      ((2.0, 1.0), (2.5, 0.97), (3.0, 0.9), (3.5, 0.8), (4.0, 0.68), (4.5, 0.54), (5.0, 0.4), (6.0, 0.22), (7.0, 0.13), (8.0, 0.1), (10.0, 0.06), (14.0, 0.03)))
  )
  for (oy, h, ymax, title, marker, r0, pts) in panels {
    let Xp = X(70, 470)
    let Yp = Y(oy, 470, h, ymax)
    axis-box(P, 70, oy, 540, oy + h, (2, 4, 6, 8, 10, 12), (0, 0.2, 0.4, 0.6, 0.8, 1.0), xlab: $r$, ylab: $I^"em" (r)$, fs: 7pt)
    plot-line(Xp, Yp, P, pts, blue, smooth: true)
    draw.content(P(Xp(r0) + 8, Yp(ymax * 0.95) + 4), anchor: "west", text(size: 7pt, marker))
    draw.content(P(300, oy + h + 42), text(size: 10pt, title))
  }
})
