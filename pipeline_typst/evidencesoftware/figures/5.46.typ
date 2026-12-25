// 图 5.46　每次提交的处理时间分布（彩虹色尖峰），红点为各次提交的时间值
#import "kit_es.typ": *

#let W = 747
#let H = 740
#escanvas(W, H, 10cm, (P, u) => {
  draw.line(P(138, 645), P(736, 645), stroke: (paint: black, thickness: 1.2pt))
  draw.line(P(138, 645), P(138, 15), stroke: (paint: black, thickness: 1.2pt))
  for (y, lab) in ((95, "50"), (218, "40"), (342, "30"), (466, "20"), (590, "10")) {
    draw.line(P(132, y), P(138, y), stroke: (paint: black, thickness: 1.1pt))
    T(P, 126, y, lab, size: 11, anchor: "east")
  }
  T(P, 432, 690, "提交", size: 13, anchor: "north")
  TY(P, 48, 330, "时间（秒）", size: 13)
  // 提交 1
  draw.line(P(146, 630), P(146, 303), stroke: (paint: rgb("#ff0000"), thickness: 1.6pt))
  draw.circle(P(146, 569.8), radius: 4 * u, fill: rgb("#e00000"), stroke: none)
  // 提交 2
  draw.line(P(164, 630), P(164, 492), stroke: (paint: rgb("#ff2f00"), thickness: 1.6pt))
  draw.circle(P(164, 599.9), radius: 4 * u, fill: rgb("#e00000"), stroke: none)
  // 提交 3
  draw.line(P(182, 630), P(182, 433), stroke: (paint: rgb("#ff5f00"), thickness: 1.6pt))
  draw.circle(P(182, 568.4), radius: 4 * u, fill: rgb("#e00000"), stroke: none)
  // 提交 4
  draw.line(P(200, 630), P(200, 227), stroke: (paint: rgb("#ff8f00"), thickness: 1.6pt))
  draw.circle(P(200, 609.4), radius: 4 * u, fill: rgb("#e00000"), stroke: none)
  // 提交 5
  draw.line(P(218, 630), P(218, 514), stroke: (paint: rgb("#ffbf00"), thickness: 1.6pt))
  draw.circle(P(218, 602.5), radius: 4 * u, fill: rgb("#e00000"), stroke: none)
  // 提交 6
  draw.line(P(236, 630), P(236, 144), stroke: (paint: rgb("#ffef00"), thickness: 1.6pt))
  draw.circle(P(236, 610.5), radius: 4 * u, fill: rgb("#e00000"), stroke: none)
  // 提交 7
  draw.line(P(254, 630), P(254, 307), stroke: (paint: rgb("#dfff00"), thickness: 1.6pt))
  draw.circle(P(254, 610.5), radius: 4 * u, fill: rgb("#e00000"), stroke: none)
  // 提交 8
  draw.line(P(272, 630), P(272, 327), stroke: (paint: rgb("#afff00"), thickness: 1.6pt))
  draw.circle(P(272, 612.5), radius: 4 * u, fill: rgb("#e00000"), stroke: none)
  // 提交 9
  draw.line(P(290, 630), P(290, 128), stroke: (paint: rgb("#7fff00"), thickness: 1.6pt))
  draw.circle(P(290, 612.5), radius: 4 * u, fill: rgb("#e00000"), stroke: none)
  // 提交 10
  draw.line(P(308, 630), P(308, 148), stroke: (paint: rgb("#4fff00"), thickness: 1.6pt))
  draw.circle(P(308, 606.5), radius: 4 * u, fill: rgb("#e00000"), stroke: none)
  // 提交 11
  draw.line(P(326, 630), P(326, 493), stroke: (paint: rgb("#1fff00"), thickness: 1.6pt))
  draw.circle(P(326, 603.5), radius: 4 * u, fill: rgb("#e00000"), stroke: none)
  // 提交 12
  draw.line(P(344, 630), P(344, 57), stroke: (paint: rgb("#00ff0f"), thickness: 1.6pt))
  draw.circle(P(344, 575.5), radius: 4 * u, fill: rgb("#e00000"), stroke: none)
  // 提交 13
  draw.line(P(362, 630), P(362, 181), stroke: (paint: rgb("#00ff3f"), thickness: 1.6pt))
  draw.circle(P(362, 612.5), radius: 4 * u, fill: rgb("#e00000"), stroke: none)
  // 提交 14
  draw.line(P(380, 630), P(380, 371), stroke: (paint: rgb("#00ff6f"), thickness: 1.6pt))
  draw.circle(P(380, 609.5), radius: 4 * u, fill: rgb("#e00000"), stroke: none)
  // 提交 15
  draw.line(P(398, 630), P(398, 514), stroke: (paint: rgb("#00ff9f"), thickness: 1.6pt))
  draw.circle(P(398, 611.5), radius: 4 * u, fill: rgb("#e00000"), stroke: none)
  // 提交 16
  draw.line(P(416, 630), P(416, 501), stroke: (paint: rgb("#00ffcf"), thickness: 1.6pt))
  draw.circle(P(416, 612.5), radius: 4 * u, fill: rgb("#e00000"), stroke: none)
  // 提交 17
  draw.line(P(434, 630), P(434, 485), stroke: (paint: rgb("#00ffff"), thickness: 1.6pt))
  draw.circle(P(434, 606.5), radius: 4 * u, fill: rgb("#e00000"), stroke: none)
  // 提交 18
  draw.line(P(452, 630), P(452, 509), stroke: (paint: rgb("#00cfff"), thickness: 1.6pt))
  draw.circle(P(452, 604.5), radius: 4 * u, fill: rgb("#e00000"), stroke: none)
  // 提交 19
  draw.line(P(469, 630), P(469, 62), stroke: (paint: rgb("#009fff"), thickness: 1.6pt))
  draw.circle(P(469, 609.5), radius: 4 * u, fill: rgb("#e00000"), stroke: none)
  // 提交 20
  draw.line(P(488, 630), P(488, 156), stroke: (paint: rgb("#006fff"), thickness: 1.6pt))
  draw.circle(P(488, 574.5), radius: 4 * u, fill: rgb("#e00000"), stroke: none)
  // 提交 21
  draw.line(P(506, 630), P(506, 38), stroke: (paint: rgb("#003fff"), thickness: 1.6pt))
  draw.circle(P(506, 606.5), radius: 4 * u, fill: rgb("#e00000"), stroke: none)
  // 提交 22
  draw.line(P(523, 630), P(523, 197), stroke: (paint: rgb("#000fff"), thickness: 1.6pt))
  draw.circle(P(523, 603.5), radius: 4 * u, fill: rgb("#e00000"), stroke: none)
  // 提交 23
  draw.line(P(541, 630), P(541, 262), stroke: (paint: rgb("#1f00ff"), thickness: 1.6pt))
  draw.circle(P(541, 598.5), radius: 4 * u, fill: rgb("#e00000"), stroke: none)
  // 提交 24
  draw.line(P(560, 630), P(560, 331), stroke: (paint: rgb("#4f00ff"), thickness: 1.6pt))
  draw.circle(P(560, 617.5), radius: 4 * u, fill: rgb("#e00000"), stroke: none)
  // 提交 25
  draw.line(P(578, 630), P(578, 257), stroke: (paint: rgb("#7f00ff"), thickness: 1.6pt))
  draw.circle(P(578, 578.5), radius: 4 * u, fill: rgb("#e00000"), stroke: none)
  // 提交 26
  draw.line(P(595, 630), P(595, 496), stroke: (paint: rgb("#af00ff"), thickness: 1.6pt))
  draw.circle(P(595, 603.5), radius: 4 * u, fill: rgb("#e00000"), stroke: none)
  // 提交 27
  draw.line(P(614, 630), P(614, 148), stroke: (paint: rgb("#df00ff"), thickness: 1.6pt))
  draw.circle(P(614, 619.5), radius: 4 * u, fill: rgb("#e00000"), stroke: none)
  // 提交 28
  draw.line(P(631, 630), P(631, 154), stroke: (paint: rgb("#ff00ef"), thickness: 1.6pt))
  draw.circle(P(631, 612.5), radius: 4 * u, fill: rgb("#e00000"), stroke: none)
  // 提交 29
  draw.line(P(649, 630), P(649, 261), stroke: (paint: rgb("#ff00bf"), thickness: 1.6pt))
  draw.circle(P(649, 611.5), radius: 4 * u, fill: rgb("#e00000"), stroke: none)
  // 提交 30
  draw.line(P(667, 630), P(667, 161), stroke: (paint: rgb("#ff008f"), thickness: 1.6pt))
  draw.circle(P(667, 612.5), radius: 4 * u, fill: rgb("#e00000"), stroke: none)
  // 提交 31
  draw.line(P(685, 630), P(685, 271), stroke: (paint: rgb("#ff005f"), thickness: 1.6pt))
  draw.circle(P(685, 608.5), radius: 4 * u, fill: rgb("#e00000"), stroke: none)
  // 提交 32
  draw.line(P(703, 630), P(703, 326), stroke: (paint: rgb("#ff002f"), thickness: 1.6pt))
  draw.circle(P(703, 615.2), radius: 4 * u, fill: rgb("#e00000"), stroke: none)
})
