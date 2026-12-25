// 图 2.16 在约束条件下优化综合价值（目标、约束与综合价值）
#import "../cf_common.typ": *

#fig(685, 394, {
  let blue = rgb("#4472c4")
  let orange = rgb("#c55a11")
  // 顶部综合价值
  label-box(260, 2, 160, 64, [综合价值], fill: blue, size: 12)
  // 三个目标框
  label-box(102, 126, 128, 74, [财务价值], fill: blue, size: 12)
  label-box(266, 126, 128, 74, [社会价值], fill: blue, size: 12)
  label-box(438, 126, 128, 74, [环境价值], fill: blue, size: 12)
  // 三个约束框
  label-box(102, 290, 128, 82, [考虑转型], fill: orange, size: 11)
  label-box(266, 290, 128, 82, [社会基础], fill: orange, size: 11)
  label-box(438, 290, 128, 82, [行星边界], fill: orange, size: 11)
  // 目标之间的双向箭头
  let dbl(x1, y1, x2, y2) = line(x1, y1, x2, y2, color: rgb("#0d0d0d"), w: 4, both: true, mark-size: 0.8)
  dbl(230, 163, 265, 163)
  dbl(394, 163, 437, 163)
  // 目标到综合价值
  dbl(215, 126, 272, 68)
  dbl(330, 124, 330, 68)
  dbl(445, 126, 388, 68)
  // 约束到目标
  let up(x, y1, y2) = line(x, y1, x, y2, color: rgb("#0d0d0d"), w: 4, arrow: true, mark-size: 0.8)
  up(166, 288, 204)
  up(330, 288, 204)
  up(502, 288, 204)
  // 左侧行标题
  tc(12, 163, "目标", size: 13, anchor: "west", weight: "bold")
  tc(12, 330, "约束", size: 13, anchor: "west", weight: "bold")
})
