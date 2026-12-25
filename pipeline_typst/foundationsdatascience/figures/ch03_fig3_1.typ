// 图 3.1：最小化点到直线的距离平方等价于最大化投影平方
#set page(width: 16cm, height: 5.23cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1832.0
#let PH = 599.0
#let u = 16cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(15, 80), P(15, 578), stroke: 1.0pt)
  draw.line(P(15, 578), P(1050, 578), stroke: 1.0pt)

  // 向量 v（沿斜线方向的箭头）
  draw.line(P(15, 578), P(1020, 255), stroke: 1.1pt, mark: (end: "stealth", fill: black))

  // 点到直线的连线 a_i
  let A = (733, 110)
  let Foot = (768, 368)
  draw.line(P(15, 578), P(A.at(0), A.at(1)), stroke: 1.1pt)
  draw.line(P(A.at(0), A.at(1)), P(Foot.at(0), Foot.at(1)), stroke: 1.1pt)

  // 直角标记
  draw.line(P(752, 350), P(772, 342), stroke: 0.9pt)
  draw.line(P(772, 342), P(762, 324), stroke: 0.9pt)

  // 标签 a_i、v
  draw.content(P(733, 66), anchor: "center", text(size: 14pt)[$bold(a)_i$])
  draw.content(P(1120, 245), anchor: "center", text(size: 14pt)[$bold(v)$])

  // dist_i 与箭头
  draw.content(P(895, 212), anchor: "center", text(size: 14pt)[$"距离"_i$])
  draw.line(P(850, 212), P(795, 212), stroke: 0.9pt, mark: (end: "stealth", fill: black, scale: 0.7))

  // proj_i 与箭头（指向斜线）
  draw.content(P(468, 528), anchor: "center", text(size: 14pt)[$"投影"_i$])
  draw.line(P(455, 500), P(445, 445), stroke: 0.9pt, mark: (end: "stealth", fill: black, scale: 0.7))

  // 右侧公式文字
  draw.content(P(1120, 45), anchor: "north", text(size: 13pt)[最小化 $sum_i "距离"_i^2$ 等价于])
  draw.content(P(1095, 125), anchor: "north", text(size: 13pt)[最大化 $sum_i "投影"_i^2$])
})
