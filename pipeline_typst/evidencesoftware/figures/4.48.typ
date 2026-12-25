// 图 4.48　流程执行时间分布（双对数坐标）
#import "kit_es.typ": *

#let W = 755
#let H = 747
#escanvas(W, H, 10cm, (P, u) => {
  draw.line(P(139, 652), P(740, 652), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(139, 652), P(139, 15), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(192.0, 652), P(192.0, 646), stroke: (paint: black, thickness: 0.6pt))
  T(P, 192.0, 660, "0.01", size: 8.5, anchor: "north")
  draw.line(P(394.0, 652), P(394.0, 646), stroke: (paint: black, thickness: 0.6pt))
  T(P, 394.0, 660, "1.00", size: 8.5, anchor: "north")
  draw.line(P(596.0, 652), P(596.0, 646), stroke: (paint: black, thickness: 0.6pt))
  T(P, 596.0, 660, "100.00", size: 8.5, anchor: "north")
  draw.line(P(139, 628.0), P(145, 628.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 133, 628.0, "1", size: 8.5, anchor: "east")
  draw.line(P(139, 505.5), P(145, 505.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 133, 505.5, "10", size: 8.5, anchor: "east")
  draw.line(P(139, 382.5), P(145, 382.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 133, 382.5, "100", size: 8.5, anchor: "east")
  draw.line(P(139, 259.5), P(145, 259.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 133, 259.5, "1000", size: 8.5, anchor: "east")
  draw.line(P(139, 137.0), P(145, 137.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 133, 137.0, "10000", size: 8.5, anchor: "east")
  T(P, 420, 698, "执行时间（秒）", size: 11, anchor: "north", fill: black)
  TY(P, 52, 330, "流程", size: 11)
  for p in ((161.6, 38.8), (222.5, 73.5), (240.1, 113.2), (262.5, 140.2), (270.5, 164.5), (283.1, 183.6), (485.7, 510.9), (681.5, 628.0), (716.6, 628.0)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#d06040"), size: 5.5, width: 1.6) }
})
