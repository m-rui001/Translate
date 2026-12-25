// 图 2.5 碳价导致的利润变化（各公司利润变动柱状图）
#import "../cf_common.typ": *

#fig(685, 380, {
  let x0 = 62
  let x1 = 660
  let ytop = 32
  let ybot = 348
  // 纵轴 -150..250
  for v in range(-150, 251, step: 50) {
    let y = ym(v, -150, 250, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#d9d9d9"), w: 0.7)
    tc(x0 - 8, y, str(v), size: 11, anchor: "east")
  }
  line(x0, ytop, x0, ybot, color: black, w: 1.2)
  let zero = ym(0, -150, 250, ytop, ybot)
  line(x0, zero, x1, zero, color: black, w: 1.4)
  tc(360, 14, "利润率变化（美元）", size: 14)
  // 六家公司
  let bars = ((130, 50), (240, 50), (350, 200), (460, 50), (570, -100), (648, 0))
  let labs = ("矿业公司 1", "Co2", "Co3", "Co4", "Co5", "Co6")
  for i in range(bars.len()) {
    let (cx, v) = bars.at(i)
    let yv = ym(v, -150, 250, ytop, ybot)
    let top = calc.min(zero, yv)
    let h = calc.abs(zero - yv)
    if h > 0 { rect(cx - 28, top, 56, h, fill: rgb("#a6a6a6"), stroke: none) }
    tc(cx, ybot - 6, labs.at(i), size: 10.5)
  }
})
