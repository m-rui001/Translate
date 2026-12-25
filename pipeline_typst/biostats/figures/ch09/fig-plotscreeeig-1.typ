#import "../_vec_common.typ": *
// 特征值碎石图（k=1..4，前两轴主导）
#fig(640, 640, 10 / 640, P => {
  gpanel(P, 85, 30, 610, 550, xg: (130, 340, 550), yg: (55, 155, 255, 355, 455, 555))
  let vals = (3.95e6, 1.1e6, 0.04e6, 0.025e6)
  for (i, v) in vals.enumerate() {
    let x = 105 + i * 130
    let h = v / 4e6 * 460
    if h < 2 { h = 2 }
    draw.rect(P(x, 540), P(x + 60, 540 - h), fill: rgb("#f2d21a"), stroke: (paint: rgb("#1f6fb2"), thickness: 1pt))
  }
  for i in range(4) { t(P, 135 + i * 130, 570, str(i + 1), size: 8pt, anchor: "center") }
  t(P, 350, 615, [k], size: 10pt, anchor: "center")
  t(P, 30, 290, [eig], size: 10pt, anchor: "center", rot: -90deg)
  for (y, s) in ((540, [0e+00]), (425, [1e+06]), (310, [2e+06]), (195, [3e+06]), (80, [4e+06])) { t(P, 76, y, s, size: 7pt, anchor: "end") }
})
