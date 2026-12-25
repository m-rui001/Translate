// =====================================================================
// 图 22.10 —— 电力市场供给曲线与需求曲线（欧元/MWh 对 MWh）
// 原图：fig_22_22_10.png（874×405 px）
// 说明：灰色阶梯折线为供给曲线（Supply curve，分段边际成本）；
//       橙色曲线为需求曲线（Demand curve，含尖峰与弹性段）。
//       坐标数据由原图网格/曲线逐像素量取后取整。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 874
#let H0 = 405
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let txt(x, y, s, size: 8pt, fill: luma(30), anchor: "center", weight: "regular") = {
  draw.content(P(x, y), text(size: size, fill: fill, weight: weight)[#s], anchor: anchor)
}

// 数据坐标 → 原图像素坐标（绘图区：x=122..872，y=16.5(4000)..286.5(-1000)，0 在 y=232.5）
#let X(v) = 122 + (v - 1000) * 0.125
#let Y(v) = 232.5 - v * 0.0535

// 供给曲线（灰色阶梯折线，单位：MWh, €/MWh）
#let supply = (
  (1000, -350), (1020, -350), (1030, -243), (1140, -243), (1140, -103),
  (1336, -103), (1336, -65), (1400, -20), (1432, 28), (1500, 37),
  (2550, 37), (2700, 60), (2824, 112), (3020, 215), (3300, 308),
  (3540, 402), (3736, 458), (3800, 822), (4072, 850), (4264, 869),
  (4320, 1393), (4600, 1449), (4700, 1458), (4840, 2776), (5200, 2820),
  (5280, 2830), (5350, 3050),
)

// 需求曲线（橙色）
#let demand = (
  (2200, 3050), (2200, 1150), (2225, 950), (2250, 850), (2270, 350),
  (2320, 320), (2380, 300), (2440, 270), (2500, 260), (2550, 220),
  (2600, 180), (2680, 120), (2720, 60), (2780, 30), (2900, 20),
  (3000, 15), (4000, 12), (4500, 10), (5000, 0), (5400, -10),
  (5800, -30), (6200, -45), (6400, -50), (6500, -350), (6900, -400),
  (7000, -450), (7100, -480),
)

#let pline(pts, col, w) = {
  draw.line(..pts.map(p => P(X(p.at(0)), Y(p.at(1)))), stroke: (paint: col, thickness: w))
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 水平网格线（-1000..4000）与 y 轴刻度
  let ylabels = ("4,000.00", "3,000.00", "2,000.00", "1,000.00", "0.00", "-1,000.00")
  for (i, v) in (4000, 3000, 2000, 1000, 0, -1000).enumerate() {
    let yv = Y(v)
    draw.line(P(122, yv), P(872, yv), stroke: (paint: rgb("#E8E8E8"), thickness: 0.5pt))
    txt(112, yv, ylabels.at(i), size: 8pt, anchor: "east")
  }
  // 垂直网格线与 x 轴刻度
  for k in range(0, 7) {
    let v = 1000 + k * 1000
    draw.line(P(X(v), 16.5), P(X(v), 286.5), stroke: (paint: rgb("#EFEFEF"), thickness: 0.5pt))
    txt(X(v), 303, str(v) + ".0", size: 8pt)
  }

  // 坐标轴
  draw.line(P(122, 16.5), P(122, 286.5), stroke: (paint: luma(90), thickness: 0.7pt))
  draw.line(P(122, 286.5), P(872, 286.5), stroke: (paint: luma(90), thickness: 0.7pt))

  // 轴标题
  txt(24, 52, "欧元/兆瓦时", size: 8.5pt, weight: "bold")
  txt(497, 322, "兆瓦时", size: 8pt, weight: "bold")

  // 曲线（先画供给、后画需求）
  pline(supply, rgb("#8C8C8C"), 1.4pt)
  pline(demand, rgb("#E0430B"), 1.4pt)

  // 图例
  txt(480, 364, "兆瓦时", size: 8pt, weight: "bold")
  draw.line(P(300, 384), P(336, 384), stroke: (paint: rgb("#E0430B"), thickness: 1.4pt))
  txt(342, 384, "需求曲线", size: 8pt, anchor: "west")
  draw.line(P(448, 384), P(484, 384), stroke: (paint: rgb("#8C8C8C"), thickness: 1.4pt))
  txt(490, 384, "供给曲线", size: 8pt, anchor: "west")
})
