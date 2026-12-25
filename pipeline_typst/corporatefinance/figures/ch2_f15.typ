// 图 2.15 价值创造轮廓的替代转变（2025 年转型中与照常情景）
#import "../cf_common.typ": *

#fig(685, 277, {
  let panel(x0, title, vals) = {
    let x1 = x0 + 290
    let ytop = 56
    let ybot = 245
    tb(x0 + 145, 24, 280, title, size: 12)
    for v in range(-15, 16, step: 5) {
      let y = ym(v, -15, 15, ytop, ybot)
      line(x0, y, x1, y, color: rgb("#d9d9d9"), w: 0.6)
      tc(x0 - 5, y, str(v), size: 9.5, anchor: "east")
    }
    line(x0, ytop, x0, ybot, color: black, w: 1)
    let zero = ym(0, -15, 15, ytop, ybot)
    line(x0, zero, x1, zero, color: black, w: 1.2)
    let labs = ("FV", "SV", "EV")
    for i in range(3) {
      let cx = x0 + 75 + i * 105
      let v = vals.at(i)
      let yv = ym(v, -15, 15, ytop, ybot)
      rect(cx - 26, calc.min(zero, yv), 52, calc.abs(zero - yv), fill: rgb("#8faadc"), stroke: none)
      tc(cx, if v >= 0 { zero + 14 } else { zero - 14 }, labs.at(i), size: 10)
    }
  }
  panel(52, [2025 年价值创造概况——模型转变], (5, 0.6, -6.5))
  panel(395, [2025 年一切照旧的价值创造概况], (2, -2, -15))
})
