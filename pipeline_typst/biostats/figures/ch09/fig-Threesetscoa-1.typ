#import "../_vec_common.typ": *
// 三表联合对应分析碎石图：各维度卡方百分比
#fig(640, 640, 10 / 640, P => {
  gpanel(P, 95, 25, 620, 530, xg: (135, 190, 245, 300, 355, 410, 465, 520, 575, 615), yg: (55, 175, 295, 415, 510))
  let vals = (12.5, 10.9, 6.0, 5.4, 5.2, 4.9, 4.5, 4.2, 4.0, 3.9)
  for (i, v) in vals.enumerate() {
    let x = 118 + i * 55
    draw.rect(P(x, 520), P(x + 36, 520 - v * 35.5), fill: rgb("#3b7fb8"), stroke: none)
  }
  for i in range(10) { t(P, 136 + i * 55, 548, str(i + 1), size: 8pt, anchor: "center") }
  t(P, 360, 600, [维度], size: 10pt, anchor: "center")
  t(P, 35, 280, [Percentage of chi-square], size: 10pt, anchor: "center", rot: -90deg)
  for (y, s) in ((520, [0]), (380, [5]), (240, [10])) { t(P, 88, y, s, size: 8pt, anchor: "end") }
})
