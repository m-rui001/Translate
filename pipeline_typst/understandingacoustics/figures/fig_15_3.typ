// 图 15.3：锯齿状稀疏波的传播方向（箭头示波阵面移动方向，虚线为参考高度）
#set page(width: 14cm, height: 5.47cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 543
#let H = 212
#let u = 14 / W
// 网格坐标（1080×424）到原图像素坐标的换算
#let P(x, y) = ((x / 2) * u, -(y / 2) * u)
#let ink = luma(20)

#let arr(x0, y0, x1, y1) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: 1.6pt + ink)
  let dx = x1 - x0
  let dy = y1 - y0
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  draw.line(P(x1, y1), P(x1 - ux * 18 + uy * 7, y1 - uy * 18 - ux * 7), stroke: 1.6pt + ink)
  draw.line(P(x1, y1), P(x1 - ux * 18 - uy * 7, y1 - uy * 18 + ux * 7), stroke: 1.6pt + ink)
}

#context canvas({
  draw.rect(P(0, 0), P(1080, 424), fill: white, stroke: none)
  // 虚线基准
  draw.line(P(0, 105), P(1078, 105), stroke: (paint: luma(120), thickness: 1pt, dash: (7pt, 5pt)))
  // 锯齿波折线
  let pts = ((0, 148), (240, 10), (250, 9), (258, 22), (264, 60), (265, 110), (265, 165), (272, 212),
    (300, 208), (350, 195), (400, 180), (450, 155), (500, 118), (538, 95))
  draw.line(..pts.map(((x, y)) => P(x, y)), stroke: 2.2pt + ink)
  // 各段波阵面传播方向箭头
  arr(60, 108, 120, 82)
  arr(170, 50, 230, 32)
  arr(235, 15, 280, 11)
  arr(252, 35, 290, 58)
  arr(258, 82, 290, 92)
  arr(262, 140, 232, 140)
  arr(250, 178, 215, 172)
  arr(520, 138, 475, 127)
  arr(505, 120, 520, 138)
})
