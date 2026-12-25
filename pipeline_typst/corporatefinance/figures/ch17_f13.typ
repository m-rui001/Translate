// 图 17.13 综合 IR 演示中的典型要点（四段式综合价值创造演示）
#import "../cf_common.typ": *

#fig(685, 368, {
  let items = (
    ("推介：为何投资这家公司？它如何在 E、S 和 F 上创造价值？", 6, 60, rgb("#70a3d8")),
    ("主要产品与市场、公司的竞争优势与挑战；各业务单元在 E、S、F 上的价值创造及其互动", 78, 60, rgb("#4ec3b8")),
    ("回顾：E、S、F 上的近期价值创造历史、产品推出、宏观/市场环境与行动", 150, 60, rgb("#46ba66")),
    ("展望：增长或削减成本的计划与前景，如何更好地在 E、S、F 上创造价值", 222, 60, rgb("#74b33c")),
  )
  for i in range(4) {
    let (s, y, h, col) = items.at(i)
    // 空白圆形节点（仅描边）
    circ(42, y + h / 2, 52, fill: white, stroke: 2.4, color: col)
    rect(82, y, 602, h, fill: col, stroke: none)
    tb(94, y + h / 2, 582, s, size: 12.5, fill: white, anchor: "west", al: left, lh: 0.6em)
  }
  // 节点之间的连接线
  line(42, 58, 42, 78, color: rgb("#70a3d8"), w: 1.6)
  line(42, 138, 42, 150, color: rgb("#46ba66"), w: 1.6)
  line(42, 210, 42, 222, color: rgb("#74b33c"), w: 1.6)
})
