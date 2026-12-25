// 图 12.5 回报的概率分布（三情景离散概率柱状图）
#import "../cf_common.typ": *

#fig(685, 365, {
  let x0 = 70
  let x1 = 650
  let ytop = 22
  let ybot = 300
  for v in range(0, 61, step: 10) {
    let y = ym(v, 0, 60, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#e0e0e0"), w: 0.8)
    tc(x0 - 8, y, str(v) + "%", size: 12, anchor: "east")
  }
  line(x0, ytop, x0, ybot, color: black, w: 1.2)
  line(x0, ybot, x1, ybot, color: black, w: 1.2)
  tc(22, 160, "概率", size: 13, anchor: "west")
  tc(360, 348, "收益", size: 14)
  let bars = ((190, 25, "-5%"), (360, 50, "10%"), (530, 25, "25%"))
  for (cx, v, lab) in bars {
    let yv = ym(v, 0, 60, ytop, ybot)
    rect(cx - 42, yv, 84, ybot - yv, fill: rgb("#4472c4"), stroke: none)
    tc(cx, yv - 12, str(v) + "%", size: 12)
    tc(cx, ybot + 18, lab, size: 12)
  }
})
