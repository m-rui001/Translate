// 图 1.2  沿参考线移动框架 (M0, s, x, y)
// 坐标取自原图（103×112 px，y 向下）后按比例放大绘制
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 9cm, height: 9.79cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let W = 103
#let H = 112
#let u = 9 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  // 满幅白底固定包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 参考线（虚线曲线）：过原点向右上弯曲
  draw.line(P(4, 104), P(30, 100), P(55, 93), P(75, 82), P(90, 70), P(102, 60),
    stroke: (paint: black, thickness: 0.6pt, dash: "dashed"))
  // 原点
  draw.circle(P(22, 96), radius: 0.09, fill: black, stroke: none)
  draw.content(P(10, 108), anchor: "center", text(size: 8pt)[$O$])
  // 坐标轴：z 竖直向上，x 向、y 向（斜）
  draw.line(P(22, 96), P(22, 40), stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.55))
  draw.content(P(18, 34), anchor: "center", text(8pt)[$z$])
  draw.line(P(22, 96), P(44, 78), stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.55))
  draw.content(P(48, 76), anchor: "center", text(8pt)[$y$])
  draw.line(P(22, 96), P(50, 94), stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.55))
  draw.content(P(54, 94), anchor: "center", text(8pt)[$x$])
  // 参考线方向（斜向上长箭头）
  draw.line(P(22, 96), P(88, 14), stroke: 0.7pt, mark: (end: "stealth", fill: black, scale: 0.6))
  draw.content(P(60, 38), anchor: "center", text(8pt)[$s$])
  // 移动框架 M0 处的局部走向
  draw.line(P(46, 68), P(80, 26), stroke: 0.6pt, dash: "dashed",
    mark: (end: "stealth", fill: black, scale: 0.55))
  draw.content(P(40, 56), anchor: "center", text(8pt)[$M_0$])
  // 横向偏移虚线
  draw.line(P(22, 60), P(46, 60), stroke: (paint: black, thickness: 0.4pt, dash: "dotted"))
  draw.line(P(46, 60), P(46, 68), stroke: (paint: black, thickness: 0.4pt, dash: "dotted"))
  draw.line(P(22, 84), P(70, 84), stroke: (paint: black, thickness: 0.4pt, dash: "dotted"))
})
