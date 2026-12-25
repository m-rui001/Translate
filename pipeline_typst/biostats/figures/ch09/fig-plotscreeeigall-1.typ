#import "../_vec_common.typ": *
// 全部 33 个特征值的碎石图
#fig(960, 640, 12 / 960, P => {
  gpanel(P, 75, 30, 925, 580, xg: (110, 135, 160, 185, 210, 235, 260, 285, 310, 335, 360, 385, 410, 435, 460, 485, 510, 535, 560, 585, 610, 635, 660, 685, 710, 735, 760, 785, 810, 835, 860, 885, 910), yg: (60, 160, 260, 360, 460, 560))
  let vals = (3.98e6, 1.08e6)
  for (i, v) in vals.enumerate() {
    let x = 95 + i * 25
    let h = v / 4e6 * 470
    draw.rect(P(x, 560), P(x + 14, 560 - h), fill: rgb("#f2d21a"), stroke: (paint: rgb("#1f6fb2"), thickness: 1pt))
  }
  draw.line(P(75, 560), P(920, 560), stroke: (paint: rgb("#1f6fb2"), thickness: 1pt, dash: "dashed"))
  for i in range(33) { t(P, 104 + i * 25, 600, str(i + 1), size: 5.5pt, anchor: "center") }
  t(P, 500, 630, [k], size: 10pt, anchor: "center")
  t(P, 25, 300, [eig], size: 10pt, anchor: "center", rot: -90deg)
  for (y, s) in ((560, [0e+00]), (460, [1e+06]), (360, [2e+06]), (260, [3e+06]), (160, [4e+06])) { t(P, 68, y, s, size: 7pt, anchor: "end") }
})
