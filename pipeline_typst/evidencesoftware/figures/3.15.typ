// 图 3.15　含给定数量许可证的软件包发布数量（NPM/RubyGems/CRAN，纵轴对数）
#import "kit_es.typ": *

#let W = 767
#let H = 732
#escanvas(W, H, 10.5cm, (P, u) => {
  draw.line(P(172, 639), P(731, 639), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(172, 639), P(172, 25), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(172.5, 639), P(172.5, 633), stroke: (paint: black, thickness: 0.6pt))
  T(P, 172.5, 647, "0", size: 10, anchor: "north")
  draw.line(P(265.5, 639), P(265.5, 633), stroke: (paint: black, thickness: 0.6pt))
  T(P, 265.5, 647, "1", size: 10, anchor: "north")
  draw.line(P(358.5, 639), P(358.5, 633), stroke: (paint: black, thickness: 0.6pt))
  T(P, 358.5, 647, "2", size: 10, anchor: "north")
  draw.line(P(451.5, 639), P(451.5, 633), stroke: (paint: black, thickness: 0.6pt))
  T(P, 451.5, 647, "3", size: 10, anchor: "north")
  draw.line(P(544.5, 639), P(544.5, 633), stroke: (paint: black, thickness: 0.6pt))
  T(P, 544.5, 647, "4", size: 10, anchor: "north")
  draw.line(P(637.5, 639), P(637.5, 633), stroke: (paint: black, thickness: 0.6pt))
  T(P, 637.5, 647, "5", size: 10, anchor: "north")
  draw.line(P(730.5, 639), P(730.5, 633), stroke: (paint: black, thickness: 0.6pt))
  T(P, 730.5, 647, "6", size: 10, anchor: "north")
  draw.line(P(172, 638.5), P(178, 638.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 166, 638.5, "1", size: 10, anchor: "east")
  draw.line(P(172, 449.0), P(178, 449.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 166, 449.0, "100", size: 10, anchor: "east")
  draw.line(P(172, 260.0), P(178, 260.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 166, 260.0, "10000", size: 10, anchor: "east")
  draw.line(P(172, 70.5), P(178, 70.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 166, 70.5, "1000000", size: 10, anchor: "east")
  T(P, 451, 706, "许可证", size: 12, anchor: "north", fill: black)
  TY(P, 42, 335, "软件包", size: 12)
  line(P, ((265.5, 31.0), (358.5, 259.0), (451.5, 371.0), (544.5, 416.5), (637.5, 540.0)), color: rgb("#e00000"), width: 1.4, dash: none)
  for p in ((265.5, 31.0), (358.5, 259.0), (451.5, 371.0), (544.5, 416.5), (637.5, 540.0)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#e00000"), size: 5.5, width: 1.5) }
  line(P, ((172.5, 109.0), (265.5, 106.0), (358.5, 318.0), (451.5, 397.0), (544.5, 500.0), (637.5, 469.5), (730.5, 481.0)), color: rgb("#00dd00"), width: 1.4, dash: none)
  for p in ((172.5, 109.0), (265.5, 106.0), (358.5, 318.0), (451.5, 397.0), (544.5, 500.0), (637.5, 469.5), (730.5, 481.0)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#00dd00"), size: 5.5, width: 1.5) }
  line(P, ((265.5, 286.0), (358.5, 282.0), (451.5, 438.5), (544.5, 565.0), (637.5, 633.0), (730.5, 610.0)), color: rgb("#0000e0"), width: 1.4, dash: none)
  for p in ((265.5, 286.0), (358.5, 282.0), (451.5, 438.5), (544.5, 565.0), (637.5, 633.0), (730.5, 610.0)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#0000e0"), size: 5.5, width: 1.5) }
  draw.rect(P(520, 46.0), P(542, 64.0), fill: rgb("#e00000"), stroke: (paint: black, thickness: 0.7pt))
  T(P, 548, 55, "NPM", size: 11, anchor: "west")
  draw.rect(P(520, 82.0), P(542, 100.0), fill: rgb("#00dd00"), stroke: (paint: black, thickness: 0.7pt))
  T(P, 548, 91, "RubyGems", size: 11, anchor: "west")
  draw.rect(P(520, 118.0), P(542, 136.0), fill: rgb("#0000e0"), stroke: (paint: black, thickness: 0.7pt))
  T(P, 548, 127, "CRAN", size: 11, anchor: "west")
})
