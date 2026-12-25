// 图 11.2 Inditex 商业模式的三个组成部分（客户价值主张、利润公式、关键资源与流程）
#import "../cf_common.typ": *

#fig(685, 335, {
  let blue = rgb("#4472c4")
  let green = rgb("#70ad47")
  // 三列表头
  rect(2, 2, 214, 34, fill: blue, stroke: none)
  tc(109, 19, "客户价值主张", size: 13, fill: white)
  rect(232, 2, 214, 34, fill: green, stroke: none)
  tc(339, 19, "利润公式", size: 13, fill: white)
  rect(462, 2, 221, 34, fill: green, stroke: none)
  tc(572, 19, "关键资源与流程", size: 13, fill: white)
  // 三列内容区
  rect(2, 36, 214, 297, fill: rgb("#d6e0ef"), stroke: none)
  rect(232, 36, 214, 297, fill: rgb("#d6ead3"), stroke: none)
  rect(462, 36, 221, 297, fill: rgb("#d6ead3"), stroke: none)
  // 要点
  tb(10, 46, 200, [• Fashionable clothing at decent prices \ \ • In their own words (AR, p44): “to offer our customers fashion items (clothing, footwear, accessories and home textiles) that meet the most demanding design, safety, sustainability and quality standards, at affordable prices.”], size: 10.5, anchor: "north", al: left, lh: 0.6em)
  tb(240, 46, 200, [• 依靠规模与效率实现两位数 EBIT 利润率\ \ • 销售/投入资本 > 1\ \ • 因而 ROIC 较高], size: 10.5, anchor: "north", al: left, lh: 0.6em)
  tb(470, 46, 208, [• 8 brands \ \ • Integrated but outsourced supply chain \ \ • Frequent new collections \ \ • “Over time, we have developed a unique business model characterised by flexibility, integration, sustainability, creativity and innovation. Key to our management is the ongoing, centralised analysis of information on business development.” (AR, p44)], size: 10.5, anchor: "north", al: left, lh: 0.6em)
})
