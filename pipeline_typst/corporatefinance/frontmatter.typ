// ============================================================
//  前置部分：前言、关于本书、现代 CFO、本书预览、如何使用、作者、缩略语
// ============================================================
#import "template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

#let fbox(x, y, w, h, fill, txt, size: 8.6pt, tc: white) = {
  draw.rect((x, y), (x + w, y + h), fill: fill, stroke: none, radius: 0.08)
  draw.content((x + w/2, y + h/2), text(size: size, fill: tc, weight: "bold", align(center, txt)), anchor: "center")
}
#let fcirc(x, y, r, fill, txt, size: 8pt, tc: white) = {
  draw.circle((x, y), radius: r, fill: fill, stroke: none)
  draw.content((x, y), text(size: size, fill: tc, weight: "bold", txt), anchor: "center")
}
#let arrow(a, b, color: luma(30), thick: 1.2pt) = draw.line(a, b, stroke: (paint: color, thickness: thick), mark: (end: "triangle"))

// ======================= 前言 =======================
#pagebreak()
#fmhead[前言]
本书围绕公司财务展开。在我们基于早期著作《可持续金融原理》（Oxford University Press）开设的金融课程中，学生对将可持续性与金融两个领域相融合充满热情。但他们也提出了批评：我们通常在金融课堂上学习的方法和计算示例在哪里？

本书旨在回应学生的这一需求。在撰写本书的三年历程中，有三个问题变得清晰起来：

#glistx((
  [在将可持续性融入金融时，处于中心位置的不是投资者，而是公司；公司在现实世界中造成正面和负面影响；],
  [不需要全新的方法；我们只需要认真思考并努力将社会价值和环境价值与财务价值一起严格纳入现有的公司财务方法之中；以及],
  [财务价值与社会价值、环境价值（也称为影响）在长期往往是一致的。因此，本书的标题为《面向长期价值的公司财务》。],
))

本书的核心是公司财务。与投资和资产定价领域的一个主要交叉在于风险与收益领域。因此，关于风险、收益和影响的第 4 部分可能对投资专业的学生特别有价值。

在完成本书的三年历程中，我们与 Rotterdam School of Management（RSM）、Erasmus University 以及其他大学的同事讨论了公司财务的更新。我们非常感谢他们参与富有启发的讨论、提出了宝贵的建议，并对各章草稿给予了建设性的反馈。

#block(inset: (left: 1.2em, right: 0.5em))[
#set par(first-line-indent: 0pt, spacing: 0.5em)
#set text(size: 9.5pt)
在 RSM：Dion Bongaerts、Dieuwertje Bosma、Mathijs Cosemans、Steve Kennedy、Thomas Lambert、Florian Madertoner、Daniel Metzger、Arjen Mulder、Erik Peek、Eva Rood、Annebeth Roor、Peter Roosenboom、Claus Schmitt、Marta Szymanowska、Mathijs van Dijk 和 Marno Verbeek。

在 Erasmus University 的其他学院：Robert Dur、Derk Loorbach、Karen Maas 和 Jaap Winter。

在其他大学：Arnoud Boot（University of Amsterdam）、Christian Gollier（Toulouse School of Economics）、Abe de Jong（Monash University）、Tineke Lambooy（Nyenrode Business University）、Basma Majerbi（University of Victoria）、Dennis Vink（Nyenrode Business University）和 Tram Vu（Monash University）。
]

我们还从与企业界、金融界和咨询界从业者的交谈中收获良多，并得到了他们有益的意见。首先，非常感谢我们在 Impact Institute 和 Impact Economy Foundation 的影响力之友：Reinier de Adelhart Toorop、Adrian de Groot Ruiz、Michel Scholte、Werner Schouten 和 Arjan Udding。

其次，感谢我们在 Erasmus Platform for Sustainable Value Creation 的同事：Jaap van Dam（PGGM）、Merel Hendriks（NWB Bank）、Tjeerd Krumpelman（ABN AMRO）、Hesse McKechnie（Deloitte）、Cindy van Oorschot（De Nederlandsche Bank）等。

第三，非常感谢我们的行业同仁：Angus Bauer（Schroders）、Herman Bril（PSP）、Chris Greenwald（LGT）、Diane Griffioen（PGGM）、Hans Haanappel（Vantage Valuation）、Andy Howard（Schroders）、Lars Kurznack（ERM）、Paul de Ruijter（De Ruijter）等。

我们在学生方面很幸运，无论是此前基于《可持续金融原理》一书开设的课程，还是基于本书（当时为草稿）的新课程。他们坦诚的反馈使本书更加锐利。他们建议增加更多示例、以更直观的方式解释过于复杂的方法，使本书更易理解和阅读。我们还要感谢我们的研究助理 Jurriaan Bos、Tim Mohr、Giorgio Serafini 和 Victor van der Velde，感谢他们对这一庞大工作的投入和协助。

我们是开放获取科学的拥护者。本书的出版工作得到了 RSM（感谢 Pursey Heugens 和 Marno Verbeek）和 World Business Council for Sustainable Development（感谢 Peter Bakker 和 Pepijn Rijvers）在道义和资金上的支持。我们要感谢 Springer 的 Rocio Torregrosa 和 Parteek Kumar 在出版过程中的大力协助。

最后，真正的精神支持来自家庭。我们的配偶 Jolanda 和 Christelle 是这个项目的主要赞助人：在整个这段疲惫的旅程中一直支持我们，并在需要时提出反对意见。感谢你们的理解和爱。

#v(0.6em)
#grid(columns: (1fr, 1fr), align: (left, right),
  [荷兰鹿特丹　2023 年 4 月], [Dirk Schoenmaker　Willem Schramade])

// ======================= 关于本书 =======================
#pagebreak()
#fmhead[关于本书]
本教材旨在为希望创造长期价值的公司提供一本公司财务手册。它建立在近期关于可持续公司的学术文献（Mayer, 2018; Schoenmaker & Schramade, 2019; Edmans, 2020）之上。我们首先分析联合国 17 个可持续发展目标（SDGs），将其作为向可持续经济转型的战略。接着，我们将可持续性的总体概念转化为核心公司财务方法，如用于投资决策的净现值、资本预算、债券与股票估值、资本成本、资本结构以及报告与并购。

当前的公司金融教材基于传统的股东模型，旨在最大化财务价值。然而，本书采用综合模型，该模型认为公司必须服务于当前和未来利益相关方的利益。在一个可持续的世界中开展业务，意味着公司要从简单地最大化财务价值转向优化综合价值，即把财务价值、社会价值和环境价值结合起来。我们在此前的著作《可持续金融原理》（牛津大学出版社，2019 年）中阐述了这样做的原因。本教材的创新之处在于展示如何应用这一综合价值的新范式。

对此有明确的需求：越来越多的公司希望为应对可持续发展挑战——如气候变化、生物多样性丧失和社会不平等——作出贡献，并希望以稳健的商业原则为基础来实现这一点。可持续发展目标议程是各国政府和企业指导可持续转型的全球战略。大公司已将这些可持续发展目标纳入其宗旨和战略。公司面临的关键挑战在于平衡利润与影响。本公司金融手册提供了实现这种平衡的工具。

// ======================= 现代首席财务官 =======================
#pagebreak()
#fmhead[现代首席财务官创造利润与影响]
在全球范围内，我们面临着重大的社会和环境挑战，需要通过重大改革和投资加以应对。社会期望公司积极参与寻找和提供解决方案。其中的关键在于长期价值创造。换言之：就是长期的财务价值和社会价值创造。

这需要思维和方法上的转变。可持续性通常被认为是要花钱的，而首席财务官常被视为掣肘因素。但他们不必如此。越来越多的公司把可持续性和可持续转型置于其业务战略的核心，以改善其竞争地位。（正向）影响的内部化确保了影响与利润日益相互关联。现代首席财务官正在回应这些内部化趋势。本书展示了首席财务官如何关注综合价值（它整合了财务价值、社会价值和环境价值），而不仅仅是财务价值。

#fmh2[为何要撰写《长期价值的公司金融》？经营许可]
公司的社会责任是什么？继 Milton Friedman“企业的职责就是经营”的论断之后，自 20 世纪 80 年代以来，股东在商业中扮演着日益主导的角色。股东的首要目标是最大化公司的财务价值（F）。但采用股东价值范式的公司模型并未考虑社会和环境外部性。这些公司专注于在价值创造矩阵的上半部分运营：即表 1 中的象限 1 和象限 2。如果不区分这两个象限，结果就是象限 1 中的公司过多。

针对象限 1 中的大公司所造成的负面影响，一场关于公司“经营许可”的讨论应运而生。本书认为，公司也有责任应对社会不平等（S）和环境污染（E）。一项针对美国公民的调查发现，63% 的美国公民——包括 71% 的千禧一代（出生于 1981 年至 1996 年之间）——期望企业在推动社会和环境变革方面发挥引领作用（Cone Communications, 2017）。应对社会和环境问题不能单方面留给政府或非政府组织；企业也必须发挥作用。

#figcetz("1", [价值创造矩阵（资料来源：改编自 Schramade, 2020）], canvas({
  import draw: *
  let cell(x,y,w,h,fill,txt,tc: black, sz: 8.2pt) = {
    rect((x,y),(x+w,y+h), fill: fill, stroke: white + 1.2pt)
    content((x+w/2,y+h/2), text(size: sz, fill: tc, weight: "bold", align(center, txt)), anchor: "center")
  }
  cell(0,0,2.2,0.9, rgb("#d9dde1"), [])
  cell(2.2,0,2.2,0.9, rgb("#d9dde1"), [S + E 价值\ 毁损])
  cell(4.4,0,2.2,0.9, rgb("#d9dde1"), [S + E 价值\ 创造])
  cell(0,0.9,2.2,0.9, rgb("#d9dde1"), [F 价值\ 创造])
  cell(2.2,0.9,2.2,0.9, rgb("#f4c542"), [象限 1\ 过度索取])
  cell(4.4,0.9,2.2,0.9, rgb("#46b26b"), [象限 2\ 共赢])
  cell(0,1.8,2.2,0.9, rgb("#d9dde1"), [F 价值\ 毁损])
  cell(2.2,1.8,2.2,0.9, rgb("#d94b3d"), [象限 3\ 崩溃], tc: white)
  cell(4.4,1.8,2.2,0.9, rgb("#f0e24a"), [象限 4\ 慈善])
}), width: 76%)

可持续发展议程概括于可持续发展目标之中。这些目标为公司（和政府）的可持续战略提供了指南，使其转向象限 2。在更广泛的可持续发展目标议程中，我们确定了四个对商业重要的重大转型集群：

#glistx((
  [*气候*：从化石燃料向可再生能源的能源转型；],
  [*原材料*：重新设计产品并回收材料的循环转型；],
  [*生物多样性*：向健康食品和有利于自然的农业转型；],
  [*劳动实践*：在整个生产价值链上实现体面劳动实践的社会转型。],
))

以长期价值创造为核心目标，公司可以积极为这些转型作出贡献（转向象限 2），从而维持其经营许可。长期价值的另一个理据是将其视为应对不确定性的一种方式。不确定性意味着未来可能结果的概率分布是未知的。重大转型将如何展开存在不确定性。由于这种不确定性，人们建议公司对冲其押注，为多种转型情景做好准备。采用长期价值的视角有助于他们做到这一点。那么，长期价值究竟是什么，首席财务官又如何创造它？

#fmh2[什么是长期价值的公司金融？财务价值与社会价值和环境价值之间的协调一致]
长期价值意味着思维上的重要转变：从静态转向动态。重大的可持续转型导致产品和服务市场发生变化。领先的公司可以在新市场中巩固其竞争地位，而落后者则面临消失的危险。这就是 Schumpeter 的“创造性破坏”的过程。汽车行业的转型就是一个很好的例子。作为早期领跑者之一，Tesla 让公众关注到电动汽车市场，从而创造了财务价值和环境价值。其他汽车制造商，例如 Volkswagen，正在奋起直追，并对电动汽车生产进行大规模投资。

#fmh2[动态视角：内部化的四种驱动力]
长期价值效应使转型成为首席财务官——CFO——需要决策的事项。毕竟，CFO 负责投资决策、财务规划以及所需的信息流。为了长期生存，公司必须将商业模式的战略目标大幅提前，以便战略能够生效。本书区分了转型背后的四种驱动力，即社会价值与环境价值被“内部化”为财务价值：

#glistx((
  [经营许可], [监管与税收], [技术进步], [客户偏好],
))

这些力量中的每一种都能加速社会价值与环境价值的内部化。

企业责任这一更广泛的社会趋势为公司创造了期望；社会期待领先公司为重大转型作出贡献。例如，碳税正在加速低碳生产技术的采用以及碳密集型技术的逐步淘汰。技术进步与规模经济相结合，使风能和太阳能在发电方面与化石能源具有竞争力。

此外，当局目前正在为整个价值链上的工作条件准备监管规定。客户偏好也同样重要。例如，巧克力制造商 Tony’s Chocolonely 发起的活动确保了消费者主要购买 Fairtrade 巧克力，即使他们购买的是其他品牌。这些都是直接内部化形式的例子。

表 2 用各种组合的例子说明了利润与影响之间的长期一致性。例如，象限 2 和象限 3 体现了利润与影响之间的长期一致性，要么两者均为正（象限 2），要么两者均为负（象限 3）。CFO 面临的挑战是引导公司走向象限 2 中的长期可持续商业模式，并避免跌入象限 3。

#figcetz("2", [利润与影响之间的长期一致性], canvas({
  import draw: *
  let cell(x,y,w,h,fill,txt,tc: black, sz: 8.2pt) = {
    rect((x,y),(x+w,y+h), fill: fill, stroke: white + 1.2pt)
    content((x+w/2,y+h/2), text(size: sz, fill: tc, weight: "bold", align(center, txt)), anchor: "center")
  }
  cell(0,0,2.2,0.9, rgb("#d9dde1"), [])
  cell(2.2,0,2.3,0.9, rgb("#d9dde1"), [S+E 价值：\ 负向影响])
  cell(4.5,0,2.3,0.9, rgb("#d9dde1"), [S+E 价值：\ 正向影响])
  cell(0,0.9,2.2,0.9, rgb("#d9dde1"), [F 价值：\ 利润])
  cell(2.2,0.9,2.3,0.9, rgb("#f4c542"), [象限 1])
  cell(4.5,0.9,2.3,0.9, rgb("#46b26b"), [象限 2])
  cell(0,1.8,2.2,0.9, rgb("#d9dde1"), [F 价值：\ 亏损])
  cell(2.2,1.8,2.3,0.9, rgb("#d94b3d"), [象限 3], tc: white)
  cell(4.5,1.8,2.3,0.9, rgb("#f0e24a"), [象限 4])
  line((4.5,1.35),(5.2,1.35), stroke: (paint: white, thickness: 1.4pt), mark: (end: "triangle"))
  line((5.65,1.8),(5.65,1.35), stroke: (paint: white, thickness: 1.4pt), mark: (end: "triangle"))
}), width: 76%)

（表 2 中的）象限 2 中包括 DSM 和 Novozymes 等领先的营养与生物技术公司，它们将创新与盈利的商业模式相结合。象限 3 中则是煤炭行业，投资者如今正在撤出该行业。象限 1 中是化石燃料行业，它产生了重大的负面影响，但——就目前而言——仍然盈利。然而，随着工业企业（化石燃料的使用者）采用净零碳战略，该行业面临长期衰退。如果不改变商业模式，大型石油公司最终将落入象限 3。领跑者正在从化石能源转向可再生能源（从象限 1 转向象限 2）。

直到最近，电动汽车还很昂贵，但由于生产的规模经济和电池技术的突破，它们现在变得更便宜了。这些进步使得电动汽车制造商从象限 4 转向象限 2。

#fmh2[公司如何为长期价值获得融资？以综合价值为导向]
以社会价值和/或环境价值形式体现的影响是未来价值创造的重要指标。制定战略以推动四大转型的公司将成为赢家。相比之下，仅关注财务价值的公司则可能因商业模式过时而落后。

如今的 CFO 既关注财务价值（这些活动是否盈利？），也关注社会价值与环境价值（这些活动是否面向未来？）。按照综合价值进行引导，意味着 CFO 在全部三个价值维度上创造正向影响。问题在于如何在公司投资决策中使综合价值导向具有可操作性。这可能并不像听起来那么容易，因为简单地将三个价值维度相加的综合价值决策规则并不奏效。公司可能会“抵消”各价值维度，以为可以用高额的财务利润来弥补其负面的社会和环境影响。但是，对实际社会和环境影响的明显忽视是不可持续的。

本书以净现值（NPV）规则为基础，提出了旨在开发可持续商业模式的投资项目决策规则。这些原则构成了决策模型的基础：

#glistx((
  [*多重价值创造*：激励价值创造，并且对全部三个价值维度——财务、社会和环境——都是正向的。这是所有决策的长期目标，但对于现有活动而言并非总能立即实现。],
  [*转型*：在价值被毁损之处，建立一条恢复之路。这适用于全部三个价值维度：财务、社会和环境。终结价值毁损的路径必须是可信的。],
  [*不可替代性*：不允许抵消。原则上，一个价值维度上的负面影响不能由其他价值维度上的正面影响来弥补。],
))

本书的决策模型阐述了公司应如何赋予负值比正值更大的权重，从而使恢复可能为负的价值轮廓具有激励（第二条原则）。最终目标是在象限 2 中实现全部三个维度上的价值创造（第一条原则）。插图和计算示例被应用于投资决策、估值、资本成本、资本结构和并购等主题。

#fmh2[结论]
本书展示了首席财务官如何通过兼顾利润与影响来为公司未来做好准备。将社会价值与环境价值（影响）融入公司战略是成功的关键。

#fmh2[参考文献]
#reflist((
  [Cone Communications. (2017). *2017 Cone Communications – CSR study*.],
  [Edmans, A. (2020). *Grow the pie: How great companies deliver both purpose and profit*. Cambridge University Press.],
  [Mayer, C. (2018). *Prosperity: Better business makes the greater good*. Oxford University Press.],
  [Schoenmaker, D., & Schramade, W. (2019). *Principles of sustainable finance*. Oxford University Press.],
  [Schramade, W. (2020). *Op weg naar duurzaam kapitalisme: Hoe we de wereld beter kunnen maken door anders omgaan met waarde*. Bertram + de Leeuw, Haarlem.],
))

// ======================= 本书预览 =======================
#pagebreak()
#fmhead[本书预览]
本预览阐述了公司金融与长期价值的关系。

#fmh2[以长期价值为导向：第 1 部分]
社会面临着社会与环境挑战，需要通过改革和投资来加以应对。社会期望公司积极参与寻找并提供解决方案。关键词是长期价值创造，换言之，即长期的财务价值、社会价值与环境价值创造。

公司在向可持续经济转型的过程中发挥着重要作用，因为社会影响与环境影响主要产生于企业部门。这些社会影响与环境影响在转型过程中被内部化。一些公司将通过提供有价值的解决方案而在转型中生存下来；另一些公司则不能，因为其竞争地位遭到侵蚀。因此，可持续性也关乎公司的长期生存。

出发点是扩展公司的目标函数。传统目标是最大化股东的财务价值。目标函数被拓宽为以综合方式对财务价值（FV）、社会价值（SV）和环境价值（EV）进行导向。这就是优化公司综合价值（IV）的过程：

#eqn($ max quad "IV" = "FV" + "SV" + "EV" $)

第 2 章强调需要考虑转型，而第 1 章则阐述了公司需要尊重社会基础和行星边界以维持其经营许可。图 1 总结了在这些约束条件下以 IV 为导向的做法。

#figcetz("1", [在约束条件下优化综合价值], canvas({
  import draw: *
  fbox(2.7, 3.35, 2.2, 0.72, rgb("#2f5b9e"), [综合价值])
  fbox(0.5, 1.95, 1.9, 0.72, rgb("#2f5b9e"), [财务价值])
  fbox(2.85, 1.95, 1.9, 0.72, rgb("#2f5b9e"), [社会价值])
  fbox(5.2, 1.95, 1.9, 0.72, rgb("#2f5b9e"), [环境价值])
  fbox(0.8, 0.35, 1.9, 0.72, rgb("#bf5a14"), [核算转型])
  fbox(2.85, 0.35, 1.9, 0.72, rgb("#bf5a14"), [社会基础])
  fbox(5.2, 0.35, 1.9, 0.72, rgb("#bf5a14"), [行星边界])
  arrow((1.55, 2.67), (2.95, 3.35))
  arrow((3.8, 2.67), (3.8, 3.35))
  arrow((5.95, 2.67), (4.65, 3.35))
  arrow((2.4, 2.31), (2.85, 2.31)); arrow((2.85, 2.31), (2.4, 2.31))
  arrow((4.75, 2.31), (5.2, 2.31)); arrow((5.2, 2.31), (4.75, 2.31))
  arrow((1.75, 1.07), (1.75, 1.95))
  arrow((3.8, 1.07), (3.8, 1.95))
  arrow((6.15, 1.07), (6.15, 1.95))
  content((-0.25, 2.31), text(size: 8.2pt, weight: "bold")[目标], anchor: "center")
  content((-0.25, 0.71), text(size: 8.2pt, weight: "bold")[约束], anchor: "center")
}), width: 84%)

#fmh2[在价值流和资本成本中应用长期价值：第 2–5 部分]
公司金融的核心模型是用于确定项目或公司价值 V 的贴现现金流（DCF）模型：

#eqn($ V = sum_(n=0)^N frac("CF"_n, (1+r)^n) $)

其中，CF 反映现金流，r 为贴现率（也称资本成本），n 为现金流被贴现的期数。标准 DCF 模型用于计算财务价值 FV。

社会（S）与环境（E）议题可以加入 DCF 模型。如第 5 章所述，S 与 E 议题可以以其自身的单位 Q（例如医疗救治所挽救的生命年数，或使用化石燃料所产生的碳排放）表示，然后乘以各自源于福利理论的影子价格 SP。例如，一个生命年的影子价格为 \$119,000，每 1 吨二氧化碳当量的影子价格为 \$224（IEF, 2022）。价值流 VF 的计算如下：

#eqn($ "VF" = Q dot "SP" $)

这些价值流可以用 DCF 模型贴现，得到 SV 和 EV。可以认为，现金流是以现金形式表达的价值流的一种特殊形式。这里，我们使用更为一般的价值流术语来计算综合价值 IV：

#eqn($ "IV" = sum_(n=0)^N frac("VF"_n, (1+r)^n) $)

#fmh2[价值流]
可持续转型会带来产品与服务市场的变化。在转型过程中，社会与环境外部性被内部化。内部化意味着外部性的负担越来越多地从社会转移回造成这些外部性的公司（和消费者）。那些以牺牲 SV 或 EV（社会与环境外部性）为代价创造 FV 的公司，一旦发生内部化，往往就会遭受 FV 下降的影响。相反，为化解负的 SV 与 EV 提供解决方案的公司则会获得更强的 FV 作为回报（例如，参见第 2 章中 Kurznack 等，2021）。

利润（FV）与影响（SV 和 EV）之间的一致性取决于一个关键假设，即可持续转型终将在某个时点发生。转型的时点——较早还是较晚——难以预测。转型投资在当下或不久的将来进行，而收益的时点则不确定。因此，可持续性改善（S 和 E）对价值流的预期影响在短期内是不确定的，但在长期内很可能是正面的（见图 2）。

#fmh2[资本成本]
资本成本随社会与环境外部性而上升（因为社会与环境风险具有系统范围的维度，因而存在风险溢价），并随正面的社会与环境影响而下降（因为风险降低）。负外部性实际上提高了综合资本的杠杆。第 12 章提供了关于 E 和 S 与资本成本相关性的新近证据。在一项覆盖 77 个国家的全球研究中，Bolton 和 Kacperczyk（2023）发现碳转型风险的短期和长期度量与收益之间存在显著的正相关关系：风险越高，由于正风险溢价的存在，资本成本也越高。同样地，Hong 和 Kacperczyk（2009）发现罪恶股票（如酒精、烟草和博彩业）存在正风险溢价。

#figcetz("2", [改善 S 和 E 对价值的预期影响], canvas({
  import draw: *
  fbox(4.35, 4.15, 1.6, 0.78, rgb("#bf5a14"), [预期影响], size: 8pt)
  fbox(3.3, 3.15, 1.5, 0.78, rgb("#cf6a1f"), [短期], size: 8pt)
  fbox(5.35, 3.15, 1.5, 0.78, rgb("#cf6a1f"), [长期], size: 8pt)
  arrow((4.7, 4.15), (3.95, 3.93), thick: 1pt)
  arrow((5.55, 4.15), (6.1, 3.93), thick: 1pt)
  fbox(1.55, 2.35, 1.65, 0.72, rgb("#2f5b9e"), [价值流], size: 8pt)
  fbox(1.55, 1.35, 1.65, 0.72, rgb("#2f5b9e"), [资本成本], size: 8pt)
  fbox(0.25, 1.85, 1.05, 0.72, rgb("#2f5b9e"), [S 与 E], size: 8pt)
  fbox(1.55, 0.4, 1.65, 0.72, rgb("#2f5b9e"), [价值], size: 8pt)
  arrow((1.3, 2.35), (1.55, 2.55), thick: 1pt)
  arrow((1.3, 2.05), (1.55, 1.85), thick: 1pt)
  content((2.38, 2.1), text(size: 9pt)[÷], anchor: "center")
  content((2.38, 1.75), text(size: 9pt)[=], anchor: "center")
  content((4.05, 2.71), text(size: 9pt, weight: "bold")[未定], anchor: "center")
  content((4.05, 1.71), text(size: 9pt, weight: "bold")[较低], anchor: "center")
  content((4.05, 0.76), text(size: 9pt, weight: "bold")[未定], anchor: "center")
  content((6.1, 2.71), text(size: 9pt, weight: "bold")[较高], anchor: "center")
  content((6.1, 1.71), text(size: 9pt, weight: "bold")[较低], anchor: "center")
  content((6.1, 0.76), text(size: 9pt, weight: "bold")[较高], anchor: "center")
}), width: 74%)

现在我们可以把这一论证反过来。较低的社会与环境风险，意味着更好的社会与环境绩效，会带来短期和长期内更低的资本成本（见图 2）。

#fmh2[价值效应]
对于正向的社会和/或环境影响，更高的价值流（位于分子）和更低的资本成本（位于分母）预计会在图 2 中带来更高的公司价值。对于负向影响则相反。

因此，具有正向影响的公司很可能创造更多的长期价值。从长期来看，财务价值、社会价值和环境价值基本是一致的。挑战在于跨时间以及不同价值类型之间的权衡，它们可能以多种方式相互作用。在本书第 2—5 部分中，我们展示影响与长期价值之间的联系如何适用于各种公司财务方法——净现值、估值、资本成本，以及公司财务政策——资本结构、报告和并购。

#fmh2[参考文献]
#reflist((
  [Bolton, P., & Kacperczyk, M. (2023). Global pricing of carbon-transition risk. *Journal of Finance*, forthcoming.],
  [Hong, H., & Kacperczyk, M. (2009). The price of sin: The effects of social norms on markets. *Journal of Financial Economics*, 93(1), 15–36.],
  [Impact Economy Foundation (IEF) (2022). *Impact-weighted accounts framework*.],
  [Kurznack, L., Schoenmaker, D., & Schramade, W. (2021). A model of long-term value creation. *Journal of Sustainable Finance & Investment*, 1–19.],
))

// ======================= 如何使用本书 =======================
#pagebreak()
#fmhead[如何使用本书]
转型带来了重大挑战，而金融理论并不足以应对这些挑战，也难以创造综合价值。因此，金融学需要作出调整，本书阐述了如何做到这一点。好消息是，你不需要新的公司财务方法或模型来引导公司创造综合价值，只需要在现有的方法和模型中把社会价值和环境价值与财务价值一并纳入即可。

本书采取演进的路径，帮助学生、教师和从业者从当前基于财务价值的公司财务过渡到基于综合价值的现代公司财务。前三章为现代公司财务奠定基础，后续各章则用于解释不同的价值维度。大多数章节都遵循以下分析顺序（另见图 3）：

#glistx((
  [解释标准的公司财务方法：财务价值。],
  [计算环境、社会和治理（ESG）因素对财务价值的影响：ESG 整合。],
  [计算环境价值和社会价值：影响。],
  [在标准的公司财务方法中整合这三种价值：综合价值。],
))

金融学者和从业者已开始探索可持续性在金融中的作用，但几乎没有质疑目标函数。迄今为止，大部分工作都在考察 ESG 因素对公司财务价值或业务价值的影响（一种向内看的视角）。这仍属于股东至上的范畴，聚焦于财务价值。用可持续性的术语来说，这被称为可持续性的财务重要性（见图 4）。

下一步是考察公司对社会和更广泛环境的影响（向外视角）。这种向外视角假定公司对其他利益相关方负有社会责任，例如员工、客户、供应商、其经营所在的社区以及环境。在计算公司的社会和环境价值时，我们可以确定公司是否在社会基础和行星边界之内运营。这反过来又决定了公司能否保留其经营许可。在可持续性术语中，这一维度被称为可持续性的影响重要性（见图 4），这正是双重重要性中硬币的另一面。

#figcetz("3", [价值维度], canvas({
  import draw: *
  let row(y, label, circles) = {
    rect((0, y), (8.6, 0.56), fill: none, stroke: luma(30) + 0.9pt)
    content((0.18, y + 0.28), text(size: 7.8pt)[#label], anchor: "west")
    for c in circles {
      if c.at(0) == "c" {
        fcirc(c.at(1), y + 0.28, 0.22, c.at(2), c.at(3), size: 7pt)
      } else if c.at(0) == "t" {
        content((c.at(1), y + 0.28), text(size: 9pt, weight: "bold")[#c.at(2)], anchor: "center")
      } else if c.at(0) == "a" {
        line((c.at(1), y + 0.28), (c.at(2), y + 0.28), stroke: (paint: luma(30), thickness: 0.9pt), mark: (end: "triangle"))
      }
    }
  }
  row(0, [可持续性无意识], (("c", 5.0, luma(25), "FV"),))
  row(0.8, [ESG 整合／向内视角], (("c", 4.3, luma(25), "FV"), ("c", 5.05, rgb("#58a65c"), "E"), ("c", 5.65, rgb("#d6413a"), "S"), ("a", 4.95, 4.55), ("a", 5.55, 4.55)))
  row(1.6, [影响／向外视角], (("c", 5.05, rgb("#58a65c"), "EV"), ("c", 5.65, rgb("#d6413a"), "SV")))
  row(2.4, [综合价值], (("c", 4.05, luma(25), "FV"), ("t", 4.45, "+"), ("c", 4.85, rgb("#58a65c"), "EV"), ("t", 5.25, "+"), ("c", 5.65, rgb("#d6413a"), "SV"), ("t", 6.05, "="), ("c", 6.45, rgb("#2f5b9e"), "IV")))
}), width: 88%)

#v(0.3em)
#figcetz("4", [价值与可持续性维度], canvas({
  import draw: *
  content((3.2, 0.2), text(size: 8pt, weight: "bold")[价值维度], anchor: "center")
  content((9.0, 0.2), text(size: 8pt, weight: "bold")[可持续性维度], anchor: "center")
  let row(y, label, circles, sust) = {
    rect((0, y), (6.4, 0.56), fill: none, stroke: luma(30) + 0.9pt)
    content((0.15, y + 0.28), text(size: 7.6pt)[#label], anchor: "west")
    for c in circles {
      if c.at(0) == "c" {
        fcirc(c.at(1), y + 0.28, 0.2, c.at(2), c.at(3), size: 6.6pt)
      } else if c.at(0) == "t" {
        content((c.at(1), y + 0.28), text(size: 8pt, weight: "bold")[#c.at(2)], anchor: "center")
      } else if c.at(0) == "a" {
        line((c.at(1), y + 0.28), (c.at(2), y + 0.28), stroke: (paint: luma(30), thickness: 0.8pt), mark: (end: "triangle"))
      }
    }
    content((7.3, y + 0.28), text(size: 7.6pt)[#sust], anchor: "west")
  }
  row(0, [可持续性无意识], (("c", 3.9, luma(25), "FV"),), [无])
  row(0.72, [ESG 整合／向内视角], (("c", 3.35, luma(25), "FV"), ("c", 3.95, rgb("#58a65c"), "E"), ("c", 4.45, rgb("#d6413a"), "S"), ("a", 3.88, 3.55), ("a", 4.38, 3.55)), [财务重要性])
  row(1.44, [影响／向外视角], (("c", 3.95, rgb("#58a65c"), "EV"), ("c", 4.45, rgb("#d6413a"), "SV")), [影响重要性])
  row(2.16, [综合价值], (("c", 3.2, luma(25), "FV"), ("t", 3.52, "+"), ("c", 3.85, rgb("#58a65c"), "EV"), ("t", 4.17, "+"), ("c", 4.5, rgb("#d6413a"), "SV"), ("t", 4.82, "="), ("c", 5.15, rgb("#2f5b9e"), "IV")), [双重重要性])
}), width: 88%)

在应用双重重要性时，你可能会问：我们是不是在重复计算社会和环境因素的影响？事实上并没有。ESG 整合的第一步衡量社会和环境问题对财务价值的影响。例如，如果政府征收每吨 CO₂ €80 的碳税，财务价值将因碳税而减少。影响的第二步衡量碳排放对环境价值的影响，只要以碳排放形式存在的负面影响持续存在，该影响就始终为负。当然，碳税会激励公司改变其行为，转向低碳或碳中和的技术。由此带来的碳排放减少反过来会改善环境价值，也很可能改善财务价值。

最后一步是整合财务、社会和环境三个价值维度，从而得出综合价值。本书主张，CFO 应当依据综合价值而非财务价值来驾驭公司。用可持续性术语来说，在图 4 中综合价值被称为双重重要性（即财务重要性和影响重要性两者兼具）。

经验丰富的金融专业人士如果已经熟悉标准金融方法，可以跳过大多数章节的第一部分。其他经验丰富的读者则可能根据自身需要选择阅读特定章节。对于经验较少的读者，例如商科、金融和经济学专业的本科生或没有任何金融背景的人，我们的建议是按照本书的呈现顺序进行阅读。

// ======================= 目录 =======================
#pagebreak()
#fmhead[目录]
#[
  #show heading.where(level: 1): it => it.body
  #outline(depth: 2, title: none)
]

// ======================= 关于作者 =======================
#pagebreak()
#fmhead[关于作者]
#block[
#set par(first-line-indent: 0pt, spacing: 0.7em)
*Dirk Schoenmaker* 是鹿特丹管理学院（RSM）、鹿特丹伊拉斯谟大学银行与金融学教授，并担任伊拉斯谟可持续价值创造平台（Erasmus Platform for Sustainable Value Creation）主任。他是 CEPR 的研究员，并领导 CEPR 的可持续金融研究与政策网络。他的研究涵盖可持续金融、中央银行、金融监管和欧洲银行业等领域。在加入 RSM 之前，Dirk 曾在英格兰银行和荷兰财政部工作。他在鹿特丹伊拉斯谟大学获得经济学与法学硕士学位，并在伦敦政治经济学院获得金融学博士学位。Dirk 是两部教材《可持续金融原理》（OUP）和《金融市场与机构：欧洲视角》（CUP）的合著者，并独著《国际银行业治理：金融三难困境》（OUP）。

*Willem Schramade* 是 Schroders 可持续客户咨询主管，Nyenrode Business University 金融学教授，并是鹿特丹管理学院、鹿特丹伊拉斯谟大学伊拉斯谟可持续价值创造平台的研究员。在加入 Schroders 之前，Willem 是一名独立顾问，为金融机构和企业提供可持续金融咨询。此前，他曾在 NN Investment Partners 担任上市影响力股票投资组合经理，并在 Robeco、General Electric、PwC 和鹿特丹伊拉斯谟大学任职，于 2006 年在该校获得金融学博士学位。Willem 在科学期刊上发表可持续金融研究，并在 Nyenrode Business University 和鹿特丹伊拉斯谟大学讲授可持续金融。他与 Dirk Schoenmaker 合著的学术教材《可持续金融原理》于 2019 年由牛津大学出版社出版。
]

// ======================= 缩略语 =======================
#pagebreak()
#fmhead[缩略语]
#let abbr(title: none, rows: ()) = block(width: 100%, above: 0.7em, below: 0.75em, breakable: false)[
  #text(size: 11pt, weight: "bold", fill: c-main, font: ("Noto Sans SC", "Times New Roman"))[#title]
  #v(0.2em)
  #grid(
    columns: (3.2em, 1fr),
    column-gutter: 0.45em, row-gutter: 0.28em,
    align: (left + top, left + top),
    ..rows.map(((k, v)) => (text(size: 8.8pt, weight: "bold", fill: c-main-d)[#k], text(size: 9pt)[#v])).flatten()
  )
]
#set par(first-line-indent: 0pt, leading: 0.75em)
#abbr(title: [价值], rows: ((
  ("BV", [账面价值（Book value）]),
  ("EPV", [企业价值（Enterprise value）]),
  ("EV", [环境价值（Environmental value）]),
  ("FV", [财务价值（Financial value）]),
  ("IV", [综合价值（Integrated value）]),
  ("MV", [市场价值（Market value）]),
  ("PV", [现值（Present value）]),
  ("SV", [社会价值（Social value）]),
  ("TV", [终值（Terminal value）]),
  ("V", [价值（Value）]),
)))
#abbr(title: [资本], rows: ((
  ("FC", [财务资本（Financial capital）]),
  ("HC", [人力资本（Human capital）]),
  ("IC", [智力资本（Intellectual capital）]),
  ("MC", [制造资本（Manufactured capital）]),
  ("NC", [自然资本（Natural capital）]),
  ("SC", [社会资本（Social capital）]),
)))
#abbr(title: [贴现率], rows: ((
  ([$r_D$], [债务资本成本（Debt cost of capital）]),
  ([$r_E$], [股权资本成本（Equity cost of capital）]),
  ([$r_("EV")$], [环境资本成本（社会贴现率）（Cost of environmental capital）]),
  ([$r_f$], [无风险利率（Risk-free rate）]),
  ([$r_("FV")$], [财务资本成本（财务贴现率）（Cost of financial capital）]),
  ([$r_i$], [公司 i 的资本成本（Cost of capital for company i）]),
  ([$r_("IV")$], [综合资本成本（Cost of integrated capital）]),
  ([$r_s$], [社会贴现率（Social discount rate）]),
  ([$r_("SV")$], [社会资本成本（社会贴现率）（Cost of social capital）]),
  ("WACC", [加权平均资本成本（Weighted average cost of capital）]),
)))
#abbr(title: [估值], rows: ((
  ("A", [资产（Assets）]),
  ("CF", [现金流（Cash flow）]),
  ("CPN", [票息（Coupon）]),
  ("D", [债务（Debt）]),
  ("DCF", [贴现现金流模型（Discounted cash flow model）]),
  ("E", [股权（Equity）]),
  ("EPS", [每股收益（Earnings per share）]),
  ("FCF", [自由现金流（Free cash flow）]),
  ("FV", [面值（债券情形）（Face value）]),
  ("MP", [市场价格（Market price）]),
  ("P", [证券价格（如股票价格或债券价格）（Price of security）]),
  ("P/E", [市盈率（Price-earnings ratio）]),
  ("SP", [影子价格（Shadow price）]),
  ("TA", [总资产（Total assets）]),
  ("VF", [价值流（Value flow）]),
  ("y", [收益率（Yield）]),
  ("YTM", [到期收益率（Yield to maturity）]),
)))
#abbr(title: [投资准则], rows: ((
  ("APV", [调整现值（Adjusted present value）]),
  ("IPV", [综合现值（Integrated present value）]),
  ("IRR", [内部收益率（Internal rate of return）]),
  ("NPV", [净现值（Net present value）]),
)))
#abbr(title: [风险], rows: ((
  ([$β_i$], [公司 i 的贝塔（Beta of company i）]),
  ([$σ$], [波动率（Volatility）]),
  ("APT", [套利定价理论（Arbitrage pricing theory）]),
  ("CAPM", [资本资产定价模型（Capital asset pricing model）]),
  ("CRP", [信用风险溢价（Credit risk premium）]),
  ("LGD", [违约损失率（Loss given default）]),
  ("PD", [违约概率（Probability of default）]),
  ("PT", [转型概率（Probability of transition）]),
  ("RPEF", [环境风险溢价（Environmental risk premium）]),
  ("RPMKT", [市场风险溢价（Market risk premium）]),
  ("RPSF", [社会风险溢价（Social risk premium）]),
)))
#abbr(title: [财务术语], rows: ((
  ("AMH", [适应性市场假说（Adaptive markets hypothesis）]),
  ("CAPEX", [资本支出（Capital expenditures）]),
  ("EBIT", [息税前利润（Earnings before interest and taxes）]),
  ("EBITDA", [息税折旧及摊销前利润（Earnings before interest, taxes, depreciation, and amortisation）]),
  ("EMH", [有效市场假说（Efficient markets hypothesis）]),
  ("M&A", [并购（Merger & acquisitions）]),
  ("NOPLAT", [扣除调整税后的净营业利润（Net operating profit less adjusted taxes）]),
  ("NWC", [净营运资本（Net working capital）]),
  ("ROA", [资产回报率（Return on assets）]),
  ("ROE", [净资产收益率（Return on equity）]),
)))
#abbr(title: [报告], rows: ((
  ("ESRS", [欧洲可持续发展报告准则（European Sustainability Reporting Standards）]),
  ("FASB", [财务会计准则委员会（Financial Accounting Standards Board）]),
  ("IASB", [国际会计准则理事会（International Accounting Standards Board）]),
  ("IFRS", [国际财务报告准则（International Financial Reporting Standards）]),
  ("IP&L", [综合损益表（Integrated Profit & Loss Account）]),
  ("ISSB", [国际可持续发展准则理事会（International Sustainability Standards Board）]),
  ("IWAF", [影响加权账户框架（Impact-Weighted Accounts Framework）]),
  ("P&L", [损益表（Profit & Loss Account）]),
  ("VBA", [价值平衡联盟（Value Balancing Alliance）]),
)))
#abbr(title: [期权], rows: ((
  ("C", [看涨期权（Call option）]),
  ("P", [看跌期权（Put option）]),
  ("S", [行权价（Strike price）]),
)))
