#import "../_vec_common.typ": *
// 湖泊钙含量对应分析：地点（蓝色圆点）与植物（红色三角）联合图
#fig(640, 400, 11 / 640, P => {
  gpanel(P, 90, 25, 620, 330, xg: (120, 210, 300, 390, 480, 570), yg: (55, 110, 168, 225, 285))
  draw.line(P(385, 25), P(385, 330), stroke: (paint: black, thickness: 0.9pt, dash: "dashed"))
  draw.line(P(90, 168), P(620, 168), stroke: (paint: black, thickness: 0.9pt, dash: "dashed"))
  let blue = rgb("#0000ee")
  let red = rgb("#ee0000")
  let locs = (("loc1", 125, 65, 132, 88), ("loc2", 268, 158, 278, 145), ("loc3", 200, 186, 190, 200),
    ("loc4", 240, 198, 248, 210), ("loc5", 350, 225, 358, 240), ("loc6", 385, 198, 395, 212),
    ("loc7", 440, 215, 448, 232), ("loc8", 470, 198, 478, 210), ("loc9", 545, 160, 520, 175),
    ("loc10", 535, 140, 500, 140))
  for (s, x, y, lx, ly) in locs {
    draw.circle(P(x, y), radius: 2.6pt, fill: blue, stroke: none)
    t(P, lx, ly, s, size: 9pt, fill: blue)
  }
  let tri(x, y) = draw.line(P(x, y - 7), P(x - 6, y + 5), P(x + 6, y + 5), closed: true, fill: red, stroke: none)
  let plants = (("plant1", 110, 148, 110, 118), ("plant2", 170, 192, 140, 175), ("plant3", 210, 218, 180, 238),
    ("plant4", 300, 180, 270, 195), ("plant5", 300, 218, 285, 235), ("plant6", 310, 245, 280, 262),
    ("plant7", 355, 240, 330, 258), ("plant8", 425, 220, 420, 235), ("plant9", 410, 180, 385, 185),
    ("plant10", 380, 155, 300, 160), ("plant11", 435, 118, 450, 108), ("plant12", 400, 88, 415, 62),
    ("plant13", 440, 155, 420, 168), ("plant14", 480, 162, 445, 180), ("plant15", 276, 128, 285, 115))
  for (s, x, y, lx, ly) in plants {
    tri(x, y)
    t(P, lx, ly, s, size: 9pt, fill: red)
  }
  t(P, 360, 375, [Dim1 (56.2%)], size: 9pt, anchor: "center")
  t(P, 22, 175, [Dim2 (24.7%)], size: 9pt, anchor: "center", rot: -90deg)
  for (x, s) in ((185, [-1.0]), (270, [-0.5]), (388, [0.0]), (500, [0.5])) {
    t(P, x, 350, s, size: 8pt, anchor: "center")
  }
  for (y, s) in ((60, [1.5]), (110, [1.0]), (168, [0.0]), (225, [-0.5])) {
    t(P, 82, y, s, size: 8pt, anchor: "end")
  }
})
