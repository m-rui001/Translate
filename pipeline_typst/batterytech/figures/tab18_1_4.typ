// 表 18.1 图形表示（4/6）：IV 型——水平型偏好函数
// 原图：figures/tab18_1_4.png（89×70 px）
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 89
#let H = 70
#let u = 3.2 / W
#set page(width: 3.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, fill: black)
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let lw = 0.9pt
  let st = stroke(paint: black, thickness: lw)
  let xq = 37
  let xp = 61
  draw.line(P(14, 57), P(85, 57), stroke: st, mark: (end: (symbol: ">", fill: black, scale: 0.45)))
  draw.line(P(17, 63), P(17, 6), stroke: st, mark: (end: (symbol: ">", fill: black, scale: 0.45)))
  // q 处由 0 升至 1/2，p 处由 1/2 升至 1
  draw.line(P(17, 57), P(xq, 57), stroke: st)
  draw.line(P(xq, 57), P(xq, 29), stroke: (paint: black, thickness: lw, dash: "dashed"))
  draw.line(P(xq, 29), P(xp, 29), stroke: st)
  draw.line(P(xp, 29), P(xp, 14), stroke: (paint: black, thickness: lw, dash: "dashed"))
  draw.line(P(xp, 14), P(82, 14), stroke: st)
  draw.line(P(17, 29), P(xq, 29), stroke: (paint: black, thickness: lw, dash: "dashed"))
  draw.line(P(17, 14), P(xp, 14), stroke: (paint: black, thickness: lw, dash: "dashed"))
  draw.content(P(7, 57), text(size: 8pt)[0], anchor: "east")
  draw.content(P(9, 14), text(size: 8pt)[1], anchor: "east")
  draw.content(P(7, 29), text(size: 6.5pt)[1/2], anchor: "east")
  draw.content(P(11, 7), text(size: 8pt)[P], anchor: "west")
  draw.content(P(9, 62), text(size: 8pt)[0], anchor: "north")
  draw.content(P(xq - 2, 62), text(size: 8pt)[q], anchor: "north")
  draw.content(P(xp - 2, 62), text(size: 8pt)[p], anchor: "north")
  draw.content(P(82, 61), text(size: 8pt)[d], anchor: "north")
})
