// 图 5.39　利益相关者数量与显著性（对数纵轴）
#import "kit_es.typ": *

#let W = 755
#let H = 747
#escanvas(W, H, 10cm, (P, u) => {
  draw.line(P(139, 652), P(740, 652), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(139, 652), P(139, 15), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(139.0, 652), P(139.0, 646), stroke: (paint: black, thickness: 0.6pt))
  T(P, 139.0, 660, "0", size: 8.5, anchor: "north")
  draw.line(P(231.5, 652), P(231.5, 646), stroke: (paint: black, thickness: 0.6pt))
  T(P, 231.5, 660, "20", size: 8.5, anchor: "north")
  draw.line(P(324.0, 652), P(324.0, 646), stroke: (paint: black, thickness: 0.6pt))
  T(P, 324.0, 660, "40", size: 8.5, anchor: "north")
  draw.line(P(416.0, 652), P(416.0, 646), stroke: (paint: black, thickness: 0.6pt))
  T(P, 416.0, 660, "60", size: 8.5, anchor: "north")
  draw.line(P(508.0, 652), P(508.0, 646), stroke: (paint: black, thickness: 0.6pt))
  T(P, 508.0, 660, "80", size: 8.5, anchor: "north")
  draw.line(P(600.5, 652), P(600.5, 646), stroke: (paint: black, thickness: 0.6pt))
  T(P, 600.5, 660, "100", size: 8.5, anchor: "north")
  draw.line(P(693.0, 652), P(693.0, 646), stroke: (paint: black, thickness: 0.6pt))
  T(P, 693.0, 660, "120", size: 8.5, anchor: "north")
  draw.line(P(139, 55.0), P(145, 55.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 133, 55.0, "0.050", size: 8.5, anchor: "east")
  draw.line(P(139, 201.0), P(145, 201.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 133, 201.0, "0.020", size: 8.5, anchor: "east")
  draw.line(P(139, 311.5), P(145, 311.5), stroke: (paint: black, thickness: 0.6pt))
  T(P, 133, 311.5, "0.010", size: 8.5, anchor: "east")
  draw.line(P(139, 422.0), P(145, 422.0), stroke: (paint: black, thickness: 0.6pt))
  T(P, 133, 422.0, "0.005", size: 8.5, anchor: "east")
  T(P, 430, 712, "利益相关者", size: 11, anchor: "north", fill: black)
  TY(P, 48, 330, "显著性", size: 11)
  for p in ((144.6, 66.2), (145.2, 39.0), (208.3, 327.0), (222.3, 350.6), (285.2, 422.8), (303.4, 423.6)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#e00000"), size: 7, width: 2.0) }
  for p in ((149.3, 61.0), (300.9, 468.9), (310.2, 494.3)) { mark(P, p.at(0), p.at(1), kind: "plus", color: rgb("#00d8d8"), size: 7, width: 2.0) }
  // 两条拟合曲线
  line(P, ((140,72),(165,160),(200,245),(240,330),(290,400),(350,455),(430,492),(520,518),(620,540),(739,568)), color: rgb("#e00000"), width: 2.4)
  line(P, ((140,60),(160,120),(185,195),(215,265),(250,330),(290,395),(340,445),(400,490),(470,520),(540,545),(595,570)), color: rgb("#00d8d8"), width: 2.4)
})
