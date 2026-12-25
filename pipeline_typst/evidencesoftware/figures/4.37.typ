// 图 4.37　计算机内存与价格的关系（双对数坐标，按年份着色）
#import "kit_es.typ": *

#let W = 751
#let H = 725
#escanvas(W, H, 10cm, (P, u) => {
  draw.line(P(135, 631), P(717, 631), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(135, 631), P(135, 15), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(139.0, 631), P(139.0, 625), stroke: (paint: black, thickness: 0.6pt))
  T(P, 139.0, 639, "5", size: 8.5, anchor: "north")
  draw.line(P(195.5, 631), P(195.5, 625), stroke: (paint: black, thickness: 0.6pt))
  T(P, 195.5, 639, "10", size: 8.5, anchor: "north")
  draw.line(P(326.5, 631), P(326.5, 625), stroke: (paint: black, thickness: 0.6pt))
  T(P, 326.5, 639, "50", size: 8.5, anchor: "north")
  draw.line(P(439.0, 631), P(439.0, 625), stroke: (paint: black, thickness: 0.6pt))
  T(P, 439.0, 639, "200", size: 8.5, anchor: "north")
  draw.line(P(570.0, 631), P(570.0, 625), stroke: (paint: black, thickness: 0.6pt))
  T(P, 570.0, 639, "1000", size: 8.5, anchor: "north")
  draw.line(P(701.0, 631), P(701.0, 625), stroke: (paint: black, thickness: 0.6pt))
  T(P, 701.0, 639, "5000", size: 8.5, anchor: "north")
  draw.line(P(135, 620.0), P(141, 620.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 129, 620.0, "5", size: 8.5, anchor: "east")
  draw.line(P(135, 563.0), P(141, 563.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 129, 563.0, "10", size: 8.5, anchor: "east")
  draw.line(P(135, 507.0), P(141, 507.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 129, 507.0, "20", size: 8.5, anchor: "east")
  draw.line(P(135, 432.0), P(141, 432.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 129, 432.0, "50", size: 8.5, anchor: "east")
  draw.line(P(135, 382.0), P(141, 382.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 129, 382.0, "100", size: 8.5, anchor: "east")
  draw.line(P(135, 325.0), P(141, 325.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 129, 325.0, "200", size: 8.5, anchor: "east")
  draw.line(P(135, 250.0), P(141, 250.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 129, 250.0, "500", size: 8.5, anchor: "east")
  draw.line(P(135, 200.0), P(141, 200.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 129, 200.0, "1000", size: 8.5, anchor: "east")
  draw.line(P(135, 143.0), P(141, 143.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 129, 143.0, "2000", size: 8.5, anchor: "east")
  draw.line(P(135, 57.0), P(141, 57.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 129, 57.0, "5000", size: 8.5, anchor: "east")
  T(P, 420, 676, "价格（千美元）", size: 11, anchor: "north", fill: black)
  TY(P, 48, 330, "内存（KB）", size: 11)
  for p in ((335.5, 514.8), (350.9, 537.8), (382.5, 407.8), (424.2, 537.8), (544.2, 312.5), (566.9, 232.0), (599.0, 595.5)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#ff0000"), size: 7, width: 1.7) }
  for p in ((297.5, 481.8), (361.5, 537.8), (390.5, 375.2), (396.0, 369.6), (415.5, 364.5), (415.5, 374.8), (529.8, 401.2), (533.8, 424.5), (562.8, 311.8), (569.0, 288.5), (585.5, 242.0), (585.5, 252.0), (589.5, 201.8), (590.4, 288.8), (599.0, 560.5), (608.2, 178.5), (627.5, 185.7), (627.5, 195.8), (667.5, 162.0), (667.5, 172.0)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#ffaa00"), size: 7, width: 1.7) }
  for p in ((308.5, 519.8), (507.9, 246.7), (526.9, 368.2), (554.5, 192.2), (557.9, 232.7), (590.2, 246.5), (599.0, 524.5), (630.8, 190.9), (670.1, 167.1)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#aaff00"), size: 7, width: 1.7) }
  for p in ((325.5, 402.5), (348.1, 441.0), (354.3, 393.1), (364.8, 514.5), (369.5, 397.2), (369.5, 407.8), (386.5, 341.2), (386.5, 351.8), (415.7, 425.7), (415.8, 268.5), (451.6, 402.6), (457.5, 407.3), (512.7, 313.7), (513.8, 366.5), (524.5, 339.5), (524.5, 350.0), (537.9, 230.7), (558.8, 177.3), (572.2, 263.1), (599.0, 489.5), (612.2, 143.4), (691.6, 120.7)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#00ff00"), size: 7, width: 1.7) }
  for p in ((249.5, 519.8), (297.5, 453.2), (313.5, 453.2), (313.5, 463.8), (345.0, 481.7), (362.1, 461.0), (382.8, 346.5), (400.9, 428.1), (414.5, 458.6), (465.5, 351.8), (477.6, 402.5), (482.0, 346.5), (487.5, 340.8), (487.5, 352.2), (493.4, 346.6), (533.2, 290.5), (564.2, 292.5), (568.5, 328.5), (578.5, 344.7), (599.0, 454.0), (600.5, 151.8), (625.5, 127.8), (661.6, 54.6), (672.5, 37.8), (694.5, 46.8)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#00ffaa"), size: 7, width: 1.7) }
  for p in ((156.8, 514.5), (226.8, 514.5), (231.0, 573.1), (253.4, 458.5), (288.9, 457.8), (308.0, 433.7), (325.6, 514.5), (342.8, 402.2), (343.5, 352.8), (345.8, 514.5), (349.5, 456.2), (350.8, 425.8), (377.5, 365.0), (377.5, 397.5), (377.5, 374.8), (377.5, 407.8), (387.7, 399.3), (390.1, 407.9), (410.3, 369.7), (518.4, 328.9), (545.5, 169.2), (567.5, 169.2), (585.7, 225.7), (599.0, 418.5), (604.9, 255.3), (623.5, 167.2), (646.4, 176.5)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#00aaff"), size: 7, width: 1.7) }
  for p in ((222.8, 481.7), (251.8, 608.5), (253.2, 515.3), (266.8, 413.4), (269.5, 453.2), (269.5, 463.8), (277.2, 402.5), (286.5, 512.2), (308.2, 413.5), (321.8, 458.8), (346.2, 346.5), (350.8, 402.5), (353.7, 369.7), (356.4, 397.0), (356.5, 408.2), (364.6, 332.6), (375.8, 398.3), (381.9, 368.9), (385.2, 458.5), (395.6, 402.5), (413.9, 336.8), (414.8, 290.5), (434.1, 402.0), (437.1, 382.0), (439.2, 290.5), (460.4, 342.0), (460.5, 239.8), (463.2, 401.4), (476.2, 225.3), (485.7, 368.2), (498.8, 327.1), (506.4, 290.4), (517.8, 344.5), (518.5, 164.0), (518.5, 174.0), (523.8, 169.5), (549.1, 224.1), (573.5, 200.8), (584.1, 174.4), (599.0, 383.0), (634.3, 178.2), (662.8, 120.7)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#0000ff"), size: 7, width: 1.7) }
  for p in ((210.2, 458.6), (228.5, 608.5), (243.4, 458.6), (276.2, 458.5), (307.6, 515.8), (390.5, 426.2), (450.6, 346.6), (511.7, 169.1), (521.5, 255.8), (541.8, 234.5), (599.0, 347.5), (642.2, 109.8)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#aa00ff"), size: 7, width: 1.7) }
  for p in ((599.0, 312.5), (678.6, 64.8)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#ff00aa"), size: 7, width: 1.7) }
  // 三条拟合回归线：1977（品红）、1974（青绿）、1971（橙）
  line(P, ((139, 612), (700, 72)), color: rgb("#aa00ff"), width: 1.8)
  line(P, ((150, 628), (700, 148)), color: rgb("#00ffaa"), width: 1.8)
  line(P, ((170, 628), (700, 238)), color: rgb("#ffaa00"), width: 1.8)
  draw.rect(P(626, 289.0), P(650, 311.0), fill: rgb("#ff00aa"), stroke: (paint: black, thickness: 0.9pt))
  T(P, 666, 300.0, "1978", size: 8.5, anchor: "west")
  draw.rect(P(626, 324.5), P(650, 346.5), fill: rgb("#aa00ff"), stroke: (paint: black, thickness: 0.9pt))
  T(P, 666, 335.5, "1977", size: 8.5, anchor: "west")
  draw.rect(P(626, 360.0), P(650, 382.0), fill: rgb("#0000ff"), stroke: (paint: black, thickness: 0.9pt))
  T(P, 666, 371.0, "1976", size: 8.5, anchor: "west")
  draw.rect(P(626, 395.5), P(650, 417.5), fill: rgb("#00aaff"), stroke: (paint: black, thickness: 0.9pt))
  T(P, 666, 406.5, "1975", size: 8.5, anchor: "west")
  draw.rect(P(626, 431.0), P(650, 453.0), fill: rgb("#00ffaa"), stroke: (paint: black, thickness: 0.9pt))
  T(P, 666, 442.0, "1974", size: 8.5, anchor: "west")
  draw.rect(P(626, 466.5), P(650, 488.5), fill: rgb("#00ff00"), stroke: (paint: black, thickness: 0.9pt))
  T(P, 666, 477.5, "1973", size: 8.5, anchor: "west")
  draw.rect(P(626, 502.0), P(650, 524.0), fill: rgb("#aaff00"), stroke: (paint: black, thickness: 0.9pt))
  T(P, 666, 513.0, "1972", size: 8.5, anchor: "west")
  draw.rect(P(626, 537.5), P(650, 559.5), fill: rgb("#ffaa00"), stroke: (paint: black, thickness: 0.9pt))
  T(P, 666, 548.5, "1971", size: 8.5, anchor: "west")
  draw.rect(P(626, 573.0), P(650, 595.0), fill: rgb("#ff0000"), stroke: (paint: black, thickness: 0.9pt))
  T(P, 666, 584.0, "1970", size: 8.5, anchor: "west")
})
