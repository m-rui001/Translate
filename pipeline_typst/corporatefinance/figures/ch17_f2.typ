// 图 17.2 财务报告的局限（六条带编号的局限）
#import "../cf_common.typ": *

#fig(685, 267, {
  let cols = (rgb("#9fbf3b"), rgb("#7ac143"), rgb("#6cc5a2"), rgb("#62b8bc"), rgb("#7f95b5"), rgb("#8078b5"))
  let items = (
    "难以应对多样化用户需求",
    "可比性差",
    "回望式需求与前瞻式需求",
    "聚焦制造与金融资产，而非无形资产",
    "监管不一致",
    "聚焦合规",
  )
  for i in range(6) {
    let y = 2 + i * 44
    let col = cols.at(i)
    rect(26, y, 658, 32, fill: col, stroke: none, radius: 3)
    tc(42, y + 16, items.at(i), size: 12.5, fill: white, anchor: "west")
    circ(18, y + 10, 17, fill: white, stroke: 4, color: col)
  }
  // 左侧连接斜线
  line(18, 12, 18, 252, color: rgb("#4472c4"), w: 1.4, dash: "dashed")
})
