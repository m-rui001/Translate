// =====================================================================
// 图 5.1 —— 可持续系统设计中的规范、约束、设计空间与质量/功能目标结构
// 原图：pipeline_typst/uncertaintyengineering/figures/fig05-01.png（914×1003 px）
// 顶部“规范”→ 目标/约束 → 加权子目标、量化约束、受限设计空间 →
// 质量目标、质量约束、功能约束 → 非正式可接受性、努力与可用性、正式可接受性。
// 黑圆标号 a/b/c/d 与黑色菱形为原图中的连接节点；虚线表示利益相关者相关的
// 分配/衡量关系。灰底为不可直接量化的社会/组织类概念。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 914
#set page(width: 14cm, height: 1003 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")
#let c-gray = rgb("#e6e6e6")
#let c-gray2 = rgb("#ededed")

// 带底色的矩形框
#let box(x0, y0, x1, y1, fill: white, sw: 1.1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: sw * 1pt + c-ink)
}
// 实向下箭头
#let arrow-down(x, y0, y1) = {
  draw.line(P(x, y0), P(x, y1 - 8), stroke: 1.1pt + c-ink)
  draw.line(P(x, y1), P(x - 5.5, y1 - 11), P(x + 5.5, y1 - 11), close: true, fill: c-ink, stroke: none)
}
// 实向上箭头
#let arrow-up(x, y0, y1) = {
  draw.line(P(x, y0), P(x, y1 + 8), stroke: 1.1pt + c-ink)
  draw.line(P(x, y1), P(x - 5.5, y1 + 11), P(x + 5.5, y1 + 11), close: true, fill: c-ink, stroke: none)
}
// 虚线（无箭头）
#let dash-line(pts) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: c-ink, thickness: 1.0pt, dash: (4pt, 4pt)))
// 黑圆标号
#let badge(x, y, s) = {
  draw.circle(P(x, y), radius: 16 * u, fill: c-ink, stroke: none)
  draw.content(P(x, y), text(size: 11pt, fill: white)[#s], anchor: "center")
}

#canvas({
  draw.rect(P(0, 0), P(914, 1003), fill: white, stroke: none)

  // ===================== 顶部：规范 =====================
  box(98, 12, 662, 116, fill: white)
  draw.content(P(380, 32), text(size: 13pt)[规范], anchor: "center")
  draw.content(P(380, 62), text(size: 11pt)[在可持续系统设计背景下，即], anchor: "center")
  draw.content(P(380, 92), text(size: 11pt)[“最大化 质量服从功能”（第1.6节）], anchor: "center")
  // 分支箭头
  draw.line(P(378, 116), P(378, 132), stroke: 1.1pt + c-ink)
  draw.line(P(148, 132), P(585, 132), stroke: 1.1pt + c-ink)
  arrow-down(148, 132, 186)
  arrow-down(585, 132, 186)

  // ===================== 目标 / 约束 =====================
  box(28, 186, 265, 233, fill: c-gray2)
  draw.content(P(148, 210), text(size: 13pt)[目标], anchor: "center")
  box(470, 186, 710, 233, fill: white)
  draw.content(P(590, 210), text(size: 13pt)[约束], anchor: "center")
  // 目标 → 加权子目标；约束 → 量化约束 / 受限设计空间
  arrow-down(148, 233, 284)
  draw.line(P(590, 233), P(590, 262), stroke: 1.1pt + c-ink)
  draw.line(P(460, 262), P(764, 262), stroke: 1.1pt + c-ink)
  arrow-down(460, 262, 284)
  arrow-down(764, 262, 284)

  // ===================== 三类设计要素 =====================
  // 加权子目标（灰底）
  box(8, 284, 316, 563, fill: c-gray)
  draw.content(P(162, 314), text(size: 13pt)[加权子目标], anchor: "center")
  let l1 = ("由智能体近似", "在持续", "改进过程", "(CIP) 中，由目标", "特定权重因子控制")
  for (i, s) in l1.enumerate() {
    draw.content(P(162, 366 + i * 26), text(size: 10pt)[#s], anchor: "center")
  }
  draw.content(P(162, 540), text(size: 10pt)[例如影响  成本], anchor: "center")

  // 量化约束（白底）
  box(330, 284, 595, 563, fill: white)
  draw.content(P(462, 306), text(size: 13pt)[量化约束], anchor: "center")
  draw.content(P(462, 334), text(size: 13pt)[约束], anchor: "center")
  draw.content(P(462, 366), text(size: 10.5pt)[须], anchor: "center")
  draw.content(P(462, 398), text(size: 10.5pt)[在设计过程中], anchor: "center")
  draw.content(P(462, 430), text(size: 10.5pt)[达到], anchor: "center")
  draw.content(P(462, 540), text(size: 10pt)[例如目标  成本], anchor: "center")

  // 受限设计空间（白底）
  box(612, 284, 905, 563, fill: white)
  draw.content(P(758, 306), text(size: 13pt)[受限设计空间], anchor: "center")
  let l3 = ("限制可能的", "技术、资源、", "运行  模式、", "服务：", "- 通过创新扩展", "- 通过禁止受限")
  for (i, s) in l3.enumerate() {
    draw.content(P(758, 360 + i * 26), text(size: 10.5pt)[#s], anchor: "center")
  }
  draw.content(P(758, 522), text(size: 10.5pt)[例如无碳  能源], anchor: "center")

  // 三框 → 质量目标 / 质量约束 / 功能约束
  arrow-down(148, 563, 592)
  arrow-down(460, 563, 592)
  arrow-down(764, 563, 592)

  // ===================== 第二层：质量目标 / 质量约束 / 功能约束 =====================
  box(2, 592, 330, 650, fill: c-gray2)
  draw.content(P(166, 621), text(size: 13pt)[质量  目标], anchor: "center")
  box(330, 592, 595, 650, fill: white)
  draw.content(P(462, 621), text(size: 13pt)[质量  约束], anchor: "center")
  box(612, 592, 905, 650, fill: white)
  draw.content(P(758, 621), text(size: 13pt)[功能  约束], anchor: "center")

  // 标号圆
  badge(42, 600, "a")
  badge(338, 600, "b")
  badge(885, 600, "c")
  badge(888, 262, "d")

  // ===================== 菱形节点与连接 =====================
  // 黑色菱形
  let dc = (455, 752)
  let ds = 18
  draw.line(P(dc.at(0), dc.at(1) - ds), P(dc.at(0) + ds, dc.at(1)), P(dc.at(0), dc.at(1) + ds), P(dc.at(0) - ds, dc.at(1)), close: true, fill: c-ink, stroke: none)
  // 实线：菱形 → 质量约束
  draw.line(P(455, 734), P(455, 658), stroke: 1.1pt + c-ink)
  draw.line(P(455, 650), P(449.5, 661), P(460.5, 661), close: true, fill: c-ink, stroke: none)
  // 虚线：菱形 → 质量目标（左）
  dash-line(((437, 745), (207, 745), (207, 650)))
  draw.line(P(207, 650), P(201.5, 661), P(212.5, 661), close: true, fill: c-ink, stroke: none)
  // 虚线：菱形 → 功能约束（右）
  dash-line(((473, 745), (770, 745), (770, 650)))
  draw.line(P(770, 650), P(764.5, 661), P(775.5, 661), close: true, fill: c-ink, stroke: none)
  // 实线：非正式可接受性 → 质量目标
  arrow-up(150, 766, 650)

  // 菱形旁文字
  draw.content(P(365, 678), text(size: 10pt)[特定于利益相关者的], anchor: "center")
  draw.content(P(290, 702), text(size: 10pt)[分配], anchor: "center")
  draw.content(P(395, 702), text(size: 10pt)[衡量], anchor: "center")
  draw.content(P(322, 726), text(size: 10pt)[约束或目标], anchor: "center")

  // ===================== 底部三类可接受性 =====================
  box(10, 766, 285, 982, fill: c-gray2)
  draw.content(P(148, 798), text(size: 12.5pt)[非正式可接受性], anchor: "center")
  let b1 = ("通过  积极的用户", "体验、感知", "功能  性能", "（第1.6节、第3.5节", "第3个案例研究）")
  for (i, s) in b1.enumerate() {
    draw.content(P(148, 850 + i * 26), text(size: 10pt)[#s], anchor: "center")
  }

  box(312, 766, 585, 982, fill: c-gray2)
  draw.content(P(448, 798), text(size: 12.5pt)[努力与  可用性], anchor: "center")
  let b2 = ("努力以  衡量", "经济  或", "环境影响", "（第3.5节、第3.3节", "第1个案例研究）")
  for (i, s) in b2.enumerate() {
    draw.content(P(448, 850 + i * 26), text(size: 10pt)[#s], anchor: "center")
  }

  box(610, 766, 900, 982, fill: white)
  draw.content(P(755, 798), text(size: 12.5pt)[正式可接受性], anchor: "center")
  let b3 = ("通过确保法律", "符合性  或合规", "在……之间签订合同", "利益相关者", "（第5.1.3节、第5.1.6节）")
  for (i, s) in b3.enumerate() {
    draw.content(P(755, 850 + i * 26), text(size: 10pt)[#s], anchor: "center")
  }
})
