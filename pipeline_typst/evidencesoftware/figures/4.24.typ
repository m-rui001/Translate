// 图 4.24　存活给定天数的软件系统数量及拟合回归模型（对数纵轴）
#import "kit_es.typ": *

#let W = 747
#let H = 740
#escanvas(W, H, 10cm, (P, u) => {
  draw.line(P(138, 645), P(732, 645), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(138, 645), P(138, 25), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(229.0, 645), P(229.0, 639), stroke: (paint: black, thickness: 0.6pt))
  T(P, 229.0, 653, "2000", size: 8.5, anchor: "north")
  draw.line(P(341.0, 645), P(341.0, 639), stroke: (paint: black, thickness: 0.6pt))
  T(P, 341.0, 653, "4000", size: 8.5, anchor: "north")
  draw.line(P(453.0, 645), P(453.0, 639), stroke: (paint: black, thickness: 0.6pt))
  T(P, 453.0, 653, "6000", size: 8.5, anchor: "north")
  draw.line(P(565.0, 645), P(565.0, 639), stroke: (paint: black, thickness: 0.6pt))
  T(P, 565.0, 653, "8000", size: 8.5, anchor: "north")
  draw.line(P(677.5, 645), P(677.5, 639), stroke: (paint: black, thickness: 0.6pt))
  T(P, 677.5, 653, "10000", size: 8.5, anchor: "north")
  draw.line(P(138, 622.0), P(144, 622.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 622.0, "1", size: 8.5, anchor: "east")
  draw.line(P(138, 545.5), P(144, 545.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 545.5, "2", size: 8.5, anchor: "east")
  draw.line(P(138, 445.5), P(144, 445.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 445.5, "5", size: 8.5, anchor: "east")
  draw.line(P(138, 369.5), P(144, 369.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 369.5, "10", size: 8.5, anchor: "east")
  draw.line(P(138, 293.5), P(144, 293.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 293.5, "20", size: 8.5, anchor: "east")
  draw.line(P(138, 192.5), P(144, 192.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 192.5, "50", size: 8.5, anchor: "east")
  draw.line(P(138, 116.5), P(144, 116.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 116.5, "100", size: 8.5, anchor: "east")
  draw.line(P(138, 40.5), P(144, 40.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 40.5, "200", size: 8.5, anchor: "east")
  T(P, 420, 700, "天数", size: 11, anchor: "north", fill: black)
  TY(P, 52, 330, "使用中的软件系统", size: 11)
  for p in ((143.0, 122.0), (240.0, 161.9), (301.5, 211.5), (506.0, 358.7), (526.5, 358.5), (546.8, 369.2), (587.7, 469.7), (608.3, 501.5), (628.6, 545.8), (649.0, 545.9), (669.6, 622.0), (690.0, 622.0), (710.5, 622.0)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#e00000"), size: 5.5, width: 1.3) }
  for p in ((269.8, 194.9), (355.7, 445.3), (383.0, 469.9), (386.2, 501.3), (398.0, 546.0), (465.0, 622.0)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#00d8d8"), size: 5.5, width: 1.3) }
  // 拟合回归直线
  line(P, ((146, 253), (722, 486)), color: rgb("#e00000"), width: 1.8)
  line(P, ((146, 58), (551, 399)), color: rgb("#00d8d8"), width: 1.8)
  draw.rect(P(505, 47.0), P(529, 69.0), fill: rgb("#e00000"), stroke: (paint: black, thickness: 0.7pt))
  T(P, 535, 58, "大型机", size: 11, anchor: "west")
  draw.rect(P(505, 87.0), P(529, 109.0), fill: rgb("#00d8d8"), stroke: (paint: black, thickness: 0.7pt))
  T(P, 535, 98, "Google", size: 11, anchor: "west")
})
