// 图 19.13 风险债务价值表示为无风险债务减去公司价值的看跌期权
#import "../cf_common.typ": *

#fig(685, 416, {
  let x0 = 68
  let x1 = 642
  let ytop = 28
  let ybot = 362
  tc(355, 16, "风险债务价值：无风险债务减去资产看跌期权", size: 16)
  for v in range(0, 36, step: 5) {
    let y = ym(v, 0, 35, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#e6e6e6"), w: 0.7)
    tc(x0 - 6, y, str(v), size: 10, anchor: "east")
  }
  for v in range(0, 36, step: 1) {
    let x = xm(v, 0, 35, x0, x1)
    if v > 0 { tc(x, ybot + 16, str(v), size: 9.5) }
  }
  line(x0, ytop, x0, ybot, color: rgb("#7f7f7f"), w: 1)
  line(x0, ybot, x1, ybot, color: rgb("#7f7f7f"), w: 1)
  tc(x0 + 4, ybot + 16, "0", size: 9.5)
  draw.content((22, -(ytop + (ybot - ytop) / 2)), text(size: 9.5pt, rotate(-90deg, reflow: true)[债务的偿付]), anchor: "center")
  tc((x0 + x1) / 2, ybot + 36, "标的资产价值：公司价值", size: 11)
  // 无风险债务：10 的水平线
  line(x0, ym(10, 0, 35, ytop, ybot), x1, ym(10, 0, 35, ytop, ybot), color: rgb("#4472c4"), w: 1.6, dash: "dashed")
  // 风险债务：从 0 线性上升到 (5,10)，随后 10
  line(x0, ym(0, 0, 35, ytop, ybot), xm(5, 0, 35, x0, x1), ym(10, 0, 35, ytop, ybot), color: rgb("#c0392b"), w: 2.8)
  line(xm(5, 0, 35, x0, x1), ym(10, 0, 35, ytop, ybot), x1, ym(10, 0, 35, ytop, ybot), color: rgb("#c0392b"), w: 2.8)
  // 写出的看跌期权：0 到 0，随后下降
  line(x0, ym(0, 0, 35, ytop, ybot), xm(5, 0, 35, x0, x1), ym(0, 0, 35, ytop, ybot), color: rgb("#00b050"), w: 2.8)
  // 关键点
  let p5 = xm(5, 0, 35, x0, x1)
  circ(p5, ym(10, 0, 35, ytop, ybot), 7.5, fill: rgb("#e03020"), stroke: none)
  circ(p5, ym(0, 0, 35, ytop, ybot), 6.5, fill: rgb("#00b050"), stroke: none)
  let p20 = xm(20, 0, 35, x0, x1)
  circ(p20, ym(10, 0, 35, ytop, ybot), 7.5, fill: rgb("#00b050"), stroke: none)
  circ(p20, ym(10, 0, 35, ytop, ybot), 3, fill: rgb("#ffd966"), stroke: none)
  draw.line((p5, -ym(10, 0, 35, ytop, ybot)), (p5, -ym(0, 0, 35, ytop, ybot)), stroke: (paint: rgb("#404040"), thickness: 1.2pt, dash: "dashed"))
  // 红色说明框（左）
  rect(80, 96, 244, 70, fill: rgb("#d92020"), stroke: none)
  tb(202, 131, 230, [公司价值低于行权价（5）时风险债务价值低于无风险价值（10）], size: 11, fill: white)
  poly(((180, 166), (200, 166), (184, 190)), fill: rgb("#d92020"), stroke: none, close: true)
  // 绿色说明框（右）
  rect(330, 58, 250, 66, fill: rgb("#00b050"), stroke: none)
  tb(455, 91, 236, [公司当前价值为 20、行权价为 5 时风险债务价值为 10], size: 11, fill: white)
  poly(((420, 124), (440, 124), (424, 148)), fill: rgb("#00b050"), stroke: none, close: true)
  line(430, 146, p20, ym(10, 0, 35, ytop, ybot) - 10, color: rgb("#00b050"), w: 1.6)
  // 图例
  line(190, 398, 226, 398, color: rgb("#c0392b"), w: 2.6)
  tc(232, 398, "风险债务", size: 11, anchor: "west")
  line(330, 398, 366, 398, color: rgb("#4472c4"), w: 1.6, dash: "dashed")
  tc(372, 398, "无风险债务", size: 11, anchor: "west")
  line(490, 398, 526, 398, color: rgb("#00b050"), w: 2.6)
  tc(532, 398, "卖出看跌期权", size: 11, anchor: "west")
})
