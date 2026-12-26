#import "../template.typ": *

= 第 18 章　新兴电池可持续性评估的多准则决策分析
#chapmeta([Laura Mesa Estrada, Martina Haase, Manuel Baumann, Tim Müller], [卡尔斯鲁厄理工学院—技术评估与系统分析研究所（ITAS），德国卡尔斯鲁厄；卡尔斯鲁厄理工学院—热能技术与安全研究所（ITES），德国卡尔斯鲁厄], [MCDA；可持续性；能源；技术；电池])


== 18.1 引言

可持续性这一概念的起源通常与《布伦特兰报告》以及1992年里约热内卢“环境与发展”会议提出的可持续发展定义相关联：“可持续发展既满足当代人的需求，又不损害后代满足自身需求的能力。”由此，涌现出多种旨在更好地理解可持续性的概念，例如三重底线模型\[3\]、可持续发展目标（SDGs）\[54\]、可持续发展综合概念（ICoS）\[32\]等。

然而，在特定背景下定义和评估可持续性是一项艰巨的任务。考虑不同维度和视角，会导致目标相互冲突，进而难以选出最佳方案。在电池领域，开发和实施可持续技术尤其受到材料可获得性（资源及其地理位置）、经济可行性和技术成熟度等因素的制约。

除了技术经济因素之外，要应对这些挑战，还需要能够全面分析可持续性问题，并支持相关利益相关方（例如研究人员、技术开发者和政策制定者）展开讨论与互动的方法。多准则决策分析（MCDA）方法具有灵活性，并能将利益相关方纳入决策过程，因此是评估不同背景下可持续性的适用工具。开展MCDA可持续性评估的过程，对可持续性准则和指标的识别、MCDA方法的选择，以及利益相关方的识别与参与方式都有重要影响。本章旨在概述MCDA方法及其在新兴电池可持续性评估中的应用方式。首先，介绍MCDA可持续性评估中的重要概念；随后回顾电池储能领域的MCDA研究；接着以钠离子电池正极材料选择为例，展示PROMETHEE II的应用；然后围绕方法及其含义讨论研究结果；最后总结并展望新兴储能技术可持续性评估中的MCDA应用。

== 18.2 用于可持续性评估的MCDA

多准则决策分析（MCDA）是一种支持决策过程的技术，通过采用相关且通常相互冲突的准则，对潜在方案或备选方案进行比较。MCDA过程通常包括以下步骤：识别并邀请利益相关方参与、界定问题、选择准则（和指标）、确定备选方案、建立偏好模型（准则赋权与聚合）、比较和评估备选方案、开展敏感性/稳健性分析，以及解决问题\[21\]。

在可持续性评估中应用MCDA方法面临三项主要挑战：利益相关方整合、可持续性准则和指标的选择，以及MCDA方法的选择。下文将对这些挑战作简要说明。

=== 18.2.1 利益相关方整合

识别相关且多元的利益相关方并使其参与，对于MCDA可持续性评估至关重要。从界定问题和识别可持续性议题，到评估结果，都应让利益相关方参与模型构建\[33\]。实践中，这种做法也存在一些缺点，因为它需要投入大量资源，例如时间、人力和资金。因此，实际应用或模型中常常只能通过不同形式的赋权来有限地整合利益相关方；具体形式也取决于可用资源，例如研讨会、在线调查和访谈。

=== 18.2.2 可持续性准则与指标

MCDA方法一般应用指南指出，准则/指标应当明确、全面、可操作且易于理解\[31\]。在可持续性评估中，它们还应体现所采用的可持续性概念（例如三重底线模型），以及与研究对象相关的可持续性议题\[4, 22, 48\]。在这一环节，利益相关方的参与有助于推动并强化可持续性议题识别过程。还应考虑可持续性评估中准则/指标的性质。建议将生命周期视角纳入其中，“以免将某一阶段的负面影响转移至另一阶段”\[12\]。

=== 18.2.3 MCDA方法的选择

本小节分为两部分。第一部分概述MCDA方法，并详细介绍三种入选方法，以说明它们的能力和差异。第二部分介绍开展可持续性评估对MCDA方法的要求，并简要比较这三种方法在满足这些要求方面的表现。

=== 18.2.4 MCDA方法的分类

MCDA方法可分为多目标决策（MODM）、多属性决策（MADM），以及MODM与MADM的组合方法\[35\]。MADM方法可分为：（i）基本方法（例如加权和法）；（ii）单一综合准则法（例如TOPSIS、AHP）；（iii）超越关系法（例如PROMETHEE、ELECTRE）；以及（iv）混合方法\[23\]。这些方法各有优缺点，其应用取决于决策问题以及可用信息的类型\[35\]。例如，Cinelli、Kadzinski、Gonzalez和Roman\[13\]，以及Wątróbski、Jankowski、Ziemba、Karczmarczyk和Zioło\[56\]提出了“指南”，帮助用户依据准则结构（扁平或层级）、处理缺失信息的能力以及易用性等类别，选择最合适的方法。下文简要介绍三种在能源管理领域常用的方法：WSM、TOPSIS和PROMETHEE。

=== 18.2.5 WSM

加权和法（WSM）是一种根据偏好将准则值组合为每个备选方案排序值的方法。其主要优点在于简单性，使没有背景知识的利益相关者也能理解排序是如何得到的。WSM 要求准则值无量纲且具有可比尺度，因此通常对归一化后的准则值进行操作，用归一化偏好值对其加权并求和：

#diseq[$ R_j = sum w_i dot N_i (C_i) quad "for" i $]

其中，#emph[R]ⱼ 是备选方案 #emph[j] 的排序值，#emph[w]ᵢ 是准则 #emph[i] 的归一化权重，#emph[C]ᵢ 是准则 #emph[i] 的归一化准则值。归一化准则值必须是效益导向的，即数值越高越好。若情况并非如此，例如成本类准则，则可通过相应的归一化实现。

WSM 之所以常被选用，是因为它直观明了，易于被利益相关者自然接受。

=== 18.2.6 TOPSIS

逼近理想解排序法（TOPSIS）首先对输入数据进行归一化和加权 \[10\]。利用归一化和加权后的输入数据，可将不同备选方案视为依据所选准则确定的点。此外，还计算两个理论点：一个对应所有考虑备选方案中各类别最佳值的点（理论最优备选方案），以及一个对应所有备选方案中最差值的点（理论最差备选方案）。采用 TOPSIS 时，最佳备选方案分别基于与理论最优备选方案的最短欧氏距离和与理论最差备选方案的最远欧氏距离来计算（参见 Hwang 和 Yoon \[28\] 以及 García-Cascales 和 Lamata \[18\]）。为确定某备选方案所谓的性能值 #emph[P]ᵢ，需确定上述距离并将二者相互关联：

#diseq[$ P_i = S_i^((-)) / (S_i^((+)) + S_i^((-))) $]

其中，#emph[S]ᵢ⁻ 是与理论最差备选方案的距离，#emph[S]ᵢ⁺ 是与理论最优备选方案的距离。与其他方法（如 PROMETHEE）相比，TOPSIS 所需的主观输入较少。其逻辑合理且易于理解，计算过程直接明了 \[18\]。

=== 18.2.7 PROMETHEE

PROMETHEE 系列级别高于方法包含多个版本，适用于不同的决策情境：PROMETHEE I 和 II 分别用于部分排序和完全排序，PROMETHEE III 用于区间序，PROMETHEE IV 用于连续扩展，PROMETHEE V 用于带分段约束的问题，PROMETHEE VI 用于人脑表征，以及 PROMETHEE 群体决策支持系统（GDSS）用于群体决策 \[9\]。PROMETHEE 的原理基于沿每个准则对备选方案进行两两比较。这些两两比较取决于分配给每个准则的偏好函数，旨在将两个备选方案之间的差异从准则尺度转换为 0–1 的偏好程度。PROMETHEE I 利用级别高于流 Ф + 和 Ф- 提供备选方案的部分排序。Ф + 越高、Ф- 越低，所分析选项的总体排名越好。PROMETHEE II 增加了一个步骤，通过计算两种流之差来得到备选方案的完全排序（级别高于流 Ф）。与基础方法或单一综合方法相比，该方法相关的挑战或复杂性在于决策者需要付出认知努力来定义与偏好函数相关的参数。以下段落描述 PROMETHEE II 的权重确定和偏好函数选择。

PROMETHEE II 中没有确定权重的特定方法，通常使用其他方法完成这一任务。选择权重方法时的一个重要考虑是，在 PROMETHEE II 中权重表示重要性系数，即准则在决策问题中的投票权 \[11\]。

偏好函数的选择能够识别备选方案之间的偏好程度，其中 0 表示无差异，1 表示严格偏好。根据所选函数的类型，可以定义偏好阈值（p）和/或无差异阈值（q）。Q 表示可忽略的最大差异，p 表示代表完全偏好的最小差异 \[38\]。表 18.1 列出了 PROMETHEE 中的六种偏好函数。当所有准则均采用 III 型 V 形偏好函数且偏好阈值 P 取相同值时，PROMETHEE II 等价于 WSM \[19, 37\]。

#tabcap("18.1")[PROMETHEE 偏好函数 \[38\]]
#block(width: 100%, breakable: false, above: 0.15em, below: 0.35em)[
  #set text(size: 8.4pt)
  #set par(first-line-indent: 0em, justify: false, leading: 0.56em, spacing: 0.4em)
#table(
  columns: (9.76fr, 5.94fr, 5.0fr),
  stroke: 0.45pt + luma(170),
  inset: (x: 3.4pt, y: 2.7pt),
  align: left + top,
  table.header(table.cell(fill: luma(236))[#align(center)[#strong[偏好函数]]], table.cell(fill: luma(236))[#align(center)[#strong[阈值]]], table.cell(fill: luma(236))[#align(center)[#strong[图形表示]]]),
  table.cell(fill: luma(236))[#align(center)[#strong[I 型 – 常规型]]],
  [无],
  [#image("/figures/tab18_1_1.png", width: 100%)],
  table.cell(fill: luma(236))[#align(center)[#strong[II 型 – U 型]]],
  [q – 无差异],
  [#image("/figures/tab18_1_2.png", width: 100%)],
  table.cell(fill: luma(236))[#align(center)[#strong[III 型 – V 型]]],
  [p – 偏好],
  [#image("/figures/tab18_1_3.png", width: 100%)],
  table.cell(fill: luma(236))[#align(center)[#strong[IV 型 – 水平型]]],
  [q, p],
  [#image("/figures/tab18_1_4.png", width: 100%)],
  table.cell(fill: luma(236))[#align(center)[#strong[V 型 – 含无差异的 V 型（线性）]]],
  [q, p],
  [#image("/figures/tab18_1_5.png", width: 100%)],
  table.cell(fill: luma(236))[#align(center)[#strong[VI 型 – 高斯型]]],
  [S – 高斯阈值],
  [#image("/figures/tab18_1_6.png", width: 100%)]
)
]

偏好参数 P 和 Q 的选择应由决策者根据其对决策问题的认知来完成 \[51\]。然而，这通常并非易事，已有若干策略或方法被提出以在不同情境中简化这一过程，例如生命周期影响评价（LCIA）的不确定性 \[58\]，以及利用每个准则最大值与最小值之差，并进而使 p 和 q 分别等于该差值的 10–30% 和 5–15% \[34\]。

== 18.3 可持续性评估中 MCDA 方法的特性

在可持续性评估背景下，选择 MCDA 方法时有一组理想特性 \[12, 45\]：

表 18.2 给出了常用 MCDA 方法在能源技术背景下与可持续性评估理想特性相关的表现。可以看出为何级别高于方法更适合与可持续性相关的决策问题。它们能够透彻理解问题的构建方式，以准确表征决策者的偏好，并利用概率分布、模糊集和阈值等技术考虑不确定信息，因此极具价值 \[25\]。

#tabcap("18.2")[MCDA 方法在可持续性评估所需属性方面的性能 \[12, 14\]]
#block(width: 100%, breakable: false, above: 0.15em, below: 0.35em)[
  #set text(size: 8.4pt)
  #set par(first-line-indent: 0em, justify: false, leading: 0.56em, spacing: 0.4em)
#table(
  columns: (7.44fr, 13.12fr, 14.6fr, 17.65fr),
  stroke: 0.45pt + luma(170),
  inset: (x: 3.4pt, y: 2.7pt),
  align: left + top,
  table.header(table.cell(rowspan: 2)[], table.cell(colspan: 3, fill: luma(236))[#align(center)[#strong[MADM 方法]]], table.cell(fill: luma(236))[#align(center)[#strong[基本方法]]], table.cell(fill: luma(236))[#align(center)[#strong[单一综合准则]]], table.cell(fill: luma(236))[#align(center)[#strong[优序方法]]]),
  table.cell(fill: luma(236))[#align(center)[#strong[可持续性评估的属性/特征]]],
  [WSM],
  [TOPSIS],
  [PROMETHEE II],
  table.cell(fill: luma(236))[#align(center)[#strong[处理定性和定量数据]]],
  [定量],
  [定量],
  [定量、定性],
  table.cell(fill: luma(236))[#align(center)[#strong[作为重要性系数的权重]]],
  [权衡],
  [权衡],
  [相对重要性系数],
  table.cell(fill: luma(236))[#align(center)[#strong[阈值]]],
  [否],
  [否],
  [偏好、无差异],
  table.cell(fill: luma(236))[#align(center)[#strong[准则间的部分/零补偿]]],
  [完全],
  [完全],
  [零、部分],
  table.cell(fill: luma(236))[#align(center)[#strong[不确定性处理]]],
  [是],
  [是],
  [是],
  table.cell(fill: luma(236))[#align(center)[#strong[易用性]]],
  [高],
  [高],
  [中],
  table.cell(fill: luma(236))[#align(center)[#strong[软件支持与图形表示]]],
  [Definite \[30\]、MCDA KIT Tool \[43\]、diviz \[41\]],
  [Triptych、PyTOPS \[59\]、MCDA KIT Tool \[43\]、diviz \[41\]],
  [Visual PROMETHEE \[39\]、D-Sight \[27\]、MCDA KIT Tool \[43\]、diviz \[41\]]
)
]

== 18.4 MCDA 软件

MCDA 软件通过提供不同方法来支持用户的决策过程。现有多种多样的 MCDA 软件，可满足不同用户的各种需求，这些需求可能取决于可用 MCDA 方法、偏好结构化、图形表示、可用性、平台（桌面端、网站）以及同样重要的许可证类型（商业、免费）等特征。一些可用 MCDA 软件的清单可见于 Beekman \[8\]、International Society on MCDM \[29\] 以及 Weistroffer 和 Li \[57\]。商业 MCDA 软件的突出优势在于提供良好的技术支持和文档。然而，大量 MCDA 软件由科学界开发，以满足特定需求（例如特定 MCDA 方法、基于具体情境的软件），或仅仅是为了消除许可证带来的障碍。以下小节介绍可免费获取的软件 MCDA KIT 工具，该工具最初由卡尔斯鲁厄理工学院开发，用于支持核应急管理背景下的决策过程，但其最初目标是避免特定限制，并为科研与运行群体提供一个广泛适用的工具。在应用该工具的项目背景下，该工具仍在持续改进，例如通过添加特定插件来满足可持续性评估的要求。

=== 18.4.1 MCDA KIT 工具

MCDA KIT 工具是一个独立的 Java 桌面应用程序，其目标是教授并演示多种可用 MCDA 方法，并在实际运行环境中应用 MCDA。前者体现为灵活的设计，便于快速轻松地集成新方法，目前已形成较全面的方法集合。后者则带来清晰且用户友好的图形界面，以多种方式显示分析和结果。MCDA KIT 工具提供多种交互功能来编辑和分析 MCDA 任务。图 18.1 展示了一些较常见的交互操作，从左上角开始依次为排序柱状图、归一化、报告、稳定性分析、数值和直接赋权。

#figimg("18.1", [MCDA KIT 工具截图], "/figures/fig18.1.png", width: 16.2cm)

该工具采用模块化且高度通用的设计，允许组合和比较 MCDA 过程中的不同方法。已为各项任务实现了多种不同算法。权重可通过直接赋权、SMART、SWING 和 AHP（层次分析法）确定。归一化可采用多种方法，从简单的线性 min-max 函数到 Softmax 或分段线性等非线性方法。目前，聚合方法可从 WSM（加权和）、WPM（加权积）、一些投票方法、VIKOR、TOPSIS 或 PROMETHEE 中选择。按设计，可轻松添加其他算法，从而随时间扩展方法集合。

该软件还能够通过集合评估处理权重和数值中的不确定性。不确定性可定义为直方图分布，自然支持利益相关者调查，或定义为需要指定分布及其参数的概率分布。此外，该软件可生成文档，以文本形式概述输入条件、所应用的 MCDA 方法和参数、结果以及稳定性估计和潜在相关性等分析。多种导入和导出方法可连接 MS Excel 等其他工具。插件接口使第三方能够轻松添加功能。该工具还提供多种语言版本，并提供不同模式以照顾色盲用户。

== 18.5 电池领域可持续性评估中的 MCDA

电池领域已有若干 MCDA 研究，针对不同技术（不同的锂基化学体系、氧化还原液流电池或高温电池）以及从固定式到移动式的不同应用。根据具体范围，选择相应的方法和标准对电池进行评估，如表 18.3 所示。这并非旨在进行详尽综述，而是提供一些应用示例，并或许识别常见做法。所选研究应用了广泛的 MCDA 方法，主要包括补偿性方法。所选标准主要包括 LCA 指标。此外，一些研究纳入了广泛的利益相关者，而另一些研究在评估中未纳入任何利益相关者。还应牢记的一个主要因素是，所比较的技术可能具有不同的技术成熟度水平。这可能具有挑战性，因为一些技术已经经历了较大的学习曲线，而另一些技术目前才刚刚开发。考虑到这种异质性，直接比较不同研究的结果很困难。因此，无法通过单一研究确定最佳技术。

#tabcap("18.3")[电池储能领域所选 MCDA 研究概览：涵盖不同化学体系、应用、准则与利益相关者参与情况]
#block(width: 100%, breakable: false, above: 0.15em, below: 0.35em)[
  #set text(size: 7.6pt)
  #set par(first-line-indent: 0em, justify: false, leading: 0.56em, spacing: 0.4em)
#table(
  columns: (16.42fr, 23.64fr, 12.43fr, 24.0fr, 11.9fr, 21.54fr, 21.36fr),
  stroke: 0.45pt + luma(170),
  inset: (x: 2.7pt, y: 2.1pt),
  align: left + top,
  table.header(table.cell(fill: luma(236))[#align(center)[#strong[来源]]], table.cell(fill: luma(236))[#align(center)[#strong[技术/备选方案]]], table.cell(fill: luma(236))[#align(center)[#strong[应用]]], table.cell(fill: luma(236))[#align(center)[#strong[准则]]], table.cell(fill: luma(236))[#align(center)[#strong[MCDA 方法（w = 加权，a = 聚合）]]], table.cell(fill: luma(236))[#align(center)[#strong[参与的利害相关者数量与类别（参与者/类别描述）]]], table.cell(fill: luma(236))[#align(center)[#strong[结果]]]),
  table.cell(fill: luma(236))[#align(center)[#strong[Haase 等 \[24\]]]],
  [纯电动汽车（BEV）、燃料电池电动汽车（FCEV）、内燃机汽车（ICEV）],
  [电动汽车],
  [环境（LCA）、经济（总成本）、社会（国内增加值）],
  [TOPSIS (a)],
  [无],
  [在给定假设下，风电驱动的 BEV 在 2020 年和 2050 年均被评估为最可持续的选项],
  table.cell(fill: luma(236))[#align(center)[#strong[Domingues、Marques、Garcia、Freire 和 Dias \[16\]]]],
  [BEV、FCEV、ICEV、插电式混合动力（PHEV）],
  [电动汽车],
  [生命周期影响评价],
  [ELECTRE TRI (a)],
  [无],
  [只有 BEV 和 PHEV 能够达到最高等级],
  table.cell(fill: luma(236))[#align(center)[#strong[Baumann、Peters 和 Weil \[7\]]]],
  [磷酸铁锂（LFP）、磷酸铁锂/钛酸锂（LFP–LTO）、锰酸锂（LMO）、镍钴铝氧化物（NCA）和镍钴锰氧化物（NMC）],
  [公用事业规模电池储能技术：一次调频、能量时移、风电支撑、分散式电网],
  [环境（生态系统损害 DE、人体健康损害 DHH、资源可用性损害 DRA）、经济（生命周期成本 LCC）、社会（社会经济价值、接受度、监管与框架）、技术（成熟度、技术性能、技术灵活性）],
  [AHP (w)、TOPSIS (a)],
  [72 人/公民社会、监管机构、政策制定者、研究人员（大学）、市政公用事业、电网运营商、公用事业公司、RES 生产/零售、汽车行业、电池制造商、储能企业],
  [在大多数应用领域中，LIB 似乎是所评估 BESS 中最值得推荐的技术（LIB–LTO 除外，其仅适用于低 E/P 比）],
  table.cell(fill: luma(236))[#align(center)[#strong[Ma 等 \[36\]]]],
  [NaS 电池、铅酸（LA）电池、镍氢电池和锂离子电池（LIB）],
  [用于可再生能源发电站的电化学储能],
  [环境（CO₂ 强度）、经济（资本强度与运营成本）、社会（社会接受度与电力系统备用容量削减）、技术（循环寿命、能量效率和自放电率）],
  [贝叶斯 BMW (w)、TOPSIS (a)],
  [5 人/专家],
  [LIB 是最优方案],
  table.cell(fill: luma(236))[#align(center)[#strong[Albawab、Ghenai、Bettayeb 和 Janajreh \[1\]]]],
  [LA 电池、LIB、超级电容器、储氢、压缩空气储能、抽水蓄能和储热],
  [未给出],
  [环境（建设阶段的面积与材料强度、能源、CO₂ 和资本强度，生命周期温室气体排放）、经济（运营成本、当前装机容量、增长率）、社会指标（健康与安全问题）、技术：循环寿命、循环效率、额定功率下的放电时间、对移动系统的适应性、资源（比能量、比功率、能量密度）],
  [扩展 SWARA (w)/ARAS (a)],
  [3 人/专家，来自工程、储能、可持续性、能源与气候变化、可再生能源领域],
  [排序：（1）储热，（2）压缩空气，（3）LIB，（4）抽水蓄能，（5）LA 电池，（6）储氢（车载），（7）超级电容器],
  table.cell(fill: luma(236))[#align(center)[#strong[Salameh 等 \[49\]]]],
  [基于镍铁（Ni–Fe）、LIB 和 LA 电池技术、在不同放电深度（DOD）下的 PV-BES],
  [用于海水淡化厂的光伏/电池技术微电网系统],
  [SDG 7：可负担的清洁能源（往返效率、能量密度、循环次数、寿命年限、储能时长） SDG 8：体面工作和经济增长 SDG 15：陆地生物（环境影响） 经济（年平准化成本、平准化能源成本） 规模：NPV、NBAT],
  [TOPSIS、WSM、NEW（a）],
  [无],
  [在所有情形中，50% DOD 下的 PV-LIB 是最佳方案],
  table.cell(fill: luma(236))[#align(center)[#strong[Murrant 和 Radcliffe \[46\]]]],
  [电转气、分布式电池系统、与太阳能光伏及机场需求集成的电池储能、液态空气储能、与波浪能集成的电池储能，以及新建住宅开发项目中的热能储存],
  [储能项目],
  [环境协同效益 经济增长（创新）、经济可行性、提高自发自用、经济协同效益 推迟电网升级、技术可行性],
  [MAVT（w,a）],
  [18 人/地方和国家企业、学术界、社区能源团体以及 CC],
  [排名最高的项目：与太阳能光伏及机场需求集成的电池储能]
)
]

== 18.6 用例：钠离子电池早期正极材料的 MCDA 可持续性评估

本章基于钠离子电池早期正极材料筛选的示例，说明用于可持续性评估的 MCDA 过程（问题定义、标准选择、备选方案定义和偏好建模）。此处给出的假设和计算与作者在原始文献 \[6\] 中所作的一致，区别在于 MCDA 方法的应用：使用 PROMETHEE II 而非 WSM。关于所作假设、所考虑化学体系和所用数据的更多细节可见 Baumann 等 \[6\]。

=== 18.6.1 利益相关者整合

鉴于分析范围（早期正极材料筛选），选择 KIT 的材料研究人员作为相关利益相关者。他们的参与包括问题定义、标准选择以及备选方案选择阶段，但不包括标准赋权。在下文各小节中，这些人将被称为利益相关者。

=== 18.6.2 问题定义

就关键且昂贵材料的使用以及锂离子电池的高碳足迹而言，钠离子电池（SIBs）被视为有前景且可持续的锂离子电池（LIBs）替代方案 \[6\]。尽管 SIB 已有多种不同的正极活性材料（CAMs）可用，但与作为最先进技术的 LIB 用 CAMs 相比，它们被认为处于较低的技术成熟度水平（TRL）。在这些不确定性下，如何确定正在开发的最可持续正极类型并对某些电极类型进行优先级排序，成为一项挑战。

=== 18.6.3 标准选择

MCDA基于全面的自下而上筛选方法，采用三项不同标准：（1）CAM成本，（2）原材料关键性，（3）碳足迹。这些标准的选择考虑了第18.6.2节中提到的可持续性问题、文献综述以及与利益相关方的研讨会。表18.4给出了与标准、指标和数据来源相关的信息。

#tabcap("18.4")[用于 SIB 正极评估的所用准则概览]
#block(width: 100%, breakable: false, above: 0.15em, below: 0.35em)[
  #set text(size: 8.0pt)
  #set par(first-line-indent: 0em, justify: false, leading: 0.56em, spacing: 0.4em)
#table(
  columns: (12.45fr, 7.33fr, 6.48fr, 7.89fr, 13.54fr, 12.96fr),
  stroke: 0.45pt + luma(170),
  inset: (x: 3.0pt, y: 2.3pt),
  align: left + top,
  table.header(table.cell(fill: luma(236))[#align(center)[#strong[可持续性问题]]], table.cell(fill: luma(236))[#align(center)[#strong[准则]]], table.cell(fill: luma(236))[#align(center)[#strong[指标]]], table.cell(fill: luma(236))[#align(center)[#strong[单位]]], table.cell(fill: luma(236))[#align(center)[#strong[描述]]], table.cell(fill: luma(236))[#align(center)[#strong[量化方法/数据来源]]]),
  table.cell(fill: luma(236))[#align(center)[#strong[资源管理（全球供应集中度、国家治理、进口依赖、贸易限制、回收）]]],
  [原材料关键性（关键性）],
  [欧盟供应风险（SR）],
  [SREU/kWh],
  [描述某些材料的经济价值与依赖程度以及供应链中断概率的统称 \[50\]],
  [欧洲的 SR \[17\]],
  table.cell(fill: luma(236))[#align(center)[#strong[全球变暖、向空气和水的排放]]],
  [碳足迹（CF）],
  [GHG 排放],
  [kg CO₂eq./Wh],
  [CAM 前驱体及其合成过程的温室气体排放],
  [LCA],
  table.cell(fill: luma(236))[#align(center)[#strong[竞争力]]],
  [CAM 成本（成本）],
  [成本],
  [€/kWh],
  [原材料和前驱体材料的成本],
  [文献与市场调研、通货膨胀以及过去 11 年成本经通胀调整后的中位值]
)
]

=== 18.6.4 备选方案的定义

备选方案包括通过文献筛选和与利益相关方举办的研讨会选出的49种CAM。表18.5概述了所用SIB CAM及其性质，以及三项不同标准的结果。在此，每种SIB CAM化学体系均以八种选定的LIB CAM（表18.4中的编号1至7和编号30）为基准进行比较。由此，锂镍锰钴（编号5）和磷酸铁锂（编号30）属于最受关注的CAM。所有CAM均分为氧化物型和聚阴离子型正极类型，以便进行更细分的比较。

#tabcap("18.5")[所评估 CAM 及三项评估标准的相应结果概览]
#block(width: 100%, breakable: true, above: 0.15em, below: 0.35em)[
  #set text(size: 7.2pt)
  #set par(first-line-indent: 0em, justify: false, leading: 0.56em, spacing: 0.4em)
#table(
  columns: (5.0fr, 11.0fr, 6.12fr, 6.13fr, 7.1fr, 6.07fr, 6.88fr, 8.25fr),
  stroke: 0.45pt + luma(170),
  inset: (x: 2.4pt, y: 1.9pt),
  align: left + top,
  table.header(table.cell(fill: luma(236))[#align(center)[#strong[序号]]], table.cell(fill: luma(236))[#align(center)[#strong[CAM 名称]]], table.cell(fill: luma(236))[#align(center)[#strong[理论容量（mAh/g）]]], table.cell(fill: luma(236))[#align(center)[#strong[可逆容量（mAh/g）]]], table.cell(fill: luma(236))[#align(center)[#strong[无负极可逆比能量（Wh/kg）]]], table.cell(fill: luma(236))[#align(center)[#strong[成本（€/kWh）]]], table.cell(fill: luma(236))[#align(center)[#strong[关键性（SREU/kWh）]]], table.cell(fill: luma(236))[#align(center)[#strong[CF（kg CO₂eq.-kWh）]]]),
  table.cell(colspan: 8, fill: luma(236))[#align(center)[#strong[#emph[层状氧化物材料]]]],
  table.cell(fill: luma(236))[#align(center)[#strong[1]]],
  [LiCoO₂],
  [274],
  [150],
  [585],
  [39.45],
  [2.77],
  [72.19],
  table.cell(fill: luma(236))[#align(center)[#strong[2]]],
  [LiNi#sub[0.8]Co#sub[0.15]Al#sub[0.05]O₂（NCA）],
  [279],
  [188],
  [696],
  [20.06],
  [0.86],
  [27.39],
  table.cell(fill: luma(236))[#align(center)[#strong[3]]],
  [LiNi#sub[0.5]Mn#sub[0.5]O₂],
  [280],
  [150],
  [585],
  [15.98],
  [0.90],
  [16.51],
  table.cell(fill: luma(236))[#align(center)[#strong[4]]],
  [LiNi#sub[0.33]Mn#sub[0.33]Co#sub[0.33]O₂（NMC111）],
  [278],
  [160],
  [592],
  [23.62],
  [1.51],
  [34.92],
  table.cell(fill: luma(236))[#align(center)[#strong[5]]],
  [LiNi#sub[0.6]Mn#sub[0.2]Co#sub[0.2]O₂（NMC622）],
  [276],
  [170],
  [629],
  [21.25],
  [1.12],
  [29.40],
  table.cell(fill: luma(236))[#align(center)[#strong[6]]],
  [LiMn₂O₄（LMO）],
  [148],
  [110],
  [472],
  [8.01],
  [1.29],
  [5.04],
  table.cell(fill: luma(236))[#align(center)[#strong[7]]],
  [LiNi#sub[0.5]Mn#sub[1.5]O₄（LNMO）],
  [147],
  [140],
  [644],
  [10.33],
  [0.67],
  [10.62],
  table.cell(fill: luma(236))[#align(center)[#strong[8]]],
  [P2-Na#sub[0.67]CoO₂],
  [168],
  [115],
  [369],
  [44.06],
  [3.76],
  [99.05],
  table.cell(fill: luma(236))[#align(center)[#strong[9]]],
  [a-NaMnO₂],
  [244],
  [185],
  [509],
  [1.97],
  [0.88],
  [2.16],
  table.cell(fill: luma(236))[#align(center)[#strong[10]]],
  [ß-NaMnO₂],
  [244],
  [190],
  [523],
  [1.92],
  [1.14],
  [2.77],
  table.cell(fill: luma(236))[#align(center)[#strong[11]]],
  [Na#sub[0.44]MnO₂],
  [122],
  [120],
  [336],
  [3.22],
  [1.52],
  [2.86],
  table.cell(fill: luma(236))[#align(center)[#strong[12]]],
  [P2-Na#sub[0.67]MnO₂],
  [175],
  [175],
  [490],
  [2.14],
  [0.99],
  [2.08],
  table.cell(fill: luma(236))[#align(center)[#strong[13]]],
  [P2-Na#sub[0.67]Mn#sub[0.72]Mg#sub[0.28]O₂],
  [191],
  [220],
  [572],
  [1.74],
  [1.16],
  [2.23],
  table.cell(fill: luma(236))[#align(center)[#strong[14]]],
  [P2-Na#sub[0.67]Mn#sub[0.95] Mg#sub[0.05] O₂],
  [177],
  [175],
  [455],
  [2.29],
  [1.13],
  [2.33],
  table.cell(fill: luma(236))[#align(center)[#strong[15]]],
  [P2-Na#sub[0.67]Mn#sub[0.5] Fe#sub[0.5]O₂],
  [174],
  [190],
  [523],
  [1.26],
  [0.72],
  [1.51],
  table.cell(fill: luma(236))[#align(center)[#strong[16]]],
  [O3-NaMn#sub[0.5]Fe#sub[0.5]O₂],
  [243],
  [110],
  [303],
  [2.12],
  [1.16],
  [2.92],
  table.cell(fill: luma(236))[#align(center)[#strong[17]]],
  [P2-Na#sub[0.67]Ni#sub[0.33] Mn#sub[0.67]O₂],
  [173],
  [161],
  [596],
  [5.16],
  [0.69],
  [7.78],
  table.cell(fill: luma(236))[#align(center)[#strong[18]]],
  [P2-Na#sub[0.8]Li#sub[0.12]Ni#sub[0.22] Mn#sub[0.66]O₂],
  [214],
  [118],
  [415],
  [7.14],
  [0.97],
  [9.26],
  table.cell(fill: luma(236))[#align(center)[#strong[19]]],
  [P2-Na#sub[0.83]Li#sub[0.07] Ni#sub[0.31]Mn#sub[0.62]O₂],
  [214],
  [140],
  [490],
  [6.60],
  [0.80],
  [9.40],
  table.cell(fill: luma(236))[#align(center)[#strong[20]]],
  [P2-Na#sub[0.83]Li#sub[0.25] Mn#sub[0.75] O₂],
  [237],
  [185],
  [500],
  [4.35],
  [0.85],
  [3.54],
  table.cell(fill: luma(236))[#align(center)[#strong[21]]],
  [O3-NaFe#sub[0.5]Co#sub[0.5]O₂],
  [238],
  [160],
  [502],
  [15.61],
  [1.55],
  [35.18],
  table.cell(fill: luma(236))[#align(center)[#strong[22]]],
  [O3-NaNi#sub[0.33]Co#sub[0.33] Fe#sub[0.33]O₂],
  [238],
  [165],
  [487],
  [15.12],
  [1.24],
  [31.68],
  table.cell(fill: luma(236))[#align(center)[#strong[23]]],
  [O3-NaNi#sub[0.5]Mn#sub[0.5]O₂],
  [240],
  [125],
  [377],
  [10.13],
  [0.93],
  [16.28],
  table.cell(fill: luma(236))[#align(center)[#strong[24]]],
  [Na\[Mn#sub[0.4]Fe#sub[0.5]Ti#sub[0.1]\]O₂],
  [244],
  [110],
  [308],
  [2.38],
  [1.18],
  [6.30],
  table.cell(fill: luma(236))[#align(center)[#strong[25]]],
  [NaMn#sub[0.33]Fe#sub[0.33]Ni#sub[0.33]O₂],
  [240],
  [100],
  [481],
  [5.51],
  [0.66],
  [9.00],
  table.cell(fill: luma(236))[#align(center)[#strong[26]]],
  [Na#sub[0.6]Fe#sub[0.11]Mn#sub[0.66]Ni#sub[0.22]O₂],
  [159],
  [120],
  [324],
  [7.25],
  [1.29],
  [10.50],
  table.cell(fill: luma(236))[#align(center)[#strong[27]]],
  [NaMn#sub[0.3]Fe#sub[0.4]Ni#sub[0.3]O₂],
  [241],
  [130],
  [390],
  [6.19],
  [0.80],
  [10.16],
  table.cell(fill: luma(236))[#align(center)[#strong[28]]],
  [P2-Na#sub[0.6]Fe#sub[0.2] Mn#sub[0.65]Ni#sub[0.15]O₂],
  [158],
  [200],
  [620],
  [2.97],
  [0.67],
  [4.16],
  table.cell(fill: luma(236))[#align(center)[#strong[29]]],
  [Na#sub[0.6]Ni#sub[0.22]Al#sub[0.11]Mn#sub[0.66]O₂],
  [164],
  [225],
  [675],
  [3.63],
  [0.62],
  [5.33],
  table.cell(colspan: 8, fill: luma(236))[#align(center)[#strong[#emph[聚阴离子材料]]]],
  table.cell(fill: luma(236))[#align(center)[#strong[30]]],
  [LiFePO₄ (LFP)],
  [170],
  [165],
  [569],
  [5.70],
  [0.81],
  [5.08],
  table.cell(fill: luma(236))[#align(center)[#strong[31]]],
  [Na₃V₂(PO₄)₃],
  [118],
  [110],
  [381],
  [15.33],
  [1.59],
  [34.99],
  table.cell(fill: luma(236))[#align(center)[#strong[32]]],
  [Na₄MnV(PO₄)₃],
  [111],
  [110],
  [380 #super[a)]],
  [8.01],
  [1.30],
  [18.79],
  table.cell(fill: luma(236))[#align(center)[#strong[33]]],
  [Na₃MnTi(PO₄)₃\*],
  [117],
  [114],
  [410#super[a]],
  [1.87],
  [1.14],
  [5.55],
  table.cell(fill: luma(236))[#align(center)[#strong[34]]],
  [Na₃MnTi(PO₄)₃\*\*],
  [176],
  [172],
  [506#super[b]],
  [1.51],
  [0.93],
  [4.50],
  table.cell(fill: luma(236))[#align(center)[#strong[35]]],
  [Na₃MnZr(PO₄)₃],
  [107],
  [110],
  [402#super[b]],
  [1.41],
  [1.12],
  [3.23],
  table.cell(fill: luma(236))[#align(center)[#strong[36]]],
  [NaFePO₄],
  [154],
  [152],
  [410],
  [0.57],
  [0.87],
  [3.06],
  table.cell(fill: luma(236))[#align(center)[#strong[37]]],
  [Na#sub[1.7]0₂Fe₃(PO₄)₃],
  [87],
  [140],
  [406],
  [0.55],
  [0.93],
  [2.95],
  table.cell(fill: luma(236))[#align(center)[#strong[38]]],
  [Na₄Fe₃(PO₄)P₂O₇\*\*],
  [152],
  [129],
  [406],
  [0.62],
  [0.87],
  [3.27],
  table.cell(fill: luma(236))[#align(center)[#strong[39]]],
  [Na₂MnPO₄F\*],
  [249],
  [178],
  [651],
  [0.99],
  [0.76],
  [2.29],
  table.cell(fill: luma(236))[#align(center)[#strong[40]]],
  [NaV(PO₄)F],
  [143],
  [82],
  [303],
  [23.42],
  [2.52],
  [51.79],
  table.cell(fill: luma(236))[#align(center)[#strong[41]]],
  [Na#sub[1.5]VPO#sub[4.8]F#sub[0.7]],
  [130],
  [134],
  [509],
  [12.69],
  [1.30],
  [28.27],
  table.cell(fill: luma(236))[#align(center)[#strong[42]]],
  [Na₂Fe(PO₄)F],
  [124],
  [110],
  [360],
  [0.78],
  [1.09],
  [3.52],
  table.cell(fill: luma(236))[#align(center)[#strong[43]]],
  [Na₃MnPO₄CO₃\*],
  [192],
  [125],
  [490],
  [1.08],
  [0.61],
  [2.80],
  table.cell(fill: luma(236))[#align(center)[#strong[44]]],
  [Na₂MnFe(CN)₆\*],
  [171],
  [140],
  [490],
  [1.32],
  [0.50],
  [2.06],
  table.cell(fill: luma(236))[#align(center)[#strong[45]]],
  [Na#sub[0.61]Fe\[Fe(CN)₆\]#sub[0.94]¹],
  [61],
  [170],
  [493],
  [0.80],
  [0.58],
  [2.06],
  table.cell(fill: luma(236))[#align(center)[#strong[46]]],
  [Na#sub[0.81]Fe\[Fe(CN)₆\]#sub[0.79]¹],
  [90],
  [149],
  [447],
  [0.88],
  [0.46],
  [1.67],
  table.cell(fill: luma(236))[#align(center)[#strong[47]]],
  [Na₂FeSiO₄\*],
  [276],
  [181],
  [724],
  [0.87],
  [0.44],
  [3.14],
  table.cell(fill: luma(236))[#align(center)[#strong[48]]],
  [Na₂MnSiO₄\*],
  [278],
  [210],
  [630],
  [1.66],
  [0.68],
  [4.00],
  table.cell(fill: luma(236))[#align(center)[#strong[49]]],
  [Na₂Fe₂(SO₄)₃\*],
  [120],
  [102],
  [418],
  [0.40],
  [0.45],
  [0.87]
)
]
#tabnote[数据基于 Baumann 等人 \[6\]]
#tabnote[#super[a]比能量直接取自文献，平均电位经计算得到]
#tabnote[#super[b]比能量由电位-容量积分计算得到]
#tabnote[\*2Na 交换；\*\*3Na 交换；¹普鲁士蓝类似物]

一项主要挑战是在共同的功能单位——此处为不含负极的CAM的比能量——上汇集所有正极的具体质量组成。这通过文献综述实现，并辅以实验室数据以及针对不含负极的参考情形的化学计量计算。所有标准均以Wh为基准进行计算。

=== 18.6.5 偏好建模

根据表18.2中提出的可持续性评估描述和要求，本章选择PROMETHEE II对偏好进行建模。

=== 18.6.6 权重设定

权重设定过程没有利益相关方直接参与，因为利益相关方倾向于使用等权重，并结合不同权重组合的敏感性分析。

=== 18.6.7 偏好函数与参数

在本例中，我们对三项标准均采用带无差异函数的V型偏好函数（线性偏好函数），因为它们都具有连续数值尺度，而且在比较时，非常小的差异可以忽略。P和Q按Haralambopoulos和Polatidis \[25\]的建议定义，其中P等于每项标准的最大值与最小值之差除以n（49种CAM），Q等于零（表18.6）。

#tabcap("18.6")[用例所选偏好函数与参数]
#block(width: 100%, breakable: false, above: 0.15em, below: 0.35em)[
  #set text(size: 8.4pt)
  #set par(first-line-indent: 0em, justify: false, leading: 0.56em, spacing: 0.4em)
#table(
  columns: (5.0fr, 6.04fr, 7.05fr, 8.45fr),
  stroke: 0.45pt + luma(170),
  inset: (x: 3.4pt, y: 2.7pt),
  align: left + top,
  table.header(table.cell(fill: luma(236))[#align(center)[#strong[准则]]], table.cell(fill: luma(236))[#align(center)[#strong[成本（€/kWh）]]], table.cell(fill: luma(236))[#align(center)[#strong[关键性（SREU/kWh）]]], table.cell(fill: luma(236))[#align(center)[#strong[CF（kg CO₂eq.-kWh）]]]),
  table.cell(fill: luma(236))[#align(center)[#strong[偏好函数]]],
  [线性],
  [线性],
  [线性],
  table.cell(fill: luma(236))[#align(center)[#strong[最大值]]],
  [44.06],
  [3.76],
  [99.05],
  table.cell(fill: luma(236))[#align(center)[#strong[最小值]]],
  [0.40],
  [0.44],
  [0.87],
  table.cell(fill: luma(236))[#align(center)[#strong[Q]]],
  [0],
  [0],
  [0],
  table.cell(fill: luma(236))[#align(center)[#strong[P]]],
  [0.89],
  [0.07],
  [2]
)
]

=== 18.6.8 结果

本节给出了使用MCDA方法PROMETHEE II进行标准聚合和材料排序的结果。此外，还开展了权重敏感性分析。所有计算均使用MCDA KIT工具完成（见第18.2.4节）。

=== 18.6.9 备选方案的比较与评价（排序）

在图18.2中，展示了在三项所考虑标准等权重时，使用PROMETHEE II方法得到的材料净流量。所得净流量越高，备选方案从可持续性角度看表现越好。在图18.2a中，备选方案从左到右按其CAM编号排序（见表18.5），而在图18.2b中，备选方案从左到右按其净流量（即排序）排列。排序中可观察到一些趋势。排名第一的是聚阴离子型SIB CAM（编号49、46、45、47），其中编号45和46对应普鲁士蓝类似物（PBAs），编号49和47对应含Si和含S的SIB。大多数LIB层状氧化物材料（CAM编号1–7）表现为负净流量（排名第32位及以后）。只有LIB CAM LFP（CAM编号30）具有正净流量。含钴或钒的CAM排名较低，而含Mn的CAM排名较优。结果的详细概览可参见Baumann等\[6\]。需要注意的是，改变能量密度可能对结果产生很大影响。此外，单体电池层面的性能可能非常不同，因此需在进一步评估中详细分析。

#figimg("18.2", [在标准等权重下使用PROMETHEE得到的CAM净流量与排序，按材料编号（#strong[a]）和排序（#strong[b]）排列], "/figures/fig18.2.png", width: 9.82cm)

=== 18.6.10 敏感性分析

表18.7给出了在以下情形下不同重要性系数（权重）对应的前15位排序：（i）所有标准等权重；（ii）成本重要性更高（关键性25%和CF 25%）；（ii）关键性重要性更高（成本25%和CF 25%）；（iii）CF重要性更高（关键性25%和成本25%）。当考虑标准的不同重要性系数时，排序变化较小。

#tabcap("18.7")[前 15 位正极材料的净流量]
#block(width: 100%, breakable: false, above: 0.15em, below: 0.35em)[
  #set text(size: 7.6pt)
  #set par(first-line-indent: 0em, justify: false, leading: 0.56em, spacing: 0.4em)
#table(
  columns: (5.0fr, 5.33fr, 5.0fr, 12.77fr, 5.0fr, 5.0fr, 5.0fr),
  stroke: 0.45pt + luma(170),
  inset: (x: 2.7pt, y: 2.1pt),
  align: left + top,
  table.header(table.cell(rowspan: 2)[], table.cell(colspan: 3, rowspan: 2, fill: luma(236))[#align(center)[#strong[等权重（原始情形）]]], table.cell(colspan: 3, fill: luma(236))[#align(center)[#strong[敏感性分析]]], table.cell(fill: luma(236))[#align(center)[#strong[50% 成本]]], table.cell(fill: luma(236))[#align(center)[#strong[50% 关键性]]], table.cell(fill: luma(236))[#align(center)[#strong[50% CF]]], table.cell(fill: luma(236))[#align(center)[#strong[排名]]], table.cell(fill: luma(236))[#align(center)[#strong[净流量]]], table.cell(fill: luma(236))[#align(center)[#strong[CAM 编号]]], table.cell(fill: luma(236))[#align(center)[#strong[CAM 名称]]], table.cell(colspan: 3, fill: luma(236))[#align(center)[#strong[CAM 编号]]]),
  table.cell(fill: luma(236))[#align(center)[#strong[1]]],
  [0.921],
  [49],
  [Na₂Fe₂(SO₄)₃],
  [49],
  [49],
  [49],
  table.cell(fill: luma(236))[#align(center)[#strong[2]]],
  [0.818],
  [46],
  [Na0.81Fe\[Fe(CN)6\]0.79#super[a]],
  [46],
  [46],
  [46],
  table.cell(fill: luma(236))[#align(center)[#strong[3]]],
  [0.757],
  [45],
  [Na0.61Fe\[Fe(CN)6\]0.94#super[a]],
  [45],
  [47],
  [45],
  table.cell(fill: luma(236))[#align(center)[#strong[4]]],
  [0.713],
  [47],
  [Na₂FeSiO₄],
  [47],
  [45],
  [44],
  table.cell(fill: luma(236))[#align(center)[#strong[5]]],
  [0.710],
  [44],
  [Na₂MnFe(CN)₆],
  [44],
  [44],
  [15],
  table.cell(fill: luma(236))[#align(center)[#strong[6]]],
  [0.647],
  [43],
  [Na₃MnPO₄CO₃],
  [43],
  [43],
  [47],
  table.cell(fill: luma(236))[#align(center)[#strong[7]]],
  [0.638],
  [15],
  [P2-Na0.67Mn0.5Fe0.5O₂],
  [15],
  [15],
  [43],
  table.cell(fill: luma(236))[#align(center)[#strong[8]]],
  [0.593],
  [39],
  [Na₂MnPO₄F],
  [39],
  [39],
  [39],
  table.cell(fill: luma(236))[#align(center)[#strong[9]]],
  [0.492],
  [36],
  [NaFePO₄],
  [36],
  [48],
  [36],
  table.cell(fill: luma(236))[#align(center)[#strong[10]]],
  [0.473],
  [38],
  [Na₄Fe₃(PO₄)P₂O₇],
  [38],
  [36],
  [38],
  table.cell(fill: luma(236))[#align(center)[#strong[11]]],
  [0.443],
  [37],
  [Na1.702Fe₃(PO₄)₃],
  [37],
  [38],
  [37],
  table.cell(fill: luma(236))[#align(center)[#strong[12]]],
  [0.399],
  [48],
  [Na₂MnSiO₄],
  [42],
  [28],
  [9],
  table.cell(fill: luma(236))[#align(center)[#strong[13]]],
  [0.365],
  [9],
  [a-NaMnO₂],
  [48],
  [29],
  [12],
  table.cell(fill: luma(236))[#align(center)[#strong[14]]],
  [0.294],
  [42],
  [Na₂Fe(PO₄)F],
  [9],
  [37],
  [48],
  table.cell(fill: luma(236))[#align(center)[#strong[15]]],
  [0.276],
  [28],
  [P2-Na0.6Fe0.2 Mn0.65Ni0.15O₂],
  [35],
  [9],
  [13]
)
]
#tabnote[#super[a]普鲁士蓝类似物]

== 18.7 讨论

由于本练习旨在反思MCDA在新兴技术可持续性评估中的应用，因此仅对结果进行简要分析，主要关注点在于流程。若要对结果进行更深入的分析（尽管使用了不同的MCDA方法），可查阅原始出版物\[6\]。

=== 18.7.1 结果的含义

所呈现的结果为根据MCDA辅助的可持续性评估进行SIB的CAM选择过程提供了见解。CAM排序只能理解为材料层面研发趋势的指示，不能外推到单体电池层面。考虑到这一点，可以说排序表明，在考虑CF、关键性和成本标准时，SIB最有前景的CAM可能是普鲁士蓝类似物以及Si基和Mn基化学体系。其中一些CAM的表现甚至优于此处用作基准的商业LIB CAM。

=== 18.7.2 MCDA流程

开展MCDA可持续性评估（见第2章）的挑战在处理早期阶段技术时更加突出。以下段落将详细阐述这些挑战。

==== 标准的选择

现有能源技术的经验有助于识别与这一决策问题相关的可持续性问题，例如高 CO₂ 排放、社会接受度和资源可用性。在此用例中，由于可用于比较能源技术影响的数据有限，该任务将潜在准则集缩减至上述三项。计算采用了来自文献的数值，例如取自文献的比能量值和 CAM 生产成本，以及通过化学计量计算估算的前驱体价格。该任务需要投入大量精力，然而由于技术 TRL 较低且缺乏稳健的一手数据，结果的不确定性仍然很高。LCA 缺失、社会影响未知以及市场价格波动，给 MCDA 在新兴技术中的应用带来了挑战。诸如前瞻性 LCA 等现有方法可在这一任务中发挥重要作用 \[26, 47, 53\]，为获取数据提供系统化的方法。

==== MCDA 方法选择

该用例表明，借助软件和现有方法（初步）确定阈值（偏好参数 p 和 q），可以促进 PROMETHEE II 等低补偿性方法的应用。在这类问题中，应谨慎开展不确定性分析。此处采用的方法属于带有敏感性分析的确定性 MCDA。然而，新兴材料/技术的可持续性评估可能需要随机 MCDA 方法（\[42\]；\[55\]）。在检索符合可持续性评估要求并能考虑性能数据不确定性的 MCDA 方法时（采用 Cinelli、Kadziński、Miebs、Gonzalez 和 Słowiński \[14\] 的方法），得到以下候选方法：模糊 PROMETHEE II \[20\]、PANSEM II \[2\]、SMAA III（随机多准则可接受性分析）\[52\] 和 SMAA-PROMETHEE \[15\]。Van Schoubroeck 等 \[55\] 给出了将 SMAA-PROMETHEE 应用于新兴生物技术可持续性评估的示例。

==== 利益相关者整合

将材料研究人员（专家）纳入 MCDA 过程，对于识别备选方案和获取实验室数据非常重要。然而，利益相关者群体多样性不足，阻碍了对可持续性的深入反思。纳入多元化的利益相关者群体不仅与可持续性相关，也与技术开发相关 \[40\]。据作者所知，关于将 MCDA 方法应用于新兴技术的研究并不多。所发现的一些示例展示了来自学术界、政府和产业界的利益相关者的整合 \[5, 55\]。未来研究应确定在新兴技术可持续性评估中，利益相关者群体可以具有何种程度的多样性。

== 18.8 结论

在本章中，我们介绍了 MCDA 可持续性评估的一般要求，并概述了其在电池领域的应用。近期 MCDA 在电池领域的一些应用展示了多种方法，并呈现出偏向确定性、补偿性 MCDA 方法以及纳入利益相关者的趋势。我们选取了来自钠离子电池早期正极材料筛选案例的可用数据，以说明并分析 MCDA 在评估新兴电池技术方面的适用性。在这类决策问题中，识别可持续性准则并不像评估备选方案的性能那样具有挑战性。性能数据的缺乏和/或高度不确定性（例如实验室数据、基于文献值的计算）不仅使评估变得困难，也使在开展 MCDA 后得出具体结论变得困难。然而，所获得的结果可用作指示性参考，以识别有前景、可能在其 TRL 上进一步推进的材料/技术。

对所提出模型的进一步开发或改进将包括探索不同的备选途径来处理权重和取值的不确定性，例如集成评估、概率分布，或使用合适的随机 MCDA 方法（例如 SMAA- 和模糊 PROMETHEE）。需要扩大利益相关者类别并增加其对 MCDA 可持续性评估的参与，以改进偏好建模任务。

在可持续性评估背景下，将 MCDA 理解为一个信息、优先级和利益相关者（类别）不断变化的迭代过程非常重要。使用系统化方法和专用 MCDA 软件对于跟上这一任务非常重要。

== 参考文献

#refitem(1, [Albawab M, Ghenai C, Bettayeb M, Janajreh I (2020) Sustainability performance index for ranking energy storage technologies using multi-criteria decision-making model and hybrid computational method. J Energy Storage 32:101820. https://doi.org/10.1016/j.est.2020.101820])
#refitem(2, [Alinezhad A, Khalili J (2019) Pamssem I & Ii. In: Alinezhad A, Khalili J (eds) New methods and applications in multiple attribute decision making (MADM). Springer International Publishing, Cham, pp 157–165 https://doi.org/10.1007/978-3-030-15009-9\_22])
#refitem(3, [Aras G, Crowther D (2013) Sustainable practice: the real triple bottom line. Dev Corporate Gov Responsib 5:1–18. https://doi.org/10.1108/S2043-0523(2013)0000005004])
#refitem(4, [Azapagic A, Perdan S (2005) An integrated sustainability decision-support framework part I: problem structuring. Int J Sustain Dev World Ecol 12(2):98–111. https://doi.org/10.1080/13504500509469622])
#refitem(5, [Bates ME, Grieger KD, Trump BD, Keisler JM, Plourde KJ, Linkov I (2016) Emerging Technologies for Environmental Remediation: integrating data and judgment. Environ Sci Technol 50(1):349–358. https://doi.org/10.1021/acs.est.5b03005 PubMed])
#refitem(6, [Baumann M, Häringer M, Schmidt M, Schneider L, Peters JF, Bauer W et al (2022) Prospective sustainability screening of sodium-ion battery cathode materials. Adv Energy Mater 12(46):2202636. https://doi.org/10.1002/aenm.202202636])
#refitem(7, [Baumann M, Peters J, Weil M (2020) Exploratory multicriteria decision analysis of utility-scale battery storage Technologies for Multiple Grid Services Based on life-cycle approaches. Energ Technol. https://doi.org/10.1002/ente.201901019])
#refitem(8, [Beekman J (2020) Decision analysis software survey. Retrieved from OR/MS Today. https://pubsonline.informs.org/do/10.1287/orms.2020.06.04/full/])
#refitem(9, [Behzadian M, Kazemzadeh RB, Albadvi A, Aghdasi M (2010) PROMETHEE: a comprehensive literature review on methodologies and applications. Eur J Oper Res 200(1):198–215. https://doi.org/10.1016/j.ejor.2009.01.021])
#refitem(10, [Bilbao-Terol A, Arenas-Parra M, Cañal-Fernández V, Antomil-Ibias J (2014) Using TOPSIS for assessing the sustainability of government bond funds. Omega 49:1–17. https://doi.org/10.1016/j.omega.2014.04.005])
#refitem(11, [Cinelli M, Burgherr P, Kadziński M, Słowiński R (2022a) Proper and improper uses of MCDA methods in energy systems analysis. Decis Support Syst 163:113848. https://doi.org/10.1016/j.dss.2022.113848])
#refitem(12, [Cinelli M, Coles SR, Kirwan K (2014) Analysis of the potentials of multi criteria decision analysis methods to conduct sustainability assessment. Ecol Indic 46:138–148. https://doi.org/10.1016/j.ecolind.2014.06.011])
#refitem(13, [Cinelli M, Kadzinski M, Gonzalez M, Roman S (2020) How to support the application of multiple criteria decision analysis? Let us start with a comprehensive taxonomy. Omega 96:102261. https://doi.org/10.1016/j.omega.2020.102261])
#refitem(14, [Cinelli M, Kadziński M, Miebs G, Gonzalez M, Słowiński R (2022b) Recommending multiple criteria decision analysis methods with a new taxonomy-based decision support system. Eur J Oper Res 302(2):633–651. https://doi.org/10.1016/j.ejor.2022.01.011])
#refitem(15, [Corrente S, Figueira JR, Greco S (2014) The SMAA-PROMETHEE method. Eur J Oper Res 239(2):514–522. https://doi.org/10.1016/j.ejor.2014.05.026])
#refitem(16, [Domingues AR, Marques P, Garcia R, Freire F, Dias LC (2015) Applying multi-criteria decision analysis to the life-cycle assessment of vehicles. J Clean Prod 107:749–759. https://doi.org/10.1016/j.jclepro.2015.05.086])
#refitem(17, [European Commission; Directorate-General for Internal Market, I., Entrepreneurship and SMEs; Blengini, Gian Andrea; El Latunussa, Cynthia; Eynard, Umberto; Torres De Matos, Cristina; Wittmer, Dominic Georgitzikis, Konstantinos; Pavel, Claudiu Carrara, Samuel; Mancini, Lucia Unguru, Manuela; Blagoeva, Darina; Mathieux, Fabrice; Pennington, David (2020) Study on the EU’s list of critical raw materials (2020) : final report. Publications Office])
#refitem(18, [García-Cascales MS, Lamata MT (2012) On rank reversal and TOPSIS method. Math Comput Model 56(5):123–132. https://doi.org/10.1016/j.mcm.2011.12.022])
#refitem(19, [Geldermann J, Schöbel A (2011) On the similarities of some multi-criteria decision analysis methods. J Multi-Criteria Decis Anal 18(3–4):219–230. https://doi.org/10.1002/mcda.468])
#refitem(20, [Geldermann J, Spengler T, Rentz O (2000) Fuzzy outranking for environmental assessment. Case study: iron and steel making industry. Fuzzy Sets Syst 115(1):45–65. https://doi.org/10.1016/S0165-0114(99)00021-4])
#refitem(21, [Greco S, Figueira J, Ehrgott M (2016) Multiple criteria decision analysis: state of the art surveys, vol Vol. 37. Springer https://doi.org/10.1007/978-1-4939-3094-4])
#refitem(22, [Grunwald A, Rösch C (2011) Sustainability assessment of energy technologies: towards an integrative framework. Energy Sustain Soc 1(1):3. https://doi.org/10.1186/2192-0567-1-3])
#refitem(23, [Guitouni A, Martel J-M (1998) Tentative guidelines to help choosing an appropriate MCDA method. Eur J Oper Res 109(2):501–521 https://doi.org/10.1016/S0377-2217(98)00073-3])
#refitem(24, [Haase M, Wulf C, Baumann M, Ersoy H, Koj J, Harzendorf F, Mesa Estrada L (2022) Multi-criteria decision analysis for prospective sustainability assessment of alternative technologies and fuels for individual motorized transport. Clean Techn Environ Policy 24, 3171–3197. https://doi.org/10.1007/s10098-022-02407-w])
#refitem(25, [Haralambopoulos DA, Polatidis H (2003) Renewable energy projects: structuring a multi-criteria group decision-making framework. Renew Energy 28(6):961–973. https://doi.org/10.1016/S0960-1481(02)00072-1])
#refitem(26, [Haupt J, Kononova N, Cerdas F, Zellmer S, Herrmann C (2023) Challenges of prospective life cycle assessment of emerging recycling processes: case study of battery materials recovery. Procedia CIRP 116:23–28. https://doi.org/10.1016/j.procir.2023.02.005])
#refitem(27, [Hayez Q, De Smet Y, Bonney J (2012) D-sight: a new decision making software to address multi-criteria problems. Int J Decis Support Syst Technol (IJDSST) 4(4):1–23 https://doi.org/10.4018/jdsst.2012100101])
#refitem(28, [Hwang C-L, Yoon K (1981) Methods for multiple attribute decision making. In: Hwang C-L, Yoon K (eds) Multiple attribute decision making: methods and applications a state-of-the-art survey. Springer Berlin Heidelberg, Berlin/Heidelberg, pp 58–191 https://doi.org/10.1007/978-3-642-48318-9\_3])
#refitem(29, [International Society on MCDM (2022) Software related to MCDM. Retrieved from https://www.mcdmsociety.org/content/software-related-mcdm-0])
#refitem(30, [Janssen R, Van Herwijnen M (2006) Decision support for discrete choice problems: the DEFINITE program. https://research.vu.nl/en/publications/decision-support-for-discrete-choice-problems-the-definite-progra-2])
#refitem(31, [Keeney R, Gregory R (2005) Selecting attributes to measure the achievement of objectives. Oper Res 53:1–11. https://doi.org/10.1287/opre.1040.0158])
#refitem(32, [Kopfmüller J, Brandl V, Jörissen J, Paetau M, Banse G, Coenen R, Grunwald A (2001) Nachhaltige Entwicklung integrativ betrachtet : Konstitutive Elemente, Regeln, Indikatoren, vol 1. edition sigma])
#refitem(33, [Kopfmüller J, Rösch C (2021) 4.2 Integrative Nachhaltigkeitsbewertung. In: Böschen S, Grunwald A, Krings B-JMA, Rösch C (eds) Technikfolgenabschätzung: Handbuch für Wissenschaft und Praxis, 1st edn. Nomos Verlagsgesellschaft mbH & Co. KG, Baden-Baden, pp 286–305 https://doi.org/10.5771/9783748901990-286])
#refitem(34, [Kourmpanis B, Papadopoulos A, Moustakas K, Kourmoussis F, Stylianou M, Loizidou M (2008) An integrated approach for the management of demolition waste in Cyprus. Waste Manag Res 26(6):573–581. https://doi.org/10.1177/0734242X08091554 PubMed])
#refitem(35, [Kumar A, Sah B, Singh AR, Deng Y, He X, Kumar P, Bansal R (2017) A review of multi criteria decision making (MCDM) towards sustainable renewable energy development. Renew Sust Energ Rev 69:596–609 https://doi.org/10.1016/j.rser.2016.11.191])
#refitem(36, [Ma X, Li N, Tao X, Xu H, Peng F, Che Y, Guo S (2019) The optimal selection of electrochemical energy storage using Bayesian BWM and TOPSIS method. Paper presented at the 2019 6th International Conference on Information Science and control engineering (ICISCE)])
#refitem(37, [Mareschal B (2015) Some properties of the PROMETHEE net flow. https://doi.org/10.13140/RG.2.1.3563.7607])
#refitem(38, [Brans J-P, De Smet Y (2016) PROMETHEE Methods. In: Greco S, Ehrgott M, Figueira JR (eds) Multiple criteria decision analysis: state of the art surveys. Springer, New York, NY, pp 187–219])
#refitem(39, [Mareschal B, Smet YD (2009) Visual PROMETHEE: developments of the PROMETHEE & GAIA multicriteria decision aid methods. Paper presented at the 2009 IEEE international conference on industrial engineering and engineering management])
#refitem(40, [Mendoza N, Mathai T, Boren B, Roberts J, Niffenegger J, Sick V et al (2022) Adapting the technology performance level integrated assessment framework to low-TRL technologies within the carbon capture, utilization, and storage industry, Part I. Front Climate 4. https://doi.org/10.3389/fclim.2022.818786])
#refitem(41, [Meyer P, Bigaret S (2012) Diviz: a software for modeling, processing and sharing algorithmic workflows in MCDA. Intell Decis Technol 6. https://doi.org/10.3233/IDT-2012-0144])
#refitem(42, [Müller T, Bai S, Raskob W (2020) MCDA handling uncertainties. Radioprotection 55:S181–S185. https://doi.org/10.1051/radiopro/2020030])
#refitem(43, [Müller T, Raskob W (2022) MCDA-KIT – multi criteria decision analysis at Karlsruhe Institute of Technology. In version 9.4. Online])
#refitem(44, [Munda G (2005a) “Measuring sustainability”: a multi-criterion framework. Environ Dev Sustain 7(1):117–134. https://doi.org/10.1007/s10668-003-4713-0])
#refitem(45, [Munda G (2005b) Multiple criteria decision analysis and sustainable development. In: Figueira J, Greco S, Ehrogott M (eds) Multiple criteria decision analysis: state of the art surveys. Springer New York, New York, pp 953–986 https://doi.org/10.1007/0-387-23081-5\_23])
#refitem(46, [Murrant D, Radcliffe J (2018) Assessing energy storage technology options using a multi-criteria decision analysis-based framework. Appl Energy 231:788–802. https://doi.org/10.1016/j.apenergy.2018.09.170])
#refitem(47, [Peters JF, Baumann M, Binder JR, Weil M (2021) On the environmental competitiveness of sodium-ion batteries under a full life cycle perspective – a cell-chemistry specific modelling approach. Sustain Energy Fuels 5(24):6414–6429. https://doi.org/10.1039/D1SE01292D])
#refitem(48, [Sala S, Ciuffo B, Nijkamp P (2015) A systemic framework for sustainability assessment. Ecol Econ 119:314–325. https://doi.org/10.1016/j.ecolecon.2015.09.015])
#refitem(49, [Salameh T, Kumar PP, Olabi AG, Obaideen K, Sayed ET, Maghrabie HM, Abdelkareem MA (2022) Best battery storage technologies of solar photovoltaic systems for desalination plant using the results of multi optimization algorithms and sustainable development goals. J Energy Storage 55:105312. https://doi.org/10.1016/j.est.2022.105312])
#refitem(50, [Schrijvers D, Hool A, Blengini GA, Chen W-Q, Dewulf J, Eggert R et al (2020) A review of methods and data to determine raw material criticality. Resour Conserv Recycl 155:104617 https://doi.org/10.1016/j.resconrec.2019.104617])
#refitem(51, [Shih H-S (2021) Threshold-enhanced PROMETHEE group decision support under uncertainties. Math Probl Eng 2021:1–21. https://doi.org/10.1155/2021/5594074])
#refitem(52, [Tervonen T, Figueira JR, Lahdelma R, Salminen P (2008) SMAA-iii, Dordrecht])
#refitem(53, [Thonemann N, Schulte A, Maga D (2020) How to conduct prospective life cycle assessment for emerging technologies? A systematic review and methodological guidance. Sustainability 12(3):1192 https://doi.org/10.3390/su12031192])
#refitem(54, [United Nations (2016) The sustainable development goals report. United Nations, New York])
#refitem(55, [Van Schoubroeck S, Thomassen G, Van Passel S, Malina R, Springael J, Lizin S et al (2021) An integrated techno-sustainability assessment (TSA) framework for emerging technologies. Green Chem 23(4):1700–1715. https://doi.org/10.1039/D1GC00036E])
#refitem(56, [Wątróbski J, Jankowski J, Ziemba P, Karczmarczyk A, Zioło M (2019) Generalised framework for multi-criteria method selection: rule set database and exemplary decision support system implementation blueprints. Data Brief 22:639–642. https://doi.org/10.1016/j.dib.2018.12.015 PubMed])
#refitem(57, [Weistroffer H, Li Y (2016) Multiple criteria decision analysis software, vol 233, pp 1301–1341 https://doi.org/10.1007/978-1-4939-3094-4\_29])
#refitem(58, [Wulf C, Zapp P, Schreiber A, Kuckshinrichs W (2021) Setting thresholds to define indifferences and preferences in PROMETHEE for life cycle sustainability assessment of European hydrogen production. Sustainability 13(13):7009 https://doi.org/10.3390/su13137009])
#refitem(59, [Yadav V, Karmakar S, Kalbar PP, Dikshit AK (2019) PyTOPS: a python based tool for TOPSIS. SoftwareX 9:217–222. https://doi.org/10.1016/j.softx.2019.02.004])
#refitem(60, [Ziemba P (2019) Towards strong sustainability management—a generalized PROSA method. Sustainability 11(6):1555 https://doi.org/10.3390/su11061555])
