// 图 4.8　470 个 GitHub 仓库平均每月收到的捐赠（按金额排序）
#import "kit_es.typ": *

#let W = 756
#let H = 740
#escanvas(W, H, 10cm, (P, u) => {
  draw.line(P(138, 644), P(740, 644), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(138, 644), P(138, 22), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(263.5, 644), P(263.5, 638), stroke: (paint: black, thickness: 0.6pt))
  T(P, 263.5, 652, "100", size: 11, anchor: "north")
  draw.line(P(390.0, 644), P(390.0, 638), stroke: (paint: black, thickness: 0.6pt))
  T(P, 390.0, 652, "200", size: 11, anchor: "north")
  draw.line(P(516.5, 644), P(516.5, 638), stroke: (paint: black, thickness: 0.6pt))
  T(P, 516.5, 652, "300", size: 11, anchor: "north")
  draw.line(P(643.0, 644), P(643.0, 638), stroke: (paint: black, thickness: 0.6pt))
  T(P, 643.0, 652, "400", size: 11, anchor: "north")
  draw.line(P(138, 621.5), P(144, 621.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 621.5, "5", size: 11, anchor: "east")
  draw.line(P(138, 578.0), P(144, 578.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 578.0, "10", size: 11, anchor: "east")
  draw.line(P(138, 477.5), P(144, 477.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 477.5, "50", size: 11, anchor: "east")
  draw.line(P(138, 434.0), P(144, 434.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 434.0, "100", size: 11, anchor: "east")
  draw.line(P(138, 333.0), P(144, 333.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 333.0, "500", size: 11, anchor: "east")
  draw.line(P(138, 289.5), P(144, 289.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 289.5, "1000", size: 11, anchor: "east")
  draw.line(P(138, 189.0), P(144, 189.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 189.0, "5000", size: 11, anchor: "east")
  draw.line(P(138, 145.5), P(144, 145.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 145.5, "10000", size: 11, anchor: "east")
  draw.line(P(138, 44.5), P(144, 44.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 44.5, "50000", size: 11, anchor: "east")
  T(P, 410, 698, "项目", size: 13, anchor: "north", fill: black)
  TY(P, 55, 330, "每月捐赠（美元）", size: 13)
  for p in ((142.2, 612.4), (728.9, 38.5), (728.9, 62.4)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#e07060"), size: 3.2, width: 1.0) }
})
