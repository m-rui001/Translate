// 图 15.2 M 公司在杠杆上升时的股权资本成本（MM 命题二）
#import "../cf_common.typ": *

#fig(685, 418, {
  let x0 = 82
  let x1 = 662
  let ytop = 14
  let ybot = 350
  tc(26, 200, "财务资本成本", size: 13, anchor: "west")
  for v in range(0, 31, step: 5) {
    let y = ym(v, 0, 30, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#e0e0e0"), w: 0.8)
    tc(x0 - 8, y, str(v) + "%", size: 13, anchor: "east")
  }
  for v in range(0, 101, step: 10) {
    let x = xm(v, 0, 100, x0, x1)
    tc(x, ybot + 16, str(v) + "%", size: 13)
  }
  tc(360, 408, "杠杆 = 债务/价值", size: 14)
  line(x0, ytop, x0, ybot, color: black, w: 1.2)
  line(x0, ybot, x1, ybot, color: black, w: 1.2)
  // r_equity 红色虚线（凸起上升）
  let eq = ()
  for i in range(0, 101, step: 2) {
    let lev = i
    let re = 7.0 + 0.095 * lev + 0.00018 * lev * lev
    eq.push((xm(lev, 0, 100, x0, x1), -ym(re, 0, 30, ytop, ybot)))
  }
  draw.line(..eq, stroke: (paint: rgb("#e03020"), thickness: 2.8pt, dash: "dashed"))
  tc(458, 130, "$r_(\"equity\")$", size: 17)
  // WACC 灰色横线
  line(x0, ym(7, 0, 30, ytop, ybot), x1, ym(7, 0, 30, ytop, ybot), color: rgb("#a6a6a6"), w: 5)
  tc(560, 238, "WACC", size: 17)
  // r_debt 蓝色虚线（缓慢上升）
  let db = ()
  for i in range(0, 101, step: 2) {
    let lev = i
    let rd = 2.2 + 0.038 * lev + 0.00001 * lev * lev
    db.push((xm(lev, 0, 100, x0, x1), -ym(rd, 0, 30, ytop, ybot)))
  }
  draw.line(..db, stroke: (paint: rgb("#4472c4"), thickness: 2.8pt, dash: "dashed"))
  tc(608, 286, "$r_(\"debt\")$", size: 17)
})
