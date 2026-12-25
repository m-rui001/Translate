// =====================================================================
// 图 8.35 —— 管中前三个模态：左侧模态形状（实线/虚线，红圈标记测点）与右侧沿 x 的分布
// 原图：pipeline_typst/understandingacoustics/figures/fig_8_35.png（876×1072 px）
// 说明：原图为手绘/实验示意 + 折线数据，按原图形态以矢量折线重绘。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 876
#let Hp = 1072
#let Wc = 13
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.4pt, lang: "en")

#let ink = luma(20)
#let blue = rgb("#1a1f8a")
#let red = rgb("#d02020")

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // ============ 第一行 ============
  // 左侧示意：两端固定、中间下凹的模态
  let cy = 140
  draw.line(P(25, cy - 115), P(25, cy + 115), stroke: 1.6pt + ink)
  draw.line(P(260, cy - 115), P(260, cy + 115), stroke: 1.6pt + ink)
  draw.line(P(25, cy - 45), P(260, cy - 45), stroke: 0.8pt + ink)
  draw.line(P(25, cy), P(260, cy), stroke: 0.8pt + ink)
  draw.line(P(25, cy), P(142, cy + 70), P(260, cy), stroke: 2.0pt + ink)
  draw.line(P(25, cy), P(95, cy + 35), P(142, cy + 78), P(195, cy + 35), P(260, cy), stroke: 1.2pt + ink, fill: none)
  for (rx, ry) in ((95, cy + 38), (142, cy + 70), (195, cy + 38)) {
    draw.circle(P(rx, ry), radius: 16 * u, stroke: 2.0pt + red, fill: none)
  }
  // 右侧数据折线
  let x0 = 370
  let x1 = 862
  let X(v) = x0 + v / 0.22 * (x1 - x0)
  let Y1(v) = 280 - (v + 4.0) / 4.2 * 250
  draw.line(P(x0, 24), P(x0, 286), stroke: 0.6pt + luma(120))
  draw.line(P(x0, 280), P(x1, 280), stroke: 0.6pt + luma(120))
  for v in (0, -0.5, -1, -1.5, -2, -2.5, -3, -3.5, -4) {
    draw.line(P(x0, Y1(v)), P(x0 + 4, Y1(v)), stroke: 0.4pt + luma(150))
    let lab = if v == 0 { "0.0" } else if v == -0.5 { "-0.5" } else if v == -1 { "-1" } else if v == -1.5 { "-1.5" } else if v == -2 { "-2" } else if v == -2.5 { "-2.5" } else if v == -3 { "-3" } else if v == -3.5 { "-3.5" } else { "-4" }
    draw.content(P(x0 - 5, Y1(v)), text(size: 7pt)[#lab], anchor: "east")
  }
  for (v, lab) in ((0, "0.0"), (0.05, "5E-02"), (0.10, "0.1"), (0.15, "0.15"), (0.20, "0.2")) {
    draw.line(P(X(v), 280), P(X(v), 286), stroke: 0.4pt + luma(150))
    draw.content(P(X(v), 298), text(size: 7pt)[#lab], anchor: "center")
  }
  draw.content(P(840, 314), text(size: 7.4pt)[x(-m)], anchor: "center")
  let pts1 = ((0.0, 0.0), (0.042, -2.65), (0.068, -2.7), (0.098, -3.4), (0.118, -3.4), (0.158, -2.25), (0.182, -2.12), (0.22, 0.0))
  for i in range(0, pts1.len() - 1) {
    draw.line(P(X(pts1.at(i).at(0)), Y1(pts1.at(i).at(1))), P(X(pts1.at(i + 1).at(0)), Y1(pts1.at(i + 1).at(1))), stroke: 1.6pt + blue)
  }

  // ============ 第二行 ============
  let cy2 = 540
  draw.line(P(25, cy2 - 115), P(25, cy2 + 115), stroke: 1.6pt + ink)
  draw.line(P(260, cy2 - 115), P(260, cy2 + 115), stroke: 1.6pt + ink)
  draw.line(P(25, cy2 - 45), P(260, cy2 - 45), stroke: 0.8pt + ink)
  draw.line(P(25, cy2), P(260, cy2), stroke: 0.8pt + ink)
  draw.line(P(25, cy2), P(95, cy2 + 75), P(165, cy2 - 85), P(260, cy2), stroke: 2.0pt + ink)
  draw.line(P(25, cy2), P(62, cy2 + 45), P(95, cy2 + 92), P(128, cy2 + 35), P(160, cy2 - 45), P(180, cy2 - 95), P(210, cy2 - 55), P(260, cy2), stroke: 1.2pt + ink)
  for (rx, ry) in ((95, cy2 + 72), (165, cy2 - 85), (155, cy2 + 5)) {
    draw.circle(P(rx, ry), radius: 16 * u, stroke: 2.0pt + red, fill: none)
  }
  let Y2(v) = 640 - (v + 20) / 40 * 300
  draw.line(P(x0, 330), P(x0, 646), stroke: 0.6pt + luma(120))
  draw.line(P(x0, 640), P(x1, 640), stroke: 0.6pt + luma(120))
  for (v, lab) in ((20, "20"), (15, "15"), (10, "10"), (5, "5"), (0, "0.0"), (-5, "-5"), (-10, "-10"), (-15, "-15"), (-20, "-20")) {
    draw.line(P(x0, Y2(v)), P(x0 + 4, Y2(v)), stroke: 0.4pt + luma(150))
    draw.content(P(x0 - 5, Y2(v)), text(size: 7pt)[#lab], anchor: "east")
  }
  for (v, lab) in ((0, "0.0"), (0.05, "5E-02"), (0.10, "0.1"), (0.15, "0.15"), (0.20, "0.2")) {
    draw.line(P(X(v), 640), P(X(v), 646), stroke: 0.4pt + luma(150))
    draw.content(P(X(v), 658), text(size: 7pt)[#lab], anchor: "center")
  }
  draw.content(P(840, 674), text(size: 7.4pt)[x(-m)], anchor: "center")
  let pts2 = ((0.0, 0.0), (0.044, -17), (0.070, -17), (0.098, -2.6), (0.120, -2.6), (0.162, 11.5), (0.180, 11.5), (0.22, 0.0))
  for i in range(0, pts2.len() - 1) {
    draw.line(P(X(pts2.at(i).at(0)), Y2(pts2.at(i).at(1))), P(X(pts2.at(i + 1).at(0)), Y2(pts2.at(i + 1).at(1))), stroke: 1.6pt + blue)
  }

  // ============ 第三行 ============
  let cy3 = 900
  draw.line(P(25, cy3 - 115), P(25, cy3 + 115), stroke: 1.6pt + ink)
  draw.line(P(260, cy3 - 115), P(260, cy3 + 115), stroke: 1.6pt + ink)
  draw.line(P(25, cy3 - 45), P(260, cy3 - 45), stroke: 0.8pt + ink)
  draw.line(P(25, cy3), P(260, cy3), stroke: 0.8pt + ink)
  draw.line(P(25, cy3), P(95, cy3 + 60), P(150, cy3 - 105), P(205, cy3 + 60), P(260, cy3), stroke: 2.0pt + ink)
  draw.line(P(25, cy3), P(60, cy3 + 50), P(95, cy3 + 78), P(120, cy3 + 20), P(150, cy3 - 118), P(178, cy3 + 20), P(205, cy3 + 78), P(240, cy3 + 50), P(260, cy3), stroke: 1.2pt + ink)
  for (rx, ry) in ((95, cy3 + 55), (150, cy3 - 105), (205, cy3 + 55)) {
    draw.circle(P(rx, ry), radius: 16 * u, stroke: 2.0pt + red, fill: none)
  }
  let Y3(v) = 1010 - (v + 100) / 300 * 290
  draw.line(P(x0, 690), P(x0, 1016), stroke: 0.6pt + luma(120))
  draw.line(P(x0, 1010), P(x1, 1010), stroke: 0.6pt + luma(120))
  for (v, lab) in ((200, "200"), (150, "150"), (100, "100"), (50, "50"), (0, "0.0"), (-50, "-50"), (-100, "-100")) {
    draw.line(P(x0, Y3(v)), P(x0 + 4, Y3(v)), stroke: 0.4pt + luma(150))
    draw.content(P(x0 - 5, Y3(v)), text(size: 7pt)[#lab], anchor: "east")
  }
  for (v, lab) in ((0, "0.0"), (0.05, "5E-02"), (0.10, "0.1"), (0.15, "0.15"), (0.20, "0.2")) {
    draw.line(P(X(v), 1010), P(X(v), 1016), stroke: 0.4pt + luma(150))
    draw.content(P(X(v), 1028), text(size: 7pt)[#lab], anchor: "center")
  }
  draw.content(P(840, 1044), text(size: 7.4pt)[x(-m)], anchor: "center")
  let pts3 = ((0.0, 0.0), (0.044, -80), (0.070, -80), (0.104, 105), (0.118, 105), (0.158, -80), (0.176, -80), (0.22, 0.0))
  for i in range(0, pts3.len() - 1) {
    draw.line(P(X(pts3.at(i).at(0)), Y3(pts3.at(i).at(1))), P(X(pts3.at(i + 1).at(0)), Y3(pts3.at(i + 1).at(1))), stroke: 1.6pt + blue)
  }
})
