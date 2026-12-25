// 图 1.4 管理可持续发展（三个层次及对应价值维度）
#import "../cf_common.typ": *

#fig(685, 403, {
  // 三层漏斗
  ell(250, 265, 245, 105, fill: rgb("#5cb85c"), stroke: none)
  ell(250, 265, 118, 52, fill: white, stroke: none)
  ell(250, 115, 140, 58, fill: rgb("#e2231a"), stroke: none)
  ell(250, 112, 66, 24, fill: white, stroke: none)
  rect(185, 20, 130, 44, fill: rgb("#e86a24"), stroke: none)
  ell(250, 20, 65, 15, fill: rgb("#f08c4b"), stroke: 2, color: rgb("#c55a11"))
  ell(250, 64, 65, 15, fill: rgb("#e86a24"), stroke: 2, color: rgb("#c55a11"))
  rect(185, 20, 130, 44, fill: rgb("#e86a24"), stroke: none)
  ell(250, 20, 65, 15, fill: rgb("#f08c4b"), stroke: 2, color: rgb("#c55a11"))
  tc(250, 44, "经济", size: 11, fill: white, weight: "bold")
  tc(250, 145, "社会", size: 11, fill: white, weight: "bold")
  tc(250, 352, "环境", size: 12, fill: white, weight: "bold")
  // 右侧三角形项目符号与说明
  let tri(x, y, col) = poly(((x, y), (x + 12, y + 6), (x, y + 12)), fill: col, stroke: none, close: true)
  tri(505, 86, rgb("#4472c4"))
  tc(528, 92, "财务收益与风险：F", size: 12, anchor: "west")
  tri(505, 168, rgb("#4472c4"))
  tc(528, 174, "对社会的影响：S", size: 12, anchor: "west")
  tri(505, 250, rgb("#4472c4"))
  tc(528, 256, "对环境的影响：E", size: 12, anchor: "west")
})
