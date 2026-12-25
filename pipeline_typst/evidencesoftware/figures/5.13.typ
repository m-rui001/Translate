// 图 5.13　任务 1–6 的初步估计与第二次估计（双对数坐标）
#import "kit_es.typ": *

#let W = 765
#let H = 746
#escanvas(W, H, 10cm, (P, u) => {
  draw.line(P(149, 652), P(743, 652), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(149, 652), P(149, 21), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(170.5, 652), P(170.5, 646), stroke: (paint: black, thickness: 0.6pt))
  T(P, 170.5, 660, "1", size: 9.75, anchor: "north")
  draw.line(P(257.5, 652), P(257.5, 646), stroke: (paint: black, thickness: 0.6pt))
  T(P, 257.5, 660, "2", size: 9.75, anchor: "north")
  draw.line(P(372.5, 652), P(372.5, 646), stroke: (paint: black, thickness: 0.6pt))
  T(P, 372.5, 660, "5", size: 9.75, anchor: "north")
  draw.line(P(459.0, 652), P(459.0, 646), stroke: (paint: black, thickness: 0.6pt))
  T(P, 459.0, 660, "10", size: 9.75, anchor: "north")
  draw.line(P(546.0, 652), P(546.0, 646), stroke: (paint: black, thickness: 0.6pt))
  T(P, 546.0, 660, "20", size: 9.75, anchor: "north")
  draw.line(P(661.0, 652), P(661.0, 646), stroke: (paint: black, thickness: 0.6pt))
  T(P, 661.0, 660, "50", size: 9.75, anchor: "north")
  draw.line(P(149, 628.5), P(155, 628.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 143, 628.5, "1", size: 9.75, anchor: "east")
  draw.line(P(149, 535.5), P(155, 535.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 143, 535.5, "2", size: 9.75, anchor: "east")
  draw.line(P(149, 414.0), P(155, 414.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 143, 414.0, "5", size: 9.75, anchor: "east")
  draw.line(P(149, 321.5), P(155, 321.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 143, 321.5, "10", size: 9.75, anchor: "east")
  draw.line(P(149, 229.5), P(155, 229.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 143, 229.5, "20", size: 9.75, anchor: "east")
  draw.line(P(149, 107.5), P(155, 107.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 143, 107.5, "50", size: 9.75, anchor: "east")
  T(P, 430, 708, "初步估计", size: 11, anchor: "north", fill: black)
  TY(P, 52, 340, "第二次估计", size: 11)
  // 灰色参考线 y = x
  line(P, ((152, 650), (738, 28)), color: rgb("#b0b0b0"), width: 2.8)
  for p in ((372.3, 415.1), (395.1, 287.0), (414.5, 229.5), (423.1, 369.2), (431.3, 199.9), (533.0, 309.1), (605.1, 174.2)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#e00000"), size: 11, width: 2.8) }
  for p in ((344.5, 389.7), (372.4, 535.9), (372.5, 395.9), (395.2, 351.5), (395.3, 506.3), (431.7, 351.5)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#e0d000"), size: 11, width: 2.8) }
  for p in ((344.4, 414.0), (414.5, 443.7), (414.6, 315.5), (510.1, 335.8), (518.2, 351.5), (605.0, 185.0)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#20b000"), size: 11, width: 2.8) }
  for p in ((170.7, 506.3), (257.5, 574.2), (257.5, 443.7), (257.6, 535.8), (308.2, 535.9), (344.5, 443.8)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#00d8d8"), size: 11, width: 2.8) }
  for p in ((395.3, 259.3), (414.5, 351.5), (414.5, 401.5), (459.2, 267.9), (518.2, 137.5), (633.2, 137.5), (720.0, 175.9)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#0000dd"), size: 11, width: 2.8) }
  for p in ((170.8, 628.1), (170.9, 481.9), (221.5, 574.3), (257.6, 628.1), (308.2, 628.1), (344.5, 482.0), (395.2, 321.8)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#e000e0"), size: 11, width: 2.8) }
  // 图例：任务 1–6
  draw.rect(P(592, 414), P(617, 440), fill: rgb("#e00000"), stroke: (paint: black, thickness: 1.2pt))
  T(P, 636, 427, "任务 1", size: 8.5, anchor: "west")
  draw.rect(P(592, 464), P(617, 490), fill: rgb("#e0d000"), stroke: (paint: black, thickness: 1.2pt))
  T(P, 636, 477, "任务 2", size: 8.5, anchor: "west")
  draw.rect(P(592, 514), P(617, 540), fill: rgb("#00e000"), stroke: (paint: black, thickness: 1.2pt))
  T(P, 636, 527, "任务 3", size: 8.5, anchor: "west")
  draw.rect(P(592, 564), P(617, 590), fill: rgb("#00d8d8"), stroke: (paint: black, thickness: 1.2pt))
  T(P, 636, 577, "任务 4", size: 8.5, anchor: "west")
  draw.rect(P(592, 614), P(617, 640), fill: rgb("#0000e0"), stroke: (paint: black, thickness: 1.2pt))
  T(P, 636, 627, "任务 5", size: 8.5, anchor: "west")
  draw.rect(P(592, 664), P(617, 690), fill: rgb("#e000e0"), stroke: (paint: black, thickness: 1.2pt))
  T(P, 636, 677, "任务 6", size: 8.5, anchor: "west")
})
