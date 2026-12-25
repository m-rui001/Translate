// 表 18.1 图形表示（2/6）：II 型——U 型偏好函数
// 原图：figures/tab18_1_2.png（90×72 px）
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 90
#let H = 72
#let u = 3.2 / W
#set page(width: 3.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, fill: black)
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let lw = 0.9pt
  let st = stroke(paint: black, thickness: lw)
  let xq = 47 // 无差异阈值 q
  draw.line(P(15, 59), P(86, 59), stroke: st, mark: (end: (symbol: ">", fill: black, scale: 0.45)))
  draw.line(P(18, 65), P(18, 6), stroke: st, mark: (end: (symbol: ">", fill: black, scale: 0.45)))
  // 0→q 为 0；q 之后跳升为 1
  draw.line(P(18, 59), P(xq, 59), stroke: st)
  draw.line(P(18, 15), P(xq, 15), stroke: (paint: black, thickness: lw, dash: "dashed"))
  draw.line(P(xq, 59), P(xq, 15), stroke: (paint: black, thickness: lw, dash: "dashed"))
  draw.line(P(xq, 15), P(82, 15), stroke: st)
  draw.content(P(8, 59), text(size: 8pt)[0], anchor: "east")
  draw.content(P(10, 15), text(size: 8pt)[1], anchor: "east")
  draw.content(P(12, 7), text(size: 8pt)[P], anchor: "west")
  draw.content(P(9, 64), text(size: 8pt)[0], anchor: "north")
  draw.content(P(xq - 2, 64), text(size: 8pt)[q], anchor: "north")
  draw.content(P(82, 63), text(size: 8pt)[d], anchor: "north")
})
