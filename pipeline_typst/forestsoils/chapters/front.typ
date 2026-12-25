#import "../template.typ": *



= 英制单位换算

#tbl("conv", "英制单位换算表", block(width: 78%)[
#table(columns: (1.4fr, 1fr, 1.4fr), stroke: (x: 0.45pt + luma(120), y: 0.45pt + luma(120)), inset: 4pt,
  table.header([#text(weight: "bold", "已知")], [#text(weight: "bold", "乘以")], [#text(weight: "bold", "求得")]),
    [#text("毫米（mm）")], [#text("0.0394")], [#text("英寸")],
  [#text("厘米（cm）")], [#text("0.394")], [#text("英寸")],
  [#text("米（m）")], [#text("3.28")], [#text("英尺")],
  [#text("千米（km）")], [#text("0.621")], [#text("英里")],
  [#text("公顷（ha）")], [#text("2.47")], [#text("英亩")],
  [#text("平方米（m²）")], [#text("10.76")], [#text("平方英尺")],
  [#text("平方千米（km²）")], [#text("0.386")], [#text("平方英里")],
  [#text("千克（kg）")], [#text("2.205")], [#text("磅")],
  [#text("兆克（Mg）")], [#text("1")], [#text("短吨")],
  [#text("拍克（Pg）")], [#text("1,102,311,311")], [#text("短吨")],
  [#text("太克（Tg）")], [#text("1,102,311.31")], [#text("短吨")],
  [#text("摄氏度（°C）")], [#text("1.8 °C + 32")], [#text("华氏度")],
)
], notes: ("本表列出常用英制单位与公制/英制单位之间的换算系数。",))

= 执行摘要

== 概述与目的

土壤具有赋予生命和维持生命的能力，直接或间接地支撑着所有生物。人类的福祉与健康直接与土壤健康息息相关。在全球范围内，土壤过程有助于充足地供应水、食物和纤维，同时还能缓和气候变暖。全球超过40%的陆地碳（C）储存在森林、草地和灌丛地的土壤中（Jackson et al. 2017）。与其地理范围相比，美国的森林和牧场土壤对这些生态系统服务的贡献大得不成比例。尽管森林和牧场仅占美国土地面积的大约三分之一，但它们提供了80%的地表淡水（Sedell et al. 2000），并封存了全国30 m深度内总碳储量的75%（Liu et al. 2013）。与土地利用变化及其他压力相关的生态系统改变，可能削弱土壤履行其基础性作用的能力。

如今，多种干扰叠加加剧了美国各地森林和牧场土壤的脆弱性。最令人担忧的是各种环境变化、持续过度放牧、灾难性野火以及入侵动植物物种。当其中两种或更多干扰或胁迫因素相互作用时，对土壤健康（由生物介导的土壤功能）的影响预计将更为严重。气候变化可能会放大或加速所有这些对森林和牧场土壤的影响。然而，对气候诱发影响的预测存在很大的不确定性，因为总体影响将取决于温度和降水变化的幅度以及极端事件的发生频率。

本报告的目的是综合关于美国森林和牧场土壤的前沿科学与管理信息，提供更好地理解不断变化的条件及其对土壤影响的方法，并探索对森林和牧场土壤健康的未来产生积极影响的方向。其他评估提供了关于农业土壤的类似信息，因此本报告不包括农业土壤。本报告概述了土壤过程，并确定了管理美国森林和牧场土壤所需的研究。第1章概述了全国森林和牧场土壤研究的现状，包括多十年尺度的研究。第2、3、4和5章总结了各种人为和自然影响及其对土壤碳、水文、生物地球化学和生物多样性的影响。第6章和第7章分别探讨了变化的条件对湿地和城市环境中森林土壤的影响。影响包括：

#li[气候变率与变化。降水格局的转变、温度升高及其变率、以及大气二氧化碳（CO₂）浓度的增加，会影响植物生产力、洪水、养分循环和生物种群。气候变化，加之极端天气事件频率和严重程度的增加，已经并将继续对土壤形成及相关生产力速率，以及物理、化学和生物过程产生直接的和连锁的间接影响。]

#li[严重野火。无论起因如何，野火正变得规模更大、更频繁、更剧烈，且持续时间更长。严重的野地火灾会影响土壤中的碳（C）和氮（N），]

#li[改变各类群落的环境，并可能改变森林组成的演变轨迹。火灾还可能在土壤中形成疏水（拒水）层。这些疏水层加之植被丧失，可导致侵蚀加剧和养分淋溶。]

#li[入侵物种、有害生物与病害。从微生物、大型动物到大型植物，种类繁多的入侵物种的引入对土壤过程具有重要影响，而气候变化又加剧了这些影响。此外，某些入侵昆虫和病原体的分布范围正在扩大。入侵物种会造成树木胁迫，导致树木衰退和死亡、生物多样性下降，并引起土壤有机质组成和养分的变化。与野地火灾后的景观类似，这些造成问题的物种可形成有利于暴洪、土壤侵蚀和泥沙负荷增加的土壤条件。]

#li[污染。空气和水污染物可显著影响土壤特性和物种组成。酸沉降可导致养分淋溶，而某些烃类化合物和各种微量金属等其他污染物则会引起土壤中的其他化学变化。尽管已有旨在限制污染物排放的环境政策，一些污染物仍在影响森林和牧区土壤。土壤从这些污染物影响中恢复可能需要数十年时间。]

#li[非城市土地利用可能对森林和牧区土壤产生影响。压实被认为是森林和牧区土壤最关键的问题之一，因为它会严重改变土壤中空气、水分和养分的运移与储存。这些变化会减缓树木生长，并对微生物种群产生不利影响。此外，采矿已扰动美国数百万公顷的森林和草地。]

#li[城市土地利用与变化。城市直接引起的、可能影响土壤的效应包括人工建筑物、垃圾填埋场、雨水设施、不透水地面和草坪管理的引入。城市土地利用与变化还可能通过城市热岛效应、各种污染物的排放以及非本地物种的扩散等间接过程影响土壤。]

第 8 章探讨在这些多种影响下维持或恢复森林和牧区土壤健康的方法。第 9 章讨论制图、监测和数据共享，作为利用科学和人力资源、在从景观到单个地块的尺度上应对土壤健康的途径（监测网络、数据共享网站以及以土壤为中心的教育项目列于附录 B）。第 10 章强调深化我们对土壤的认识以及维持长期生态系统健康的机会（附录 C 概述了研究需求）。九份摘要（附录 A）对美国及其附属地区的森林和牧区土壤作了更详细的区域性考察。

= 关键信息

== 森林和牧区土壤的主要效益

=== 碳与水

土壤有机碳（SOC）是土壤健康的关键指标和动态组分。健康生态系统的功能取决于SOC的质量和数量。例如，森林和牧场土壤中SOC比例高会带来更强的水分和养分保持能力，进而有助于缓冲土壤免受干旱和污染的影响。在气候因子大致相同的情况下，美国的大部分SOC存在于未集约经营的森林、湿地和牧场中。SOC的极小变化即可对国家或全球尺度的大气CO₂水平产生深远影响。这种敏感性凸显了了解干扰对SOC影响的程度与范围的重要性。直接影响SOC的一些因素包括气候变化、过度放牧、过度采伐、入侵物种、肥料施用以及灾难性野火。通过管理可燃物载量、促进重新造林、控制入侵杂草以及防止进一步不必要的立地干扰，管理措施可以主动帮助限制这些因素的负面影响。

科学界正在发展并开始采用一种理解和预测SOC长期积累的新范式。该新范式关注土壤中微生物与矿物之间的复杂关系，而非SOC本身的特性。这一分析框架可能比以往的模型更准确地预测SOC，并量化那些比SOC分子特性更易测量的因素。

土壤有机碳也是土壤有机质的关键组分，土壤有机质通过黏附作用将土壤颗粒结合在一起，并促进真菌形成和稳定土壤团聚体。土壤有机质有助于减少侵蚀，并促进植物吸收养分和水分。SOC损失导致的土壤持水能力下降可造成灾难性侵蚀，美国西部许多野火的情况即是如此。土壤有机质在净化饮用水和解毒土壤污染物方面也发挥着关键作用。事实上，来自美国森林集水区的清洁水供应了城镇约三分之二的饮用水。

树冠通常阻止2–30%的水分到达地面，但也发挥调节功能，使水分以能够防止大规模径流事件的速度入渗土壤。土壤及其固有特性通过入渗和渗漏影响水分在地表和地下的运动。这反过来又影响来自森林和牧场的水分数量与质量。据估计，约25%的降水储存在森林的土壤和集水区中。由于降水格局波动较大（如季风），对牧场的了解较少。

许多水文模型仍在继续努力全面捕捉土壤的动态。大多数模型依赖气候和地形，但越来越多的研究指出，土壤分层及其与基岩的关系对水分在景观中的再分配具有强烈影响。数据科学、计算基础设施、数据可获性方面的最新进展，

能力以及新的监测工具，为开发新的建模框架创造了机会，从而实现对水分动态与生物地球化学循环的综合理解。土壤与水的相互作用需要更好的定量化，因为当前的模型仍在努力改进对流域尺度上这一相互作用的预测。然而，20世纪的配对流域研究 continues 为研究更近期水文与土壤变化提供了坚实的基础。

=== 生物多样性与土壤健康指标

土壤及其组分构成了复杂的生态系统，具有由植物区系、动物区系和其他生物组成的多面网络，这些生物对外部影响作出动态响应。其中许多生物，尤其是细菌和古菌、真菌、线虫和昆虫，在很大程度上尚未被描述。据估计，每克土壤含有 1 × 10⁹ 个微生物和约 4000 个物种。生活在土壤中的生物还对包括质地和结构在内的众多性质作出响应。这些土壤栖居者在大小、功能、移动性以及对干扰和环境胁迫的响应方面差异很大。土壤中的功能冗余被认为可增强其抵抗力和恢复力（Turbé et al. 2010）。关于土壤对较小干扰响应的研究表明，短期影响可在土壤中持续长达 5 年，之后土壤条件和群落才恢复到先前状态。更强烈的干扰（如野火、入侵植物和动物以及气候变化）及其所致变化在较长时间内对土壤生物的影响仍不清楚。

=== 生物地球化学

生物地球化学是20世纪后期兴起的一个研究领域，探讨物理、化学、生物和地质过程如何相互作用并影响自然环境。土壤在森林和牧地的生物地球化学循环中发挥着突出作用。它们是植物养分的主要储存库，因为分解作用将有机质转化为持续的养分供应。虽然森林和牧地通过多种途径发生许多生态系统层面的损失，但森林的生物地球化学循环已被发现总体上能有效维持许多必需养分的库，如 N、磷、硫、硼和钾。

== 湿地与城市景观中的土壤

湿地土壤和水成土壤因其性质、组成和生物地球化学而与“高地”或森林区域相区别。湿地经历长时间的缺氧，而高地土壤几乎总是处于有氧状态。许多湿地通常以厌氧过程为特征，生长在湿地中的植被专门适应这种环境。湿地还贡献于多种极具价值的生态系统服务，如供水和水质、C 固存、野生动物栖息地以及休闲机会。例如，湿地土壤能够以远高于高地地区的速率储存和固存 C。

湿地通过水力作用经由土壤接收来自高地的输入。它们向地下水以及邻近的水道和高地排放输出。在将直接流入溪流和其他水体的输出排放之前，湿地吸收许多污染物，包括农药和化肥、重金属、碳氢化合物以及道路融雪盐。流入湿地的污染物也可能对湿地产生负面影响。若干监管控制措施已使汞和硫等污染物减少，但其他类型的干扰

持续对湿地构成威胁。更高的温度、降水的变化以及物种组成的改变都将显著影响湿地生态系统过程。

湿地并非一直受到重视，近53%的湿地已被转化为其他用途。直到20世纪中叶，这些湿地被排水并用于其他功能，尤其是农业。如今，湿地面临的主要威胁是城市化（US EPA 2016）。

到2010年，美国有近2.5亿人——约占总人口的81%——居住在城市地区（US Census 2010）。预计到二十一世纪末，全球人口将超过110亿，其中估计70%居住在城市地区（United Nations 2015）。美国及全球城市人口的相对快速增长表明“城市土壤”日益重要。

城市土壤状况因城市和城镇中通常发生的干扰及环境变化的严重程度而异。这些影响从与镶嵌于城市地区的残存森林或草地相关的土壤，到与人类建造的垃圾填埋场相关的严重受扰土壤；被沥青、混凝土或其他不透水表面封闭的表面；以及诸如与住宅庭院相关的物理条件改变。

尽管存在这些影响，城市土壤仍可提供许多生态系统服务，并支持一系列微生物和无脊椎动物。一些本地和非本地物种在城市环境变化面前存活并繁盛。其他物种则通过多种途径受到影响，例如管理措施（如灌溉，其支持特定生物区系）和景观营造措施（如堆肥和覆盖，清除木质和落叶碎屑）。同样，绿色基础设施（如绿色屋顶和雨水花园）的使用为许多土壤生物提供了栖息地。

城市生态系统的管理需要一种整体性方法，兼顾该生态系统所能提供的众多且有时相互竞争的服务。这些生态系统服务包括碳固存、改善水质、食物生产、休闲娱乐、为建筑物和地下公用设施提供稳定基质以及雨水滞留。城市生态系统所提供服务的重要性因其与人的密切邻近而被放大。

在美国，城市景观中土壤的分类与调查在过去20年里取得了巨大进展。例如，已在纽约州纽约市、伊利诺伊州芝加哥市、加利福尼亚州洛杉矶市和密歇根州底特律市开展了现代土壤调查。这些调查提供了关于人为改变土壤和人为搬运土壤的物理、化学和矿物学性质的详细信息。更多的土壤性质指标和更高的详细程度使得对雨水管理、植被重建与恢复工作、城市农业以及资源清单进行更为可靠的解释成为可能。

== 土壤健康退化

土壤具有有限的特性，需要数千年才能发育形成，但由于人为诱导和自然干扰，土壤可能在远短于这一时间的时间内丧失其提供生态系统服务的能力。识别关键干扰并理解其影响，对于制定合理的管理对策以维持和恢复土壤至关重要。影响土壤的关键干扰包括气候变化、严重野火、入侵物种和有害生物，以及与非城市土地利用和城市土地利用相关的污染。

== 管理

管理措施可能使土壤丧失、保持或改善其维持生命、维持水文和养分循环平衡以及提供其他生态系统功能的能力（Heneghan et al. 2008）。养分循环也易受人为干扰的影响。主动管理通过调控地上和地下养分循环来实现

各种目标。这些活动对土壤产生直接和间接影响。有些影响是已知的，但另一些则未知。管理在维持长期土壤健康乃至生态系统完整性方面具有重要作用。需要采取主动而非被动的方针对付干扰带来的负面影响。新的管理和恢复技术值得探索。

=== 管理、恢复与应对土壤需求

=== 土壤管理创新

对森林和牧场进行战略性管理的主动方针已逐渐获得动力，尤其是在过去几十年中。自20世纪80年代以来，管理特别侧重于限制国家森林系统土地上的土壤流失以及土壤恢复。最近对《林务局手册》（FSM）第2550章的修订确定了健康土壤的六项关键功能：土壤生物学、土壤水文学、养分循环、碳储存、土壤稳定与支撑，以及过滤与缓冲（USDA FS 2010）。每项功能都是进一步研究的重要领域，对土地管理者和科学家而言都至关重要。其他工作，如跨机构的《牧场生态站点手册》（Caudle et al. 2013），也包含了生态站点管理的关键重点，例如寻求保护土壤并尽量减少土壤损害。新技术正在开发中，以帮助尽量减少对土壤的影响，例如采用低压轮胎和履带式车辆以减少压实。理解如何平衡和利用干扰以获得土壤收益也日益受到关注。

虽然野火可能对土壤健康造成重大干扰，但若管理得当，它也可能带来益处。近年来，计划烧除不仅被用于减少可燃物载量以防止灾难性野火，还被用于带来其他生态系统效益，包括改善土壤健康。当作为管理工具被有效使用时，火可以有助于使森林地表 C/N 比更适于 N 矿化（DeLuca and Sala 2006）、增加存活树木的水分可利用性，并改善整体养分循环。当灾难性火灾确实发生时，诸如采用美国农业部林务局（USDA Forest Service）的过火区紧急响应（BAER）计划等前瞻性方法有助于减轻损失并努力恢复生态功能。管理野火涉及一种仍在不断完善中的微妙平衡；管理者和科学家需要继续拓展对生态原理的理解与应用，以确保有效的火灾管理。

采矿是另一种影响土壤的干扰。公共土地上有约 161,000 座矿山已被废弃。恢复成本估计达数十亿美元。内政部土地管理局（BLM）和林务局的努力推动了指导采矿过程和矿地复垦的州与联邦立法。尽管许多土地已被复垦，但还有更多土地需要恢复。BLM 和林务局于 1997 年共同着手处理废弃矿地问题，并于 2016 年，林务局采用了一种方法来解决复垦后的维护与监测问题。如今管理者可用于恢复土壤与生态健康及功能性的创新手段包括生物炭、种子包衣技术和土壤移植。

持续需要创新的方法来改善非生物系统和生物系统的功能性。

=== 监测恢复后的系统

为了解各种实践的有效性，必须对生态系统进行监测。研究表明，这种最低限度的监测并不能准确预测长期成功，且常常会给出虚假的成功指标。与所有监测一样，恢复监测计划需要设计良好、标准化，并获得

长期监测所需的支持。生态恢复学会（SER 2004）的一份恢复入门指南提出了恢复后生态系统的属性（例如，存在长期稳定所需的本地物种和功能群），将其纳入监测规程将会很有用。

=== 评估、制图与测量

自19世纪土壤学领域发展以来，对高质量土壤信息的需求不断增长。美国政府长期以来一直支持通过土壤调查采集数据。在过去118年中，土壤信息的制图、存储和提供方法不断进步。通过调查进行土壤制图一直是将信息外推并与其他生态系统健康指标联系起来的一种方式。早期的土壤调查通过航空摄影和纸质记录进行记录，而如今可通过数字化手段获取。现代技术使地图更加精确，其数据传递的应用也更加全面。传统和数字土壤制图可用于业务活动，以预测物种或生态系统的变化轨迹，或作为监测手段来了解一系列管理措施的效果。还有其他工具可用于更专门的应用。例如，林务局的森林资源清查与分析（FIA）计划维持着可在多种空间尺度上使用的全国性监测。无论选择何种目标或工具，有效的监测与评估都是那些能够适应地方和区域尺度、同时遵循可普遍使用的规程的监测与评估。

各机构正结合各自不同的工具供给开展合作，为用户提供尽可能最好的参考标准。未来的土壤制图可能会纳入更多生态变量，并更加重视土壤健康及其对干扰的响应。将定期评估作为监测工具，有助于量化与干扰相关的土壤影响，并确定恢复在多大程度上（如果有的话）正在取得进展。

=== 未来需求

应对未来需求的最佳途径之一是通过研究机会。土壤数据的数量、质量和可获取性从未像现在这样好，使科学家能够在理解土壤、干扰对土壤的影响以及森林和牧场土壤管理的最佳实践方面取得重大进展。重要的研究领域包括：

#li[碳及其与其他生态组分、干扰和恢复的相互作用]

#li[测量和监测土壤水分动态，并建立或改进适用于流域尺度的水文模型]

#li[养分循环，并改进量化矿物风化的方法及其与森林和牧场健康的关系]

#li[生物多样性，以及识别和解释目前尚未探索或未鉴定的土壤内物种和生物所提供的生态系统服务，以及它们如何受到土地管理的影响]

#li[湿地，特别是潮汐淡水中的土壤和碳固存]

#li[城市土壤，例如更基础地理解土壤如何形成并受到人造材料和土地管理的影响、城市土壤特征如何在空间上变化，以及如何解释这些变化以用于绿色基础设施]

进一步的研究对于评估上述因素如何与降水格局、气温、污染物输入、入侵物种、管理措施以及野地火灾的频率和强度相互作用至关重要。

管理者需要能够应用于实地操作的信息。要处理复杂的相互作用以得出适用的信息，需要长期野外研究和跨学科团队，这些团队能够评估、理解并准确外推土壤性质随时间变化的信息。美国在支持长期研究方面处于世界领先地位。这些工作需要持续的支持，并需要跨项目开展知识生成与知识共享合作的途径。

目前能够从事这项工作的科学家数量正在减少，因为专注于土壤健康的学术、政府和私营企业岗位正在流失。需要支持森林和牧场土壤科学家，以便培养出有能力延续并改进当今工作的下一代科学家。

这些需求中的大部分将通过战略性地规划和优先配置资源来满足：

#li[支持和整合现有土壤网络]

#li[纳入用于监测、评估和管理土壤的最佳和最前沿方法]

#li[通过为学生和公众创造一系列教育机会来投资人力资本]

#li[将公共和私人利益相关者的努力联系起来]

一个多世纪以来，人们付出了相当大的努力来建立对有效土壤管理的理解和应用。管理土壤健康所付出的精心努力直接有助于可持续地维持生态系统服务，如林产品、水、食物、纤维以及对野生动物和植物健康的支持。

土壤健康在一定程度上反映了土壤有机碳储量的状况，而这些储量会受到自然和人为干扰的影响。干扰对地上和地下碳储量的影响反过来又会影响养分循环，进而可能影响经济、休闲和保护目标。点源和非点源污染物、气候变化、野火和其他极端事件，以及入侵性有害生物和物种的分布，在数百年间已显著改变了养分循环。为了在森林和牧场土壤中维持可持续的养分循环，需要对这些生态系统做出平衡、有意图且积极主动的管理选择。在这个干扰更加频繁和剧烈、人口增长和城市化加速以及气候快速变化的时代，土壤健康必须成为我们为国家森林和牧场制定管理和恢复规划与行动的核心。

== 参考文献

#refs-wrap[
#ref-entry[#text("Caudle D, DiBenedetto J, Karl M et al. (2013) Interagency ecological site handbook for rangelands. U.S. Department of the Interior, Bureau of Land Management, Washington, DC, 109 p")]
#ref-entry[#text("DeLuca TH, Sala A (2006) Frequent fire alters nitrogen transformations in ponderosa pine stands of the inland Northwest. Ecology 87(10):2511–2522")]
#ref-entry[#text("Gartner T, Mehan GT III, Mulligan J et al. (2014) Protecting forested watersheds is smart economics for water utilities. J Am Water Works Ass. 106(9):54–64")]
#ref-entry[#text("Heneghan L, Miller SP, Baer S et al. (2008) Integrating soil ecological knowledge into restoration management. Restor Ecol 16(4):608–617")]
#ref-entry[#text("Jackson RB, Lajtha K, Crow SE et al. (2017) The ecology of soil carbon: pools, vulnerabilities, and biotic and abiotic controls. Ann Rev Ecol Evol Syst. 48(1):419–445")]
#ref-entry[#text("Liu S, Wei Y, Post WM et al. (2013) The Unified North American Soil Map and its implication on the soil organic carbon stock in North America. Biogeosciences. 10:2915")]
#ref-entry[#text("Sedell J, Sharpe M, Apple DD et al. (2000) Water and the Forest Service. FS-660. U.S. Department of Agriculture, Forest Service, Washington, DC, 26 p")]
#ref-entry[#text("Society for Ecological Restoration (2004) SER international primer on ecological restoration. Society for Ecological Restoration, International Science and Policy Working Group, Washington, DC")]
#ref-entry[#text("Turbé A, De Toni A, Benito P et al. (2010) Soil biodiversity: functions, threats and tools for policy makers. Bioemco, 00560420")]
#ref-entry[#text("U.S. Census Bureau (2010) Metropolitan and micropolitan change. Available at http://www. census.gov/programs-survey/metro-micro.html. Accessed 22 Apr 2019")]
#ref-entry[#text("United Nations (2015) World population prospects: the 2015 revision, key findings and advance tables. Working Paper ESA/P/WP.241. United Nations, Department of Economic and Social Affairs, Population Division")]
#ref-entry[#text("U.S. Department of Agriculture, Forest Service [USDA FS] (2010) Forest Service Manual, FSM 2500 Watershed and Air Management, Chapter 2550 Soil Management. WO Amendment 2500-2010-1. U.S. Department of Agriculture, National Headquarters, Washington, DC")]
#ref-entry[#text("U.S. Environmental Protection Agency (2016) National wetland condition assessment 2011: a collaborative survey of the nation’s wetlands. EPA Report EPA-843-R-15-005. https:// www.epa.gov/national-aquatic-resource-surveys/nwca")]
]

= 免责声明

#small-note[本出版物中的发现和结论为作者的观点，不应被解释为代表美国农业部或美国政府的官方决定或政策。]

= 撰稿人简介

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Mary Beth Adams，研究土壤学家，美国农业部林务局北方研究站，入侵物种与森林生态系统生态学与管理部，地址：180 Canfield Street, Morgantown, WV 26505。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Sarah M. Anderson，森林管理总统管理研究员，牧场管理与植被生态学，美国农业部林务局，Washington, DC 20250。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Vince A. Archer，土壤学家，美国农业部林务局北部地区，地址：26 Fort Missoula Road, Missoula, MT 59804。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Elizabeth M. Bach，全球土壤生物多样性倡议执行主任，该机构设于科罗拉多州立大学环境可持续发展学院，Fort Collins, CO 80523。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Scott Bailey，地质学家，美国农业部林务局北方研究站生态系统变化研究中心，地址：234 Mirror Lake Road, North Woodstock, NH 03262。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Sheel Bansal，研究生态学家，美国地质调查局，地址：8711 37th Street SE, Jamestown, ND 58401。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Erin Berryman，RedCastle Resources定量生态学家，并为美国农业部林务局森林健康评估与应用科学团队承包商，地址：2150 Centre Avenue, Building A, Suite 331, Fort Collins, CO 80526。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Dan Binkley，兼职教授，北亚利桑那大学林学院，地址：200 E. Pine Knoll Drive, Flagstaff, AZ 86011。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Sally Brown，研究副教授，华盛顿大学森林资源学院，地址：203 Bloedel Hall, Box 352100, Seattle, WA 98195。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Jeff Bruggink，土壤学家，美国农业部林务局山间地区，地址：324 25th Street, Ogden, UT 84401。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Matt Busse，研究土壤学家，美国农业部林务局太平洋西南研究站，地址：1731 Research Park Drive, Davis, CA 95618。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Mac A. Callaham Jr 是研究生态学家，美国农业部林务局南方研究站森林干扰科学中心，325 Green Street, Athens, GA 30602。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Steve Campbell 是土壤学家，美国农业部自然资源保护局西部国家中心，1201 NE Lloyd Boulevard, Suite 801, Portland, OR 97232。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Chih-Han Chang 是博士后学者，马里兰大学环境科学与技术系，College Park, MD 20742，以及约翰斯·霍普金斯大学地球与行星科学系，Baltimore, MD 21210。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Rodney Chimner 是教授，密歇根理工大学森林资源与环境科学学院，Noblet Building 114, 1400 Townsend Drive, Houghton, MI 49931。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Taniya Roy Chowdhury 是博士后研究员，太平洋西北国家实验室地球与生物科学部，Richland, WA 99352。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Stephanie J. Connolly 是森林土壤学家，美国农业部林务局莫农加希拉国家森林主管办公室，Elkins, WV 26241。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); David V. D’Amore 是研究土壤学家，美国农业部林务局太平洋西北研究站，11175 Auke Lake Way, Juneau, AK 99801。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Susan D. Day 是副教授，弗吉尼亚理工大学森林资源与环境保育系，307D Cheatham Hall, 310 West Campus Drive, Blacksburg, VA 24061。现地址：不列颠哥伦比亚大学林学院，Vancouver, BC, Canada。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Jonathan L. Deenik 是教授，夏威夷大学马诺阿分校热带植物与土壤科学系，3190 Maile Way, St. John 102, Honolulu, HI 96822。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); David Diamond 是大黄石协调委员会执行协调员，10 E. Babcock Street, Room 234, Bozeman, MT 59771。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Grant M. Domke 是研究林学家，美国农业部林务局北方研究站，1992 Folwell Avenue, St. Paul, MN 55108。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Cara L. Farris 是区域土壤学家，美国农业部林务局太平洋西北地区，1220 SW 3rd Avenue, Portland, OR 97204。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Brian Gardner，主要土地资源区土壤调查负责人，美国农业部自然资源保护局，1848 S. Mountain View Road, Suite 3, Moscow, ID 83843。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Linda H. Geiser，空气与土壤研究项目负责人，美国农业部林务局研究与开发部，201 14th Street SW, Washington, DC 20250。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Christian P. Giardina，研究生态学家，美国农业部林务局太平洋西南研究站太平洋岛屿林业研究所，60 Nowelo Street, Hilo, HI 96720。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Grizelle González，研究生态学家兼项目负责人，美国农业部林务局国际热带林业研究所，Jardín Botánico Sur, 1201 Ceiba Street, Río Piedras, PR 00926-1119。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); James Gries，空气、水、土地、土壤与矿产助理主任，美国农业部林务局东部地区，626 East Wisconsin Avenue, Milwaukee, WI 53202。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Jeffrey Hatten，副教授，俄勒冈州立大学林学院森林工程、资源与管理系，210 Snell Hall, Corvallis, OR 97331。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Katherine A. Heckman，研究生物科学家，美国农业部林务局北方研究站，410 MacInnes Drive, Houghton, MI 49931。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Scott M. Holub，森林土壤科学家，Weyerhaeuser公司，785 N. 42nd Street, Springfield, OR 97477。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Mark J. Kimsey，研究助理教授，爱达荷大学森林、牧场与火灾科学系，875 Perimeter Drive, MS 1133, Moscow, ID 83844。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Jennifer Knoepp，荣誉退休科学家，美国农业部林务局南方研究站，3160 Coweeta Lab Road, Otto, NC 28763。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Randall K. Kolka，团队负责人兼研究土壤科学家，美国农业部林务局北方研究站生态系统变化研究中心，1831 Highway 169 East, Grand Rapids, MN 55744。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Larry E. Laing，景观生态学项目负责人，美国农业部林务局国家森林系统，Washington, DC 20250。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Erik A. Lilleskov，研究生态学家兼主任代表，美国农业部林务局北部研究站气候、火灾与碳循环科学部，410 MacInnes Drive, Houghton, MI 49931。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Graeme Lockaby，Clinton McClure 讲席教授、系主任兼副院长，奥本大学林业与野生动物科学学院，Auburn, AL 36849。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Richard A. MacKenzie，研究生态学家，美国农业部林务局太平洋西南研究站太平洋岛屿林业研究所，60 Nowelo Street, Hilo, Hawaii 96720。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Korena Mafune，研究助理，华盛顿大学环境与森林科学学院，Box 352100, Seattle, WA 98195。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Erika Marín-Spiotta，副教授，威斯康星大学麦迪逊分校地理系，550 N. Park Street, Madison, WI 53706。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Anne S. Marsh，国家项目负责人，生物气候学与气候变化研究，美国农业部林务局研究与开发部，201 14th Street SW, Mailstop 1115, Washington, DC 20250。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Manuel Matos，州土壤学家，美国农业部自然资源保护局，654 Muñoz Rivera Avenue, Suite 604, San Juan, PR 00918-4123。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Paul McDaniel，土壤学荣誉教授，爱达荷大学土壤与水系统系，Moscow, ID 83844。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Kevin McGuire，教授，弗吉尼亚理工大学弗吉尼亚水资源研究中心及森林资源与环境保育系，210-B Cheatham Hall, Blacksburg, VA 24061。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Patrick Megonigal，研究副主任兼首席研究员，史密森学会史密森环境研究中心，647 Contees Wharf Road, Edgewater, MD 21037。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Chelcy F. Miniat，项目负责人，美国农业部林务局南部研究站，3160 Coweeta Lab Road, Otto, NC 28763。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Lucas E. Nave，副研究科学家，密歇根大学生物站及生态学与进化生物学系，9133 Biological Road, Pellston, MI 49769。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Daniel G. Neary，主管研究土壤科学家，美国农业部林务局落基山研究站，2500 S. Pine Knoll Drive, Flagstaff, AZ 86001。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Greg Nowacki，区域生态学家兼区域土壤计划代理经理，美国农业部林务局东部地区，626 E. Wisconsin Avenue, Milwaukee, WI 53202。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Toby O’Geen，土壤资源专家，加利福尼亚大学戴维斯分校合作推广部，土地、空气与水资源系，2152 Plant and Environmental Sciences Building, Davis, CA 95616。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Eunice Padley，国家林务员，美国农业部自然资源保护局，1400 Independence Avenue, Room 6161-S, Washington, DC 20250。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Deborah S. Page-Dumroese，研究土壤科学家，美国农业部林务局落基山研究站莫斯科林业科学实验室，1221 S. Main Street, Moscow, ID 83843。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Toral Patel-Weynand，主任，森林管理科学研究人员，美国农业部林务局研发部，201 14th Street SW, Washington, DC 20250。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Charles H. (Hobie) Perry，研究土壤科学家，美国农业部林务局北方研究站，1992 Folwell Avenue, St. Paul, MN 55108。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Richard V. Pouyat，荣誉退休科学家，美国农业部林务局北方研究站，Newark, DE 19711。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Jennifer Puttere，土壤科学家，美国内政部土地管理局，3106 Pierce Parkway, Suite E, Springfield, OR 97477。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Daniel D. Richter，土壤学与森林生态学教授，杜克大学尼古拉斯环境学院，9 Circuit Drive, Box 90328, Durham, NC 27708。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Peter R. Robichaud，研究工程师，美国农业部林务局落基山研究站，1221 S. Main Street, Moscow, ID 83843。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Lindsey E. Rustad，研究生态学家，美国农业部林务局北方研究站生态系统变化研究中心，271 Mast Road, Durham, NH 03824。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Michael SanClements，国家生态观测网络高级科学家，地址：1685 38th Street, Suite 100, Boulder, CO 80301。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Kirsten Schwarz，加利福尼亚大学洛杉矶分校城市规划系与环境健康科学系副教授，CA。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); D. Andrew Scott，美国农业部林务局班克黑德国家森林地区护林员，地址：1070 Highway 33, Double Springs, AL 35553。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Richard E. Shaw，美国农业部自然资源保护局新泽西州办公室州土壤学家，地址：2200 Davidson Avenue, 4th Floor, Somerset, NJ 08873。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Yvonne Shih，美国农业部林务局研究与开发处资源助理，地址：1400 Independence Avenue, SW (Mailstop 1120), Washington, DC 20250。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Jane E. Smith，美国农业部林务局太平洋西北研究站林业科学实验室研究植物学家/真菌学家，地址：3200 S.W. Jefferson Way, Corvallis, OR 97331。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Marla J. Stelk，州湿地管理者协会执行主任，地址：32 Tandberg Trail, Suite 2A, Windham, ME 04062。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Kyle Stephens，美国农业部自然资源保护局土壤数据质量专家，地址：1201 NE Lloyd Boulevard, Portland, OR 97232。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Michael Strobel，美国农业部自然资源保护局国家水与气候中心主任，地址：1201 NE Lloyd Boulevard, Suite 802, Portland, OR 97232。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Chris W. Swanston，美国农业部林务局北方研究站气候、火灾与碳循环科学项目负责人，兼美国农业部林务局北方研究站北方应用气候科学研究所主任，地址：410 MacInnes Drive, Houghton, MI 49931。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Katalin Szlavecz，约翰斯·霍普金斯大学莫顿·K·布劳斯坦地球与行星科学系研究教授，地址：226 Olin Hall, 3400 N. Charles Street, Baltimore, MD 21218。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Brian Tangen，美国地质调查局北方草原野生动物研究中心生态学家，地址：5231 S. 19th Street, Lincoln, NE 68512。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Melanie K. Taylor 是生态学家，美国农业部林务局南方研究站森林干扰科学中心，325 Green Street, Athens, GA 30602。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Tara L. E. Trammell 是 John Bartram 城市林业助理教授，特拉华大学植物与土壤科学系，152 Townsend Hall, Newark, DE 19716。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Carl C. Trettin 是团队负责人兼研究土壤学家，美国农业部林务局南方研究站，3734 Highway 402, Cordesville, SC 29434。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Robert Vaughan 是景观生态学高级专家，美国农业部林务局地理空间技术与应用中心，2222 West 2300 South, Salt Lake City, UT 84119。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Daniel J. Vogt 是副教授，华盛顿大学环境与森林科学系，Box 352100, Seattle, WA 98195。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Steven D. Warren 是研究干扰生态学家，美国农业部林务局落基山研究站，735 North 500 East, Provo, UT 84606。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Mary I. Williams 是生态学家，内兹珀斯部落野生动物处，P.O. Box 365, Lapwai, ID 83540。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Stephanie A. Yarwood 是副教授，马里兰大学环境科学与技术系，College Park, MD 20742。]

#block(above: 0.42em, below: 0.42em)[#set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.3em); #set text(size: 9.5pt); Ian D. Yesilonis 是土壤学家，美国农业部林务局北方研究站巴尔的摩野外站，5523 Research Park Drive, Suite 350, Baltimore, MD 21228。]
