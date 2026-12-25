#import "../template.typ": *
// ============================================================
//  第 1 章　流行病学概述
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#1f2a30")
#let teal = rgb("#17546e")
#let ac = rgb("#2f8f7f")
#let amber = rgb("#b46a1c")
#let softb = rgb("#edf4f7")
#let softy = rgb("#fbf4e8")

// CeTZ 辅助：带文字圆角框
#let nbox(x, y, w, h, body, fill: white, sc: teal, size: 7.8pt) = {
  draw.rect((x - w / 2, y - h / 2), (x + w / 2, y + h / 2),
    fill: fill, stroke: (paint: sc, thickness: 0.75pt), radius: 0.05)
  draw.content((x, y), box(width: (w - 0.22) * 1cm, align(center, text(size: size, fill: ink, body))), anchor: "center")
}
// CeTZ 辅助：带箭头连线
#let arr(a, b, col: ac, dashed: false, trim: 0.0) = {
  let (dx, dy) = (b.at(0) - a.at(0), b.at(1) - a.at(1))
  let d = calc.sqrt(dx * dx + dy * dy)
  let u = (a.at(0) + dx / d * trim, a.at(1) + dy / d * trim)
  let v = (b.at(0) - dx / d * trim, b.at(1) - dy / d * trim)
  let st = if dashed { (paint: col, thickness: 0.8pt, dash: "dashed") } else { (paint: col, thickness: 0.8pt) }
  draw.line(u, v, stroke: st, mark: (end: "stealth", scale: 0.4, fill: col))
}
// 表内小型项目符号
#let bl(..items) = block(width: 100%, grid(
  columns: (0.75em, 1fr), column-gutter: 0.22em, row-gutter: 0.12em,
  align: (left + top, left + top),
  ..items.pos().map(it => (text(size: 6.8pt, fill: ac)[•], text(size: 7.4pt, it))).flatten()
))

= 第 1 章　流行病学概述

== 1.1　流行病学究竟是什么？

#block(width: 94%, inset: (left: 0.8em, right: 0.8em), stroke: (left: 2pt + ac), above: 0.6em, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
  #set text(size: 9.8pt)
  #text(style: "italic")[“流行病学是研究健康相关状态或事件（包括疾病）在人群中的分布及其决定因素，并将这一研究应用于控制疾病和其他健康问题的学科。”]
  #v(0.3em)
  #align(right)[——世界卫生组织#super[1,2]]
]

流行病学是公共卫生与人群健康的基石学科。流行病学研究被用于帮助控制人群中的健康问题。人群可以是某一家医院里的患者、某位执业医师接诊的患者、居住在某个城镇或若干城镇的居民，以及患有某种特定疾病的人。流行病学是研究健康相关状态或事件（包括疾病）在人群中的分布与决定因素，并将这一研究应用于控制疾病和其他健康问题的学科。#super[3,4] 简而言之，流行病学研究多少人病了、他们如何生病以及为什么生病。就本书的用途而言，流行病学对于临床决策（例如诊断）以及持续了解健康问题的“谁、什么、哪里、何时、为什么与如何”都很重要。

#glist(
  [*分布*——疾病发生的频率。它可能因人群组别的不同而不同。例如，美国国家卫生统计中心#super[6]（隶属美国疾病控制与预防中心#super[7]）每年发布的“美国十大死因”#super[5]（图 1.1）。],
  [*决定因素*——能够引起健康变化的因素。例如 CBRE 类因素（化学、生物、放射或爆炸性因素）、环境、压力以及健康的社会决定因素（见 1.2 节）。],
  [*健康相关状态或事件*——包括但不限于疾病、行为、卫生服务利用、药物和健康结局。例如传染病、残疾、医院床位容量、预期寿命、心理健康、慢性病和损伤。],
  [*应用*——流行病学有自己特有的测量方法，也应用生物统计学来识别和解决问题。],
  [*控制*——流行病学有四个目标：描述人群的健康状况、解释疾病的病因、预测疾病的发生以及控制疾病的发生。预防是最终的解决之道。预防分为一级预防、二级预防和三级预防三种类型（图 1.2、图 1.4）。],
)

#figimg("1.1", [美国前十大死因（2020 年）], "figures/fig1_1.svg", width: 86%)

== 1.1.1　一级、二级与三级预防

#figt("1.2", [一级、二级与三级预防], table(
  columns: (28%, 72%),
  align: (left + horizon, left + horizon),
  stroke: tstroke-full,
  inset: (x: 6pt, y: 4.5pt),
  table.header(thl[预防类型], thl[干预/方法（示例）]),
  tc[一级预防], tc[预防（例如限制使用电子屏幕的时间）],
  tc[二级预防], tc[筛查（例如面对面视野检查）],
  tc[三级预防], tc[治疗（例如白内障手术）],
))

我们在公共卫生和医疗保健中所做的大部分工作属于一级预防。其目标是防止某人患病、受伤或出现其他健康问题。并非每个人都会患每一种健康问题，但对于可能患病的人（易感者），我们希望有针对性地传递信息、利用临床标志物并推动行为改变来降低风险。例如，对于 COVID-19，我们的预防宣传和行动会鼓励接种疫苗、鼓励佩戴口罩，并在生病时居家休息。然而，对于卵巢癌，我们不会对遇到的每一位患者都进行同样的讨论。如果患者没有卵巢，他们就不易感，我们也就不会把他们作为这一预防的重点对象。

在某个时点，患者可能受到暴露，也就是可能真正接触到某种传染性病原体或致癌物，或者仅仅是某种行为引起了体内的病理改变。当这种情况发生时，它并不总是立即在临床上显现出来。例如，一个人感染了 HPV，感染发展为喉癌需要一段时间。在出现外在体征和症状之前，该疾病可能只能通过筛查发现，而筛查正是二级预防所使用的手段。筛查帮助我们发现那些否则要到临床阶段（出现体征和症状）才被发现的疾病。患者可能直到疾病在临床上已经明显、且已到了来不及干预的阶段才就诊，这一现象与健康的社会决定因素有关。这也是我们鼓励所有患者每年进行体检（包括血液检查以及美国预防服务工作组（USPSTF）#super[8] 推荐的其他筛查）的原因之一。我们的目标是在疾病处于亚临床阶段时尽可能多地作出诊断。这被称为领先时间。我们将在 4.5 节讨论领先时间及相关偏倚。并非所有健康状况都有可用的筛查工具。

#figcetz("1.3", [疾病自然史时间线], canvas({
  import draw: *
  let y0 = 1.25
  // 阶段框
  nbox(1.45, 2.55, 2.5, 0.62, [易感期], fill: softb, size: 8pt)
  nbox(4.65, 2.55, 3.4, 0.62, [亚临床疾病期], fill: softy, size: 8pt)
  nbox(8.2, 2.55, 2.9, 0.62, [临床疾病期], fill: rgb("#e8f3ea"), size: 8pt)
  nbox(11.65, 2.55, 2.4, 0.62, [康复、残疾\ 或死亡], fill: rgb("#f1ece9"), size: 8pt)
  // 主时间轴
  draw.line((0.3, y0), (12.9, y0), stroke: (paint: teal, thickness: 1.3pt), mark: (end: "stealth", scale: 0.5, fill: teal))
  // 分界刻度
  for x in (2.75, 6.55, 9.85, 11.35) {
    draw.line((x, y0 - 0.22), (x, y0 + 0.22), stroke: 0.9pt + teal)
  }
  // 标注
  draw.content((2.75, y0 - 0.46), text(size: 7.4pt, fill: ink)[暴露])
  draw.content((3.9, y0 - 0.78), text(size: 7.4pt, fill: ink)[病理改变发生])
  draw.content((6.55, y0 - 0.46), text(size: 7.4pt, fill: ink)[症状出现])
  draw.content((8.1, y0 - 0.46), text(size: 7.4pt, fill: ink)[通常诊断时点])
  draw.content((1.45, y0 + 0.44), text(size: 7.2pt, fill: luma(95))[尚未暴露])
  draw.content((4.65, y0 + 0.44), text(size: 7.2pt, fill: luma(95))[已暴露、尚无临床症状])
  draw.content((8.2, y0 + 0.44), text(size: 7.2pt, fill: luma(95))[出现体征与症状])
  draw.content((11.65, y0 + 0.44), text(size: 7.2pt, fill: luma(95))[结局])
}), width: 94%)

三级预防用于疾病已经在临床上明显的时候，此时我们需要尽量减少其长期影响。例如，白内障患者可能需要手术才能看得更清楚，并改善进行日常生活活动的能力；股骨骨折患者可能需要手术和康复才能重新行走。最终目标是预防长期残疾和死亡。

#exbox([示例：身体活动作为一种预防措施], [
  若要看一个更完整的例子，请参见图 1.4。如果我们想预防非传染性疾病（例如糖尿病），可以把身体活动作为一种预防措施。当然，身体活动并不是预防非传染性疾病的唯一组成部分，但它是一种已知的降低风险的工具。在这幅图中，我们会看到在“一级预防”之前还出现了一个“原始预防”（primordial prevention）。想到两者的区别时，我们常常会考虑能为我们最健康的患者做些什么来预防问题。如果从公共卫生的角度看，这包括让更多人群能够使用绿地以鼓励身体活动；从临床角度看，我们希望鼓励所有患者进行身体活动。当患者开始出现慢性病的危险因素，例如高血压、缺乏身体活动或中心性肥胖（体脂）时，我们可能要鼓励他们提高身体活动水平，并与患者和专科医生合作，针对他们实现更多身体活动的具体障碍（一级预防）。例如，如果患者发展为糖尿病前期，我们就进入了二级预防领域。我们需要尝试更多策略来提高他们的身体活动水平，降低其发展为 2 型糖尿病的风险。除了运动专家，我们还要让营养师和生活教练等专业人士参与进来，以阻止并逆转患者正在经历的过程。如果这些都不起作用，或者存在生物学因素（例如家族史、维生素和矿物质吸收不良，或其他妨碍更多活动或无法从活动中获益的状况），患者可能进展为 2 型糖尿病（三级预防）。我们必须继续与这位患者及专科医生合作，尽量减少糖尿病的长期影响，并鼓励其过上长久而健康的生活。
])

#figcetz("1.4", [如果我们要预防非传染性疾病，该怎么做？], canvas({
  import draw: *
  let bands = (
    (12.6, 72, rgb("#dfe8f0"), [*原始预防*（低风险患者）：在无已确立慢性非传染性疾病危险因素的健康但不活动患者中，促进采取增进健康的身体活动水平以维持健康]),
    (9.8, 40, rgb("#f0d58c"), [*一级预防*（低至中等风险患者）：对有不活动生活方式且有慢性非传染性疾病危险因素的患者开展身体活动咨询，以预防疾病（如肥胖、体能低下）]),
    (7.0, 8, rgb("#f3d9c4"), [*二级预防*（中至高风险患者）：对已有慢性非传染性疾病或生物学危险因素的不活动患者开展身体活动咨询，以管理疾病（如高血压、糖尿病前期）]),
    (4.2, -24, rgb("#e8b9a2"), [*三级预防*（中至高风险患者）：对已确诊慢性非传染性疾病（如糖尿病、癌症）的不活动患者开展身体活动咨询，以防止病情恶化]),
  )
  for (i, (w, dy, col, txt)) in bands.enumerate() {
    let y = 3.6 - i * 1.15
    draw.rect((6.3 - w / 2, y - 0.52), (6.3 + w / 2, y + 0.52), fill: col, stroke: none)
    draw.content((6.3, y), box(width: (w - 0.45) * 1cm, align(center, text(size: 6.9pt, fill: ink, txt))), anchor: "center")
  }
  // 左侧“预防层级”箭头与三组照护层级标注
  draw.line((0.35, 4.15), (0.35, -0.75), stroke: (paint: luma(90), thickness: 0.8pt), mark: (start: "stealth", scale: 0.35, fill: luma(90)))
  draw.content((0.75, 3.35), box(width: 1.1cm, align(center, text(size: 7pt)[预防层级])), anchor: "center")
  draw.line((12.7, 4.15), (12.7, 2.55), stroke: 0.7pt + luma(100))
  draw.content((13.25, 3.35), box(width: 1.6cm)[#text(size: 7pt)[基层保健]], anchor: "center")
  draw.line((12.7, 2.35), (12.7, 1.05), stroke: 0.7pt + luma(100))
  draw.content((13.25, 1.7), box(width: 1.6cm)[#text(size: 7pt)[其他临床专科]], anchor: "center")
  draw.line((12.7, 0.85), (12.7, -0.75), stroke: 0.7pt + luma(100))
  draw.content((13.25, 0.05), box(width: 1.6cm)[#text(size: 7pt)[运动与运动医学]], anchor: "center")
}), width: 94%)

在阅读本书各主题时，我们会使用损伤流行病学的一个分支——运动与休闲损伤流行病学（SRI）——作为示例。其他流行病学分支领域见 1.3 节。

#exbox([示例：足球中的脑震荡], [
  踢足球的人被认为是脑震荡的易感人群。易感程度各不相同：有些球员每天训练，有些每周只踢一次。对于这一特定健康问题，从暴露到事件发生之间的时间可能很长，但从事件发生到症状出现之间的时间通常很短。运动员可能已经明显出现了脑震荡，但在临床医生作出诊断之前，只能算作疑似脑震荡。为了预防更长期的问题，患者立即获得的照护类型，以及症状消退后所获得的照护，都至关重要。
])

== 1.2　因果性与疾病预防

=== 1.2.1　因果性

疾病（“身体某项功能出现问题时”#super[9]）是病原体、宿主和环境三类因素之间一种复杂的关系#super[10]（图 1.5）。不同的疾病需要这三类成分之间不同的平衡与相互作用。要制定适当、实用且有效的公共卫生措施来控制或预防疾病，通常需要评估全部三类成分及其相互作用。

#figcetz("1.5", [流行病学三角], canvas({
  import draw: *
  // 左侧：三角模型
  draw.content((2.6, 3.15), text(size: 8pt, weight: "bold", fill: teal)[模型一：三者同等影响])
  let A = (2.6, 2.4)
  let B = (0.9, 0.25)
  let C = (4.3, 0.25)
  draw.line(A, B, B, C, C, A, close: true, stroke: 1.0pt + teal, fill: rgb("#f4f8fa"))
  draw.circle(A, radius: 0.08, fill: teal, stroke: none)
  draw.circle(B, radius: 0.08, fill: teal, stroke: none)
  draw.circle(C, radius: 0.08, fill: teal, stroke: none)
  draw.content((2.6, 2.72), text(size: 8pt, fill: ink)[病原体])
  draw.content((0.55, 0.05), text(size: 8pt, fill: ink)[宿主])
  draw.content((4.65, 0.05), text(size: 8pt, fill: ink)[环境])
  // 右侧：天平模型
  draw.content((8.9, 3.15), text(size: 8pt, weight: "bold", fill: teal)[模型二：环境承载宿主与病原体的平衡])
  // 底座三角（环境）
  let D = (8.9, 2.35)
  let E = (7.65, 0.45)
  let F = (10.15, 0.45)
  draw.line(D, E, F, D, close: true, stroke: 1.0pt + teal, fill: rgb("#eaf5f2"))
  draw.content((8.9, 1.0), text(size: 8pt, fill: ink)[环境])
  // 天平横梁与两盘
  draw.line((7.8, 2.25), (10.0, 2.25), stroke: 1.2pt + amber)
  draw.line((8.9, 2.35), (8.9, 2.25), stroke: 1.2pt + amber)
  draw.line((7.95, 2.25), (7.75, 1.9), stroke: 0.7pt + amber)
  draw.line((7.95, 2.25), (8.15, 1.9), stroke: 0.7pt + amber)
  draw.line((9.85, 2.25), (9.65, 1.9), stroke: 0.7pt + amber)
  draw.line((9.85, 2.25), (10.05, 1.9), stroke: 0.7pt + amber)
  draw.circle((7.95, 2.58), radius: 0.26, fill: white, stroke: 0.8pt + teal)
  draw.circle((9.85, 2.58), radius: 0.26, fill: white, stroke: 0.8pt + teal)
  draw.content((7.95, 2.58), text(size: 7.2pt)[宿主])
  draw.content((9.85, 2.58), text(size: 7.2pt)[病原体])
  draw.content((8.9, 2.72), text(size: 7pt, fill: luma(90))[相互依赖])
}), width: 90%)

*病原体*是引起疾病或损伤的事物。病原体可以是化学性、生物性、放射性或环境性的。我们最常想到的是病毒等传染性病原体。然而，对于许多疾病来说，仅仅存在病原体并不足以致病。我们还需要考虑致病性（引起疾病的能力）和剂量（“可供与代谢过程或具有生物学意义的受体相互作用的物质数量”#super[11]）。某些疾病，尤其是慢性病，可能有多种潜在病因，需要逐例评估。

*宿主*是可能患病的人或生物。宿主的内在因素会影响其暴露、对疾病的易感性，以及对引起疾病或损伤的任何事物的反应。我们的暴露与行为及健康的社会决定因素相关，例如性行为、卫生、饮食、身体活动模式、职业和个人选择。暴露是否影响我们，与我们的易感程度以及身体对病原体的反应有关。免疫功能低下的患者或具有特定遗传特征的患者，对某些情况的反应可能不同；而一个人的解剖结构可能使其更容易罹患其他疾病。影响易感性的宿主因素有很多，包括其用药情况和所患疾病。

流行病学三角中的*环境*是指宿主的外在因素以及支持病原体的因素。健康的社会决定因素，例如居住社区的洪水风险、空气质量、环境卫生、清洁饮水以及获得医疗保健的机会，都表明环境可能助长疾病或损伤。排水不良或入侵物种的存在可能造成不良气候，助长蚊子等可传播疾病的昆虫。

尽管流行病学常有助于证明一事物影响另一事物或直接导致另一事物，但因果性（引起某种效应）这一概念很复杂。布拉德福德·希尔标准#super[12]（图 1.6）是在判断某个特定事物（危险因素、某种行为等）是否就是或部分就是引起疾病或健康问题的原因时一个很好的出发点。这些标准并不是证明因果关系的必要条件，但有时我们可以把它们看作有力的提示。如果去除一个真正的病因，我们预期结局（例如疾病或损伤）发生的风险会降低。任何健康结局都可能不止一个原因（关于多因性详见下文）。布拉德福德·希尔标准中成立的项目越多，“该因素”导致所关注结局的可能性就越可信。然而，无论满足多少条布拉德福德·希尔标准，一项研究结果都不能证明因果关系。要有强有力的因果证据，需要大量证据、多种研究类型的可靠组合，以及在不同人群中进行检验。

#figt("1.6", [判断因果关系的布拉德福德·希尔标准有哪些？], table(
  columns: (20%, 80%),
  align: (left + horizon, left + horizon),
  stroke: tstroke-full,
  inset: (x: 6pt, y: 4pt),
  table.header(thl[标准], thl[说明]),
  tc[强度], tc[暴露与疾病之间的关联有多强？],
  tc[一致性], tc[这一结果能否由不同的研究者在不同人群、不同时间重复得到？],
  tc[特异性], tc[某一组人群中的关联强度是否比另一组更强？],
  tc[时间性], tc[哪个先出现——“原因”还是“结果”？],
  tc[生物学梯度], tc[暴露与疾病之间是否存在剂量—反应关系？],
  tc[合理性], tc[根据我们目前所知，这种关系是否至少是可能的？],
  tc[连贯性], tc[这在整体上是否讲得通？],
  tc[实验], tc[如果我们进行实验，能否显示原因导致结果？],
  tc[类比], tc[是否存在已确立的情形，其中类似的暴露以相当的方式导致了疾病？],
))

有时我们根本不知道不同研究之间的答案为何不同。在考察各种关系和因果性时，我们总需要承认自己拥有不同程度的不确定性。探求确定性（或因果性）的研究，会引导我们去识别与疾病或健康事件相关、或造成其风险的因素。要成为一个危险因素，必须满足：

#glist(
  [暴露必须先于疾病发生，],
  [疾病的频率必须随暴露水平的不同而变化，并且],
  [观察到的关联不能由误差造成。],
)

在运动损伤中，我们常常可以识别出导致脑震荡的具体动作，例如头球、撞墙、跌倒或被击中。除了像图 1.3 那样把预防措施放到时间轴上，流行病学的分支领域（见 1.3.2 节）也常常创建并改进工具，帮助识别应在何处进行干预。在 SRI 中，范梅赫伦（Van Mechelen）的损伤预防序列#super[13]（图 1.7）就是这样一个例子。要预防运动损伤，我们必须首先了解分布情况（“第 1 步：确定损伤问题的程度”），然后了解决定因素（“第 2 步：确定损伤的病因与机制”）。我们可以利用这两方面的信息来实施某种干预，从而控制运动损伤（“第 3 步：引入预防措施”）。之后，我们需要评估我们做了什么以及效果如何（“第 4 步：评估有效性”）。如图 1.7 所示，这一过程是循环往复的。如果我们成功了，问题的程度就应当减轻。我们希望最终使问题不再成为问题。

#figcetz("1.7", [范梅赫伦的四步“预防序列”], canvas({
  import draw: *
  nbox(3.35, 4.0, 5.3, 1.15, [*第 1 步*：确定损伤问题的程度\ （发生率、严重程度）], fill: softb, size: 7.8pt)
  nbox(9.35, 4.0, 5.3, 1.15, [*第 2 步*：确定损伤的病因与机制], fill: softy, size: 7.8pt)
  nbox(9.35, 1.0, 5.3, 1.15, [*第 3 步*：引入预防措施], fill: rgb("#e8f3ea"), size: 7.8pt)
  nbox(3.35, 1.0, 5.3, 1.15, [*第 4 步*：评估有效性\ （重复第 1 步，再次确定问题程度）], fill: rgb("#f1ece9"), size: 7.8pt)
  arr((6.05, 4.0), (6.65, 4.0), trim: 0.0)
  arr((9.35, 3.35), (9.35, 1.65))
  arr((6.65, 1.0), (6.05, 1.0))
  arr((3.35, 1.65), (3.35, 3.35))
}), width: 92%)

下一幅图展示了这一方法应用于排球运动员损伤时的情形。

#figcetz("1.8", [四步“预防序列”应用于排球运动员损伤的示例], canvas({
  import draw: *
  nbox(3.35, 5.15, 5.6, 1.55, [*第 1 步：发生情况*\ 每 1000 个运动员小时中的肌肉骨骼损伤：\ 总计 1.7—10.7；比赛 2.6—4.1；\ 训练 1.5—1.8；青年组 9；成年组 11.9], fill: softb, size: 7.3pt)
  nbox(9.55, 5.15, 5.6, 1.55, [*第 2 步：危险因素与机制*\ 比较比赛与训练中的肌肉骨骼损伤：\ 总计 RR＝2.3；男性 RR＝2.7；\ 女性 RR＝1.9], fill: softy, size: 7.3pt)
  nbox(9.55, 1.55, 5.6, 1.55, [*第 3 步：预防措施*\ 在常规训练之外增加监督下的\ 个体化抗阻训练，持续 26 周], fill: rgb("#e8f3ea"), size: 7.3pt)
  nbox(3.35, 1.55, 5.6, 1.55, [*第 4 步：评估效果*\ 每 1000 小时暴露的损伤：\ 基线赛季 对照组 3.8／干预组 5.3；\ 干预期 对照组 3.7／干预组 0], fill: rgb("#f1ece9"), size: 7.3pt)
  arr((6.2, 5.15), (6.65, 5.15))
  arr((9.55, 4.3), (9.55, 2.35))
  arr((6.65, 1.55), (6.2, 1.55))
  arr((3.35, 2.35), (3.35, 4.3))
  draw.content((6.45, 0.4), text(size: 7.4pt, fill: luma(80))[箭头回到第 1 步，形成循环])
}), width: 94%)

如果我们把四步干预的思想扩展到一级、二级和三级预防，就可能使用一种名为*哈登矩阵*（Haddon's Matrix）的损伤工具#super[14]。它最初是为设计机动车碰撞预防措施而创建的。图 1.9 给出了一个预防棒球和垒球运动中创伤性脑损伤（TBI）的例子#super[15]。在哈登矩阵中，一级预防称为“损伤前”，二级预防称为“损伤中”，三级预防称为“损伤后”。预防措施可以应用于宿主（运动员）、介质（可能伤害运动员的事物）、物质环境（建成环境）以及社会/经济环境（非物理环境因素，例如健康的社会决定因素——本章后文将讨论）。

#figt("1.9", [预防棒球与垒球创伤性脑损伤的哈登矩阵], table(
  columns: (12%, 23%, 21%, 21%, 23%),
  align: (left + top, left + top, left + top, left + top, left + top),
  stroke: tstroke-full,
  inset: (x: 3.5pt, y: 3.5pt),
  table.header(thl[阶段], thl[宿主], thl[介质], thl[物质环境], thl[社会/经济环境]),
  tbz([损伤前]),
  bl([投球速度], [运动员态度（好胜、竞争性强）], [运动员年龄与性别], [运动员力量]),
  bl([球棒与球的硬度/密度], [防护装备不足], [头盔设计与类型]),
  bl([场地/地面维护], [天气/季节], [正式/非正式场景]),
  bl([公众对佩戴防护装备的看法], [防护装备费用]),
  tbz([损伤中]),
  bl([未意识到器材（如球棒）的潜在危险], [缺乏对低龄运动员的监督], [缺乏对儿童的教育]),
  bl([球/球棒的硬度], [球棒与球出速的关联]),
  bl([场地表面硬度], [场地障碍物], [个人防护装备]),
  bl([规则与法律的执行], [防护装备使用的执行]),
  tbz([损伤后]),
  bl([报告症状的知识], [遵守重返赛场指南]),
  bl([工程改进的头盔、球棒和球的设计]),
  bl([到达医院或创伤中心的可及性], [医疗体系费用]),
  bl([监测系统评估], [保险费率、罚款], [社会支持], [社区对创伤性脑损伤的反应]),
))

=== 1.2.2　多因性

无论如何，任何疾病都不存在唯一的病因。正如哈登矩阵示例（图 1.9）所示，在创伤性脑损伤发生之前、发生时和发生后，都有多种因素在起作用。其他疾病（包括传染病）也是如此。以 COVID-19 为例：人们必须接触病毒。更重要的是，他们必须接触足够多的病毒、持续足够长的时间，并且对病毒易感。从事特定职业的人（例如重症监护室护士、便利店收银员和教育工作者）比远程办公并通过路边自取满足所有生活必需品的人风险更高，或更容易接触 COVID-19。当然，这种易感性还受到每个人健康状况、疫苗接种情况和年龄等因素的调节。

我们考察疾病分布时所考虑的因素，可以概括为受影响者（人）、疾病发生地（地点）和疾病发生时间（时间）这些相互重叠的方面。在描述性流行病学中，我们通过以下三个方面来量化人群和问题：

#glist(
  [*人*包括我们感兴趣的结局所影响患者的各种特征。例如年龄、生理性别、社会性别、种族、民族、宗教、教育、行为、住房状况和职业。我们可以利用这些信息更好地描述和考察哪些人受特定疾病影响、哪些人更可能有特定危险因素，以及受影响者总体上有什么共同点。],
  [*地点*不仅让我们想到受影响者的地理或物理位置，也让我们想到这些地方的特征。我们想知道人们住在哪里、在哪里生病、在哪里就医、这些地方的气候、他们居住或工作的设施类型、他们吃饭的地方，以及其他任何可能说明其易感性、反应或暴露的信息。例如事件发生地的邮政编码、疾病是否发生在农村地区，以及气候是否干旱。],
  [*时间*正如我们可能猜到的，与结局或暴露发生的时间有关。我们想知道的不仅是几点钟，还有星期几、一年中的什么时候、事件是否发生在另一事件之后，或者是否所有事件都同时发生。例如黎明、流感季节、岩崩之后、聚餐时，或工作周的第一天。],
)

下面是一个我们可以如何与他人分享这类描述性流行病学信息的例子。它是典型的“表 1”，也就是流行病学或临床论文中通常最先展示的表格。这张表是我们对研究人群的第一次审视，描述了他们的各项因素。

#exbox([示例：人与时间], [
  在 2020 年的一篇论文中，Newton 等人描述了俄亥俄州 2013 年脑震荡法律实施前后，医保参保儿童运动相关与非运动相关脑震荡的特征。#super[16]

  #figt("1.10", [按人群划分的损伤率：2008—2016 年法律实施前后，医保参保儿童运动相关与非运动相关脑震荡的参与者人口学特征、性别与年龄], table(
    columns: (25%, 18.75%, 18.75%, 18.75%, 18.75%),
    align: (left + horizon, right + horizon, right + horizon, right + horizon, center + horizon),
    stroke: tstroke,
    inset: (x: 3pt, y: 2.5pt),
    table.header(
      thl[分组], th[法律实施前\ n（%）], th[法律实施后\ n（%）], th[合计\ n（%）], th[P 值],
    ),
    table.cell(colspan: 5, fill: c-soft, text(size: 8pt, weight: "bold", fill: c-main-d)[全部脑震荡]),
    [合计], [2742（44.5）], [3415（55.5）], [6157（100）], [],
    [性别#super[a]], [], [], [], [0.982],
    [　男], [1751（64.1）], [2187（64.0）], [3938（64.0）], [],
    [　女], [982（35.9）], [1228（36.0）], [2210（36.0）], [],
    [首次就诊年龄], [], [], [], [0.0001],
    [　＜5 岁], [546（19.9）], [421（12.3）], [967（15.7）], [],
    [　5—9 岁], [484（17.7）], [630（18.5）], [1114（18.1）], [],
    [　10—14 岁], [879（32.1）], [1274（37.3）], [2153（35.0）], [],
    [　15—18 岁], [833（30.3）], [1090（31.9）], [1923（31.2）], [],
    table.cell(colspan: 5, fill: c-soft, text(size: 8pt, weight: "bold", fill: c-main-d)[运动相关脑震荡]),
    [体育相关], [726（39.9）], [1095（60.1）], [1821（29.6）], [],
    [性别], [], [], [], [0.172],
    [　男], [583（80.3）], [850（77.6）], [1433（78.7）], [],
    [　女], [143（19.7）], [245（22.4）], [388（21.3）], [],
    [首次就诊年龄], [], [], [], [0.012],
    [　＜5 岁], [24（3.3）], [13（1.2）], [37（2.0）], [],
    [　5—9 岁], [97（13.4）], [156（14.2）], [253（13.9）], [],
    [　10—14 岁], [359（49.4）], [573（52.3）], [932（51.2）], [],
    [　15—18 岁], [246（33.9）], [353（32.2）], [599（32.9）], [],
    table.cell(colspan: 5, fill: c-soft, text(size: 8pt, weight: "bold", fill: c-main-d)[非运动相关脑震荡]),
    [非运动相关], [2016（46.5）], [2320（53.5）], [4336（70.4）], [],
    [性别#super[a]], [], [], [], [0.706],
    [　男], [1168（58.2）], [1337（57.6）], [2505（57.9）], [],
    [　女], [839（41.8）], [983（42.4）], [1822（42.1）], [],
    [首次就诊年龄], [], [], [], [0.0001],
    [　＜5 岁], [522（25.9）], [408（17.6）], [930（21.4）], [],
    [　5—9 岁], [387（19.2）], [474（20.4）], [861（19.9）], [],
    [　10—14 岁], [520（25.8）], [701（30.2）], [1221（28.2）], [],
    [　15—18 岁], [587（29.1）], [737（31.8）], [1324（30.5）], [],
    table.cell(colspan: 5, fill: c-soft2, align: left, text(size: 7.4pt)[#super[a] 有 9 例损伤缺失性别数据。　#super[b] P 值基于法律实施前后性别与年龄分布的卡方检验。]),
  ), above: 0.5em)
])

除了描述人群之外，Newton 还展示了法律颁布前后脑震荡发生率随时间的变化。

#figimg("1.11", [按性别划分的医保参保儿童运动相关与非运动相关脑震荡比例变化（2008—2016 年法律实施前后）], "figures/fig1_11.svg", width: 78%)

#exbox([示例：人与地点], [
  我们的下一个例子包含一项关于当今职业棒球运动员青少年时期单一项目专项化研究的人与地点数据#super[17]。在图 1.12 中我们可以看到，人们不仅可以用人口学特征来描述。球员还可以按其职业棒球级别和所守位置来描述。在图 1.13 中，我们看到球员最初开始专项从事一项运动时所居住地点的地理展示。

  #figt("1.12", [全部球员的级别与位置（aMLB，美国职业棒球大联盟）], {
    grid(columns: (1fr, 1fr), column-gutter: 1.4em,
      table(
        columns: (64%, 36%),
        align: (left + horizon, right + horizon),
        stroke: tstroke,
        inset: (x: 4pt, y: 3pt),
        table.header(thl[级别], th[n（%）]),
        [新秀级（Rookie）], [336（20.7）],
        [A 级], [578（35.6）],
        [AA 级], [224（13.8）],
        [AAA 级], [166（10.2）],
        [MLB], [320（19.7）],
        [*合计*], [*1624*],
      ),
      table(
        columns: (64%, 36%),
        align: (left + horizon, right + horizon),
        stroke: tstroke,
        inset: (x: 4pt, y: 3pt),
        table.header(thl[位置], th[n（%）]),
        [投手], [902（55.4）],
        [　先发投手], [413],
        [　后援投手], [482],
        [内野手], [333（20.4）],
        [外野手], [249（15.3）],
        [捕手], [145（8.9）],
        [*合计*], [*1629*],
      ),
    )
  }, above: 0.5em)
])

#figimg("1.13", [MLB 球员开始专项从事棒球运动时的居住州], "figures/fig1_13.svg", width: 76%)

#block(width: 100%)[
  #grid(columns: (1.02fr, 1fr), column-gutter: 1.1em, align: (top, top),
    [
      #figcetz("1.14", [罗斯曼的“馅饼模型”（免责声明：图 1.14 中每张馅饼都有五块，但这绝不意味着每种疾病都有五个致病因素；这里仅作示例）], canvas({
        import draw: *
        let R = 1.18
        let centers = (1.45, 4.25, 7.05)
        let titles = ([充分原因 I], [充分原因 II], [充分原因 III])
        let sets = (
          (("A", 210), ("B", 282), ("C", 354), ("D", 66), ("E", 138)),
          (("A", 210), ("B", 282), ("F", 354), ("G", 66), ("H", 138)),
          (("A", 210), ("C", 282), ("F", 354), ("I", 66), ("J", 138)),
        )
        for (i, cx) in centers.enumerate() {
          let cy = 1.25
          draw.content((cx, 2.78), text(size: 7.6pt, weight: "bold", fill: teal, titles.at(i)))
          draw.circle((cx, cy), radius: R, fill: rgb("#c9dbe5"), stroke: (paint: rgb("#7c9eae"), thickness: 0.9pt))
          for k in range(5) {
            let ang = (246 + 72 * k) * 1deg
            let p = (cx + R * calc.cos(ang), cy + R * calc.sin(ang))
            draw.line((cx, cy), p, stroke: 1.5pt + white)
          }
          for (lbl, deg) in sets.at(i) {
            let a = deg * 1deg
            let p = (cx + 0.68 * R * calc.cos(a), cy + 0.68 * R * calc.sin(a))
            draw.content(p, text(size: 8pt, weight: "bold", fill: rgb("#2c4a57"))[#lbl])
          }
        }
      }), width: 100%)
    ],
    [
      #v(0.2em)
      一旦我们开始从人、地点和时间来考察问题，还必须确定我们对特定病例或病例群如何发生的最佳估计。罗斯曼的馅饼模型#super[18]（图 1.14）就是思考疾病或健康相关事件多因性的一种方式。

      #glist(
        [每一张完整的馅饼（*充分原因*）是一个单一疾病的病例（人）。图 1.14 表明，同一种疾病可能有不止一个充分原因。想一想，两个患有创伤性脑损伤的人，其损伤或康复的促成因素不必相同（充分原因 I、II、III）。],
        [每一块单独的馅饼（*成分原因*）相当于一个促成疾病发生的单独因素（A、B、C、D、E、F、G、H、I、J）。],
        [如果某一块出现在每一张馅饼中，它就被认为是*必要原因*。在图 1.14 中，A 块出现在每一张馅饼里。我们不知道是否每种疾病或健康相关事件都有必要原因。有些疾病有，例如 COVID-19。如果一个人与 COVID-19 患者具有所有共同因素，但没有接触病毒，那么这个人就不会患 COVID-19。],
      )
    ],
  )
]

成分原因可以是健康相关事件的近端（下游）、中间（中游）和远端（上游）（图 1.14）。在临床和公共卫生事务中，了解存在哪些特定的危险因素或成分原因往往非常重要。例如，当一位患者来年度体检时，如果我们只关注其缺乏身体活动（疾病的危险因素），而不进一步了解他们为什么没有进行足够的身体活动，很可能无法改变患者的行为。然而，如果你知道这位患者为了养家而打三份工（近端），你也许能找到一些小办法帮助他们提高活动水平。继续追问“为什么”，最终会到达远端原因。这些成分原因正是我们应该集中开展原始预防和一级预防工作的地方。

#figcetz("1.15", [健康决定因素的示例], canvas({
  import draw: *
  let ys = 1.55
  nbox(1.35, ys, 2.3, 1.0, [*远端*\ “上游”], fill: softb, size: 7.8pt)
  nbox(4.05, ys, 2.3, 1.0, [*中间*\ “中游”], fill: softb, size: 7.8pt)
  nbox(6.75, ys, 2.3, 1.0, [*近端*\ “下游”], fill: softb, size: 7.8pt)
  nbox(9.45, ys, 2.4, 1.0, [*危险因素/\ 标志物*], fill: softy, size: 7.8pt)
  nbox(12.15, ys, 2.1, 1.0, [*疾病*], fill: rgb("#e8f3ea"), size: 7.8pt)
  arr((2.52, ys), (2.88, ys))
  arr((5.22, ys), (5.58, ys))
  arr((7.92, ys), (8.23, ys))
  arr((10.67, ys), (11.08, ys))
  draw.content((1.35, 0.62), text(size: 7pt, fill: luma(70))[“原因的原因\ 的原因”])
  draw.content((4.05, 0.62), text(size: 7pt, fill: luma(70))[“原因的原因”])
  draw.content((6.75, 0.62), text(size: 7pt, fill: luma(70))[“原因”])
  // 下方大括号表示前三个为决定因素
  draw.line((0.25, 0.35), (0.25, 0.12), (7.85, 0.12), (7.85, 0.35), stroke: 0.7pt + teal)
  draw.line((4.05, 0.12), (4.05, -0.02), stroke: 0.7pt + teal)
  draw.content((4.05, -0.28), text(size: 7.6pt, weight: "bold", fill: teal)[决定因素])
}), width: 94%)

还有什么例子？图 1.16 展示了成分原因如何促成运动损伤的一个例子。与个人有关的因素，例如年龄、体能和解剖结构（内部危险因素），使运动员易受损伤。暴露于外部危险因素，例如特定器材或危险的比赛环境，会影响本来就易感的运动员，使其成为此刻容易受伤的运动员。最后，必须有某个事件（诱发事件）发生，例如球员以某种特定方式将脚踩在草皮上，从而导致损伤。

#figt("1.16", [损伤因果关系的综合模型], {
  block(width: 100%)[
    #align(center, canvas({
      import draw: *
      let bw = 2.05
      nbox(1.2, 1.25, bw, 0.72, [内部危险因素], fill: softb, size: 7.2pt)
      nbox(3.55, 1.25, bw, 0.72, [易感运动员], fill: rgb("#e8f3ea"), size: 7.2pt)
      nbox(6.15, 1.25, bw, 0.72, [暴露于外部\ 危险因素], fill: softy, size: 7.2pt)
      nbox(8.55, 1.25, bw, 0.72, [易受伤运动员], fill: rgb("#e8f3ea"), size: 7.2pt)
      nbox(10.95, 1.25, bw, 0.72, [诱发事件], fill: softy, size: 7.2pt)
      nbox(13.15, 1.25, 1.55, 0.72, [*损伤*], fill: rgb("#f1e3dc"), size: 7.4pt)
      arr((2.28, 1.25), (2.5, 1.25))
      arr((4.62, 1.25), (5.1, 1.25))
      arr((7.22, 1.25), (7.5, 1.25))
      arr((9.62, 1.25), (9.9, 1.25))
      arr((11.98, 1.25), (12.35, 1.25))
    }))
    #v(0.5em)
    #grid(columns: (1fr, 1fr, 1fr), column-gutter: 0.8em, align: top,
      block(width: 100%, fill: c-soft2, inset: 7pt, radius: 2pt, stroke: 0.5pt + c-line)[
        #set par(first-line-indent: 0pt, leading: 0.7em)
        #text(size: 8pt, weight: "bold", fill: c-main-d)[内部危险因素]
        #v(0.2em)
        #bl([年龄（成熟、衰老）], [性别], [身体成分（体重、脂肪量、骨密度、人体测量）], [健康（既往损伤史、关节不稳）], [体能（肌力/爆发力、最大摄氧量、关节活动度）], [解剖结构（对线、髁间窝宽度）], [技术水平（项目专项技术、姿势稳定性）], [心理因素（竞争性、动机、风险认知）])
      ],
      block(width: 100%, fill: c-soft2, inset: 7pt, radius: 2pt, stroke: 0.5pt + c-line)[
        #set par(first-line-indent: 0pt, leading: 0.7em)
        #text(size: 8pt, weight: "bold", fill: c-main-d)[暴露于外部危险因素]
        #v(0.2em)
        #bl([运动因素（执教、规则、裁判）], [防护装备（头盔、护腿板）], [运动器材（鞋、雪橇）], [环境（天气、冰雪状况、地板与草皮类型、维护）])
      ],
      block(width: 100%, fill: c-soft2, inset: 7pt, radius: 2pt, stroke: 0.5pt + c-line)[
        #set par(first-line-indent: 0pt, leading: 0.7em)
        #text(size: 8pt, weight: "bold", fill: c-main-d)[诱发事件]
        #v(0.2em)
        #bl([比赛情境], [运动员/对手行为], [整体身体的大体生物力学描述], [关节层面的详细生物力学描述])
      ],
    )
  ]
})

*健康的社会决定因素*（SDOH）#super[19]（图 1.17）是人们出生、生活、学习、工作、玩耍、礼拜和衰老所在环境的条件，这些条件影响广泛的健康、功能和生命质量结局与风险。社会决定因素是影响我们所研究的人、我们在研究中询问或测量什么、我们考虑什么作为解决方案，以及谁的疾病最受重视的问题。每一个因素在健康中都有其自身的重要性。

#figt("1.17", [健康的社会决定因素示例], {
  block(width: 100%)[
    #set text(size: 7.4pt)
    #grid(columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr), column-gutter: 0.45em,
      ..(
        ([*经济稳定*], [就业；收入；支出；债务；医疗账单；支持]),
        ([*社区与物理环境*], [住房；交通；安全；公园；游乐场；可步行性；邮编/地理]),
        ([*教育*], [识字；语言；幼儿教育；职业培训；高等教育]),
        ([*食物*], [饥饿；获得健康食物]),
        ([*社会与社区背景*], [社会融合；支持系统；社区参与；歧视；压力]),
        ([*卫生保健系统*], [医保覆盖；提供者可及性；提供者的语言与文化能力；照护质量]),
      ).map(((h, b)) => block(width: 100%, fill: c-soft2, inset: 5pt, radius: 2pt)[
        #set par(first-line-indent: 0pt, leading: 0.68em)
        #text(size: 7.8pt, weight: "bold", fill: c-main-d)[#h]
        #v(0.22em)
        #b
      ]).flatten()
    )
    #v(0.3em)
    #block(width: 100%, fill: c-soft, inset: 6pt, radius: 2pt)[
      #set par(first-line-indent: 0pt)
      #text(size: 7.6pt, weight: "bold", fill: c-main-d)[健康结局：] #text(size: 7.6pt)[死亡率、患病率、预期寿命、医疗支出、健康状况、功能受限]
    ]
  ]
})

#block(width: 100%)[
  #grid(columns: (1fr, 1fr), column-gutter: 1.0em, align: (top, top),
    [
      #figimg("1.18", [健康平等与健康公平], "figures/fig1_18.svg", width: 100%, above: 0.2em)
    ],
    [
      将 SDOH 纳入流行病学工作，我们就能在实现健康公平方面取得进展（图 1.18）。当我们考虑个人或社区患病风险、获得充分照护的概率，以及预防工作达到卫生专业人员预期结局的概率时，这些因素都非常重要。

      要实现健康公平，就必须解决健康差异。健康差异并非健康状况的简单差别。它们是不同人群之间与种族、民族、生理性别、社会性别、年龄、残疾、社会经济地位和地理相关的健康结局差异。通过描述人群的健康状况，我们可以识别存在哪些健康差异，从而采取行动。
    ],
  )
]

=== 1.2.3　临床显性疾病

#block(width: 100%)[
  #grid(columns: (1.05fr, 1fr), column-gutter: 1.0em, align: (top, top),
    [
      #figcetz("1.19", [临床显性疾病与临床隐性疾病], canvas({
        import draw: *
        // 水面
        draw.line((0.2, 2.05), (9.6, 2.05), stroke: 0.9pt + rgb("#4f8fb0"))
        draw.rect((0.2, 0.15), (9.6, 2.05), fill: rgb("#dceef7"), stroke: none)
        // 冰山：水上部分
        draw.line((4.9, 3.55), (6.2, 2.05), (3.5, 2.05), close: true, fill: rgb("#eef5f8"), stroke: 0.8pt + rgb("#7fa6b8"))
        // 水下部分
        draw.line((3.5, 2.05), (6.2, 2.05), (7.3, 0.55), (5.0, 0.18), (2.3, 0.7), close: true, fill: rgb("#c7dfea"), stroke: 0.8pt + rgb("#7fa6b8"))
        draw.content((4.9, 3.85), text(size: 7.6pt, weight: "bold", fill: teal)[临床显性疾病])
        draw.content((7.6, 2.55), text(size: 7.4pt, fill: ink)[水面])
        draw.content((4.9, 1.15), box(width: 4.2cm, align(center)[#text(size: 7.6pt, weight: "bold", fill: teal)[临床隐性疾病] \ #text(size: 7.2pt)[临床前期 · 亚临床 \ 持续/慢性 · 潜伏 · 携带者]]))
      }), width: 100%)
    ],
    [
      当我们考虑疾病或健康相关状态的总体时，还必须认识到，一些已存在的疾病并不会立即显现出来。这导致我们对疾病和疾病模式的理解出现波动，也导致我们所观察到的疾病负担或对社区所需资源的判断发生变化。例如，很大一部分运动损伤患者并不会到临床系统中寻求照护。然而，我们对运动损伤患病率的许多估计，都是基于有多少人出现在急诊科或其他临床中心。流行病学家有责任在讨论疾病时明确说明他们考虑的是谁、考虑的是什么。图 1.19 和图 1.20 分别是疾病与损伤的冰山图，它们表明：尽管我们可能看到疾病或损伤的某些方面，但大多数因素如果不潜入水面以下是看不到的。
    ],
  )
]

如果我们考虑图 1.19 中的冰山插图，就会发现存在的许多疾病在临床上并不明显。这正是二级预防的良好依据。我们需要找到并处理患者持续存在的疾病或症状，发现尚未引起症状的疾病，并找出可能携带疾病的人。当把同样的概念应用于损伤的原因（图 1.20）时，我们会发现，我们最常注意到的疾病因素是我们能够轻易“诊断”的因素——生物学因素、心理因素以及由患者行为引起的因素#super[20]。然而，大多数损伤是由许多其他因素驱动的，包括与家人和朋友的关系（人际层面）、人们工作和玩耍的场所（组织层面）、社会规范与社区资源（社区层面）以及政策（社会层面）。不同的人有不同的风险。

#figcetz("1.20", [损伤冰山], canvas({
  import draw: *
  // 三角形冰山
  let apex = (3.9, 4.75)
  let baseL = (0.35, 0.45)
  let baseR = (7.45, 0.45)
  let levels = (0.45, 1.31, 2.17, 3.03, 3.89, 4.75)
  let fills = (rgb("#f0e3d6"), rgb("#e4d3c4"), rgb("#d8c4b6"), rgb("#cdb7ab"), rgb("#c2aaa2"))
  for k in range(5) {
    let y0 = levels.at(k)
    let y1 = levels.at(k + 1)
    let x0l = 3.9 - (y0 - 0.45) / 4.3 * 3.55
    let x0r = 3.9 + (y0 - 0.45) / 4.3 * 3.55
    let x1l = 3.9 - (y1 - 0.45) / 4.3 * 3.55
    let x1r = 3.9 + (y1 - 0.45) / 4.3 * 3.55
    draw.line((x0l, y0), (x0r, y0), (x1r, y1), (x1l, y1), close: true, fill: fills.at(k), stroke: none)
  }
  draw.line(apex, baseR, baseL, close: true, stroke: 0.9pt + rgb("#7c6b62"))
  for k in range(1, 5) {
    let yy = levels.at(k)
    let xl = 3.9 - (yy - 0.45) / 4.3 * 3.55
    let xr = 3.9 + (yy - 0.45) / 4.3 * 3.55
    draw.line((xl, yy), (xr, yy), stroke: 0.6pt + rgb("#7c6b62"))
  }
  // 层级文字（左侧或右侧）
  draw.content((3.9, 4.32), text(size: 7.2pt)[1 个体：行为、生物、心理])
  draw.content((3.9, 3.46), text(size: 7.2pt)[2 人际：家庭、家人、同伴])
  draw.content((3.9, 2.60), text(size: 7.2pt)[3 组织：工作、卫生组织、学校])
  draw.content((3.9, 1.74), text(size: 7.2pt)[4 社区：公共设施、社会资本])
  draw.content((3.9, 0.88), text(size: 7.2pt)[5 社会：基础设施、政策、经济])
  draw.content((3.9, 5.03), text(size: 7.4pt, weight: "bold", fill: amber)[个体（顶端）])
  draw.content((0.9, 0.12), text(size: 7.4pt, fill: teal)[物理环境])
  draw.content((6.9, 0.12), text(size: 7.4pt, fill: teal)[社会环境])
  // 右侧说明
  draw.line((8.3, 4.35), (8.3, 3.95), stroke: (paint: amber, thickness: 0.8pt), mark: (end: "stealth", scale: 0.35, fill: amber))
  draw.content((10.7, 4.15), box(width: 4.7cm, align(center, text(size: 7.2pt)[#text(weight: "bold", fill: amber)[主动失效]（第 1 层）：\ 更易在临床上显现和诊断])), anchor: "center")
  draw.line((8.3, 3.25), (8.3, 0.75), stroke: (paint: teal, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", scale: 0.35, fill: teal))
  draw.content((10.7, 2.0), box(width: 4.7cm, align(center, text(size: 7.2pt)[#text(weight: "bold", fill: teal)[潜在失效]（第 2—5 层）：\ 代表临床隐性疾病，即冰山隐藏在水下的部分])), anchor: "center")
}), width: 96%)

== 1.3　流行病学在研究中的重要性

正如本章前半部分所示，流行病学是一门广泛的学科，研究健康相关状态或事件（包括疾病）的分布与决定因素#super[22,23]。本节及本书其余部分聚焦于将这一研究应用于控制疾病和其他健康问题#super[24,25]。具体而言，流行病学有两大用途：（1）描述人群健康状况及人群卫生服务的状况；（2）确定或描述疾病、病症、综合征等的病因。在公共卫生和临床医学中，流行病学几乎所有用途都可归入这两类。我们也认识到，在思考流行病学时，可以用它来描述疾病的“谁、什么、哪里、何时、为什么以及如何”。所有这些因素对研究以及每天帮助患者都很重要。本节最后列出流行病学的一些分支专业领域。每个领域都有非常具体的方法，对帮助人们很重要；其中某些领域可能比另一些领域对你将在临床环境中从事的工作有更直接的影响。你不需要记住每一个领域，但要知道，几乎面对任何问题时你都能找到相应的专家！

=== 1.3.1　流行病学的用途

流行病学有两大用途：

#glistx((
  [描述人群健康状况及人群卫生服务的状况
    #glist2(
      [卫生服务研究：我们的服务如何运作？服务是否处在正确的位置？利用是否充分？谁没有使用这些服务？人员配置与设施是否适当？],
      [诊断社区健康],
      [人群健康史],
      [政策：制定或评估影响健康的政策],
      [健康促进/健康行为],
      [社会科学],
      [历史：我们走过哪里？我们要到哪里去？考察长期趋势——是什么导致我们的数字发生变化？我们的诊断、病因或报告标准是否发生了变化？],
      [识别处于风险中的人群],
      [注意健康的改善或下降],
    )],
  [确定或描述疾病、病症、综合征等的病因
    #glist2(
      [生物学],
      [生态学],
      [历史],
      [实验室科学],
      [遗传学],
    )],
))

#keybox([如果流行病学关注的是疾病的“谁、什么、哪里、何时、为什么、如何”：], [
  描述性流行病学关注的是*谁、什么、哪里、何时*。\
  分析性流行病学关注的是*为什么、如何*。
])

=== 1.3.2　流行病学的分支领域

除损伤流行病学外，流行病学的分支领域还包括：

#block(width: 100%)[
  #set text(size: 9.6pt)
  #grid(columns: (1fr, 1fr, 1fr), column-gutter: 0.6em, row-gutter: 0.42em,
    [• 传染病流行病学], [• 慢性病流行病学], [• 药物流行病学],
    [• 法律流行病学], [• 心血管流行病学], [• 癌症流行病学],
    [• 口腔健康流行病学], [• 方法学流行病学], [• 临床流行病学],
    [• 老年流行病学], [• 遗传流行病学], [• 神经流行病学],
    [• 精神流行病学], [• 营养流行病学], [• 生殖流行病学],
    [• 围产期流行病学], [• 儿科流行病学], [• 应用公共卫生流行病学],
    [• 全球健康流行病学], [• 糖尿病流行病学], [• 临床试验流行病学],
    [• 分子流行病学], [• 身体活动流行病学], [• 女性健康流行病学],
    [• 男性健康流行病学], [• 社会流行病学], [• 环境流行病学],
    [• 现场流行病学], [• 兽医流行病学],
  )
]

尽管这不是流行病学分支领域的详尽清单，但它们代表了现有专业知识的很大一部分。由于亚专业范围广泛，在检索任何给定主题的文献时，你很可能至少能找到一些流行病学论文。经过同行评审的流行病学论文发表于各种期刊，包括许多标题中并不含“流行病学”一词的期刊。许多流行病学论文可以通过高校图书馆资源（例如弗吉尼亚理工大学图书馆#super[26]）、PubMed#super[27] 或 Google Scholar#super[28] 找到。

== 图注说明

#figdesc("1.1", [带 x 轴和 y 轴的箱形图。x 轴为年龄组，y 轴为排名。示例死因包括自杀、心脏病、COVID-19 等。表中突出显示的主要类别是非故意损伤。非故意损伤的分布为：＜1 岁组和 55—64 岁组排第 4，1—44 岁组排第 1，45—54 岁组排第 3，65 岁及以上组排第 8。返回图 1.1。])

#figdesc("1.3", [从左到右的时间线：易感期、暴露、亚临床疾病期（病理改变在此发生）、症状出现、临床疾病期（通常在该阶段开始时作出诊断），以及康复、残疾或死亡期。返回图 1.3。])

#figdesc("1.4", [将运动作为人群健康管理的“药物”，以倒三角形表示 4 个预防层级。上面 2 个层级为基层保健，中间层级为其他临床专科，底层为运动与运动医学。顶层：原始预防（低风险患者），在无已确立非传染性慢性病危险因素的健康但不活动患者中促进健康身体活动水平以维持健康。下一层：一级预防（低至中等风险患者），对有非传染性慢性病危险因素的不活动患者开展身体活动咨询以预防疾病（如肥胖、体能低下）。再下一层：二级预防（中至高风险患者），对已有非传染性慢性病或生物学危险因素的不活动患者开展身体活动咨询以管理疾病（如高血压、糖尿病前期）。底层：三级预防（中至高风险患者），对已确诊非传染性慢性病（如糖尿病、癌症）的不活动患者开展身体活动咨询以防止恶化。返回图 1.4。])

#figdesc("1.5", [一个三角模型显示病原体、宿主和环境位于三个角，具有同等影响。另一个模型将病原体和宿主显示为相互依赖的变量（如同天平横梁），环境位于三角形底部。环境对病原体与宿主的平衡具有影响。返回图 1.5。])

#figdesc("1.7", [第 1 步：确定损伤问题的程度（发生率、严重程度）。第 2 步：确定损伤的病因与机制。第 3 步：引入预防措施。第 4 步：通过重复第 1 步来评估有效性。返回图 1.7。])

#figdesc("1.8", [第 1 步：发生率（以每 1000 个运动员小时中的损伤数衡量肌肉骨骼损伤范围）。女性（总计 1.7—10.3，比赛 1.5—3.0，训练 1.6—4.2，青年组 7.8，成年组 12.2）。男性（总计 1.7—11.2，比赛 2.3—3.9，训练 1.5—3.8，青年组 10.5，成年组 11.7）。总体（总计 1.7—10.7，比赛 2.6—4.1，训练 1.5—1.8，青年组 9，成年组 11.9）。第 2 步：危险因素与机制（比赛与训练中的肌肉骨骼损伤）。总计 RR＝2.3，男性 RR＝2.7，女性 RR＝1.9。第 3 步：预防措施（在常规训练之外增加肌肉骨骼损伤预防训练）——在 26 周内进行监督下的个体化抗阻训练。第 4 步：预防措施的效果（以每 1000 小时暴露中的损伤数衡量肌肉骨骼损伤）。基线赛季（对照组 3.8，干预组 5.3）。干预期（对照组 3.7，干预组 0）。箭头回到第 1 步。返回图 1.8。])

#figdesc("1.11", [带 x 轴和 y 轴的折线图。x 轴为 2008—2016 年，y 轴为 0—50 的比例。2012 年与 2013 年之间有一条竖直虚线表示法律生效期。该时期之后，图表显示男性与女性的非运动相关损伤相较法律实施前相对下降；同时显示男性与女性的运动相关脑震荡相对上升。返回图 1.11。])

#figdesc("1.13", [美国热力图，显示 MLB 球员居住州占比最高的各州，按从高到低排列。加利福尼亚州 19.29，佛罗里达州 12.79，得克萨斯州 12.79，佐治亚州 7.13，纽约州 3.77，北卡罗来纳州 3.56，亚利桑那州 3.14，伊利诺伊州 2.94，新泽西州 2.73，田纳西州 2.73，弗吉尼亚州 2.73，马里兰州 2.31，俄亥俄州 2.1，华盛顿州 2.1，亚拉巴马州 1.89，宾夕法尼亚州 1.47，南卡罗来纳州 1.47。返回图 1.13。])

#figdesc("1.14", [因果馅饼图是一张张饼图，每一块成分原因是一片。共有三张馅饼，分别标为充分原因 I、II、III。A 片出现在每张饼中；B 片只出现在饼 I 和 II 中；C 片只出现在饼 I 和 III 中。返回图 1.14。])

#figdesc("1.15", [从左到右：远端（上游，即原因的原因的原因）、中间（中游，即原因的原因）、近端（下游，即原因）、危险因素/标志物、疾病。远端、中间和近端均属于决定因素。返回图 1.15。])

#figdesc("1.16", [从左到右：内部危险因素、易感运动员、暴露于外部危险因素、易受伤运动员、诱发事件、损伤。内部危险因素：年龄（成熟、衰老）、性别、身体成分（如体重、脂肪量、骨密度、人体测量）、健康（如既往损伤史、关节不稳）、体能（如肌力/爆发力、最大摄氧量、关节活动度）、解剖（如对线、髁间窝宽度）、技术水平（如项目专项技术、姿势稳定性）、心理因素（如竞争性、动机、风险认知）。暴露于外部危险因素：运动因素（如执教、规则、裁判）、防护装备（如头盔、护腿板）、运动器材（如鞋、雪橇）、环境（如天气、冰雪状况、地板与草皮类型、维护）。诱发事件：比赛情境、运动员/对手行为、整体身体的生物力学描述、关节的详细生物力学描述。返回图 1.16。])

#figdesc("1.18", [平等：给每个人同样的一辆自行车。公平：给每个人一辆适合他们的自行车（例如为轮椅使用者改装自行车，为身材较小者配较小的自行车等）。返回图 1.18。])

#figdesc("1.19", [冰山的可见部分：临床显性疾病。冰山隐藏部分（水下）：临床隐性疾病（临床前期、亚临床、持续/慢性疾病、潜伏疾病、病原携带者）。返回图 1.19。])

#figdesc("1.20", [连接三角形三个角的五条水平分层三角形：个体（顶端）、物理环境（左下）和社会环境（右下）。第一条水平分层为第 1 层（个体内）：行为、生物、心理。这些是主动失效，通常更容易在临床上显现和诊断。第 2 层（人际）：家庭、家人、同伴群体。第 3 层（组织）：工作、卫生组织、俱乐部与协会、学校。第 4 层（社区）：公用事业与道路、公共设施、社会资本、社会阶层、族裔。第 5 层（社会）：基础设施、卫生设施、经济、教育、政府政策、民族心理。第 2—5 层是潜在失效，代表临床隐性疾病，即冰山隐藏的部分。返回图 1.20。])

== 图片来源

#figref("1.1", [美国 2020 年十大死因。Kindred Grey，2022。CC BY 4.0。数据来自 https://wisqars.cdc.gov/fatal-leading。])
#figref("1.2", [一级、二级与三级预防。依合理使用条款改编自 USMLE First Aid, Step 1。])
#figref("1.3", [疾病自然史时间线。Kindred Grey，2022。CC BY 4.0。改编自 https://www.cdc.gov/csels/dsepd/ss1978/Lesson1/Section9.html#ALT118。])
#figref("1.4", [如果我们要预防非传染性疾病，该怎么做？Kindred Grey，2023。经许可改编自 Lobelo F, Beyond citius, altius, fortius. *Aspetar Sports Medicine Journal*。CC BY-NC-SA 4.0。])
#figref("1.5", [流行病学三角。Kindred Grey，2022。改编自 CDC 图 1.16（公有领域）。])
#figref("1.6", [判断因果关系的布拉德福德·希尔标准有哪些？改编自 Hill AB. The environment and disease: Association or causation? *Proc R Soc Med*. 1965;58(5):295–300. DOI:10.1177/003591576505800503。])
#figref("1.7", [范梅赫伦的四步“预防序列”。Kindred Grey，2022。依合理使用条款改编自 van Mechelen W, Hlobil H, Kemper HC. Incidence, severity, aetiology and prevention of sports injuries: A review of concepts. *Sports Med*. 1992;14:82–99. DOI:10.2165/00007256-199214020-00002。])
#figref("1.8", [四步“预防序列”应用于排球运动员损伤的示例。Kindred Grey，2022。依合理使用条款改编自 Kilic O, Maas M, Verhagen E, Zwerver J, Gouttebarge V. Incidence, aetiology and prevention of musculoskeletal injuries in volleyball: A systematic review of the literature. *European Journal of Sport Science*. 2017;17(6):765–793. DOI:10.1080/17461391.2017.1306114（CC BY-NC-ND 4.0）。])
#figref("1.9", [预防棒球与垒球创伤性脑损伤的哈登矩阵。改编自 Cusimano MD, Zhu A. Systematic review of traumatic brain injuries in baseball and softball: A framework for prevention. *Front Neurol*. 2017;8:492. DOI:10.3389/fneur.2017.00492（CC BY）。])
#figref("1.10", [按人群划分的损伤率。数据来自 Newton A, Yang J, Shi J, et al. Sports and non-sports-related concussions among Medicaid-insured children: Health care utilization before and after Ohio's concussion law. *Inj Epidemiol*. 2020;7(1):55. DOI:10.1186/s40621-020-00283-w（CC BY 4.0）。])
#figref("1.11", [按性别划分的医保参保儿童运动相关与非运动相关脑震荡比例变化（2008—2016 年法律实施前后）。Kindred Grey，2022。CC BY 4.0。数据来自 Newton A, Yang J, Shi J, et al.（同上），DOI:10.1186/s40621-020-00283-w（CC BY 4.0）。])
#figref("1.12", [全部球员的级别与位置。aMLB，美国职业棒球大联盟。数据来自 Buckley PS, Ciccotti MC, Bishop M, et al. Youth Single-Sport Specialization in Professional Baseball Players. *Orthop J Sports Med*. 2020;8(3):2325967120907875. DOI:10.1177/2325967120907875（CC BY-NC-ND）。])
#figref("1.13", [MLB 球员开始专项从事棒球运动时的居住州。依合理使用条款使用，来自 Buckley PS, Ciccotti MC, Bishop M, et al.（同上）。])
#figref("1.14", [罗斯曼馅饼模型。Kindred Grey，2022。依合理使用条款改编自 Rothman KJ. Causes. *Am J Epidemiol*. 1976;104(6):587–592.])
#figref("1.15", [健康的社会决定因素示例。Kindred Grey，2022。CC BY 4.0。改编自 Garry Egger, John Dixon, “Beyond Obesity and Lifestyle: A Review of 21st Century Chronic Disease Determinants”, *BioMed Research International*, 2014, Article ID 731685. DOI:10.1155/2014/731685（CC BY 4.0）。])
#figref("1.16", [损伤因果关系的综合模型。Kindred Grey，2022。依合理使用条款改编自 Bahr R, Krosshaug T. Understanding injury mechanisms: a key component of preventing injuries in sport. *British Journal of Sports Medicine*. 2005;39:324–329. DOI:10.1136/bjsm.2005.018341。])
#figref("1.17", [健康的社会决定因素示例。依合理使用条款使用，来自 HealthEdge 的 *Social Determinants of Health – What are Payers Doing?* 以及 KFF 的 *Beyond Health Care: The Role of Social Determinants in Promoting Health and Health Equity*。])
#figref("1.18", [健康平等与健康公平。Visualizing Health Equity: One Size Does Not Fit All Infographic，Robert Wood Johnson Foundation，2017。CC BY-NC-ND。])
#figref("1.19", [临床显性疾病与临床隐性疾病。Kindred Grey，2022。CC BY-SA 4.0。包含 Wikimedia Commons 上 Pk0001 的 Iceberg in the Arctic with its underside exposed001（CC BY-SA 4.0）。])
#figref("1.20", [损伤冰山。Kindred Grey，2022。依合理使用条款改编自 Hanson D, Hanson J, Vardon P, McFarlane K, Lloyd J, Muller R, Durrheim D. The injury iceberg: an ecological approach to planning sustainable community safety interventions. *Health Promot J Austr*. 2005 Apr;16(1):5–10. DOI:10.1071/he05005。])

== 注释

#reflist((
  [Bonita R, Beaglehole R, Kjellström T. *Basic Epidemiology*. World Health Organization; 2006. https://apps.who.int/iris/bitstream/handle/10665/43541/9241547073_eng.pdf. Accessed September 9, 2023.],
  [Frérot M, Lefebvre A, Aho S, Callier P, Astruc K, Aho Glélé LS. What is epidemiology? Changing definitions of epidemiology 1978–2017. *PLoS One*. 2018;13(12):e0208442.],
  [Bonita R, Beaglehole R, Kjellström T. *Basic Epidemiology*. World Health Organization; 2006.],
  [Frérot M, et al. What is epidemiology? Changing definitions of epidemiology 1978–2017. *PLoS One*. 2018;13(12):e0208442.],
  [National Center for Injury Prevention and Control, Centers for Disease Control and Prevention. 10 Leading Causes of Death, United States: 2020, All Races, Both Sexes. Web-based Injury Statistics Query and Reporting System (WISQARS) [Online]. https://wisqars.cdc.gov/data/lcd/home. Accessed September 9, 2023.],
  [National Center for Health Statistics, Centers for Disease Control and Prevention. National Center for Health Statistics. https://www.cdc.gov/nchs/index.htm. Published 2022. Accessed 2022.],
  [Centers for Disease Control and Prevention. Centers for Disease Control and Prevention. https://www.cdc.gov/nchs/index.htm. Published 2022. Accessed 2022.],
  [U.S. Preventive Services Task Force. Recommendation Topics. https://www.uspreventiveservicestaskforce.org/uspstf/recommendation-topics. Published 2022. Accessed 2022.],
  [Porta M. *A Dictionary of Epidemiology*. 6th ed. Oxford University Press; 2014.],
  [U.S. Department of Health and Human Services, Centers for Disease Control and Prevention. Chain of infection. In: *Principles of Epidemiology*. 3rd ed; 2006:1-62–1-71.],
  [Porta M. *A Dictionary of Epidemiology*. 6th ed. Oxford University Press; 2014.],
  [Hill AB. The environment and disease: Association or causation? *Proc R Soc Med*. 1965;58(5):295–300.],
  [van Mechelen W, Hlobil H, Kemper HC. Incidence, severity, aetiology and prevention of sports injuries: A review of concepts. *Sports Medicine (Auckland, NZ)*. 1992;14(2):82–99.],
  [Haddon W, Jr. The changing approach to the epidemiology, prevention, and amelioration of trauma: The transition to approaches etiologically rather than descriptively based. *Am J Public Health Nations Health*. 1968;58(8):1431–1438.],
  [Cusimano MD, Zhu A. Systematic review of traumatic brain injuries in baseball and softball: A framework for prevention. *Frontiers in Neurology*. 2017;8(492).],
  [Newton A, Yang J, Shi J, et al. Sports and non-sports-related concussions among Medicaid-insured children: Health care utilization before and after Ohio's concussion law. *Inj Epidemiol*. 2020;7(1):55.],
  [Buckley PS, Ciccotti MC, Bishop M, et al. Youth single-sport specialization in professional baseball players. *Orthop J Sports Med*. 2020;8(3):2325967120907875.],
  [Rothman KJ. Causes. *Am J Epidemiol*. 1976;104(6):587–592.],
  [U.S. Department of Health and Human Services, Office of Disease Prevention and Health Promotion, Healthy People 2030. Social determinants of health. https://health.gov/healthypeople/objectives-and-data/social-determinants-health. Published 2020. Accessed October 18, 2020.],
  [Hanson D, Hanson J, Vardon P, et al. The injury iceberg: An ecological approach to planning sustainable community safety interventions. *Health Promotion Journal of Australia*. 2005;16(1):5–10.],
  [Centers for Disease Control and Prevention. COVID-19 vaccinations by county. https://covid.cdc.gov/covid-data-tracker/#county-view?list_select_state=all_states&data-type=CommunityLevels. Published 2023. Accessed September 9, 2023.],
  [Bonita R, Beaglehole R, Kjellström T. *Basic Epidemiology*. World Health Organization; 2006.],
  [Frérot M, et al. What is epidemiology? Changing definitions of epidemiology 1978–2017. *PLoS One*. 2018;13(12):e0208442.],
  [Bonita R, Beaglehole R, Kjellström T. *Basic Epidemiology*. World Health Organization; 2006.],
  [Frérot M, et al. What is epidemiology? Changing definitions of epidemiology 1978–2017. *PLoS One*. 2018;13(12):e0208442.],
  [Virginia Tech. University Libraries. https://lib.vt.edu/. Published 2022. Accessed 2022.],
  [PubMed [Internet]. National Library of Medicine (US). https://www.ncbi.nlm.nih.gov/pubmed/. Published 1946–2022. Accessed 2022.],
  [Google Scholar. Google. https://scholar.google.com/. Published 2022. Accessed 2022.],
))
