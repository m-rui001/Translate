// 图 4.60　Github、CRAN 与 Bioconductor 三领域软件包交集（Venn 图）
#import "kit_es.typ": *

#let W = 676
#let H = 758
#escanvas(W, H, 9cm, (P, u) => {
  // 三圆 Venn 图：Github（粉）、CRAN（蓝）、Bioconductor（绿）
  draw.circle(P(330, 292), radius: 218 * u, fill: rgb("#f2b6bc"), stroke: none)
  draw.circle(P(190, 480), radius: 190 * u, fill: rgb("#a8c8f0").transparentize(30%), stroke: none)
  draw.circle(P(482, 480), radius: 190 * u, fill: rgb("#a8d8b0").transparentize(30%), stroke: none)
  T(P, 335, 45, "Github", size: 9.5, anchor: "center", fill: black)
  T(P, 165, 725, "CRAN", size: 9.5, anchor: "center", fill: black)
  T(P, 500, 725, "Bioconductor", size: 9.5, anchor: "center", fill: black)
  T(P, 345, 190, "3789", size: 9.5, anchor: "center", fill: rgb("#e8e800"))
  T(P, 188, 330, "1157", size: 9.5, anchor: "center", fill: rgb("#e00000"))
  T(P, 502, 330, "203", size: 9.5, anchor: "center", fill: rgb("#e05000"))
  T(P, 335, 412, "1", size: 9.5, anchor: "center", fill: rgb("#0000e0"))
  T(P, 130, 535, "5250", size: 9.5, anchor: "center", fill: rgb("#e8e800"))
  T(P, 545, 535, "790", size: 9.5, anchor: "center", fill: rgb("#e8e800"))
  T(P, 335, 585, "3", size: 9.5, anchor: "center", fill: rgb("#00c000"))
})
