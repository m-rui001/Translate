// 图 17.10 内向视角下重要主题清单的扩大（两阶段双重重要性）
#import "../cf_common.typ": *

#fig(685, 358, {
  let blue = rgb("#4472c4")
  let lblue = rgb("#b4c7e7")
  // 左大圆
  circ(126, 178, 124, fill: blue, stroke: none)
  circ(126, 78, 68, fill: lblue, stroke: 1.2, color: rgb("#1f3864"))
  tc(126, 20, "向内聚焦", size: 11)
  tc(126, 42, "Material topics:", size: 11)
  let l1 = ("- 温室气体排放", "- 劳工实践", "- 商业伦理")
  for i in range(3) { tc(126, 56 + i * 14, l1.at(i), size: 10.5) }
  tb(126, 238, 170, [Outward focus \ Broad range of material topics], size: 11, fill: white)
  // 右大圆
  circ(556, 178, 124, fill: blue, stroke: none)
  circ(556, 88, 78, fill: lblue, stroke: 1.2, color: rgb("#1f3864"))
  tc(556, 24, "向内聚焦", size: 11)
  tc(556, 42, "Material topics:", size: 11)
  let l2 = ("- 温室气体排放", "- 污染", "- 生物多样性丧失", "- 稀缺资源使用", "- 职业健康与安全", "- 生活工资", "- 性别多样性", "- 商业伦理")
  for i in range(l2.len()) { tc(556, 56 + i * 11.5, l2.at(i), size: 9.5) }
  tb(556, 238, 180, [Outward focus \ Other material topics: \ - Human rights], size: 10.5, fill: white)
  // 中间箭头
  poly(((340, 162), (382, 162), (382, 148), (404, 172), (382, 196), (382, 182), (340, 182)), fill: blue, stroke: none, close: true)
})
