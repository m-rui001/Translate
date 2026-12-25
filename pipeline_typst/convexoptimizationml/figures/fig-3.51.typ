// 图 3.51 历史有偏数据集的可视化（与图 3.46 同数据集）
#set page(width: 14.4cm, height: 8.28cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 1116
#let Hpx = 641
#let u = 14.4cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)
  let cRed = rgb("#d62728")
  let cBlue = rgb("#1f4fa8")

  // 坐标轴
  arr(490, 560, 490, 15, color: lgray, thick: 0.9pt, dash: "dashed")
  lbl(505, 18, [$x_2$], size: 18pt, anchor: "west")
  arr(105, 377, 905, 377, color: lgray, thick: 0.9pt, dash: "dashed")
  lbl(915, 379, [$x_1$], size: 18pt, anchor: "west")

  // 图例
  circ(45, 125, 15, fill: ink, stroke-color: ink, thick: 2.0pt)
  lbl(72, 125, [黑人], size: 14pt, anchor: "west")
  circ(205, 125, 15, fill: white, stroke-color: ink, thick: 2.0pt)
  lbl(232, 125, [白人], size: 14pt, anchor: "west")

  // 红边点（再犯）
  let redpts = (
    (560, 132, true), (630, 141, true), (747, 189, true), (798, 194, true), (630, 196, true),
    (548, 219, true), (650, 236, true), (602, 238, true), (750, 238, true), (696, 262, true),
    (768, 268, true), (543, 271, true), (642, 277, true), (694, 315, true), (833, 314, false),
    (607, 322, true), (529, 334, true), (805, 339, true), (660, 368, true),
  )
  for (cx, cy, filled) in redpts {
    circ(cx, cy, 15, fill: if filled { ink } else { white }, stroke-color: cRed, thick: 2.6pt)
  }
  // 蓝边点（不再犯）
  let bluepts = (
    (375, 322, true), (262, 341, false), (333, 351, false), (464, 354, false), (374, 382, true),
    (501, 404, true), (281, 406, true), (333, 405, false), (415, 414, true), (383, 422, false),
    (250, 429, false), (353, 446, false), (305, 448, false), (452, 448, false), (204, 459, true),
    (503, 470, false), (399, 471, false), (246, 480, true), (344, 486, false), (305, 489, true),
    (484, 507, false), (212, 511, false), (438, 523, false), (396, 525, true), (310, 532, true),
    (232, 543, false), (507, 549, true), (162, 556, false), (177, 556, false), (363, 578, false),
    (448, 580, false), (304, 596, true),
  )
  for (cx, cy, filled) in bluepts {
    circ(cx, cy, 15, fill: if filled { ink } else { white }, stroke-color: cBlue, thick: 2.6pt)
  }

  lbl(920, 310, [再犯 $y = 1$], size: 14pt, fill: cRed, anchor: "east")
  lbl(0, 620, [不再犯 $y = 0$], size: 14pt, fill: cBlue, anchor: "west")
})
