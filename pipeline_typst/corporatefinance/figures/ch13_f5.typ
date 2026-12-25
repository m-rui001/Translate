// 图 13.5 综合资本成本（环境资本负债与资产对 EV 的影响）
#import "../cf_common.typ": *

#fig(685, 363, {
  let x0 = 62
  let x1 = 662
  let ytop = 16
  let ybot = 302
  for v in range(0, 13, step: 2) {
    let y = ym(v, 0, 12, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#e0e0e0"), w: 0.8)
    tc(x0 - 10, y, str(v) + "%", size: 12, anchor: "east")
  }
  for v in range(-50, 51, step: 10) {
    let x = xm(v, -50, 50, x0, x1)
    line(x, ybot, x, ybot + 5, color: black, w: 1)
    tc(x, ybot + 20, str(v), size: 12)
  }
  line(x0, ytop, x0, ybot, color: black, w: 1.4)
  line(x0, ybot, x1, ybot, color: black, w: 1.4)
  tc(650, 344, "EV", size: 13)
  // E 资本成本曲线（左高右低）
  let pts = ()
  for i in range(41) {
    let ev = -50 + i * 2.5
    // 拟合原图曲线：(-50, 9.8%)、(0, 6%)、(50, 4.6%)
    let r = 3.785 + 2.215 * calc.exp(-0.02 * ev)
    pts.push((xm(ev, -50, 50, x0, x1), ym(r, 0, 12, ytop, ybot)))
  }
  poly(pts, stroke: 2.8, color: rgb("#4472c4"))
  // 6% 参考线与 0 点
  let zx = xm(0, -50, 50, x0, x1)
  let zy = ym(6, 0, 12, ytop, ybot)
  line(x0, zy, zx, zy, color: black, w: 1.4, dash: "dashed")
  line(zx, zy, zx, ybot, color: black, w: 1.4, dash: "dashed")
  circ(zx, zy, 12, fill: rgb("#ed7d31"), stroke: none)
  // 向左：E Liabilities；向右：E Assets（分列于 0 点两侧）
  poly(((242, 212), (296, 196), (296, 205), (350, 205), (350, 219), (296, 219), (296, 228)), fill: rgb("#4472c4"), stroke: none, close: true)
  poly(((482, 212), (428, 196), (428, 205), (374, 205), (374, 219), (428, 219), (428, 228)), fill: rgb("#4472c4"), stroke: none, close: true)
  tc(300, 258, "E 负债", size: 13)
  tc(430, 258, "E 资产", size: 13)
})
