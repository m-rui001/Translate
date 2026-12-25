// 图 5.2　估计时间与报价金额的关系（18 个项目）
#import "kit_es.typ": *

#let W = 749
#let H = 722
#escanvas(W, H, 10cm, (P, u) => {
  draw.line(P(135, 628), P(713, 628), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(135, 628), P(135, 15), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(135.0, 628), P(135.0, 622), stroke: (paint: black, thickness: 0.6pt))
  T(P, 135.0, 636, "0", size: 8.5, anchor: "north")
  draw.line(P(214.5, 628), P(214.5, 622), stroke: (paint: black, thickness: 0.6pt))
  T(P, 214.5, 636, "10000", size: 8.5, anchor: "north")
  draw.line(P(294.0, 628), P(294.0, 622), stroke: (paint: black, thickness: 0.6pt))
  T(P, 294.0, 636, "20000", size: 8.5, anchor: "north")
  draw.line(P(373.5, 628), P(373.5, 622), stroke: (paint: black, thickness: 0.6pt))
  T(P, 373.5, 636, "30000", size: 8.5, anchor: "north")
  draw.line(P(453.0, 628), P(453.0, 622), stroke: (paint: black, thickness: 0.6pt))
  T(P, 453.0, 636, "40000", size: 8.5, anchor: "north")
  draw.line(P(532.5, 628), P(532.5, 622), stroke: (paint: black, thickness: 0.6pt))
  T(P, 532.5, 636, "50000", size: 8.5, anchor: "north")
  draw.line(P(612.0, 628), P(612.0, 622), stroke: (paint: black, thickness: 0.6pt))
  T(P, 612.0, 636, "60000", size: 8.5, anchor: "north")
  draw.line(P(691.5, 628), P(691.5, 622), stroke: (paint: black, thickness: 0.6pt))
  T(P, 691.5, 636, "70000", size: 8.5, anchor: "north")
  draw.line(P(135, 563.0), P(141, 563.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 129, 563.0, "20", size: 8.5, anchor: "east")
  draw.line(P(135, 421.0), P(141, 421.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 129, 421.0, "40", size: 8.5, anchor: "east")
  draw.line(P(135, 279.0), P(141, 279.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 129, 279.0, "60", size: 8.5, anchor: "east")
  draw.line(P(135, 137.0), P(141, 137.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 129, 137.0, "80", size: 8.5, anchor: "east")
  T(P, 420, 680, "报价金额", size: 11, anchor: "north", fill: black)
  TY(P, 52, 330, "估计时间", size: 11)
  for p in ((156.0, 605.5), (174.5, 506.3), (204.6, 577.3), (229.5, 37.9), (232.0, 158.5), (282.1, 59.1), (294.0, 492.1), (348.8, 385.6), (363.3, 158.6), (365.3, 407.0), (399.4, 357.2), (404.5, 158.5), (440.0, 257.9), (684.0, 357.3)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#d06040"), size: 10, width: 2.4) }
})
