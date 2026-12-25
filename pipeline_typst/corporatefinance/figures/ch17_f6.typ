// 图 17.6 BMW 投资者演示幻灯片（六大战略主题）
#import "../cf_common.typ": *

#fig(685, 331, {
  let navy = rgb("#1f3a6e")
  let blue = rgb("#2f5597")
  rect(2, 2, 681, 327, fill: blue, stroke: none)
  // 左侧图标列
  let ink = rgb("#ecf0f7")
  // 1) BMW 圆标 + 飞机发动机 + Rolls-Royce
  circ(36, 22, 15, fill: white, stroke: 2.4, color: navy)
  circ(36, 22, 8, fill: navy, stroke: none)
  line(36, 14, 36, 30, color: white, w: 1.4)
  line(28, 22, 44, 22, color: white, w: 1.4)
  ell(84, 22, 18, 7, fill: none, stroke: 1.6, color: white)
  ell(84, 22, 8, 5, fill: none, stroke: 1.4, color: white)
  tc(118, 16, "ROLLS-ROYCE", size: 9, fill: white, anchor: "west")
  tc(118, 28, "MOTOR CARS LIMITED", size: 6, fill: white, anchor: "west")
  // 2) 叶子
  ell(58, 72, 22, 11, fill: none, stroke: 2, color: white)
  line(40, 78, 76, 66, color: white, w: 1.6)
  // 3) 循环箭头
  circ(58, 126, 15, fill: none, stroke: 2, color: white)
  poly(((58, 104), (66, 114), (52, 116)), fill: white, stroke: none, close: true)
  poly(((58, 148), (64, 138), (50, 136)), fill: white, stroke: none, close: true)
  // 4) 电池
  rect(42, 172, 30, 20, fill: none, stroke: 2, color: white, radius: 2)
  rect(72, 177, 5, 10, fill: white, stroke: none)
  poly(((60, 175), (53, 183), (60, 183), (56, 191), (64, 181), (57, 181)), fill: white, stroke: none, close: true)
  // 5) 手机/云
  rect(44, 220, 20, 34, fill: none, stroke: 2, color: white, radius: 2)
  ell(74, 238, 15, 9, fill: white, stroke: none)
  tc(74, 238, "☁", size: 13, fill: blue)
  // 6) 折线图
  line(42, 294, 74, 294, color: white, w: 2)
  poly(((44, 290), (54, 278), (62, 284), (74, 268)), stroke: 2, color: white)
  // 文本行
  let rows = (
    (22, "一流个性化出行——我们在为未来高端个性化出行制定标准方面发挥先锋作用，将驾乘乐趣与责任担当融为一体。"),
    (72, "可持续性——宝马集团是一家全面可持续发展的公司，为可持续的未来出行承担责任。对宝马的每一笔投资都是可持续投资。"),
    (124, "创新与灵活——宝马集团是汽车行业的创新先锋。我们的商业模式以持续转型与灵活应变为基础，百余年来长盛不衰。"),
    (176, "电动化——凭借灵活性和永久改造的工厂，自 2023 年起我们将提供具吸引力的纯电动汽车产品，覆盖当前 90% 的市场细分。"),
    (228, "数字化——我们在车辆数字化与互联方面制定标准，并发挥远程软件升级的竞争优势。"),
    (282, "财务业绩——稳健的资产负债表和行业领先的信用评级为我们带来财务稳定。我们设定雄心勃勃的盈利与现金流目标，并持续可靠地派发股利。"),
  )
  for (y, s) in rows {
    tb(120, y, 552, s, size: 10.5, fill: white, anchor: "north", al: left, lh: 0.6em)
  }
  // 横向分隔线
  for y in (58, 110, 162, 214, 268) {
    line(4, y, 682, y, color: rgb("#8ea9db"), w: 0.8)
  }
})
