// 图 2.13 向电动汽车转型（2010—2030 年需求占比与转型曲线/BAU 曲线）
#import "../cf_common.typ": *

#fig(685, 308, {
  let x0 = 82
  let ytop = 22
  let ybot = 250
  let x1 = 470
  line(x0, ytop, x0, ybot, color: black, w: 1.4)
  line(x0, ybot, x1, ybot, color: black, w: 1.4)
  tc(x0 - 10, ytop + 4, "100%", size: 11, anchor: "east")
  tc(x0 - 10, ybot, "0%", size: 11, anchor: "east")
  tc(275, 294, "时间（年）", size: 12)
  tc(30, 138, "需求", size: 11, anchor: "west")
  tc(30, 154, "电动汽车", size: 11, anchor: "west")
  for (x, s, label) in ((x0, "2010", "2010"), (275, "2020", "2020"), (x1, "2030", "2030")) {
    line(x, ybot, x, ybot + 5, color: black, w: 1.2)
    tc(x, ybot + 22, label, size: 11)
  }
  // 顶部 100% 参考线与 2030 虚线
  line(x0, ytop, x1, ytop, color: rgb("#2e75b6"), w: 1, dash: "dashed")
  line(x1, ytop, x1, ybot, color: rgb("#2e75b6"), w: 1, dash: "dashed")
  // 转型曲线（红色指数上升至 100%）
  let trans = ()
  for i in range(41) {
    let t = i / 40
    let yv = 100 * (calc.exp(4.2 * t) - 1) / (calc.exp(4.2) - 1)
    trans.push((xm(t, 0, 1, x0, x1), ym(yv, 0, 100, ytop, ybot)))
  }
  poly(trans, stroke: 2.4, color: rgb("#ff0000"))
  // BAU 曲线（红色虚线，2030 年约 30%）
  let bau = ()
  for i in range(41) {
    let t = i / 40
    let yv = 30 * (calc.exp(1.2 * t) - 1) / (calc.exp(1.2) - 1)
    bau.push((xm(t, 0, 1, x0, x1), ym(yv, 0, 100, ytop, ybot)))
  }
  poly(bau, stroke: 2.2, color: rgb("#ff0000"), dash: "dashed")
  // 2020 年 Tesla 与 Volkswagen 两点
  let yt = ym(27, 0, 100, ytop, ybot)
  let yv = ym(10, 0, 100, ytop, ybot)
  circ(275, yt, 4, fill: rgb("#2e5b9e"), stroke: none)
  tc(270, yt - 18, "Tesla", size: 11, anchor: "east")
  circ(275, yv, 4, fill: rgb("#2e5b9e"), stroke: none)
  tc(282, yv + 4, "Volkswagen", size: 11, anchor: "west")
  tc(330, 112, "转型", size: 11)
  tc(330, 128, "curve", size: 11)
  tc(492, 16, "转型：2030 年电动汽车", size: 11, anchor: "west")
  tc(492, 240, "一切照旧：2030 年传统汽车", size: 11, anchor: "west")
})
