// 图 9.7 综合价值的构成及公司 X 的股权份额（EV+/EV-/SV+/SV-/Debt/Equity）
#import "../cf_common.typ": *

#fig(685, 317, {
  let x0 = 44
  let x1 = 678
  let ytop = 18
  let ybot = 272
  for v in range(-40, 41, step: 10) {
    let y = ym(v, -40, 40, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#d9d9d9"), w: 0.9)
    tc(x0 - 8, y, str(v), size: 12, anchor: "east")
  }
  line(x0, ytop, x0, ybot, color: rgb("#404040"), w: 1.4)
  let zero = ym(0, -40, 40, ytop, ybot)
  line(x0, zero, x1, zero, color: rgb("#404040"), w: 1.4)
  let bars = ((105, 1.5, rgb("#4472c4")), (210, -30, rgb("#e03020")), (320, 8, rgb("#4472c4")), (425, -13, rgb("#e03020")), (530, 25, rgb("#5b9bd5")), (625, 35, rgb("#4472c4")))
  let labs = ("EV+", "EV-", "SV+", "SV-", "债务", "权益")
  for i in range(bars.len()) {
    let (cx, v, col) = bars.at(i)
    let yv = ym(v, -40, 40, ytop, ybot)
    let top = calc.min(zero, yv)
    rect(cx - 26, top, 52, calc.abs(zero - yv), fill: col, stroke: if labs.at(i) in ("债务", "权益") { 2.2 } else { none }, color: black)
    tc(cx, zero + 18, labs.at(i), size: 12, weight: "bold")
  }
})
