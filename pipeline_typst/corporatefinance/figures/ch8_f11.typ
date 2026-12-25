// 图 8.11 公司综合价值的构成与债务份额（FV/SV/EV 与债务、股权）
#import "../cf_common.typ": *

#fig(685, 302, {
  let x0 = 54
  let x1 = 662
  let ytop = 24
  let ybot = 250
  for v in range(-40, 51, step: 10) {
    let y = ym(v, -40, 50, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#d9d9d9"), w: 0.8)
    tc(x0 - 8, y, str(v), size: 11, anchor: "east")
  }
  line(x0, ytop, x0, ybot, color: black, w: 1.2)
  let zero = ym(0, -40, 50, ytop, ybot)
  line(x0, zero, x1, zero, color: black, w: 1.4)
  let bars = ((105, 1.5, rgb("#4472c4")), (205, -30, rgb("#c00000")), (315, 8, rgb("#4472c4")), (415, -13, rgb("#c00000")), (520, 25, rgb("#5b9bd5")), (610, 35, rgb("#4472c4")))
  let labs = ("EV+", "EV-", "SV+", "SV-", "债务", "权益")
  for i in range(bars.len()) {
    let (cx, v, col) = bars.at(i)
    let yv = ym(v, -40, 50, ytop, ybot)
    let top = calc.min(zero, yv)
    rect(cx - 26, top, 52, calc.abs(zero - yv), fill: col, stroke: if labs.at(i) == "债务" { 2.4 } else { none }, color: black)
    tc(cx, zero + 18, labs.at(i), size: 11)
  }
})
