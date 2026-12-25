// 图 5.32　测试/设计/代码工作量三元分布（按项目类别着色）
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
  for p in ((367.5, 334.5), (476.5, 411.5), (492.5, 526.5), (509.5, 417.5), (546.9, 522.4)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#e00000"), size: 8, width: 2.2) }
  for p in ((257.2, 371.4), (332.6, 356.6)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#8000ff"), size: 8, width: 2.2) }
  for p in ((397.7, 353.5), (437.5, 389.2), (481.5, 472.9), (486.8, 467.0), (487.5, 385.2), (488.5, 441.5), (513.8, 477.2), (526.5, 429.5)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#80ff00"), size: 8, width: 2.2) }
  for p in ((276.6, 356.4), (321.5, 337.5), (328.4, 363.5)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#00ffff"), size: 8, width: 2.2) }
})
