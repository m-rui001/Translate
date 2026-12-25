// =====================================================================
// 图 4.3 —— 各类生态过程与扰动的时间尺度（TIME SCALE OF RESPONSE）
// 原图：figures/fig_4_3.png（1514×877 px）
// 横轴为对数时间轴：1 SECOND、1 DAY、1 YEAR、10 YEARS、100 YEARS、
//   1,000 YEARS、≥10,000 YEARS；纵轴 10 行（地质过程、冰川作用、成土
//   过程、气候、植物群落组成、人类干扰、火灾、微生物群落组成、极端
//   天气事件、物理/化学/生物反应），每行虚线表示其响应时间范围与说明。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1514
#let H = 877
#let u = 16.0 / W
#set page(width: 16.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#1a1a1a")
#let gridc = rgb("#9a9a9a")
#let txt(x, y, body, size: 8.5pt, anchor: "west", fill: ink, weight: "regular", angle: 0deg) = {
  let c = text(font: ("Arial", "Noto Sans SC"), size: size, fill: fill, weight: weight, body)
  if angle != 0deg { c = rotate(angle, origin: center, reflow: true, c) }
  draw.content(P(x, y), anchor: anchor, c)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 对数时间轴十年刻度（1 秒 → 10,000 年）
  let decades = (506, 668, 833, 994, 1155, 1316, 1477)
  let ticks = ("1 秒", "1 天", "1 年", "10 年", "100 年", "1,000 年", "≥10,000 年")
  for (i, xx) in decades.enumerate() {
    draw.line(P(xx, 46), P(xx, 698), stroke: (paint: gridc, thickness: 0.5pt))
  }

  // 绘图框
  draw.rect(P(480, 43), P(1503, 700), stroke: (paint: ink, thickness: 2.2pt))

  // 每行：名称（右对齐至 x=472）、虚线范围与说明文字
  // (y, 颜色, 虚线起止 x, bar 文本, 文本左端/右端, 右对齐?)
  let rows = (
    (86, rgb("#222222"), 1400, 1499, [板块构造、侵蚀、火山作用], 1495, true),
    (150, rgb("#222222"), 1399, 1492, [冰进与冰退], 1495, true),
    (217, rgb("#6b5a24"), 992, 1499, [灰化、钙化、盐化、潜育化], 1495, true),
    (283, rgb("#2f5a2f"), 1035, 1485, [长期（>30 年）温度、降水与季节性], 1035, false),
    (345, rgb("#3f4f6f"), 814, 1313, [个别物种或物种群落的 Δ], 814, false),
    (410, rgb("#4a7a2a"), 567, 1408, [森林采伐、放牧、农业、城市化、污染], 567, false),
    (471, rgb("#7a2a2a"), 566, 1173, [野火与计划烧除], 566, false),
    (532, rgb("#222222"), 566, 870, [个别物种或物种群落的 Δ], 566, false),
    (598, rgb("#1a5a5a"), 508, 780, [风、雨、冰雹、冰冻、热浪、干旱], 508, false),
    (657, rgb("#8a3a3a"), 492, 763, [阳离子交换、氧化还原、硝化、矿化、分解], 492, false),
  )
  let names = (
    [地质过程], [冰川作用], [成土过程], [气候], [植物群落组成],
    [人类干扰], [火灾], [微生物群落组成], [极端天气事件],
    [物理、化学、生物反应],
  )
  for (i, (y, col, xa, xb, lab, qx, right)) in rows.enumerate() {
    let name = names.at(i)
    txt(472, y - 12, name, size: 9pt, anchor: "east", fill: if col == rgb("#222222") { rgb("#444444") } else { col })
    // 虚线
    draw.line(P(xa, y), P(xb, y), stroke: (paint: col, thickness: 2.2pt, dash: (7pt, 3.2pt)))
    // 说明文字（在虚线上方）
    if right {
      txt(qx, y - 18, lab, size: 8pt, anchor: "east", fill: col)
    } else {
      txt(qx, y - 18, lab, size: 8pt, anchor: "west", fill: col)
    }
  }

  // 横轴刻度标签（竖直旋转，自上而下读）
  for (i, xx) in decades.enumerate() {
    draw.line(P(xx, 700), P(xx, 708), stroke: (paint: ink, thickness: 1.6pt))
    txt(xx, 712, ticks.at(i), size: 8.5pt, fill: rgb("#3a3a3a"), angle: -90deg)
  }
  // 横轴标题
  txt(960, 835, [响应时间尺度], size: 10.5pt, anchor: "center", fill: ink, weight: "bold")
  draw.line(P(1215, 830), P(1265, 830), stroke: (paint: ink, thickness: 2.2pt), mark: (end: "stealth", scale: 0.9, fill: ink))
})
