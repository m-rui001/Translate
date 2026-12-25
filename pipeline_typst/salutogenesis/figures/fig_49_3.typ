// =====================================================================
// 图 49.3 —— 2014/2015 年不同暴露水平下报告日常问题困扰的比例（CeTZ 手工重绘）
// 原图：pipeline_typst/salutogenesis/figures/fig_49_3.png（1004×567 px）
//
// 两组年份（2014、2015），每组三根柱（High/Moderate/Low exposure），
// 纵轴 0–18%（步长 2%），柱顶标注百分比。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.0
#let pw = 1004
#let ph = 567
#let u = W / pw
#set page(width: W * 1cm, height: ph * u * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

#let c-blue = rgb("#4B70B7")
#let c-orange = rgb("#EE7E32")
#let c-gray = rgb("#C0C0C0")
#let c-ink = rgb("#262626")
#let c-axis = rgb("#BFBFBF")

// 基线 y=510，纵轴 0–18% 对应 0–493 px（27.39 px/%）
#let Y(v) = 510 - v * 27.39

#canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)

  // ---- 坐标轴 ----
  draw.line(P(68, 12), P(68, 510), P(760, 510), stroke: stroke(paint: c-axis, thickness: 1.2pt))
  for i in range(10) {
    let v = i * 2
    let y = Y(v)
    draw.line(P(68, y), P(78, y), stroke: stroke(paint: c-axis, thickness: 1.2pt))
    draw.content(P(58, y), text(size: 11pt, fill: c-ink)[#(str(v) + "%")], anchor: "east")
  }
  draw.line(P(397, 510), P(397, 520), stroke: stroke(paint: c-axis, thickness: 1.2pt))

  // ---- 2014 组 ----
  let bars2014 = (
    (131, 196, 12.0, c-blue),
    (197, 261, 8.3, c-orange),
    (262, 326, 3.9, c-gray),
  )
  for (x0, x1, v, col) in bars2014 {
    let y = Y(v)
    draw.rect(P(x0, y), P(x1, 510), fill: col, stroke: none)
    draw.content(
      P((x0 + x1) / 2, y - 14),
      text(font: ("Calibri", "Arial"), size: 11pt, weight: "bold", fill: c-ink)[#(str(v) + "%")],
      anchor: "center",
    )
  }
  // ---- 2015 组 ----
  let bars2015 = (
    (424, 490, 15.5, c-blue),
    (490, 554, 10.1, c-orange),
    (555, 619, 5.3, c-gray),
  )
  for (x0, x1, v, col) in bars2015 {
    let y = Y(v)
    draw.rect(P(x0, y), P(x1, 510), fill: col, stroke: none)
    draw.content(
      P((x0 + x1) / 2, y - 14),
      text(font: ("Calibri", "Arial"), size: 11pt, weight: "bold", fill: c-ink)[#(str(v) + "%")],
      anchor: "center",
    )
  }

  // ---- 横轴年份标签 ----
  draw.content(P(229, 543), text(size: 11pt, fill: c-ink)[2014], anchor: "center")
  draw.content(P(522, 543), text(size: 11pt, fill: c-ink)[2015], anchor: "center")

  // ---- 右侧图例 ----
  let lx = 754
  let legend = (
    (c-blue, [高曝光度]),
    (c-orange, [适度曝光]),
    (c-gray, [低曝光]),
  )
  for (i, item) in legend.enumerate() {
    let (col, body) = item
    let y = 240 + i * 56
    draw.rect(P(lx, y - 8), P(lx + 26, y + 18), fill: col, stroke: none)
    draw.content(P(lx + 40, y + 5), text(size: 9.5pt, fill: c-ink, body), anchor: "west")
  }
})
