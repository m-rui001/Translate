// 图 5.14：磷酸燃料电池的极化数据（O₂ 与 Air，105 wt% H₃PO₄，0.63 mg Pt cm⁻²）。
// 半对数坐标 V_cell–j 上，每十倍电流密度对应的 Tafel 斜率从 b 逐步加倍到 2b、4b。
// 原图 1014 × 716 px
#set page(width: 12cm, height: 12 * 716 / 1014 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 15pt, lang: "zh", region: "cn")
#set math.equation(numbering: none)
#show math.equation: set text(font: "Times New Roman")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1014
#let H = 716
#let CW = 12
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-blue = rgb("#4472c3")
#let c-orange = rgb("#ed7c31")

// 对数横轴：j (mA/cm²) → 像素 x；j ∈ [0.1, 1000]
#let X(j) = 217 + 177.5 * (calc.log(j, base: 10) + 1)
// 线性纵轴：V (V) → 像素 y
#let Y(v) = 567 - 471 * v

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 坐标框 ============
  draw.rect(P(216, 58), P(928.5, 567), fill: none, stroke: 1.3pt + c-ink)

  // 纵轴刻度（每 0.1 次刻度，每 0.2 主刻度，向内）
  for k in range(0, 11) {
    let y = 567 - 471 * k * 0.1
    let len = if calc.rem(k, 2) == 0 { 14 } else { 7 }
    draw.line(P(216, y), P(216 + len, y), stroke: 1.0pt + c-ink)
  }
  // 横轴对数刻度：主刻度 0.1/1/10/100/1000，次刻度 2..9
  for e in range(0, 4) {
    for m in range(1, 10) {
      let j = m * calc.pow(10, e - 1)
      if j > 1000 { break }
      let x = X(j)
      let len = if m == 1 { 16 } else { 8 }
      draw.line(P(x, 567), P(x, 567 - len), stroke: 1.0pt + c-ink)
    }
  }
  // 刻度数字
  for (j, s) in ((0.1, "0.1"), (1, "1"), (10, "10"), (100, "100"), (1000, "1000")) {
    draw.content(P(X(j), 618), text(size: 15pt)[#s], anchor: "center")
  }
  for (v, s) in ((1.0, "1"), (0.8, "0.8"), (0.6, "0.6"), (0.4, "0.4"), (0.2, "0.2"), (0.0, "0")) {
    draw.content(P(170, Y(v)), text(size: 15pt)[#s], anchor: "east")
  }
  // 轴标题
  draw.content(P(58, 238), rotate(-90deg, reflow: true, text(size: 18pt)[$V_"cell"$ [V]]), anchor: "center")
  draw.content(P(560, 664), text(size: 18pt)[$j$ [mA/cm#super[2]]], anchor: "center")

  // ============ 三段 Tafel 斜率辅助线（b → 2b → 4b） ============
  draw.line(P(301, 112), P(690, 235), stroke: 1.3pt + c-ink)
  draw.line(P(665, 200), P(835, 290), stroke: 1.3pt + c-ink)
  draw.line(P(815, 270), P(890, 330), stroke: 1.3pt + c-ink)
  draw.content(P(560, 135), text(size: 18pt)[$b$], anchor: "center")
  draw.content(P(790, 185), text(size: 18pt)[$2b$], anchor: "center")
  draw.content(P(895, 310), text(size: 18pt)[$4b$], anchor: "center")

  // ============ 数据：O₂（蓝色圆点）与 Air（橙色方块） ============
  let o2 = ((301, 115), (342, 122), (377, 129), (405, 133), (434, 140), (474, 152),
    (492, 159), (531, 170), (559, 177), (586, 189), (628, 198), (656, 209),
    (681, 219), (709, 223), (727, 235), (748, 246), (768, 256), (787, 267),
    (814, 288), (831, 308), (849, 336), (863, 357), (874, 378))
  for (x, y) in o2 {
    draw.circle(P(x, y), radius: 9 * u, fill: c-blue, stroke: none)
  }
  let air = ((323, 148), (348, 153), (367, 160), (424, 174), (447, 181), (496, 197),
    (532, 206), (576, 220), (620, 231), (661, 240), (687, 250), (734, 270),
    (768, 292), (790, 312), (813, 332), (825, 356), (839, 381), (850, 404),
    (864, 427), (875, 452))
  for (x, y) in air {
    draw.rect(P(x - 9, y - 9), P(x + 9, y + 9), fill: c-orange, stroke: none)
  }

  // ============ 图例 ============
  draw.circle(P(368, 418), radius: 9 * u, fill: c-blue, stroke: none)
  draw.content(P(408, 412), text(size: 18pt)[O#sub[2]], anchor: "west")
  draw.rect(P(367 - 9, 462 - 9), P(367 + 9, 462 + 9), fill: c-orange, stroke: none)
  draw.content(P(408, 456), text(size: 18pt)[空气], anchor: "west")
})
