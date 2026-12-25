#import "../_vec_common.typ": *
// 标准化数据的特征值碎石图（k=1..15，黄柱蓝边）
#fig(640, 640, 10 / 640, P => {
  gpanel(P, 75, 30, 610, 555, xg: (110, 145, 180, 215, 250, 285, 320, 355, 390, 425, 460, 495, 530, 565, 600), yg: (75, 185, 295, 405, 520))
  let vals = (83, 24, 20, 11, 9, 6.2, 5.6, 4.8, 4.4, 4.0, 3.8, 3.6, 3.4, 3.1, 2.8)
  for (i, v) in vals.enumerate() {
    let x = 90 + i * 34
    draw.rect(P(x, 520), P(x + 24, 520 - v * 5.2), fill: rgb("#f2d21a"), stroke: (paint: rgb("#1f6fb2"), thickness: 1pt))
  }
  for i in range(15) { t(P, 102 + i * 34, 575, str(i + 1), size: 7pt, anchor: "center") }
  t(P, 330, 615, [k], size: 10pt, anchor: "center")
  t(P, 25, 300, [eig], size: 10pt, anchor: "center", rot: -90deg)
  for (y, s) in ((520, [0]), (405, [20]), (295, [40]), (185, [60]), (75, [80])) { t(P, 68, y, s, size: 8pt, anchor: "end") }
})
