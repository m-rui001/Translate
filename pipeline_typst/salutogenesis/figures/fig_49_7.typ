// =====================================================================
// 图 49.7 —— 2014/2015/2018 年三个地区的福祉改善比例（CeTZ 手工重绘）
// 原图：pipeline_typst/salutogenesis/figures/fig_49_7.png（1500×654 px）
//
// 三组柱（2014、2015、2018），每组三根柱：
// Lac-Mégantic（橙）、Elsewhere in Granit（蓝）、Elsewhere in Estrie（灰）。
// 纵轴 0–16%（步长 2%），柱顶标注百分比。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.0
#let pw = 1500
#let ph = 654
#let u = W / pw
#set page(width: W * 1cm, height: ph * u * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

#let c-orange = rgb("#EE7E32")
#let c-blue = rgb("#4B70B7")
#let c-gray = rgb("#C0C0C0")
#let c-ink = rgb("#262626")
#let c-axis = rgb("#D0D0D0")

// 基线 y=603，纵轴 0–16% 对应 0–588 px（36.75 px/%）
#let Y(v) = 603 - v * 36.75

#canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)

  // ---- 坐标轴与刻度 ----
  draw.line(P(85, 603), P(1068, 603), stroke: stroke(paint: c-axis, thickness: 1.2pt))
  for i in range(9) {
    let v = i * 2
    let y = Y(v)
    draw.line(P(78, y), P(88, y), stroke: stroke(paint: c-axis, thickness: 1.2pt))
    draw.content(P(72, y), text(size: 10.5pt, fill: c-ink)[#(str(v) + "%")], anchor: "east")
  }

  // ---- 柱数据：x0, x1, 数值, 颜色 ----
  let bars = (
    (135, 199, "10.1%", 10.1, c-orange), (216, 281, "7.0%", 7.0, c-blue), (297, 361, "6.4%", 6.4, c-gray),
    (461, 525, "14.1%", 14.1, c-orange), (542, 607, "8.2%", 8.2, c-blue), (622, 687, "7.2%", 7.2, c-gray),
    (787, 851, "11.3%", 11.3, c-orange), (868, 934, "8.4%", 8.4, c-blue), (954, 1019, "9.0%", 9.0, c-gray),
  )
  for (x0, x1, vs, v, col) in bars {
    let y = Y(v)
    draw.rect(P(x0, y), P(x1, 603), fill: col, stroke: none)
    draw.content(
      P((x0 + x1) / 2, y - 14),
      text(font: ("Calibri", "Arial"), size: 10.5pt, weight: "bold", fill: c-ink)[#vs],
      anchor: "center",
    )
  }

  // ---- 横轴年份 ----
  draw.content(P(248, 633), text(size: 11pt, fill: c-ink)[2014], anchor: "center")
  draw.content(P(574, 633), text(size: 11pt, fill: c-ink)[2015], anchor: "center")
  draw.content(P(902, 633), text(size: 11pt, fill: c-ink)[2018], anchor: "center")

  // ---- 右侧图例 ----
  let lx = 1180
  let legend = (
    (c-orange, [梅甘提克湖]),
    (c-blue, [花岗岩的其他地方]),
    (c-gray, [埃斯特里的其他地方]),
  )
  for (i, item) in legend.enumerate() {
    let (col, body) = item
    let y = 265 + i * 67
    draw.rect(P(lx, y - 10), P(lx + 22, y + 12), fill: col, stroke: none)
    draw.content(P(lx + 32, y), text(size: 9.6pt, fill: c-ink, body), anchor: "west")
  }
})
