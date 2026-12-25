// 图 5.12　Kitchenham 与 Jørgensen 的估计值与实际值对比（双对数坐标）
#import "kit_es.typ": *

#let W = 754
#let H = 691
#escanvas(W, H, 10cm, (P, u) => {
  draw.line(P(165, 602), P(699, 602), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(165, 602), P(165, 15), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(220.5, 602), P(220.5, 596), stroke: (paint: black, thickness: 0.6pt))
  T(P, 220.5, 610, "10", size: 9, anchor: "north")
  draw.line(P(338.0, 602), P(338.0, 596), stroke: (paint: black, thickness: 0.6pt))
  T(P, 338.0, 610, "100", size: 9, anchor: "north")
  draw.line(P(455.5, 602), P(455.5, 596), stroke: (paint: black, thickness: 0.6pt))
  T(P, 455.5, 610, "1000", size: 9, anchor: "north")
  draw.line(P(572.5, 602), P(572.5, 596), stroke: (paint: black, thickness: 0.6pt))
  T(P, 572.5, 610, "10000", size: 9, anchor: "north")
  draw.line(P(689.5, 602), P(689.5, 596), stroke: (paint: black, thickness: 0.6pt))
  T(P, 689.5, 610, "100000", size: 9, anchor: "north")
  draw.line(P(165, 542.0), P(171, 542.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 159, 542.0, "10", size: 9, anchor: "east")
  draw.line(P(165, 418.0), P(171, 418.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 159, 418.0, "100", size: 9, anchor: "east")
  draw.line(P(165, 293.0), P(171, 293.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 159, 293.0, "1000", size: 9, anchor: "east")
  draw.line(P(165, 169.0), P(171, 169.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 159, 169.0, "10000", size: 9, anchor: "east")
  draw.line(P(165, 44.0), P(171, 44.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 159, 44.0, "100000", size: 9, anchor: "east")
  T(P, 430, 660, "估计值（小时）", size: 10, anchor: "north", fill: black)
  TY(P, 48, 320, "实际值（小时）", size: 10)
  // 红色与蓝色拟合线
  line(P, ((167, 601), (700, 48)), color: rgb("#e00000"), width: 1.4)
  line(P, ((167, 596), (700, 24)), color: rgb("#0000e0"), width: 1.4)
  for p in ((347.6, 311.2), (373.3, 323.8), (394.1, 354.0), (402.1, 345.8), (424.3, 312.5), (440.6, 354.2), (443.7, 280.2), (467.8, 276.2), (468.4, 242.0), (469.1, 361.1), (490.8, 239.0), (500.0, 534.0), (507.5, 296.0), (522.1, 219.0), (532.7, 246.0), (541.1, 198.9), (545.3, 177.5), (547.0, 234.4), (562.7, 152.0), (678.3, 37.3)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#e00000"), size: 7, width: 1.1) }
  for p in ((194.6, 522.2), (220.7, 488.7), (244.9, 525.9), (248.7, 459.8), (259.3, 513.3), (272.7, 497.4), (276.7, 510.7), (288.0, 496.1), (305.0, 459.3), (317.6, 474.8), (319.8, 384.4), (326.6, 403.8), (361.9, 338.1), (367.3, 397.3), (394.0, 293.4), (437.0, 338.9), (500.0, 567.5)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#0000dd"), size: 7, width: 1.1) }
  draw.rect(P(497, 517.0), P(523, 543.0), fill: rgb("#e00000"), stroke: (paint: black, thickness: 0.7pt))
  T(P, 529, 530, "Kitchenham", size: 9, anchor: "west")
  draw.rect(P(497, 561.0), P(523, 587.0), fill: rgb("#0000dd"), stroke: (paint: black, thickness: 0.7pt))
  T(P, 529, 574, "Jørgensen", size: 9, anchor: "west")
})
