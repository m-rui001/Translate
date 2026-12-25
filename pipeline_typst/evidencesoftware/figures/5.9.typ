// 图 5.9　A 组与 B 组的早期/最终估计（对数纵轴）
#import "kit_es.typ": *

#let W = 748
#let H = 741
#escanvas(W, H, 10cm, (P, u) => {
  draw.line(P(138, 645), P(732, 645), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(138, 645), P(138, 16), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(138, 586.5), P(144, 586.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 586.5, "50", size: 8.5, anchor: "east")
  draw.line(P(138, 505.0), P(144, 505.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 505.0, "100", size: 8.5, anchor: "east")
  draw.line(P(138, 423.5), P(144, 423.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 423.5, "200", size: 8.5, anchor: "east")
  draw.line(P(138, 315.5), P(144, 315.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 315.5, "500", size: 8.5, anchor: "east")
  draw.line(P(138, 233.5), P(144, 233.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 233.5, "1000", size: 8.5, anchor: "east")
  draw.line(P(138, 152.0), P(144, 152.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 152.0, "2000", size: 8.5, anchor: "east")
  draw.line(P(138, 44.0), P(144, 44.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 44.0, "5000", size: 8.5, anchor: "east")
  // A 组 / B 组分隔竖线
  draw.line(P(455, 22), P(455, 645), stroke: (paint: rgb("#b0b0b0"), thickness: 2.0pt))
  TY(P, 42, 330, "估计值（小时）", size: 9.75)
  for p in ((160.0, 613.0), (190.5, 622.2), (221.1, 531.2), (251.5, 565.3), (282.3, 573.5), (312.5, 477.7), (318.5, 537.0), (343.2, 341.5), (373.7, 449.5), (404.2, 299.8), (434.7, 275.5)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#e00000"), size: 11, width: 2.6) }
  for p in ((160.1, 468.8), (190.6, 458.1), (221.1, 455.6), (251.8, 428.1), (282.2, 371.5), (312.8, 337.8), (318.5, 573.0), (343.2, 267.5), (373.9, 260.0), (404.2, 182.5), (434.7, 39.3)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#20b000"), size: 11, width: 2.6) }
  for p in ((318.5, 609.0), (495.8, 326.3), (526.3, 319.3), (556.7, 267.2), (587.3, 259.9), (617.9, 257.0), (648.5, 147.3), (678.8, 136.5), (709.5, 119.2)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#0000dd"), size: 11, width: 2.6) }
  T(P, 278, 690, "A组", size: 11, anchor: "center", fill: black)
  T(P, 592, 690, "B组", size: 11, anchor: "center", fill: black)
  T(P, 430, 738, "估计量", size: 11, anchor: "north", fill: black)
  draw.rect(P(295, 508.0), P(327, 536.0), fill: rgb("#e00000"), stroke: (paint: black, thickness: 0.7pt))
  T(P, 333, 522, "早期估计", size: 11, anchor: "west")
  draw.rect(P(295, 550.0), P(327, 578.0), fill: rgb("#20b000"), stroke: (paint: black, thickness: 0.7pt))
  T(P, 333, 564, "最终估计", size: 11, anchor: "west")
  draw.rect(P(295, 592.0), P(327, 620.0), fill: rgb("#0000dd"), stroke: (paint: black, thickness: 0.7pt))
  T(P, 333, 606, "B 最终估计", size: 11, anchor: "west")
})
