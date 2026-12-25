// 图 4.9　具有给定总线宽度的微处理器月度销售量
#import "kit_es.typ": *

#let W = 756
#let H = 749
#escanvas(W, H, 10cm, (P, u) => {
  draw.line(P(138, 655), P(732, 655), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(138, 655), P(138, 30), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(137.5, 655), P(137.5, 649), stroke: (paint: black, thickness: 0.6pt))
  T(P, 137.5, 663, "1990", size: 11, anchor: "north")
  draw.line(P(246.0, 655), P(246.0, 649), stroke: (paint: black, thickness: 0.6pt))
  T(P, 246.0, 663, "1992", size: 11, anchor: "north")
  draw.line(P(355.0, 655), P(355.0, 649), stroke: (paint: black, thickness: 0.6pt))
  T(P, 355.0, 663, "1994", size: 11, anchor: "north")
  draw.line(P(464.0, 655), P(464.0, 649), stroke: (paint: black, thickness: 0.6pt))
  T(P, 464.0, 663, "1996", size: 11, anchor: "north")
  draw.line(P(572.5, 655), P(572.5, 649), stroke: (paint: black, thickness: 0.6pt))
  T(P, 572.5, 663, "1998", size: 11, anchor: "north")
  draw.line(P(681.0, 655), P(681.0, 649), stroke: (paint: black, thickness: 0.6pt))
  T(P, 681.0, 663, "2000", size: 11, anchor: "north")
  draw.line(P(138, 653.5), P(144, 653.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 653.5, "0", size: 11, anchor: "east")
  draw.line(P(138, 548.0), P(144, 548.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 548.0, "50", size: 11, anchor: "east")
  draw.line(P(138, 442.5), P(144, 442.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 442.5, "100", size: 11, anchor: "east")
  draw.line(P(138, 337.0), P(144, 337.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 337.0, "150", size: 11, anchor: "east")
  draw.line(P(138, 231.5), P(144, 231.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 231.5, "200", size: 11, anchor: "east")
  draw.line(P(138, 126.0), P(144, 126.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 132, 126.0, "250", size: 11, anchor: "east")
  T(P, 420, 710, "日期", size: 13, anchor: "north", fill: black)
  TY(P, 52, 340, "销量（百万）", size: 13)
  for p in ((175.5, 96.5), (216.8, 468.8), (291.9, 485.1), (368.6, 471.7), (422.8, 505.8), (518.3, 470.0), (528.9, 457.1), (536.0, 434.1), (540.8, 417.8), (552.7, 407.2), (563.5, 443.5), (725.4, 486.3), (728.7, 502.0)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#88e000"), size: 4.2, width: 1.2) }
  for p in ((175.5, 133.0), (358.0, 634.3), (540.7, 568.7)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#00d8d8"), size: 4.2, width: 1.2) }
  for p in ((175.5, 169.0), (572.5, 625.2)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#7000d0"), size: 4.2, width: 1.2) }
  for p in ((160.6, 529.5), (175.5, 60.0), (214.8, 509.6), (228.2, 504.5), (277.9, 481.0), (278.8, 503.5), (300.9, 520.9), (310.1, 469.6), (314.4, 495.1), (323.1, 437.1), (324.0, 479.0), (327.9, 463.4), (336.9, 418.4), (363.8, 399.5), (374.5, 425.4), (377.6, 378.1), (391.3, 374.3), (418.1, 340.9), (431.5, 375.7), (431.8, 329.6), (445.5, 318.5), (459.0, 330.9), (472.6, 311.8), (486.4, 299.8), (493.0, 337.6), (500.0, 275.7), (511.7, 296.1), (522.9, 313.0), (527.0, 226.0), (531.5, 290.8), (536.0, 260.5), (540.5, 193.5), (545.2, 238.5), (549.8, 251.3), (554.5, 189.5), (558.9, 277.2), (567.7, 239.5), (570.7, 257.6), (572.5, 294.8), (588.2, 173.9), (593.1, 243.8), (599.5, 259.7), (608.5, 131.3), (615.3, 200.9), (622.1, 173.9), (632.9, 202.1), (635.5, 113.8), (649.3, 93.5), (652.1, 172.5), (663.0, 77.1), (676.5, 129.5), (690.1, 61.6), (703.7, 40.7), (706.4, 127.4), (717.5, 26.0), (723.5, 104.6), (729.0, 82.5)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#e00000"), size: 4.2, width: 1.2) }
  draw.rect(P(165, 50.5), P(183, 65.5), fill: rgb("#e00000"), stroke: (paint: black, thickness: 0.7pt))
  T(P, 189, 58, "8 位", size: 12, anchor: "west")
  draw.rect(P(165, 87.5), P(183, 102.5), fill: rgb("#88e000"), stroke: (paint: black, thickness: 0.7pt))
  T(P, 189, 95, "4位", size: 12, anchor: "west")
  draw.rect(P(165, 124.5), P(183, 139.5), fill: rgb("#00d8d8"), stroke: (paint: black, thickness: 0.7pt))
  T(P, 189, 132, "16 位", size: 12, anchor: "west")
  draw.rect(P(165, 161.5), P(183, 176.5), fill: rgb("#7000d0"), stroke: (paint: black, thickness: 0.7pt))
  T(P, 189, 169, "32 位", size: 12, anchor: "west")
})
