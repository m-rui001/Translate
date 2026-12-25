// 图 5.23　平均代码行与标准差的关系（双对数坐标）
#import "kit_es.typ": *

#let W = 749
#let H = 730
#escanvas(W, H, 10cm, (P, u) => {
  draw.line(P(134, 628), P(712, 628), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(134, 628), P(134, 15), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(177.5, 628), P(177.5, 622), stroke: (paint: black, thickness: 0.6pt))
  T(P, 177.5, 636, "50", size: 8.5, anchor: "north")
  draw.line(P(245.0, 628), P(245.0, 622), stroke: (paint: black, thickness: 0.6pt))
  T(P, 245.0, 636, "100", size: 8.5, anchor: "north")
  draw.line(P(401.0, 628), P(401.0, 622), stroke: (paint: black, thickness: 0.6pt))
  T(P, 401.0, 636, "500", size: 8.5, anchor: "north")
  draw.line(P(535.0, 628), P(535.0, 622), stroke: (paint: black, thickness: 0.6pt))
  T(P, 535.0, 636, "2000", size: 8.5, anchor: "north")
  draw.line(P(691.0, 628), P(691.0, 622), stroke: (paint: black, thickness: 0.6pt))
  T(P, 691.0, 636, "10000", size: 8.5, anchor: "north")
  draw.line(P(134, 605.5), P(140, 605.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 128, 605.5, "10", size: 8.5, anchor: "east")
  draw.line(P(134, 473.0), P(140, 473.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 128, 473.0, "50", size: 8.5, anchor: "east")
  draw.line(P(134, 416.5), P(140, 416.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 128, 416.5, "100", size: 8.5, anchor: "east")
  draw.line(P(134, 284.0), P(140, 284.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 128, 284.0, "500", size: 8.5, anchor: "east")
  draw.line(P(134, 227.0), P(140, 227.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 128, 227.0, "1000", size: 8.5, anchor: "east")
  draw.line(P(134, 94.5), P(140, 94.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 128, 94.5, "5000", size: 8.5, anchor: "east")
  draw.line(P(134, 37.5), P(140, 37.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 128, 37.5, "10000", size: 8.5, anchor: "east")
  T(P, 430, 682, "平均代码行", size: 11, anchor: "north", fill: black)
  TY(P, 45, 330, "标准差", size: 11)
  // 红色拟合直线
  line(P, ((150, 618), (712, 58)), color: rgb("#e00000"), width: 3.2)
  for p in ((170.1, 570.1), (500.0, 304.3), (541.1, 244.2), (621.8, 251.8), (640.3, 72.7), (688.6, 128.6)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#00d8d8"), size: 13, width: 3.2) }
})
