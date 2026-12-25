// =====================================================================
// 图 13.3 —— 工资曲线：总劳动收入随劳动供给小时数的变化（CeTZ 重绘）
// 原图：pipeline_typst/allocationmicro/figures/fig13_3.png（647×427 px）
// 数据：1979—2013 年 26—64 岁男性 234 万工人；工资随劳动供给反向变化。
// 横轴：劳动供给小时数占劳动供给的比例 H（80—100）；
// 纵轴：总劳动收入（2013 美元，42000—48000）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 647
#let H = 427
#let u = 12 / W
#set page(width: 12cm, height: H * u * 1cm, margin: 0pt)

#let cblue = rgb("#2f6fb5")

#canvas({
  bg(W, H, u)
  let x0 = 109
  let x1 = 590
  let y0 = 20
  let y1 = 367
  let X(v) = 131 + (v - 80) * 21.8
  let Y(v) = 351 - (v - 42000) * 90 / 2000

  // 网格线（浅灰）与刻度
  for xv in (80, 85, 90, 95, 100) {
    let xx = 131 + (xv - 80) * 21.8
    draw.line(P(xx, y0, u), P(xx, y1, u), stroke: (paint: rgb("#e2e2e2"), thickness: lw(0.8, u)))
    draw.line(P(xx, y1, u), P(xx, y1 + 5 * u, u), stroke: (paint: ink, thickness: lw(1.0, u)))
    draw.content(P(xx, y1 + 20, u), anchor: "center", text(font: pfont, size: 9pt)[#xv])
  }
  for yv in (42000, 44000, 46000, 48000) {
    let yy = 351 - (yv - 42000) * 90 / 2000
    draw.line(P(x0, yy, u), P(x1, yy, u), stroke: (paint: rgb("#e2e2e2"), thickness: lw(0.8, u)))
    draw.line(P(x0 - 5 * u, yy, u), P(x0, yy, u), stroke: (paint: ink, thickness: lw(1.0, u)))
    draw.content(P(x0 - 10, yy, u), anchor: "east", text(font: pfont, size: 9pt)[#yv])
  }
  // 坐标框
  draw.rect(P(x0, y0, u), P(x1, y1, u), fill: none, stroke: (paint: ink, thickness: lw(1.0, u)))
  // 轴标题
  draw.content(P((x0 + x1) / 2, y1 + 44, u), anchor: "center",
    text(font: pfont, size: 10pt)[就业小时数占劳动供给的比例 H])
  draw.content(P(36, (y0 + y1) / 2, u), anchor: "center", rotate(-90deg, reflow: true,
    text(font: pfont, size: 10pt)[总收益（2013 美元）]))

  // 散点与拟合曲线（按原图采样）
  let pts = ((82.0, 43100), (83.1, 43200), (84.2, 43300), (85.0, 43400), (86.0, 43500),
             (87.1, 43700), (88.2, 43900), (89.3, 44100), (90.4, 44300), (91.5, 44500),
             (92.6, 44800), (93.3, 45000), (94.1, 45200), (94.8, 45500), (95.6, 45900),
             (96.3, 46200), (97.0, 46700), (97.8, 47400), (98.1, 47600))
  let cpts = pts.map(p => (X(p.at(0)), Y(p.at(1))))
  curve(cpts, u, color: cblue, w: lw(1.5, u), seg: 10)
  for p in cpts {
    draw.circle(P(p.at(0), p.at(1), u), radius: 2.2 * u, fill: cblue, stroke: none)
  }
})
