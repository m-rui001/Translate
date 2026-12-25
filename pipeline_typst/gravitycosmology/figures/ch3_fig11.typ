// 图 3.11：ISCO 光子轨迹偏转角行为（左）与双直接像/间接像（右）
#set page(width: 15cm, height: (15 * 902 / 1100) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 1100
#let H = 902
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左面板：偏转角阶跃图
  let x0 = 70
  let x1 = 400
  let y0 = 40
  let y1 = 360
  let X(v) = x0 + v / 6.0 * (x1 - x0)
  let Y(v) = y0 + (10 - v) / 10 * (y1 - y0)
  axis-box(P, x0, y0, x1, y1, (0, 1, 2, 3, 4, 5, 6), (0, 2, 4, 6, 8, 10), xlab: $b, "[" "M" "]"$, ylab: $phi(b), """[" "rad" "]"""$, fs: 7pt)
  // 彩色阶跃条带（k=0,1,2）
  draw.rect(P(x0, Y(3.0)), P(x1, Y(2.0)), fill: rgb("#f7e8d0"), stroke: none)
  draw.rect(P(x0, Y(6.0)), P(x1, Y(3.4)), fill: rgb("#e6e6f5"), stroke: none)
  draw.rect(P(x0, Y(9.0)), P(x1, Y(6.4)), fill: rgb("#eeeeee"), stroke: none)
  for (yy, labv) in ((2.0, $phi_"max"^((k=0))$), (3.4, $phi_"min"^((k=1))$), (6.0, $phi_"max"^((k=1))$), (6.4, $phi_"min"^((k=2))$), (9.0, $phi_"max"^((k=2))$)) {
    draw.line(P(x0, Y(yy)), P(x1, Y(yy)), stroke: (paint: ink, thickness: 0.6pt, dash: "dashed"))
    draw.content(P(x1 - 6, Y(yy) + 8), anchor: "east", text(size: 5.6pt, labv))
  }
  // 绿色与红色偏转曲线
  plot-line(X, Y, P, ((0.1, 0.02), (1.0, 0.7), (2.0, 1.7), (3.0, 3.0), (3.6, 4.4), (3.8, 5.8), (3.9, 4.6), (4.1, 3.6), (4.6, 2.9), (5.2, 2.4), (5.7, 2.0)), green, smooth: true)
  plot-line(X, Y, P, ((0.1, 0.02), (1.0, 0.3), (2.0, 0.6), (3.0, 0.9), (4.0, 1.2), (5.0, 1.55), (5.67, 2.0)), red, smooth: true)
  draw.circle(P(X(3.7), Y(5.7)), radius: 3 * u, fill: green)
  draw.content(P(X(2.6), Y(1.4)), text(size: 7pt)[$k = 0$])
  draw.content(P(X(2.6), Y(4.4)), text(size: 7pt)[$k = 1$])
  draw.content(P(X(2.6), Y(7.6)), text(size: 7pt)[$k = 2$])
  // 右面板：双直接像与间接像
  let rx0 = 620
  let rx1 = 1050
  let ry0 = 370
  let ry1 = 850
  let Xr(v) = rx0 + (v + 9) / 18 * (rx1 - rx0)
  let Yr(v) = ry0 + (9 - v) / 18 * (ry1 - ry0)
  axis-box(P, rx0, ry0, rx1, ry1, (-8, -4, 0, 4, 8), (-8, -4, 0, 4, 8), xlab: $tilde(alpha), "[" "M" "]"$, ylab: $tilde(beta), "[" "M" "]"$, fs: 7pt)
  // 橙色外轮廓
  draw.catmull(P(Xr(-7), Yr(1.2)), P(Xr(-5), Yr(3.2)), P(Xr(-2), Yr(5.0)), P(Xr(0), Yr(5.4)), P(Xr(2.5), Yr(5.0)), P(Xr(5), Yr(3.2)), P(Xr(7), Yr(1.2)), P(Xr(5.5), Yr(0.2)), P(Xr(2.5), Yr(0.0)), P(Xr(-2.5), Yr(0.0)), P(Xr(-5.5), Yr(0.2)), P(Xr(-7), Yr(1.2)), stroke: 1.6pt + orange, close: true)
  draw.catmull(P(Xr(-2.8), Yr(1.2)), P(Xr(-2.0), Yr(2.6)), P(Xr(0), Yr(3.2)), P(Xr(2.0), Yr(2.6)), P(Xr(2.8), Yr(1.2)), P(Xr(0), Yr(0.2)), P(Xr(-2.8), Yr(1.2)), stroke: 1.6pt + orange, close: true)
  // 蓝色内轮廓（下部）
  draw.catmull(P(Xr(-4.2), Yr(-0.2)), P(Xr(-4.5), Yr(-2.0)), P(Xr(-3.0), Yr(-4.0)), P(Xr(0), Yr(-5.4)), P(Xr(3.0), Yr(-4.0)), P(Xr(4.5), Yr(-2.0)), P(Xr(4.2), Yr(-0.2)), P(Xr(2.5), Yr(-0.8)), P(Xr(0), Yr(-3.2)), P(Xr(-2.5), Yr(-0.8)), P(Xr(-4.2), Yr(-0.2)), stroke: 1.6pt + rgb("#2e4ea4"), close: true)
})
