// 图 12.8 分散化收益递减（组合标准差随股票数量下降并趋于市场风险）
#import "../cf_common.typ": *

#fig(685, 579, {
  let x0 = 74
  let x1 = 662
  let ytop = 36
  let ybot = 490
  tc(358, 14, "投资组合标准差", size: 14, anchor: "west")
  for v in (0, 0.2, 0.4, 0.6, 0.8, 1.0) {
    let y = ym(v, 0, 1.05, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#e0e0e0"), w: 0.8)
    tc(x0 - 10, y, str(v * 1.0), size: 12, anchor: "east")
  }
  for v in range(0, 301, step: 50) {
    let x = xm(v, 0, 330, x0, x1)
    line(x, ybot, x, ybot + 5, color: black, w: 1)
    tc(x, ybot + 20, str(v), size: 11)
  }
  line(x0, ytop, x0, ybot, color: black, w: 1.6)
  line(x0, ybot, x1, ybot, color: black, w: 1.6)
  tc(360, 560, "投资组合中的股票数量", size: 13)
  // 组合标准差曲线：约 0.30 + 0.70/n^0.55
  let pts = ()
  for i in range(1, 331) {
    let v = 0.30 + 0.72 / calc.pow(i, 0.62)
    pts.push((xm(i, 0, 330, x0, x1), ym(v, 0, 1.05, ytop, ybot)))
  }
  poly(pts, stroke: 2.2, color: black)
  // 市场风险水平虚线
  let ymarket = ym(0.30, 0, 1.05, ytop, ybot)
  line(x0, ymarket, x1, ymarket, color: black, w: 2, dash: "dashed")
  // 双向红色箭头：公司特定风险
  let xa = 105
  let ya = ym(0.56, 0, 1.05, ytop, ybot)
  let yb = ym(0.38, 0, 1.05, ytop, ybot)
  line(xa, ya, xa + 36, yb - 18, color: rgb("#c00000"), w: 3.4, both: true, mark-size: 0.8)
  tc(300, 230, "公司特有风险", size: 13, anchor: "west")
  // 双向红色箭头：市场风险
  let xmkt = xm(78, 0, 330, x0, x1)
  line(xmkt, ym(0.30, 0, 1.05, ytop, ybot) + 40, xmkt, ybot - 2, color: rgb("#c00000"), w: 3.4, both: true, mark-size: 0.8)
  tc(300, 420, "市场风险", size: 13, anchor: "west")
})
