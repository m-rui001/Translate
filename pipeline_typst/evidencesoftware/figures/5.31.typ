// 图 5.31　测试/设计/代码工作量三元分布（青色与红色两组项目）
#import "kit_es.typ": *

#let W = 678
#let H = 616
#escanvas(W, H, 9cm, (P, u) => {
  // 等边三角形（测试/设计/代码），顶点像素坐标取自原图
  draw.line(P(344, 66), P(66, 548), P(621, 548), close: true, stroke: (paint: black, thickness: 2.4pt))
  // 三条内部参考轴：蓝（测试轴）、粉（设计轴）、绿（代码轴）
  draw.line(P(344, 66), P(344, 548), stroke: (paint: rgb("#99b4e0"), thickness: 2.0pt))
  draw.line(P(66, 548), P(481, 307), stroke: (paint: rgb("#e0a0b0"), thickness: 2.0pt))
  draw.line(P(205, 307), P(621, 548), stroke: (paint: rgb("#8fc08f"), thickness: 2.0pt))
  draw.line(P(344, 186.5), P(334, 186.5), stroke: (paint: rgb("#99b4e0"), thickness: 2.0pt))
  draw.line(P(344, 307.0), P(334, 307.0), stroke: (paint: rgb("#99b4e0"), thickness: 2.0pt))
  draw.line(P(344, 427.5), P(334, 427.5), stroke: (paint: rgb("#99b4e0"), thickness: 2.0pt))
  draw.line(P(169.8, 487.8), P(163.8, 493.8), stroke: (paint: rgb("#e0a0b0"), thickness: 2.0pt))
  draw.line(P(273.5, 427.5), P(267.5, 433.5), stroke: (paint: rgb("#e0a0b0"), thickness: 2.0pt))
  draw.line(P(377.2, 367.2), P(371.2, 373.2), stroke: (paint: rgb("#e0a0b0"), thickness: 2.0pt))
  draw.line(P(309.0, 367.2), P(316.0, 361.2), stroke: (paint: rgb("#8fc08f"), thickness: 2.0pt))
  draw.line(P(413.0, 427.5), P(420.0, 421.5), stroke: (paint: rgb("#8fc08f"), thickness: 2.0pt))
  draw.line(P(517.0, 487.8), P(524.0, 481.8), stroke: (paint: rgb("#8fc08f"), thickness: 2.0pt))
  T(P, 344, 34, "测试", size: 9.5, anchor: "center", fill: rgb("#0000e0"))
  T(P, 60, 592, "设计", size: 9.5, anchor: "center", fill: rgb("#e00000"))
  T(P, 627, 592, "代码", size: 9.5, anchor: "center", fill: rgb("#00b000"))
  for p in ((233.2, 338.6), (297.4, 416.2), (329.5, 448.5), (347.5, 339.3), (355.4, 424.5), (355.5, 239.5), (359.5, 345.5), (367.5, 370.5), (375.5, 469.5), (390.4, 372.5)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#00ffff"), size: 8, width: 2.2) }
  for p in ((259.6, 386.6), (315.5, 272.5), (367.5, 451.5), (375.5, 487.5), (383.4, 404.4), (388.6, 430.1), (388.7, 293.7), (410.2, 433.6), (437.5, 387.4), (440.5, 450.8)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#e00000"), size: 8, width: 2.2) }
})
