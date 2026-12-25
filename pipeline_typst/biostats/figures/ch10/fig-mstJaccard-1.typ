#import "../_vec_common.typ": *
// Jaccard 置换检验直方图（纯边数量，红色观测点）
#fig(640, 336, 10.5 / 640, P => {
  gpanel(P, 55, 20, 625, 270, xg: (100, 180, 260, 340, 420, 500, 590), yg: (35, 110, 185, 265))
  let vals = (0.05, 0.2, 0.45, 0.7, 1.0, 0.82, 0.55, 0.32, 0.18, 0.1, 0.05, 0.02)
  for (i, v) in vals.enumerate() {
    let xa = 80 + i * 18
    draw.rect(P(xa, 250), P(xa + 18, 250 - v * 190), fill: rgb("#666666"), stroke: none)
  }
  draw.circle(P(600, 215), radius: 5pt, fill: rgb("#e01b1b"), stroke: none)
  draw.line(P(600, 220), P(600, 250), stroke: (paint: rgb("#e01b1b"), thickness: 1.6pt))
  t(P, 340, 310, [纯边数量], size: 10pt, anchor: "center")
  for (x, s) in ((95, [0]), (250, [40]), (420, [80]), (585, [120])) { t(P, x, 288, s, size: 8pt, anchor: "center") }
  for (y, s) in ((250, [0]), (180, [100]), (110, [200]), (45, [300])) { t(P, 48, y, s, size: 8pt, anchor: "end") }
})
