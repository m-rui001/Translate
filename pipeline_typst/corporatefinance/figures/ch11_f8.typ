// 图 11.8 Inditex 股东价值范式下的价值估计（仅 FV 为主导）
#import "../cf_common.typ": *

#fig(685, 282, {
  let x0 = 54
  let x1 = 640
  let ytop = 34
  let ybot = 244
  tc(350, 14, "股东价值范式下的 Inditex 价值估计", size: 15, weight: "bold")
  for v in range(-20, 101, step: 20) {
    let y = ym(v, -20, 100, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#ececec"), w: 0.8)
    tc(x0 - 8, y, str(v), size: 12, anchor: "east")
  }
  line(x0, ytop, x0, ybot, color: rgb("#7f7f7f"), w: 1.2)
  let zero = ym(0, -20, 100, ytop, ybot)
  line(x0, zero, x1, zero, color: rgb("#404040"), w: 1.4)
  draw.content((16, -(ytop + (ybot - ytop) / 2)), text(size: 12pt, rotate(-90deg, reflow: true)[单位：十亿欧元]), anchor: "center")
  let bars = ((118, 3, rgb("#0d0d0d")), (248, -1, rgb("#d92020")), (370, -2, rgb("#d92020")), (508, 79, rgb("#0d0d0d")), (608, 79, rgb("#0d0d0d")))
  let labs = ("正 SV", "负 SV", "负 EV", "FV", "IV")
  for i in range(5) {
    let (cx, v, col) = bars.at(i)
    let yv = ym(v, -20, 100, ytop, ybot)
    rect(cx - 28, calc.min(zero, yv), 56, calc.abs(zero - yv), fill: col, stroke: none)
    tc(cx, if v >= 0 { yv - 12 } else { yv + 14 }, str(v), size: 12, weight: "bold")
    tc(cx, if v >= 0 { zero + 16 } else { zero - 16 }, labs.at(i), size: 11.5)
  }
})
