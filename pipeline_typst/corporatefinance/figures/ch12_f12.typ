// 图 12.12 系统性风险的来源（F、S、E 三类风险）
#import "../cf_common.typ": *

#fig(685, 498, {
  let blue = rgb("#4472c4")
  circ(342, 138, 122, fill: blue, stroke: none)
  tc(342, 138, "F 风险", size: 30, fill: white, weight: "bold")
  circ(155, 360, 152, fill: blue, stroke: none)
  tc(155, 360, "S 风险", size: 30, fill: white, weight: "bold")
  circ(530, 360, 152, fill: blue, stroke: none)
  tc(530, 360, "E 风险", size: 30, fill: white, weight: "bold")
})
