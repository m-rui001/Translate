// 图 13.2 证券市场线（Beta 与股权资本成本）
#import "../cf_common.typ": *

#fig(685, 404, {
  let x0 = 68
  let x1 = 655
  let ytop = 16
  let ybot = 328
  for v in range(0, 13, step: 2) {
    let y = ym(v, 0, 12, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#e0e0e0"), w: 0.8)
    tc(x0 - 8, y, str(v) + "%", size: 12, anchor: "east")
  }
  for v in (0, 0.5, 1, 1.5, 2) {
    let x = xm(v, 0, 2, x0, x1)
    tc(x, ybot + 22, str(v * 1.0), size: 12)
  }
  line(x0, ytop, x0, ybot, color: black, w: 1.2)
  line(x0, ybot, x1, ybot, color: black, w: 1.2)
  tc(30, 160, "成本……", size: 13, anchor: "west")
  tc(30, 180, "权益", size: 13, anchor: "west")
  tc(630, 388, "贝塔", size: 13)
  // 证券市场线
  line(x0, ym(2, 0, 12, ytop, ybot), x1, ym(10, 0, 12, ytop, ybot), color: rgb("#4472c4"), w: 3.4)
  // 参考点
  let bx = xm(1, 0, 2, x0, x1)
  let by = ym(6, 0, 12, ytop, ybot)
  line(x0, by, bx, by, color: black, w: 1.4)
  line(bx, by, bx, ybot, color: black, w: 1.4)
  tc(172, 52, "证券市场线", size: 13)
  line(bx + 12, 66, bx + 12, by - 12, color: rgb("#4472c4"), w: 2, dash: "dashed", arrow: true)
  tc(60, 228, "无风险", size: 13, anchor: "west")
  tc(98, 254, "利率", size: 13, anchor: "west")
  line(78, 208, 36, ym(2.7, 0, 12, ytop, ybot), color: rgb("#4472c4"), w: 2, dash: "dashed", arrow: true)
})
