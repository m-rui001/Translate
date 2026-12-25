#import "../_vec_common.typ": *
// 维度灾难示意 3：交叉验证误差 cv 随 log10(p) 下降（橙线黑点）
#fig(560, 400, 9.5 / 560, P => {
  gpanel(P, 75, 25, 545, 330, xg: (110, 210, 320, 420, 535), yg: (35, 100, 170, 240, 305))
  let xs = (75, 115, 155, 195, 235, 275, 315, 355, 395, 435, 475, 515, 535)
  let ys = (0.68, 0.46, 0.37, 0.27, 0.19, 0.14, 0.105, 0.075, 0.045, 0.033, 0.024, 0.018, 0.015)
  let pp = ()
  for (i, x) in xs.enumerate() { pp.push(P(x, 320 - ys.at(i) * 410)) }
  draw.line(..pp, stroke: (paint: rgb("#e0a020"), thickness: 1.8pt))
  for (i, x) in xs.enumerate() { draw.circle(P(x, 320 - ys.at(i) * 415 - 5), radius: 4pt, fill: black, stroke: none) }
  t(P, 310, 370, [log10(p)], size: 11pt, anchor: "center")
  t(P, 22, 180, [cv], size: 11pt, anchor: "center", rot: -90deg)
  for (x, s) in ((85, [0]), (195, [1]), (310, [2]), (425, [3]), (535, [4])) { t(P, x, 350, s, size: 9pt, anchor: "center") }
  for (y, s) in ((320, [0.0]), (250, [0.2]), (180, [0.4]), (110, [0.6])) { t(P, 65, y, s, size: 9pt, anchor: "end") }
})
