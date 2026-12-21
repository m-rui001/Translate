#import "../template.typ": *
// ===================== 第 13 章 =====================

#import "@preview/cetz:0.3.4": canvas, draw

#h1([第 13 章　弥合以证据为参考的政策制定中科学与政治之间差距的机制：绘制全景])

#align(center)[
  #set par(first-line-indent: 0pt)
  #text(size: 11pt, fill: luma(55))[阿黛尔·卡索拉（Adèle Cassola）、帕特里克·法法尔（Patrick Fafard）、米歇尔·帕尔科维茨（Michèle Palkovits）、史蒂文·J·霍夫曼（Steven J. Hoffman）]
]

#h2([1　引言])

改善公共卫生政策与科学证据之间联系的努力无处不在。近几十年来，关于基于证据和以证据为参考的政策制定的文献大量涌现，往往反映这样一种观念：政策应当“跟随”证据。然而，COVID-19 大流行期间的批评（以及其他例子）——即政治家没有将其决定建立在科学建议与数据之上——表明证据与政策之间的关系并不直截了当。特别是，在把政策决定建立在最佳可得科学证据之上，与民选决策者在代议制民主中需要平衡相互竞争的目标、利益、价值观与证据来源之间，仍存在未解决的张力。本章把这组张力称为“科学—政治”差距。

#h3([1.1　理解公共卫生政策制定中科学与政治之间的差距])

三条关键文献脉络从不同（但并非相互排斥）的视角考察公共卫生政策制定中科学与政治之间的差距。“两个共同体”#footnote[参见 Caplan（1979）。]视角从以下观察出发：“研究显示有效的东西与被制定并执行的政策之间存在相当大的差距”（如 Brownson et al., 2009, p. 1576; Oxman et al., 2009）。该文献识别出科学证据在政策过程中有效使用的多种潜在障碍，包括缺乏政策制定者可及、相关或知晓的科学证据；政策制定者评估现有证据的能力不足；研究者对政策过程的理解或互动不足；驱动政策制定者与科学家的不同激励与逻辑；缺乏对以证据为参考的政策制定的政治意愿或价值；政策制定过程的复杂性与分散性；决策者屈从于利益集团压力或承诺于证据基础不支持意识形态立场（Bonell et al., 2018; Brownson, 2011; Brownson et al., 2009; Choi, 2005; Pantoja et al., 2018）。虽然“两个共同体”文献常承认影响决策者的多样优先事项与证据来源，该视角的支持者通常认为，如果政策过程更牢固地建立在科学知识——尤其是严谨证据综述或综合（如随机对照试验的系统综述）中包含的知识——之上，它将产生更多促进健康的结果（如 Anderson et al., 2005; Fielding & Briss, 2006; Oxman et al., 2009）。总之，从该视角看，“差距”在于科学家积累的证据体系与政策制定者对该证据的使用之间。

“证据的政治”文献脉络对什么构成“证据”的问题加以问题化。该视角挑战科学证据客观且去政治化的观念，指出知识创造、分析、解释与利用都是价值基础的过程，受现有权力结构影响并强化之（Cairney, 2016; Jasanoff, 2004; Stewart & Smith, 2015）。关于如何框定研究问题、使用哪些方法、借鉴什么数据以及如何评估成功的抉择，都由研究者与资助者的优先事项和世界观驱动。该视角警告不要相信“科学证据的首要性与纯洁性”（Greer et al., 2017, p. 41），这可能表现为对技术专长与证据等级的过度信任，限制关于伦理与价值观的辩论，并阻止实践与经验知识在政策决定中被考虑（Corburn, 2007; Russell et al., 2008）。此外，聚焦测量问题与效应会把注意力转向那些适合量化的议题与解决方案，而更难研究的人群或危机则保持不可见且未被应对（Corburn, 2007; Parkhurst, 2017; Russell et al., 2008）。这里，“差距”指技术官僚或专家导向的观点与更具社会嵌入性的构想之间对什么构成证据的理解差异。

“政策复杂性”文献脉络聚焦政策制定过程的性质以及政治与证据在其中的作用。与关于证据社会建构的文献类似，该视角从以下假设出发：证据的生产及其在政策制定中的使用根本上是政治性的（Cairney, 2016; Fafard, 2015; Hawkins & Parkhurst, 2016）。政策制定过程充满价值，涉及多个层级与行动者，并由意识形态、经济、财政与时间考量塑造；即便政策制定者知晓证据并希望基于证据作决定，这样做也可能在政治或财政上不可行（Cairney, 2016; Cairney & Oliver, 2017; de Leeuw et al., 2014; K. Smith, 2013）。在政策环境的复杂性与科学证据不完整且有争议的性质之中，后者构成重要信息来源，但不能为决策者带来确定性（Fafard, 2015; French, 2018; Stewart & Smith, 2015）。从该视角看，“差距”指一些以证据为参考政策的支持者如何看待政策制定者对证据的使用，与其实践中展开的复杂、分散且内在政治化的方式之间的差异。

#h3([1.2　弥合公共卫生政策制定中科学与政治之间的差距])

虽然这三个视角凸显科学—政治差距的不同方面，它们共享许多潜在共同点。例如，很少有人会主张这样一种极端观点：“政治如此病态，以至于如果诉诸科学证据妨碍政治家寻求当选，就没有任何决定基于它；或者政治如此混乱，以致证据在政治过程中某处丢失”（Cairney, 2016, p. 2）。类似地，大多数人会同意证据的价值负载与政治性质并不意味着事实对政策制定边缘或无关（Jasanoff, 2004; Latour, 2004）。因此，人们日益努力把关于证据与政策制定性质的洞见同关于稳健科学知识的洞见结合起来，目标是改善决策过程的技术合法性与民主正当性。这些努力最终旨在创造证据利用系统，减少“议题偏倚”（通过优先技术证据而把社会价值与关切边缘化）和“技术偏倚”（以科学上不有效的方式使用证据）（Parkhurst, 2017, pp. 7–8）。虽然已提出众多机制来实现这一目标，该领域缺乏对这些机制目标及其对以证据为参考政策制定过程潜在贡献的全面概念概述。从技术与政治考量之间的张力能够且应当被调和这一视角出发，本章呈现相关机制清单，描述显著的设计考量与权衡，并提出一个由关键变异维度启发的类型学。

#h2([2　方法])

以上述张力与辩论为起点，我们综合了旨在以民主且技术稳健的方式把科学证据引入公共卫生政策制定的机制文献。我们聚焦两个问题（Fafard & Cassola, 2020）：

#nlist(
  [已提出哪些机制以更参与式的方式生产与评估证据？],
  [已提出哪些机制以增强稳健科学证据融入代议制民主制度决策过程？],
)

我们聚焦公共卫生及相关领域（如医疗照护与环境健康）中具体讨论在以证据为参考政策制定中调和政治与科学考量工具的概念与经验研究。我们通过以下方式识别来源：（1）我们先前对文献的了解；（2）使用与以证据为参考政策制定、弥合科学—政治差距及特定类型机制相关检索词，对涵盖公共卫生及类似主题领域数据库#footnote[包括 ProQuest、ScienceDirect、EMBASE、MEDLINE、PsycInfo、Scholars Portal、Ingenta Connect 与 Wiley Online。]进行迭代检索；（3）从文章参考文献向前检索。在有条件时，我们优先选择综述文章、多经验案例概述、开创性与高被引文章，以及直接讨论相关机制作为政策制定中科学与政治考量桥梁的文章。当文章提供基础性信息时，我们纳入一般性讨论机制（非特别与公共卫生或相关领域有关）的文章。在审查来源时，我们列出其提及的机制，并提取关于其目标、影响理论与运作的信息。#footnote[评估机制实现目标的成效超出本章范围。]我们根据机制目标与科学—政治差距的关系把它们归为宽泛类别。我们在饱和点停止审查文章，即新来源不再产生这些类别中实质上新的机制类型或信息。然后我们综合显著主题与分类，发展机制的概念类型学。在总结缺乏术语或概念一致性的庞大而分散文献时，我们使用“类型学”一词描述一种组织工具，通过识别关键变异维度帮助把机制置于彼此关系及整体领域中（Bailey, 1994; Collier et al., 2011）。

#h2([3　绘制全景])

我们识别出文献中提出的弥合公共卫生及相关领域科学—政治差距的五类宽泛机制：（1）证据共同生产；（2）证据的公众协商；（3）知识动员#footnote[在本章中，我们认为“知识动员”一词与另一个常用于讨论此类机制的术语——“知识转化与交流”——可互换。]；（4）专家咨询机构与角色；以及（5）政策实验与评估（表 1）。#footnote[本章聚焦已操作化并实施以应对科学—政治差距的具体机制。在一种相关进路中，de Leeuw 等人（2008）识别了七类处理研究、政策与实践整合的理论，他们称之为制度再设计、模糊边界、功利证据、通道、替代证据、叙事与共鸣。本章讨论的机制类别都可视为制度再设计的尝试（即设计弥合科学—政治差距的制度安排与互动渠道），尽管机制本身分别针对其他六类理论所代表的结构与沟通关切。]选择这些类别是因为我们识别出文献中类别内目标相当一致。同时，这些类别常常重叠，机制在文献中有时被不同分类与定义。例如，我们归入“知识动员”的整合知识转化机制有时被讨论为“证据共同生产”的一种形式。类似地，公民陪审团以及参与式健康影响评估（HIA）与健康技术评估（HTA）可能属于本章讨论的共同生产或协商机制类别（或两者），取决于过程的目的与设计。因此，尽管为分析清晰我们将其放入离散类别，实践中这些机制可被视为沿一个连续谱存在。本节描述每类机制的目标、凸显例子，并描述与其使用相关的挑战与设计考量。

#tab("1", [文献中确定的弥合公共卫生政策制定中科学与政治之间差距的机制], breakable: true)[
  #datatable(
    ([类别], [目的], [影响理论], [例子], [关键设计考量与权衡]),
    (
      ([*（1）证据共同生产*], [通过与被影响人群和／或知识使用者共同创造知识，应对证据生产的社会嵌入性质], [把科学专长与服务使用者及受影响人群的通俗知识（某些情况下还有政策制定者与从业者的实践知识）结合，将产生对决策而言在语境上更稳健、更相关且公众更可接受的知识], [• 基于社区的参与式研究 \ • 参与式健康影响评估 \ • 参与式健康技术评估 \ • 基于证据的行动主义], [参与者的时间线、目标与认识论观点可能冲突。关于谁参与、在何阶段、拥有何种决策权的决定可能有争议。科学严谨性 vs 社区相关性与正当性之间可能出现权衡。]),
      ([*（2）证据的公众协商*], [把公众知识、价值与辩论整合进证据解释和决策过程], [在研究者、政策制定者和／或公众成员之间举行知情且有主持的对话，将提高决策中纳入多样价值与考量的可能性，从而增强民主正当性], [• 公民陪审团 \ • 参与式预算 \ • 共识会议 \ • 协商式民调 \ • 利益相关者对话与圆桌会议], [规模、代表性与协商质量之间存在权衡。关于过程设计的先验决定（如问题与证据选择）影响结果。参与者缺乏权威或决策者缺乏问责可能导致愤世嫉俗与疏离。]),
      ([*（3）知识动员*], [确保适当的政策制定者以有效格式及时获取相关且稳健的科学证据], [增强科学发现的可及性与相关性，以及政策制定者解释它们的能力，将增加稳健科学证据在政策制定中的使用], [• 知识平台 \ • 知识经纪人与中介 \ • 整合知识转化 \ • 知识转化网络], [科学过程的性质与时间线相比知识使用者的期望与时间框架可能出现不匹配。早期且持续的协作可增强相关性与吸收，中介平台可提供资源与公信力。研究者必须理解政策过程的复杂性。]),
      ([*（4）专家咨询机构与角色*], [提高可供决策参考的科学证据的技术质量、可靠性与相关性], [建立由科学专家组成的正式实体或角色，监督或就政府决策中证据使用提供建议，将增强政策决定的科学基础与技术正当性], [• 科学咨询委员会／专家组 \ • 科学监督与咨询角色 \ • 为政策用途系统审查或综合证据的组织 \ • 国际证据机构], [有效设计要素包括质量（健全性）、相关性（适用性）与正当性（公平、包容、公正），但可能出现权衡。有助于正当性的透明度可能与可增强质量的隐私冲突。可增强相关性的政策制定者参与可能与可增加正当性的独立性冲突。]),
      ([*（5）政策实验与评估*], [确定政策干预在实施时及实施后的应用有效性与情境特定可行性], [在实验条件或长时间内对有限推广的新政策或项目进行评估，将产生有效性的情境证据，为关于是否（以及如何）更广泛实施该政策或项目的决定提供信息], [• 政策实验 \ • 试点评估 \ • 长期影响评估 \ • 设计实验 \ • 政策创新实验室], [与政府的整合或独立程度涉及影响政策与挑战现状之间的权衡。高度实验控制可能削弱可推广性。专家主导的技术官僚实验可能比涉及更广泛社会行动者的实验政策影响力更小。]),
    ),
    widths: (0.95fr, 1.3fr, 1.55fr, 1.15fr, 1.55fr),
    size: 7.3pt,
  )
]

#h3([3.1　证据共同生产])

对政策制定中过度尊崇技术与专家知识的关切，已促使人们努力通过增加从业者、患者和／或受影响社区参与研究优先事项协商与证据生成，来考虑科学技术的社会嵌入性（Corburn, 2007; Rabeharisoa et al., 2014; Williams et al., 2020）。#footnote[“共同生产”一词有时也指研究者与知识最终使用者（如政策制定者）在研究过程不同阶段协作的过程。这常称为整合知识转化（iKT），下文更详细讨论（见“知识动员”）。]共同生产性研究可能既由使证据生产民主化本身作为目的的规范目标驱动，也由通过整合基于经验的专长改善研究质量、相关性、影响与感知正当性的实际目标驱动（Corburn, 2007; Oliver et al., 2019; Williams et al., 2020）。

虽然它与更广泛的协作或参与式研究进路有相似之处，共同生产传统上关注把一些框定与生产证据的权力从研究者与专家重新分配给受影响社区与服务使用者（Corburn, 2007; Williams et al., 2020）。例如，基于社区的参与式研究（CBPR）涉及社区成员与组织有结构地参与研究，承认他们本身就是专家，往往包括能力建设要素（Jull et al., 2017; Viswanathan et al., 2004）。CBPR 中的社区参与者被视为平等伙伴而非研究对象，共享决策权与项目所有权，理想情况下参与研究过程所有阶段，包括识别研究优先事项与解释发现（Cashman et al., 2008; Jull et al., 2017; Richardson, 2014; Viswanathan et al., 2004）。在类似进路中，参与基于证据行动主义的患者组织“把有资质认定的知识与‘经验知识’连接起来”，以重塑对关切领域的主导理解并提升其政治突出性（Rabeharisoa et al., 2014, p. 115）。

类似原则已被整合进参与式 HIA 与 HTA 等过程，它们在健康相关决定中把基于经验的知识与技术专长并列考虑。HIA 常把有效性/效率的定量评估与居民的本地知识结合，以产生关于政策替代方案潜在健康影响与底层价值更具代表性的图景，鼓励更透明、可问责、公平且响应的政策制定，并增加社区对政策决定的影响（Bhatia & Corburn, 2011; Den Broeder et al., 2017; Haigh et al., 2012; Harris-Roxas et al., 2012; Wright et al., 2005）。受影响社区成员可参与制定所审查的目标、问题、测量与政策替代方案，也可识别技术专家随后着力解决的知识空白（Bhatia & Corburn, 2011）。患者体验与公众观点也可被纳入 HTA，与技术及成本有效性评估结合，把更全面的知识与价值纳入关于这些技术使用的决定（Abelson et al., 2007; Gagnon et al., 2011）。这可能涉及参与“HTA 发现的优先排序、范围界定、证据评估与传播”（Gagnon et al., 2011, p. 35），从而可能横跨本章讨论的共同生产、协商与知识动员机制类别。

与共同生产机制的选择和设计相关的若干考量与权衡。由于共同生产涉及专家与受影响群体的长期接触，它耗时耗资源，引发复杂的研究伦理考量，给研究者与参与者带来潜在成本，并需要主持、关系建立与斡旋技能（Cashman et al., 2008; Nyström et al., 2018; Oliver et al., 2019; E. Smith et al., 2008）。传统知识生产者及其伙伴的时间线、目标与认识论观点并不总是对齐；例如，有效接触社区所需时间与共同生产知识影响时间敏感政策过程的愿望之间可能出现权衡（Cashman et al., 2008; Nyström et al., 2018; Wright et al., 2005）。还需要仔细关注设计，以确保共同生产过程实现技术专家与经验专家共同创造知识的目标，包括关于谁参与、为何目的、在何阶段、拥有何种决策权的决定（E. Smith et al., 2008; Wright et al., 2005）。例如，让社区伙伴参与研究设计与优先事项的决定有助于在研究过程之初增加公平与相关性（E. Smith et al., 2008; Williams et al., 2020）。同时，关于谁被纳入“受影响社区”或“服务使用者”的考量可能有争议，并将影响通过这些机制生产知识的代表性与可靠性（Den Broeder et al., 2017; Oliver et al., 2019; E. Smith et al., 2008; Wright et al., 2005）。

#h3([3.2　证据的公众协商])

协商进路涉及结构化的论坛，旨在把多样知识与价值整合进证据评估，增加决策者对及时、相关且情境化证据解释的获取，并增强决定的公众正当性（Boyko et al., 2012; Degeling et al., 2015; Fung, 2003; Lavis et al., 2014）。虽然存在各种目的与设计不同的协商进路（Fung, 2003），这些机制共享协商民主悠久传统的根源，其中把公众利益相关者纳入对话式决策空间被视为对民主正当性很重要，而且本身就是一种民主理想（如 Cohen, 1997; Fafard, 2009）。

协商机制通常让参与者了解适当的证据基础与可能干预，并使他们能够“从多种视角探索价值负载问题，然后处理潜在解决方案的权衡”（Boyko et al., 2012, p. 1943）。在协商式民调中，招募数百名公众的随机样本参加协商对话，通常持续数天（Abelson et al., 2003; Fishkin et al., 2000; Maxwell et al., 2002）。参与者获得关于手头议题的背景信息，与其他参与者参加有主持的讨论，并听取代表多样视角的专家小组（Fishkin et al., 2000; Johnson, 2009）。在协商前后对参与者观点进行民调，目标是在教育和协商后测量意见变化——并最终“让[政策制定者]体验更知情的公众舆论会是什么样”（Fishkin et al., 2000, p. 664; Johnson, 2009）。

在略有不同的进路中，公民陪审团旨在通过召集一小群普通公众（常随机选取）、就政策议题教育他们、提供结构化协商时间并让他们形成决定或建议，确保公众关切与价值指导证据的解释与使用（Degeling et al., 2017; G. Smith & Wales, 2000; Street et al., 2014）。程序由受过训练的主持人主持，参与者通常听取代表一系列专长领域与相关利益的证人（G. Smith & Wales, 2000）。决定往往通过共识达成，某些情况下决策者可能被要求回应或采纳陪审团建议（Ritter et al., 2018; G. Smith & Wales, 2000; Street et al., 2014）。

协商决策也可用于应对面临边缘化处境人群的公平问题。参与式预算过程涉及一系列协商会议，辖区居民与政府代表及其他组织平等参与，制定并就公共资金分配提议投票（Hagelskamp et al., 2018; Johnson, 2009; Wampler, 2007）。由于这一过程通常使投票公众能够发起列入选票的支出提议，它可以“提高对常规政治下可能被遗忘或不可见的社区需求的认识”（Hagelskamp et al., 2018, p. 769），而且虽然不是万灵药，此类过程可能具有“挑战社会与政治排斥同时促进社会正义的中等能力”（Wampler, 2007, p. 45）。设计良好的过程还可鼓励更积极的公民身份以及增加的决策透明度、问责与正当性（Wampler, 2007）。

其他协商机制，如利益相关者对话与圆桌会议，把被识别为政策议题不同方面关键利益相关者的群体代表召集起来举行结构化会议；这些会议提供了传统决策过程中可能不会出现的参与机会（Cuppen, 2012; Johnson, 2009）。目标不一定是达成共识，而是通过协商与综合利益相关者不同的专长、价值与视角，促进对议题性质与潜在政策回应的学习（Cuppen, 2012）。

尽管这些机制在扩大证据协商与解释参与方面有前景，但仍存在若干设计考量与权衡。第一，如同共同生产，关于从中抽取参与者的受影响人群或利益相关者群体可能产生复杂问题（Cuppen, 2012; G. Smith & Wales, 2000）。在参与式预算等开放过程中，公民可能面临物质、信任、利益或其他参与障碍（Ganuza & Francés, 2012; Hagelskamp et al., 2018）。在公民陪审团等过程中，召集小组可提高协商质量，但也可能妨碍招募在地理、人口与政治上具有代表性的样本（Abelson et al., 2003; Boyko et al., 2012; G. Smith & Wales, 2000; Street et al., 2014）。第二，虽然参与者平等是协商对话的关键原则，隐性信念或假设可能导致某些声音被贬低或排除（Milewa, 2006）。第三，程序之前的决定——如公民陪审团中问题的表述以及证人与证据的选择——关键影响协商过程的结果（Abelson et al., 2003; G. Smith & Wales, 2000）。第四，当不赋予公众参与者决策权时，协商模型可能被视为象征性、不可问责或意在使先定决定正当化，并可能导致愤世嫉俗与疏离（Abelson et al., 2003; Fung, 2015; Safaei, 2015）。最后，协商过程实施可能耗资不菲（Boyko et al., 2012）。

#h3([3.3　知识动员（KM）])

研究文献中讨论的增强科学证据用于公共卫生决定的最常见策略之一，是使现有知识对政策制定者更可及、更相关。这一进路通常聚焦研究共同体如何通过处理政策相关问题并更有效地把研究知识转移给决策者，来增加经验证据（尤其是系统综述与其他证据综合等来源）的政策影响（如 Catallo et al., 2014; Grimshaw et al., 2012; Mitton et al., 2007）。

知识动员机制通常促进为相关受众裁剪证据，并增加知识创造者与使用者之间的互动。例如，知识经纪努力旨在确保现有研究证据被有效打包（通过简报、摘要、报告等）并积极分享（通过对话、工作坊、情况通报等），以增加政策制定者对它的需求与使用（Catallo et al., 2014; Ward et al., 2009）。知识平台运用证据简报与政策对话等工具支持以证据为参考的政策过程，往往涉及研究者与一系列知识使用者的伙伴关系（El-Jardali et al., 2014; Partridge et al., 2020）。一些平台，如 Cochrane 与 Campbell 协作组织，致力于增加对高质量可靠证据综合的获取。

随着对政策过程复杂性以及更积极参与决策者之需要的认识增加，聚焦整合知识转化（iKT）的方法出现了。这一策略类似共同生产，涉及研究者与知识使用者（往往政策制定者）在研究及传播全过程中的协作（Jull et al., 2017; Kothari & Wathen, 2013; Lawrence et al., 2019; Nguyen et al., 2020）。与共同生产模型一样，iKT 基于这样一种认识：研究者与知识使用者在产生产出相关且有根据的政策研究方面拥有互补专长（Jull et al., 2017）。然而，iKT 过程通常由增加研究相关性与利用的目标驱动，通常较少关注社会嵌入性或权力动态问题（Jull et al., 2017; Lawrence et al., 2019; Nguyen et al., 2020; Williams et al., 2020）。

与共同生产和协商机制一样，所有 KM 策略都需要大量时间与资源投入，以建立支撑其成功的关系与信任（Lawrence et al., 2019; Mitton et al., 2007; Nguyen et al., 2020; Oliver et al., 2019）。由于成功的 KM 需要研究者有时间、资源、技能与公信力，专门从事这项工作之中介组织、平台或结构的存在可能促进成功努力（Edwards et al., 2019; Grimshaw et al., 2012）。KM 过程的有效性可能因科学过程的性质与时间线相比知识使用者期望与时间框架之间的不匹配而受损，但早期、分阶段且持续的协作可增加相互理解、增强研究问题的相关性，并最终改善研究吸收（Edwards et al., 2019; Kothari & Wathen, 2013; Lawrence et al., 2019; Mitton et al., 2007; Ward et al., 2009）。有效的公共卫生政策 KM 还需要希望改善证据吸收者对政策过程复杂性的稳健理解（Fafard & Hoffman, 2020; Mitton et al., 2007; Oliver & Cairney, 2019）。

#h3([3.4　专家咨询机构与角色])

另一组机制旨在通过建立正式实体或角色，其授权是以高质量、相关且正当的科学证据为政策决定提供信息，向政策制定者提供及时且适当的科学专长（Hoffman et al., 2018; Parkhurst, 2017）。例如，科学咨询委员会通常设立来“用最佳可得研究证据为政策决定提供信息，使积极影响最大化、消极（往往非预期）后果最小化”（Hoffman et al., 2018, p. 2）。专家咨询机构可以是：特设或常设的；法定授权或自愿委托的；设计来应对广泛科学政策或更有限议题的；针对设立机构内部或外部受众的；嵌入政府内或保持一定距离的（Groux et al., 2018; OECD, 2015）。如本书第 9 章（Hawkins & Oliver, 2022）所讨论，议会委员会是另一种机制，通过它可以综合一系列证据（包括专家证词），以支持政策行动的审查与发展（Earwicker, 2012）。

在某些情况下，个体官员行使类似授权。科学监督／咨询角色（如首席科学顾问）被定位为“政府与科学界之间的经纪人与专家领航员”，旨在确保政策制定者以适当方式解释与使用技术证据（OECD, 2015, p. 15; Parkhurst, 2017）。在某些情况下，一个官员身兼多职，科学监督或咨询只是其中之一，正如若干威斯敏斯特国家的首席卫生医官与美国卫生总监（Fafard et al., 2018; MacAulay et al., 2021; Sheard & Donaldson, 2006; Stobbe, 2014）。

许多当代科学问题的跨国性质也促使国际咨询或证据机构的建立。例如，世界卫生组织（WHO）定期召集专家咨询小组与委员会，在特定领域提供技术指导（Gopinathan et al., 2018; WHO, 2021）。另一种旨在把政府获取专长的途径制度化的机制，涉及有授权审查和／或综合证据为政策提供信息的正式组织（Parkhurst, 2017）。例如，英国国家卫生与临床优选研究所（NICE）把对医疗保健干预有效性与效率的严谨技术分析与对社会及伦理价值的考虑结合起来，为国家卫生服务体系与其他卫生决策者提供信息（NICE, 2019; Parkhurst, 2017; Rawlins, 2015）。虽然上述机制旨在让公共卫生政策决定更好地建立在技术证据与专长之上，这些决定仍继续需要调和不同价值、利益与目标——也就是说，它们在本质上仍是政治性的（Gelijns et al., 2005; Lee, 2020）。

科学咨询机构的有效性可被视为其建议的质量（科学健全性）、相关性（对手头问题的适用性）与正当性（程序公平、包容性与公正性）的函数（Hoffman et al., 2018）。这些机构的设计方式可影响对质量、相关性与正当性的感知。例如，对正当性的感知可能受咨询机构组成与过程的透明度、专家多样性的代表性，以及专家相对于召集机构、使用其建议者及其专家成员所属实体的独立程度影响（Behdinan et al., 2018; Gopinathan et al., 2018; Groux et al., 2018; Rowe et al., 2013）。同时存在设计权衡（Gopinathan et al., 2018）。例如，虽然透明程序对增强正当性至关重要，闭门讨论可能对高质量协商很重要（Gopinathan et al., 2018）。此外，虽然咨询机构内的代表性对减少偏倚与增加相关性很重要，但在专业化的技术领域、短时间线内，或当严格的利益冲突排除缩小潜在专家池时，实现这一点可能颇具挑战（Behdinan et al., 2018; Gopinathan et al., 2018）。而且，虽然把政策制定者与其他最终使用者纳入程序可增加相关性，这样做也可能令所产生建议的质量与正当性受到怀疑（Andresen et al., 2018; Gopinathan et al., 2018）。

#h3([3.5　政策实验与评估])

一旦政策制定者考虑了政策过程的不同输入并提出前路，政策实验与评估可以产生关于政策在语境中如何表现的额外知识（Campbell, 1998; McFadgen & Huitema, 2018; Pearce & Raman, 2014; Sanderson, 2002, 2009）。这类机制力求通过帮助政策制定者通过“在交付经验中”获得的务实知识评估其拟议政策，来应对先验证据在确定实践会发生什么方面的不足（Sanderson, 2009, p. 711）。

政策试点与政策实验通常旨在评估政策或项目的有限推广，往往使用随机对照试验或准实验方法，基于此类方法的强内部效度将产生可能说服政策制定者的高质量证据这一假设（Ettelt et al., 2015a, 2015b）。政策实验可采取不同形式，包括由科学专家领导、独立进行并向政策制定者呈交结果的“技术官僚”实验；由 governmental 与非政府行动者协作开发、在评估解决方案时整合“多种知识体系”与“多种价值视角”的“边界”实验；以及由政策制定者与传统利益方协商领导、就手头问题的底层框架达成一致的“倡导”实验（McFadgen & Huitema, 2018, pp. 166–167）。

虽然实验或准实验方法在政策效应存在相当不确定性时可能最合适，观察性政策评估也有助于产生政策影响证据，尤其在不确定性较少的情况下、在不适合通过实验回答的问题上，以及在较长实施过程中追踪政策结果（Petticrew, 2013; Sanderson, 2002, 2009）。政策创新实验室使用一系列方法论，包括实验方法、高级数据分析、和／或以用户为中心的设计技术（往往包括民族志或参与式进路），以培育生成、测试与评估复杂政策和服务提供问题解决方案的新进路（McGann et al., 2018; Olejniczak et al., 2020）。

与其他类别机制一样，政策实验、试点与评估的时间视野可能与政策制定的时间视野不一致，尤其当它们旨在评估政策如何应对复杂问题时（Pearce & Raman, 2014; Sanderson, 2002）。政策实验室、评估或实验与政府的整合或独立程度也可能涉及政策制定影响力与挑战现状能力之间的权衡（McGann et al., 2018）。依赖实验方法的机制也面临特定挑战。虽然政策实验能以一定可信度确定政策在特定社会语境中的有效性，其结论通常局限于狭窄的可测量产出选择，高度实验控制可能削弱发现的可推广性（Jensen, 2020; Sanderson, 2002）。一些实验设计也可能比其他设计对政策制定更有影响。例如，一项分析表明，专家主导的技术官僚实验被政策制定者认为相比边界与倡导实验具有较低的公信力、突出性与正当性，表明“当广泛行动者贡献情境性实践知识时，这种基于地方的知识比仅科学上可辩护的知识更能提高公信力”（McFadgen & Huitema, 2018, p. 176）。

#h2([4　走向一种类型学])

我们对已提出弥合科学—政治差距机制的分析识别出若干关键变异维度（表 2），它们代表一组用于思考不同机制选择与设计的考量（图 1）。虽然其中一些维度区分类别（如共同生产与专家咨询机构通常应对不同类型偏倚），其他维度在同一类别内的机制之间变化（如不同类型的协商机制可能涉及不同行动者或权威所在）。

#h3([4.1　所处理的偏倚类型])

如上所述，Parkhurst（2017）识别出与以证据为参考政策制定相关的两个偏倚来源：“议题偏倚”与“技术偏倚”。此处讨论的机制类别通常更强地朝向处理其中一种偏倚。例如，专家咨询机构设立来通过制度化科学专长减少政策制定中的技术偏倚，而许多协商机制旨在通过促进对价值负载议题证据的公众辩论减少议题偏倚。因为处理一种偏倚的机制可能在另一种偏倚的考量上不足（如专家咨询机构被批评过于技术官僚化，或共同生产证据被认为科学上不够充分），不同类别的机制可以组合以强化以证据为参考的政策过程。例如，NICE 的授权涉及通过严谨系统审查证据减少卫生决策中的技术偏倚；然而该组织的公民委员会、就指南征求多元利益相关者评论以及其他参与式努力，是减少议题偏倚的策略例子（Parkhurst, 2017; Rawlins, 2015）。

#h3([4.2　证据—政策过程的阶段])

虽然政策制定复杂且不能被整齐划分为依次相继的步骤，本章审查的每种机制都可被认为对广义构想的、以证据为参考的政策制定过程不同阶段作出贡献。例如，CBPR 等共同生产机制可通过汇集传统上不属于政策对话的本地生成证据，帮助界定或重新界定问题。公民陪审团等协商机制常设计来通过知情参与者之间有主持的对话评估关于政策议题的证据。传统 KM 机制聚焦把现有证据输入正式决策过程，而 iKT 也可能横跨问题界定与证据生成。专家咨询机构通常评估证据并拥有把证据输入决策过程的渠道。最后，政策实验与评估机制通常聚焦评估政策产出以产生为未来决策提供信息的证据（尽管政策创新实验室有时更广泛地贡献于证据—政策过程）。

#h3([4.3　相关政策关切])

在类别内部与之间，不同机制也可能适合应对不同政策关切。例如，公民陪审团被识别为有助于协商涉及困难价值判断的政策问题，这些问题可能受益于专家知识与经验知识的整合（Degeling et al., 2017）。科学咨询委员会可能最适合高度技术性问题——尽管开放协商、透明、问责与可争议性原则仍应适用（Andresen et al., 2018; OECD, 2015; Parkhurst, 2017）。像 CBPR（拓宽问题界定与证据生成的权威所在）与参与式预算（扩大资源分配问题上的决策与发言权）这样的共同生产机制，在关切是增加政策制定中的公平与社会正义时可能最合适。最后，当政策关切涉及政策结果的高度不确定性时，实验性政策试点可能是最合适的机制。

#h3([4.4　涉及的行动者与机构])

在机制内部与之间，涉及的机构与行动者存在相当大差异。专家机构（如科学咨询委员会）通常由有目的挑选的、对特定主题具有专门深入技术知识的专业人员组成。传统 KM 进路往往依赖自选的研究者或研究平台，试图把其知识转移给相关决策者，尽管知识使用者也可能是知识平台与 iKT 过程的直接且正式参与者。如上所述，政策实验也可由不同行动者组合领导，包括科学专家、政府实体与有受影响利益的群体（McFadgen & Huitema, 2018）。在涉及公众参与的机制中，一个关键区分是参与“公众”的类型。Degeling 及合著者（2015, p. 117）识别出三类：（1）公民或普通公众，被构想为“教育对象，然后可能作为决策者”；（2）受影响消费者，被视为手头议题的“真正专家”；以及（3）党派公众，代表利益集团与受影响组织。例如，利益相关者圆桌会议通常召集有目的挑选的党派公众成员，而协商式民调通常涉及随机挑选的普通公众成员。

#h3([4.5　权威所在])

机制在不同行动者被分配的权威或决策权水平上也不同。一个考量涉及不同各方的输入在多大程度上被视为有约束力或咨询性。例如，专家咨询机构的建议带有权威，但正如其名所示通常不具约束力，而公民陪审团的发现偶尔被设计为对决策者有约束力或要求正式回应。对于涉及证据创造与协商的机制，另一个考量涉及过程不同阶段的控制程度，如界定政策问题与决定如何框定结果。如上所述，机制设计中处理权威考量的方式对所产生的正当性感知、质量与相关性具有含义，并引发其间权衡。例如，在共同生产过程中，平衡科学严谨性（意味着研究者一定程度的控制）与相关性和正当性（意味着受影响社区成员一定程度的控制）时可能出现权衡。

#h3([4.6　与政府行动者及机构的关系])

最后，在机制类别内部与之间，其与政府实体的关系也存在变异。例如，在地方层面，CBPR 倡议可通过研究机构或公民社会独立出现，或可与规划者及政策制定者合作开展。公民陪审团同样可作为独立研究练习或与决策者合作进行；如果独立于政府行动者设计，它们可能需要像知识经纪人这样的中介来影响政策过程（Degeling et al., 2017）。政策实验可独立于政府行动者、与其合作或应其要求出现，并可能以不同程度政府资助与监督为特征（McFadgen & Huitema, 2018; McGann et al., 2018）。专家咨询委员会可整合进政府结构或保持一定距离（Groux et al., 2018; OECD, 2015）。

#tab("2", [弥合公共卫生政策制定中科学与政治之间差距的机制拟议类型学], breakable: true)[
  #datatable(
    ([维度], [选项]),
    (
      ([*机制选择*], []),
      ([所处理的偏倚类型#super[a]], [技术偏倚 \ 议题偏倚]),
      ([证据—政策过程的阶段#super[b]], [界定政策问题与优先事项 \ 生成证据 \ 评估证据 \ 将证据输入正式决策过程 \ 评估政策产出]),
      ([相关政策关切], [关于结果的不确定性 \ 公平／社会正义关切 \ 有争议的基于价值的议题 \ “混合”技术与价值议题#super[c] \ 高度技术性议题]),
      ([*机制设计*], []),
      ([涉及的行动者与机构], [研究者 \ 技术专家 \ 从业者 \ 政策／决策者 \ 普通公众#super[d] \ 受影响公众#super[d] \ 党派公众#super[d]]),
      ([权威所在], [传统知识创造者（专家／研究者） \ 传统知识使用者（政策／决策者） \ 参与的公众 \ 共享]),
      ([与政府行动者的关系], [独立 \ 中介 \ 伙伴关系 \ 整合]),
    ),
    widths: (1.6fr, 3.1fr),
    size: 8.2pt,
  )
  #v(0.2em)
  #block(width: 94%)[
    #set par(first-line-indent: 0pt, leading: 0.72em)
    #set text(size: 7.9pt)
    #super[a] 参见 Parkhurst（2017）。#h(0.6em)#super[b] 大致改编自 de Leeuw 与 Peters（2014）。#h(0.6em)#super[c] 参见 Degeling 等（2015, 2017）。#h(0.6em)#super[d] 参见 Degeling 等（2015）。
  ]
]

#fig("1", [与机制选择和设计相关的类型学维度示例#footnote[本图仅示例表 2 类型学可帮助促进的不同决策过程。它并非与应对每一关切相关的所有可能机制、目标或合适选项的全面清单。]])[
  #canvas({
    import draw: *
    let rbox(x, y, w, h, fill: none, stroke: none) = draw.line(..((x, y), (x + w, y), (x + w, y + h), (x, y + h)), close: true, fill: fill, stroke: stroke)
    let c-blue = rgb("#2b5f8a")
    let c-green = rgb("#2e7d4f")
    let c-red = rgb("#a33b3b")
    let band(y, title, note, col) = {
      rbox(-5.6, y - 0.21, 11.2, 0.42, fill: col.lighten(55%), stroke: none)
      draw.content((-5.5, y), text(size: 7.4pt, weight: "bold", fill: col)[#title], anchor: "west")
      draw.content((5.5, y), text(size: 7.2pt, weight: "bold", fill: col)[#note], anchor: "east")
    }
    let row(y, concern, mech, goal1, opt1, goal2, opt2, col) = {
      // 第一列：关键关切
      rbox(-5.55, y - 0.51, 2.0, 1.02, fill: col.lighten(18%), stroke: none)
      draw.content((-4.55, y), block(width: 1.82cm)[
        #set par(first-line-indent: 0pt, leading: 0.58em, justify: false)
        #set text(size: 7.0pt, fill: white, weight: "bold")
        #align(center)[#concern]
      ], anchor: "center")
      draw.line(..((-3.5, y), (-3.05, y)), stroke: 1.1pt + col, mark: (end: "stealth"))
      // 第二列：可能机制
      rbox(-3.05, y - 0.51, 2.1, 1.02, fill: col.lighten(30%), stroke: none)
      draw.content((-2.0, y), block(width: 1.92cm)[
        #set par(first-line-indent: 0pt, leading: 0.58em, justify: false)
        #set text(size: 7.0pt, fill: white, weight: "bold")
        #align(center)[#mech]
      ], anchor: "center")
      draw.line(..((-0.9, y), (-0.5, y)), stroke: 1.1pt + col, mark: (end: "stealth"))
      // 第三列：具体目标
      draw.content((1.0, y), block(width: 2.7cm)[
        #set par(first-line-indent: 0pt, leading: 0.58em, justify: false)
        #set text(size: 6.6pt, fill: col.darken(20%))
        #goal1 \ #goal2
      ], anchor: "center")
      // 第四列：合适选项
      draw.content((4.0, y), block(width: 2.85cm)[
        #set par(first-line-indent: 0pt, leading: 0.58em, justify: false)
        #set text(size: 6.6pt, fill: luma(40))
        #opt1 \ #opt2
      ], anchor: "center")
    }
    // 表头
    draw.content((-4.55, 3.55), text(size: 7.4pt, weight: "bold")[关键关切], anchor: "center")
    draw.content((-2.0, 3.55), text(size: 7.4pt, weight: "bold")[可能机制], anchor: "center")
    draw.content((1.0, 3.55), text(size: 7.4pt, weight: "bold")[具体目标], anchor: "center")
    draw.content((4.0, 3.55), text(size: 7.4pt, weight: "bold")[合适选项], anchor: "center")
    // 第一组：偏倚类型
    band(3.05, [所处理的偏倚类型], [考虑让这些行动者参与], c-blue)
    row(2.30, [议题偏倚], [证据的公众协商], [衡量受证据与辩论影响的公众意见], [普通公众；研究者], [增加资源分配中的公平与发言权], [受影响公众；政策制定者], c-blue)
    row(1.24, [技术偏倚], [专家咨询机构与角色], [优先考虑建议的独立性与技术质量], [技术专家], [平衡建议的技术质量与相关性及透明度], [技术专家；受影响公众], c-blue)
    // 第二组：阶段
    band(0.48, [证据—政策过程的阶段], [考虑与政府行动者建立这种关系], c-green)
    row(-0.26, [评估政策产出], [政策实验与评估], [最大化政策影响], [伙伴关系], [挑战现状], [独立], c-green)
    row(-1.32, [将证据输入正式决策过程], [知识动员], [确保持有证据可供政策制定者获取和使用], [中介], [增强证据基础与政策制定者关切的相关性], [伙伴关系], c-green)
    // 第三组：政策关切
    band(-2.06, [相关政策关切], [考虑指定这些行动者作为权威所在], c-red)
    row(-2.80, [公平／社会正义], [证据共同生产], [重新分配框定与生产证据的权力], [参与公众], [整合社区专长、科学严谨性与政策影响], [参与公众；传统知识使用者；传统知识创造者], c-red)
    row(-3.86, [有争议的基于价值的议题], [证据的公众协商], [利用受证据与协商启发的公众意见指导政策决定], [传统知识使用者], [增加公众对政策决定的影响并确保对参与过程的问责], [参与公众], c-red)
  })
]
如本章前面所讨论，机制类别通常更强地朝向处理一种或另一种偏倚，不同类型的偏倚要求不同的机制组合。把处理不同偏倚的机制组合起来，可以强化以证据为参考的政策过程。

#h2([5　讨论])

公共卫生及相关领域的研究文献充满对致力于弥合科学—政治差距的具体机制的引用，但缺乏讨论它们的共同语言或框架。本章在概念上组织了关于“使专长民主化”与“专长民主”机制的文献（Liberatore & Funtowicz, 2003, p. 146），并识别了其目标、取向与设计的关键变异维度。其目的是为领域如何思考和书写这些机制引入更多稳健性与一致性，并为使用这些机制者如何把其设计朝向特定目标提供更大清晰性。

在实践层面，本章凸显没有单一机制或机制类别足以应对以证据为参考政策制定中的科学—政治差距。每种机制在实现不同目标以及面对过程中不同行动者时都有潜在优势与劣势（如 Oliver et al., 2019）。此外，情境因素影响特定机制在不同行政传统、政治文化与研究系统能力地方的可行性与适当性（如 Cavazza & Jommi, 2012; Huxley et al., 2016）。因此，使用这些机制者必须清楚他们试图实现的目标，注意他们所工作的特定环境，并对诸如谁参与、拥有什么权威、以及这如何影响过程与产出的正当性、质量与相关性等问题有意图。

虽然本章聚焦根据目标与特征对机制分类，考虑政策制定中证据生产与利用良好治理的总体组成部分也很关键（Hawkins & Parkhurst, 2016; Parkhurst, 2017）。这些要素包括确保政策决定中使用的证据高质量、严谨且适合手头问题；证据选择透明、涉及公众协商且开放于争议；以及公众或其代表参与管理咨询系统并作出最终以证据为参考的决定（Parkhurst, 2017, pp. 161–162）。

最后，本章之所以存在，是因为过去几十年对弥合公共卫生政策制定中科学—政治差距机制的思考与研究大量涌现。然而在撰写之时，COVID-19 大流行背景下发生的许多辩论，反映了世界各地政府回应中用于平衡技术考量与相互竞争的价值、利益与目标的现有机制持续存在的弱点与不满。事实上，科学与政治之间所谓的斗争一直是疫情话语的定义性特征之一。随着关注政策、研究与治理者开始以改革眼光审视疫情应对，本章讨论的机制清单应作为路线图，用于调和技术与政治考量，走向应对未来危机更稳健、更有韧性的进路。

#h2([参考文献])

#set text(size: 9.3pt)
#ref-entry[Abelson, J., Forest, P.-G., Eyles, J., Smith, P., Martin, E., & Gauvin, F.-P. (2003). Deliberations about deliberative methods: Issues in the design and evaluation of public participation processes. *Social Science & Medicine, 57*(2), 239–251. https://doi.org/10.1016/S0277-9536(02)00343-X]
#ref-entry[Abelson, J., Giacomini, M., Lehoux, P., & Gauvin, F.-P. (2007). Bringing ‘the public’ into health technology assessment and coverage policy decisions: From principles to practice. *Health Policy, 82*(1), 37–50. https://doi.org/10.1016/j.healthpol.2006.07.009]
#ref-entry[Anderson, L. M., Brownson, R. C., Fullilove, M. T., Teutsch, S. M., Novick, L. F., Fielding, J., & Land, G. H. (2005). Evidence-based public health policy and practice: Promises and limits. *American Journal of Preventive Medicine, 28*(5), 226–230. https://doi.org/10.1016/j.amepre.2005.02.014]
#ref-entry[Andresen, S., Baral, P., Hoffman, S. J., & Fafard, P. (2018). What can be learned from experience with scientific advisory committees in the field of international environmental politics? *Global Challenges, 2*(9), 1800055. https://doi.org/10.1002/gch2.201800055]
#ref-entry[Bailey, K. D. (1994). *Typologies and taxonomies: An introduction to classification techniques*. Sage.]
#ref-entry[Behdinan, A., Gunn, E., Baral, P., Sritharan, L., Fafard, P., & Hoffman, S. J. (2018). An overview of systematic reviews to inform the institutional design of scientific advisory committees. *Global Challenges, 2*(9), 1800019. https://doi.org/10.1002/gch2.201800019]
#ref-entry[Bhatia, R., & Corburn, J. (2011). Lessons from San Francisco: Health impact assessments have advanced political conditions for improving population health. *Health Affairs, 30*(12), 2410–2418. https://doi.org/10.1377/hlthaff.2010.1303]
#ref-entry[Bonell, C., Meiksin, R., Mays, N., Petticrew, M., & McKee, M. (2018). Defending evidence-informed policy making from ideological attack. *BMJ, 362*, k3827. https://doi.org/10.1136/bmj.k3827]
#ref-entry[Boyko, J. A., Lavis, J. N., Abelson, J., Dobbins, M., & Carter, N. (2012). Deliberative dialogues as a mechanism for knowledge translation and exchange in health systems decision-making. *Social Science & Medicine, 75*(11), 1938–1945. https://doi.org/10.1016/j.socscimed.2012.06.016]
#ref-entry[Brownson, R. C. (2011). *Evidence-based public health*. Oxford University Press.]
#ref-entry[Brownson, R. C., Chriqui, J. F., & Stamatakis, K. A. (2009). Understanding evidence-based public health policy. *American Journal of Public Health, 99*(9), 1576–1583. https://doi.org/10.2105/AJPH.2008.156224]
#ref-entry[Cairney, P. (2016). *The politics of evidence-based policy making*. Springer.]
#ref-entry[Cairney, P., & Oliver, K. (2017). Evidence-based policymaking is not like evidence-based medicine, so how far should you go to bridge the divide between evidence and policy? *Health Research Policy and Systems, 15*(1), 35. https://doi.org/10.1186/s12961-017-0192-x]
#ref-entry[Campbell, D. T. (1998). The experimenting society. In W. N. Dunn (Ed.), *The experimenting society: Essays in honor of Donald T. Campbell* (pp. 35–68). Transaction Publishers.]
#ref-entry[Caplan, N. (1979). The two-communities theory and knowledge utilization. *American Behavioral Scientist, 22*(3), 459–470. https://doi.org/10.1177/000276427902200308]
#ref-entry[Cashman, S. B., Adeky, S., Allen, A. J., III, Corburn, J., Israel, B. A., Montaño, J., Rafelito, A., Rhodes, S. D., Swanston, S., Wallerstein, N., & Eng, E. (2008). The power and the promise: Working with communities to analyze data, interpret findings, and get to outcomes. *American Journal of Public Health, 98*(8), 1407–1417. https://doi.org/10.2105/AJPH.2007.113571]
#ref-entry[Catallo, C., Lavis, J. N., & The BRIDGE study team. (2014). Knowledge brokering in public health. In B. Rechel & M. McKee (Eds.), *Facets of public health in Europe* (pp. 301–316). Open University Press.]
#ref-entry[Cavazza, M., & Jommi, C. (2012). Stakeholders involvement by HTA organisations: Why is it so different? *Health Policy, 105*(2–3), 236–245. https://doi.org/10.1016/j.healthpol.2012.01.012]
#ref-entry[Choi, B. C. K. (2005). Can scientists and policy makers work together? *Journal of Epidemiology & Community Health, 59*(8), 632–637. https://doi.org/10.1136/jech.2004.031765]
#ref-entry[Cohen, J. (1997). Deliberation and democratic legitimacy. In J. Bohman & W. Rehg (Eds.), *Deliberative democracy: Essays on reason and politics* (pp. 67–92). MIT Press.]
#ref-entry[Collier, D., Laporte, J., & Seawright, J. (2011). Putting typologies to work: Concept-formation, measurement, and analytic rigor. *Political Research Quarterly, 65*(1), 217–232. https://doi.org/10.1177/1065912912437162]
#ref-entry[Corburn, J. (2007). Community knowledge in environmental health science: Co-producing policy expertise. *Environmental Science & Policy, 10*(2), 150–161. https://doi.org/10.1016/j.envsci.2006.09.004]
#ref-entry[Cuppen, E. (2012). Diversity and constructive conflict in stakeholder dialogue: Considerations for design and methods. *Policy Sciences, 45*(1), 23–46. https://doi.org/10.1007/s11077-011-9141-7]
#ref-entry[de Leeuw, E., Clavier, C., & Breton, E. (2014). Health policy—Why research it and how: Health political science. *Health Research Policy and Systems, 12*(1). https://doi.org/10.1186/1478-4505-12-55]
#ref-entry[de Leeuw, E., McNess, A., Crisp, B., & Stagnitti, K. (2008). Theoretical reflections on the nexus between research, policy and practice. *Critical Public Health, 18*(1), 5–20. https://doi.org/10.1080/09581590801949924]
#ref-entry[de Leeuw, E., & Peters, D. (2014). Nine questions to guide development and implementation of Health in All Policies. *Health Promotion International, 30*(4), 987–997. https://doi.org/10.1093/heapro/dau034]
#ref-entry[Degeling, C., Carter, S. M., & Rychetnik, L. (2015). Which public and why deliberate?—A scoping review of public deliberation in public health and health policy research. *Social Science & Medicine, 131*, 114–121. https://doi.org/10.1016/j.socscimed.2015.03.009]
#ref-entry[Degeling, C., Rychetnik, L., Street, J., Thomas, R., & Carter, S. M. (2017). Influencing health policy through public deliberation: Lessons learned from two decades of citizens’/community juries. *Social Science & Medicine, 179*, 166–171. https://doi.org/10.1016/j.socscimed.2017.03.003]
#ref-entry[Den Broeder, L., Uiters, E., ten Have, W., Wagemakers, A., & Schuit, A. J. (2017). Community participation in Health Impact Assessment: A scoping review of the literature. *Environmental Impact Assessment Review, 66*, 33–42. https://doi.org/10.1016/j.eiar.2017.06.004]
#ref-entry[Earwicker, R. (2012). The role of parliaments: The case of a parliamentary scrutiny. In D. V. McQueen, M. Wismar, V. Lin, C. M. Jones, & M. Davies (Eds.), *Intersectoral governance for health in all policies: Structures, actions and experiences* (pp. 69–84). World Health Organization.]
#ref-entry[Edwards, A., Zweigenthal, V., & Olivier, J. (2019). Evidence map of knowledge translation strategies, outcomes, facilitators and barriers in African health systems. *Health Research Policy and Systems, 17*(16). https://doi.org/10.1186/s12961-019-0419-0]
#ref-entry[El-Jardali, F., Lavis, J., Moat, K., Pantoja, T., & Ataya, N. (2014). Capturing lessons learned from evidence-to-policy initiatives through structured reflection. *Health Research Policy and Systems, 12*(2).]
#ref-entry[Ettelt, S., Mays, N., & Allen, P. (2015a). The multiple purposes of policy piloting and their consequences: Three examples from national health and social care policy in England. *Journal of Social Policy, 44*(2), 319–337. https://doi.org/10.1017/S0047279414000865]
#ref-entry[Ettelt, S., Mays, N., & Allen, P. (2015b). Policy experiments: Investigating effectiveness or confirming direction? *Evaluation, 21*(3), 292–307. https://doi.org/10.1177/1356389015590737]
#ref-entry[Fafard, P. (2009). Challenging English-Canadian orthodoxy on democracy and constitutional change. *Review of Constitutional Studies, 14*, 175–203.]
#ref-entry[Fafard, P. (2015). Beyond the usual suspects: Using political science to enhance public health policy making. *Journal of Epidemiology and Community Health, 69*(11), 1129–1132. https://doi.org/10.1136/jech-2014-204608]
#ref-entry[Fafard, P., & Cassola, A. (2020). Public health and political science: Challenges and opportunities for a productive partnership. *Public Health, 186*, 107–109. https://doi.org/10.1016/j.puhe.2020.07.004]
#ref-entry[Fafard, P., & Hoffman, S. J. (2020). Rethinking knowledge translation for public health policy. *Evidence & Policy, 16*(1). https://doi.org/10.1332/174426418X15212871808802]
#ref-entry[Fafard, P., McNena, B., Suszek, A., & Hoffman, S. J. (2018). Contested roles of Canada’s Chief Medical Officers of Health. *Canadian Journal of Public Health, 109*, 585–589. https://doi.org/10.17269/s41997-018-0080-3]
#ref-entry[Fielding, J. E., & Briss, P. A. (2006). Promoting evidence-based public health policy: Can we have better evidence and more action? *Health Affairs, 25*(4), 969–978. https://doi.org/10.1377/hlthaff.25.4.969]
#ref-entry[Fishkin, J., Luskin, R., & Jowell, R. (2000). Deliberative polling and public consultation. *Parliamentary Affairs, 53*(4), 657–666. https://doi.org/10.1093/pa/53.4.657]
#ref-entry[French, R. D. (2018). Lessons from the evidence on evidence-based policy. *Canadian Public Administration, 61*(3), 425–442. https://doi.org/10.1111/capa.12295]
#ref-entry[Fung, A. (2003). Recipes for public spheres: Eight institutional design choices and their consequences. *The Journal of Political Philosophy, 11*(3), 338–367. https://doi.org/10.1111/1467-9760.00181]
#ref-entry[Fung, A. (2015). Putting the public back into governance: The challenges of citizen participation and its future. *Public Administration Review, 75*(4), 513–522. https://doi.org/10.1111/puar.12361]
#ref-entry[Gagnon, M.-P., Desmartis, M., Lepage-Savary, D., Gagnon, J., St-Pierre, M., Rhainds, M., Lemieux, R., Gauvin, F.-P., Pollender, H., & Légaré, F. (2011). Introducing patients’ and the public’s perspectives to health technology assessment: A systematic review of international experiences. *International Journal of Technology Assessment in Health Care, 27*(1), 31–42. https://doi.org/10.1017/S0266462310001315]
#ref-entry[Ganuza, E., & Francés, F. (2012). The deliberative turn in participation: The problem of inclusion and deliberative opportunities in participatory budgeting. *European Political Science Review, 4*(2), 283–302. https://doi.org/10.1017/S1755773911000270]
#ref-entry[Gelijns, A. C., Brown, L. D., Magnell, C., Ronchi, E., & Moskowitz, A. J. (2005). Evidence, politics, and technological change. *Health Affairs, 24*(1), 29–40. https://doi.org/10.1377/hlthaff.24.1.29]
#ref-entry[Gopinathan, U., Hoffman, S. J., & Ottersen, T. (2018). Scientific advisory committees at the World Health Organization: A qualitative study of how their design affects quality, relevance, and legitimacy. *Global Challenges, 2*(9), 1700074. https://doi.org/10.1002/gch2.201700074]
#ref-entry[Greer, S. L., Bekker, M., de Leeuw, E., Wismar, M., Helderman, J.-K., Ribeiro, S., & Stuckler, D. (2017). Policy, politics and public health. *European Journal of Public Health, 27*(suppl_4), 40–43. https://doi.org/10.1093/eurpub/ckx152]
#ref-entry[Grimshaw, J. M., Eccles, M. P., Lavis, J. N., Hill, S. J., & Squires, J. E. (2012). Knowledge translation of research findings. *Implementation Science, 7*(1), 50. https://doi.org/10.1186/1748-5908-7-50]
#ref-entry[Groux, G. M. N., Hoffman, S. J., & Ottersen, T. (2018). A typology of scientific advisory committees. *Global Challenges, 2*(9), 1800004. https://doi.org/10.1002/gch2.201800004]
#ref-entry[Hagelskamp, C., Schleifer, D., Rinehart, C., & Silliman, R. (2018). Participatory budgeting: Could it diminish health disparities in the United States? *Journal of Urban Health, 95*(5), 766–771. https://doi.org/10.1007/s11524-018-0249-3]
#ref-entry[Haigh, F., Harris, P., & Haigh, N. (2012). Health impact assessment research and practice: A place for paradigm positioning? *Environmental Impact Assessment Review, 33*(1), 66–72. https://doi.org/10.1016/j.eiar.2011.10.006]
#ref-entry[Harris-Roxas, B., Viliani, F., Bond, A., Cave, B., Divall, M., Furu, P., Harris, P., Soeberg, M., Wernham, A., & Winkler, M. (2012). Health impact assessment: The state of the art. *Impact Assessment and Project Appraisal, 30*(1), 43–52. https://doi.org/10.1080/14615517.2012.666035]
#ref-entry[Hawkins, B., & Oliver, K. (2022). Select committee governance and the production of evidence: The case of UK e-cigarettes policy. In P. Fafard, A. Cassola, & E. de Leeuw (Eds.), *Integrating science and politics for public health*. Palgrave Springer.]
#ref-entry[Hawkins, B., & Parkhurst, J. (2016). The “good governance” of evidence in health policy. *Evidence & Policy, 12*(4), 575–592. https://doi.org/10.1332/174426415X14430058455412]
#ref-entry[Hoffman, S. J., Ottersen, T., Tejpar, A., Baral, P., & Fafard, P. (2018). Towards a systematic understanding of how to institutionally design scientific advisory committees: A conceptual framework and introduction to a special journal issue. *Global Challenges, 2*(9), 1800020. https://doi.org/10.1002/gch2.201800020]
#ref-entry[Huxley, K., Andrews, R., Downe, J., & Guarneros-Meza, V. (2016). Administrative traditions and citizen participation in public policy: A comparative study of France, Germany, the UK and Norway. *Policy & Politics, 44*(3), 383–402. https://doi.org/10.1332/030557315X14298700857974]
#ref-entry[Jasanoff, S. (Ed.). (2004). *States of knowledge: The co-production of science and social order*. Routledge.]
#ref-entry[Jensen, P. H. (2020). Experiments and evaluation of public policies: Methods, implementation, and challenges. *Australian Journal of Public Administration, 79*(2), 259–268. https://doi.org/10.1111/1467-8500.12406]
#ref-entry[Johnson, G. F. (2009). Deliberative democratic practices in Canada: An analysis of institutional empowerment in three cases. *Canadian Journal of Political Science, 42*(3), 679–703. https://doi.org/10.1017/S0008423909990072]
#ref-entry[Jull, J., Giles, A., & Graham, I. D. (2017). Community-based participatory research and integrated knowledge translation: Advancing the co-creation of knowledge. *Implementation Science, 12*(1). https://doi.org/10.1186/s13012-017-0696-3]
#ref-entry[Kothari, A., & Wathen, C. N. (2013). A critical second look at integrated knowledge translation. *Health Policy, 109*(2), 187–191. https://doi.org/10.1016/j.healthpol.2012.11.004]
#ref-entry[Latour, B. (2004). Why has critique run out of steam? From matters of fact to matters of concern. *Critical Inquiry, 30*(2), 225–248. https://doi.org/10.1086/421123]
#ref-entry[Lavis, J. N., Boyko, J. A., & Gauvin, F.-P. (2014). Evaluating deliberative dialogues focused on healthy public policy. *BMC Public Health, 14*(1). https://doi.org/10.1186/1471-2458-14-1287]
#ref-entry[Lawrence, L. M., Bishop, A., & Curran, J. (2019). Integrated knowledge translation with public health policy makers: A scoping review. *Healthcare Policy, 14*(3), 55–77. https://doi.org/10.12927/hcpol.2019.25792]
#ref-entry[Lee, K. (2020). WHO under fire: The need to elevate the quality of politics in global health. *Global Social Policy, 20*(3), 374–377. https://doi.org/10.1177/1468018120966661]
#ref-entry[Liberatore, A., & Funtowicz, S. (2003). ‘Democratising’ expertise, ‘expertising’ democracy: What does this mean, and why bother? *Science and Public Policy, 30*(3), 146–150. https://doi.org/10.3152/147154303781780551]
#ref-entry[MacAulay, M., Macintyre, A. K., Yashadhana, A., Cassola, A., Harris, P., Woodward, C., Smith, K., de Leeuw, E., Palkovits, M., Hoffman, S. J., & Fafard, P. (2021). Under the spotlight: Understanding the role of the Chief Medical Officer in a pandemic. *Journal of Epidemiology and Community Health*. https://doi.org/10.1136/jech-2021-216850]
#ref-entry[Maxwell, J., Jackson, K., Legowski, B., Rosell, S., Yankelovich, D., Forest, P.-G., & Lozowchuk, L. (2002). *Report on citizens’ dialogue on the future of health care in Canada*. Commission on the Future of Health Care in Canada.]
#ref-entry[McFadgen, B., & Huitema, D. (2018). Experimentation at the interface of science and policy: A multi-case analysis of how policy experiments influence political decision-makers. *Policy Sciences, 51*(2), 161–187. https://doi.org/10.1007/s11077-017-9276-2]
#ref-entry[McGann, M., Blomkamp, E., & Lewis, J. M. (2018). The rise of public sector innovation labs: Experiments in design thinking for policy. *Policy Sciences, 51*(3), 249–267. https://doi.org/10.1007/s11077-018-9315-7]
#ref-entry[Milewa, T. (2006). Health technology adoption and the politics of governance in the UK. *Social Science & Medicine, 63*(12), 3102–3112. https://doi.org/10.1016/j.socscimed.2006.08.009]
#ref-entry[Mitton, C., Adair, C. E., McKenzie, E., Patten, S. B., & Perry, B. W. (2007). Knowledge transfer and exchange: Review and synthesis of the literature. *Milbank Quarterly, 85*(4), 729–768.]
#ref-entry[NICE. (2019). *National Institute for Health and Care Excellence: What we do*. NICE.]
#ref-entry[Nguyen, T., Graham, I. D., Mrklas, K. J., Bowen, S., Cargo, M., Estabrooks, C. A., Kothari, A., Lavis, J., Macaulay, A. C., MacLeod, M., Phipps, D., Ramsden, V. R., Renfrew, M. J., Salsberg, J., & Wallerstein, N. (2020). How does integrated knowledge translation (IKT) compare to other collaborative research approaches to generating and translating knowledge? Learning from experts in the field. *Health Research Policy and Systems, 18*(1), 35. https://doi.org/10.1186/s12961-020-0539-6]
#ref-entry[Nyström, M. E., Karltun, J., Keller, C., & Andersson Gäre, B. (2018). Collaborative and partnership research for improvement of health and social services: Researcher’s experiences from 20 projects. *Health Research Policy and Systems, 16*(1), 46. https://doi.org/10.1186/s12961-018-0322-0]
#ref-entry[OECD. (2015). *Scientific advice for policy making: The role and responsibility of expert bodies and individual scientists* (OECD Science, Technology and Industry Policy Papers No. 21). https://doi.org/10.1787/5js33l1jcpwb-en]
#ref-entry[Olejniczak, K., Borkowska-Waszak, S., Domaradzka-Widła, A., & Park, Y. (2020). Policy labs: The next frontier of policy design and evaluation? *Policy & Politics, 48*(1), 89–110. https://doi.org/10.1332/030557319X15579230420108]
#ref-entry[Oliver, K., & Cairney, P. (2019). The dos and don’ts of influencing policy: A systematic review of advice to academics. *Palgrave Communications, 5*(1), 21. https://doi.org/10.1057/s41599-019-0232-y]
#ref-entry[Oliver, K., Kothari, A., & Mays, N. (2019). The dark side of coproduction: Do the costs outweigh the benefits for health research? *Health Research Policy and Systems, 17*(1), 33. https://doi.org/10.1186/s12961-019-0432-3]
#ref-entry[Oxman, A. D., Lavis, J. N., Lewin, S., & Fretheim, A. (2009). SUPPORT Tools for evidence-informed health Policymaking (STP) 1: What is evidence-informed policymaking? *Health Research Policy and Systems, 7*(S1). https://doi.org/10.1186/1478-4505-7-S1-S1]
#ref-entry[Pantoja, T., Barreto, J., & Panisset, U. (2018). Improving public health and health systems through evidence-informed policy in the Americas. *BMJ*, k2469. https://doi.org/10.1136/bmj.k2469]
#ref-entry[Parkhurst, J. O. (2017). *The politics of evidence: From evidence-based policy to the good governance of evidence*. Routledge.]
#ref-entry[Partridge, A. C. R., Mansilla, C., Randhawa, H., Lavis, J. N., El-Jardali, F., & Sewankambo, N. K. (2020). Lessons learned from descriptions and evaluations of knowledge translation platforms supporting evidence-informed policy-making in low- and middle-income countries: A systematic review. *Health Research Policy and Systems, 18*(1), 127. https://doi.org/10.1186/s12961-020-00626-5]
#ref-entry[Pearce, W., & Raman, S. (2014). The new randomised controlled trials (RCT) movement in public policy: Challenges of epistemic governance. *Policy Sciences, 47*(4), 387–402. https://doi.org/10.1007/s11077-014-9208-3]
#ref-entry[Petticrew, M. (2013). Public health evaluation: Epistemological challenges to evidence production and use. *Evidence & Policy, 9*(1), 87–95. https://doi.org/10.1332/174426413X663742]
#ref-entry[Rabeharisoa, V., Moreira, T., & Akrich, M. (2014). Evidence-based activism: Patients’, users’ and activists’ groups in knowledge society. *BioSocieties, 9*(2), 111–128. https://doi.org/10.1057/biosoc.2014.2]
#ref-entry[Rawlins, M. D. (2015). National Institute for Clinical Excellence: NICE works. *Journal of the Royal Society of Medicine, 108*(6), 211–219. https://doi.org/10.1177/0141076815587658]
#ref-entry[Richardson, L. (2014). Engaging the public in policy research: Are community researchers the answer? *Politics and Governance, 2*(1), 32–44. https://doi.org/10.17645/pag.v2i1.19]
#ref-entry[Ritter, A., Lancaster, K., & Diprose, R. (2018). Improving drug policy: The potential of broader democratic participation. *International Journal of Drug Policy, 55*, 1–7. https://doi.org/10.1016/j.drugpo.2018.01.016]
#ref-entry[Rowe, S., Alexander, N., Weaver, C. M., Dwyer, J. T., Drew, C., Applebaum, R. S., Atkinson, S., Clydesdale, F. M., Hentges, E., Higley, N. A., & Westring, M. E. (2013). How experts are chosen to inform public policy: Can the process be improved? *Health Policy, 112*(3), 172–178. https://doi.org/10.1016/j.healthpol.2013.01.012]
#ref-entry[Russell, J., Greenhalgh, T., Byrne, E., & Mcdonnell, J. (2008). Recognizing rhetoric in health care policy analysis. *Journal of Health Services Research & Policy, 13*(1), 40–46. https://doi.org/10.1258/jhsrp.2007.006029]
#ref-entry[Safaei, J. (2015). Deliberative democracy in health care: Current challenges and future prospects. *Journal of Healthcare Leadership, 7*, 123–136. https://doi.org/10.2147/JHL.S70021]
#ref-entry[Sanderson, I. (2002). Evaluation, policy learning and evidence-based policy making. *Public Administration, 80*(1), 1–22. https://doi.org/10.1111/1467-9299.00292]
#ref-entry[Sanderson, I. (2009). Intelligent policy making for a complex world: Pragmatism, evidence and learning. *Political Studies, 57*(4), 699–719. https://doi.org/10.1111/j.1467-9248.2009.00791.x]
#ref-entry[Sheard, S., & Donaldson, L. J. (2006). *The nation’s doctor: The role of the Chief Medical Officer 1855–1998*. Radcliffe.]
#ref-entry[Smith, E., Ross, F., Donovan, S., Manthorpe, J., Brearley, S., Sitzia, J., & Beresford, P. (2008). Service user involvement in nursing, midwifery and health visiting research: A review of evidence and practice. *International Journal of Nursing Studies, 45*(2), 298–315. https://doi.org/10.1016/j.ijnurstu.2006.09.010]
#ref-entry[Smith, G., & Wales, C. (2000). Citizens’ juries and deliberative democracy. *Political Studies, 48*, 51–65.]
#ref-entry[Smith, K. (2013). *Beyond evidence based policy in public health*. Palgrave Macmillan.]
#ref-entry[Stewart, E., & Smith, K. E. (2015). “Black magic” and “gold dust”: The epistemic and political uses of evidence tools in public health policy making. *Evidence & Policy, 11*(3), 415–437. https://doi.org/10.1332/174426415X14381786400158]
#ref-entry[Stobbe, M. (2014). *Surgeon General’s warning: How politics crippled the nation’s doctor*. University of California Press.]
#ref-entry[Street, J., Duszynski, K., Krawczyk, S., & Braunack-Mayer, A. (2014). The use of citizens’ juries in health policy decision-making: A systematic review. *Social Science & Medicine, 109*, 1–9. https://doi.org/10.1016/j.socscimed.2014.03.005]
#ref-entry[Viswanathan, M., Ammerman, A., Eng, E., Garlehner, G., Lohr, K. N., Griffith, D., Rhodes, S., Samuel-Hodge, C., Maty, S., Lux, L., Webb, L., Sutton, S. F., Swinson, T., Jackman, A., & Whitener, L. (2004). Community-based participatory research: Assessing the evidence: Summary. In *AHRQ Evidence Report Summaries*. Agency for Healthcare Research and Quality.]
#ref-entry[Wampler, B. (2007). A guide to participatory budgeting. In A. Shah (Ed.), *Participatory budgeting* (pp. 21–54). The World Bank.]
#ref-entry[Ward, V., House, A., & Hamer, S. (2009). Knowledge brokering: The missing link in the evidence to action chain? *Evidence & Policy, 5*(3), 267–279. https://doi.org/10.1332/174426409X463811]
#ref-entry[WHO. (2021). *22nd Expert Committee on the Selection and Use of Essential Medicines*.]
#ref-entry[Williams, O., Sarre, S., Papoulias, S. C., Knowles, S., Robert, G., Beresford, P., Rose, D., Carr, S., Kaur, M., & Palmer, V. J. (2020). Lost in the shadows: Reflections on the dark side of co-production. *Health Research Policy and Systems, 18*(1), 43. https://doi.org/10.1186/s12961-020-00558-0]
#ref-entry[Wright, J., Parry, J., & Mathers, J. (2005). Participation in health impact assessment: Objectives, methods and core values. *Bulletin of the World Health Organization, 83*(1), 58–63.]
