// 图 5.3 消费者剩余（供需曲线与剩余三角区）
#import "../cf_common.typ": *

#fig(685, 638, {
  let x0 = 80
  let y0 = 560
  let x1 = 610
  let ytop = 40
  // 消费者剩余阴影三角（绿色）
  poly(((88, 72), (88, 292), (360, 292)), fill: rgb("#a9d18e"), stroke: none, close: true)
  // 坐标轴
  line(x0, y0, x1, y0, color: black, w: 3, arrow: true, mark-size: 1.0)
  line(x0, y0, x0, ytop, color: black, w: 3, arrow: true, mark-size: 1.0)
  tc(24, 26, "价格", size: 18)
  tc(640, 602, "数量", size: 18)
  tc(60, 606, "0", size: 18)
  // 需求曲线（橙）与供给曲线（蓝）
  line(88, 72, 575, 475, color: rgb("#ed7d31"), w: 3)
  line(88, 472, 575, 138, color: rgb("#4472c4"), w: 3)
  // 均衡点与虚线
  let eqx = 360
  let eqy = 292
  circ(eqx, eqy, 8, fill: rgb("#ed7d31"), stroke: none)
  line(eqx, eqy, eqx, y0, color: black, w: 2, dash: "dashed")
  line(88, eqy, eqx, eqy, color: black, w: 2, dash: "dashed")
  tc(eqx, 596, "Q", size: 18, fill: rgb("#2e75b6"), weight: "bold")
  tc(60, eqy, "P", size: 18, fill: rgb("#2e75b6"), weight: "bold")
  circ(88, 72, 8, fill: rgb("#ed7d31"), stroke: none)
  circ(88, 292, 8, fill: rgb("#ed7d31"), stroke: none)
  tc(74, 46, "p", size: 18)
  tc(88, 34, "最大值", size: 12)
  // 差额标注
  line(50, 72, 50, 292, color: black, w: 1.6)
  line(50, 72, 62, 72, color: black, w: 1.6)
  line(50, 292, 62, 292, color: black, w: 1.6)
  tc(36, 180, "ΔP", size: 18, anchor: "east")
  line(88, 322, 360, 322, color: black, w: 1.6)
  line(88, 310, 88, 334, color: black, w: 1.6)
  line(360, 310, 360, 334, color: black, w: 1.6)
  tc(225, 352, "ΔQ", size: 18)
  // 文字
  tc(196, 190, "消费品", size: 18)
  tc(196, 220, "剩余", size: 18)
  tc(390, 148, "均衡", size: 18)
  line(375, 170, 365, 205, color: black, w: 2, arrow: true)
})
