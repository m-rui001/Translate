// 图 2.2 典型公司可能的价值创造轮廓
#import "../cf_common.typ": *

#fig(685, 411, {
  let x0 = 62
  let x1 = 640
  let ytop = 30
  let ybot = 380
  // 纵轴 -6..10
  for v in range(-6, 11, step: 2) {
    let y = ym(v, -6, 10, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#d9d9d9"), w: 0.7)
    tc(x0 - 8, y, str(v), size: 11, anchor: "east")
  }
  line(x0, ytop, x0, ybot, color: black, w: 1.2)
  tc(360, 14, "典型公司的价值创造概况", size: 13)
  // 五根柱
  let zero = ym(0, -6, 10, ytop, ybot)
  let bars = ((105, 8.9, rgb("#4472c4")), (235, 7.0, rgb("#5b9bd5")), (365, -4.9, rgb("#8faadc")), (495, 0.5, rgb("#b4c7e7")), (610, -4.9, rgb("#4472c4")))
  let labels = ("FV", "SV+", "SV-", "EV+", "EV-")
  for i in range(bars.len()) {
    let (cx, v, col) = bars.at(i)
    let yv = ym(v, -6, 10, ytop, ybot)
    let top = calc.min(zero, yv)
    let h = calc.abs(zero - yv)
    rect(cx - 26, top, 52, h, fill: col, stroke: none)
    tc(cx, zero + 18, labels.at(i), size: 11)
  }
})
