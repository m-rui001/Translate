// 图 6.25　部分截图：重复报告数与某种计数的半对数曲线
// 原图：figures/6.25.png（699×292，顶边被裁切）
// 说明：红、蓝、绿三条直线在半对数坐标下呈指数衰减，棕色十字为观测点；
// 按原图可见范围保留顶部裁切效果。
#import "kit_es.typ": *

#let W = 699
#let H = 292
#escanvas(W, H, 9cm, (P, u) => {
  let X(t) = 80 + t * 119.0
  let Y(t) = 476 - calc.log(t, base: 10) * 179.0
  draw.line(P(80, 200), P(80, 0), stroke: (paint: black, thickness: 1.4pt))
  draw.line(P(80, 200), P(690, 200), stroke: (paint: black, thickness: 1.4pt))
  for (v, lab) in ((0, "0"), (1, "1"), (2, "2"), (3, "3"), (4, "4"), (5, "5")) {
    draw.line(P(X(v), 200), P(X(v), 188), stroke: (paint: black, thickness: 1.2pt))
    T(P, X(v), 222, lab, size: 8.5, anchor: "north")
  }
  for (v, lab) in ((50, "50"), (100, "100"), (200, "200")) {
    let py = Y(v)
    draw.line(P(80, py), P(92, py), stroke: (paint: black, thickness: 1.2pt))
    T(P, 68, py, lab, size: 8.5, anchor: "east")
  }
  T(P, 390, 268, "重复报告", size: 11, anchor: "north")

  // 三条衰减直线（延伸至顶边被裁切）
  line(P, ((X(1.55), Y(760)), (X(2.4), Y(33))), color: rgb("#e00000"), width: 2)
  line(P, ((X(2.52), Y(700)), (X(3.12), Y(196))), color: rgb("#0000e0"), width: 2)
  line(P, ((X(2.72), Y(300)), (X(5), Y(38))), color: rgb("#00d000"), width: 2)
  // 观测点（棕色十字）
  for p in ((3.0, 220), (4.0, 100), (5.0, 38)) {
    mark(P, X(p.at(0)), Y(p.at(1)), kind: "plus", color: rgb("#a05030"), size: 9, width: 2)
  }
})
