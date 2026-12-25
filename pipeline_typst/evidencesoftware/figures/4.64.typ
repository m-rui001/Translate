// 图 4.64　GCC 各类编译选项数量随日期的变化（对数纵轴）
#import "kit_es.typ": *

#let W = 764
#let H = 756
#escanvas(W, H, 10cm, (P, u) => {
  draw.line(P(138, 655), P(740, 655), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(138, 655), P(138, 20), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(145.0, 655), P(145.0, 649), stroke: (paint: black, thickness: 0.6pt))
  T(P, 145.0, 663, "2000", size: 9.75, anchor: "north")
  draw.line(P(299.0, 655), P(299.0, 649), stroke: (paint: black, thickness: 0.6pt))
  T(P, 299.0, 663, "2005", size: 9.75, anchor: "north")
  draw.line(P(452.0, 655), P(452.0, 649), stroke: (paint: black, thickness: 0.6pt))
  T(P, 452.0, 663, "2010", size: 9.75, anchor: "north")
  draw.line(P(606.0, 655), P(606.0, 649), stroke: (paint: black, thickness: 0.6pt))
  T(P, 606.0, 663, "2015", size: 9.75, anchor: "north")
  draw.line(P(138, 505.0), P(144, 505.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 505.0, "10", size: 9.75, anchor: "east")
  draw.line(P(138, 401.0), P(144, 401.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 401.0, "20", size: 9.75, anchor: "east")
  draw.line(P(138, 263.0), P(144, 263.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 263.0, "50", size: 9.75, anchor: "east")
  draw.line(P(138, 159.0), P(144, 159.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 159.0, "100", size: 9.75, anchor: "east")
  draw.line(P(138, 53.5), P(144, 53.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 53.5, "200", size: 9.75, anchor: "east")
  T(P, 440, 702, "日期", size: 11, anchor: "north", fill: black)
  TY(P, 50, 330, "选项", size: 11)
  for p in ((142.6, 374.5), (182.0, 374.5), (208.0, 298.1), (221.7, 266.0), (371.0, 136.0), (376.5, 136.4), (383.5, 136.3), (393.5, 135.5), (405.2, 130.9), (464.2, 102.3), (497.8, 102.4), (519.6, 76.5)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#e00000"), size: 7, width: 2.0) }
  for p in ((143.1, 345.8), (182.0, 345.8), (362.6, 247.8), (363.7, 227.7), (497.8, 194.8), (654.5, 140.6), (691.0, 108.5), (723.1, 86.5)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#e0d000"), size: 7, width: 2.0) }
  for p in ((142.5, 395.8), (182.0, 395.8), (723.1, 309.8), (735.2, 264.5)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#20b000"), size: 7, width: 2.0) }
  for p in () { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#0000dd"), size: 7, width: 2.0) }
  for p in () { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#7000d0"), size: 7, width: 2.0) }
  draw.rect(P(168, 36.0), P(194, 60.0), fill: rgb("#e00000"), stroke: (paint: black, thickness: 0.7pt))
  T(P, 200, 48, "优化", size: 8.5, anchor: "west")
  draw.rect(P(168, 74.0), P(194, 98.0), fill: rgb("#d8c800"), stroke: (paint: black, thickness: 0.7pt))
  T(P, 200, 86, "警告", size: 8.5, anchor: "west")
  draw.rect(P(168, 112.0), P(194, 136.0), fill: rgb("#20b000"), stroke: (paint: black, thickness: 0.7pt))
  T(P, 200, 124, "C++ 语言", size: 8.5, anchor: "west")
  draw.rect(P(168, 150.0), P(194, 174.0), fill: rgb("#0000dd"), stroke: (paint: black, thickness: 0.7pt))
  T(P, 200, 162, "C 语言", size: 8.5, anchor: "west")
  draw.rect(P(168, 188.0), P(194, 212.0), fill: rgb("#7000d0"), stroke: (paint: black, thickness: 0.7pt))
  T(P, 200, 200, "链接器", size: 8.5, anchor: "west")
})
