// 图 6.13　每日异常数与每日新访客数的关系（双对数散点图 + 拟合直线）
// 原图：figures/6.13.png（761×740）
// 说明：数据为整数计数，青色十字落在整数格点上；红色直线为幂律拟合；
// 散点由确定性哈希按原图点云密度生成（非逐点精确）。
#import "kit_es.typ": *

#let W = 761
#let H = 740
#escanvas(W, H, 10cm, (P, u) => {
  let X(t) = logm(t, 0.75, 100, 140, 725)
  let Y(t) = logm(t, 0.75, 62, 640, 20)
  axis-y(P, 140, 640, 20, Y, ((1, "1"), (2, "2"), (5, "5"), (10, "10"), (20, "20"), (50, "50")), len: 6, labdx: 6, size: 11)
  axis-x(P, 140, 640, 725, X, ((1, "1"), (2, "2"), (5, "5"), (10, "10"), (20, "20"), (50, "50")), len: 6, labdy: 8, size: 11)
  TY(P, 42, 330, "异常（每日）", size: 13)
  T(P, 425, 725, "新访客（每日）", size: 13, anchor: "north")

  // 伪随机哈希
  let h(x, y) = calc.abs(calc.rem(calc.sin(x * 12.9898 + y * 78.233) * 43758.5453, 1.0))
  for x in range(1, 54) {
    for y in range(1, 62) {
      // 点云中心：随 x 线性上升后渐缓
      let yc = 0.35 * x + 0.6 * calc.sqrt(x)
      let l = calc.ln(y * 1.0) - calc.ln(yc * 1.0)
      let p = 0.62 * calc.exp(-(l * l) / (2 * 0.52 * 0.52))
      if y <= 2 { p = p + 0.22 }
      if h(x, y) < p {
        mark(P, X(x), Y(y), kind: "plus", color: cyan, size: 6.5, width: 1.5)
      }
    }
  }
  // 红色拟合线
  let rpts = ((1.55, 0.78), (2, 0.95), (5, 2.2), (10, 4.4), (20, 8.6), (50, 21.0), (85, 34.0))
  line(P, rpts.map(p => (X(p.at(0)), Y(p.at(1)))), color: rgb("#e00000"), width: 1.8)
})
