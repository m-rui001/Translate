// =====================================================================
// 图 28.7 —— 清洁炊事技术推广路线图（2018–2030）
// 原图：fig_28_28_7.png（883×256 px）
// 橙色箭头时间轴：Clean cooking 左侧竖条；PAYG smart LPG valves；
// PAYG Electric cooking；右侧竖排 Universal energy access。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 883
#let H0 = 256
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

#let txt(x, y, s, size: 9pt, fill: luma(30), anchor: "center", weight: "regular") = {
  draw.content(P(x, y), text(size: size, fill: fill, weight: weight)[#s], anchor: anchor)
}
#let vtxt(x, y, s, size: 9pt, fill: luma(30)) = {
  draw.content(P(x, y), rotate(-90deg, reflow: true, text(size: size, fill: fill)[#s]), anchor: "center")
}

#let c-orange = rgb("#D67A3E")
#let c-axis = rgb("#8C8C8C")

// 时间轴：2018 在 x=55，2030 在 x=830，等比例
#let xof(yr) = 55 + (yr - 2018) * (830 - 55) / 12

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 橙色大箭头（从 x=16 到 x=835，尖端朝右）
  let bx0 = 16
  let bx1 = 838
  let tip = 875
  let by0 = 55
  let by1 = 163
  let ym = (by0 + by1) / 2
  draw.line(
    P(bx0, by0), P(bx1, by0), P(tip, ym), P(bx1, by1), P(bx0, by1),
    close: true, fill: c-orange, stroke: none,
  )

  // 左侧竖条：Clean cooking
  draw.line(P(55, by0), P(55, by1), stroke: (paint: white, thickness: 1pt))
  vtxt(40, ym, "清洁炊事", size: 7.5pt, fill: white)

  // 箭头内部文字
  txt(185, 100, "按需付费智能LPG阀门", size: 8.5pt, fill: white, weight: "bold")
  txt(620, 100, "按需付费电炊事", size: 8.5pt, fill: white, weight: "bold")

  // 右侧竖排文字
  vtxt(890, 105, "普遍能源可及", size: 9pt, fill: luma(110))

  // 底部时间轴线与箭头
  draw.line(P(16, 198), P(855, 198), stroke: (paint: c-axis, thickness: 2.2pt))
  draw.line(P(846, 190), P(866, 198), P(846, 206), close: true, fill: c-axis, stroke: none)

  // 年份刻度
  for (i, yr) in (2018, 2020, 2022, 2024, 2026, 2028, 2030).enumerate() {
    let x = xof(yr)
    txt(x, 222, str(yr), size: 9pt, fill: luma(110))
  }
})
