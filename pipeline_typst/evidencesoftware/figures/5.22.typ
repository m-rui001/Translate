// 图 5.22　COSMIC 功能点与故事点估算（双对数坐标，含置信带）
#import "kit_es.typ": *

#let W = 749
#let H = 719
#escanvas(W, H, 10cm, (P, u) => {
  draw.line(P(134, 626), P(709, 626), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(134, 626), P(134, 15), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(174.0, 626), P(174.0, 620), stroke: (paint: black, thickness: 0.6pt))
  T(P, 174.0, 634, "10", size: 8.5, anchor: "north")
  draw.line(P(297.5, 626), P(297.5, 620), stroke: (paint: black, thickness: 0.6pt))
  T(P, 297.5, 634, "20", size: 8.5, anchor: "north")
  draw.line(P(460.5, 626), P(460.5, 620), stroke: (paint: black, thickness: 0.6pt))
  T(P, 460.5, 634, "50", size: 8.5, anchor: "north")
  draw.line(P(584.0, 626), P(584.0, 620), stroke: (paint: black, thickness: 0.6pt))
  T(P, 584.0, 634, "100", size: 8.5, anchor: "north")
  draw.line(P(707.5, 626), P(707.5, 620), stroke: (paint: black, thickness: 0.6pt))
  T(P, 707.5, 634, "200", size: 8.5, anchor: "north")
  draw.line(P(134, 603.0), P(140, 603.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 128, 603.0, "2", size: 8.5, anchor: "east")
  draw.line(P(134, 459.0), P(140, 459.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 128, 459.0, "5", size: 8.5, anchor: "east")
  draw.line(P(134, 350.0), P(140, 350.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 128, 350.0, "10", size: 8.5, anchor: "east")
  draw.line(P(134, 240.0), P(140, 240.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 128, 240.0, "20", size: 8.5, anchor: "east")
  draw.line(P(134, 96.0), P(140, 96.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 128, 96.0, "50", size: 8.5, anchor: "east")
  T(P, 430, 682, "故事点估算（小时）", size: 11, anchor: "north", fill: black)
  TY(P, 48, 330, "COSMIC FP", size: 11)
  // 红色拟合线与两条置信带（虚线）
  line(P, ((146, 600), (710, 152)), color: rgb("#e00000"), width: 3.0)
  line(P, ((146, 465), (710, 54)), color: rgb("#e00000"), width: 2.2, dash: "dashed")
  line(P, ((146, 610), (710, 345)), color: rgb("#e00000"), width: 2.2, dash: "dashed")
  for p in ((155.1, 285.5), (174.0, 603.1), (220.8, 256.9), (257.6, 539.2), (322.2, 349.5), (357.2, 171.1), (363.5, 458.8), (369.6, 366.8), (372.4, 305.8), (386.5, 257.0), (391.9, 69.8), (392.0, 275.4), (401.4, 334.5), (457.0, 296.5), (496.0, 320.9), (535.0, 248.4), (535.3, 286.0), (537.4, 199.0), (553.0, 176.4), (566.9, 214.5), (578.5, 38.5), (590.8, 308.2), (601.0, 232.6), (686.2, 141.8)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#00d8d8"), size: 12, width: 3.0) }
})
