#import "../_vec_common.typ": *
// 柏拉图著作对应分析碎石图：各维度解释方差百分比
#fig(640, 720, 10 / 640, P => {
  gpanel(P, 95, 30, 625, 600, xg: (130, 220, 310, 400, 490, 580), yg: (60, 180, 300, 420, 540))
  let vals = (70, 16, 6.5, 5.2, 2.2, 1.7)
  for (i, v) in vals.enumerate() {
    let x = 115 + i * 82
    draw.rect(P(x, 590), P(x + 40, 590 - v * 7.5), fill: rgb("#3b7fb8"), stroke: none)
  }
  for i in range(6) { t(P, 135 + i * 82, 620, str(i + 1), size: 8pt, anchor: "center") }
  t(P, 360, 675, [维度], size: 10pt, anchor: "center")
  t(P, 35, 330, [解释方差百分比], size: 10pt, anchor: "center", rot: -90deg)
  for (y, s) in ((590, [0]), (440, [20]), (290, [40]), (140, [60])) { t(P, 86, y, s, size: 8pt, anchor: "end") }
})
