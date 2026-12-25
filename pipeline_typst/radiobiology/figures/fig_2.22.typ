// =====================================================================
// 图 2.22 —— 不同剂量率（150 / 7.6 / 1.6 cGy/min）及修复条件下的
// 细胞存活曲线（半对数坐标），及 10⁻² 存活分数对应的剂量 7.7/12.8 Gy。
// 原图：fig_2.22.png（617×440 px）
// 纯 CeTZ：半对数坐标、曲线 A–③、图例、虚线辅助线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 617
#let H = 440
#let wcm = 11
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let blue = rgb("#2f8fc4")
#let purple = rgb("#8a4a9e")

// 半对数映射：Dose 0..16，存活 0.001..1
#let x0 = 120
#let x1 = 450
#let y0 = 350
#let y1 = 40
#let px(d) = x0 + d / 16 * (x1 - x0)
#let py(s) = y0 - ((calc.log(s, base: 10) + 3) / 3) * (y0 - y1)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 轴
  draw.line(P(x0, y0), P(470, y0), stroke: 1.1pt)
  draw.line(P(x0, y0), P(x0, y1 - 5), stroke: 1.1pt)
  // 横轴刻度
  for d in range(0, 17, step: 2) {
    draw.line(P(px(d), y0), P(px(d), y0 + 6), stroke: 1pt)
    T(px(d), y0 + 18, str(d), size: 10pt)
  }
  T(280, 415, [剂量 (Gy)], size: 13pt)
  // 纵轴刻度
  for (s, lab) in ((1, "1"), (0.1, "0.1"), (0.01, "0.01"), (0.001, "0.001")) {
    draw.line(P(x0 - 6, py(s)), P(x0, py(s)), stroke: 1pt)
    T(x0 - 30, py(s), lab, size: 10pt)
    draw.line(P(x0, py(s)), P(x1, py(s)), stroke: (paint: rgb("#dddddd"), thickness: 0.6pt))
  }
  draw.content(P(28, 190), text(size: 13pt, rotate(-90deg, reflow: true)[存活分数]), anchor: "center")

  // 曲线：从 (0,1) 向下
  // A（虚线，no repair）：最陡
  let A = ((0, 1), (1, 0.45), (2, 0.2), (3, 0.08), (4, 0.032), (5, 0.013), (6, 0.0048), (6.3, 0.0036))
  // ① 150 cGy/min（最下方实线，弯曲后变陡）
  let C1 = ((0, 1), (1, 0.72), (2, 0.5), (3, 0.32), (4, 0.19), (5, 0.1), (6, 0.048), (7, 0.02), (8, 0.0072), (9.2, 0.0036))
  // ② 7.6 cGy/min
  let C2 = ((0, 1), (1, 0.76), (2, 0.56), (3, 0.39), (4, 0.26), (5, 0.17), (6, 0.105), (7, 0.063), (8, 0.036), (9, 0.020), (10, 0.0105), (12.4, 0.0062))
  // ③ 1.6 cGy/min
  let C3 = ((0, 1), (1, 0.8), (2, 0.63), (3, 0.49), (4, 0.38), (5, 0.29), (6, 0.22), (7, 0.165), (8, 0.12), (9, 0.086), (10, 0.061), (11, 0.043), (12, 0.03), (13, 0.021), (13.2, 0.019), (14, 0.012))
  // B（虚线，full repair，最平缓）
  let B = ((0, 1), (2, 0.78), (4, 0.6), (6, 0.45), (8, 0.33), (10, 0.24), (12, 0.17), (14, 0.12), (15.2, 0.09))

  // 用密集插值画平滑曲线
  let drawcurve(pts, th: 1.2pt, dash: none) = {
    for i in range(pts.len() - 1) {
      draw.line(P(px(pts.at(i).at(0)), py(pts.at(i).at(1))), P(px(pts.at(i + 1).at(0)), py(pts.at(i + 1).at(1))), stroke: (paint: black, thickness: th, dash: dash))
    }
  }
  drawcurve(A, dash: "dashed")
  drawcurve(B, dash: "dashed")
  drawcurve(C1, th: 1.4pt)
  drawcurve(C2, th: 1.4pt)
  drawcurve(C3, th: 1.4pt)

  // 0.01 水平虚线
  draw.line(P(x0, py(0.01)), P(x1, py(0.01)), stroke: (paint: rgb("#888888"), thickness: 0.8pt, dash: "dashed"))
  // 7.7 与 12.8 竖线
  draw.line(P(px(7.7), py(0.01)), P(px(7.7), y0), stroke: (paint: rgb("#888888"), thickness: 0.8pt, dash: "dashed"))
  draw.line(P(px(12.8), py(0.01)), P(px(12.8), y0), stroke: (paint: rgb("#888888"), thickness: 0.8pt, dash: "dashed"))
  T(px(7.7), y0 - 16, [7.7], size: 11pt, fill: rgb("#1f4e9c"), weight: "bold")
  T(px(12.8), y0 - 16, [12.8], size: 11pt, fill: rgb("#1f4e9c"), weight: "bold")
  // 曲线上的蓝色圆点（对应剂量）
  for (d, s) in ((7.7, 0.01), (12.8, 0.01), (12.4, 0.0062)) {
    draw.circle(P(px(d), py(s)), radius: 3.5 * u, fill: white, stroke: (paint: blue, thickness: 1.4pt))
  }
  // 曲线标签（圆圈）
  let tag(x, y, s, col) = {
    draw.circle(P(x, y), radius: 9 * u, fill: white, stroke: (paint: col, thickness: 1.4pt))
    T(x, y, s, size: 9pt, fill: col)
  }
  tag(px(5.2), 290, "A", purple)
  tag(px(15.4), 145, "B", purple)
  tag(px(8.8), 318, "①", blue)
  tag(px(11.8), 282, "②", blue)
  tag(px(14.6), 280, "③", blue)

  // 图例（右上）
  let lx = 420
  let ly = 40
  let row(i, s, col) = {
    let y = ly + i * 24
    draw.circle(P(lx, y), radius: 8 * u, fill: white, stroke: (paint: col, thickness: 1.4pt))
    T(lx, y, s, size: 8pt, fill: col)
  }
  let rows = (("①", blue), ("②", blue), ("③", blue), ("A", purple), ("B", purple))
  let labels = ("150 cGy/min", "7.6 cGy/min", "1.6 cGy/min", "无修复", "完全修复")
  for i in range(5) {
    row(i, rows.at(i).at(0), rows.at(i).at(1))
    T(lx + 16, ly + i * 24, labels.at(i), size: 9pt, anchor: "west")
  }
})
