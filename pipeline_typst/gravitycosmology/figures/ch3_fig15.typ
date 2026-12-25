// 图 3.15：Gauss-Bonnet 奇点 ISCO 光子偏转角行为与多阶像
#set page(width: 15cm, height: (15 * 773 / 1124) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 1124
#let H = 773
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左面板：k=0..9 的偏转接分支
  let x0 = 70
  let x1 = 400
  let y0 = 30
  let y1 = 480
  let X(v) = x0 + v / 11 * (x1 - x0)
  let Y(v) = y0 + (32 - v) / 32 * (y1 - y0)
  axis-box(P, x0, y0, x1, y1, (0, 2, 4, 6, 8, 10), (0, 5, 10, 15, 20, 25, 30), xlab: $b, "[" "M" "]"$, ylab: $phi(b), """[" "rad" "]"""$, fs: 7pt)
  for k in range(0, 10) {
    let yb = 1.0 + k * 3.1
    let col = if k < 2 { rgb("#d62728") } else if k < 4 { rgb("#ff7f0e") } else if k < 6 { rgb("#2ca02c") } else if k < 8 { rgb("#1f77b4") } else { rgb("#9467bd") }
    draw.rect(P(x0, Y(yb + 2.6)), P(x1, Y(yb)), fill: col.transparentize(80%), stroke: none)
    draw.line(P(x0, Y(yb + 2.6)), P(x1, Y(yb + 2.6)), stroke: (paint: col, thickness: 0.6pt, dash: "dashed"))
    draw.line(P(x0, Y(yb)), P(x1, Y(yb)), stroke: (paint: col, thickness: 0.6pt, dash: "dashed"))
    draw.content(P(x1 - 10, Y(yb + 1.2)), anchor: "east", text(size: 5.2pt)[$k = #k$])
  }
  plot-line(X, Y, P, ((0.4, 3.4), (2.0, 5.0), (4.0, 7.8), (6.0, 10.5), (8.0, 13.5), (10.0, 17.5), (11.0, 20.0), (11.2, 26.0), (11.0, 30.0)), green, smooth: true)
  plot-line(X, Y, P, ((0.4, 0.1), (2.0, 0.25), (4.0, 0.5), (6.0, 0.8), (8.0, 1.1), (10.0, 1.5), (11.2, 2.5)), red, smooth: true)
  draw.circle(P(X(0.45), Y(3.4)), radius: 3 * u, fill: ink)
  draw.circle(P(X(11.2), Y(2.5)), radius: 3 * u, fill: ink)
  draw.content(P(X(10.0), Y(4.0)), text(size: 7pt)[$P$])
  // 右面板：多阶像环
  let rx0 = 610
  let rx1 = 1080
  let ry0 = 330
  let ry1 = 880
  let Xr(v) = rx0 + (v + 11) / 22 * (rx1 - rx0)
  let Yr(v) = ry0 + (11 - v) / 22 * (ry1 - ry0)
  axis-box(P, rx0, ry0, rx1, ry1, (-10, -5, 0, 5, 10), (-10, -5, 0, 5, 10), xlab: $alpha, "[" "M" "]"$, ylab: $beta, "[" "M" "]"$, fs: 7pt)
  // 外红轮廓
  draw.catmull(P(Xr(-11), Yr(0.8)), P(Xr(-9), Yr(4.0)), P(Xr(-5), Yr(7.0)), P(Xr(0), Yr(8.2)), P(Xr(5), Yr(7.0)), P(Xr(9), Yr(4.0)), P(Xr(11), Yr(0.8)), P(Xr(8), Yr(-0.8)), P(Xr(4), Yr(-1.2)), P(Xr(0), Yr(-1.2)), P(Xr(-4), Yr(-1.2)), P(Xr(-8), Yr(-0.8)), P(Xr(-11), Yr(0.8)), stroke: 1.6pt + red, close: true)
  // 多层环，颜色由外到内橙->黄->绿
  let cols = (rgb("#e67e22"), rgb("#f4a582"), rgb("#f7d35c"), rgb("#c8d64a"), rgb("#66b85a"), rgb("#2ca02c"))
  for k in range(0, 6) {
    let rr = 5.8 - k * 0.55
    let pts = ()
    for j in range(0, 49) {
      let th = j / 48 * 2 * calc.pi
      let xx = rr * calc.cos(th) * 1.0
      let yy = rr * calc.sin(th) * 0.95
      pts.push(P(Xr(xx), Yr(yy - 0.4)))
    }
    draw.line(..pts, stroke: 1.5pt + cols.at(k), close: true)
  }
  // 最内橙色小环
  draw.circle(P(Xr(0), Yr(-0.1)), radius: 1.0 * u * 30, stroke: 2pt + rgb("#e67e22"))
})
