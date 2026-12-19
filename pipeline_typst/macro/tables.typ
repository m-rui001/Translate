// 全书表格（Typst 重建；文字中文化，数据保留原表）
#let _tstyle = (size: 8.2pt, stroke: 0.45pt + luma(140), inset: 3.2pt)
#let _c(x) = text(size: 8.2pt, x)

#let _tab-7-1() = {
  set text(size: 8.2pt)
  table(
    columns: (auto, auto, auto, auto),
    align: (left, center, center, center),
    stroke: 0.45pt + luma(140),
    inset: 3.4pt,
    table.header([], [*MRW 1985*], [*Acemoglu 2000*], [*Update 2017*]),
    table.cell(colspan: 4, align: center)[*更新：\ 人均 GDP 对数*],
    [$log(s_k)$], [1.42#text(size: 6.4pt, "***") \ (.14)], [1.22#text(size: 6.4pt, "***") \ (.13)], [.96#text(size: 6.4pt, "*") \ (.48)],
    [$log(n+g+delta)$], [−1.97#text(size: 6.4pt, "***") \ (.56)], [−1.59#text(size: 6.4pt, "***") \ (.36)], [−1.48#text(size: 6.4pt, "***") \ (.21)],
    [隐含 $alpha$], [.59], [.55], [.49],
    [调整后 $R^2$], [.59], [.49], [.49],
  )
  v(0.2em)
  align(left, text(size: 7.4pt)[注：#text(size: 6.4pt, "*") $p < 0.1$；#text(size: 6.4pt, "**") $p < 0.05$；#text(size: 6.4pt, "***") $p < 0.01$。])
}

#let _tab-7-2() = {
  set text(size: 8.2pt)
  table(
    columns: (auto, auto, auto, auto),
    align: (left, center, center, center),
    stroke: 0.45pt + luma(140),
    inset: 3.4pt,
    table.header([], [*MRW 1985*], [*Acemoglu 2000*], [*Update 2017*]),
    table.cell(colspan: 4, align: center)[*更新：\ 人均 GDP 对数*],
    [$log(s_k)$], [.69#text(size: 6.4pt, "***") \ (.13)], [.96#text(size: 6.4pt, "***") \ (.13)], [.71 \ (.44)],
    [$log(n+g+delta)$], [−1.73#text(size: 6.4pt, "***") \ (.41)], [−1.06#text(size: 6.4pt, "***") \ (.33)], [−1.43#text(size: 6.4pt, "***") \ (.19)],
    [$log(s_h)$], [.66#text(size: 6.4pt, "***") \ (.07)], [.70#text(size: 6.4pt, "***") \ (.13)], [1.69#text(size: 6.4pt, "***") \ (.43)],
    [隐含 $alpha$], [.30], [.36], [.28],
    [隐含 $beta$], [.28], [.26], [.33],
    [调整后 $R^2$], [.78], [.60], [.59],
  )
  v(0.2em)
  align(left, text(size: 7.4pt)[注：#text(size: 6.4pt, "*") $p < 0.1$；#text(size: 6.4pt, "**") $p < 0.05$；#text(size: 6.4pt, "***") $p < 0.01$。])
}

#let _tab-2-1() = {
  set text(size: 8.2pt)
  table(
    columns: (auto, auto, auto, auto),
    align: (center, center, center, center),
    stroke: 0.45pt + luma(140),
    inset: 3.4pt,
    table.header([$s_1 \/ s_2$], [$alpha = 1\/3$], [$alpha = 1\/2$], [$alpha = 2\/3$]),
    [1], [0%], [0%], [0%],
    [1.5], [22%], [50%], [125%],
    [2], [41%], [100%], [300%],
    [3], [73%], [200%], [800%],
  )
}

#let _tab-14-1() = {
  set text(size: 7.6pt)
  table(
    columns: (1fr, auto, auto, auto, auto),
    align: (left, center, center, center, center),
    stroke: 0.4pt + luma(145),
    inset: 2.6pt,
    table.header([*变量 $x$*], [*标准差*], [$x(t-1)$], [$x(t)$], [$x(t+1)$]),
    table.cell(colspan: 5, align: center)[*美国经济的周期行为：关键变量对趋势的偏离，1954:1–1982:4*],
    table.cell(colspan: 5, align: center)[*GNP 与各变量的交叉相关*],
    [国民生产总值], [1.8%], [.82], [1.00], [.82],
    [*个人消费支出*], [], [], [], [],
    [　服务], [.6], [.66], [.72], [.61],
    [　非耐用品], [1.2], [.71], [.76], [.59],
    [*固定投资支出*], [5.3], [.78], [.89], [.78],
    [　非住宅投资], [5.2], [.54], [.79], [.86],
    [　　建筑物], [4.6], [.42], [.62], [.70],
    [　　设备], [6.0], [.56], [.82], [.87],
    [*资本存量*], [], [], [], [],
    [　非农存货总量], [1.7], [.15], [4.8], [.68],
    [　非住宅建筑物], [.4], [−.20], [−.03], [.16],
    [　非住宅设备], [1.0], [.03], [.23], [.41],
    [*劳动投入*], [], [], [], [],
    [　非农工时], [1.7], [.57], [.85], [.89],
    [　制造业平均每周工时], [1.0], [.76], [.85], [.61],
    [生产率（GNP/工时）], [1.0], [.51], [.34], [−.04],
  )
  v(0.2em)
  align(left, text(size: 7.2pt)[基本数据来源：Citicorp 的 Citibase 数据库。])
}

#let _tab-14-2() = {
  set text(size: 7.6pt)
  table(
    columns: (1fr, auto, auto, auto, auto),
    align: (left, center, center, center, center),
    stroke: 0.4pt + luma(145),
    inset: 2.6pt,
    table.header([*变量 $x$*], [*标准差*], [$x(t-1)$], [$x(t)$], [$x(t+1)$]),
    table.cell(colspan: 5, align: center)[*Kydland-Prescott 经济的周期行为#text(size: 6.4pt, "*")*],
    table.cell(colspan: 5, align: center)[*GNP 与各变量的交叉相关*],
    [国民生产总值], [1.79% \ (.13)], [.60 \ (.07)], [1.00 \ (—)], [.60 \ (.07)],
    [消费], [.45 \ (.05)], [.47 \ (.05)], [.85 \ (.02)], [.71 \ (.04)],
    [投资], [5.49 \ (.41)], [.52 \ (.09)], [.88 \ (.03)], [.78 \ (.03)],
    [存货存量], [2.20 \ (.37)], [.14 \ (.14)], [.60 \ (.08)], [.52 \ (.05)],
    [资本存量], [.47 \ (.07)], [−.05 \ (.07)], [.02 \ (.06)], [.25 \ (.07)],
    [工时], [1.23 \ (.09)], [.52 \ (.09)], [.95 \ (.01)], [.55 \ (.06)],
    [生产率（GNP/工时）], [.71 \ (.06)], [.62 \ (.05)], [.86 \ (.02)], [.56 \ (.10)],
    [实际利率（年度）], [.22 \ (.03)], [.65 \ (.07)], [.60 \ (.20)], [.36 \ (.15)],
  )
  v(0.2em)
  align(left, text(size: 7.2pt)[#text(size: 6.4pt, "*") 这些是 20 次模拟的均值，每次模拟长 116 期；括号内数字为标准误。来源：Kydland and Prescott（1984）。])
}

#let _tab-17-1() = {
  set text(size: 7.0pt)
  table(
    columns: (1.55fr, 0.55fr, 0.55fr, 3.9fr, 0.85fr),
    align: (left, center, center, left, center),
    stroke: 0.4pt + luma(145),
    inset: 2.2pt,
    table.header([*活动类型*], [*低估计*], [*高估计*], [*ARRA 主要条款*], [*2009–2019 年预算成本*]),
    table.cell(colspan: 5, align: center)[*估计产出乘数与《2009 年美国复苏与再投资法案》主要条款的预算成本*],
    [联邦政府商品与服务采购], [1.0], [2.5], [Division A, Title II: Other; Title IV: Energy Efficiency and Renewable Energy; Title IV: Innovative Technology Loan Guarantee Program; Title IV: Other Energy Programs; Title V: Federal Buildings Fund; Title VIII: National Institutes of Health; Title VIII: Other Department of Health and Human Services], [\$88 billion],
    [向州和地方政府的基础设施转移支付], [1.0], [2.5], [Division A, Title VII: Clean Water and Drinking Water State Revolving Funds; Title XI: Other Housing Assistance; Title XII: Highway Construction; Title XII: Other Transportation], [\$44 billion],
    [向州和地方政府的其他转移支付], [0.7], [1.9], [Division A, Title VIII: Education for the Disadvantaged; Title VIII: Special Education; Title IX: State Fiscal Stabilization Fund; Division B, Title V: State Fiscal Relief Fund], [\$215 billion],
    [向个人的转移支付], [0.8], [2.2], [Division A, Title I: Supplemental Nutrition Assistance Program; Title VIII: Student Financial Assistance; Division B, Title II: Unemployment Compensation; Title III: Health Insurance Assistance], [\$100 billion],
    [向退休人员的一次性支付], [0.2], [1.2], [Division B, Title II: Economic Recovery Payments, Temporary Aid to Needy Families, and Child Support#super[c]], [\$18 billion],
    [面向中低收入人群的两年减税], [0.5], [1.7], [Division B, Title I: Refundable Tax Credits; Making Work Pay Credit;#super[d] American Opportunity Tax Credit#super[d]], [\$168 billion],
    [面向高收入人群的一年减税], [0.1], [0.5], [Increase in Individual AMT Exemption Amount#super[d]], [\$70 billion],
    [延长首次购房者税收抵免], [0.2], [1.0], [Extension of First-Time Homebuyer Credit#super[d]], [\$7 billion],
  )
  v(0.2em)
  align(left, text(size: 7.0pt)[#super[a] 来自 CBO（2009）的估计；#super[b] 2009–2019 年预算成本；#super[c] 儿童支持；#super[d] 税收条款。])
}

#let _tab-17-2() = {
  set text(size: 7.4pt)
  let vals = (
    (35, 2.1, 1.7, 1.4, 1.0, 0.7, 0.3),
    (40, 2.4, 2.0, 1.6, 1.2, 0.8, 0.4),
    (45, 2.7, 2.2, 1.7, 1.3, 0.9, 0.4),
    (50, 3.0, 2.5, 1.9, 1.4, 1.0, 0.5),
    (55, 3.3, 2.7, 2.1, 1.6, 1.0, 0.5),
    (60, 3.6, 2.9, 2.3, 1.7, 1.1, 0.6),
    (65, 3.9, 3.2, 2.5, 1.9, 1.2, 0.6),
    (70, 4.2, 3.4, 2.7, 2.0, 1.3, 0.7),
    (75, 4.5, 3.7, 2.9, 2.2, 1.4, 0.7),
    (80, 4.8, 3.9, 3.1, 2.3, 1.5, 0.8),
    (85, 5.0, 4.2, 3.3, 2.5, 1.6, 0.8),
    (90, 5.3, 4.4, 3.5, 2.6, 1.7, 0.8),
    (95, 5.6, 4.7, 3.7, 2.7, 1.8, 0.9),
    (100, 5.9, 4.9, 3.9, 2.9, 1.9, 0.9),
    (110, 6.5, 5.4, 4.3, 3.2, 2.1, 1.0),
    (120, 7.1, 5.9, 4.7, 3.5, 2.3, 1.1),
    (130, 7.7, 6.4, 5.0, 3.8, 2.5, 1.2),
    (140, 8.3, 6.9, 5.4, 4.0, 2.7, 1.3),
    (150, 8.9, 7.4, 5.8, 4.3, 2.9, 1.4),
    (160, 9.5, 7.8, 6.2, 4.6, 3.0, 1.5),
  )
  table(
    columns: (auto, auto, auto, auto, auto, auto, auto),
    align: center,
    stroke: 0.4pt + luma(145),
    inset: 2.3pt,
    table.header([*公共债务 / GDP (%)*], table.cell(colspan: 6)[*GDP 增长率 (%)*]),
    table.header([], [*1*], [*2*], [*3*], [*4*], [*5*], [*6*]),
    ..vals.map(r => (str(r.at(0)), ..r.slice(1).map(v => str(v)))).flatten(),
  )
}

#let tab-body(num) = {
  if num == "2.1" { _tab-2-1() }
  else if num == "7.1" { _tab-7-1() }
  else if num == "7.2" { _tab-7-2() }
  else if num == "14.1" { _tab-14-1() }
  else if num == "14.2" { _tab-14-2() }
  else if num == "17.1" { _tab-17-1() }
  else if num == "17.2" { _tab-17-2() }
  else { rect(width: 6cm, height: 2cm, stroke: 0.5pt)[表 #num] }
}
