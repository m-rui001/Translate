// 图 6.3　cos(x) 计算精度（ULP）在 π/2 附近的分布（对数纵轴）
// 原图：figures/6.3.png（755×743）
// 说明：红色密集散点表示不同 x 处的 ULP 误差；在 x=π/2 处出现尖峰，
// 纵轴对数刻度（0.1–100,000），青色分数标注 π/2。
#import "kit_es.typ": *

#let W = 755
#let H = 743
#escanvas(W, H, 10cm, (P, u) => {
  let X(t) = lin(t, 1.505, 1.635, 175, 735)
  let Y(t) = logm(t, 0.07, 3.0e5, 640, 40)
  axis-y(P, 175, 640, 25, Y, ((0.1, "0.1"), (10, "10"), (1000, "1,000"), (100000, "100,000")), len: 6, labdx: 5, size: 8.5)
  axis-x(P, 175, 640, 735, X, ((1.52, "1.52"), (1.54, "1.54"), (1.56, "1.56"), (1.58, "1.58"), (1.60, "1.60"), (1.62, "1.62")), len: 6, labdy: 8, size: 8.5)
  TY(P, 44, 330, "cos(x) 精度（ULP）", size: 9.33)
  T(P, 455, 725, "x", size: 10.17, anchor: "north")

  // 确定性伪随机
  let fr(i, k) = calc.rem(i * k + 0.271, 1.0)
  // 密集条带：用锯齿状填充多边形近似散点云（上/下边界在对数空间中抖动）
  let band(xa, xb, vlo, vhi, n, k) = {
    let top = ()
    let bot = ()
    for i in range(60) {
      let x = xa + (xb - xa) * i / 59
      let tt = fr(i * 1.7 + k * 10, 0.61803)
      let tb = fr(i * 2.3 + k * 13, 0.7548)
      let ltop = calc.log(vhi, base: 10) - 0.25 * (1 - tt) * (calc.log(vhi, base: 10) - calc.log(vlo, base: 10))
      let lbot = calc.log(vlo, base: 10) + 0.18 * tb * (calc.log(vhi, base: 10) - calc.log(vlo, base: 10))
      top.push((X(x), Y(calc.pow(10, ltop))))
      bot.push((X(x), Y(calc.pow(10, lbot))))
    }
    let pts = ()
    for q in top { pts.push(q) }
    for i in range(bot.len()) { pts.push(bot.at(bot.len() - 1 - i)) }
    poly(P, pts, fill: rgb("#e00000"), stroke: none)
  }
  band(1.5055, 1.5405, 0.08, 2.0, 900, 0.1)
  band(1.5410, 1.5510, 0.09, 3.5, 160, 0.3)
  band(1.5515, 1.5605, 1.2, 5.5, 130, 0.5)
  band(1.5610, 1.5655, 3.4, 6.0, 70, 0.7)
  band(1.5660, 1.5710, 8.0, 12.0, 80, 0.9)
  band(1.5730, 1.5795, 6.0, 12.0, 80, 1.1)
  band(1.5800, 1.5900, 1.5, 6.0, 110, 1.3)
  band(1.5905, 1.6000, 0.2, 3.8, 120, 1.5)
  band(1.6005, 1.6300, 0.08, 3.6, 800, 1.7)
  band(1.6310, 1.6350, 0.07, 0.1, 60, 1.9)
  // π/2 处竖直尖峰
  let xm = 1.5725
  for (y0, y1, n) in ((10.0, 100.0, 12), (100.0, 1.5e3, 12), (1.5e3, 2.5e4, 10), (2.5e4, 1.0e5, 8)) {
    for i in range(n) {
      let v = calc.pow(10, calc.log(y0, base: 10) + (i + 0.5) / n * (calc.log(y1, base: 10) - calc.log(y0, base: 10)))
      draw.line(P(X(xm), Y(v * 1.03)), P(X(xm), Y(v * 0.97)), stroke: (paint: rgb("#e00000"), thickness: 1.6pt))
    }
  }

  // 青色 π/2 分数标注
  let xc = X(1.5725)
  T(P, xc, 512, "π", size: 11, fill: cyan)
  draw.line(P(xc - 14, 538), P(xc + 14, 538), stroke: (paint: cyan, thickness: 1pt))
  T(P, xc, 560, "2", size: 11, fill: cyan)
})
