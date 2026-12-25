// 图 10.8 ESG 整合尽职调查流程的要素（六列检查清单）
#import "../cf_common.typ": *

#fig(685, 204, {
  let blue = rgb("#4472c4")
  let cols = (
    ("财务", ("• 历史财务数据", "• 预测 / 管理层预测", "• 风险—收益评估", "• future financing rounds", "• 负责任的退出情景")),
    ("管理", ("• 组织架构图", "• 管理团队简历与业绩记录", "• 公司文化")),
    ("商业模式", ("• 客户价值主张", "• 盈利模式", "• 关键资源与流程", "• 可扩展性")),
    ("影响", ("• 历史影响价值创造数据", "• 变革理论")),
    ("竞争地位", ("• SWOT 分析", "• 知识产权", "• 市场", "• 客户群（现有、储备、目标、未来机会）", "• 竞争")),
    ("运营", ("• 供应链", "• 产品 / 服务")),
  )
  let xs = (2, 116, 230, 350, 456, 576)
  let ws = (108, 108, 114, 100, 114, 107)
  for i in range(cols.len()) {
    let x = xs.at(i)
    let w = ws.at(i)
    rect(x, 2, w, 30, fill: blue, stroke: none)
    tc(x + w / 2, 17, cols.at(i).at(0), size: 11, fill: white)
    rect(x, 32, w, 170, fill: rgb("#d9e2f3"), stroke: none)
    let lines = cols.at(i).at(1)
    for j in range(lines.len()) {
      tb(x + 4, 46 + j * 30, w - 8, lines.at(j), size: 8.6, anchor: "north", al: left)
    }
  }
})
