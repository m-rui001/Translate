// =====================================================================
// 图 49.2 —— 不同暴露水平下报告日常问题困扰的比例（CeTZ 手工重绘）
// 原图：pipeline_typst/salutogenesis/figures/fig_49_2.png（1004×604 px）
//
// 分组柱状图：两组问题（至少一个问题 / 不喝自来水），
// 每组三根柱：High exposure（蓝）/ Moderate exposure（橙）/ Low exposure（灰）。
// 纵轴 0–40%（步长 5%），柱顶标注百分比。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.0
#let pw = 1004
#let ph = 604
#let u = W / pw
#set page(width: W * 1cm, height: ph * u * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

#let c-blue = rgb("#4B70B7")
#let c-orange = rgb("#EE7E32")
#let c-gray = rgb("#C0C0C0")
#let c-ink = rgb("#262626")
#let c-axis = rgb("#BFBFBF")

// 基线 y=528，纵轴 0–40% 对应 0–514 px（12.85 px/%）
#let Y(v) = 528 - v * 12.85

#canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)

  // ---- 坐标轴 ----
  draw.line(P(68, 14), P(68, 528), P(700, 528), stroke: stroke(paint: c-axis, thickness: 1.2pt))
  for i in range(9) {
    let v = i * 5
    let y = Y(v)
    draw.line(P(68, y), P(78, y), stroke: stroke(paint: c-axis, thickness: 1.2pt))
    draw.content(P(58, y), text(size: 11pt, fill: c-ink)[#(str(v) + "%")], anchor: "east")
  }
  // 两组之间的横轴小刻度
  draw.line(P(378, 528), P(378, 538), stroke: stroke(paint: c-axis, thickness: 1.2pt))

  // ---- 柱：x0, x1, 数值, 颜色 ----
  let bars = (
    (126, 195, "37.0%", 37.0, c-blue),
    (196, 264, "25.8%", 25.8, c-orange),
    (265, 333, "12.9%", 12.9, c-gray),
    (438, 508, "22.2%", 22.2, c-blue),
    (508, 577, "11.6%", 11.6, c-orange),
    (578, 646, "10.1%", 10.1, c-gray),
  )
  for (x0, x1, vs, v, col) in bars {
    let y = Y(v)
    draw.rect(P(x0, y), P(x1, 528), fill: col, stroke: none)
    draw.content(
      P((x0 + x1) / 2, y - 15),
      text(font: ("Calibri", "Arial"), size: 11pt, weight: "bold", fill: c-ink)[#vs],
      anchor: "center",
    )
  }

  // ---- 横轴分组标签 ----
  draw.content(
    P(230, 560),
    text(size: 10.5pt, fill: c-ink)[至少有一个问题], anchor: "center",
  )
  draw.content(
    P(230, 584),
    text(size: 10.5pt, fill: c-ink)[（空气污染、噪音、气味）], anchor: "center",
  )
  draw.content(
    P(542, 560),
    text(size: 10.5pt, fill: c-ink)[不饮用自来水], anchor: "center",
  )
  draw.content(
    P(542, 584),
    text(size: 10.5pt, fill: c-ink)[渡槽网络], anchor: "center",
  )

  // ---- 右侧图例 ----
  let lx = 754
  let legend = (
    (c-blue, [高曝光度]),
    (c-orange, [适度曝光]),
    (c-gray, [低曝光]),
  )
  for (i, item) in legend.enumerate() {
    let (col, body) = item
    let y = 260 + i * 56
    draw.rect(P(lx, y - 8), P(lx + 26, y + 18), fill: col, stroke: none)
    draw.content(P(lx + 40, y + 5), text(size: 9.5pt, fill: c-ink, body), anchor: "west")
  }
})
