// 表 18.1 图形表示（3/6）：III 型——V 型偏好函数
// 原图：figures/tab18_1_3.png（88×69 px）
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 88
#let H = 69
#let u = 3.2 / W
#set page(width: 3.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, fill: black)
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let lw = 0.9pt
  let st = stroke(paint: black, thickness: lw)
  let xp = 46 // 偏好阈值 p
  draw.line(P(14, 56), P(83, 56), stroke: st, mark: (end: (symbol: ">", fill: black, scale: 0.45)))
  draw.line(P(17, 62), P(17, 6), stroke: st, mark: (end: (symbol: ">", fill: black, scale: 0.45)))
  // 0→p 线性上升：P(d) = d/p；p 之后保持 1
  draw.line(P(17, 56), P(xp, 14), stroke: st)
  draw.line(P(17, 14), P(xp, 14), stroke: (paint: black, thickness: lw, dash: "dashed"))
  draw.line(P(xp, 56), P(xp, 14), stroke: (paint: black, thickness: lw, dash: "dashed"))
  draw.line(P(xp, 14), P(79, 14), stroke: st)
  draw.content(P(7, 56), text(size: 8pt)[0], anchor: "east")
  draw.content(P(9, 14), text(size: 8pt)[1], anchor: "east")
  draw.content(P(11, 7), text(size: 8pt)[P], anchor: "west")
  draw.content(P(9, 61), text(size: 8pt)[0], anchor: "north")
  draw.content(P(xp - 2, 61), text(size: 8pt)[p], anchor: "north")
  draw.content(P(79, 60), text(size: 8pt)[d], anchor: "north")
})
