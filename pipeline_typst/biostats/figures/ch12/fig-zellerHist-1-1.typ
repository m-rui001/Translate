#import "../_vec_common.typ": *
// 两种肠道菌相对丰度的直方图（上图：Veillonellaceae；下图：Clostridiaceae）
#fig(480, 640, 9 / 480, P => {
  gpanel(P, 70, 25, 460, 300, xg: (110, 190, 280, 370, 440), yg: (50, 115, 180, 245, 290))
  gpanel(P, 70, 385, 460, 620, xg: (110, 190, 280, 370, 440), yg: (410, 460, 510, 560, 610))
  t(P, 250, 14, [Selenomonadales|f\_\_Veillonellaceae|g\_\_Dia], size: 10pt, anchor: "center")
  t(P, 250, 372, [f\_\_Clostridiaceae|g\_\_Clostridium|s\_\_Clostrid], size: 10pt, anchor: "center")
  // 上图：首柱极高（~88），其后极少
  let v1 = (0.95, 0.06, 0.03, 0.025, 0.02, 0.015, 0.012, 0.01, 0.008, 0.006, 0.005, 0.005, 0.004, 0.004, 0.003, 0.003, 0.002)
  for (i, v) in v1.enumerate() {
    let xa = 88 + i * 21
    draw.rect(P(xa, 290), P(xa + 21, 290 - v * 230), fill: rgb("#3a3a3a"), stroke: none)
  }
  // 下图：同样首柱极高（~90）
  let v2 = (0.97, 0.08, 0.05, 0.03, 0.025, 0.02, 0.015, 0.012, 0.01, 0.008, 0.006, 0.005, 0.004, 0.004, 0.003, 0.003, 0.002, 0.002)
  for (i, v) in v2.enumerate() {
    let xa = 88 + i * 20
    draw.rect(P(xa, 610), P(xa + 20, 610 - v * 200), fill: rgb("#3a3a3a"), stroke: none)
  }
  t(P, 265, 590, [值], size: 11pt, anchor: "center")
  t(P, 28, 300, [计数], size: 11pt, anchor: "center", rot: -90deg)
  for (x, s) in ((90, [0]), (200, [4]), (310, [8]), (420, [12])) { t(P, x, 335, s, size: 9pt, anchor: "center") }
  for (x, s) in ((90, [0.0]), (200, [0.3]), (310, [0.6]), (420, [0.9])) { t(P, x, 645, s, size: 9pt, anchor: "center") }
  for (y, s) in ((290, [0]), (245, [25]), (180, [50]), (115, [75])) { t(P, 60, y, s, size: 9pt, anchor: "end") }
  for (y, s) in ((610, [0]), (560, [25]), (510, [50]), (460, [75])) { t(P, 60, y, s, size: 9pt, anchor: "end") }
})
