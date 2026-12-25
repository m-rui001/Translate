// 图 12.10　数据处理流水线（形态学分析与高级流水线）
// 输入（Pre-processing、NDVI）→ 直方图 → KDE → 极值/极小值 → 输出（K-Means / K-Medians / KDE threshold），
// 另有 NDVI 影像经 Canny 边缘检测、边界膨胀、Otsu 阈值组成的 Advanced pipeline。
#set page(width: 15cm, height: 15cm * 634 / 1382, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1382
#let H = 634
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#let box(x1, y1, x2, y2, body, fill: luma(190)) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: fill, stroke: 0.9pt + luma(25))
  draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: 7.6pt, fill: luma(20), body))
}
// 灰色粗箭头
#let thick(a, b, w: 14) = {
  draw.line(a, b, stroke: w * u * 1cm + luma(150), mark: (end: "stealth"))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 列标题栏
  box(10, 18, 235, 62, [Input], fill: luma(200))
  box(290, 18, 540, 62, [Morphological analysis], fill: luma(200))
  box(640, 18, 1070, 62, [Output], fill: luma(200))

  // 虚线框：左上 Pre-processing / NDVI
  draw.rect(P(18, 105), P(235, 300), fill: none, stroke: 0.8pt + luma(140), dash: (3pt, 2pt))
  box(38, 120, 215, 165, [Pre-processing])
  box(38, 185, 215, 232, [NDVI])
  // 向下粗箭头到 Histograms
  thick(P(126, 238), P(126, 345))
  box(35, 342, 225, 388, [Histograms])
  box(35, 435, 225, 480, [NDVI images])

  // Histograms → 向右 → 向上 → KDE
  thick(P(225, 365), P(290, 365))
  thick(P(318, 365), P(318, 260))
  box(276, 210, 360, 255, [KDE])

  // KDE 右侧大括号（示意）
  draw.line(P(365, 190), P(390, 190), P(390, 330), P(365, 330), stroke: 0.8pt + luma(80))
  draw.line(P(390, 260), P(415, 260), stroke: 0.8pt + luma(80))

  // 三行极值/极小值
  box(430, 165, 610, 222, [Maxima])
  box(430, 240, 610, 302, [Maxima \ positions])
  box(430, 325, 610, 385, [Minima])

  // 极值 → 输出
  thick(P(610, 194), P(662, 194))
  thick(P(610, 271), P(662, 271))
  thick(P(610, 355), P(662, 355))
  box(665, 165, 830, 222, [K-Means])
  box(665, 240, 830, 302, [K-Medians])
  box(665, 325, 830, 385, [KDE \ threshold])

  // 高级流水线虚线框
  draw.rect(P(430, 418), P(1072, 590), fill: none, stroke: 0.8pt + luma(140), dash: (3pt, 2pt))
  draw.content(P(750, 445), text(size: 7.0pt, fill: luma(30))[Advanced pipeline])
  box(456, 470, 606, 565, [Canny Edge \ Detection])
  box(626, 470, 780, 565, [Border \ dilation])
  box(800, 470, 954, 565, [Otsu \ threshold])
  // NDVI images → Advanced pipeline
  thick(P(225, 458), P(440, 458))
  // KDE threshold → Advanced pipeline
  thick(P(750, 385), P(750, 435))
  // 虚线框内流程箭头
  for xx in (606, 780, 954) {
    draw.line(P(xx + 2, 518), P(xx + 18, 518), stroke: 1.4pt + luma(60), mark: (end: "stealth"))
  }
})
