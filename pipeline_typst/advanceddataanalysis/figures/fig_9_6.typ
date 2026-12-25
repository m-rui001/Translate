// 图 9.6：线性函数 b(x)（斜率与截距为示意）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上为原点，y 向下），便于逐点核对原图
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 13cm, height: 4.66cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let u = 13cm / 809
#let P(x, y) = (x * u, -y * u)   // 像素坐标 → 画布坐标
#let ink = rgb("#000000")
#let gray = rgb("#7f7f7f")
#let blue = rgb("#0000ff")
#let red = rgb("#ff0000")
#let white = rgb("#ffffff")

#context canvas({
  // 满幅白色底板，固定包围盒
  draw.rect(P(0, 0), P(809, 290), fill: white, stroke: none)
  draw.rect(P(106, 9), P(800, 244), fill: none, stroke: (paint: ink, thickness: 1.1pt))
  draw.line(P(132, 244), P(132, 251), stroke: (paint: ink, thickness: 1.0pt))
  draw.content(P(132, 254), anchor: "north", text(size: 10pt, fill: ink)[0.0])
  draw.line(P(241, 244), P(241, 251), stroke: (paint: ink, thickness: 1.0pt))
  draw.content(P(241, 254), anchor: "north", text(size: 10pt, fill: ink)[0.5])
  draw.line(P(350, 244), P(350, 251), stroke: (paint: ink, thickness: 1.0pt))
  draw.content(P(350, 254), anchor: "north", text(size: 10pt, fill: ink)[1.0])
  draw.line(P(459, 244), P(459, 251), stroke: (paint: ink, thickness: 1.0pt))
  draw.content(P(459, 254), anchor: "north", text(size: 10pt, fill: ink)[1.5])
  draw.line(P(568, 244), P(568, 251), stroke: (paint: ink, thickness: 1.0pt))
  draw.content(P(568, 254), anchor: "north", text(size: 10pt, fill: ink)[2.0])
  draw.line(P(677, 244), P(677, 251), stroke: (paint: ink, thickness: 1.0pt))
  draw.content(P(677, 254), anchor: "north", text(size: 10pt, fill: ink)[2.5])
  draw.line(P(786, 244), P(786, 251), stroke: (paint: ink, thickness: 1.0pt))
  draw.content(P(786, 254), anchor: "north", text(size: 10pt, fill: ink)[3.0])
  draw.line(P(99, 200), P(106, 200), stroke: (paint: ink, thickness: 1.0pt))
  draw.content(P(92, 200), anchor: "east", text(size: 10pt, fill: ink, [0.5]))
  draw.line(P(99, 135), P(106, 135), stroke: (paint: ink, thickness: 1.0pt))
  draw.content(P(92, 135), anchor: "east", text(size: 10pt, fill: ink, [1.0]))
  draw.line(P(99, 70), P(106, 70), stroke: (paint: ink, thickness: 1.0pt))
  draw.content(P(92, 70), anchor: "east", text(size: 10pt, fill: ink, [1.5]))
  draw.content(P(453, 282), anchor: "north", text(size: 11pt, fill: ink)[x])
  draw.content(P(34, 130), anchor: "center", text(size: 11pt, fill: ink, rotate(-90deg, reflow: true)[b(x)]))
  draw.line(P(106, 230), P(800, 30), stroke: (paint: ink, thickness: 1.4pt))
})
