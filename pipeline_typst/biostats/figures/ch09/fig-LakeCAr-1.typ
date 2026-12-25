#import "../_vec_common.typ": *
// 湖泊钙含量数据的对应分析：地点（loc）在 Dim1–Dim2 平面上的分布
#fig(640, 400, 11 / 640, P => {
  gpanel(P, 95, 25, 620, 330, xg: (120, 210, 300, 390, 480, 570), yg: (55, 110, 168, 225, 285))
  draw.line(P(362, 25), P(362, 330), stroke: (paint: black, thickness: 0.9pt, dash: "dashed"))
  draw.line(P(95, 168), P(620, 168), stroke: (paint: black, thickness: 0.9pt, dash: "dashed"))
  let blue = rgb("#0000ee")
  let locs = (("loc1", 120, 65, 128, 88), ("loc2", 262, 155, 270, 140), ("loc3", 200, 185, 190, 192),
    ("loc4", 236, 196, 244, 212), ("loc5", 355, 225, 365, 240), ("loc6", 390, 196, 400, 205),
    ("loc7", 435, 215, 445, 232), ("loc8", 470, 196, 478, 210), ("loc9", 540, 158, 528, 172),
    ("loc10", 560, 115, 515, 105))
  for (s, x, y, lx, ly) in locs {
    draw.circle(P(x, y), radius: 2.6pt, fill: blue, stroke: none)
    t(P, lx, ly, s, size: 10pt, fill: blue)
  }
  t(P, 360, 375, [Dim1 (56.2%)], size: 9pt, anchor: "center")
  t(P, 22, 175, [Dim2 (24.7%)], size: 9pt, anchor: "center", rot: -90deg)
  for (x, s) in ((190, [-1.0]), (285, [-0.5]), (385, [0.0]), (480, [0.5])) {
    t(P, x, 350, s, size: 8pt, anchor: "center")
  }
  for (y, s) in ((60, [1.5]), (110, [1.0]), (168, [0.0]), (225, [-0.5])) {
    t(P, 88, y, s, size: 8pt, anchor: "end")
  }
})
