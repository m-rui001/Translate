// =====================================================================
// 图 5.80 —— 连续运行过程中循环流流率与温度随操作时间的变化（两面板台阶曲线）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_80.png（902×796 px）
//
// 上：Recycle Stream F_Rec / g / h 对 Operation Time / h（0~15 h），
//     三条台阶曲线：Oil（黄）、Mix（灰）、Water（蓝）；
// 下：Temperature / °C 对 Operation Time / h，
//     Settler（黑实线）与 Reactor（红虚线）两个温度台阶曲线。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 902
#let H = 796
#let u = 17 / W
#set page(width: 17cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans", "Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

#let c-oil = rgb("#F0B400")
#let c-mix = rgb("#7F7F7F")
#let c-wat = rgb("#00A0E8")
#let c-red = rgb("#E02020")
#let c-ink = rgb("#111111")
#let c-grid = rgb("#D0D0D0")

// 台阶曲线：pts 为 (t, value)，在给定坐标映射下按水平段→竖直段连接
#let steps(tx, ty, pts, col, thick: 1.3pt, dash: none) = {
  let path = ()
  for (i, p) in pts.enumerate() {
    if i > 0 {
      // 先水平走到新的 t（保持前一段的 y），再竖直跳到新值
      let prev = pts.at(i - 1)
      path.push((tx(p.at(0)), ty(prev.at(1))))
    }
    path.push((tx(p.at(0)), ty(p.at(1))))
  }
  draw.line(
    ..path.map(p => P(p.at(0), p.at(1))),
    stroke: (paint: col, thickness: thick, dash: dash),
  )
}

// =====================================================================
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================================================================
  // 上面板：循环流流率 F_Rec
  // 绘图区 x: 115..872 (t: 0..15 h)，y: 20..280 (F: 0..400 g/h)
  // ==================================================================
  let x0 = 115
  let x1 = 872
  let ty0 = 20
  let ty1 = 280
  let tx(t) = x0 + t / 15 * (x1 - x0)
  let tyf(v) = ty1 - v / 400 * (ty1 - ty0)

  // 网格（横向每 100，纵向每 3 h）
  for v in (100, 200, 300) {
    draw.line(P(x0, tyf(v)), P(x1, tyf(v)), stroke: stroke(paint: c-grid, thickness: 0.7pt))
  }
  for t in (3, 6, 9, 12) {
    draw.line(P(tx(t), ty0), P(tx(t), ty1), stroke: stroke(paint: c-grid, thickness: 0.7pt))
  }
  // 边框
  draw.rect(P(x0, ty0), P(x1, ty1), fill: none, stroke: stroke(paint: c-ink, thickness: 1.0pt))
  // 刻度与数字
  for v in (0, 100, 200, 300, 400) {
    draw.line(P(x0, tyf(v)), P(x0 - 8, tyf(v)), stroke: stroke(paint: c-ink, thickness: 1.0pt))
    draw.content(P(x0 - 14, tyf(v)), text(size: 12pt)[#str(v)], anchor: "east")
  }
  for t in (0, 3, 6, 9, 12, 15) {
    draw.line(P(tx(t), ty1), P(tx(t), ty1 + 8), stroke: stroke(paint: c-ink, thickness: 1.0pt))
    draw.content(P(tx(t), ty1 + 12), text(size: 12pt)[#str(t)], anchor: "north")
  }
  // 轴标题（纵轴竖排、含下标 Rec）
  draw.content(
    P(26, (ty0 + ty1) / 2),
    rotate(-90deg, reflow: true, text(size: 12pt)[Recycle Stream #text(style: "italic")[F]#sub("Rec") / g / h]),
    anchor: "center",
  )
  draw.content(P((x0 + x1) / 2, 362), text(size: 12pt)[运行时间/h], anchor: "center")

  // 三条台阶曲线（按原图平台高度与切换时刻）
  // Water（蓝）：1.1 h 起升至 160，2.1 h 起为 190，随后稳定在 ~185
  steps(tx, tyf, (
    (0.0, 0), (1.1, 0), (1.1, 160), (2.1, 160), (2.1, 190), (2.6, 190),
    (2.6, 185), (8.0, 185), (8.0, 186), (12.0, 185), (13.6, 185), (13.6, 188),
    (14.1, 188), (14.1, 184), (15.0, 184),
  ), c-wat)
  // Oil（黄）：1.1 h 起 180，2.1 h 升至 208，之后缓慢下降并稳定在 ~190，13.9 h 降至 165
  steps(tx, tyf, (
    (0.0, 0), (1.1, 0), (1.1, 180), (2.1, 180), (2.1, 208), (2.4, 208),
    (2.4, 200), (3.0, 200), (3.0, 203), (3.4, 203), (3.4, 195), (4.0, 195),
    (4.0, 192), (5.0, 192), (5.0, 188), (6.0, 188), (6.0, 191), (9.0, 191),
    (9.0, 189), (12.0, 189), (12.0, 191), (13.4, 191), (13.4, 195),
    (13.9, 195), (13.9, 165), (15.0, 165),
  ), c-oil)
  // Mix（灰）：1.05 h 先冲高至 ~326 随即回落 260（原图窄脉冲），2.1 h 起 310，3.1 h 起 335，
  // 5 h 后缓慢升至 ~345，14.1 h 降至 335
  steps(tx, tyf, (
    (0.0, 0), (1.05, 0), (1.05, 326), (1.15, 326), (1.15, 260), (2.0, 260), (2.0, 265), (2.1, 265),
    (2.1, 310), (3.0, 310), (3.0, 335), (4.0, 335), (4.0, 338), (5.0, 338),
    (5.0, 342), (7.0, 342), (7.0, 344), (12.0, 344), (12.0, 342),
    (13.4, 342), (13.4, 345), (14.1, 345), (14.1, 336), (15.0, 336),
  ), c-mix)
  // 图例框
  draw.rect(P(268, 224), P(728, 264), fill: white, stroke: stroke(paint: c-ink, thickness: 1.0pt), radius: 8 * u)
  draw.line(P(278, 244), P(345, 244), stroke: stroke(paint: c-oil, thickness: 1.8pt))
  draw.content(P(356, 244), text(size: 12pt)[油相], anchor: "west")
  draw.line(P(419, 244), P(486, 244), stroke: stroke(paint: c-mix, thickness: 1.8pt))
  draw.content(P(497, 244), text(size: 12pt)[混合相], anchor: "west")
  draw.line(P(565, 244), P(632, 244), stroke: stroke(paint: c-wat, thickness: 1.8pt))
  draw.content(P(643, 244), text(size: 12pt)[水], anchor: "west")

  // ==================================================================
  // 下面板：温度
  // 绘图区 x: 115..872 (t: 0..15 h)，y: 433..695 (T: 65..110 °C)
  // ==================================================================
  let by0 = 433
  let by1 = 695
  let tyt(v) = by1 - (v - 65) / (110 - 65) * (by1 - by0)

  // 网格（横向 80、95；纵向 3,6,9,12 h）
  for v in (80, 95) {
    draw.line(P(x0, tyt(v)), P(x1, tyt(v)), stroke: stroke(paint: c-grid, thickness: 0.7pt))
  }
  for t in (3, 6, 9, 12) {
    draw.line(P(tx(t), by0), P(tx(t), by1), stroke: stroke(paint: c-grid, thickness: 0.7pt))
  }
  // 边框
  draw.rect(P(x0, by0), P(x1, by1), fill: none, stroke: stroke(paint: c-ink, thickness: 1.0pt))
  // 刻度与数字
  for v in (65, 80, 95, 110) {
    draw.line(P(x0, tyt(v)), P(x0 - 8, tyt(v)), stroke: stroke(paint: c-ink, thickness: 1.0pt))
    draw.content(P(x0 - 14, tyt(v)), text(size: 12pt)[#str(v)], anchor: "east")
  }
  for t in (0, 3, 6, 9, 12, 15) {
    draw.line(P(tx(t), by1), P(tx(t), by1 + 8), stroke: stroke(paint: c-ink, thickness: 1.0pt))
    draw.content(P(tx(t), by1 + 12), text(size: 12pt)[#str(t)], anchor: "north")
  }
  draw.content(
    P(26, (by0 + by1) / 2),
    rotate(-90deg, reflow: true, text(size: 12pt)[温度 / °C]),
    anchor: "center",
  )
  draw.content(P((x0 + x1) / 2, 776), text(size: 12pt)[运行时间/h], anchor: "center")

  // 曲线：Settler（黑实线）自 ~79 °C 分级降至 ~70.5 °C；
  //       Reactor（红虚线）在 1.2~2.1 h 间短时降至 93 °C，其余维持 95 °C。
  steps(tx, tyt, (
    (0.0, 79), (1.2, 79), (1.2, 78.5), (2.0, 78.5), (2.0, 77), (2.1, 77),
    (2.1, 75.5), (3.0, 75.5), (3.0, 75), (4.0, 75), (4.0, 74.5), (4.1, 74.5),
    (4.1, 73), (5.0, 73), (5.0, 72.8), (6.1, 72.8), (6.1, 72.2), (6.6, 72.2),
    (6.6, 71), (8.0, 71), (8.0, 70.5), (15.0, 70.5),
  ), c-ink, thick: 1.5pt)
  // Reactor 红色虚线台阶
  steps(tx, tyt, (
    (0.0, 95), (1.2, 95), (1.2, 93), (2.1, 93), (2.1, 93.2), (2.3, 93.2),
    (2.3, 95), (15.0, 95),
  ), c-red, thick: 1.5pt, dash: (9pt, 4pt))
  // 1.2~2.1 h 间一条浅灰细横线(原始记录中的中间台阶)
  draw.line(P(tx(1.2), tyt(95)), P(tx(2.1), tyt(95)), stroke: stroke(paint: rgb("#B0B0B0"), thickness: 1.2pt))

  // 图例框
  draw.rect(P(310, 452), P(682, 496), fill: white, stroke: stroke(paint: c-ink, thickness: 1.0pt), radius: 8 * u)
  draw.line(P(322, 474), P(389, 474), stroke: stroke(paint: c-ink, thickness: 1.9pt))
  draw.content(P(400, 474), text(size: 12pt)[沉降器], anchor: "west")
  draw.line(P(487, 474), P(554, 474), stroke: (paint: c-red, thickness: 1.9pt, dash: (9pt, 4pt)))
  draw.content(P(565, 474), text(size: 12pt)[反应器], anchor: "west")
})
