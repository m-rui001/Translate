// =====================================================================
// 图 7.2 —— 1990–2017 年全球农药使用情况
// 原图：figures/fig7.2.jpg（660×374 px，书内中文版）
// 淡蓝色绘图区 + 蓝色折线（26 个年度数据点），y 轴 2–4.5 百万吨。
// 全部用 CeTZ 手绘，坐标取原图像素（左上原点、y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let px-w = 660
#let px-h = 374
#let u = W / px-w
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: px-h * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let c-bg = rgb("#dae6f2")          // 绘图区底色
#let c-line = rgb("#4f96cf")       // 数据折线/圆点
#let c-axis = rgb("#b6bcc2")       // 坐标轴（原图浅灰）

// 坐标换算
#let xL = 110
#let xR = 632
#let yT = 14
#let yB = 302
#let X(yr) = xL + (yr - 1985) * 15.25
#let Y(v) = yB - (v - 2) * 115.2

// 原图逐点量取的 26 个数据点（像素坐标，1990–2017）
#let data = (
  (184.5, 268.8), (199.5, 271.5), (214.5, 264.8), (229.5, 256.9),
  (244.0, 239.4), (259.0, 222.2), (274.0, 209.8), (288.5, 196.1),
  (304.0, 189.2), (318.0, 176.2), (333.5, 179.1), (348.5, 182.8),
  (363.5, 178.7), (378.0, 167.4), (392.5, 147.5), (407.5, 138.3),
  (430.0, 117.1), (453.0, 95.1), (475.5, 89.2), (497.5, 65.0),
  (512.5, 60.2), (527.5, 65.6), (542.5, 58.8), (557.0, 63.9),
  (571.5, 60.8), (587.0, 57.9),
)

#context canvas({
  draw.rect(P(0, 0), P(px-w, px-h), fill: white, stroke: none)

  // ---------- 绘图区底色与坐标轴 ----------
  draw.rect(P(xL + 1, yT), P(xR, yB), fill: c-bg, stroke: none)
  draw.line(P(xL, yT), P(xL, yB), stroke: (paint: c-axis, thickness: 1.0pt))
  draw.line(P(xL, yB), P(xR, yB), stroke: (paint: c-axis, thickness: 1.0pt))

  // y 轴标签（2, 2.5, 3, 3.5, 4, 4.5）
  for v in (2, 2.5, 3, 3.5, 4, 4.5) {
    let yy = Y(v)
    draw.line(P(xL - 4, yy), P(xL, yy), stroke: (paint: c-axis, thickness: 0.8pt))
    draw.content(P(102, yy), anchor: "east", text(size: 9.5pt, fill: rgb("#333333"))[
      #if v == int(v) { str(int(v)) } else { str(v) }
    ])
  }
  // x 轴年份标签 1985–2020
  for i in range(8) {
    let yr = 1985 + i * 5
    draw.content(P(X(yr), 313), anchor: "center", text(size: 9pt, fill: rgb("#333333"))[#yr])
  }

  // ---------- 轴标题 ----------
  // 纵轴（原图中文版左侧文字被轻微裁切，这里保持相同位置）
  draw.content(P(42, 160), anchor: "center", text(size: 6.2pt, fill: rgb("#333333"))[农药使用（百万吨）])
  draw.content(P(350, 366), anchor: "center", text(size: 10.5pt, fill: rgb("#333333"))[使用年份])

  // ---------- 数据折线与圆点 ----------
  for i in range(data.len() - 1) {
    draw.line(P(data.at(i).at(0), data.at(i).at(1)),
      P(data.at(i + 1).at(0), data.at(i + 1).at(1)),
      stroke: (paint: c-line, thickness: 2.2pt))
  }
  for pt in data {
    draw.circle(P(pt.at(0), pt.at(1)), radius: 4.2 * u * 1cm,
      fill: c-line, stroke: (paint: rgb("#2f7fbf"), thickness: 0.6pt))
  }
})
