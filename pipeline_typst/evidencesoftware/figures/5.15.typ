// 图 5.15　三组试验条件下的估计值对比（20 个月 / 控制 / 2 个月）
#import "kit_es.typ": *

#let W = 723
#let H = 692
#escanvas(W, H, 10cm, (P, u) => {
  draw.line(P(101, 657), P(707, 657), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(101, 657), P(101, 15), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(101, 655.5), P(107, 655.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 95, 655.5, "0", size: 9.75, anchor: "east")
  draw.line(P(101, 545.5), P(107, 545.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 95, 545.5, "5", size: 9.75, anchor: "east")
  draw.line(P(101, 435.0), P(107, 435.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 95, 435.0, "10", size: 9.75, anchor: "east")
  draw.line(P(101, 325.0), P(107, 325.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 95, 325.0, "15", size: 9.75, anchor: "east")
  draw.line(P(101, 215.0), P(107, 215.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 95, 215.0, "20", size: 9.75, anchor: "east")
  draw.line(P(101, 105.0), P(107, 105.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 95, 105.0, "25", size: 9.75, anchor: "east")
  draw.line(P(123, 657), P(123, 651), stroke: (paint: black, thickness: 0.8pt))
  draw.line(P(193.5, 657), P(193.5, 651), stroke: (paint: black, thickness: 0.8pt))
  draw.line(P(263.5, 657), P(263.5, 651), stroke: (paint: black, thickness: 0.8pt))
  draw.line(P(333.5, 657), P(333.5, 651), stroke: (paint: black, thickness: 0.8pt))
  draw.line(P(403.5, 657), P(403.5, 651), stroke: (paint: black, thickness: 0.8pt))
  draw.line(P(473.5, 657), P(473.5, 651), stroke: (paint: black, thickness: 0.8pt))
  draw.line(P(544, 657), P(544, 651), stroke: (paint: black, thickness: 0.8pt))
  draw.line(P(614, 657), P(614, 651), stroke: (paint: black, thickness: 0.8pt))
  draw.line(P(684, 657), P(684, 651), stroke: (paint: black, thickness: 0.8pt))
  TY(P, 48, 340, "估计值", size: 11)
  for p in ((123.2, 435.1), (193.4, 391.0), (263.5, 325.0), (333.5, 303.0), (403.5, 303.0), (473.5, 259.0), (543.8, 126.8), (613.9, 38.6)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#e00000"), size: 10, width: 2.8) }
  for p in ((123.2, 567.2), (193.3, 567.2), (263.5, 545.0), (333.6, 457.0), (403.5, 369.0), (473.8, 325.1)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#20b000"), size: 10, width: 2.8) }
  for p in ((123.3, 589.3), (193.5, 589.3), (263.5, 567.3), (333.5, 567.1), (403.5, 523.2), (473.5, 523.2), (543.9, 435.2), (613.9, 391.1), (683.9, 369.1)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#0000dd"), size: 10, width: 2.8) }
  draw.rect(P(126, 42.0), P(152, 68.0), fill: rgb("#e00000"), stroke: (paint: black, thickness: 0.7pt))
  T(P, 158, 55, "20 个月", size: 8.5, anchor: "west")
  draw.rect(P(126, 84.0), P(152, 110.0), fill: rgb("#20b000"), stroke: (paint: black, thickness: 0.7pt))
  T(P, 158, 97, "控制", size: 8.5, anchor: "west")
  draw.rect(P(126, 126.0), P(152, 152.0), fill: rgb("#0000dd"), stroke: (paint: black, thickness: 0.7pt))
  T(P, 158, 139, "2 个月", size: 8.5, anchor: "west")
})
