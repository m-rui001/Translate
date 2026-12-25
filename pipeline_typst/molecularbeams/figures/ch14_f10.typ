// 图 14.10　干涉相位随总干涉仪时间 T 的双对数标度（T³ 与 T² 标度）
// 黑方块/红线：T³ SGI；黑圆点/蓝虚线：T² SGI；绿方块为典型数据点。
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 905
#let H = 604
#let w-cm = 9
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 3.8pt)
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ink = rgb("#111111")
  let red = rgb("#d02020")
  let blue = rgb("#2a3fd0")
  // 双对数坐标：x 1e-5..1e-3，y 1e-1..1e3
  let lx(v) = (calc.log(v, base: 10) + 5) / 2
  let ly(v) = (calc.log(v, base: 10) + 1) / 4
  let X(t) = 140 + lx(t) * 730
  let Y(p) = 468 - ly(p) * 448
  draw.line(P(140, 20), P(140, 468), P(880, 468), stroke: 1.5pt + ink)
  // x 刻度：1e-5, 1e-4, 1e-3，以及 2..9 次刻度
  for e in (-5, -4, -3) {
    let x = X(calc.pow(10, e))
    draw.line(P(x, 468), P(x, 482), stroke: 1.2pt + ink)
    draw.content(P(x, 508), text(size: 5.9pt)[10^#e])
  }
  for e in (-5, -4, -3) {
    for m in range(2, 10) {
      let t = m * calc.pow(10, e)
      let x = X(t)
      if x < 878 {
        draw.line(P(x, 468), P(x, 476), stroke: 0.8pt + ink)
      }
    }
  }
  draw.content(P(515, 550), text(size: 6.3pt)[干涉仪总时间 $T$（s）])
  // y 刻度：1e-1..1e3
  for e in range(-1, 4) {
    let y = Y(calc.pow(10, e))
    draw.line(P(140, y), P(154, y), stroke: 1.2pt + ink)
    draw.content(P(88, y), text(size: 5.9pt)[10^#e])
  }
  for e in range(-1, 4) {
    for m in (2, 3, 4, 5, 6, 7, 8, 9) {
      let p = m * calc.pow(10, e)
      let y = Y(p)
      if y > 22 and y < 466 {
        draw.line(P(140, y), P(147, y), stroke: 0.7pt + ink)
      }
    }
  }
  draw.content(P(48, 245), text(size: 6.3pt, rotate(-90deg, reflow: true)[相位（rad）]))

  // 图例
  draw.rect(P(280, 83), P(290, 93), fill: ink, stroke: none)
  draw.line(P(320, 88), P(390, 88), stroke: 2.2pt + red)
  draw.content(P(430, 88), text(size: 5.9pt)[$T^3$ SGI])
  draw.circle(P(285, 140), radius: 6 * u, fill: ink, stroke: none)
  draw.line(P(320, 140), P(390, 140), stroke: (paint: blue, thickness: 2.2pt, dash: "dashed"))
  draw.content(P(430, 140), text(size: 5.9pt)[$T^2$ SGI])

  // T³ SGI 直线：相位 = 1e? T³；经过 (3e-5, 1e-1) 到 (1e-3, 1e3)
  draw.line(P(X(3.2e-5), Y(1e-1)), P(X(1.0e-3), Y(1e3)), stroke: 1.8pt + red)
  // T² SGI 虚线：经过 (1e-4, 1e-1) 到 (1e-3, 1e1)
  draw.line(P(X(1e-4), Y(1e-1)), P(X(1e-3), Y(1.8e1)), stroke: (paint: blue, thickness: 1.8pt, dash: "dashed"))

  // 数据点：T³ 系列（黑方块）
  for (t, p) in ((5.2e-5, 3.0e-1), (5.8e-5, 4.2e-1), (6.3e-5, 5.2e-1), (7.0e-5, 4.6e-1), (6.8e-5, 1.3), (7.6e-5, 1.15), (8.2e-5, 1.55), (8.7e-5, 1.9), (9.1e-5, 2.0), (9.5e-5, 2.2), (1.02e-4, 2.8), (1.10e-4, 3.2), (1.14e-4, 5.8), (1.20e-4, 6.8), (1.32e-4, 8.2), (1.40e-4, 10.5), (1.50e-4, 13), (1.55e-4, 15.0), (1.62e-4, 18.0), (1.68e-4, 20.5), (1.75e-4, 24), (1.83e-4, 27), (1.92e-4, 31), (2.02e-4, 35), (2.10e-4, 40), (2.20e-4, 46), (2.30e-4, 54), (2.40e-4, 62)) {
    draw.rect(P(X(t) - 4, Y(p) - 4), P(X(t) + 4, Y(p) + 4), fill: ink, stroke: none)
  }
  // 绿方块（T³ 典型点）
  draw.rect(P(X(2.06e-4) - 8, Y(47) - 8), P(X(2.06e-4) + 8, Y(47) + 8), fill: rgb("#22aa33"), stroke: none)
  // T² 系列（黑圆点）
  for (t, p) in ((1.4e-4, 5.5e-1), (2.0e-4, 1.35), (2.7e-4, 2.4), (3.4e-4, 2.1), (3.5e-4, 2.8), (4.4e-4, 3.9), (5.5e-4, 4.5), (6.2e-4, 5.7), (6.8e-4, 8.3), (7.8e-4, 9.0), (8.6e-4, 9.8)) {
    draw.circle(P(X(t), Y(p)), radius: 6 * u, fill: ink, stroke: none)
  }
  // 绿圆点（T² 典型点）
  draw.circle(P(X(5.6e-4), Y(4.0)), radius: 7 * u, fill: rgb("#22aa33"), stroke: none)
})
