// 图 9-1　音乐起源相关论文数量随年份变化（CeTZ 重绘）
// 原图为 2000—2015 年逐年柱状图，灰色柱体 + 黑色描边。
// 坐标从原图像素量取：x 像素 60 为纵轴，204 为 0 值基线，3 为 6000 刻度。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 11cm, height: 264 / 395 * 11cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let W = 395
#let H = 264
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)

// 柱体：年份 → 原图量取的柱顶 y 像素（值 = (204 - y) * 6000 / 201）
#let bars = (
  (2000, 173), (2001, 172), (2002, 165), (2003, 153),
  (2004, 155), (2005, 134), (2006, 120), (2007, 101),
  (2008, 89), (2009, 79), (2010, 84), (2011, 52),
  (2012, 23), (2013, 8), (2014, 8), (2015, 26),
)
// 原图量取的柱边界 x 像素
#let edges = (67, 87, 107, 126, 146, 166, 185, 205, 225, 244, 264, 284, 303, 323, 343, 362, 382)
#let base = 204
#let axis-x = 60

#context canvas({
  import draw: *
  // 白色满幅底板，固定包围盒
  rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 柱体（灰色填充、细黑描边）
  for i in range(16) {
    let (yr, top) = bars.at(i)
    rect(P(edges.at(i), top), P(edges.at(i + 1), base), fill: rgb("#cfcfcf"), stroke: 0.55pt + black)
  }

  // 坐标轴
  line(P(axis-x, 3), P(axis-x, base), stroke: 0.7pt + black)
  line(P(axis-x, base), P(383, base), stroke: 0.7pt + black)

  // 纵轴主刻度（0、2000、4000、6000）与次刻度（1000、3000、5000）
  for (y, lab) in ((3, "6,000"), (70, "4,000"), (137, "2,000"), (204, "0")) {
    line(P(axis-x - 7, y), P(axis-x, y), stroke: 0.7pt + black)
    content(P(axis-x - 10, y), anchor: "east", text(size: 8.4pt, fill: black, lab))
  }
  for y in (36, 103, 170) {
    line(P(axis-x - 4, y), P(axis-x, y), stroke: 0.7pt + black)
  }

  // 纵轴标题（旋转 90°）
  content(P(12, 103), anchor: "center", angle: -90deg, text(size: 9pt)[文章数量])

  // 横轴年份标签（竖排）
  for i in range(16) {
    let (yr, _) = bars.at(i)
    let cx = (edges.at(i) + edges.at(i + 1)) / 2
    content(P(cx, base + 4), anchor: "north", angle: -90deg, text(size: 8pt)[#yr])
  }

  // 横轴标题
  content(P(225, 255), anchor: "center", text(size: 9pt)[发表年份])
})
