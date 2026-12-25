// =====================================================================
// 图 2.5  RNN 基本结构（带隐藏状态 h 的简化表示）
// 原图：fig_2_5.png（324×269 px）。按像素坐标重绘。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 9
#let u = W / 324
#let H = 269
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")

#canvas({
  draw.rect(P(0, 0), P(324, 269), fill: white, stroke: none)
  let arr(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: 0.9pt + black, mark: (end: ">", fill: black, scale: 0.55))
  // 输入层 x
  draw.circle(P(52, 200), radius: 16 * u, fill: white, stroke: 0.9pt + black)
  draw.content(P(52, 200), text(size: 10pt)[$x$], anchor: "center")
  draw.content(P(52, 240), text(size: 9pt)[输入], anchor: "center")
  // 隐藏层 h
  draw.circle(P(162, 150), radius: 18 * u, fill: white, stroke: 0.9pt + black)
  draw.content(P(162, 150), text(size: 10pt)[$h$], anchor: "center")
  draw.content(P(162, 196), text(size: 9pt)[隐藏层], anchor: "center")
  // 输出层 y
  draw.circle(P(272, 100), radius: 16 * u, fill: white, stroke: 0.9pt + black)
  draw.content(P(272, 100), text(size: 10pt)[$y$], anchor: "center")
  draw.content(P(272, 64), text(size: 9pt)[输出], anchor: "center")
  // 连接：x→h，h→y
  arr(68, 190, 140, 160)
  arr(182, 140, 252, 108)
  // h 的自回归（时间步展开到自身）
  draw.line(P(150, 130), P(130, 80), P(180, 80), P(162, 112), stroke: 0.9pt + black)
  draw.content(P(155, 66), text(size: 8pt)[$h_(t-1)$], anchor: "center")
  draw.content(P(155, 105), text(size: 7pt)[循环], anchor: "center")
  // 顶部整体框（原图为虚线框表示 RNN 单元）
  draw.rect(P(110, 36), P(214, 116), fill: none, stroke: (paint: luma(120), thickness: 0.6pt, dash: "dashed"), radius: 6pt)
})
