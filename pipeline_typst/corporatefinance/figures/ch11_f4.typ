// 图 11.4 Inditex 认定的重大议题（20 项议题及子议题）
#import "../cf_common.typ": *

#fig(685, 407, {
  let ink = rgb("#1f1f1f")
  let head = rgb("#d9d9d9")
  // 左表 1–9
  let ltab = (
    (1, rgb("#4472c4"), "伦理行为与治理", ("可持续公司治理", "企业伦理", "企业透明度与负责任的实践", "反腐败", "申诉机制")),
    (2, rgb("#8faadc"), "风险管理与控制系统", ("财务风险管理与控制系统", "非财务风险管理与控制系统", "网络安全")),
    (3, rgb("#b4c7e7"), "利益相关方参与", ("利益相关方承诺", "透明度与持续对话", "联盟与伙伴关系")),
    (4, rgb("#70ad47"), "负责任的传播", ("负责任的传播与营销", "产品信息与标签", "品牌管理")),
    (5, rgb("#548235"), "价值链透明度与可追溯性", ("原材料可追溯性", "流程可追溯性", "透明度")),
    (6, rgb("#a9d18e"), "负责任的采购实践", ("供应商关系", "负责任采购培训与承诺")),
    (7, rgb("#f4b183"), "价值创造", ("财务业绩", "对社会的社会经济影响", "纳税贡献与税务透明度", "社区投资")),
    (8, rgb("#f8cbad"), "创新", ("数字化", "可持续性创新", "流程创新")),
    (9, rgb("#d9d9d9"), "客户导向", ("销售实践", "购物体验")),
  )
  let rtab = (
    (10, rgb("#a9d18e"), "多元、平等与包容", ("多元", "平等待遇", "包容")),
    (11, rgb("#a9d18e"), "就业质量", ("就业", "薪酬", "劳资关系")),
    (12, rgb("#a9d18e"), "人权", ("人权战略", "尽职调查程序")),
    (13, rgb("#f8cbad"), "安全健康的环境", ("工作场所", "供应链", "商业空间")),
    (14, rgb("#f4b183"), "人才管理", ("人才吸引", "人才发展", "人才保留")),
    (15, rgb("#f8cbad"), "社会可持续的生产环境", ("员工福祉", "产业关系", "生活工资", "女性赋权")),
    (16, rgb("#f4b183"), "气候变化", ("脱碳", "能源管理", "排放")),
    (17, rgb("#f4b183"), "环境足迹最小化", ("用水量", "废弃物管理", "化学品管理及制造中的可持续流程")),
    (18, rgb("#f8cbad"), "自然资源保护", ("生物多样性", "动物福利")),
    (19, rgb("#8faadc"), "产品可持续性", ("可持续原材料", "产品质量、健康与安全")),
    (20, rgb("#b4c7e7"), "循环性", ("生态设计", "包装", "回收")),
  )
  let draw-table(side, x0, rows, maxn, has-topic) = {
    let y = 2
    if has-topic {
      rect(x0, y, 335, 18, fill: head, stroke: 0.6, color: rgb("#7f7f7f"))
      tc(x0 + 28, y + 9, "序号", size: 8)
      tc(x0 + 124, y + 9, "重大议题", size: 8)
      tc(x0 + 270, y + 9, "子议题", size: 8)
      y += 20
    }
    for row in rows {
      let n = row.at(0)
      let col = row.at(1)
      let title = if has-topic { row.at(2) } else { row.at(2) }
      let subs = if has-topic { row.at(3) } else { row.at(3) }
      // 估算换行后的标题行数与子议题行数（每行约 48 个字符）
      let title-lines = calc.ceil(title.len() / 30)
      let sub-lines = 0
      for sub in subs {
        sub-lines += calc.ceil(sub.len() / 48)
      }
      let step = 8.4
      let h = 8 + sub-lines * step + calc.max(title-lines - 1, 0) * 6.6
      rect(x0, y, 26, h, fill: col, stroke: 0.6, color: rgb("#7f7f7f"))
      tc(x0 + 13, y + h / 2, str(n), size: 7.0)
      rect(x0 + 26, y, 176, h, fill: white, stroke: 0.6, color: rgb("#7f7f7f"))
      tb(x0 + 31, y + 1.2, 166, title, size: 6.0, anchor: "north", al: left, lh: 0.05em)
      rect(x0 + 202, y, 133, h, fill: white, stroke: 0.6, color: rgb("#7f7f7f"))
      let yy = y + 1.2 + (title-lines - 1) * 6.6
      for j in range(subs.len()) {
        let sub = subs.at(j)
        let lines = calc.ceil(sub.len() / 48)
        tb(x0 + 207, yy, 124, "• " + sub, size: 5.2, anchor: "north", al: left, lh: 0.02em)
        yy += lines * step
      }
      y += h
    }
  }
  draw-table("left", 2, ltab, 9, false)
  draw-table("right", 348, rtab, 20, true)
})
