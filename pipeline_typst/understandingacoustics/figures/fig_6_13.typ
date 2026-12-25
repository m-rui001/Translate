// =====================================================================
// 图 6.13 —— 球腔/气泡的基频模态参数 k_{0,n} a 随非线性参数 χ 的变化
// 原图：pipeline_typst/understandingacoustics/figures/fig_6_13.png（874×525 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 874
#let Hp = 525
#let Wc = 14
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "en")

#let ink = luma(20)
#let x0 = 108
#let x1 = 848
#let yb = 436        // y = 2
#let dy = 103        // 每单位像素
#let Y(v) = yb - (v - 2) * dy
#let X(c) = x0 + c / 10 * (x1 - x0)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 坐标轴（细灰）
  draw.line(P(x0, 20), P(x0, yb), stroke: 0.7pt + luma(150))
  draw.line(P(x0, yb), P(x1, yb), stroke: 0.7pt + luma(150))

  // x 刻度 0,2,4,6,8,10
  for c in (0, 2, 4, 6, 8, 10) {
    draw.line(P(X(c), yb - 5), P(X(c), yb + 5), stroke: 0.6pt + luma(150))
    draw.content(P(X(c), yb + 20), text(size: 11pt)[#c], anchor: "center")
  }
  // y 刻度 2,3,4,5
  for v in (2, 3, 4, 5) {
    draw.line(P(x0 - 5, Y(v)), P(x0 + 5, Y(v)), stroke: 0.6pt + luma(150))
    draw.content(P(x0 - 8, Y(v)), text(size: 11pt)[#v], anchor: "east")
  }
  // 特殊刻度标注 2.405 与 5.520
  draw.content(P(x0 - 6, Y(2.405)), text(size: 11pt)[2.405], anchor: "east")
  draw.content(P(x0 - 6, Y(5.520)), text(size: 11pt)[5.520], anchor: "east")

  // 纵轴标题（旋转 90°）
  draw.content(P(38, (Y(2) + Y(5.52)) / 2), text(size: 12pt, rotate(-90deg)[$k_(0,n) thin a$]), anchor: "center")
  // 横轴标题
  draw.content(P((x0 + x1) / 2, 500), text(size: 12pt)[$chi = pi gamma rho_m a^4 \/ 3 V_0$], anchor: "center")

  // 上方虚线（近 5.520，随 χ 略微上升的第二个特征根）
  draw.line(
    P(X(0), Y(5.520)), P(X(10), Y(5.610)),
    stroke: (paint: ink, thickness: 1.1pt, dash: (6pt, 4pt)),
  )

  // 下方实线：从 2.405 缓升到约 3.47
  let f(c) = 2.405 + 0.121 * c - 0.0014 * c * c
  let n = 100
  for i in range(0, n) {
    let c1 = 10 * i / n
    let c2 = 10 * (i + 1) / n
    draw.line(P(X(c1), Y(f(c1))), P(X(c2), Y(f(c2))), stroke: 1.2pt + ink)
  }
})
