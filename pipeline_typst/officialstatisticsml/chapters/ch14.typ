#import "../template.typ": *

// ============================================================
//  第 14 章  构建检索增强生成流水线以追踪学术论文中的行政数据使用
// ============================================================

#chapter-head(14, [构建检索增强生成流水线以追踪学术论文中的行政数据使用], [Building a Retrieval-Augmented Generation Pipeline to Trace Administrative Data Use in Academic Papers])

#block[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #text(size: 9.6pt, fill: luma(60))[
    *塞巴斯蒂安·塞尔特曼*（Sebastian Seltmann）、*埃米莉·科尔马尼奥什*（Emily Kormanyos）、*亨德里克·克里斯蒂安·多尔*（Hendrik Christian Doll）\\
    德意志联邦银行，德国美因河畔法兰克福
  ]
]

#block[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #text(size: 8.8pt, fill: luma(85))[本章所表达的所有观点均为作者个人观点，不一定反映德意志联邦银行或欧元体系的观点。]
]

== 14.1　引言

在当今数据驱动的世界中，数据提取与积累被比作“资本主义的下一步”#footnote[Sadowski (2019)，见 Crawford (2021) 的概括。]，而（行政）数据的价值远不止于单纯的数字；它是知情决策与社会进步的基石（例如 Card et al. 2010）。正如 Meng (2024) 在《哈佛数据科学评论》（HDSR）“数据民主化”专刊的编辑综述中所强调的，数据的真正价值只有当它可被获取并有效地用于公共利益时才会显现。这一视角与正在进行的关于循证政策制定的讨论相一致，后者强调把经验数据整合进政策决策以增强其效力与公众信任。2018 年的《循证政策制定基础法案》就是这种做法的例证，它强制美国联邦机构利用数据来制定有效的公共政策（Lane et al. 2024）。此外，研究数据中心（RDC）的建立便利了高质量数据的获取，支持研究人员与政策制定者作出知情决策（Bender et al. 2024）。然而，循证政策的成功实施还取决于公众对科学数据与科学机构的信任。既有文献表明，公众对科学家的信心会影响循证政策决策的接受程度与有效性（例如 Bundi and Pattyn 2023; Cologna et al. 2025）。因此，培育科学家与公众之间的透明性与互动，对于推进循证政策制定至关重要。

然而，正如 Meng (2024) 所指出的，要确保数据有效地为政策决策提供信息，所需的不只是可获取性。合乎伦理且高效地使用数据，需要有稳健的框架来平衡透明性与隐私关切，并与社会价值观相一致。例如，联邦数据战略的《数据伦理框架》提供了指南，确保数据驱动的政策制定遵循公平与问责原则（Federal Data Strategy 2020）。类似地，近期文献强调人工智能伦理在塑造负责任的数据实践中的重要性，倡导把（专家）人类监督纳入数据驱动决策的框架（例如 Crawford 2021; Felländer et al. 2022; Burr and Leslie 2023; Joseph et al. 2024; Tariq 2025）。随着人工智能与机器学习（ML）的进步增大了政策制定中数据利用的复杂性与范围，这些考虑尤为相关。

正如我们的研究所示，研究数据中心（RDC）能够从实施检索增强生成（RAG）流水线中显著获益。Bender et al. (2024) 讨论了社会科学 RDC 的实践教训，强调数据可获取性与研究者支持方面的挑战。通过采用 RAG 流水线，RDC 能够自动化地从学术文章中提取数据引用，从而简化发现过程并提高数据集的可见度。这一进步不仅减少了数据管理所需的人工劳动，还培育了一个更相互连通的研究生态系统，使数据更容易被发现和复用。

最后，研究人员与政策制定者获取 FAIR（可发现、可获取、可互操作、可复用）数据——这使可信的循证公共政策成为可能——取决于数据检索与发现。近期的进展利用了（公共）大数据来源与机器学习（ML）方法：例如，Hausen and Azarbonyad (2024) 提出一种集成机器学习方法，用以识别科学文献中政府资助的数据集，从而增强公共资助研究的透明度与问责性。Sostek et al. (2024) 深入探讨了 Google Dataset Search 等大规模平台所面临的挑战，并提出改进网络上数据集可发现性的建议。Pallotta et al. (2024) 聚焦于非结构化语料库，提出了揭示数据集并识别新研究机会的技术。此外，Zdawczyk et al. (2024) 讨论了用于数据检索与发现的直观标记系统的开发，旨在使数据使用对更广泛的受众更易理解、更易获取。总体而言，这些贡献凸显了诸如本章所提的先进检索方法在实现数据民主化、赋能研究人员与政策制定者方面的关键作用。

== 14.2　相关文献

从研究论文中自动提取数据集提及，已在多个学科中得到探索，常使用基于规则的方法、传统自然语言处理（NLP）模型，或近期的大语言模型（LLM）。然而，LLM 在数据集提取中的应用仍相对未被充分探索，仅有 Patiny and Godin (2023)、Nishio et al. (2024) 与 Dagli et al. (2024) 等少数近期研究明确考察了这一任务。

早期方法依赖查找表或结构化元数据，由于数据集在文本中可以被引用的方式多种多样，这些方法在召回率上举步维艰。图 14.1 以现实中的引用变体说明了这一挑战。虽然数字对象标识符（DOI）等持久标识符提供了潜在的解决方案，但它们在经济与金融研究中并未得到一致使用，因而需要基于 NLP 的提取方法。

#fig("14.1", image("../figures/fig14.1.svg", width: 88%), [同一数据集多种不同引用方式的示例，凸显提取任务的复杂性。该数据集可以通过数字对象标识符（DOI）来识别；然而，DOI 往往并不存在或未被引用（来源：作者根据 (1) Lipponer 2006、(2) Blank et al. 2020 与 (3) Buch et al. 2005 中的实际数据引用自行绘制）])

LLM 为数据集引用提取提供了一种实用的手段，而无须广泛的编程专业知识。它们的易用性使其成为研究数据中心（RDC）与统计机构等机构的有前景工具。我们的研究展示了此类机构如何利用 LLM 来简化研究文献中的数据集识别。

在同类研究中，Patiny and Godin (2023) 与 Dagli et al. (2024) 分别聚焦于化学与医学科学中的数据集提取。这些领域与经济学和金融学不同，在后者的领域，数据集往往是标准化的、被广泛共享的，而不是逐个案例创建的。与我们的工作最接近的是 Nishio et al. (2024)，他们探索了面向科学推荐系统的数据集与方法论提取；以及 Polak and Morgan (2024)，他们引入了 ChatExtract——一款在材料科学中实现高召回率与高精确率的 LLM 驱动工具。然而，这两项研究聚焦于不同的学科情境与目标。

在 LLM 兴起之前，自动信息提取的研究聚焦于识别引用（例如 Saier and Färber 2020）、关键主题（Chen and Luo 2019）、方法论（Houngbo and Mercer 2012; Luan 2018）、软件使用（Boland and Krüger 2019）以及研究者网络（Luan 2018; Färber et al. 2021）。较晚近的工作已转向基于 NLP 的数据集提取方法（Kumar et al. 2021; Gemelli et al. 2023），包括 TDMS-IE（Hou et al. 2019）等从 NLP 论文中提取数据集、方法论与性能指标的框架。

以往研究的一个共同局限在于，它们聚焦于数据科学、ML 与文献计量学文献，这些文献中的方法论描述往往比经济学与金融学论文更为结构化。通过把 LLM 应用于这些学科，我们的研究有助于理解其在从可能缺乏标准化元数据的研究论文中提取数据集提及的有效性。

诸如 Kumar et al. (2021) 与 Ikeda et al. (2020) 的相关工作探索了面向研究透明度与数据集推荐系统的数据集提取，尽管这些研究早于 LLM 的广泛采用。我们的方法超越了已知数据集的识别，处理数据集提及先验未知的情形，使其适用于寻求大规模分析数据集使用趋势的研究人员与 RDC。

我们的主要用例包括：(i) 基于相关研究向研究人员推荐数据集；(ii) 通过研究成果分析评估数据集影响力。图 14.2 概括了这些应用。下一节将详述我们的提取流水线所用的数据来源（第 14.4 节）。

#fig("14.2", image("../figures/fig14.2.svg", width: 78%), [本章的范围与价值主张（来源：作者自行绘制）])

== 14.3　通过研究数据中心（RDC）提供数据

RDC 是经认证的研究人员可以安全获取敏感的细粒度数据的设施。它们通常位于数据持有者的场所。#footnote[在此语境下，数据持有者指数据采集者或发起者，包括受权采集相关行政原始数据的机构。] 为恰当地定制数据提供服务和理解其工作的下游影响，RDC 可能希望度量其所提供数据的使用情况。在这方面，它们可以通过系统性地探索数据使用而获益，从而有助于实现其服务于需要行政数据的研究人员的使命，并监测其所提供数据的贡献。

RDC 以低成本或免费提供来自行政来源的高质量细粒度数据。它们通常由公共资金资助。因此，RDC 自身或公众可能有兴趣了解数据提供所创造的价值。目前，数据提供对研究成果与数据驱动决策的影响仍然难以度量，因为它需要追踪研究论文中的数据引用。图 14.3 给出了这一数据价值链的模型。

#fig("14.3", image("../figures/fig14.3.svg", width: 78%), [数据价值链（来源：作者自行绘制）])

因此，RDC 与研究人员存在一种共同需求，而这常常需要人工读者来处理研究论文中对数据使用与修改的描述。由于这些数据来源的报告与讨论并不遵循标准化的文本形式，即使研究论文的数量相对较少，这一过程也耗时甚多。重要的是，它还容易发生人为错误。因此，一个能够识别和归类研究数据来源的自动化系统，将提供急需的信息，同时提高效率与准确性。

== 14.4　数据

=== 14.4.1　样本采集

为向中央银行、（国家）统计机构与学术界提供关于从论文文本提及中获取结构化引用数据的可行性研究，我们使用德意志联邦银行讨论论文系列的数据。该系列包含由研究人员撰写的、其中至少有一名作者为联邦银行雇员的论文。

我们用于数据集提取流水线的输入样本，包括 1995 年 2 月至 2023 年 7 月间在德意志联邦银行讨论论文系列下发布的所有研究论文。该系列涵盖货币政策、银行监管与家庭经济行为等多种主题。截至我们 2023 年底采集数据时，该语料库共包含 1,102 篇研究论文，发表于 1995 年至 2023 年之间（见表 14.1）。这构成了待标注的语料库。随后，把我们的方法扩展至标注任何学术论文语料库是很直接的。

从待标注语料库中，我们随机选取 103 篇讨论论文作为评估样本。为获得评估我们方法性能的基线，我们人工标注这些论文。在此语境下，标注指阅读一篇论文并人工记录所使用的数据集（若有）。这些人工标注的论文构成我们数据集提取流水线的评估样本。这意味着第 14.5 节与第 14.6 节中引入并讨论的性能评估指标，都是基于该评估样本上的估计平均值。

#tab("14.1", [所用数据样本：用于自动提取数据引用的研究论文语料库与评估样本], {
  set text(size: 8.4pt)
  set par(leading: 0.62em, justify: false)
  table(
    columns: (0.95fr, 1.85fr, 1.0fr, 0.85fr, 1.1fr, 0.85fr),
    align: (left, left, center, center, center, center),
    stroke: (x, y) => if y == 0 { (top: 0.7pt + luma(40), bottom: 0.55pt + luma(40)) } else { (bottom: 0.3pt + luma(200)) },
    inset: (x: 4pt, y: 2.4pt),
    table.header([*来源*], [*抽样*], [*论文数*], [*样本时期*], [*标注方式*]),
    [待标注语料], [联邦银行讨论论文系列], [全库], [1,102], [1995/02–2023/07], [GPT 3.5],
    [评估样本], [联邦银行讨论论文系列], [随机样本], [103], [1995/06–2023/04], [人工],
  )
})

=== 14.4.2　评估样本的人工标注

对于人工标注，我们随机为 5 名人工阅读者每人分配 20 或 21 篇论文。人工阅读者扫描论文以寻找特定的数据集提及。图 14.1 表明，数据集提及差异很大，缺乏标准化格式，也缺乏论文中的标准化章节。因此，人工阅读者需要仔细通读所有论文以找到数据集引用。

对于评估样本中所有识别出的数据集，我们记录两类标签：短标签与长（详细）标签。后者简单地对应讨论每个所用数据集的完整文本段落。在这一步中，我们只记录每个数据集的首次提及，省略同一数据集的重复（且不同）描述。请参见题为“标注说明”的方框，了解所用分步标注指南。

对于短标签，我们为每篇人工标注的论文记录数据集名称的所有同义词。为说明其含义，考虑以下示例：通常被称为 SHS 的数据集，全称是“证券持有统计”（Securities Holdings Statistics）。此外，该数据集有不同的覆盖范围，名称各异，这些名称在论文中可能被或不被明确提及。因此，论文可能把这个数据集称为 SHS、SHS-S 或 Securities Holdings Statistics 等众多名称中的任何一个。

#block(
  width: 100%, fill: rgb("#f1f5f8"), stroke: (left: 2.2pt + accent2), inset: (left: 10pt, right: 9pt, top: 7pt, bottom: 7pt), radius: 2pt, above: 0.8em, below: 0.8em,
)[
  #set par(first-line-indent: 0pt, leading: 0.8em, justify: true)
  #set text(size: 9.4pt)
  #text(weight: "bold", fill: accent2)[标注说明]
  #v(0.2em)
  以下列举给出用于评估样本人力标注的分步标注指南：

  #num-list[
    打开以您姓名命名的 pdf 列表所在文件夹。
  ][
    对每个 pdf：

    #bullet-list[
      打开相关 pdf。
    ][
      阅读论文以寻找用于实证分析的数据集的提及。
    ][
      若找到提及，记录您在文本中找到的数据集的所有同义词。
    ][
      若找到提及，记录您在文本中找到的描述该数据集的整个段落（可以是一句话，也可以是一整段或更多）。
    ]
  ][
    保存所得的 json 文件。
  ]
]
)

如果作者在同一论文内或跨论文以不同名称指称同一数据集，只记录一个严格定义作为真值，将对算法性能评估引入向下偏倚。若我们强迫算法为已识别的数据集寻找精确匹配，那么所有以论文中明确提及的名称之外的其他名称识别的数据集都将被记录为未识别，即阴性。当定义很长时，这一点更为严重，因为按正确顺序找到例如十个词中每一个的机会，通常比例如长度为三个词的定义更高。

此外，真值很可能不会在一篇以上论文中出现，即除了数据集名称极短且标准化的情况外，几位研究者不太可能对同一数据集使用同一定义。这意味着，若不对数据集提及进行某种标准化，我们就无法跨论文汇总或比较同一数据集的结果。

我们把这些同义词记录为每篇论文的等价名称。再次考虑上述示例，如果某篇论文提及 SHS 数据集的任何同义名称，我们就为该论文记录 SHS == SHS-S == Securities Holdings Statistics。当我们遇到数据集的新同义词时，把它们追加到这个同义词列表中。在性能评估流水线中，我们随后遍历这些同义词中的每一个，并对它们执行数据集层面的评估指标。

在人工阅读和标注论文时，我们注意到若干含糊之处，这表明提取任务的复杂性不仅对机器而言如此，对人类也是如此。除了用于描述数据集的大量同义词之外，还出现了更多特殊情形。在标注时，什么构成数据集名称并不总是清楚。当存在文本形式的描述而非实际的数据集名称时，就可能出现这种情况（比较图 14.1 中的示例）。

在来源定义不明确的情况下，也会出现关于什么构成实际数据集的问题。在这些情况下，我们决定不把单一时间序列或模型校准参数视为数据集。此外，若没有领域知识，并不能总是直截了当地判断什么构成相应论文对数据的使用，而什么只是对已在其他论文中使用的既有数据的简单提及。

作为人工标注过程的结果，我们最终得到一个待标注论文语料库，以及一个评估样本，在其中我们知道：(i) 每篇论文中使用了哪些数据集；(ii) 所用数据集的同义词（若有）；(iii) 提及该数据集的文本段落。有了这些就绪的数据，我们在下一节（第 14.5 节）概述所用方法，特别是我们构建的提取流水线。

== 14.5　方法

为从所得的论文语料库中自动提取数据引用，我们为助手式 LLM 构建了一条流水线。我们的目标是构建一个灵活的流程，使我们能够：(i) 高效地测试不同变体；(ii) 系统地追踪结果；(iii) 轻松地把代码转移给其他感兴趣的各方。下文概述这条流水线的各个组件，包括我们用来评判性能的度量。

=== 14.5.1　流水线概览

该流水线以 PDF 文件形式的论文为输入，产出数据集列表作为输出。我们的流水线可分为五个步骤。第一，把论文切分为较小的片段。第二，过滤掉无关片段，然后——第三——把每个片段与给 LLM 的指令组合起来。第四步，我们向 LLM 询问其中包含的信息，最后在第五步中整合各项回复（数据集引用提取流水线的图形描绘见图 14.4）。这是一种通常称为检索增强生成（RAG）流水线的应用。#footnote[RAG 流水线成功用于从文本生成中央银行分析所需结构化数据的示例，可参见 Dimmelmeier et al. (2024) 或 BIS (2024)。]

#fig("14.4", image("../figures/fig14.4.svg", width: 88%), [本研究使用的数据集引用提取流水线。LLM：大语言模型（来源：作者自行绘制）])

在第一步中，我们把文档切分为较小的片段或小段。这里的主要目标是确保每个小段都足够小，以装入 LLM 有限的上下文窗口。上下文窗口可以这么说，就是 LLM 能够连贯分析的文本区域，即我们可就每篇论文与模型进行的“对话”长度。在我们的案例中，我们使用 GPT-3.5。#footnote[更准确地说，我们使用 OpenAI API 的 GPT-3.5 turbo 模型。未来在技术上可以将其性能与具有更长上下文窗口的 GPT-4 进行比较。撰写时所用模型允许 4,000 个 token 的上下文窗口，也称为 4k（约五页文本）。token 可视为词的一个片段，一个 token 在英语中约相当于四个字符。GPT-3.5 的较新版本允许 16k token 的上下文窗口（约 20 页）。最近，GPT-4 宣布了 128k token 的上下文窗口（涵盖约 300 页文本）。出于成本效率的考虑以及撰写时的技术可得性，我们依赖 GPT-3.5，作为性能与成本之间的权衡；但若投入生产，我们所建议的流水线也可以使用更大的片段。] 一种直观而简单的方法可能是，例如把文档的每一页视为一个小段。

虽然页面切分易于实现，但它有一个缺点：会把一个正在进行的段落跨页边界切成两半。事实上，上下文相连的段落并不在页面末尾结束的情形最为常见，导致 LLM 一次只考虑相应页面—段落组合真实上下文的一部分。缓解这一问题的一种办法是定义各块之间的重叠。我们借助 langchain 实现了这一点，这是一个专为用 LLM 构建应用而定制的解决方案。

或者，我们评估按段落切分文档，把出现多于一个换行符作为切分分隔符。与页面切分相比，这会产生数量更多、尺寸更小的片段，从而导致更高的应用编程接口（API）成本，但可能改进性能。

第二个可选步骤是对片段进行预过滤，以筛选有信息量的内容。无论采用哪种切分方式，文本都可能包含大片与数据集提取语境下无关的信息。此类无信息文本片段的例子包括（大多数）含数字的表格、参考文献部分，或没有文本内容的短小碎片。#footnote[若表格包含数据集信息，则可能是有信息量的。例如，当附录表格包含关于所用其他数据集的信息时就可能是这样。]

出于效率与成本考虑，在让 LLM 参与之前，我们基于简单启发式规则把此类片段从进一步处理的考虑中移除。#footnote[这里的简单启发式规则指我们用来识别此类无信息文本片段的逻辑。例如，参考文献不包含数据集提及，可通过标题“References”或“Bibliography”来识别。删除这些段落可降低成本并提高提取流水线的效率，因为它们不必再经由 LLM API 传递。]

接下来，论文的文本片段必须与指令组合起来。这为模型创建一个零样本任务的提示词（比较，例如 Sun et al. 2021）。在此语境下，提示词就是我们发送给模型的白话英语输入。具体所用语言模型决定了如何措辞指令的细节。取决于底层模型的设计与训练方式，它可能允许区分“系统”提示与“用户”提示，或允许填充中间（fill-in-the-middle）提示。

生成回复的质量也因指令的措辞而有显著差异。例如，正如 Reynolds and McDonell (2021) 所示，零样本提示可能优于带任务完成示例的提示。因此，我们的流水线允许系统性地追踪由替代指令引起的输出质量变化。我们用于该分析的提示词可在附录中找到。简言之，我们要求模型识别一组数据来源，若找不到则只写“None”。

在第四步中，我们把提示词发送给 LLM，提示词由指令和文本内容构成。此时可以设置不同的采样参数。我们特别感兴趣的是“温度”参数，它重新平衡生成序列中下一个 token 的概率分布，高温对应更均匀的分布。

高温有助于生成更具创造性的输出，并防止僵硬、可预见的写作风格。在我们的用例中，我们感兴趣的是从给定文本中简单地检索事实信息，因此把温度设得尽可能低。我们的流水线还处理任何连接问题，例如由于停机或限流造成的连接问题。这一步的结果是对每个单独文本片段的查询给出回答，形式为所包含数据集名称的列表（若 LLM 未检测到任何提及，则为“None”）。

在第五步也是最后一步，每个片段的单独模型回复必须整合为一个覆盖整篇输入论文的单一答案。任何被使用的单一数据来源在一篇研究论文的多个章节中往往都会被多次提及，而非仅提及一次。该流水线的结果是处理过的研究论文中所用全部——理想情况下是唯一的——数据来源的单一列表。将文本片段层面生成的所有单独答案集合取并集，也交由 LLM 完成。这一部分通过一个整合提示词来实现（见附录及图 14.4 中的流水线示意图）。利用研究论文的评估集，我们随后详细评估自动生成的列表与人工阅读者预期之间的接近程度（结果见第 14.6 节，样本分解参见表 14.1）。

=== 14.5.2　性能度量

评估整合后的结果可以带来若干洞见。首先，据报道 GPT-3.5 等 LLM 会产生幻觉。其次，我们的评估旨在比较两份自由文本列表（整合后的模型输出列表与人工标注的评估样本），这需要模糊字符串比较。

LLM 以其产生幻觉的倾向而闻名。更准确地说，这种倾向或许可以改称为虚构（confabulation，比较例如 Smith et al. 2023）。也就是说，它们可能编造错误信息并把它当作事实呈现。这是此类模型训练方式的后果：“我不知道”很少甚至从来不是查询之后“正确的”/最佳续写。相反，模型会给呈现最可信答案的序列赋予高概率。

虽然我们从给定文本中检索事实的应用并不特别容易受虚构影响，但我们仍然需要度量流水线所产生回复的质量。这对于检验处理流水线变更的影响也是至关重要的信息。

通过把模型与流水线的输出与人工标注列表比较来判定其性能并非易事。本质上，我们希望估量两个列表的相似性。生成的列表是自由文本，而非预先定义标签的子集，这一事实使该任务复杂化。虽然我们的方法允许模型识别超出我们当前认知范围的数据来源，但其输出随后需要使用模糊字符串比较。在图 14.5 中，我们展示了评估流程流水线。

#fig("14.5", image("../figures/fig14.5.svg", width: 88%), [评估模型输出的质量（来源：作者自行绘制）])

我们探索了该模糊比较的不同版本，突出了基于匹配严格程度的误差类型之间的权衡。我们估计模型召回率（已识别“真实”数据来源的份额）以及由多种准则度量的输出相似性。

比较结果产生一个不完整的混淆矩阵。它不完整，是因为未列入真实数据集列表且未被模型识别的数据集全集无法被明确界定。更具体地说，我们不知道不正确数据集的数量。这一集合既可以是完整文本语料库中的所有数据集（若不标注所有论文我们就无从得知，从而违背这项工作的目的）；然而更重要的是，即便这一列表实际上也无法真正包含所有可能的数据集。因此，不正确数据集（即未包含在各论文中的数据集）的真实数目是无限的，因而不能用于估计数据集提取流水线的性能。

对于手头的任务，模型可能犯两类错误。第一是疏忽（oversight），即模型没有识别出被提及的数据来源，导致假阴性（混淆矩阵中的正确/漏掉）。第二类错误是不正确的识别，即假阳性，或因模型误解输出，或因虚构答案（混淆矩阵中的不正确/已识别）。这两类错误在我们的案例中并非同等重要。对我们的用例而言，我们更偏好不正确（虚构）的数据来源提及，而不是遗漏真实提及，因为领域专家（即 RDC 员工）可以很容易地在后续环节纠正不合理的检索结果。这可以通过例如把所涉 RDC 管理与维护的数据集列表与检索结果相比较，或把所提供的总数据集（汇总）数量与最终研究成果中所用的数量相比较来实现。

在评估数据集提取流水线的性能时，我们把召回率置于精确率之上，因为 RDC 维护着一个已知的数据集集合。后一事实意味着我们能够获得明确的评估真值。我们的首要目标是评估这些数据集在研究成果中得到承认的程度，因此我们的流水线捕捉尽可能多的相关提及至关重要。精确率度量已识别数据集的相关性，而召回率则确保我们不会遗漏有效的提及，从而提供对数据集影响更全面的视角。鉴于 RDC 在整理和提供这些数据集方面的角色，虚构（不正确的识别）的风险次于疏忽（漏掉的提及）的风险，这强化了我们对最大化召回率的强调。因此，我们所用的性能指标聚焦于召回率估计的不同变体（疏忽/虚构情形的分解参见图 14.5）。

最后，我们研究数据集检索流水线相关的成本（第 14.6.2 节）。我们给出撰写时在 OpenAI API 平台上运行并使用 GPT-3.5 turbo 所产生的货币成本。在该平台上，当前的付费方案按输入与输出文本的 token 数向用户收费。在评估模型性能之后，我们随后比较每个输入、指令以及文本本身的成本（第 14.6.2 节）。

== 14.6　结果

=== 14.6.1　模型性能

鉴于我们对召回率的强调，我们对流水线性能的评估给出了正确识别研究论文中所用数据集的下界。由于召回率度量实际数据集提及中被成功识别的比例，我们的方法确保捕捉大多数数据集提及，同时容许一些不正确的识别。这一保守估计反映了我们的流水线所达到的数据集识别的最低水平，承认某些真实提及可能仍被漏掉，某些已识别的提及可能有误。然而，由于 RDC 维护着一个已知的数据集集合，且我们的评估过程聚焦于最大化召回率，这一方法为流水线在研究产出中识别数据集使用的表现提供了稳健的度量，而实际实施时的真实性能潜力甚至可能高于此处的暗示。

在评估我们方法的召回率（即正确识别的数据集引用占全部数据集引用的比例）时，我们应用若干准则来比较模型预测与评估样本。我们：(i) 让 LLM 按上述方式评判自己的结果；#footnote[相应的召回提示词见附录。] (ii) 比较精确字符串匹配；(iii) 比较模糊字符串匹配；(iv) 比较包含同义词的模糊字符串匹配；(v) 计算 Jaccard 相似度。

图 14.6 描绘了所用全部评估准则的召回率结果。由于这些准则在比较相似性时严格程度不一，召回率的度量差异很大。在最严格的情形下，即只计精确匹配时，我们的召回率仅为 12%（在模型预测确实包含任何数据的条件下为 17%）。这一结果或许并不令人意外，因为它体现了数据集名称的多样性，即提取任务的复杂性。

当我们让 LLM 评估自己的结果时，得到 34% 的召回率（仅考虑模型预测出任何数据的论文时为 62%）。虽然利用 LLM 进行评估在我们的流水线语境中很优雅，但这一准则同样仍是一个黑箱，受制于 LLM 复现的变异性，因为确切的评估指标对模型而言是主观的，用户先验地不知道潜在偏倚的方向。

#fig("14.6", image("../figures/fig14.6.svg", width: 74%), [基于不同准则的模型召回率性能度量（来源：作者自行计算）])

可以说，最宽松或最不严格的评估度量是模糊同义词检索，其中找到的数据集同义词的任何变体都计为一次命中。可以说，这可能是我们用例的一个有效度量，因为数据集名称的同义词往往与其他名称同样正确。使用这一准则，我们的方法在所提供的论文中找到了 71% 的数据集引用（在提取出任何数据集提及的论文中为 100%）。

注意，模糊同义词检索在评估结果时并非必然总是可行。例如，如果把我们的流水线应用于另一语境，就需要不同的领域知识来识别数据集名称的同义词。然而，数据集的提供者往往拥有此类领域知识。此外，注意此类领域知识只对同义词的评估是必需的，对算法性能本身则不然。

由于确切的准则不同会使召回率数字差异相当大——这源于比较字符串列表这一任务定义宽松——我们觉得有必要基于我们作为联邦银行 RDC 员工的主观感受作一简短评论：当我们自己观察列表的相似性时，我们对 LLM 正确识别数据集的能力感到惊喜，即使在名称复杂或数据集不常使用的情况下也是如此。

自动数据集提取流水线的使用者可能有兴趣考察 LLM 助手在单个数据集层面的性能（图 14.7）。在此，我们注意到该算法识别结构良好、定义清晰的数据集的能力非常高，在我们的案例中，这尤其归功于输入论文语料库来自行政数据来源（源自德意志联邦银行的数据集）以及商业提供者。这些数据集的一个特殊之处在于，它们通常是定义清晰、命名明确且可分离的实体。

此外，相对独特缩写的存在似乎支持了我们的流水线用于自动数据集提取的可行性（例如“CSDB”与“SHS”#footnote[“Central Securities Data Base”（中央证券数据库）与“Securities Holdings Statistics”（证券持有统计），这是用于非商业研究的两个大型且文档完备的欧洲行政数据集。]）。图 14.7 展示了对我们样本中若干选定的行政数据集基于 LLM 的召回率。在从这一发现得出雄心勃勃的结论之前，提取的范围还必须扩大，因为我们样本中每个数据集的出现次数仍然有限。然而，我们把这视为我们的方法潜力的令人鼓舞的迹象。

#fig("14.7", image("../figures/fig14.7.svg", width: 78%), [由 LLM 评判的选定数据集召回率（来源：作者自行计算）])

=== 14.6.2　成本

为了使提供数据的机构能够用诸如本文所提的 RAG 流水线评估其数据使用情况，度量其数据影响所需成本的问题很重要。鉴于数据提供者可能希望证明公共投资于数据提供的合理性，这一点更为重要。如果衡量成功本身又成为另一项成本驱动因素，那么收获就不会很多。因此，除度量性能之外，流水线中所作决策对成本的影响也在图 14.8 中给出。幸运的是，所提方法的总货币成本证明相对较低。

在考虑我们方法的成本时，我们指的是 API 使用的成本。在本讨论语境中，我们不包括开发和实施流水线的人员成本、硬件成本以及数据检索成本。API 按提示词（即我们输入模型的文本）与补全（即模型生成的答案）的 token 数收费。因此，在我们的用例中使用该模型的 API 成本可分为三类：(i) 向 LLM 发送指令的成本；(ii) 共享文本数据的成本；(iii) 答案的成本。

总体而言，每篇论文的处理成本似乎非常可以接受，至少对于我们手头的用例而言如此。绝大多数论文的 API 货币成本在 0.02 美元至 0.08 美元之间。成本主要由指令（约占 API 成本的三分之一）以及我们与模型共享的文本数据（约占 API 成本的三分之二）驱动。答案只占 API 成本的一小部分（逐篇论文的概览见图 14.8）。

#fig("14.8", image("../figures/fig14.8.svg", width: 80%), [每篇论文的 API 成本——指令与检索提示。底部条柱显示指令提示的成本，中部与顶部条柱分别显示所传递的、待从中提取数据集提及的文本片段的成本以及回复 token（即 LLM 回复）的成本（来源：作者自行计算）])

由于我们与模型共享的文本数据构成了我们方法中最大的成本驱动因素，我们也关心不同切分方法的长度如何改变模型在召回率方面的性能（本练习使用 Jaccard 相似度）。我们比较了把整页喂给 LLM 与把段落喂给 LLM 时的模型性能（“页面切分”与“段落切分”）。

#fig("14.9", image("../figures/fig14.9.svg", width: 80%), [文本切分——页面切分与段落切分的性能与成本差异（来源：作者自行计算）])

一方面，我们发现提供更大的上下文（即页面切分）对性能的影响微乎其微（若有的话）。图 14.9 展示了作为模型性能示例度量的 Jaccard 相似度。另一方面，我们注意到更大的上下文显著降低了总体成本。这是因为对于较小的上下文，每次发送指令的开销会成比例增加。

上下文规模的上限受制于 API 所接受的 token 长度。而最大 token 长度又受制于底层模型。此外，通过对片段进行基于规则的预过滤，可以轻松获得性能提升（见图 14.4）。在上下文非常大时——想想上下文长度为整篇论文的情形——预过滤会变得不那么有效。在这种情况下，不应过滤掉任何内容。对更大上下文的这一调整不会产生值得注意的性能差异，无论考虑哪种评估准则（见图 14.10）。

#fig("14.10", image("../figures/fig14.10.svg", width: 80%), [文本切分——考虑多种评估准则时页面切分与段落切分的性能差异。对于预测包含任何数据集的情形，描绘召回率（来源：作者自行计算）])

在评估我们方法的成本时，我们注意到，所述情境下所提方法的 API 使用总体货币成本往往较小。若把该流水线用于与我们规模类似的一系列研究工作，API 使用成本预计在较低的欧元四位数范围内。虽然定价模式可能变化，且较新的模型往往更昂贵，但相对于建立此类流水线的人员成本以及在本地运行类似 LLM 模型的替代情形下的成本，我们认为 API 使用的货币成本较小。

=== 14.6.3　结果的可复现性

我们的数据集提取流水线通过与纯生成式 AI 方法相比纳入结构化处理步骤、确定性过滤与预定义的数据集参照，设计用于提高可复现性。我们的流水线不是仅依赖 LLM 开放式的文本生成，而是先处理和过滤文本段落以分离相关内容，然后再提示模型。这种结构化的方法减少了输入数据的变异性，并确保系统性地提取数据集提及。此外，数据集名称整合与召回率评估步骤引入了更多层的控制，最大限度地减少单个 LLM 回复不一致的影响。通过纳入多种召回率度量——从精确匹配到基于模糊同义词的识别（模糊匹配的相似度阈值为 90%，同义词识别为 85%，更宽泛的相似性为 40%）——我们构建了一个稳健的框架，用以识别数据集提及并在不同研究论文之间保持一致（比较第 14.6.1 节的图 14.6 与图 14.7）。诸如 PDF 转文本和基于片段的文本过滤等预处理步骤，进一步有助于在 LLM 处理之前标准化输入数据，降低因提取错误而遗漏数据集提及的可能性。此外，通过把结果与我们部门维护的一组预定义数据集相比较，我们确保召回率估计是相对于已知参照来评估的，强化了我们发现的一致性（比较图 14.4 中的流水线示意图）。

尽管我们的流水线具有结构化性质，由于 LLM 的随机性以及文本提取质量和基于阈值的匹配技术等其他外部依赖，仍存在一些固有的变异性。虽然与直接的基于 LLM 的方法相比，我们的流水线显著降低了随机性的影响，但它并未完全消除重复运行之间的变异性。一个关键局限是，即便使用受控的温度设置，LLM 的输出也可能因 token 生成的随机性而略有不同。此外，对模糊匹配相似度阈值的微小改动可能改变召回率结果，因为数据集命名惯例的细微差异可能影响一次提及是否被识别。整合步骤——即额外的一次 LLM 调用合并并去除冗余提及——引入了另一层潜在的不一致，因为模型根据所提供列表中的模式决定保留哪些提及。此外，PDF 转文本中的错误（如缺失字符或格式问题）可能导致数据集提及在到达 LLM 之前丢失，影响总体召回率性能。

我们流水线的可复现性因其结构化的多步方法而得到增强，该方法把基于 LLM 的数据集提取与确定性过滤、整合及召回率评估结合起来。通过把我们分析扎根于我们部门维护的一组预定义数据集，我们缓解了通常与生成式 AI 相关联的开放式变异性。此外，多种召回率度量确保了对不同数据集命名惯例的稳健性，而结构化提示词与后处理步骤的使用进一步减少了一致性问题。然而，尽管有这些保障措施，由于 LLM 回复中往往无法由用户控制的随机因素（例如指定种子）、对模糊匹配阈值的敏感性以及 PDF 转文本中潜在的不一致，一些变异性仍然存在。虽然我们的方法相比直接的基于 LLM 的方法显著改进了可复现性，但不同运行之间的结果仍可能表现出轻微的差异。

== 14.7　对官方统计的附加值

如果数据集提取任务的基线是人工提取——它可能成本高昂且容易发生人为错误——那么本章所呈现的结果似乎表明，利用基于 LLM 的 RAG 流水线来精简识别论文中数据使用的过程是高效的。即便模型性能本身被认为对某些用例而言不足，只要模型的预标注能提高后续人工标注的效率，这一点就仍然成立。因此，对 RDC 或数据提供者已知的数据集使用我们的流水线，似乎能够为研究中的数据影响提供相当可靠的衡量，无论有无人工监督。

我们提取的数据引用构成一个网络，展示数据集在实际研究论文中如何被使用。在图 14.11 中，我们描绘了所得的网络图。在网络中，节点大小表示我们样本中任一数据集的出现次数，边的粗细表示研究论文中数据集共同使用的频率。为构建该网络，我们考虑所有可用的已提取标签，在 129 篇论文的质量保证样本中共有 218 个。该网络被绘制为力导向图，并尽可能减少交叉边。

#fig("14.11", image("../figures/fig14.11.svg", width: 86%), [基于研究论文中自动识别的数据使用情况绘制的数据使用网络（来源：作者自行计算）])

此类网络图可供提供数据的机构用来定制其数据提供服务。这对官方统计的提供者尤为如此，因为这可能是它们获得以用户为中心的反馈的唯一手段；而商业提供者最终可以衡量其数据提供服务以增加销售额。

我们看到，少数节点占据了网络的中心部分，与周围环境有许多连接。数据提供机构的名称常常表现出很高的中心性，如“Eurostat”“OECD”“BIS”#footnote[国际清算银行（Bank for International Settlements）。]“Bundesbank”或“IAB”#footnote[“Institut für Arbeitsmarkt- und Berufsforschung”（劳动市场与职业研究所），德国官方就业研究机构，大型行政研究数据提供者。]。由于这些并非传统意义上的数据集名称，这一发现大概源于数据引用常常以“我们使用来自 Eurostat 的数据来[…]”的形式出现。由于我们的样本涵盖整个德意志联邦银行讨论论文系列，我们看到“Bundesbank”周围有一个很大的簇。

图 14.11 所描绘的网络为人工视觉分析和网络分析提供了有趣的起点。乍看之下，我们注意到网络左上方是美国数据集的共同使用簇，左下方是专有数据集，右侧是行政数据集，并带有“Bundesbank”簇与“IAB”簇。这些共同数据使用簇在其节点之间以及与网络其他区域之间（程度较轻地）有着强连接。

对于行政数据，一个合理的假设是使用限制在其中起作用。由于机密的行政数据往往只在数据提供机构的场所内提供，使用限制可能使来自两个不同提供者的两个机密数据集的共同使用互相排斥。这可能是上述网络中专有数据集往往连接各簇的一个原因。这一简短分析指出了：若能实现来自多个来源的行政数据的共同使用，在联合数据可用性方面将获得明显改进。

了解数据集在研究论文中的使用情况，可以为数据提供者带来超越上述轶事式分析的若干重要用例。示例性应用包括：(i) 把资源聚焦于创造价值的数据；(ii) 推广热门数据集；(iii) 在额外考虑研究者信息的同时向研究者推荐定制数据集；(iv) 把经常共同使用的数据集一起提供；(v) 通过消除潜在使用障碍来识别未充分利用的数据（见图 14.12）。

以本章所提方法提取数据集，使数据提供者能够了解哪些数据集在研究中的使用方面创造最多价值且影响最大。数据提供者随后可以把资源专门聚焦于这些表现最佳的数据集，例如优化这些数据集的上市时间。这反过来确保了数据驱动的数据提供，从而改进从数据中传播洞见。

#fig("14.12", image("../figures/fig14.12.svg", width: 66%), [基于所取得成果的价值主张（来源：作者自行绘制）])

与这方面相关，热门数据集可根据其使用情况加以推广。如果数据提供者发现某些数据集在某一领域被普遍使用（这是目前无法结构化获得的一条信息），那么来到 RDC 的新研究者（如博士研究生）可以获得关于其他研究者如何利用所涉数据的指南。在检索和引用研究论文时，使用学术搜索引擎是常见做法。然而，由于数据引用的非结构化性质，这些引擎往往未能识别研究论文中的数据使用。本用例为以类似方式可检索的数据使用提供了一条途径。

把推广热门数据集再推进一步，通过额外考虑研究者特征向研究者推荐定制数据集是有可能的。由于通常只有注册研究者在 RDC 才能获得数据访问权限，有关先前研究、合著者和感兴趣领域的信息往往为 RDC 所掌握。这允许以在线零售商的方式提供定制推荐。推荐可以采取如下形式：“像您这样的研究者经常使用数据集 X”，或“您是否考虑过也使用数据集 Y，因为它常与数据集 X 一起使用？”

如果 RDC 发现若干数据集经常一起使用，它们可以精简提供流程，一步授予对经常共同使用的数据集的访问权限。这可以消除使用障碍，并减少需要申请或注册两次的研究者以及数据提供者的管理开销，而提供者自身则能减少行政工作。

与上文所述推广热门数据集的潜力类似，使用障碍也可以被识别出来以推广未充分利用的数据。结合数据提供者员工的隐性知识，度量数据影响有助于识别未充分利用的数据。在某个据认为有价值的数据集在研究中使用很少的情况下，这可能是有意义的。此时 RDC 员工可以理解、调查并消除使用障碍，例如联系那些成功发表过使用所涉数据集之研究成果的研究者。

综上所述，上述价值主张展示了数据提供者根据实际的数据驱动反馈来定制其数据提供的潜力。中央银行与国家统计机构可以在以下方面精简研究数据提供：(i) 通过在数据使用基础上优化流程来降低成本；(ii) 通过优化可用性来提升数据影响。基于这些价值主张，下一步将纳入更大的研究论文语料库，并在其他 RDC 实施该流水线，以利用 LLM 的潜力，借助诸如本工作所提的自动提取流水线进行价值驱动的研究产出度量。

== 14.8　结论

追踪研究中的数据集使用对数据提供者与研究者都很有价值，使影响评估和系统探索数据引用模式成为可能。然而，学术论文中的数据集提及在很大程度上仍然是非结构化的，限制了它们用于此类分析。NLP 的近期进展，特别是大语言模型（LLM），提供了一条前进之路。

我们提出了一条使用 GPT-3.5 从研究论文中提取数据集引用的检索增强生成（RAG）流水线，并在人工标注样本上评估其性能。我们的发现表明，虽然召回率很有前景——特别是对于具有预定义同义词的知名数据集——但由于字符串匹配评估的挑战，变异性仍然存在。尽管如此，该方法相比人工追踪提供了实用的改进，为支持数据影响评估提供了一个可扩展的预筛选工具。

实施成本相对较低，我们的分析表明，页面级的输入结构有效地平衡了成本与准确性。此外，随着 LLM 的持续演进，模型性能与上下文窗口大小预计将得到改善，从而增强该方法的可行性。

我们的方法可以转移到其他对数据集追踪感兴趣的机构，并可以适配不同的 LLM，包括用于处理机密文本的本地部署模型。未来的发展可扩展该流水线，把数据集引用追踪整合进更广泛的研究评估框架，改进研究数据中心的数据可发现性与战略性数据管理。

#block[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #text(size: 9pt, fill: luma(70))[
    *致谢*　我们谨向 Shir Frank、Kilian Graef 与 Caspar Schauhoff 表示感谢，他们提供了出色的学生研究支持；同时感谢 Carolin Schaaff 进行修订。
  ]
]

== 附录　提示词

本附录给出流水线所用的三段提示词原文（英文）。

#block(width: 100%, fill: luma(247), stroke: (left: 2.2pt + accent2), inset: (left: 10pt, right: 9pt, top: 7pt, bottom: 7pt), radius: 2pt)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
  #text(size: 8.6pt, font: ("DejaVu Sans Mono", "Consolas", "Noto Sans SC"))[
    *Final prompt used*

    A dataset is a collection of structured or unstructured data that is organized and grouped together for a specific purpose. It typically consists of multiple data points or observations related to a particular topic or subject. A dataset can include various types of information such as numerical values, text, images, audio, video, or any other form of data. It is often used in the context of data analysis, machine learning, and statistical research, where the data is utilized to extract insights, train models, or draw conclusions. Datasets can be generated through various means, including surveys, experiments, observations, or by gathering existing data from different sources.

    The text after the empty lines is a scientific paper excerpt.

    According to the definition on the first line, search for any mentions of datasets or data-sources used in the paper's research.

    If you find any, please compile a list of all mentioned datasets in this excerpt.

    If there aren't any, please reply with 'None'.
  ]
]

#block(width: 100%, fill: luma(247), stroke: (left: 2.2pt + accent2), inset: (left: 10pt, right: 9pt, top: 7pt, bottom: 7pt), radius: 2pt)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
  #text(size: 8.6pt, font: ("DejaVu Sans Mono", "Consolas", "Noto Sans SC"))[
    *Consolidation prompt*

    You will be provided one or more lists of datasets. Each new list starts with '=>'.

    You need to combine all the lists into a single one by removing redundant entries. Delimit the final list with simple '-' bullet points.
  ]
]

#block(width: 100%, fill: luma(247), stroke: (left: 2.2pt + accent2), inset: (left: 10pt, right: 9pt, top: 7pt, bottom: 7pt), radius: 2pt)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
  #text(size: 8.6pt, font: ("DejaVu Sans Mono", "Consolas", "Noto Sans SC"))[
    *Recall prompt*

    ''You will be provided with text delimited by triple quotes that is supposed to be a list of datasets. Check if the following true datasets are directly contained in the answer:

    For each of these true datasets perform the following steps:

    1 - Restate the true dataset
    2 - Write 'yes' if the true dataset is mentioned in the answer, otherwise write 'no'

    Finally, provide a count of how many 'yes' findings there are. Provide this count as {"count":\<insert count here\>}"
  ]
]

#refs((
  [S. Bender, J. Blaschke, C. Hirsch, A practical use case: lesson learned from social science research data centers. Harvard Data Sci. Rev. (2024). https://doi.org/10.1162/99608f92.8a2f4507],
  [BIS, Project Gaia – Enabling climate risk analysis using generative AI. Bank for International Settlements (BIS) Innovation Hub (2024). https://www.bis.org/publ/othp84.pdf],
  [S. Blank, A. Lipponer, C.-J. Schild, D. Scholz, Microdatabase Direct Investment (MiDi)—A full survey of German inward and outward investment. Ger. Econ. Rev. 21(3), 273–311 (2020)],
  [K. Boland, F. Krüger, Distant supervision for silver label generation of software mentions in social scientific publications, in _BIRNDL\@SIGIR_ (2019), pp. 15–27],
  [C.M. Buch, J. Kleinert, A. Lipponer, F. Toubal, R. Baldwin, Determinants and effects of foreign direct investment: evidence from German firm-level data. Econ. Policy 20(41), 52–110 (2005)],
  [P. Bundi, V. Pattyn, Trust, but verify? Understanding citizen attitudes toward evidence-informed policy making. Public Adm. 101(4), 1227–1246 (2023)],
  [C. Burr, D. Leslie, Ethical assurance: a practical approach to the responsible design, development, and deployment of data-driven technologies. AI Ethics 3(1), 73–98 (2023)],
  [D. Card, R. Chetty, M.S. Feldstein, E. Saez, Expanding access to administrative data for research in the United States, in _American Economic Association, Ten Years and Beyond: Economists Answer NSF's Call for Long-Term Research Agendas_ (2010)],
  [H. Chen, X. Luo, An automatic literature knowledge graph and reasoning network modeling framework based on ontology and natural language processing. Adv. Eng. Inf. 42, 100959 (2019)],
  [V. Cologna, N.G. Mede, S. Berger, J. Besley, C. Brick, M. Joubert, E.W. Maibach, S. Mihelj, N. Oreskes, M.S. Schäfer, et al., Trust in scientists and their role in society across 68 countries. Nat. Hum. Behav. 9(4), 1–18 (2025). https://pubmed.ncbi.nlm.nih.gov/39833424/],
  [K. Crawford, _The Atlas of AI: Power, Politics, and the Planetary Costs of Artificial Intelligence_ (Yale University Press, New Haven, 2021)],
  [M.M. Dagli, Y. Ghenbot, H.S. Ahmad, D. Chauhan, R. Turlip, P. Wang, W.C. Welch, A.K. Ozturk, J.W. Yoon, Development and validation of a novel AI framework using NLP with LLM integration for relevant clinical data extraction through automated chart review. Sci. Rep. 14(1), 26783 (2024)],
  [A. Dimmelmeier, H. Doll, M. Schierholz, E. Kormanyos, M. Fehr, B. Ma, J. Beck, A. Fraser, F. Kreuter, Informing climate risk analysis using textual information—A research agenda, in _Proceedings of the 1st Workshop on Natural Language Processing Meets Climate Change (ClimateNLP 2024)_ (2024), pp. 12–26],
  [M. Färber, A. Albers, F. Schüber, Identifying used methods and datasets in scientific publications, in _SDU\@AAAI_ (2021)],
  [Federal Data Strategy, Data ethics framework (2020). https://resources.data.gov/assets/documents/fds-data-ethics-framework.pdf],
  [A. Felländer, J. Rebane, S. Larsson, M. Wiggberg, F. Heintz, Achieving a data-driven risk assessment methodology for ethical AI. Digit. Soc. 1(2), 13 (2022)],
  [A. Gemelli, E. Vivoli, S. Marinai, CTE: a dataset for contextualized table extraction (2023). https://arxiv.org/abs/2302.01451],
  [R. Hausen, H. Azarbonyad, Discovering data sets through machine learning: an ensemble approach to uncovering the prevalence of government-funded data sets. Harvard Data Sci. Rev. (2024). https://doi.org/10.1162/99608f92.18df5545],
  [Y. Hou, C. Jochim, M. Gleize, F. Bonin, D. Ganguly, Identification of tasks, datasets, evaluation metrics, and numeric scores for scientific leaderboards construction (2019). https://arxiv.org/abs/1906.09317],
  [H. Houngbo, R.E. Mercer, Method mention extraction from scientific research papers, in _Proceedings of COLING 2012_ (2012), pp. 1211–1222],
  [D. Ikeda, K. Nagamizo, Y. Taniguchi, Automatic identification of dataset names in scholarly articles of various disciplines. Int. J. Inst. Res. Manage. 4(1), 17–30 (2020)],
  [S. Joseph, T.M. Kolade, O. Obioha Val, O.O. Adebiyi, O.S. Ogungbemi, O.O. Olaniyi, AI-powered information governance: Balancing automation and human oversight for optimal organization productivity. Asian J. Res. Comput. Sci. 17(10), 110–131 (2024)],
  [S. Kumar, T. Ghosal, A. Ekbal, Dataquest: an approach to automatically extract dataset mentions from scientific papers, in _Towards Open and Trustworthy Digital Societies: 23rd International Conference on Asia-Pacific Digital Libraries, ICADL 2021_ (Springer, Berlin, 2021), pp. 43–53],
  [J. Lane, A. Spector, M. Stebbins, An invisible hand for creating public value from data. Harvard Data Sci. Rev. (2024). https://doi.org/10.1162/99608f92.03719804],
  [A. Lipponer, Microdatabase direct investment—MiDi. A brief guide. Technical report, Bundesbank working paper, Frankfurt (2006). https://www.bundesbank.de/resource/blob/604692/50a67498fac4bde377c1c762834dc247/mL/2011-midi-documentation-data.pdf],
  [Y. Luan, Information extraction from scientific literature for method recommendation (2018). https://arxiv.org/abs/1901.00401],
  [X.-L. Meng, Data democratization: an ecosystemic contemplation and coordination. Harvard Data Sci. Rev. (2024). https://doi.org/10.1162/99608f92.f2a44cc0],
  [S. Nishio, H. Nonaka, N. Tsuchiya, A. Migita, T. Banno, T. Hayashi, H. Sakaji, T. Sakumoto, K. Watabe, Extraction of research objectives, machine learning model names, and dataset names from academic papers and analysis of their interrelationships using LLM and network analysis, in _2024 IEEE International Conference on Industrial Engineering and Engineering Management (IEEM)_ (IEEE, Piscataway, 2024), pp. 1377–1381],
  [N. Pallotta, J. Lane, J. Locklear, X. Ren, V. Robila, A. Alaeddini, Discovering data sets in unstructured corpora: discovering use and identifying new opportunities. Harvard Data Sci. Rev. (2024). https://doi.org/10.1162/99608f92.77bfa1c9],
  [L. Patiny, G. Godin, Automatic extraction of FAIR data from publications using LLM. chemRxiv Org. Chem. (2023). https://chemrxiv.org/engage/chemrxiv/article-details/656c34ab29a13c4d478b2a12],
  [M.P. Polak, D. Morgan, Extracting accurate materials data from research papers with conversational language models and prompt engineering. Nat. Commun. 15(1), 1569 (2024)],
  [L. Reynolds, K. McDonell, Prompt programming for large language models: beyond the few-shot paradigm, in _Extended Abstracts of the 2021 CHI Conference on Human Factors in Computing Systems_ (2021), pp. 1–7],
  [J. Sadowski, When data is capital: datafication, accumulation, and extraction. Big Data Soc. 6(1), 2053951718820549 (2019)],
  [T. Saier, M. Färber, unarXive: a large scholarly data set with publications' full-text, annotated in-text citations, and links to metadata. Scientometrics 125(3), 3085–3108 (2020)],
  [A.L. Smith, F. Greaves, T. Panch, Hallucination or confabulation? Neuroanatomy as metaphor in large language models. PLOS Digital Health 2(11), e0000388 (2023)],
  [K. Sostek, D.M. Russell, N. Goyal, T. Alrashed, S. Dugall, N. Noy, Discovering datasets on the web scale: challenges and recommendations for Google Dataset Search. Harvard Data Sci. Rev. (2024). https://doi.org/10.1162/99608f92.4c3e11ca],
  [X. Sun, J. Gu, H. Sun, Research progress of zero-shot learning. Appl. Intell. 51, 3600–3614 (2021)],
  [M.U. Tariq, Navigating the ethical frontier—human oversight in AI-driven decision-making system, in _Enhancing Automated Decision-Making Through AI_ (IGI Global Scientific Publishing, Hershey, 2025), pp. 425–448],
  [C. Zdawczyk, J. Lane, E. Rivers, M. Aydin, Searching for how data have been used: intuitive labels for data search and discovery. Harvard Data Sci. Rev. (2024). https://doi.org/10.1162/99608f92.f1cbbfbb],
))
