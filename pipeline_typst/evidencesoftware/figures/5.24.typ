// 图 5.24　项目持续时间与总工作量：均值与中位数
#import "kit_es.typ": *

#let W = 747
#let H = 758
#escanvas(W, H, 10cm, (P, u) => {
  draw.line(P(138, 662), P(732, 662), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(138, 662), P(138, 32), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(194.0, 662), P(194.0, 656), stroke: (paint: black, thickness: 0.6pt))
  T(P, 194.0, 670, "5", size: 8.5, anchor: "north")
  draw.line(P(365.5, 662), P(365.5, 656), stroke: (paint: black, thickness: 0.6pt))
  T(P, 365.5, 670, "10", size: 8.5, anchor: "north")
  draw.line(P(537.5, 662), P(537.5, 656), stroke: (paint: black, thickness: 0.6pt))
  T(P, 537.5, 670, "15", size: 8.5, anchor: "north")
  draw.line(P(709.0, 662), P(709.0, 656), stroke: (paint: black, thickness: 0.6pt))
  T(P, 709.0, 670, "20", size: 8.5, anchor: "north")
  draw.line(P(138, 681.5), P(144, 681.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 681.5, "0", size: 8.5, anchor: "east")
  draw.line(P(138, 520.5), P(144, 520.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 520.5, "5", size: 8.5, anchor: "east")
  draw.line(P(138, 359.5), P(144, 359.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 359.5, "10", size: 8.5, anchor: "east")
  draw.line(P(138, 198.0), P(144, 198.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 198.0, "15", size: 8.5, anchor: "east")
  draw.line(P(138, 37.0), P(144, 37.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 37.0, "20", size: 8.5, anchor: "east")
  T(P, 430, 720, "持续时间（月）", size: 11, anchor: "north", fill: black)
  TY(P, 48, 340, "总工作量（千小时）", size: 11)
  // 拟合曲线：均值（红）与中位数（青）
  line(P, ((150, 655), (175, 644), (210, 626), (245, 605), (280, 580), (315, 550), (350, 515), (385, 474), (420, 428), (455, 378), (490, 322), (525, 262), (560, 200), (595, 137), (630, 78), (665, 28), (700, 25)), color: rgb("#e00000"), width: 2.8)
  line(P, ((150, 665), (180, 656), (215, 643), (250, 627), (285, 608), (320, 586), (355, 561), (390, 533), (425, 502), (460, 468), (495, 431), (530, 391), (565, 348), (600, 303), (635, 255), (670, 205), (705, 152)), color: rgb("#00c8d8"), width: 2.8)
  for p in ((297.0, 593.1), (365.5, 467.7), (400.0, 542.1), (468.7, 457.9), (503.0, 360.0), (537.4, 427.1), (571.5, 255.5), (606.0, 232.0), (674.5, 314.5), (709.0, 56.1)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#e00000"), size: 10, width: 2.6) }
  for p in ((365.7, 578.5), (400.0, 596.0), (434.2, 585.2), (468.8, 561.1), (503.0, 481.9), (571.7, 435.3), (674.7, 436.5), (709.0, 296.5)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#00d8d8"), size: 10, width: 2.6) }
  draw.rect(P(160, 38.0), P(190, 66.0), fill: rgb("#e00000"), stroke: (paint: black, thickness: 0.7pt))
  T(P, 196, 52, "均值", size: 8.5, anchor: "west")
  draw.rect(P(160, 82.0), P(190, 110.0), fill: rgb("#00d8d8"), stroke: (paint: black, thickness: 0.7pt))
  T(P, 196, 96, "中位数", size: 8.5, anchor: "west")
})
