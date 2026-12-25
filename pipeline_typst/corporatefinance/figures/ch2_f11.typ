// 图 2.11 公司价值创造轮廓（2020 年：FV/SV/EV 柱状图）
#import "../cf_common.typ": *

#fig(685, 566, {
  let x0 = 62
  let x1 = 660
  let ytop = 40
  let ybot = 530
  for v in range(-20, 16, step: 5) {
    let y = ym(v, -20, 15, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#d9d9d9"), w: 0.8)
    tc(x0 - 8, y, str(v), size: 12, anchor: "east")
  }
  line(x0, ytop, x0, ybot, color: black, w: 1.4)
  let zero = ym(0, -20, 15, ytop, ybot)
  line(x0, zero, x1, zero, color: black, w: 1.6)
  tc(345, 22, "2020 年价值创造概况", size: 15)
  let bars = ((135, 10.0), (345, -2.7), (555, -15.0))
  let labs = ("FV", "SV", "EV")
  for i in range(bars.len()) {
    let (cx, v) = bars.at(i)
    let yv = ym(v, -20, 15, ytop, ybot)
    let top = calc.min(zero, yv)
    rect(cx - 55, top, 110, calc.abs(zero - yv), fill: rgb("#8faadc"), stroke: none)
    tc(cx, if v >= 0 { zero + 18 } else { zero - 18 }, labs.at(i), size: 12.5)
  }
})
