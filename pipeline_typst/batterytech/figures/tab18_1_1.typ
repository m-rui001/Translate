// 表 18.1 图形表示（1/6）：I 型——常规型偏好函数
// 原图：figures/tab18_1_1.png（87×68 px）
// 坐标直接沿用原图像素（左上原点，y 向下），由 P(x, y) 换算。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 87
#let H = 68
#let u = 3.2 / W
#set page(width: 3.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, fill: black)
#let P(x, y) = (x * u, -y * u)

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let lw = 0.9pt
  let st = stroke(paint: black, thickness: lw)
  // 坐标轴（带箭头）
  draw.line(P(16, 55), P(83, 55), stroke: st, mark: (end: (symbol: ">", fill: black, scale: 0.45)))
  draw.line(P(19, 61), P(19, 6), stroke: st, mark: (end: (symbol: ">", fill: black, scale: 0.45)))
  // 常规准则：d > 0 时 P(d) = 1，d < 0 时 P(d) = 0
  draw.line(P(19, 16), P(78, 16), stroke: st)
  draw.line(P(19, 55), P(19, 16), stroke: (paint: black, thickness: lw, dash: "dashed"))
  // 轴标
  draw.content(P(5, 55), text(size: 8pt)[0], anchor: "east")
  draw.content(P(7, 16), text(size: 8pt)[1], anchor: "east")
  draw.content(P(10, 7), text(size: 8pt)[P], anchor: "west")
  draw.content(P(79, 59), text(size: 8pt)[d], anchor: "north")
})
