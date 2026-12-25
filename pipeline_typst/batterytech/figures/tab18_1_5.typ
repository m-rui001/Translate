// 表 18.1 图形表示（5/6）：V 型——含无差异的 V 型（线性）偏好函数
// 原图：figures/tab18_1_5.png（87×69 px）
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 87
#let H = 69
#let u = 3.2 / W
#set page(width: 3.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, fill: black)
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let lw = 0.9pt
  let st = stroke(paint: black, thickness: lw)
  let xq = 35
  let xp = 58
  draw.line(P(13, 56), P(82, 56), stroke: st, mark: (end: (symbol: ">", fill: black, scale: 0.45)))
  draw.line(P(16, 62), P(16, 6), stroke: st, mark: (end: (symbol: ">", fill: black, scale: 0.45)))
  // 0→q 保持 0；q→p 线性升至 1；p 之后保持 1
  draw.line(P(16, 56), P(xq, 56), stroke: st)
  draw.line(P(xq, 56), P(xp, 14), stroke: st)
  draw.line(P(16, 14), P(xp, 14), stroke: (paint: black, thickness: lw, dash: "dashed"))
  draw.line(P(xp, 56), P(xp, 14), stroke: (paint: black, thickness: lw, dash: "dashed"))
  draw.line(P(xp, 14), P(78, 14), stroke: st)
  draw.content(P(6, 56), text(size: 8pt)[0], anchor: "east")
  draw.content(P(8, 14), text(size: 8pt)[1], anchor: "east")
  draw.content(P(10, 7), text(size: 8pt)[P], anchor: "west")
  draw.content(P(8, 61), text(size: 8pt)[0], anchor: "north")
  draw.content(P(xq - 2, 61), text(size: 8pt)[q], anchor: "north")
  draw.content(P(xp - 2, 61), text(size: 8pt)[p], anchor: "north")
  draw.content(P(78, 60), text(size: 8pt)[d], anchor: "north")
})
