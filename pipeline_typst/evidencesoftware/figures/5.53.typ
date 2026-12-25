// 图 5.53　每月项目工作量（青：误差范围；红线为两条时间序列）
#import "kit_es.typ": *

#let W = 761
#let H = 740
#escanvas(W, H, 10cm, (P, u) => {
  draw.line(P(138, 639), P(728, 639), stroke: (paint: black, thickness: 1.2pt))
  draw.line(P(138, 639), P(138, 10), stroke: (paint: black, thickness: 1.2pt))
  for (x, lab) in ((163, "1"), (266, "2"), (369, "3"), (472, "4"), (576, "5"), (682, "6")) {
    draw.line(P(x, 639), P(x, 645), stroke: (paint: black, thickness: 1.1pt))
    T(P, x, 653, lab, size: 11, anchor: "north")
  }
  for (y, lab) in ((602, "50"), (427, "100"), (251, "150"), (75, "200")) {
    draw.line(P(132, y), P(138, y), stroke: (paint: black, thickness: 1.1pt))
    T(P, 126, y, lab, size: 11, anchor: "east")
  }
  T(P, 430, 691, "月", size: 13, anchor: "north")
  TY(P, 42, 330, "项目工作量（小时）", size: 13)
  draw.line(P(148, 227), P(148, 609), stroke: (paint: rgb("#00e0e0"), thickness: 1.6pt))
  draw.line(P(120, 227), P(176, 227), stroke: (paint: rgb("#00e0e0"), thickness: 1.6pt))
  draw.line(P(120, 609), P(176, 609), stroke: (paint: rgb("#00e0e0"), thickness: 1.6pt))
  draw.line(P(170, 233), P(170, 638), stroke: (paint: rgb("#00e0e0"), thickness: 1.6pt))
  draw.line(P(142, 233), P(198, 233), stroke: (paint: rgb("#00e0e0"), thickness: 1.6pt))
  draw.line(P(142, 638), P(198, 638), stroke: (paint: rgb("#00e0e0"), thickness: 1.6pt))
  draw.line(P(259, 59), P(259, 459), stroke: (paint: rgb("#00e0e0"), thickness: 1.6pt))
  draw.line(P(231, 59), P(287, 59), stroke: (paint: rgb("#00e0e0"), thickness: 1.6pt))
  draw.line(P(231, 459), P(287, 459), stroke: (paint: rgb("#00e0e0"), thickness: 1.6pt))
  draw.line(P(281, 59), P(281, 407), stroke: (paint: rgb("#00e0e0"), thickness: 1.6pt))
  draw.line(P(253, 59), P(309, 59), stroke: (paint: rgb("#00e0e0"), thickness: 1.6pt))
  draw.line(P(253, 407), P(309, 407), stroke: (paint: rgb("#00e0e0"), thickness: 1.6pt))
  draw.line(P(369, 59), P(369, 475), stroke: (paint: rgb("#00e0e0"), thickness: 1.6pt))
  draw.line(P(341, 59), P(397, 59), stroke: (paint: rgb("#00e0e0"), thickness: 1.6pt))
  draw.line(P(341, 475), P(397, 475), stroke: (paint: rgb("#00e0e0"), thickness: 1.6pt))
  draw.line(P(390, 62), P(390, 475), stroke: (paint: rgb("#00e0e0"), thickness: 1.6pt))
  draw.line(P(362, 62), P(418, 62), stroke: (paint: rgb("#00e0e0"), thickness: 1.6pt))
  draw.line(P(362, 475), P(418, 475), stroke: (paint: rgb("#00e0e0"), thickness: 1.6pt))
  draw.line(P(478, 70), P(478, 471), stroke: (paint: rgb("#00e0e0"), thickness: 1.6pt))
  draw.line(P(450, 70), P(506, 70), stroke: (paint: rgb("#00e0e0"), thickness: 1.6pt))
  draw.line(P(450, 471), P(506, 471), stroke: (paint: rgb("#00e0e0"), thickness: 1.6pt))
  draw.line(P(500, 73), P(500, 471), stroke: (paint: rgb("#00e0e0"), thickness: 1.6pt))
  draw.line(P(472, 73), P(528, 73), stroke: (paint: rgb("#00e0e0"), thickness: 1.6pt))
  draw.line(P(472, 471), P(528, 471), stroke: (paint: rgb("#00e0e0"), thickness: 1.6pt))
  draw.line(P(588, 46), P(588, 465), stroke: (paint: rgb("#00e0e0"), thickness: 1.6pt))
  draw.line(P(560, 46), P(616, 46), stroke: (paint: rgb("#00e0e0"), thickness: 1.6pt))
  draw.line(P(560, 465), P(616, 465), stroke: (paint: rgb("#00e0e0"), thickness: 1.6pt))
  draw.line(P(610, 46), P(610, 465), stroke: (paint: rgb("#00e0e0"), thickness: 1.6pt))
  draw.line(P(582, 46), P(638, 46), stroke: (paint: rgb("#00e0e0"), thickness: 1.6pt))
  draw.line(P(582, 465), P(638, 465), stroke: (paint: rgb("#00e0e0"), thickness: 1.6pt))
  draw.line(P(698, 67), P(698, 576), stroke: (paint: rgb("#00e0e0"), thickness: 1.6pt))
  draw.line(P(670, 67), P(726, 67), stroke: (paint: rgb("#00e0e0"), thickness: 1.6pt))
  draw.line(P(670, 576), P(726, 576), stroke: (paint: rgb("#00e0e0"), thickness: 1.6pt))
  draw.line(P(719, 92), P(719, 576), stroke: (paint: rgb("#00e0e0"), thickness: 1.6pt))
  draw.line(P(691, 92), P(747, 92), stroke: (paint: rgb("#00e0e0"), thickness: 1.6pt))
  draw.line(P(691, 576), P(747, 576), stroke: (paint: rgb("#00e0e0"), thickness: 1.6pt))
  // 两条红色折线
  line(P, ((163,409),(266,247),(369,233),(472,247),(576,240),(682,268)), color: rgb("#e00000"), width: 1.4)
  line(P, ((163,427),(266,261),(369,261),(472,268),(576,251),(682,321)), color: rgb("#e00000"), width: 1.4)
})
