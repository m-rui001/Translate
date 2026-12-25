// 图 12.8　“港口分类器”神经网络所用记录示例
// 左：有标签航次（训练集），沿西海岸分布多个到港记录；右：到达港缺失、待预测的航次（ITGOA → ITOLB）。
#set page(width: 15cm, height: 15cm * 721 / 1365, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1365
#let H = 721
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#let mainland = ((12,24),(20,12),(34,8),(46,12),(58,8),(70,12),(80,20),(82,30),(74,38),(80,48),(86,60),(80,72),(86,86),(92,98),(86,112),(92,126),(88,140),(78,148),(70,142),(72,128),(64,112),(56,96),(48,80),(42,64),(34,52),(24,44),(14,38),(8,30))
#let sicily = ((58,146),(72,143),(80,152),(78,164),(64,168),(55,158))
#let sardinia = ((16,88),(26,86),(30,100),(28,116),(20,124),(14,112),(12,98))
#let italy(ox, oy, s) = {
  for poly in (mainland, sicily, sardinia) {
    let pts = ()
    for (x, y) in poly { pts.push(P(ox + x * s, oy + y * s)) }
    draw.line(..pts, close: true, fill: white, stroke: 1.3pt + luma(15))
  }
}
#let port(x, y) = {
  draw.circle(P(x, y), radius: 10.5 * u, fill: luma(20), stroke: none)
  draw.circle(P(x, y), radius: 4 * u, fill: white, stroke: none)
  draw.line(P(x - 7, y), P(x + 7, y), stroke: 1.0pt + white)
  draw.line(P(x, y - 7), P(x, y + 7), stroke: 1.0pt + white)
}
// 水滴形定位标记（向下尖）
#let pin(x, y, col) = {
  draw.circle(P(x, y - 10), radius: 10 * u, fill: col, stroke: none)
  draw.line(P(x - 9, y - 4), P(x, y + 12), P(x + 9, y - 4), close: true, fill: col, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 左图：带标签记录 ----------
  draw.content(P(210, 26), text(size: 10.5pt, weight: "bold", fill: luma(15))[Labelled records (training set)])
  italy(30, 50, 3.1)
  let p1 = (80, 165)
  let p2 = (78, 310)
  let p3 = (150, 305)
  let p4 = (500, 190)
  // 港口（黑圆）
  port(80, 165)
  port(78, 310)
  port(150, 305)
  port(500, 190)
  draw.content(P(48, 112), text(size: 9.6pt, weight: "bold", fill: luma(15))[ITGOA])
  draw.content(P(150, 320), text(size: 9.6pt, weight: "bold", fill: luma(15))[ITOLB])
  draw.content(P(500, 158), text(size: 9.6pt, weight: "bold", fill: luma(15))[ITCVV])
  // 西海岸航次记录（黑白水滴标记）
  let pins = (
    (95, 200, luma(20)), (120, 245, luma(20)), (150, 270, luma(20)), (180, 240, luma(20)),
    (205, 275, luma(20)), (230, 305, luma(20)), (258, 285, luma(20)), (135, 195, luma(20)),
  )
  for (x, y, c) in pins { pin(x, y, c) }

  // ---------- 右图：缺失港口待预测 ----------
  draw.content(P(880, 26), text(size: 10.5pt, weight: "bold", fill: luma(15))[Missing ports (to predict)])
  italy(700, 55, 3.1)
  port(752, 170)
  port(752, 322)
  port(810, 312)
  port(980, 225)
  draw.content(P(715, 112), text(size: 9.6pt, weight: "bold", fill: luma(15))[ITGOA])
  draw.content(P(760, 345), text(size: 9.6pt, weight: "bold", fill: luma(15))[ITOLB])
  draw.content(P(955, 185), text(size: 9.6pt, weight: "bold", fill: luma(15))[ITCVV])
  // 三个灰色缺失标记
  for yy in (225, 262, 298) { pin(768, yy, luma(150)) }
})
