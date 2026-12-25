// 图 6.42　不同相分离程度下的修复时间分布（对数纵轴散点图）
// 原图：figures/6.42.png（761×762）
// 说明：青色十字为各样本的修复时间（分钟，对数刻度 1–1000+），
// 红色三条直线分别标注 1、5、10（不同状态/分组的中位趋势）。
#import "kit_es.typ": *

#let W = 761
#let H = 762
#escanvas(W, H, 10cm, (P, u) => {
  let X(k) = 162 + k * 101.0
  let Y(v) = 652 - calc.log(v, base: 10) * 200.0
  draw.line(P(140, 652), P(140, 20), stroke: (paint: black, thickness: 1.3pt))
  draw.line(P(140, 652), P(730, 652), stroke: (paint: black, thickness: 1.3pt))
  for k in range(6) {
    draw.line(P(X(k), 652), P(X(k), 640), stroke: (paint: black, thickness: 1.2pt))
    T(P, X(k), 668, str(k), size: 11, anchor: "north")
  }
  for (v, lab) in ((1, "1"), (5, "5"), (10, "10"), (50, "50"), (100, "100"), (500, "500"), (1000, "1000")) {
    draw.line(P(140, Y(v)), P(152, Y(v)), stroke: (paint: black, thickness: 1.2pt))
    T(P, 130, Y(v), lab, size: 11, anchor: "east")
  }
  TY(P, 50, 350, "修复时间（分钟）", size: 12)
  T(P, 425, 730, "相分离", size: 12, anchor: "north")

  // 各列的青色十字
  let fr(i, k) = calc.rem(i * k + 0.229, 1.0)
  let ymax = (520.0, 400.0, 520.0, 880.0, 380.0, 560.0)
  for col in range(6) {
    let x = X(col)
    // 连续对数均匀分布的点
    for i in range(150) {
      let t = fr(i * 1.7 + col * 3.1, 0.61803)
      let v = calc.pow(10, t * calc.log(ymax.at(col), base: 10))
      // 低值取整（堆积在整数分钟附近）
      if v < 15 { v = calc.round(v * 2) / 2 }
      draw.circle(P(x, Y(v)), radius: 1.6 * u, fill: cyan, stroke: none)
      draw.line(P(x - 7, Y(v)), P(x + 7, Y(v)), stroke: (paint: cyan, thickness: 1.3pt))
      draw.line(P(x, Y(v) - 7), P(x, Y(v) + 7), stroke: (paint: cyan, thickness: 1.3pt))
    }
    // 1–15 分钟段的整数行加密
    for v in range(1, 16) {
      for i in range(3) {
        let xx = x + (fr(i * 2.3 + v + col, 0.71) - 0.5) * 9
        draw.line(P(xx - 5, Y(v)), P(xx + 5, Y(v)), stroke: (paint: cyan, thickness: 1.2pt))
      }
    }
  }

  // 三条红色趋势线
  let rd = rgb("#e00000")
  line(P, ((X(0), Y(5.3)), (X(5), Y(23.0))), color: rd, width: 1.9)
  line(P, ((X(0), Y(12.5)), (X(5), Y(33.0))), color: rd, width: 1.9)
  line(P, ((X(0), Y(24.0)), (X(5), Y(42.0))), color: rd, width: 1.9)
  T(P, 430, Y(30.0), "10", size: 12)
  T(P, 430, Y(17.0), "5", size: 12)
  T(P, 430, Y(9.5), "1", size: 12)
})
