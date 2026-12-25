// 图 19.26 DSM 产品 Bovaer 的利润图（甲烷税 × 利润）
#import "../cf_common.typ": *

#fig(685, 373, {
  let x0 = 66
  let x1 = 662
  let ytop = 10
  let ybot = 322
  let orange = rgb("#e5792b")
  for v in range(-6, 9, step: 2) {
    let y = ym(v, -6, 8, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#e6e6e6"), w: 0.8)
    tc(x0 - 8, y, str(v), size: 13, anchor: "east")
  }
  line(x0, ytop, x0, ybot, color: black, w: 1.2)
  let zero = ym(0, -6, 8, ytop, ybot)
  line(x0, zero, x1, zero, color: black, w: 1.6)
  // 横轴刻度 1..15
  for i in range(1, 16) {
    let x = xm(i, 0.5, 15.5, x0, x1)
    line(x, zero, x, zero + 6, color: black, w: 1)
    tc(x, zero + 24, str(i), size: 13)
  }
  draw.content((20, -(ytop + (ybot - ytop) / 2)), text(size: 15pt, rotate(-90deg, reflow: true)[利润]), anchor: "center")
  tc(596, zero + 70, "Methane tax", size: 17)
  // 利润折线：1-5 为 -4，之后线性上升到 15 处为 6
  let pts = ((0.5, -4), (5, -4), (15, 6), (15.5, 6))
  let ps = pts.map(((a, b)) => (xm(a, 0.5, 15.5, x0, x1), -ym(b, -6, 8, ytop, ybot)))
  draw.line(..ps, stroke: (paint: orange, thickness: 3.4pt))
})
