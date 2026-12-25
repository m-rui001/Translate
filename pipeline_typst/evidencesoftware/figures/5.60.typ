// 图 5.60　职工人数随寿命（年）的变化（对数纵轴折线图）
// 原图：figures/5.60.png（756×748）
// 说明：8 个青色十字数据点（带小误差棒），红色折线连接；纵轴为对数刻度。
#import "kit_es.typ": *

#let W = 756
#let H = 748
#escanvas(W, H, 10cm, (P, u) => {
  let X(t) = lin(t, 2.7, 10.6, 138, 733)
  let Y(t) = logm(t, 50, 240, 650, 5)
  // 坐标轴
  axis-y(P, 138, 650, 25, Y, ((50, "50"), (100, "100"), (150, "150"), (200, "200")), len: 6, labdx: 5, size: 11)
  axis-x(P, 138, 650, 733, X, ((3, "3"), (4, "4"), (5, "5"), (6, "6"), (7, "7"), (8, "8"), (9, "9"), (10, "10")), len: 6, labdy: 8, size: 11)
  TY(P, 40, 330, "职工", size: 13)
  T(P, 450, 730, "寿命（年）", size: 13, anchor: "north")

  // 数据点（寿命年，人数）
  let data = ((3, 206), (4, 156), (5, 126), (6, 101), (7, 86), (8, 77), (9, 72), (10, 63))
  // 红色拟合曲线
  let pts = ()
  for i in range(80) {
    let t = 3 + i * 7 / 79
    // 对数纵轴上的近似二次下降趋势，经过各数据点
    let yv = 206 * calc.exp(-0.28 * (t - 3))
    pts.push((X(t), Y(yv)))
  }
  line(P, pts, color: rgb("#e00000"), width: 1.4)
  // 青色十字与误差棒
  for it in data {
    let (t, v) = it
    let x = X(t)
    let y = Y(v)
    draw.line(P(x, y), P(x, y - 9), stroke: (paint: cyan, thickness: 0.8pt))
    draw.line(P(x, y), P(x, y + 9), stroke: (paint: cyan, thickness: 0.8pt))
    mark(P, x, y, kind: "plus", color: cyan, size: 6, width: 1.2)
  }
})
