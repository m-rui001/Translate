#import "../template.typ": *

// ============================================================
//  第 4 章  官方统计中机器学习的质量维度与质量指南
// ============================================================

#chapter-head(4, [官方统计中机器学习的质量维度与质量指南], [Quality Dimensions and Quality Guidelines for Machine Learning in Official Statistics])

#block[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #text(size: 9.6pt, fill: luma(60))[
    *尤尼斯·赛达尼*（Younes Saidani）· *弗洛里安·杜姆佩特*（Florian Dumpert）\
    德国联邦统计局，德国威斯巴登 \
    电子邮箱：Younes.Saidani\@destatis.de；Florian.Dumpert\@destatis.de
  ]
]

== 4.1　引言

与其他统计提供者相比，官方统计享有特殊优待：其工作不受市场力量和盈利考量的支配，受访者在许多情况下有法律义务回答其调查，从而使统计机构能够持续收集并发布关乎公共利益主题的数据。相应地，人们期待官方统计生产高质量的数据，以履行其作为议会、政府、行政部门、社会与产业等利益相关者之可靠数据提供者的重要角色。“官方统计数据的高质量既是一种追求，也是独特的卖点”，德国第 21 届立法期统计咨询委员会的建议中如此强调。#footnote[#link("https://www.destatis.de/DE/Ueber-uns/Leitung-Organisation/Statistischer-Beirat/empfehlungen.pdf?__blob=publicationFile")[https://www.destatis.de/DE/Ueber-uns/Leitung-Organisation/Statistischer-Beirat/empfehlungen.pdf?__blob=publicationFile]，第 3 页。由作者译为英文。] 毕竟，正如德国联邦统计局前局长、欧盟统计局前总干事瓦尔特·拉德马赫（Walter Radermacher）曾说过的，“糟糕的质量会非常、非常快地侵蚀[对官方统计的]信任”。#footnote[由作者译为英文。] 因此，统计数据质量在官方统计中一直至关重要。但是，数据“高质量”究竟意味着什么？简言之，它必须合于使用。在欧洲，《统计行为准则》（CoP）（European Statistical System Committee 2017）为制度环境、统计过程和统计产出定义了 16 项关键原则，用于评估和保障统计机构的质量。《质量保证框架》（QAF）（European Statistical System Committee 2022）通过提供更详细的方法、工具与良好实践，就如何落实 CoP 中的高层次原则给出了进一步指导。

== 4.2　需要为机器学习量身定制质量指南

除其他事项外，CoP 与 QAF 明确要求官方统计“不断追求创新”（QAF 指标 7.1），以改进其产品质量。然而，这两份文件都源自并基于“传统”统计生产的要求与挑战。这带来了一个实际挑战：创新的生产方法可能与传统方法大相径庭，从而可能以三种方式降低现有质量框架的实用性：

#num-list(
  [某些质量维度可能根本不适用于新方法。],
  [它们在原则上可能适用，但在方法论细节上有所不同。],
  [新方法可能带来现有质量维度未涵盖的新挑战。]
)

因此，在采用新方法时，需要评估它们与现有官方统计质量框架的兼容性，并在需要时提供配套的质量指南。#footnote[这是官方统计中常采用的做法；例如参见 Kowarik and Six (2022) 关于大数据的获取与使用；Puts and Daas (2021) 关于机器学习的补充视角；Gootzen et al. (2023) 关于融合调查、行政与大数据；以及 Ascari et al. (2020) 关于多源统计的质量。] 机器学习（ML）正是这种“创新”的一个例子，它已从未来技术成熟为行业标准。该术语指一组方法，按照某种定义，它们与统计方法的区别在于预期用途：传统的、以研究为导向的统计往往聚焦于假设检验，而机器学习算法主要旨在最优地预测新观测的属性，通常以流程自动化为目标。诸如基于树的方法（包括随机森林与提升）、支持向量机和神经网络等机器学习方法，在分类与编码任务、错误检测与纠正以及缺失值插补方面展现出巨大潜力。因此，它们已被官方统计积极采纳并试点。然而，机器学习的采用伴随着方法论、技术和监管方面的挑战——其中包括现有官方统计质量指南能否以及如何应用于机器学习方法的问题。官方统计对机器学习质量概念的进一步发展和完善及其实际实施，对于伦理问题也很重要，正如杜姆佩特等（Dumpert et al. 2025a,b）的工作所示。

== 4.3　现有官方统计质量框架有用但不够

《行为准则》中的质量原则分为三个层次：制度环境、统计过程和统计产品。其中，后两者最为相关，因为关于制度与组织因素的原则过于抽象，且不受机器学习程序使用的直接影响。统计过程原则定义了过程的管理、效率与创新方面的欧洲标准、指南与实践，它们还旨在维护和加强官方统计的公信力。统计产品原则主要关注用户需求，旨在确保统计满足欧洲机构、政府、研究组织、企业和公众的需要。表 4.1 概述了统计过程与产品的全部九项原则。

为评估现有官方统计质量框架对机器学习方法应用的实用性，我们现在转向《质量保证框架》中补充每项原则的指标，并就其与机器学习的相关性进行评价，同时指出哪些指标可能受到机器学习广泛使用的正面或负面影响。

=== 4.3.1　QAF 指标及其与机器学习的相关性

*健全的方法论*

该质量原则的全部七项指标都与机器学习方法的使用相关。第一项指标指出，所使用的方法一般必须遵循国际标准（7.1）。因此，机器学习方法的偏离必须在质量报告与方法报告中加以解释。此外，这些指标还说明，标准概念、定义与分类应统一使用，并且这些分类系统必须在国家和欧洲层面保持一致（7.2 和 7.4）。当使用机器学习方法支持分类任务时，它们应当与现有分类系统兼容，从而便利训练、验证与测试数据集的交换。此外，机器学习方法可用于支持统计登记册（如企业登记册）的定期更新（7.3），例如通过插补缺失值或使分类自动化。其余指标指出，为生产高质量统计并确保健全的方法论，必须招聘相关学科的毕业生（7.5），并且员工必须接受持续的职业培训（7.6）。此外，应与科学界保持合作以不断改进方法论（7.7）。在处理快速发展的机器学习领域时，知识获取与知识转移尤为关键。尽管机器学习方法如今正进入大学课程，但对统计机构中并非应届毕业生的员工而言，仍需开展积极培训。只有通过有针对性地招聘专家和实施大规模培训计划，才能形成高水平的机器学习能力。为促进与科学界的对话，必须分享官方统计中已经积累的经验，并在科学活动中加以讨论。

#tab("4.1", [《欧洲行为准则》中关于统计过程与统计产品的原则], {
  set text(size: 8.7pt)
  set par(leading: 0.68em)
  table(
    columns: (1.35fr, 2.65fr),
    align: left,
    stroke: (x, y) => if y == 0 { (top: 0.8pt + luma(40), bottom: 0.6pt + luma(40)) } else { (bottom: 0.35pt + luma(200)) },
    inset: (x: 5pt, y: 2.8pt),
    table.header([*原则*], [*说明*]),
    table.cell(colspan: 2, fill: luma(238))[*统计过程原则*],
    [7. 健全的方法论], [健全的方法论是高质量统计的基础。这需要适当的工具、程序与专业知识],
    [8. 适当的统计程序], [在整个统计过程中实施的适当统计程序，是高质量统计的基础],
    [9. 不过度的应答者负担], [应答负担与用户需求相称，对受访者而言不过度。统计主管机构监测应答负担，并设定随时间推移降低负担的目标],
    [10. 成本效益], [资源得到有效利用],
    table.cell(colspan: 2, fill: luma(238))[*统计产品原则*],
    [11. 相关性], [欧洲统计满足用户需求],
    [12. 准确性与可靠性], [欧洲统计准确而可靠地描绘现实],
    [13. 及时性与准时性], [欧洲统计及时、准时地发布],
    [14. 一致性与可比性], [欧洲统计在内部、跨时间保持一致，并在区域和国家之间可比；可以结合并联合使用来自不同数据源的相关数据],
    [15. 可获取性与清晰性], [欧洲统计以清晰易懂的形式呈现，以合适而便利的方式发布，在公正的基础上可获取、可使用，并附有支撑性元数据与指导],
  )
})

*适当的统计程序*

该原则的七项指标中有一项与机器学习方法直接相关：“统计过程得到常规监测，并根据需要修订”（8.3）。这包括调查与抽样计划的设计，机器学习方法可通过用于估计程序而对其产生影响。它还包括数据收集与处理的方法和程序。正是在通用统计业务流程模型（GSBPM）的这些阶段中，机器学习为提升数据质量和节省人员成本提供了巨大潜力，例如通过自动编码或插补。因此，为符合质量标准，机器学习算法必须得到恰当部署、监测，并在必要时定期修订。

*不过度的应答者负担*

六项指标中有两项与机器学习相关：受访者的负担应“限于绝对必要的范围”（9.1），包括通过“能够链接数据源的措施”（9.6）。这是机器学习方法常规应用并展现出巨大潜力的领域（例如作为价格统计中网络抓取管线的一部分）。然而，需要注意，在一些欧盟成员国（如德国），数据源的合并受《联邦统计法》条款约束（见 BStatG § 13a 与 § 6 (5)）；例如，来自可自由获取来源的数据可以与官方数据链接。

*成本效益*

该原则细分为四项指标，其中两项与机器学习的应用相关。第一，优化信息与通信技术对统计过程的生产力潜力（10.2）这一要求，为评估机器学习算法在官方统计各领域的应用提供了有力授权。第二，任何此类算法都应开发为“提高有效性与效率的标准化解决方案”（10.4），尽管取决于具体应用，这可能并不直接甚至不可能。

*相关性*

该质量原则不包含关于机器学习算法应用的直接指导。不过，它可能受到积极影响，因为机器学习方法常常使以往不可能的分析成为可能，或提高统计生产与发布的速度，从而增强其与广大公众的相关性。

*准确性与可靠性*

三项指标中有两项描述了使用机器学习方法时绝对必要的方面：源数据的评估与验证（12.1），以及抽样误差与非抽样误差的度量（12.2）。机器学习模型使用源数据进行训练，并估计出具有高预测能力的模型。源数据对感兴趣现象的代表性越好，模型预测的质量就越高。因此，使用机器学习方法时，必须特别注意评估所使用的源数据以确保结果准确。通常的做法是使用合适的指标（例如准确率与精确率）来描述和记录模型质量。

*及时性与准时性*

该原则的五项指标中有两项与机器学习相关。使用机器学习方法时，数据发布与交付（例如向欧盟统计局交付）的及时性必须继续“符合欧洲及其他国际发布标准”（13.1）。然而，除了仅仅满足现有截止期限之外，统计生产还可以加速，因为机器学习算法能够取代人工工作、自动化流程步骤，从而改善及时性。它们还常常使“具有可接受汇总精度的初步结果”能够在更早阶段发布（13.5）。例如，萨尔加多等（Salgado et al. 2023）使用梯度提升程序插补尚未收到的调查数据，从而能够对西班牙工业营业额指数给出越来越准确的早期估计。#footnote[另见本书 Barragán et al. (2025) 第 13.3.1 节。]

*一致性与可比性*

该原则及其五项指标以两种方式与机器学习方法相关：一方面，统计必须“内部一致且连贯”（14.1）；另一方面，统计还必须随时间保持可比——尤其是在发生方法论变化时（14.2）。偏离必须记录下来并提供给用户。如果机器学习方法被用作传统方法的补充或替代，就必须保持跨统计的关系，以免损害可比性。此外，此类方法论变化应当在文章或方法论文中透明地传达。

*可获取性与清晰性*

该原则的七项指标涉及数据获取和统计描述，应尽可能做到用户友好。有两项指标与机器学习方法的使用相关：必须向用户提供“正确解读和有意义的比较”所需的全部信息（15.1）。此外，方法必须透明地解释，哪怕只是简要解释。因此，机器学习算法的使用必须在质量报告和方法论文中加以说明；相应的元数据（15.5）也必须包含方法论信息。

=== 4.3.2　小结

更仔细地考察官方统计质量框架可以发现，CoP 中的若干质量原则以及 QAF 中它们的许多相应质量指标，要么可能受到机器学习方法的影响，要么可用于推导其应用的质量要求。因此，这些质量原则中的大多数都足够宽泛，能够涵盖机器学习的大多数方法论特征。然而，它们也不够具体，难以为官方统计中机器学习方法的使用提供有用的指导：统计过程原则（第 7 至 10 项）过于抽象，而统计产品原则（第 11 至 15 项）——涉及统计出版物的质量，而不是中间结果的质量，而机器学习方法最常用于生成中间结果——又过于间接。在讨论把新数据和新方法融入官方统计时可能需要的新质量标准时，德布罗等（de Broe et al. 2021）同样得出结论：“与统计学习和大数据相关的方法论质量方面，与已确立的 ESS［欧洲统计系统］产出质量维度相比，显然包含新要素。这些新要素可以视为对已确立维度的扩展，而不是完全独立的新质量维度”（同上，第 357 页）。一方面，这凸显了制定专门为机器学习量身定制的质量指南以实现恰当质量管理的必要性（另见 Julien 2020 与 Dumpert 2021）。另一方面，它表明这种新指南可以——事实上也应当——建立在现有官方统计质量框架之上：尽可能指出相关联系，在有用之处提供更多细节，并在需要之处提供扩展。本章旨在为制定此类面向官方统计中机器学习方法的新质量指南作出贡献。它基于赛达尼等（Saidani et al. 2023）此前以德文开展的协作工作。

== 4.4　面向机器学习综合质量指南的四步法

为机器学习方法建立现有质量框架的扩展是一个多步骤过程。与现有质量指南——它从高层次质量原则（在 CoP 中）出发，随后分解为质量指标，并由所谓的方法（在 QAF 中）进一步补充——类似，我们为机器学习建议如下四步结构，从抽象层面开始，然后进入具体细节：

#num-list(
  [*质量维度*：界定机器学习中“质量”的含义，即阐明这一概念及其主要组成部分；],
  [*统计过程的质量指南*：描述在机器学习开发过程中需要考虑什么，以确保沿上述维度的质量；],
  [*使用机器学习生成的统计结果的质量指标与度量*：使在开发与生产过程中能够沿上述维度对质量进行定量评价；],
  [*质量文档的标准与建议*：帮助以恰当、标准化的方式传达统计生产中使用的机器学习之质量。]
)

全部四步都是官方统计中面向机器学习的整体质量指南的必要组成部分。质量维度提供概念背景；质量指南如同检查清单，指导过程设计；质量指标为评价质量制定合适的度量。最后但同样重要的是，鉴于监管背景和日益增长的用户要求，标准化的质量文档可确保所用机器学习方法及其对统计产品质量影响的透明性。制定此类维度、指南、度量与文档需要机器学习从业者、主题统计学家和质量官员的协作。鉴于可被视为“机器学习”的方法繁多，它们必须在过于宽泛（因而无用）与过于具体（因而仅适用于某些方法）之间取得平衡。它们还必须考虑到机器学习是一个快速发展的领域，从而允许最佳实践的变化。最后但同样重要的是，理论上的思考只有在实践中付诸实施才有用；因此，确保新标准在统计机构中得到采纳至关重要——由于文化和行为障碍，其难度不可低估。#footnote[请注意，下一节中的质量维度与质量指南乍看之下可能显得琐碎。真正的挑战不在于理论思考，而在于把这些质量维度与质量指南融入实际工作、确保遵守它们并使满足程度保持透明。] 除了梳理手头任务之外，本章还描述了针对机器学习方法论特点量身定制的高层次质量维度，从而扩展了此前的建议，并讨论了与机器学习算法质量高度相关的两个交叉议题。此外，我们为每个维度贡献了一份质量指南清单。后续工作应致力于设计质量度量与标准化质量文档。

== 4.5　质量维度与指南

作为评估机器学习方法在官方统计中应用的一部分，统计机构的同事已经着手推导一套合适的质量维度（上述清单的第 1 步）。在德布罗等（de Broe et al. 2021）——也许是这类贡献中的第一项——的基础上，来自 UNECE 成员国和澳大利亚的一组国家专家在 UNECE 官方统计现代化高级别小组的框架下制定了“统计算法质量框架”（Yung et al. 2022）。在其中，他们采纳了德布罗等（2021）阐述的许多质量方面，进一步结合统计生产中“统计算法”（包括机器学习算法）的方法论特点加以充实，并提出了五个质量维度：可解释性、准确性、可复现性、及时性与成本效益。尽管这些维度涵盖了与机器学习相关的许多挑战与优势，但它们至少遗漏了一个重要主题：模型一旦训练完成并投入生产，当面临此前未预料到的条件时，它有多可靠？例如，模型从训练数据中学到的关系可能在现实世界中随时间变化。这一问题及相关问题由“稳健性”（也称“稳定性”）一词涵盖，它对机器学习方法的恰当质量评估必不可少。一旦把稳健性加入上述清单，六个质量维度就涵盖了 QAF 中与机器学习应用相关的所有指标：与健全的方法论、适当的统计程序和不过度的应答者负担相关的指标，可以归入准确性、稳健性、可解释性与可复现性维度；准确性与可靠性中的相关指标拆分为准确性与稳健性两个维度，后者还涵盖一致性与可比性；可获取性与清晰性关系到可复现性与可解释性维度；及时性与准时性以及成本效益则保留为同名维度。

表 4.2 总结了六个质量维度，并给出非常简短的描述。此外，它按抽象程度递增排列这些维度：准确性与（部分）稳健性关注单个预测，而成本效益则在业务流程层面评估。下文逐一简要详细讨论每个质量维度，并附上一份质量指南清单（上述清单的第 2 步）。虽然质量维度是对 Yung et al. (2022) 维度的自然扩展，但质量指南是从零开始、由主题专家与方法专家共同协作制定的。它们最初发表于 Saidani et al. (2023)，此后又得到进一步发展。在汇编质量指南时，作者面临以下相互竞争的目标：一方面，全面的质量保证最好通过多样而详细的质量指南来实现；另一方面，过多的指南会限制实用性，也可能影响接受度。这一冲突最终通过数量适中、限于核心事项的质量指南得以解决。在发布之前，修订后的质量指南还由主题专家就其适用性进行了测试。在德国官方统计中，由此产生的指南原则上已被确立为具有约束力：每当机器学习将用于官方统计生产时，由相应的主题部门决定应满足其中哪些指南。

#tab("4.2", [机器学习的质量维度（概要）], {
  set text(size: 8.8pt)
  set par(leading: 0.68em)
  table(
    columns: (1.15fr, 2.0fr, 1.15fr),
    align: (left, left, left),
    stroke: (x, y) => if y == 0 { (top: 0.8pt + luma(40), bottom: 0.6pt + luma(40)) } else { (bottom: 0.35pt + luma(200)) },
    inset: (x: 5pt, y: 2.8pt),
    table.header([*维度*], [*描述*], [*抽象层次*]),
    [准确性], [现象得到正确描述], [预测],
    [稳健性], [尽管存在小扰动，仍得到稳定但有用的结果], [预测、模型],
    [可解释性], [理解结果如何生成], [预测、模型],
    [可复现性], [完全一致地再现结果], [IT 基础设施],
    [及时性与准时性], [准时交付最新的结果], [IT 基础设施、业务流程],
    [成本效益], [成本适当], [业务流程],
  )
})

=== 4.5.1　准确性

准确性是统计产出正确描述所测量现象的程度，即把估计与真值之间以合适方式度量的距离最小化。因此，准确性不是一个非此即彼的标准；需要多少准确性取决于具体用例。在监督学习中，用于评估准确性的指标取决于所观察的现象，特别是目标是分类还是回归。哪个指标被认为对模型选择最相关，同样取决于用例，并且是由主题专家作出的决定。无论如何，准确性不应仅作为一个点估计来报告，还应伴随不确定性度量，例如置信区间。#footnote[关于这一方法的讨论，参见本书 Schulz-Kümpel et al. (2025)。] 此外，模型准确性还应考虑训练、验证与测试数据集中的不确定性或偏差。因此，确保高质量的训练数据对于准确的机器学习模型至关重要。最后，除平均结果之外，某些子群可能特别受关注（例如不同规模的企业、经济部门、有影响力的数据点、具有公共或政治利益的实体、行政区域和年龄组）。在这种情况下，不仅应在汇总层面报告准确性，还应针对这些相关子群报告准确性（表 4.3）。

#tab("4.3", [准确性维度的质量指南], {
  set text(size: 8.7pt)
  set par(leading: 0.68em)
  table(
    columns: (1.7em, 1fr),
    align: (left, left),
    stroke: (x, y) => if y == 0 { (top: 0.8pt + luma(40), bottom: 0.6pt + luma(40)) } else { (bottom: 0.35pt + luma(200)) },
    inset: (x: 5pt, y: 2.8pt),
    table.header([*编号*], [*指南*]),
    [*A1*], [机器学习方法在统计与机器学习方面遵循标准科学方法论。所用方法论已记录（包括选择特定方法的理由），并与目标受众沟通],
    [*A2*], [在开发过程中分析和评估了训练数据的适用性与质量],
    [*A3*], [由主题专家确定用于机器学习模型优化与选择的相关准确性指标],
    [*A4*], [报告了所有相关指标，并附有合适的不确定性估计],
    [*A5*], [由主题专家指定相关子群；对这些子群评估准确性指标，并检查系统性预测误差],
    [*A6*], [在模型选择过程中，透明地传达了入围模型的性能],
  )
})

=== 4.5.2　稳健性

稳健性是模型在环境发生小扰动时产生稳定（但有用）结果的程度——扰动可能是数据中的离群值、分布变化、模型假设被违反、所观察现象随时间的结构变化（概念漂移）或超参数的不同选择。特别是，如果模型使用多年，概念漂移几乎肯定是一个问题，可以通过定期重新训练或实施漂移检测机制来处理。但是，在小扰动下，哪些“结果”（即哪些量）应当稳定？可能的候选包括特定预测（例如对有影响力的数据点）、模型系数（例如线性模型的系数）、准确性指标（例如分类问题中所有类别或某些类别的 F1 分数），或统计生产流程下游产生的汇总值（例如按行业划分的总收入、按企业类型划分的出口量）。后者在几乎一切情况下似乎最为相关，但处理步骤众多——通常使用可能由自动接口连接也可能没有连接的不同工具执行——使得在这一层面评估稳健性非常困难。在实践中，最可行且最有用的方法是在模拟的不利情景下评估准确性指标的稳定性（表 4.4）。

#tab("4.4", [稳健性维度的质量指南], {
  set text(size: 8.7pt)
  set par(leading: 0.68em)
  table(
    columns: (1.7em, 1fr),
    align: (left, left),
    stroke: (x, y) => if y == 0 { (top: 0.8pt + luma(40), bottom: 0.6pt + luma(40)) } else { (bottom: 0.35pt + luma(200)) },
    inset: (x: 5pt, y: 2.8pt),
    table.header([*编号*], [*指南*]),
    [*R1*], [界定了稳健性分析的期望对象：具体预测、模型系数、准确性指标或目标变量的汇总值],
    [*R2*], [把稳健的机器学习方法作为候选模型加以考虑],
    [*R3*], [分析故意操纵或加入严重错误数据点的影响；采用合适的重采样程序],
    [*R4*], [分析违反模型假设以及不同超参数选择的影响],
    [*R5*], [评估概念漂移的风险；若相关，实施检测概念漂移的程序],
  )
})

=== 4.5.3　可解释性

可解释性是理解算法使用哪些关系作出预测的能力，即能够展示输入变量与输出变量之间的（可能是局部的）关系——换言之，输出是根据哪种关系生成的。按此定义，作为事后可解释性#footnote[另见本书 Dandl et al. (2025)。] 的可解释性，在面对关于人工智能系统使用的新法律与法规（欧洲《人工智能法案》）#footnote[另见本书 Krög (2025)。] 时正变得越来越相关。

独立于这些法规，可解释模型更受青睐，因为它们通常能增强用户信任，并使开发者更容易发现设定错误。除事后可解释性之外，利普顿（Lipton 2018）把可解释性概念扩展到包括可分解性与算法透明性。当模型组件具有直观含义时，就具备可分解性。这尤其适用于特征及其（估计的）参数，前提是某个程序中确实存在这种关系。另一方面，当算法的行为可以很好地从技术角度（而非内容角度）加以描述时——例如基于收敛或最优性准则——就具备算法透明性（表 4.5）。

#tab("4.5", [可解释性维度的质量指南], {
  set text(size: 8.7pt)
  set par(leading: 0.68em)
  table(
    columns: (1.7em, 1fr),
    align: (left, left),
    stroke: (x, y) => if y == 0 { (top: 0.8pt + luma(40), bottom: 0.6pt + luma(40)) } else { (bottom: 0.35pt + luma(200)) },
    inset: (x: 5pt, y: 2.8pt),
    table.header([*编号*], [*指南*]),
    [*E1*], [确定了期望的可解释性水平——特别是是否需要可分解性、算法透明性或结果的可解释性，以及给定统计的法律状况是否产生额外要求],
    [*E2*], [在预选合适的机器学习方法之后，就其可解释性对这些方法进行评估。随后只使用满足上述界定要求的机器学习方法。如果两个模型产生（近似）相似的结果，则使用更可解释的模型],
    [*E3*], [必要时开展事后可解释性分析],
  )
})

=== 4.5.4　可复现性

可复现性是在模型训练、选择与应用中使用相同数据和相同代码时获得相同结果的能力。在实践中，这通过为特定应用——或者更好的是，作为所有用例的标准程序——对数据、代码和库进行版本管理、记录与归档来实现。可复现性确保对官方统计的信任，并保证行政活动的可审计性。结果的可复现性也许是这里提到的质量维度中最自然的一个：如果一种程序不能让统计学家用完全相同的先前数据和相同代码复现先前的结果，那他还能拿这种程序做什么呢？显然，这样的程序将是任意的。然而，实际挑战往往在于能够在任何给定时间重现那些确切条件（表 4.6）。

#tab("4.6", [可复现性维度的质量指南], {
  set text(size: 8.7pt)
  set par(leading: 0.68em)
  table(
    columns: (1.7em, 1fr),
    align: (left, left),
    stroke: (x, y) => if y == 0 { (top: 0.8pt + luma(40), bottom: 0.6pt + luma(40)) } else { (bottom: 0.35pt + luma(200)) },
    inset: (x: 5pt, y: 2.8pt),
    table.header([*编号*], [*指南*]),
    [*P1*], [分析中使用的所有数据与代码文件均以可检索格式存储。若删除期限限制归档，则予以记录],
    [*P2*], [确保归档数据保持不变],
    [*P3*], [明确并记录未来对数据与代码文件的访问权限，设置合适的访问许可（考虑所有必要的法律要求与安全级别）],
    [*P4*], [提供数据集说明，其中除其他事项外，精确定义并记录数据范围。提供描述数据集中信息与变量的代码手册。潜在必要的附加信息（例如特殊变量定义、临时样本特征）也已记录],
    [*P5*], [以书面形式记录所用软件，并存储所用包、模块或库的信息。记录版本。若版本与最新版本不同，则说明理由并记录。代码文件包含创建时间与作者信息],
    [*P6*], [所有代码块均充分注释，以便能够追踪所有步骤——即代码对数据的输入、输出和修改。若函数或类具有特殊性质，则予以充分记录],
  )
})

=== 4.5.5　及时性与准时性

及时性与准时性描述在规定时间范围内设计、训练和应用机器学习算法并发布最新结果的能力。显然，如果机器学习程序不能及时可用，它就无法实现其目的（至少在短期内），从而不提供附加值。同时，确保有足够时间用于（重新）训练也很重要（包括评估训练数据质量、准备训练/验证/测试数据材料、选择变量与模型、估计最终质量度量等）。快速临时的“解决方案”通常不适合生产。最后，必须能够在为此分配的时间内应用所生成的机器学习模型，即生成预测——如果需要例如按月生产短期统计，耗时数天的计算过程可能会成问题（表 4.7）。

#tab("4.7", [及时性与准时性维度的质量指南], {
  set text(size: 8.7pt)
  set par(leading: 0.68em)
  table(
    columns: (1.7em, 1fr),
    align: (left, left),
    stroke: (x, y) => if y == 0 { (top: 0.8pt + luma(40), bottom: 0.6pt + luma(40)) } else { (bottom: 0.35pt + luma(200)) },
    inset: (x: 5pt, y: 2.8pt),
    table.header([*编号*], [*指南*]),
    [*T1*], [为机器学习方法的设计、开发与实施安排了足够时间],
    [*T2*], [为数据获取与数据准备安排了足够时间],
    [*T3*], [测量并安排了所开发机器学习应用投入生产的（可能更长的）前置时间],
  )
})

=== 4.5.6　成本效益

成本效益描述相对于上述质量维度的实施成本。因此，在固定的准确性、稳健性、可解释性、可复现性、及时性与准时性下，更低的成本意味着更好的成本效益（表 4.8）。

#tab("4.8", [成本效益维度的质量指南], {
  set text(size: 8.7pt)
  set par(leading: 0.68em)
  table(
    columns: (1.7em, 1fr),
    align: (left, left),
    stroke: (x, y) => if y == 0 { (top: 0.8pt + luma(40), bottom: 0.6pt + luma(40)) } else { (bottom: 0.35pt + luma(200)) },
    inset: (x: 5pt, y: 2.8pt),
    table.header([*编号*], [*指南*]),
    [*C1*], [系统收集并记录了机器学习应用的需求],
    [*C2*], [在开始前评估项目的可行性。如果满足需求的前景较低，或难以评估，则开展可行性研究（例如用例、概念验证），测试机器学习应用的关键特征],
    [*C3*], [进行盈利预测。估计预期支出（时间、人员、其他资源），并与预期收益比较],
    [*C4*], [在应用实施后进行事后成本效益分析。确定实际成本，并与实现的收益比较],
  )
})

== 4.6　交叉议题

最后但同样重要的是，有两个交叉主题本身不是质量维度，但仍与上述六个维度密切相关：公平性——机器学习模型是否对相关子群产生“公平”的结果——以及机器学习运维（MLOps），它是一组技术标准，在实践中对于以时间和成本高效的方式实现许多质量要求是必要的。

=== 4.6.1　公平性

统计程序的公平性指算法决策或分类可能对所调查的个人或行政单位产生的影响。在官方统计语境中，这种影响通常是间接的，例如通过基于已发布数据的政治决策。#footnote[关于官方统计中机器学习的公平性，另见本书 Schenk et al. (2025)。] 除了诸如训练数据质量之类的一般考虑——如果训练数据已经包含结构性偏差，无论估计准确性如何，机器学习模型都可能学到虚假的相关性（Mehrabi et al. 2022）——机器学习程序的准确性也可能对公平性产生影响，如果某些子群的统计汇总值被系统性地高估或低估。这对于在数据中代表性较低或往往位于分布边缘的子群尤其相关。为提高模型对小规模子群的准确性从而避免偏差的策略包括上采样与下采样方法、诸如 SMOTE 和 ROSE 的混合形式、利用专家反馈的主动学习、对观测加权，或使用专门针对不平衡数据优化的改进机器学习模型。在实践中，如果更简单的模型能为子群提供令人满意的估计精度，这些方法可能并非绝对必要。这可以通过计算训练模型中感兴趣子群的简单汇总值是否被（在相关程度上）低估或高估来评估。除准确性之外，公平性还与可解释性相关，因为理解子群特征对目标变量的影响使机器学习开发者能够就模型的内部运作与可靠性得出有价值的结论。例如，如果一个模型学到了得到实证研究或常识支持的多变量关系，这可能增强人们对其处理未见数据能力的信心。

=== 4.6.2　MLOps

标准化的数据处理与数据管理对质量至关重要：默认在模型训练期间输出相关质量指标及其方差的工具，极大地便利了准确性评估。如果特定测试与评估例程没有预先编程并易于获取，确保稳健性与可解释性可能极其耗时。标准化流程一旦制定，还能带来更好的及时性和更高的效率。为确保数据、代码和环境可复现，必须在整个组织内建立并使用某些程序与技术工具。旨在可靠、高效地开发、生产部署、管理、监测和维护机器学习模型的实践与流程，被统称为“机器学习运维”（MLOps）（Kreuzberger et al. 2023）。只要此类流程、工具与实践对于满足官方统计质量框架中规定的质量维度是必要的，MLOps 也就是官方统计中机器学习的基本前提。#footnote[关于 MLOps，另见本书 Avouac et al. (2025) 第 8.4 节。] 因此，在开发 IT 平台和数据管理系统时必须对 MLOps 给予充分考虑。作为 ONS-UNECE-ML-2022 项目的一部分，已收集并评估了 MLOps 系统的需求与可能的系统架构（Engdahl et al. 2022）。

== 4.7　结论

机器学习在取代分类等人工、劳动密集型任务方面具有巨大潜力。因此，机器学习（或统计）模型如今正被引入官方统计生产，常常是在以往靠硬编码规则已实现流程部分自动化的领域。然而，机器学习并非万灵药，它带有自身特有的挑战、不确定性类型和不准确来源。因此，现有质量框架无法不加进一步说明地直接应用。本章旨在为制定量身定制的、面向机器学习的综合指南作出贡献，从而为这类方法在官方统计中的广泛使用铺平道路。在质量指标与质量文档标准方面还需进一步工作。随后，理论标准需要落实到日常统计生产中。

#v(0.4em)
#block[
  #set par(first-line-indent: 0pt, leading: 0.8em)
  #text(size: 9.3pt, fill: luma(55))[
    *致谢*　本章部分基于作者此前以德文开展的工作，该工作由作者与 Christian Borgs、Alexander Brand、Andreas Nickl、Alexandra Rittmann、Johannes Rohde、Christian Salwiczek、Nina Storfinger 和 Selina Straub 合作完成，并发表于 Saidani et al. (2023)。
  ]
]

#refs((
  [G. Ascari, K. Blix, G. Brancato, T. Burg, A. McCourt, A. van Delden, D. Krapavickaite, N. Ploug, S. Scholtus, P. Stoltze, T. de Waal, L.-C. Zhang, Quality of multisource statistics – the KOMUSO project. Survey Stat. 81, 36–51 (2020)],
  [R. Avouac, T. Faria, F. Comte, A cloud-native data science platform for official statistics, in _Foundations and Advances of Machine Learning in Official Statistics_, ed. by F. Dumpert, Chap. 8 (Springer, Berlin, 2025)],
  [S. Barragán, A. Pérez-Bote, C. Sáez, D. Salgado, L. Sanguiao-Sande, Streamlining business functions in official statistical production with machine learning, in _Foundations and Advances of Machine Learning in Official Statistics_, ed. by F. Dumpert, Chap. 13 (Springer, Berlin, 2025)],
  [S. Dandl, B. Bischl, L. Bothmann, Interpretable machine learning for official statistics, in _Foundations and Advances of Machine Learning in Official Statistics_, ed. by F. Dumpert, Chap. 5 (Springer, Berlin, 2025)],
  [S. de Broe, P. Struijs, P. Daas, A. van Delden, J. Burger, J. van den Brakel, O. ten Bosch, K. Zeelenberg, W. Ypma, Updating the paradigm of official statistics: new quality criteria for integrating new data and methods in official statistics. Stat. J. IAOS 37(1), 343–360 (2021)],
  [F. Dumpert, Machine Learning in der amtlichen Statistik – Ergebnisse und Bewertung eines internationalen Projekts. WISTA Wirtschaft und Statistik 73(4), 53–63 (2021)],
  [F. Dumpert, J. Reichel, E. Oertel, H. Leerhoff, C. Salwiczek, Ethische Fragen beim Einsatz von KI/ML in der Produktion amtlicher Statistiken – Teil 1: Identifikation. WISTA Wirtschaft und Statistik 77(1), 15–24 (2025a)],
  [F. Dumpert, J. Reichel, E. Oertel, H. Leerhoff, C. Salwiczek, Ethische Fragen beim Einsatz von KI/ML in der Produktion amtlicher Statistiken – Teil 2: Auseinandersetzung. WISTA Wirtschaft und Statistik 77(1), 25–36 (2025b)],
  [J. Engdahl, I. Choi, E. Deeben, J. Karanka, A. Karlsson, M. Meszaros, J. Pocknee, P. Holroyd, A. Baily, Building an ML Ecosystem in Statistical Organisations (2022). https://statswiki.unece.org/display/ML/Machine+Learning+Group+2022],
  [European Statistical System Committee, European Statistics Code of Practice – revised edition 2017 (2017). https://ec.europa.eu/eurostat/documents/4031688/8971242/KS-02-18-142-EN-N.pdf],
  [European Statistical System Committee, Quality Assurance Framework of the European Statistical System, version 2.0 (2022). https://ec.europa.eu/eurostat/documents/64157/4392716/ESS-QAF-V2.0-final.pdf],
  [Y.A. Gootzen, P. Daas, A. van Delden, Quality framework for combining survey, administrative and big data for official statistics. Stat. J. IAOS 392, 439–446 (2023)],
  [C. Julien, UNECE – HLG-MOS Machine Learning Project: Project report (2020). https://statswiki.unece.org/display/ML/Machine+Learning+Project+Report],
  [A. Kowarik, M. Six, Quality guidelines for the acquisition and usage of big data with additional insights on web data, in _4th International Conference on Advanced Research Methods and Analytics (CARMA 2022)_ (Universitat Politècnica de València, Valencia, 2022)],
  [D. Kreuzberger, N. Kühl, S. Hirschl, Machine learning operations (MLOps): overview, definition, and architecture. IEEE Access 11, 31866–31879 (2023)],
  [L. Krög, Legal implications for the use of machine learning in official statistics, in _Foundations and Advances of Machine Learning in Official Statistics_, ed. by F. Dumpert, Chap. 7 (Springer, Berlin, 2025)],
  [Z.C. Lipton, The mythos of model interpretability. Commun. ACM 61(10), 36–43 (2018)],
  [N. Mehrabi, F. Morstatter, N. Saxena, K. Lerman, A. Galstyan, A survey on bias and fairness in machine learning. ACM Comput. Surveys 54(6), 1–35 (2022)],
  [M. Puts, P. Daas, Machine learning from the perspective of official statistics. Survey Stat. 84, 12–17 (2021)],
  [Y. Saidani, F. Dumpert, C. Borgs, A. Brand, A. Nickl, A. Rittmann, J. Rohde, C. Salwiczek, N. Storfinger, S. Straub, Qualitätsdimensionen maschinellen Lernens in der amtlichen Statistik. AStA Wirtschafts- und Sozialstatistisches Archiv 17(3), 253–303 (2023)],
  [D. Salgado, S. Barragán, E. Rosa-Pérez, Timeliness and accuracy with machine learning algorithms: early estimates of the industrial turnover index (2023). https://unece.org/statistics/documents/2023/05/ml2023s1spainsalgadopaperpdf],
  [P.O. Schenk, C. Kern, F. Kreuter, Fairness in machine learning for national statistical organizations, in _Foundations and Advances of Machine Learning in Official Statistics_, ed. by F. Dumpert, Chap. 6 (Springer, Berlin, 2025)],
  [H. Schulz-Kümpel, A.-L. Boulesteix, S. Fischer, R. Hornung, Challenges in resampling based performance estimation, in _Foundations and Advances of Machine Learning in Official Statistics_, ed. by F. Dumpert, Chap. 3 (Springer, Berlin, 2025)],
  [W. Yung, S.-M. Tam, B. Buelens, H. Chipman, F. Dumpert, G. Ascari, F. Rocci, J. Burger, I. Choi, A quality framework for statistical algorithms. Stat. J. IAOS 38(1), 291–308 (2022)],
))
