// 图 4.65　Intel x86 手册词数与 Unicode 码点数量随日期的增长（对数纵轴）
#import "kit_es.typ": *

#let W = 747
#let H = 939
#escanvas(W, H, 9cm, (P, u) => {
  draw.line(P(138, 844), P(732, 844), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(138, 844), P(138, 214), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(226.5, 844), P(226.5, 838), stroke: (paint: black, thickness: 0.6pt))
  T(P, 226.5, 852, "1995", size: 9.75, anchor: "north")
  draw.line(P(329.5, 844), P(329.5, 838), stroke: (paint: black, thickness: 0.6pt))
  T(P, 329.5, 852, "2000", size: 9.75, anchor: "north")
  draw.line(P(432.5, 844), P(432.5, 838), stroke: (paint: black, thickness: 0.6pt))
  T(P, 432.5, 852, "2005", size: 9.75, anchor: "north")
  draw.line(P(535.5, 844), P(535.5, 838), stroke: (paint: black, thickness: 0.6pt))
  T(P, 535.5, 852, "2010", size: 9.75, anchor: "north")
  draw.line(P(638.5, 844), P(638.5, 838), stroke: (paint: black, thickness: 0.6pt))
  T(P, 638.5, 852, "2015", size: 9.75, anchor: "north")
  draw.line(P(138, 786.5), P(144, 786.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 786.5, "10", size: 9.75, anchor: "east")
  draw.line(P(138, 715.5), P(144, 715.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 715.5, "20", size: 9.75, anchor: "east")
  draw.line(P(138, 622.5), P(144, 622.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 622.5, "50", size: 9.75, anchor: "east")
  draw.line(P(138, 551.5), P(144, 551.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 551.5, "100", size: 9.75, anchor: "east")
  draw.line(P(138, 481.5), P(144, 481.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 481.5, "200", size: 9.75, anchor: "east")
  draw.line(P(138, 387.5), P(144, 387.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 387.5, "500", size: 9.75, anchor: "east")
  draw.line(P(138, 317.5), P(144, 317.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 317.5, "1000", size: 9.75, anchor: "east")
  draw.line(P(138, 246.5), P(144, 246.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 246.5, "2000", size: 9.75, anchor: "east")
  T(P, 440, 896, "日期", size: 11, anchor: "north", fill: black)
  TY(P, 52, 440, "项目数（千）", size: 11)
  for p in ((317.5, 370.2), (362.3, 355.5), (398.3, 350.7), (418.7, 346.2), (437.8, 332.3), (480.5, 318.8), (499.5, 308.5), (523.5, 301.5), (573.3, 292.1), (597.5, 282.5), (631.7, 271.3), (652.0, 260.5)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#e00000"), size: 10, width: 2.4) }
  for p in ((159.7, 820.3), (173.5, 680.2), (194.0, 661.0), (257.5, 647.8), (295.3, 647.7), (322.8, 623.9), (353.5, 557.7), (374.3, 556.7), (396.5, 555.5), (436.0, 554.0), (463.5, 552.7), (499.6, 551.0), (530.5, 544.5), (551.0, 542.6), (583.3, 541.9), (618.2, 540.7), (647.2, 532.5), (667.7, 526.5), (688.5, 519.7), (709.0, 519.2)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#00d8d8"), size: 10, width: 2.4) }
  draw.rect(P(330, 691.0), P(360, 719.0), fill: rgb("#e00000"), stroke: (paint: black, thickness: 0.7pt))
  T(P, 366, 705, "Intel x86 手册词数", size: 8.5, anchor: "west")
  draw.rect(P(330, 739.0), P(360, 767.0), fill: rgb("#00d8d8"), stroke: (paint: black, thickness: 0.7pt))
  T(P, 366, 753, "Unicode码点", size: 8.5, anchor: "west")
})
