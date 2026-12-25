// =====================================================================
// 图 7.19 —— 两个句子及其依存关系表示（依存总长度 6 / 7）
// 原图：figures/7.19.png（584×527 px）
// 青色弧线连接有依存关系的词，红色数字为依存距离（弧长）。
// 上句总长度 = 6（1+1+1+3）；下句总长度 = 7（1+1+2+3）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 9.0
#let u = W / 584
#set page(width: W*1cm, height: 527 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let CY = rgb("#00E5E5")
#let RD = rgb("#FF0000")
#let K = rgb("#000000")

// 词：(x, y, 文本)
#let words1 = ((45,100,"John"),(160,100,"投掷"),(288,100,"外部"),(406,100,"the"),(525,100,"垃圾"))
#let words2 = ((45,370,"John"),(160,370,"投掷"),(290,370,"the"),(420,370,"垃圾"),(540,370,"外部"))

#context canvas({
  draw.rect(P(0, 0), P(584, 527), fill: white, stroke: none)
  // 上句：词
  for (x, y, t) in words1 { draw.content(P(x, y), [#t], anchor: "center") }
  // 上句：依存弧（贝塞尔曲线）
  draw.bezier(P(140, 88), P(50, 78), P(105, 60), P(70, 55), stroke: 2pt + CY)
  draw.bezier(P(175, 110), P(285, 112), P(205, 145), P(265, 150), stroke: 2pt + CY)
  draw.bezier(P(292, 112), P(520, 112), P(330, 210), P(460, 225), stroke: 2.4pt + CY)
  draw.bezier(P(510, 86), P(410, 70), P(490, 55), P(430, 48), stroke: 2pt + CY)
  // 上句：距离数字
  for (x, y, t) in ((100,38,"1"),(238,163,"1"),(360,228,"3"),(480,42,"1")) {
    draw.content(P(x, y), text(fill: RD, size: 12pt)[#t], anchor: "center")
  }

  // 下句：词
  for (x, y, t) in words2 { draw.content(P(x, y), [#t], anchor: "center") }
  // 下句：依存弧
  draw.bezier(P(140, 358), P(50, 348), P(105, 330), P(70, 325), stroke: 2pt + CY)
  draw.bezier(P(345, 352), P(412, 348), P(360, 320), P(395, 318), stroke: 2pt + CY)
  draw.bezier(P(170, 382), P(410, 390), P(200, 438), P(360, 445), stroke: 2.2pt + CY)
  draw.bezier(P(176, 390), P(528, 392), P(230, 495), P(470, 500), stroke: 2.6pt + CY)
  // 下句：距离数字
  for (x, y, t) in ((100,308,"1"),(358,302,"1"),(290,442,"2"),(370,478,"3")) {
    draw.content(P(x, y), text(fill: RD, size: 12pt)[#t], anchor: "center")
  }
})
