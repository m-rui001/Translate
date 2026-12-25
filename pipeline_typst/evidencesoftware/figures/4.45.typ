// 图 4.45　唯一设备数与内存容量的关系（对数纵轴）
#import "kit_es.typ": *

#let W = 753
#let H = 729
#escanvas(W, H, 10cm, (P, u) => {
  draw.line(P(174, 635), P(738, 635), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(174, 635), P(174, 15), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(247.0, 635), P(247.0, 629), stroke: (paint: black, thickness: 0.6pt))
  T(P, 247.0, 643, "6", size: 8.5, anchor: "north")
  draw.line(P(351.0, 635), P(351.0, 629), stroke: (paint: black, thickness: 0.6pt))
  T(P, 351.0, 643, "8", size: 8.5, anchor: "north")
  draw.line(P(455.5, 635), P(455.5, 629), stroke: (paint: black, thickness: 0.6pt))
  T(P, 455.5, 643, "10", size: 8.5, anchor: "north")
  draw.line(P(559.5, 635), P(559.5, 629), stroke: (paint: black, thickness: 0.6pt))
  T(P, 559.5, 643, "12", size: 8.5, anchor: "north")
  draw.line(P(664.0, 635), P(664.0, 629), stroke: (paint: black, thickness: 0.6pt))
  T(P, 664.0, 643, "14", size: 8.5, anchor: "north")
  draw.line(P(174, 539.5), P(180, 539.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 168, 539.5, "0.05", size: 8.5, anchor: "east")
  draw.line(P(174, 495.5), P(180, 495.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 168, 495.5, "0.10", size: 8.5, anchor: "east")
  draw.line(P(174, 393.0), P(180, 393.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 168, 393.0, "0.50", size: 8.5, anchor: "east")
  draw.line(P(174, 348.5), P(180, 348.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 168, 348.5, "1.00", size: 8.5, anchor: "east")
  draw.line(P(174, 246.0), P(180, 246.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 168, 246.0, "5.00", size: 8.5, anchor: "east")
  draw.line(P(174, 202.0), P(180, 202.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 168, 202.0, "10.00", size: 8.5, anchor: "east")
  draw.line(P(174, 99.0), P(180, 99.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 168, 99.0, "50.00", size: 8.5, anchor: "east")
  draw.line(P(174, 55.0), P(180, 55.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 168, 55.0, "100.00", size: 8.5, anchor: "east")
  T(P, 450, 682, "唯一设备", size: 11, anchor: "north", fill: black)
  TY(P, 55, 330, "内存（kbyte）", size: 11)
  for p in ((194.8, 612.1), (246.8, 406.5), (298.8, 396.1), (352.5, 348.1), (404.6, 284.2), (453.1, 213.4), (455.5, 153.5), (455.5, 274.1), (561.0, 128.1), (611.8, 49.5), (614.1, 85.4), (664.0, 65.9), (716.2, 38.5)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#00d8d8"), size: 8, width: 1.8) }
  // 红色拟合直线
  line(P, ((178, 625), (738, 22)), color: rgb("#e00000"), width: 2.0)
})
