// 图 19.14 到期前时点 t 的期权价值（内在价值与时间价值）
#import "../cf_common.typ": *

#fig(685, 466, {
  let x0 = 90
  let x1 = 662
  let ytop = 16
  let ybot = 396
  for v in range(0, 7, step: 1) {
    let y = ym(v, 0, 6, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#e6e6e6"), w: 0.8)
    tc(x0 - 10, y, str(v), size: 15, anchor: "east")
  }
  for v in range(0, 11, step: 1) {
    let x = xm(v, 0, 10, x0, x1)
    line(x, ybot, x, ybot + 5, color: black, w: 1)
    tc(x, ybot + 24, str(v), size: 15)
  }
  line(x0, ytop, x0, ybot, color: black, w: 1.2)
  line(x0, ybot, x1, ybot, color: black, w: 1.2)
  draw.content((24, -200), text(size: 15pt, rotate(-90deg, reflow: true)[价值]), anchor: "center")
  tc(520, 452, "股票价格", size: 15)
  // 内在价值：0 到 5 为 0，之后线性上升
  line(x0, ym(0, 0, 6, ytop, ybot), xm(5, 0, 10, x0, x1), ym(0, 0, 6, ytop, ybot), color: rgb("#4472c4"), w: 3)
  line(xm(5, 0, 10, x0, x1), ym(0, 0, 6, ytop, ybot), xm(10, 0, 10, x0, x1), ym(5, 0, 6, ytop, ybot), color: rgb("#4472c4"), w: 3)
  // 期权价值：在内在价值之上，带时间价值
  let optpts = ()
  for i in range(0, 101) {
    let sp = i / 10
    let intrinsic = calc.max(sp - 5, 0)
    let tv = 0.18 + 0.06 * calc.max(5 - sp, 0) + 0.03 * calc.max(sp - 5, 0)
    let val = intrinsic + tv
    optpts.push((xm(sp, 0, 10, x0, x1), ym(val, 0, 6, ytop, ybot)))
  }
  poly(optpts, stroke: 3.2, color: rgb("#a85a1f"))
  // 时间价值双向箭头
  let sx = xm(4.7, 0, 10, x0, x1)
  line(sx, ym(0.18, 0, 6, ytop, ybot), sx, ym(0.98, 0, 6, ytop, ybot), color: black, w: 2, both: true, mark-size: 0.6)
  tc(340, 314, "时间价值", size: 15)
  tc(360, 62, "期权价值", size: 15)
  tc(470, 230, "内在价值", size: 15)
  tc(sx, ybot + 44, "行权价 K", size: 15)
  line(xm(5, 0, 10, x0, x1), ybot, xm(5, 0, 10, x0, x1), ybot - 14, color: black, w: 1.6)
})
