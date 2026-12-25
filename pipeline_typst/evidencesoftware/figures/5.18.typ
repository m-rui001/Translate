// 图 5.18　15 个项目的估计工作量（百万美元，横轴为项目）
#import "kit_es.typ": *

#let W = 752
#let H = 763
#escanvas(W, H, 10cm, (P, u) => {
  draw.line(P(158, 705), P(735, 705), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(158, 705), P(158, 15), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(158, 705.0), P(164, 705.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 152, 705.0, "0", size: 8.5, anchor: "east")
  draw.line(P(158, 550.0), P(164, 550.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 152, 550.0, "0.5", size: 8.5, anchor: "east")
  draw.line(P(158, 395.0), P(164, 395.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 152, 395.0, "1.0", size: 8.5, anchor: "east")
  draw.line(P(158, 240.0), P(164, 240.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 152, 240.0, "1.5", size: 8.5, anchor: "east")
  draw.line(P(158, 85.0), P(164, 85.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 152, 85.0, "2.0", size: 8.5, anchor: "east")
  TY(P, 50, 330, "估计值（百万美元）", size: 11)
  for p in ((179.5, 598.0), (228.0, 546.5), (276.7, 536.0), (325.5, 500.0), (374.1, 438.9), (422.5, 359.4), (471.5, 340.5), (520.0, 333.2), (568.6, 300.6), (617.3, 297.0), (666.0, 94.2), (714.5, 38.1)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#d06040"), size: 14, width: 3.6) }
  draw.content(P(178, 640), anchor: "center", text(size: 28pt, rotate(-30deg, reflow: true)[Farr-Z]))
  draw.content(P(243, 640), anchor: "center", text(size: 28pt, rotate(-30deg, reflow: true)[Walston-F]))
  draw.content(P(301, 640), anchor: "center", text(size: 28pt, rotate(-30deg, reflow: true)[施耐德]))
  draw.content(P(420, 640), anchor: "center", text(size: 28pt, rotate(-30deg, reflow: true)[ton]))
  draw.content(P(458, 640), anchor: "center", text(size: 28pt, rotate(-30deg, reflow: true)[SDC]))
  draw.content(P(512, 640), anchor: "center", text(size: 28pt, rotate(-30deg, reflow: true)[F]))
  draw.content(P(580, 640), anchor: "center", text(size: 28pt, rotate(-30deg, reflow: true)[航空航天]))
  draw.content(P(655, 640), anchor: "center", text(size: 28pt, rotate(-30deg, reflow: true)[AIR]))
  draw.content(P(720, 640), anchor: "center", text(size: 28pt, rotate(-30deg, reflow: true)[anowitz]))
  // 刻度竖线（类别轴）
  draw.line(P(178, 705), P(178, 690), stroke: (paint: black, thickness: 2.0pt))
  draw.line(P(243, 705), P(243, 690), stroke: (paint: black, thickness: 2.0pt))
  draw.line(P(301, 705), P(301, 690), stroke: (paint: black, thickness: 2.0pt))
  draw.line(P(420, 705), P(420, 690), stroke: (paint: black, thickness: 2.0pt))
  draw.line(P(458, 705), P(458, 690), stroke: (paint: black, thickness: 2.0pt))
  draw.line(P(512, 705), P(512, 690), stroke: (paint: black, thickness: 2.0pt))
  draw.line(P(580, 705), P(580, 690), stroke: (paint: black, thickness: 2.0pt))
  draw.line(P(655, 705), P(655, 690), stroke: (paint: black, thickness: 2.0pt))
  draw.line(P(720, 705), P(720, 690), stroke: (paint: black, thickness: 2.0pt))
})
