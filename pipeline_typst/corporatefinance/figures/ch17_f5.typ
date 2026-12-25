// 图 17.5 IR 演示的典型要点（四段式投资者关系演示结构）
#import "../cf_common.typ": *

#fig(685, 281, {
  let items = (
    ("推介：为何投资这家公司？", 2, 44, rgb("#6f9fd8")),
    ("主要产品与市场、公司的竞争优势与挑战", 68, 58, rgb("#4eb6b6")),
    ("回顾：近期盈利历史、产品推出、宏观/市场环境与行动", 138, 58, rgb("#52b85b")),
    ("展望：增长或削减成本的计划与前景", 212, 58, rgb("#7ab93b")),
  )
  for (s, y, h, col) in items {
    rect(30, y, 652, h, fill: col, stroke: none)
    if y < 100 {
      circ(16, y + h / 2, 30, fill: white, stroke: 3, color: col)
    } else {
      circ(16, y + h / 2, 30, fill: white, stroke: 3, color: col)
    }
    tb(46, y + h / 2, 620, s, size: 12.5, fill: white, anchor: "west", al: left)
  }
  // 连接竖线
  line(16, 46, 16, 268, color: rgb("#8fb54a"), w: 2.4)
})
