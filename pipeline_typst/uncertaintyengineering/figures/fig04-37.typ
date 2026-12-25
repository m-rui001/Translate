// =====================================================================
// 图 4.37 —— 落锤高度与最大位移 z_r,max 的试验散点及模型对比
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-37.png（973×626 px）
// 横轴 落锤高度 h（mm，30–75），纵轴 z_r,max（mm，75–95）。
// 空心圆为试验数据；实线为改进代理模型；虚线为计算机模型（偏上）。
// 散点按原图分布范围逐点生成，模型线按原图斜率绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 973
#set page(width: 14cm + 0.50 * 1cm, height: 626 * u * 1cm + 0.50 * 1cm, margin: 0.25cm)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")
#let c-gray = rgb("#888888")

// 坐标映射：h 30..75 → x 85..955；z 75..95 → y 543..20
#let fx(h) = 85 + (h - 30) / 45 * 870
#let fy(z) = 543 - (z - 75) / 20 * 523

#canvas({
  draw.rect(P(0, 0), P(973, 626), fill: white, stroke: none)

  // 坐标轴与刻度
  draw.line(P(85, 12), P(85, 543), stroke: 1.1pt + c-ink)
  draw.line(P(85, 543), P(965, 543), stroke: 1.1pt + c-ink)
  for i in range(10) {
    let h = 30 + i * 5
    let xx = fx(h)
    draw.line(P(xx, 543), P(xx, 552), stroke: 0.9pt + c-ink)
    draw.content(P(xx, 574), text(size: 12pt)[#str(h)], anchor: "center")
  }
  for (lab, z) in (("75", 75), ("80", 80), ("85", 85), ("90", 90), ("95", 95)) {
    let yy = fy(z)
    draw.line(P(76, yy), P(85, yy), stroke: 0.9pt + c-ink)
    draw.content(P(68, yy), text(size: 12pt)[#lab], anchor: "east")
  }
  draw.content(P(500, 612), text(size: 12pt)[落锤高度 $h$（mm）], anchor: "center")
  draw.content(P(32, 280), text(size: 12pt, rotate(-90deg, reflow: true)[$z_("r,max")$（mm）]), anchor: "center")

  // 改进代理模型（实线）
  draw.line(P(fx(34.5), fy(75.6)), P(fx(72.8), fy(89.7)), stroke: 1.3pt + c-ink)
  // 计算机模型（虚线）
  draw.line(
    P(fx(35.0), fy(81.3)), P(fx(73.5), fy(91.4)),
    stroke: (paint: c-ink, thickness: 1.1pt, dash: (8pt, 6pt)),
  )

  // 散点（空心圆，按原图分布带与聚集区间生成）
  // 三个聚集高度区：h≈42–46、50–56、58–62、66–72
  let clusters = (35.0, 36.2, 38.5, 41.0, 42.1, 42.8, 43.2, 43.6, 44.0, 44.3, 44.6, 44.9,
    45.3, 45.8, 46.4, 47.2, 48.1, 49.0, 50.2, 50.7, 51.1, 51.5, 51.9, 52.4,
    52.9, 53.3, 53.8, 54.2, 54.7, 55.3, 56.0, 56.8, 57.4, 58.0, 58.6, 59.1,
    59.6, 60.0, 60.5, 61.0, 61.6, 62.3, 63.0, 64.0, 65.2, 66.5, 67.8, 69.0, 70.2, 71.5, 72.6)
  for (i, h) in clusters.enumerate() {
    // 以代理模型线为中心，叠加确定性伪随机偏差（±0.42 mm）
    let jitter = 0.30 * calc.sin(i * 2.37) + 0.16 * calc.sin(i * 5.11 + 1.0)
    let z = 76.0 + 0.358 * (h - 34.8) + jitter
    draw.circle(P(fx(h), fy(z)), radius: 4.6 * u, fill: white, stroke: 1.1pt + c-ink)
  }

  // 标注与引线
  draw.content(P(340, 298), text(size: 11pt)[计算机模型], anchor: "center")
  draw.line(P(428, 308), P(fx(48.0), fy(85.2)), stroke: 0.9pt + c-ink)
  draw.content(P(700, 336), text(size: 11pt)[改进代理模型], anchor: "center")
  draw.line(P(737, 312), P(fx(64.5), fy(85.8)), stroke: 0.9pt + c-ink)
})
