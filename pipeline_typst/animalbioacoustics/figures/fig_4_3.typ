// 图 4.3 频率轮廓（frequency contour）术语示意：起始/终止频率、局部极值、拐点与阶跃
#set page(width: 10.5cm, height: 8.26cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 562
#let H = 442
#let u = 10.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let red = rgb("#d02020")
#let green = rgb("#1f8a2a")
#let purple = rgb("#7a1a8a")
#let blue = rgb("#1f4fc0")

// 箭头
#let arrow(x0, y0, x1, y1, col, thick: 1.6pt) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: thick + col)
  let dx = x1 - x0
  let dy = y1 - y0
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  let h = 9
  let w = 5
  draw.line(..(P(x1, y1), P(x1 - ux * h - uy * w, y1 - uy * h + ux * w), P(x1 - ux * h + uy * w, y1 - uy * h - ux * w)), close: true, fill: col, stroke: none)
}

// 拐点叉号
#let cross(x, y, s: 10) = {
  draw.line(P(x - s, y - s), P(x + s, y + s), stroke: 3.2pt + white)
  draw.line(P(x - s, y + s), P(x + s, y - s), stroke: 3.2pt + white)
  draw.line(P(x - s, y - s), P(x + s, y + s), stroke: 1.8pt + purple)
  draw.line(P(x - s, y + s), P(x + s, y - s), stroke: 1.8pt + purple)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(45, 30), P(45, 385), stroke: 1.3pt + ink)
  draw.line(..(P(45, 30), P(37, 46), P(53, 46)), close: true, fill: ink, stroke: none)
  draw.line(P(45, 385), P(548, 385), stroke: 1.3pt + ink)
  draw.line(..(P(548, 385), P(532, 377), P(532, 393)), close: true, fill: ink, stroke: none)
  draw.content(P(18, (30 + 385) / 2), anchor: "center", text(size: 13pt, fill: ink, rotate(-90deg, reflow: true)[Frequency [Hz]]))
  draw.content(P(310, 420), anchor: "center", text(size: 13pt, fill: ink)[Time [s]])

  // 主频率轮廓曲线（两峰一谷后接阶跃）
  let c1 = ((78, 248), (95, 232), (112, 198), (125, 168), (138, 148), (150, 146), (162, 158), (175, 190), (190, 232), (205, 275), (220, 315), (236, 342), (252, 355), (266, 356), (280, 342), (296, 312), (310, 268), (324, 218), (338, 168), (350, 128), (362, 102), (376, 88), (390, 86), (402, 96), (414, 126), (426, 180), (438, 240), (450, 292), (462, 322), (474, 332), (486, 320), (496, 292))
  draw.line(..c1.map(((x, y)) => P(x, y)), stroke: 4.8pt + luma(40))
  // 阶跃后的短段（右侧断开的斜线）
  draw.line(P(510, 236), P(540, 172), stroke: 4.8pt + luma(40))

  // 起点/终点频率（红色箭头）
  arrow(55, 258, 76, 250, red)
  draw.content(P(64, 292), anchor: "center", text(size: 12pt, fill: red)[起点])
  draw.content(P(64, 320), anchor: "center", text(size: 12pt, fill: red)[频率])
  arrow(530, 170, 548, 148, red)
  draw.content(P(500, 82), anchor: "center", text(size: 12pt, fill: red)[终点])
  draw.content(P(500, 112), anchor: "center", text(size: 12pt, fill: red)[频率])

  // 局部极大/极小（绿色箭头）
  // 第一个局部极大
  arrow(135, 98, 148, 138, green)
  draw.content(P(148, 62), anchor: "center", text(size: 12pt, fill: green)[局部])
  draw.content(P(148, 88), anchor: "center", text(size: 12pt, fill: green)[最大值])
  // 局部极小
  arrow(248, 408, 263, 368, green)
  draw.content(P(295, 385), anchor: "center", text(size: 12pt, fill: green)[局部])
  draw.content(P(295, 412), anchor: "center", text(size: 12pt, fill: green)[最小值])
  // 第二个局部极大（最高峰）
  arrow(372, 42, 380, 76, green)
  draw.content(P(430, 38), anchor: "center", text(size: 12pt, fill: green)[局部])
  draw.content(P(430, 64), anchor: "center", text(size: 12pt, fill: green)[最大值])
  // 右侧局部极小
  arrow(485, 372, 478, 338, green)
  draw.content(P(520, 372), anchor: "center", text(size: 12pt, fill: green)[局部])
  draw.content(P(520, 398), anchor: "center", text(size: 12pt, fill: green)[最小值])

  // 最大频率 / 最小频率（红色箭头）
  arrow(376, 60, 322, 88, red)
  draw.content(P(240, 72), anchor: "center", text(size: 12pt, fill: red)[最大值])
  draw.content(P(240, 100), anchor: "center", text(size: 12pt, fill: red)[频率])
  arrow(210, 352, 258, 354, red)
  draw.content(P(130, 348), anchor: "center", text(size: 12pt, fill: red)[最小值])
  draw.content(P(130, 376), anchor: "center", text(size: 12pt, fill: red)[频率])

  // 阶跃（蓝色箭头）
  arrow(548, 252, 510, 236, blue)
  draw.content(P(520, 274), anchor: "center", text(size: 12pt, fill: blue)[步长])

  // 拐点（紫色叉号）
  cross(152, 202)
  cross(282, 270)
  cross(456, 182)
  cross(508, 116)
  // 图例
  cross(380, 400, s: 7)
  draw.content(P(396, 396), anchor: "west", text(size: 12pt, fill: purple)[：拐点])
  draw.content(P(396, 424), anchor: "west", text(size: 12pt, fill: purple)[点])
})
