// 图 4.4 含复利回报的价值构成（50 年：本金、单利与复利）
#import "../cf_common.typ": *

#fig(685, 445, {
  let x0 = 68
  let x1 = 660
  let ytop = 22
  let ybot = 380
  line(x0, ytop, x0, ybot, color: black, w: 1.2)
  line(x0, ybot, x1, ybot, color: black, w: 1.2)
  tc(30, 200, "价值（欧元）", size: 12, anchor: "west")
  for v in range(0, 80001, step: 20000) {
    let y = ym(v, 0, 80000, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#d9d9d9"), w: 0.6)
    tc(x0 - 6, y, if v == 0 { "0" } else { str(v / 1000) + "k" }, size: 10, anchor: "east")
  }
  for yr in range(0, 51, step: 5) {
    let x = xm(yr, 0, 50, x0, x1)
    line(x, ybot, x, ybot + 5, color: black, w: 1)
    tc(x, ybot + 18, str(yr), size: 10)
  }
  tc(620, 420, "年份", size: 12)
  // 50 根堆叠柱：初始 30,000 + 单利 + 复利（年利率 2%）
  for yr in range(0, 50) {
    let x = xm(yr, 0, 50, x0, x1)
    let w = (x1 - x0) / 52
    let orig = 30000
    let simple = 30000 * 0.02 * yr
    let total = 30000 * calc.pow(1.02, yr)
    let comp = calc.max(0, total - orig - simple)
    let y_orig = ym(orig, 0, 80000, ytop, ybot)
    let y_simple = ym(orig + simple, 0, 80000, ytop, ybot)
    let y_total = ym(total, 0, 80000, ytop, ybot)
    rect(x, y_orig, w, ybot - y_orig, fill: rgb("#2e5b9e"), stroke: none)
    rect(x, y_simple, w, y_orig - y_simple, fill: rgb("#dbe5f1"), stroke: none)
    rect(x, y_total, w, y_simple - y_total, fill: rgb("#1f3864"), stroke: none)
  }
  // 图例
  rect(150, 422, 14, 12, fill: rgb("#dbe5f1"), stroke: 0.8, color: rgb("#7f7f7f"))
  tc(170, 428, "30,000 的利息", size: 11, anchor: "west")
  rect(340, 422, 14, 12, fill: rgb("#1f3864"), stroke: none)
  tc(360, 428, "利息的利息", size: 11, anchor: "west")
  rect(510, 422, 14, 12, fill: rgb("#2e5b9e"), stroke: none)
  tc(530, 428, "原始 30,000", size: 11, anchor: "west")
})
