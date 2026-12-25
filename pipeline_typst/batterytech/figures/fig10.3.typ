// =====================================================================
// 图 10.3 —— 镁电池在 C/2 倍率下前 5 圈的充放电曲线（CeTZ 手工重绘）
// 原图：figures/fig10.3.png（700×525 px）
// 横轴：比容量 Capacity (mAh g⁻¹)，0–420；
// 纵轴：电位 Potential (V) vs Mg/Mg²⁺，0.0–1.0 V。
// 第 1–5 圈分别用黑、红、蓝、绿、暗红表示；上部为充电分支，下部为放电分支。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 700
#let H = 525
#let u = 16.2 / W
#set page(width: 16.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, fill: black, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 绘图区几何（原图像素）
#let x0 = 47
#let x1 = 692
#let yt = 12
#let yb = 490
#let vxmax = 420
#let vymax = 1.0
#let XX(v) = x0 + v / vxmax * (x1 - x0)
#let YY(v) = yb - v / vymax * (yb - yt)

// 用平滑曲线连接数据点（数据坐标为物理量）
#let curve(pts, col, w: 1.1pt) = {
  let pp = pts.map(((x, y)) => P(XX(x), YY(y)))
  draw.catmull(..pp, fill: none, stroke: w + col)
}

// 五种循环颜色
#let cols = (black, rgb("#e0302c"), rgb("#2e4da8"), rgb("#4f8a2e"), rgb("#7a1f2e"))

// 充电曲线（从低电位平台上升至 0.6 V）
#let chg = (
  ((15, 0.34), (60, 0.35), (120, 0.357), (190, 0.365), (235, 0.378), (258, 0.405), (272, 0.46), (280, 0.54), (284, 0.60)),
  ((22, 0.33), (80, 0.342), (150, 0.35), (220, 0.357), (275, 0.362), (305, 0.375), (325, 0.41), (336, 0.48), (340, 0.60)),
  ((25, 0.34), (80, 0.35), (150, 0.357), (220, 0.363), (280, 0.368), (320, 0.378), (341, 0.41), (351, 0.48), (355, 0.60)),
  ((25, 0.335), (80, 0.348), (150, 0.355), (220, 0.362), (285, 0.368), (330, 0.378), (348, 0.41), (356, 0.48), (359, 0.60)),
  ((25, 0.34), (80, 0.352), (150, 0.36), (220, 0.366), (285, 0.372), (332, 0.382), (350, 0.415), (358, 0.49), (361, 0.60)),
)

// 放电曲线（从高电位平台下降至 0.05 V）
#let dis = (
  ((0, 1.00), (1, 0.52), (4, 0.36), (9, 0.24), (16, 0.11), (22, 0.08), (32, 0.13), (48, 0.155), (100, 0.162), (180, 0.155), (250, 0.14), (300, 0.118), (332, 0.09), (352, 0.06)),
  ((15, 0.195), (80, 0.20), (160, 0.197), (240, 0.187), (300, 0.173), (340, 0.152), (372, 0.125), (398, 0.09), (420, 0.045)),
  ((15, 0.21), (80, 0.21), (160, 0.205), (240, 0.197), (300, 0.185), (340, 0.162), (365, 0.135), (385, 0.10), (396, 0.055)),
  ((15, 0.205), (80, 0.205), (160, 0.20), (240, 0.19), (300, 0.178), (335, 0.155), (358, 0.13), (376, 0.10), (386, 0.055)),
  ((15, 0.195), (80, 0.195), (160, 0.19), (240, 0.18), (300, 0.172), (335, 0.152), (360, 0.128), (378, 0.095), (388, 0.055)),
)

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 四边框（细黑线）
  draw.rect(P(x0, yt), P(x1, yb), fill: none, stroke: 1pt)

  // 坐标刻度与标签
  for v in (0.0, 0.2, 0.4, 0.6, 0.8, 1.0) {
    let yy = YY(v)
    draw.line(P(x0 - 4, yy), P(x0, yy), stroke: 0.9pt)
    draw.line(P(x1, yy), P(x1 + 4, yy), stroke: 0.9pt)
    draw.content(P(x0 - 8, yy), text(size: 10pt, if v == 0.0 { "0.0" } else if v == 1.0 { "1.0" } else { "0." + str(calc.round(v * 10)) }), anchor: "east")
  }
  for v in (0, 100, 200, 300, 400) {
    let xx = XX(v)
    draw.line(P(xx, yb), P(xx, yb + 5), stroke: 0.9pt)
    draw.line(P(xx, yt), P(xx, yt - 5), stroke: 0.9pt)
    draw.content(P(xx, yb + 8), text(size: 10pt, str(v)), anchor: "north")
  }

  // 坐标轴标题
  draw.content(P(16, 255), text(size: 11.5pt, rotate(-90deg, reflow: true)[电位（V）vs Mg/Mg#super[2+]]), anchor: "center")
  draw.content(P(370, 517), text(size: 10pt)[容量（mAh g#super[−1]）], anchor: "center")

  // 图例（白底，覆盖绘图区左上角）
  draw.rect(P(205, 18), P(448, 192), fill: white, stroke: none)
  let names = ([第 1 圈], [第 2 圈], [第 3 圈], [第 4 圈], [第 5 圈])
  for k in range(5) {
    let yy = 35 + 27 * k
    draw.line(P(213, yy), P(285, yy), stroke: 1.4pt + cols.at(k))
    draw.content(P(302, yy), text(size: 10.5pt, names.at(k)), anchor: "west")
  }
  draw.content(P(208, 182), text(size: 10.5pt)[电流：C/2], anchor: "west")

  // 绘制各圈充放电曲线
  for k in range(5) {
    curve(chg.at(k), cols.at(k), w: 1.35pt)
    curve(dis.at(k), cols.at(k), w: 1.35pt)
  }
})
