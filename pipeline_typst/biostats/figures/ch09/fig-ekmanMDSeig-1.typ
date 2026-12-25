#import "../_vec_common.typ": *
// Ekman MDS 特征值碎石图（黄柱蓝边，k=1..14）
#fig(480, 480, 9 / 480, P => {
  gpanel(P, 62, 30, 465, 415, xg: (95, 140, 185, 230, 275, 320, 365, 410, 450), yg: (40, 130, 220, 310, 400))
  let vals = (2.0, 1.28, 0.44, 0.37, 0.14, 0.07, 0.05, 0.045, 0.04, 0.035, 0.03, 0.028, 0.025, 0.022)
  for (i, v) in vals.enumerate() {
    let x = 70 + i * 28
    let h = v * 180
    if h < 1.2 { h = 1.2 }
    draw.rect(P(x, 400), P(x + 17, 400 - h), fill: rgb("#f2d21a"), stroke: (paint: rgb("#1f6fb2"), thickness: 1pt))
  }
  for i in range(14) { t(P, 78 + i * 28, 430, str(i + 1), size: 7pt, anchor: "center") }
  t(P, 260, 465, [k], size: 10pt, anchor: "center")
  t(P, 20, 220, [eig], size: 10pt, anchor: "center", rot: -90deg)
  for (y, s) in ((400, [0.0]), (310, [0.5]), (220, [1.0]), (130, [1.5]), (40, [2.0])) { t(P, 55, y, s, size: 8pt, anchor: "end") }
})
