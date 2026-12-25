// 图 19.12 用看跌—看涨平价关系表示的资产（S - B + (-P) + C）
#import "../cf_common.typ": *

#fig(685, 159, {
  let g = rgb("#00b050")
  opt(18, 24, 108, 100, "S", ((0, 0), (20, 20)), color: g, ymin: -20, ymax: 20, xstep: 2, xlabel: "标的资产价值：资产")
  // 等号
  rect(136, 68, 18, 10, fill: g, stroke: none)
  rect(136, 82, 18, 10, fill: g, stroke: none)
  opt(166, 24, 108, 100, "B", ((0, 10), (20, 10)), color: g, ymin: -20, ymax: 20, xstep: 2, xlabel: "标的资产价值：资产")
  // 加号
  rect(286, 74, 24, 9, fill: g, stroke: none)
  rect(293, 67, 9, 24, fill: g, stroke: none)
  opt(322, 24, 110, 100, "-P", ((0, -10), (10, 0), (20, 0)), color: g, ymin: -20, ymax: 20, xstep: 2, xlabel: "标的资产价值：资产")
  // 加号
  rect(444, 74, 24, 9, fill: g, stroke: none)
  rect(451, 67, 9, 24, fill: g, stroke: none)
  opt(512, 24, 112, 100, "C", ((0, 0), (10, 0), (20, 10)), color: g, ymin: -20, ymax: 20, xstep: 2, xlabel: "标的资产价值：资产")
})
