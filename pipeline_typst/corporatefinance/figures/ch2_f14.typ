// 图 2.14 价值创造轮廓的转变（2020 与 2040 两个面板对比）
#import "../cf_common.typ": *

#fig(685, 277, {
  let panel(x0, title, vals) = {
    let x1 = x0 + 290
    let ytop = 46
    let ybot = 245
    tc(x0 + 145, 16, title, size: 12)
    for v in range(-20, 16, step: 5) {
      let y = ym(v, -20, 15, ytop, ybot)
      line(x0, y, x1, y, color: rgb("#d9d9d9"), w: 0.6)
      tc(x0 - 5, y, str(v), size: 9.5, anchor: "east")
    }
    line(x0, ytop, x0, ybot, color: black, w: 1)
    let zero = ym(0, -20, 15, ytop, ybot)
    line(x0, zero, x1, zero, color: black, w: 1.2)
    let labs = ("FV", "SV", "EV")
    for i in range(3) {
      let cx = x0 + 75 + i * 105
      let v = vals.at(i)
      let yv = ym(v, -20, 15, ytop, ybot)
      rect(cx - 26, calc.min(zero, yv), 52, calc.abs(zero - yv), fill: rgb("#8faadc"), stroke: none)
      tc(cx, zero + 14, labs.at(i), size: 10)
    }
  }
  panel(52, "2020 年价值创造概况", (10, -2.2, -15))
  panel(395, "2040 年价值创造概况", (9, 4, 2))
})
