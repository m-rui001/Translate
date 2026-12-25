// =====================================================================
// 图 7.3 —— 1500 年城市化率与 1995 年人均 GDP（对数）
// 原图：pipeline_typst/macro/figures/fig7_3.png（1334×777 px）
// 纯文字散点：每个三字代码按原图像素位置标注；红色回归线按原图端点绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 777 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb(34, 31, 31)
#let c-red = rgb(229, 30, 37)

// 全部国家代码标签：(x, y, 文本)
#let labels = (
  (141, 30, "USA"), (141, 68, "CAN"), (141, 86, "AUS"), (294, 43, "SGP"), (294, 63, "HKG"),
  (294, 111, "NZL"), (141, 177, "CHL"), (141, 205, "ARG"), (141, 224, "VEN"), (141, 243, "URY"),
  (141, 289, "BRA"), (141, 385, "PRY"), (141, 438, "GUY"),
  (887, 252, "MEX"), (508, 258, "MYS"), (604, 262, "PAN"), (541, 278, "COL"), (604, 281, "CRI"),
  (674, 329, "ECU"), (758, 332, "TUN"), (604, 345, "BLZ"), (843, 348, "DZA"), (668, 349, "PER"),
  (294, 353, "DOM"), (604, 366, "GTM"), (293, 382, "JAM"), (294, 402, "PHL"), (507, 403, "IDN"),
  (1035, 409, "MAR"), (874, 424, "EGY"), (604, 425, "SLV"), (675, 429, "BOL"), (571, 457, "LKA"),
  (604, 477, "HND"), (604, 496, "NIC"), (570, 516, "PAK"), (571, 536, "IND"), (507, 541, "VNM"),
  (293, 564, "HTI"), (508, 574, "LAO"), (571, 611, "BGD"),
)

#context canvas({
  draw.rect(P(0, 0), P(1334, 777), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(112.5, 20), P(112.5, 641), stroke: 0.8pt + c-ink)
  draw.line(P(112.5, 641), P(1165, 641), stroke: 0.8pt + c-ink)

  // x 轴刻度（0、5、10、15、20）
  for (x, lab) in ((138, [0]), (388, [5]), (638, [10]), (889, [15]), (1139, [20])) {
    draw.line(P(x, 641), P(x, 650), stroke: 0.7pt + c-ink)
    draw.content(P(x, 665), text(size: 7.5pt)[#lab], anchor: "center")
  }
  // y 轴刻度（10、9、8、7）
  for (y, lab) in ((77, [10]), (251, [9]), (425, [8]), (598, [7])) {
    draw.line(P(104, y), P(112.5, y), stroke: 0.7pt + c-ink)
    draw.content(P(100, y), text(size: 7.5pt)[#lab], anchor: "east")
  }
  draw.content(P(636, 693), text(size: 9pt, weight: "bold")[1500 年城市化率], anchor: "center")
  draw.content(P(65, 296), rotate(-90deg, reflow: true, text(size: 9pt, weight: "bold")[人均 GDP 对数（购买力平价，1995 年）]), anchor: "center")

  // 红色回归线
  draw.line(P(138, 258.5), P(1029, 500), stroke: 0.9pt + c-red)

  // 三字代码标签
  for (x, y, s) in labels {
    draw.content(P(x, y), text(size: 7.5pt)[#s], anchor: "center")
  }
})
