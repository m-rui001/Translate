// =====================================================================
// 图 4.75 —— 表面活性剂体系中反应转化率与选择性（两面板折线图）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_75.png（1059×328 px）
//
// 左：转化率/选择性随反应时间 t [h] 的变化（0~4 h），
//     Reference、1h Stop、2h Stop 三条黑色曲线及两条红色转化率/选择性曲线；
// 右：转化率与选择性随表面活性剂浓度 γ [wt%]（0~30 wt%）的变化。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 1059
#let H = 328
#let u = 19 / W
#set page(width: 19cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.2pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#1A1A1A")
#let c-red = rgb("#ED1C24")
#let c-grid = rgb("#CFCFCF")

#let ast = stroke(paint: c-ink, thickness: 1.1pt)
#let tickst = stroke(paint: c-ink, thickness: 0.9pt)
#let redst(col) = stroke(paint: col, thickness: 1.5pt)

// 面板内数据映射与绘图
// ---------- 左面板 ----------
#let lx(t) = 85 + t * (530 - 85) / 4
#let ly(v) = 236 - v * (236 - 58) / 100

// ---------- 右面板 ----------
#let rx(g) = 681 + g * (1036 - 681) / 30
#let ry(v) = 236 - v * (236 - 58) / 100

// 方形标记
#let sq(x, y, col, s: 3.2, fill: true) = draw.rect(
  P(x - s, y - s), P(x + s, y + s),
  fill: if fill { col } else { white }, stroke: stroke(paint: col, thickness: 1.2pt),
)
// 圆标记
#let ci(x, y, col, r: 4.0) = draw.circle(P(x, y), radius: r * u, fill: col, stroke: stat)

// 折线（可带虚线样式）
#let line-series(pts, col, dash: none, th: 1.5pt) = {
  let st = if dash == none { stroke(paint: col, thickness: th) } else { stroke(paint: col, thickness: th, dash: dash) }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st)
}

// 菱形
#let dia(x, y, col, r: 4.5) = draw.line(
  P(x, y - r), P(x + r, y), P(x, y + r), P(x - r, y),
  close: true, fill: col, stroke: stroke(paint: col, thickness: 0.8pt),
)

// =====================================================================
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 左面板坐标框 =====================
  draw.rect(P(85, 58), P(530, 236), fill: none, stroke: ast)
  // x 轴刻度与数字
  let xlab = ("0", "0.5", "1", "1.5", "2", "2.5", "3", "3.5", "4")
  for k in range(0, 9) {
    let t = k * 0.5
    draw.line(P(lx(t), 236), P(lx(t), 241), stroke: tickst)
    draw.content(P(lx(t), 255), text(size: 8.2pt)[#xlab.at(k)], anchor: "center")
  }
  draw.content(P(307, 296), text(size: 11.5pt)[Reaction time [h]], anchor: "center")
  // 左 y 轴刻度与数字
  for k in range(0, 6) {
    let v = k * 20
    draw.line(P(85, ly(v)), P(80, ly(v)), stroke: tickst)
    draw.content(P(75, ly(v)), text(size: 8.2pt)[#str(v)], anchor: "east")
  }
  draw.content(P(24, 147), text(size: 10.5pt, rotate(-90deg, reflow: true)[Conversion [%]]), anchor: "center")
  // 右 y 轴（红色）刻度与数字
  for k in range(0, 6) {
    let v = k * 20
    draw.line(P(530, ly(v)), P(535, ly(v)), stroke: stroke(paint: c-red, thickness: 0.9pt))
    draw.content(P(543, ly(v)), text(size: 8.2pt, fill: c-red)[#str(v)], anchor: "west")
  }
  draw.content(P(600, 147), text(size: 10.5pt, fill: c-red, rotate(-90deg, reflow: true)[Selectivity [%]]), anchor: "center")

  // ===================== 左面板数据 =====================
  // 数值按原图刻度标注（左轴 0→y=239.5、100→y=58.5）读数
  let ref = ((0, 0), (1, 10), (2, 19.9), (3, 27), (4, 31.8))
  let s1h = ((2, 16), (3, 23), (4, 29))
  let s2h = ((3, 31.5), (4, 36.2))
  let conv = ((0, 0), (1, 91.5), (2, 92.5), (3, 92), (4, 91.8))
  let sel = ((0, 0), (1, 82), (2, 84.3), (3, 87), (4, 88))
  let sel2h = ((3, 49.5), (4, 53.5))

  let lp(pts) = pts.map(p => (lx(p.at(0)), ly(p.at(1))))
  // 黑色三条：小方点（Reference 实线方点、1h Stop 长虚线、2h Stop 点划线）
  line-series(lp(s1h), c-ink, dash: (7pt, 3pt))
  line-series(lp(s2h), c-ink, dash: (9pt, 3pt, 2pt, 3pt))
  line-series(lp(ref), c-ink)
  // 红色两条：Conversion 实线圆点、Selectivity 虚线方点
  line-series(lp(conv), c-red)
  line-series(lp(sel), c-red, dash: (8pt, 4pt))
  line-series(lp(sel2h), c-red, dash: (9pt, 3pt, 2pt, 3pt), th: 1.3pt)
  // 标记：Reference 为实心小圆点，1h/2h Stop 为实心方块
  for p in lp(ref) { draw.circle(P(p.at(0), p.at(1)), radius: 2.4 * u, fill: c-ink, stroke: none) }
  for p in lp(s1h) { sq(p.at(0), p.at(1), c-ink, s: 3.0) }
  for p in lp(s2h) { sq(p.at(0), p.at(1), c-ink, s: 3.0) }
  for p in lp(conv) { draw.circle(P(p.at(0), p.at(1)), radius: 4.0 * u, fill: c-red, stroke: stroke(paint: c-red, thickness: 0.8pt)) }
  for p in lp(sel) { draw.rect(P(p.at(0) - 2.6, p.at(1) - 2.6), P(p.at(0) + 2.6, p.at(1) + 2.6), fill: c-red, stroke: none) }
  for p in lp(sel2h) { draw.rect(P(p.at(0) - 2.2, p.at(1) - 2.2), P(p.at(0) + 2.2, p.at(1) + 2.2), fill: c-red, stroke: none) }

  // 左面板图例（顶部居中，圆角框；按原图 x 91–526, y 12–37）
  draw.rect(P(91, 12), P(526, 37), fill: white, stroke: ast, radius: 8 * u)
  // 图例条目
  draw.line(P(101, 24), P(140, 24), stroke: ast)
  draw.circle(P(121, 24), radius: 2.4 * u, fill: c-ink, stroke: none)
  draw.content(P(147, 24), text(size: 8.2pt)[Reference], anchor: "west")
  draw.line(P(263, 24), P(276, 24), stroke: stroke(paint: c-ink, thickness: 1.5pt, dash: (7pt, 3pt)))
  draw.line(P(303, 24), P(314, 24), stroke: stroke(paint: c-ink, thickness: 1.5pt, dash: (7pt, 3pt)))
  draw.rect(P(286, 21), P(292, 27), fill: c-ink, stroke: none)
  draw.content(P(318, 24), text(size: 8.2pt)[1h Stop], anchor: "west")
  draw.line(P(406, 24), P(419, 24), stroke: stroke(paint: c-ink, thickness: 1.5pt, dash: (9pt, 3pt, 2pt, 3pt)))
  draw.line(P(446, 24), P(458, 24), stroke: stroke(paint: c-ink, thickness: 1.5pt, dash: (9pt, 3pt, 2pt, 3pt)))
  draw.rect(P(431, 21), P(437, 27), fill: c-ink, stroke: none)
  draw.content(P(462, 24), text(size: 8.2pt)[2h Stop], anchor: "west")

  // ===================== 右面板坐标框 =====================
  // 浅灰网格线（原图横向 20/40/60/80、纵向 5–25 wt%）
  for k in range(1, 5) {
    draw.line(P(681, ry(k * 20)), P(1036, ry(k * 20)), stroke: stroke(paint: c-grid, thickness: 0.6pt))
  }
  for k in range(1, 6) {
    draw.line(P(rx(k * 5), 58), P(rx(k * 5), 236), stroke: stroke(paint: c-grid, thickness: 0.6pt))
  }
  draw.rect(P(681, 58), P(1036, 236), fill: none, stroke: ast)
  for k in range(0, 7) {
    let g = k * 5
    draw.line(P(rx(g), 236), P(rx(g), 241), stroke: tickst)
    draw.content(P(rx(g), 255), text(size: 8.2pt)[#str(g)], anchor: "center")
  }
  for k in range(0, 6) {
    let v = k * 20
    draw.line(P(681, ry(v)), P(676, ry(v)), stroke: tickst)
    draw.content(P(671, ry(v)), text(size: 8.2pt)[#str(v)], anchor: "east")
  }
  draw.content(P(636, 147), text(size: 10.5pt, rotate(-90deg, reflow: true)[\[%\]]), anchor: "center")
  draw.content(P(858, 302), text(size: 11.5pt)[Surfactant concentration γ [wt%]], anchor: "center")

  // 右面板数据
  // 数值按原图右轴刻度（0→y=247.5、100→y=45，含网格线 20/40/60/80）读数
  let con = ((1, 4.9), (2, 11.4), (4, 17.8), (6, 23.2), (8, 31.8), (10, 33.1), (15, 44.4), (20, 50.6), (25, 56.2), (30, 60.0))
  let selr = ((1, 89.6), (2, 89.4), (4, 90.6), (6, 90.9), (8, 89.1), (10, 94.6), (15, 91.9), (20, 92.1), (25, 92.3), (30, 90.9))
  let rp(pts) = pts.map(p => (rx(p.at(0)), ry(p.at(1))))
  line-series(rp(con), c-ink, th: 1.5pt)
  line-series(rp(selr), c-red, th: 1.5pt)
  for p in rp(con) { sq(p.at(0), p.at(1), c-ink, s: 3.0) }
  for p in rp(selr) { dia(p.at(0), p.at(1), c-red, r: 4.2) }

  // 右面板图例（右下角圆角框）
  draw.rect(P(842, 196), P(1030, 244), fill: white, stroke: ast, radius: 8 * u)
  draw.line(P(854, 211), P(892, 211), stroke: ast)
  draw.rect(P(870, 208), P(876, 214), fill: c-ink, stroke: none)
  draw.content(P(898, 211), text(size: 8.2pt)[Conversion], anchor: "west")
  draw.line(P(854, 231), P(892, 231), stroke: stroke(paint: c-red, thickness: 1.5pt))
  dia(873, 231, c-red, r: 4.2)
  draw.content(P(898, 231), text(size: 8.2pt)[Selectivity#sub[TDC]], anchor: "west")
})
