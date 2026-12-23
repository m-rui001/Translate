// =====================================================================
// 图 4.60（上排 a、b）+ 图 4.61（下排 a、b）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_61.png（1062×1184 px）
//
// 上排：图 4.60 1-十二烯/水/Marilpal 体系相图
//   (a) 相图：表面活性剂浓度 — 温度，标出 3φ 三相区、2φ 乳状液区与 1φ 单相区；
//   (b) 三相区边界温度随乙氧基化度（EO）的变化，附两相/三相微观结构示意插图；
//   下附英文图注 "Figure 4.60: … [214]."。
// 下排：
//   (a) 初始氢甲酰化速率随表面活性剂浓度的变化（含误差棒与趋势线）；
//   (b) 不同温度（95/90/85/80 °C）下 TOF 随 EO 的变化。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x, y) 换算到画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图 1062 : 1184，宽 22 cm
#let u = 22 / 1062
#set page(width: 22cm, height: (1184 - 665) * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -(y - 665) * u)

// 调色板（取自原图）
#let c-ink  = rgb("#1A1A1A")
#let c-gray = rgb("#7F7F7F") // 拟合线灰
#let c-red  = rgb("#ED1C24")
#let c-blue = rgb("#2AACE2")
#let c-green = rgb("#9CC95A")

#let thin = stroke(paint: c-ink, thickness: 1.1pt)
#let axis-st = stroke(paint: c-ink, thickness: 1.3pt)
#let data-st = stroke(paint: c-ink, thickness: 1.5pt, join: "round")

// 文字
#let T(x, y, body, sz: 11pt, fill: c-ink, anchor: "center", bold: false) = {
  draw.content(P(x, y), text(size: sz, weight: if bold { "bold" } else { "regular" }, fill: fill, body), anchor: anchor)
}

// 坐标框 + 刻度（手工给出主/次刻度像素位置与标签）
//   xt：((px, 标签), …)；yt：((py, 标签), …)（标签为 none 时不写文字）
#let axes(x0, y0, x1, y1, xt, yt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: axis-st)
  for (px, lab) in xt {
    draw.line(P(px, y1), P(px, y1 - 8), stroke: thin)
    draw.line(P(px, y0), P(px, y0 + 8), stroke: thin)
    if lab != none { T(px, y1 + 16, lab, sz: 8.5pt) }
  }
  for (py, lab) in yt {
    draw.line(P(x0, py), P(x0 + 8, py), stroke: thin)
    draw.line(P(x1, py), P(x1 - 8, py), stroke: thin)
    if lab != none { T(x0 - 10, py, lab, sz: 8.5pt, anchor: "east") }
  }
}

// 数据系列：折线
#let line-series(pts, col: c-ink, st: 1.5pt) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke(paint: col, thickness: st, join: "round"))
}

// 数据标记
#let mark(px, py, kind, col: c-ink, sz: 5.5, fill: none) = {
  let st = stroke(paint: col, thickness: 1.2pt)
  if kind == "circle" {
    draw.circle(P(px, py), radius: sz * u, fill: if fill == none { col } else { fill }, stroke: if fill == none { none } else { st })
  } else if kind == "square" {
    draw.rect(P(px - sz * 0.9, py - sz * 0.9), P(px + sz * 0.9, py + sz * 0.9), fill: if fill == none { col } else { fill }, stroke: if fill == none { none } else { st })
  } else if kind == "triup" {
    draw.line(P(px - sz, py + sz * 0.8), P(px + sz, py + sz * 0.8), P(px, py - sz), close: true, fill: col, stroke: none)
  } else if kind == "tridown" {
    draw.line(P(px - sz, py - sz * 0.8), P(px + sz, py - sz * 0.8), P(px, py + sz), close: true, fill: col, stroke: none)
  }
}

// 分图编号
#let panel-tag(x, y, body) = {
  draw.circle(P(x, y), radius: 20 * u, stroke: stroke(paint: c-ink, thickness: 1.8pt), fill: white)
  draw.content(P(x, y), text(size: 16pt, style: "italic", weight: "bold", fill: c-ink, body), anchor: "center")
}

#canvas({
  // 白色底板，固定画布边界
  draw.rect(P(0, 665), P(1062, 1184), fill: white, stroke: none)

  // ===================================================================
  // 下排左：初始氢甲酰化速率 vs 表面活性剂浓度
  // ===================================================================
  panel-tag(36, 692, [a])
  // 坐标：x 0..30 wt% → 68..492；y 0..30 → 1111..776
  let XC(v) = 68 + 14.13 * v
  let YC(v) = 1111 - 11.17 * v
  let xtc = ((XC(0), [0]), (XC(10), [10]), (XC(20), [20]), (XC(30), [30]))
  let ytc = ()
  for i in range(0, 7) { ytc.push((YC(5 * i), str(5 * i))) }
  axes(58, 776, 521, 1117, xtc, ytc)
  // 次刻度：x 每 1 wt%，y 每 1
  for i in range(0, 31) { draw.line(P(XC(i), 1117), P(XC(i), 1112), stroke: thin) }
  for i in range(0, 31) { draw.line(P(58, YC(i)), P(63, YC(i)), stroke: thin) }
  T(290, 1158, sz: 14pt)[Surfactant concentration [wt%]]
  draw.content(P(26, 946), rotate(-90deg, reflow: true, text(size: 14pt, fill: c-ink)[Initial rate of hydroformylation [mol L#super[−1] s#super[−1]]]), anchor: "center")

  let pts = ((1, 1.16), (2, 3.13), (4, 7.7), (5, 8.86), (6, 9.22), (7, 11.73), (10, 15.13), (15, 22.29), (20, 21.13), (25, 24.26), (30, 23.55))
  let errs = (0.5, 0.8, 1.3, 1.4, 1.3, 2.8, 2.5, 3.1, 3.3, 3.6, 3.6)
  line-series(pts.map(p => (XC(p.at(0)), YC(p.at(1)))))
  for (i, p) in pts.enumerate() {
    let px = XC(p.at(0))
    let py = YC(p.at(1))
    let e = errs.at(i)
    // 误差棒（上下横帽）
    draw.line(P(px, YC(p.at(1) - e)), P(px, YC(p.at(1) + e)), stroke: thin)
    draw.line(P(px - 5, YC(p.at(1) + e)), P(px + 5, YC(p.at(1) + e)), stroke: thin)
    draw.line(P(px - 5, YC(p.at(1) - e)), P(px + 5, YC(p.at(1) - e)), stroke: thin)
    mark(px, py, "square", sz: 4.8)
  }

  // ===================================================================
  // 下排右：TOF vs EO（四个温度）
  // ===================================================================
  panel-tag(560, 692, [b])
  let XD(v) = 640 + 90.5 * (v - 5)
  let YD(v) = 1111 - 0.8375 * v
  let xtd = ((XD(5), [5]), (XD(6), [6]), (XD(7), [7]), (XD(8), [8]), (XD(9), [9]))
  let ytd = ()
  for i in range(0, 9) { ytd.push((YD(50 * i), str(50 * i))) }
  axes(589, 776, 1048, 1111, xtd, ytd)
  // 次刻度：x 每 0.5，y 每 10
  for i in range(0, 9) { draw.line(P(XD(5 + 0.5 * i), 1111), P(XD(5 + 0.5 * i), 1106), stroke: thin) }
  for i in range(0, 41) { draw.line(P(589, YD(10 * i)), P(594, YD(10 * i)), stroke: thin) }
  T(820, 1158, sz: 14pt)[Degree of Ethoxylation (EO)]
  draw.content(P(555, 946), rotate(-90deg, reflow: true, text(size: 14pt, fill: c-ink)[TOF [h#super[−1]]]), anchor: "center")

  // 四组数据点（EO = 5..9）
  let s95 = (204.0, 210.0, 235.0, 266.0, 309.0)
  let s90 = (171.0, 176.0, 184.0, 215.0, 228.0)
  let s85 = (132.0, 121.0, 158.0, 163.0, 162.0)
  let s80 = (113.0, 109.0, 83.0, 100.0, 90.0)
  // 拟合直线
  line-series(((XD(5), YD(190)), (XD(9), YD(300))), st: 1.4pt)
  line-series(((XD(5), YD(170)), (XD(9), YD(225))), col: c-red, st: 1.4pt)
  line-series(((XD(5), YD(135)), (XD(9), YD(170))), col: c-blue, st: 1.4pt)
  line-series(((XD(5), YD(115)), (XD(9), YD(98))), col: c-green, st: 1.4pt)
  for i in range(0, 5) {
    mark(XD(5 + i), YD(s95.at(i)), "square", col: c-ink, sz: 5)
    mark(XD(5 + i), YD(s90.at(i)), "circle", col: c-red, sz: 5)
    mark(XD(5 + i), YD(s85.at(i)), "triup", col: c-blue, sz: 5.5)
    mark(XD(5 + i), YD(s80.at(i)), "tridown", col: c-green, sz: 5.5)
  }

  // 图例
  draw.rect(P(617, 790), P(748, 872), radius: 6 * u, fill: white, stroke: thin)
  let entries = (("square", c-ink, [95 °C]), ("circle", c-red, [90 °C]), ("triup", c-blue, [85 °C]), ("tridown", c-green, [80 °C]))
  for (i, (kind, col, lab)) in entries.enumerate() {
    let cy = 801 + i * 20
    draw.line(P(628, cy), P(660, cy), stroke: stroke(paint: col, thickness: 1.2pt))
    mark(644, cy, kind, col: col, sz: 4.5)
    T(672, cy + 1, lab, sz: 11pt, anchor: "west")
  }
})
