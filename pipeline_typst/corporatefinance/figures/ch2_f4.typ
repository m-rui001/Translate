// 图 2.4 有碳价和无碳价情况下的成本曲线（两面板）
#import "../cf_common.typ": *

#fig(685, 199, {
  // 左面板：无碳价
  let panel(x0, title, carbon) = {
    let x1 = x0 + 275
    let ytop = 45
    let ybot = 165
    tc(x0 + 135, 18, title, size: 12)
    line(x0, ytop, x0, ybot, color: black, w: 1.2)
    line(x0, ybot, x1, ybot, color: black, w: 1.2)
    tc(x0 + 135, 188, "产出", size: 10)
    tc(x0 - 6, 108, "成本", size: 10, anchor: "east")
    // 边际成本阶梯：前 60% 低成本，随后逐步下降（此处为水平阶梯）
    let steps = (0.18, 0.28, 0.45, 0.62, 0.78, 0.9)
    let costs = (20, 25, 32, 42, 55, 72)
    let pts = ((x0, ybot), )
    let ps = ((x0, ym(20, 0, 100, ytop, ybot)),)
    let prev = 20
    for i in range(steps.len()) {
      let xx = x0 + steps.at(i) * 275
      ps.push((xx, ym(costs.at(i), 0, 100, ytop, ybot)))
    }
    ps.push((x1, ym(72, 0, 100, ytop, ybot)))
    poly(ps, stroke: 2, color: if carbon { rgb("#c00000") } else { rgb("#2e75b6") })
    if carbon {
      // 碳价使成本曲线整体上移
      let ps2 = ((x0, ym(34, 0, 100, ytop, ybot)),)
      for i in range(steps.len()) {
        let xx = x0 + steps.at(i) * 275
        ps2.push((xx, ym(costs.at(i) + 14, 0, 100, ytop, ybot)))
      }
      ps2.push((x1, ym(86, 0, 100, ytop, ybot)))
      poly(ps2, stroke: 2, color: rgb("#c00000"), dash: "dashed")
    }
  }
  panel(42, "无碳定价", false)
  panel(375, "有碳定价", true)
})
