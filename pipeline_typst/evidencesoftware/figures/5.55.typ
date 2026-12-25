// 图 5.55　使用给定开发人员数量的任务数（纵轴对数刻度；五个任务类别）
#import "kit_es.typ": *

#let W = 769
#let H = 770
#escanvas(W, H, 10cm, (P, u) => {
  draw.line(P(140, 675), P(745, 675), stroke: (paint: black, thickness: 1.2pt))
  draw.line(P(140, 675), P(140, 30), stroke: (paint: black, thickness: 1.2pt))
  for (x, lab) in ((279, "5"), (425, "10"), (571, "15"), (717, "20")) {
    draw.line(P(x, 675), P(x, 680), stroke: (paint: black, thickness: 1.1pt))
    T(P, x, 688, lab, size: 11, anchor: "north")
  }
  for (y, lab) in ((674, "1"), (515, "10"), (356, "100"), (197, "1000"), (38, "10000")) {
    draw.line(P(134, y), P(140, y), stroke: (paint: black, thickness: 1.1pt))
    T(P, 128, y, lab, size: 11, anchor: "east")
  }
  T(P, 430, 718, "开发人员", size: 13, anchor: "north")
  TY(P, 43, 355, "任务", size: 13)
  line(P, ((161,182),(190,231),(220,213),(250,364),(278,470),(307,577)), color: rgb("#e00000"), width: 1.3)
  for q in ((161,182),(190,231),(220,213),(250,364),(278,470),(307,577)) { mark(P, q.at(0), q.at(1), kind: "plus", color: rgb("#e00000"), size: 7, width: 2.0) }
  line(P, ((161,208),(190,265),(219,222),(249,394),(278,491),(307,529),(336,625)), color: rgb("#e0e000"), width: 1.3)
  for q in ((161,208),(190,265),(219,222),(249,394),(278,491),(307,529),(336,625)) { mark(P, q.at(0), q.at(1), kind: "plus", color: rgb("#e0e000"), size: 7, width: 2.0) }
  line(P, ((161,118),(190,403),(220,562),(278,625),(307,628),(337,669),(366,669)), color: rgb("#00e000"), width: 1.3)
  for q in ((161,118),(190,403),(220,562),(278,625),(307,628),(337,669),(366,669)) { mark(P, q.at(0), q.at(1), kind: "plus", color: rgb("#00e000"), size: 7, width: 2.0) }
  line(P, ((161,90),(191,454),(220,522),(250,670),(279,670),(308,669)), color: rgb("#0000e0"), width: 1.3)
  for q in ((161,90),(191,454),(220,522),(250,670),(279,670),(308,669)) { mark(P, q.at(0), q.at(1), kind: "plus", color: rgb("#0000e0"), size: 7, width: 2.0) }
  line(P, ((161,128),(190,152),(219,163),(249,186),(278,222),(307,222),(336,234),(366,271),(395,353),(424,357),(453,374),(482,407),(512,440),(541,453),(570,538),(599,597),(629,625)), color: rgb("#e000e0"), width: 1.3)
  for q in ((161,128),(190,152),(219,163),(249,186),(278,222),(307,222),(336,234),(366,271),(395,353),(424,357),(453,374),(482,407),(512,440),(541,453),(570,538),(599,597),(629,625)) { mark(P, q.at(0), q.at(1), kind: "plus", color: rgb("#e000e0"), size: 7, width: 2.0) }
  draw.rect(P(468, 58), P(488, 78), fill: rgb("#e00000"), stroke: (paint: black, thickness: 1.3pt))
  T(P, 530, 69, "代码检查", size: 13, anchor: "west")
  draw.rect(P(468, 94), P(488, 114), fill: rgb("#e0e000"), stroke: (paint: black, thickness: 1.3pt))
  T(P, 530, 105, "设计检查", size: 13, anchor: "west")
  draw.rect(P(468, 130), P(488, 150), fill: rgb("#00e000"), stroke: (paint: black, thickness: 1.3pt))
  T(P, 530, 141, "代码", size: 13, anchor: "west")
  draw.rect(P(468, 166), P(488, 186), fill: rgb("#0000e0"), stroke: (paint: black, thickness: 1.3pt))
  T(P, 530, 177, "测试", size: 13, anchor: "west")
  draw.rect(P(468, 202), P(488, 222), fill: rgb("#e000e0"), stroke: (paint: black, thickness: 1.3pt))
  T(P, 530, 213, "SiP 任务", size: 13, anchor: "west")
})
