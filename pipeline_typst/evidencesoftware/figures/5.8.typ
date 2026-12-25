// 图 5.8　估计值与实际值对比（内部/外部项目，双对数坐标）
#import "kit_es.typ": *

#let W = 748
#let H = 776
#escanvas(W, H, 10cm, (P, u) => {
  draw.line(P(138, 680), P(732, 680), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(138, 680), P(138, 50), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(165.0, 680), P(165.0, 674), stroke: (paint: black, thickness: 0.6pt))
  T(P, 165.0, 688, "100", size: 8.5, anchor: "north")
  draw.line(P(322.0, 680), P(322.0, 674), stroke: (paint: black, thickness: 0.6pt))
  T(P, 322.0, 688, "500", size: 8.5, anchor: "north")
  draw.line(P(457.0, 680), P(457.0, 674), stroke: (paint: black, thickness: 0.6pt))
  T(P, 457.0, 688, "2000", size: 8.5, anchor: "north")
  draw.line(P(614.0, 680), P(614.0, 674), stroke: (paint: black, thickness: 0.6pt))
  T(P, 614.0, 688, "10000", size: 8.5, anchor: "north")
  draw.line(P(138, 645.0), P(144, 645.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 645.0, "200", size: 8.5, anchor: "east")
  draw.line(P(138, 539.5), P(144, 539.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 539.5, "500", size: 8.5, anchor: "east")
  draw.line(P(138, 460.0), P(144, 460.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 460.0, "1000", size: 8.5, anchor: "east")
  draw.line(P(138, 380.5), P(144, 380.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 380.5, "2000", size: 8.5, anchor: "east")
  draw.line(P(138, 275.0), P(144, 275.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 275.0, "5000", size: 8.5, anchor: "east")
  draw.line(P(138, 195.5), P(144, 195.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 195.5, "10000", size: 8.5, anchor: "east")
  draw.line(P(138, 115.5), P(144, 115.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 115.5, "20000", size: 8.5, anchor: "east")
  T(P, 430, 742, "估计值（小时）", size: 11, anchor: "north", fill: black)
  TY(P, 50, 340, "实际值（小时）", size: 11)
  // 绿线（估计值==实际值）、红线与蓝线（拟合线）
  line(P, ((205, 680), (712, 90)), color: rgb("#20d020"), width: 2.6)
  line(P, ((150, 672), (718, 88)), color: rgb("#e00000"), width: 2.6)
  line(P, ((188, 680), (684, 55)), color: rgb("#0000e0"), width: 2.6)
  for p in ((160.0, 657.0), (275.8, 518.6), (335.8, 459.1), (349.3, 500.6), (357.5, 421.3), (364.0, 439.0), (403.0, 460.0), (424.5, 465.3), (427.9, 409.9), (552.8, 206.8), (709.5, 73.9)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#e00000"), size: 9, width: 2.2) }
  for p in ((198.1, 614.4), (287.2, 593.3), (287.9, 476.5), (302.6, 555.9), (323.3, 535.5), (330.6, 545.5), (337.5, 471.2), (338.4, 517.5), (344.6, 522.5), (351.6, 453.4), (383.0, 386.0), (397.5, 428.9), (397.6, 442.7), (409.9, 432.2), (415.7, 437.6), (455.0, 261.1), (466.2, 305.5), (468.1, 341.5), (500.0, 223.1), (522.5, 310.4), (524.9, 207.3), (530.1, 271.1), (630.5, 156.5)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#0000dd"), size: 9, width: 2.2) }
  draw.rect(P(432, 538.0), P(464, 566.0), fill: rgb("#e00000"), stroke: (paint: black, thickness: 0.7pt))
  T(P, 470, 552, "内部", size: 9.75, anchor: "west")
  draw.rect(P(432, 574.0), P(464, 602.0), fill: rgb("#20d020"), stroke: (paint: black, thickness: 0.7pt))
  T(P, 470, 588, "估计值==实际值", size: 9.75, anchor: "west")
  draw.rect(P(432, 610.0), P(464, 638.0), fill: rgb("#0000dd"), stroke: (paint: black, thickness: 0.7pt))
  T(P, 470, 624, "外部", size: 9.75, anchor: "west")
})
