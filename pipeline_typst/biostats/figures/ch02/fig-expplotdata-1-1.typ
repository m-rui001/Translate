// 图 2.25 —— 基序间隔的指数分布拟合评估图（原图 560×640，base R 风格）
// 灰色散点为观测数据，黑色直线为指数分布拟合；虚线网格辅助读数。
#import "/figures/_vec_common.typ": *
#let W = 560
#let H = 640
#let u = 8 / W

// 观测点（x, 累积概率）——按原图逐点近似
#let pts = (
  (0, 0.10), (0.30e5, 0.15), (0.55e5, 0.23), (0.70e5, 0.29), (0.95e5, 0.39), (1.10e5, 0.48),
  (1.25e5, 0.57), (1.45e5, 0.67), (1.70e5, 0.75), (1.95e5, 0.81), (2.15e5, 0.84),
  (2.55e5, 0.89), (2.65e5, 0.94), (2.75e5, 0.97), (2.85e5, 0.995), (3.05e5, 1.03),
  (3.25e5, 1.06), (4.45e5, 1.10),
)

#fig(W, H, u, P => {
  let bx0 = 130
  let bx1 = 493
  let by0 = 130
  let by1 = 477
  let x(v) = 150 + v / 4.0e5 * 330
  let y(v) = 477 - v * 330
  bpanel(P, bx0, by0, bx1, by1, sw: 1.1pt)
  // 灰色虚线网格
  for i in range(1, 11) {
    let yy = y(i * 0.1)
    if yy > by0 { seg(P, bx0, yy, bx1, yy, paint: rgb("#BDBDBD"), sw: 0.6pt, dash: (3pt, 3pt)) }
  }
  for i in range(1, 9) {
    let xx = x(i * 0.5e5)
    if xx < bx1 { seg(P, xx, by0, xx, by1, paint: rgb("#BDBDBD"), sw: 0.6pt, dash: (3pt, 3pt)) }
  }
  // 拟合直线
  let ya(v) = 0.08 + v * (2.32e-6)
  ln(P, ((x(0), y(ya(0))), (x(4.45e5), y(ya(4.45e5)))), paint: black, sw: 1.8pt)
  // 数据点（灰色实心圆）
  for (xx, yy) in pts {
    cr(P, x(xx), y(yy), 5.5 * u, fill: rgb("#8C8C8C"), paint: rgb("#4D4D4D"), sw: 0.5pt)
  }
  // x 轴刻度 0e+00, 2e+05, 4e+05
  for (v, lab) in ((0, "0e+00"), (2.0e5, "2e+05"), (4.0e5, "4e+05")) {
    seg(P, x(v), by1, x(v), by1 + 9, sw: 0.9pt)
    t(P, x(v), by1 + 20, lab, size: 9.5pt, anchor: "center")
  }
  // y 轴刻度 0.10, 0.75, 0.95
  for (v, lab) in ((0.10, "0.10"), (0.75, "0.75"), (0.95, "0.95")) {
    seg(P, bx0, y(v), bx0 - 9, y(v), sw: 0.9pt)
    t(P, bx0 - 14, y(v), lab, size: 9.5pt, anchor: "center", rot: 90deg)
  }
  t(P, 315, 600, "xs", size: 11pt, anchor: "center")
  t(P, 45, 300, "prob", size: 11pt, anchor: "center", rot: 90deg)
  // 右上角图例
  box(P, 380, 150, 480, 215, fill: white, paint: rgb("#BDBDBD"), sw: 0.6pt)
  seg(P, 392, 170, 418, 170, paint: black, sw: 1.8pt)
  t(P, 426, 170, "fit", size: 8.5pt, anchor: "start")
  cr(P, 405, 196, 5.5 * u, fill: rgb("#8C8C8C"), paint: rgb("#4D4D4D"), sw: 0.5pt)
  t(P, 426, 196, "data", size: 8.5pt, anchor: "start")
}, size: 8pt)
