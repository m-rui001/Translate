// 图 5.27　完全实现的需求数与程序代码行数（perl / java / php）
#import "kit_es.typ": *

#let W = 748
#let H = 755
#escanvas(W, H, 10cm, (P, u) => {
  draw.line(P(138, 660), P(732, 660), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(138, 660), P(138, 30), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(191.0, 660), P(191.0, 654), stroke: (paint: black, thickness: 0.6pt))
  T(P, 191.0, 668, "10", size: 8.5, anchor: "north")
  draw.line(P(268.5, 660), P(268.5, 654), stroke: (paint: black, thickness: 0.6pt))
  T(P, 268.5, 668, "20", size: 8.5, anchor: "north")
  draw.line(P(346.0, 660), P(346.0, 654), stroke: (paint: black, thickness: 0.6pt))
  T(P, 346.0, 668, "30", size: 8.5, anchor: "north")
  draw.line(P(423.0, 660), P(423.0, 654), stroke: (paint: black, thickness: 0.6pt))
  T(P, 423.0, 668, "40", size: 8.5, anchor: "north")
  draw.line(P(500.5, 660), P(500.5, 654), stroke: (paint: black, thickness: 0.6pt))
  T(P, 500.5, 668, "50", size: 8.5, anchor: "north")
  draw.line(P(578.0, 660), P(578.0, 654), stroke: (paint: black, thickness: 0.6pt))
  T(P, 578.0, 668, "60", size: 8.5, anchor: "north")
  draw.line(P(655.0, 660), P(655.0, 654), stroke: (paint: black, thickness: 0.6pt))
  T(P, 655.0, 668, "70", size: 8.5, anchor: "north")
  draw.line(P(138, 675.5), P(144, 675.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 675.5, "0", size: 8.5, anchor: "east")
  draw.line(P(138, 516.0), P(144, 516.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 516.0, "1000", size: 8.5, anchor: "east")
  draw.line(P(138, 356.5), P(144, 356.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 356.5, "2000", size: 8.5, anchor: "east")
  draw.line(P(138, 196.5), P(144, 196.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 196.5, "3000", size: 8.5, anchor: "east")
  draw.line(P(138, 37.0), P(144, 37.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 37.0, "4000", size: 8.5, anchor: "east")
  T(P, 430, 715, "完全实现的需求", size: 11, anchor: "north", fill: black)
  TY(P, 55, 330, "程序代码行数", size: 11)
  for p in ((345.7, 626.3), (369.0, 497.2), (492.8, 636.8)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#e00000"), size: 12, width: 3.0) }
  for p in ((160.2, 156.2), (210.3, 399.0), (709.4, 54.0)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#20b000"), size: 12, width: 3.0) }
  for p in ((523.7, 141.3), (547.0, 390.0)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#0000dd"), size: 12, width: 3.0) }
  draw.rect(P(612, 548.0), P(640, 576.0), fill: rgb("#e00000"), stroke: (paint: black, thickness: 0.7pt))
  T(P, 646, 562, "perl", size: 11, anchor: "west")
  draw.rect(P(612, 596.0), P(640, 624.0), fill: rgb("#20b000"), stroke: (paint: black, thickness: 0.7pt))
  T(P, 646, 610, "java", size: 11, anchor: "west")
  draw.rect(P(612, 644.0), P(640, 672.0), fill: rgb("#0000dd"), stroke: (paint: black, thickness: 0.7pt))
  T(P, 646, 658, "php", size: 11, anchor: "west")
})
