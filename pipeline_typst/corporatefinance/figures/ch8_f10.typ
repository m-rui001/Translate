// 图 8.10 综合价值的组成部分（FV、S 与 E 的组成成分）
#import "../cf_common.typ": *

#fig(685, 252, {
  let blue = rgb("#4472c4")
  // 左侧 FV 框
  rect(2, 92, 200, 64, fill: white, stroke: 1.4, color: black)
  tb(102, 124, 190, [财务价值（FV）企业价值 = 权益 + 债务], size: 10.5)
  // 大括号
  poly(((212, 80), (222, 82), (222, 120), (258, 124), (222, 128), (222, 166), (212, 168)), stroke: 1.4, color: black)
  // 右侧三个框
  rect(268, 2, 412, 60, fill: blue, stroke: none, radius: 4)
  tb(474, 32, 390, [社会价值（SV）：S 的组成部分 × 其价格], size: 12, fill: white, weight: "bold")
  rect(268, 86, 412, 60, fill: blue, stroke: none, radius: 4)
  tb(474, 116, 390, [环境价值（EV）：E 的组成部分 × 其价格], size: 12, fill: white, weight: "bold")
  rect(268, 170, 412, 60, fill: rgb("#2e5b9e"), stroke: none, radius: 4)
  tb(474, 200, 390, [综合价值（IV）= FV + SV + EV], size: 12, fill: white, weight: "bold")
  // 从括号到三个框的连线
  line(258, 124, 268, 32, color: black, w: 1.2)
  line(258, 124, 268, 116, color: black, w: 1.2)
  line(258, 124, 268, 200, color: black, w: 1.2)
})
