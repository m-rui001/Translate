// 图 6.23　物种多样性随个体数量的稀疏化曲线（内插/外推 + 置信带）
// 原图：figures/6.23.png（769×781）
// 说明：红（2007，圆点）、绿（y2003，三角）、蓝（y2010，方块）三条曲线；
// 实线为内插、虚线为外推，半透明色带为置信区间。
#import "kit_es.typ": *

#let W = 769
#let H = 781
#escanvas(W, H, 10cm, (P, u) => {
  let X(t) = lin(t, 0, 50000, 105, 725)
  let Y(t) = lin(t, 0, 130, 700, 40)
  let rd = rgb("#e85040")
  let gr = rgb("#00b000")
  let bl = rgb("#4070f0")
  axis-y(P, 105, 700, 30, Y, ((25, "25"), (50, "50"), (75, "75"), (100, "100"), (125, "125")), len: 6, labdx: 6, size: 8.5)
  axis-x(P, 105, 700, 725, X, ((0, ""), (10000, "10000"), (20000, "20000"), (30000, "30000"), (40000, "40000"), (50000, "50000")), len: 6, labdy: 8, size: 8.5)
  TY(P, 42, 360, "物种多样性", size: 10.17)
  T(P, 415, 755, "个体数量", size: 10.17, anchor: "north")

  // 半透明置信带（先画带，再画线）
  let band(col, up, lo) = {
    let pts = ()
    for p in up { pts.push(p) }
    for i in range(lo.len()) { pts.push(lo.at(lo.len() - 1 - i)) }
    poly(P, pts.map(p => (X(p.at(0)), Y(p.at(1)))), fill: col, stroke: none)
  }
  band(rgb("#f7b8b0"), ((15500, 64), (30000, 72), (40000, 76), (50000, 78)), ((15500, 59), (30000, 64), (40000, 60), (50000, 52)))
  band(rgb("#a8e8a8"), ((15000, 82), (30000, 102), (40000, 118), (50000, 130)), ((15000, 70), (30000, 74), (40000, 78), (50000, 82)))
  band(rgb("#b0c8f8"), ((8500, 40), (20000, 54), (35000, 62), (50000, 67)), ((8500, 25), (20000, 26), (35000, 27), (50000, 27)))

  // 内插（实线）
  let rs = ((0, 0), (300, 10), (1000, 20), (3000, 32), (5000, 39), (8000, 48), (11000, 54), (15500, 62))
  let rdsh = ((15500, 62), (20000, 67), (30000, 71), (40000, 73.5), (50000, 75))
  let gs = ((0, 0), (300, 12), (1000, 24), (3000, 40), (5000, 50), (8000, 60), (11000, 67), (15000, 74))
  let gdsh = ((15000, 70), (20000, 80), (30000, 91), (40000, 100), (50000, 107))
  let bs = ((0, 0), (300, 8), (1000, 14), (3000, 22), (5000, 27), (8500, 32.5))
  let bdsh = ((8500, 32.5), (15000, 40), (25000, 48), (35000, 54), (50000, 60))

  line(P, gs.map(p => (X(p.at(0)), Y(p.at(1)))), color: gr, width: 1.8)
  line(P, gdsh.map(p => (X(p.at(0)), Y(p.at(1)))), color: gr, width: 1.8, dash: "dashed")
  line(P, rs.map(p => (X(p.at(0)), Y(p.at(1)))), color: rd, width: 1.8)
  line(P, rdsh.map(p => (X(p.at(0)), Y(p.at(1)))), color: rd, width: 1.8, dash: "dashed")
  line(P, bs.map(p => (X(p.at(0)), Y(p.at(1)))), color: bl, width: 1.8)
  line(P, bdsh.map(p => (X(p.at(0)), Y(p.at(1)))), color: bl, width: 1.8, dash: "dashed")

  // 观测点标记：绿三角、红圆、蓝方块
  mark(P, X(15000), Y(74), kind: "diamond", color: gr, size: 12)
  draw.circle(P(X(15500), Y(62)), radius: 11 * u, fill: rd, stroke: none)
  draw.rect(P(X(8500) - 11, Y(32.5) - 11), P(X(8500) + 11, Y(32.5) + 11), fill: bl, stroke: none)

  // 左上角图例
  draw.rect(P(110, 40), P(145, 75), fill: rgb("#f7b8b0"), stroke: rgb("#e85040"), width: 1.5)
  draw.circle(P(128, 58), radius: 9 * u, fill: rd, stroke: none)
  T(P, 180, 58, "2007", size: 10.17, anchor: "west")
  draw.rect(P(110, 78), P(145, 113), fill: rgb("#a8e8a8"), stroke: rgb("#00b000"), width: 1.5)
  draw.line(P(118, 100), P(138, 86), P(130, 78), close: true, fill: gr, stroke: (paint: gr, thickness: 0.5pt))
  T(P, 180, 96, "y2003", size: 10.17, anchor: "west")
  draw.rect(P(110, 116), P(145, 151), fill: rgb("#b0c8f8"), stroke: rgb("#4070f0"), width: 1.5)
  draw.rect(P(119, 125), P(137, 143), fill: bl, stroke: none)
  T(P, 180, 134, "y2010", size: 10.17, anchor: "west")

  // 线型说明
  draw.line(P(110, 195), P(145, 195), stroke: (paint: black, thickness: 3.2pt))
  T(P, 190, 182, "内插", size: 11)
  draw.line(P(110, 228), P(145, 228), stroke: (paint: black, thickness: 3.2pt, dash: "dashed"))
  T(P, 190, 212, "外推法", size: 11)
  draw.rect(P(110, 240), P(145, 270), fill: rgb("#e8e8e8"), stroke: none)
  T(P, 160, 252, "NA", size: 9.33, anchor: "west")
})
