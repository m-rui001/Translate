// 图 11.7 Inditex 综合价值估计（SV+/SV-/EV-/FV/IV 柱状图）
#import "../cf_common.typ": *

#fig(685, 250, {
  let x0 = 58
  let x1 = 672
  let ytop = 34
  let ybot = 218
  tc(360, 14, "Inditex 综合价值估计", size: 15, weight: "bold")
  for v in range(-200, 301, step: 100) {
    let y = ym(v, -200, 300, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#ececec"), w: 0.8)
    tc(x0 - 8, y, str(v), size: 12, anchor: "east")
  }
  line(x0, ytop, x0, ybot, color: rgb("#7f7f7f"), w: 1.2)
  let zero = ym(0, -200, 300, ytop, ybot)
  line(x0, zero, x1, zero, color: rgb("#404040"), w: 1.4)
  draw.content((16, -(ytop + (ybot - ytop) / 2)), text(size: 12pt, rotate(-90deg, reflow: true)[单位：十亿欧元]), anchor: "center")
  let bars = ((128, 283, rgb("#0d0d0d")), (268, -137, rgb("#d92020")), (400, -183, rgb("#e03020")), (540, 79, rgb("#0d0d0d")), (642, 42, rgb("#0d0d0d")))
  let labs = ("正 SV", "负 SV", "负 EV", "FV", "IV")
  for i in range(5) {
    let (cx, v, col) = bars.at(i)
    let yv = ym(v, -200, 300, ytop, ybot)
    rect(cx - 26, calc.min(zero, yv), 52, calc.abs(zero - yv), fill: col, stroke: none)
    tc(cx, if v >= 0 { yv - 12 } else { yv + 14 }, str(v), size: 12, weight: "bold")
    tc(cx, if v >= 0 { zero + 16 } else { zero - 16 }, labs.at(i), size: 11.5)
  }
})
