// 图 14.2 阿尔法与证券市场线（Nestlé 与 Apple 的偏离）
#import "../cf_common.typ": *

#fig(685, 398, {
  let x0 = 92
  let x1 = 644
  let ytop = 22
  let ybot = 330
  for v in range(0, 13, step: 2) {
    let y = ym(v, 0, 12, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#d9d9d9"), w: 0.8)
    tc(x0 - 8, y, str(v) + "%", size: 13, anchor: "east")
  }
  for v in (0, 0.5, 1, 1.5, 2) {
    let x = xm(v, 0, 2, x0, x1)
    line(x, ybot, x, ybot + 5, color: black, w: 1)
    tc(x, ybot + 22, str(v * 1.0), size: 13)
  }
  line(x0, ytop, x0, ybot, color: black, w: 1.2)
  line(x0, ybot, x1, ybot, color: black, w: 1.2)
  tc(28, 180, "期望收益", size: 14, anchor: "west")
  tc(608, 378, "贝塔", size: 14)
  // 证券市场线
  line(x0, ym(2, 0, 12, ytop, ybot), x1, ym(10, 0, 12, ytop, ybot), color: rgb("#4472c4"), w: 4)
  tc(430, 32, "证券市场线", size: 13)
  line(530, 44, 530, 86, color: rgb("#4472c4"), w: 1.6, dash: "dashed", arrow: true)
  // Nestlé：beta 0.7, return 6.8（在 SML 上方）
  let nx = xm(0.7, 0, 2, x0, x1)
  let ny = ym(6.8, 0, 12, ytop, ybot)
  circ(nx, ny, 7.5, fill: rgb("#141414"), stroke: none)
  tc(nx, ny - 24, "雀巢", size: 13, weight: "bold")
  // Apple：beta 1.15, return 4.2（在 SML 下方）
  let ax = xm(1.15, 0, 2, x0, x1)
  let ay = ym(4.2, 0, 12, ytop, ybot)
  circ(ax, ay, 7.5, fill: rgb("#141414"), stroke: none)
  tc(ax, ay + 28, "苹果", size: 13, weight: "bold")
  // Alpha 花括号
  let sml-n-y = ym(2 + 0.7 * 4, 0, 12, ytop, ybot)
  poly(((nx - 22, sml-n-y), (nx - 26, ny + 4), (nx - 30, ny + 2), (nx - 30, (ny + sml-n-y) / 2), (nx - 36, (ny + sml-n-y) / 2), (nx - 30, (ny + sml-n-y) / 2 + 1), (nx - 30, sml-n-y - 2), (nx - 26, sml-n-y - 4), (nx - 22, sml-n-y)), stroke: 1.2, color: black)
  tc(nx - 46, (ny + sml-n-y) / 2, "阿尔法", size: 13, anchor: "east")
  let sml-a-y = ym(2 + 1.15 * 4, 0, 12, ytop, ybot)
  poly(((ax - 22, ay - 2), (ax - 26, ay - 4), (ax - 30, ay - 2), (ax - 30, (ay + sml-a-y) / 2), (ax - 36, (ay + sml-a-y) / 2), (ax - 30, (ay + sml-a-y) / 2 + 1), (ax - 30, sml-a-y - 2), (ax - 26, sml-a-y + 4), (ax - 22, sml-a-y + 2)), stroke: 1.2, color: black)
  tc(ax + 14, (ay + sml-a-y) / 2, "阿尔法", size: 13, anchor: "west")
  // 无风险利率
  tc(180, 262, "无风险", size: 13, anchor: "west")
  tc(180, 282, "利率", size: 13, anchor: "west")
  line(172, 270, xm(0.12, 0, 2, x0, x1), ym(2.2, 0, 12, ytop, ybot), color: rgb("#5b9bd5"), w: 1.6, dash: "dashed", arrow: true)
})
