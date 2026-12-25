// 图 19.10 以收益结构表示的看跌—看涨平价关系（S + P = B + C）
#import "../cf_common.typ": *

#fig(685, 386, {
  let g = rgb("#00b050")
  opt(18, 34, 160, 108, "S", ((0, 0), (20, 20)), color: g, ymin: -20, ymax: 20, xlabel: "标的资产价值")
  opt(240, 34, 160, 108, "P", ((0, 10), (10, 0), (20, 0)), color: g, ymin: -20, ymax: 20, xlabel: "标的资产价值")
  oplus(205, 68, color: g, s: 32)
  // 右侧大加号/等号
  rect(416, 150, 32, 12, fill: g, stroke: none)
  rect(426, 140, 12, 32, fill: g, stroke: none)
  rect(414, 170, 36, 12, fill: g, stroke: none)
  opt(18, 240, 160, 108, "B", ((0, 10), (20, 10)), color: g, ymin: -20, ymax: 20, xlabel: "标的资产价值")
  oplus(205, 272, color: g, s: 32)
  opt(240, 240, 160, 108, "C", ((0, 0), (10, 0), (20, 10)), color: g, ymin: -20, ymax: 20, xlabel: "标的资产价值")
  // 等号/加号：S+P = B+C 排版在右中部
  rect(410, 200, 34, 12, fill: g, stroke: none)
  rect(420, 190, 14, 32, fill: g, stroke: none)
  opt(452, 130, 200, 112, "S+P=B+C", ((0, 10), (10, 10), (20, 20)), color: g, ymin: -20, ymax: 20, xlabel: "标的资产价值")
})
