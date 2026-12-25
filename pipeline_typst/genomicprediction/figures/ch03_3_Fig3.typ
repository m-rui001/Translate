// 图 3.3：岭回归解在 x0 处期望预测误差随 log(λ) 的变化
#import "../fig_common.typ": *
#let W = 1381
#let H = 891
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标框
  draw.line(P(127, 2), P(1379, 2), P(1379, 769), P(127, 769), close: true, stroke: (paint: black, thickness: 0.7pt))
  // y 轴刻度（0→769，1→38）
  for (v, y) in ((0.0, 769), (0.2, 623), (0.4, 477), (0.6, 331), (0.8, 185), (1.0, 38)) {
    draw.line(P(127, y), P(115, y), stroke: 0.6pt)
    draw.content(P(92, y), text(font: sans-font, size: 10pt, rotate(-90deg, reflow: true, str(v))), anchor: "center", padding: 0pt)
  }
  // x 轴刻度（-2→232，步长 2 → 174px）
  for (v, x) in ((-2, 232), (0, 409), (2, 583), (4, 757), (6, 930), (8, 1103), (10, 1277)) {
    draw.line(P(x, 769), P(x, 781), stroke: 0.6pt)
    draw.content(P(x, 808), text(font: sans-font, size: 10pt, str(v)), anchor: "center", padding: 0pt)
  }
  draw.content(P(753, 862), text(font: sans-font, size: 12pt, "log(λ)"), anchor: "center", padding: 0pt)
  draw.content(P(28, 385), text(font: sans-font, size: 12pt, rotate(-90deg, reflow: true, "EPE_λ(x0)")), anchor: "center", padding: 0pt)
  // EPE 曲线（黑色）
  poly(P, ((64, 189), (130, 190), (260, 193), (380, 200), (470, 214), (540, 232), (590, 248), (630, 246), (660, 236), (700, 208), (740, 160), (780, 96), (806, 38)), color: black, w: 0.9pt)
  // 偏差平方曲线（红色）
  poly(P, ((64, 553), (300, 553), (500, 553), (560, 550), (600, 542), (640, 526), (680, 496), (720, 452), (760, 392), (800, 304), (840, 190), (872, 90), (900, 38)), color: rgb("#e04040"), w: 0.9pt)
  // 方差曲线（绿色）
  poly(P, ((64, 588), (250, 591), (360, 598), (440, 613), (520, 640), (590, 676), (650, 708), (710, 733), (780, 750), (860, 758), (980, 762), (1150, 765), (1379, 768)), color: rgb("#4aa84a"), w: 0.9pt)
  // 图例
  let ly = (120, 176, 236)
  ln(P, 1060, ly.at(0), 1140, ly.at(0), color: black, w: 0.9pt)
  draw.content(P(1160, ly.at(0)), [$"EPE"_λ(bold(x)_0)$], anchor: "west", padding: 0pt)
  ln(P, 1060, ly.at(1), 1140, ly.at(1), color: rgb("#e04040"), w: 0.9pt)
  draw.content(P(1160, ly.at(1)), [$"偏差"^2 (bold(x)_0^T hat(β)_0^R (λ))$], anchor: "west", padding: 0pt)
  ln(P, 1060, ly.at(2), 1140, ly.at(2), color: rgb("#4aa84a"), w: 0.9pt)
  draw.content(P(1160, ly.at(2)), [$"方差"(bold(x)_0^T hat(β)^R (λ))$], anchor: "west", padding: 0pt)
})
