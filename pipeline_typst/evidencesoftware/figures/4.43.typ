// 图 4.43　按研究者排名的授予金额（双对数坐标）
#import "kit_es.typ": *

#let W = 755
#let H = 723
#escanvas(W, H, 10cm, (P, u) => {
  draw.line(P(168.5, 631), P(716, 631), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(168.5, 631), P(168.5, 30), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(189.0, 631), P(189.0, 625), stroke: (paint: black, thickness: 0.6pt))
  T(P, 189.0, 639, "1", size: 8.5, anchor: "north")
  draw.line(P(247.5, 631), P(247.5, 625), stroke: (paint: black, thickness: 0.6pt))
  T(P, 247.5, 639, "2", size: 8.5, anchor: "north")
  draw.line(P(325.0, 631), P(325.0, 625), stroke: (paint: black, thickness: 0.6pt))
  T(P, 325.0, 639, "5", size: 8.5, anchor: "north")
  draw.line(P(383.5, 631), P(383.5, 625), stroke: (paint: black, thickness: 0.6pt))
  T(P, 383.5, 639, "10", size: 8.5, anchor: "north")
  draw.line(P(442.5, 631), P(442.5, 625), stroke: (paint: black, thickness: 0.6pt))
  T(P, 442.5, 639, "20", size: 8.5, anchor: "north")
  draw.line(P(519.5, 631), P(519.5, 625), stroke: (paint: black, thickness: 0.6pt))
  T(P, 519.5, 639, "50", size: 8.5, anchor: "north")
  draw.line(P(637.0, 631), P(637.0, 625), stroke: (paint: black, thickness: 0.6pt))
  T(P, 637.0, 639, "200", size: 8.5, anchor: "north")
  draw.line(P(714.5, 631), P(714.5, 625), stroke: (paint: black, thickness: 0.6pt))
  T(P, 714.5, 639, "500", size: 8.5, anchor: "north")
  draw.line(P(168.5, 623.0), P(174.5, 623.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 162.5, 623.0, "10", size: 8.5, anchor: "east")
  draw.line(P(168.5, 476.5), P(174.5, 476.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 162.5, 476.5, "100", size: 8.5, anchor: "east")
  draw.line(P(168.5, 330.0), P(174.5, 330.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 162.5, 330.0, "1000", size: 8.5, anchor: "east")
  draw.line(P(168.5, 183.0), P(174.5, 183.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 162.5, 183.0, "10000", size: 8.5, anchor: "east")
  draw.line(P(168.5, 36.0), P(174.5, 36.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 162.5, 36.0, "100000", size: 8.5, anchor: "east")
  T(P, 430, 690, "研究者", size: 11, anchor: "north", fill: black)
  TY(P, 52, 320, "授予金额", size: 11)
  for p in ((189.0, 52.5), (247.5, 121.3), (281.9, 124.0), (306.0, 124.2), (325.0, 130.5), (340.5, 140.5), (353.4, 155.2), (692.7, 609.0)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#e00000"), size: 8, width: 1.8) }
  for p in ((189.0, 158.9), (203.4, 595.5), (211.4, 600.6), (247.5, 170.7), (281.9, 178.1), (306.0, 186.1), (325.0, 189.5), (346.7, 212.2), (704.8, 616.5)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#00d8d8"), size: 8, width: 1.8) }
  draw.rect(P(212, 564.0), P(236, 586.0), fill: rgb("#e00000"), stroke: (paint: black, thickness: 0.7pt))
  T(P, 242, 575, "2014年3月–2016年2月", size: 9.75, anchor: "west")
  draw.rect(P(212, 602.0), P(236, 624.0), fill: rgb("#00d8d8"), stroke: (paint: black, thickness: 0.7pt))
  T(P, 242, 613, "2013年11月–2015年8月", size: 9.75, anchor: "west")
})
