// 图 12.5：静态壁包裹周期 Euclidean 时间方向的示意图（定性重绘）
#set page(width: 12cm, height: (12 * 291 / 584) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 584
#let H = 291
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 黄色雪茄形胃肠体（蓝黑轮廓）与周期性时间方向
  draw.catmull(P(60, 120), P(100, 65), P(230, 45), P(380, 55), P(470, 80), P(520, 120), P(470, 160), P(380, 185), P(230, 195), P(100, 175), P(60, 120), stroke: 1.2pt + ink, close: true)
  // 内部着色（浅黄）
  draw.catmull(P(100, 120), P(130, 85), P(250, 72), P(380, 80), P(450, 105), P(470, 120), P(450, 140), P(380, 160), P(250, 168), P(130, 155), P(100, 120), stroke: 1pt + ink, close: true, fill: rgb("#f6e8a8"))
  // 气泡壁：黑色粗曲线与红色虚线闭合圆
  draw.catmull(P(150, 60), P(120, 100), P(118, 120), P(130, 145), P(180, 180), stroke: 2pt + ink)
  draw.catmull(P(330, 50), P(360, 85), P(368, 120), P(360, 155), P(330, 190), stroke: 2pt + ink)
  draw.catmull(P(150, 60), P(240, 25), P(330, 50), P(360, 85), P(368, 120), stroke: (paint: red, thickness: 1.2pt, dash: "dashed"))
  // 上下左右箭头
  draw.line(P(300, 235), P(300, 200), stroke: 1.2pt + ink, mark: (end: (symbol: ">", fill: ink)))
  draw.content(P(310, 225), anchor: "west", text(size: 10pt)[$tau$])
  draw.line(P(520, 120), P(560, 120), stroke: 1.2pt + ink, mark: (end: (symbol: ">", fill: ink)))
  draw.content(P(565, 120), anchor: "west", text(size: 10pt)[$r$])
  draw.content(P(240, 115), text(size: 12pt)[S])
  draw.content(P(400, 115), text(size: 12pt)[BH])
  draw.content(P(220, 240), text(size: 10pt)[periodic Euclidean time])
})
