// 图 3.46 历史有偏数据集的可视化（空心/实心圆表示种族，红/蓝边表示标签）
#set page(width: 14cm, height: 8.08cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 1039
#let Hpx = 599
#let u = 14cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)
  let cRed = rgb("#d62728")
  let cBlue = rgb("#1f4fa8")

  // 坐标轴
  arr(430, 505, 430, 20, color: lgray, thick: 0.9pt, dash: "dashed")
  lbl(445, 22, [$x_2$], size: 18pt, anchor: "west")
  arr(100, 345, 825, 345, color: lgray, thick: 0.9pt, dash: "dashed")
  lbl(835, 347, [$x_1$], size: 18pt, anchor: "west")

  // 图例：种族（黑/白）
  circ(40, 115, 14, fill: ink, stroke-color: ink, thick: 2.0pt)
  lbl(65, 115, [黑人], size: 14pt, anchor: "west")
  circ(190, 115, 14, fill: white, stroke-color: ink, thick: 2.0pt)
  lbl(215, 115, [白人], size: 14pt, anchor: "west")

  // 红边点（再犯 y=1）
  let redpts = (
    (522, 125, true), (588, 133, true), (696, 178, true), (587, 184, true), (743, 183, true),
    (511, 206, true), (606, 222, true), (561, 223, true), (699, 223, true), (649, 245, true),
    (716, 252, true), (507, 254, true), (598, 259, true), (646, 295, true), (566, 301, true),
    (494, 312, true), (749, 317, true), (615, 345, true),
  )
  for (cx, cy, filled) in redpts {
    circ(cx, cy, 15, fill: if filled { ink } else { white }, stroke-color: cRed, thick: 2.6pt)
  }
  // 蓝边点（不再犯 y=0）
  let bluepts = (
    (351, 301, true), (246, 317, false), (312, 330, false), (433, 332, false), (350, 357, true),
    (468, 378, true), (263, 379, true), (311, 378, false), (388, 387, true), (192, 429, true),
    (373, 440, false), (231, 448, true), (286, 457, true), (456, 473, false), (200, 477, false),
    (370, 490, true), (290, 496, true), (473, 512, true), (152, 517, false), (166, 518, false),
    (340, 539, false), (284, 556, true),
  )
  for (cx, cy, filled) in bluepts {
    circ(cx, cy, 15, fill: if filled { ink } else { white }, stroke-color: cBlue, thick: 2.6pt)
  }

  // 标签图例
  lbl(780, 290, [再犯 $y = 1$], size: 14pt, fill: cRed, anchor: "west")
  lbl(0, 578, [不再犯 $y = 0$], size: 14pt, fill: cBlue, anchor: "west")
})
