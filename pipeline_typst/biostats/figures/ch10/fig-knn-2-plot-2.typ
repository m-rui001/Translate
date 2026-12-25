#import "../_vec_common.typ": *
// 纯边数量置换检验直方图（灰色柱，红色观测点与竖线）
#fig(720, 480, 10.5 / 720, P => {
  gpanel(P, 60, 25, 700, 405, xg: (100, 180, 265, 350, 440, 530, 620, 690), yg: (65, 155, 265, 365, 395))
  let vals = (0.02, 0.08, 0.28, 0.34, 0.42, 0.58, 0.63, 0.78, 0.88, 1.0, 0.56, 0.55, 0.51, 0.30, 0.2, 0.17, 0.13, 0.1, 0.07, 0.04, 0.02)
  for (i, v) in vals.enumerate() {
    let xa = 85 + i * 26
    draw.rect(P(xa, 385), P(xa + 26, 385 - v * 300), fill: rgb("#666666"), stroke: none)
  }
  draw.line(P(648, 385), P(648, 260), stroke: (paint: rgb("#e01b1b"), thickness: 2.4pt))
  draw.circle(P(648, 260), radius: 5pt, fill: rgb("#e01b1b"), stroke: none)
  t(P, 380, 455, [纯边数量], size: 10pt, anchor: "center")
  t(P, 25, 220, [ymax/10], size: 10pt, anchor: "center", rot: -90deg)
  for (x, s) in ((105, [340]), (285, [360]), (465, [380]), (640, [400]), (690, [420])) { t(P, x, 430, s, size: 8pt, anchor: "center") }
  for (y, s) in ((385, [0]), (265, [25]), (155, [50]), (65, [75])) { t(P, 50, y, s, size: 8pt, anchor: "end") }
})
