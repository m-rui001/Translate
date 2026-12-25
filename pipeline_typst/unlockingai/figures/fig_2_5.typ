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

  // RNN 单元虚线框
  draw.rect(P(50, 112), P(250, 190), radius: 9pt, fill: none, stroke: (paint: luma(100), thickness: 0.7pt, dash: "dashed"))
  draw.content(P(150, 151), text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt)[RNN], anchor: "center")

  // 输入 x 与输出 y
  arr(150, 242, 150, 192)
  draw.content(P(150, 253), text(size: 11pt)[$x$], anchor: "center")
  arr(150, 110, 150, 54)
  draw.content(P(150, 34), text(size: 11pt)[$y$], anchor: "center")

  // 隐藏状态的循环连接：右侧出、绕上方、左侧回到单元
  draw.line(P(250, 151), P(283, 151), P(283, 85), P(157, 85), stroke: 0.9pt + black)
  // 顶部跨越 y 箭头的小半圆“跳线”
  let hop = ()
  for k in range(13) {
    let a = 180deg * k / 12
    hop.push(P(150 + 7 * calc.cos(a), 85 - 6 * calc.sin(a)))
  }
  draw.line(..hop, stroke: 0.9pt + black)
  draw.line(P(143, 85), P(28, 85), P(28, 151), stroke: 0.9pt + black)
  draw.line(P(28, 151), P(50, 151), stroke: 0.9pt + black, mark: (end: ">", fill: black, scale: 0.55))
  draw.content(P(296, 123), text(size: 11pt)[$h$], anchor: "center")
})
