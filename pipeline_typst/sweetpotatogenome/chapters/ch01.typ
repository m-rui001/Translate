#import "../template.typ": *
#import "../cetzfigs.typ": *

#heading(level: 1, outlined: true, bookmarked: true)[第 1 章　甘薯：不再是孤儿作物？]

#block(width: 100%, above: 0.4em, below: 1.0em)[
  #set par(first-line-indent: 0pt, leading: 0.78em, spacing: 0.5em)
  #text(size: 9.4pt, fill: luma(45))[原著者：G. 克雷格·延乔（G. Craig Yencho）#h(2em)单位：美国北卡罗来纳州立大学园艺科学系，罗利，NC 27695]
]

*摘要*　甘薯（_Ipomoea batatas_ (L.) Lam.）是一种全球重要的作物，多年来一直被视为重要的营养与食物来源。然而由于长期未得到全球农业发展议程的足够重视，它曾被称作“孤儿作物”。2000 年以前，尽管甘薯在撒哈拉以南非洲和东南亚的粮食安全中发挥着基础性作用，对其研究、开发与推广的投入却十分有限。近年来，凭借其多用途性、卓越的营养价值以及对多种气候条件的适应能力，甘薯在全球农业优先事项中的地位日益上升。本章综述了甘薯的全球重要性，重点介绍育种家、遗传学家、分子生物学家以及表型组学与数据管理专家如何携手推进我们对甘薯遗传学基础的认识。这些研究促成了稳健分子标记系统的建立，并推动了针对甘薯这样复杂多倍体的数量遗传理论的完善，从而促进了连锁作图和参考基因组开发，并被遗传学家和育种家共同用于作物改良。这些进展以及未来还将涌现的新成果表明，这种用途极为广泛的作物正在摆脱孤儿作物的地位。

*关键词*　甘薯 · 多倍体 · 作物改良 · 基因组学 · 表型组学

== 甘薯的全球重要性

甘薯在全球农业格局中是一种至关重要的作物，为全球数百万人口提供营养、收入和粮食安全。其重要性植根于作为食用、饲用和加工作物的非凡多用途性、营养价值以及对广泛环境条件的适应性，使其成为各类人群——尤其是撒哈拉以南非洲（SSA）和东南亚地区——重要的主食。甘薯之所以备受青睐，不仅在于其健康益处，也在于其烹饪上的多用途性：从传统的烤甘薯、甘薯泥，到甘薯果泥、薯条、薯片、馅饼、面包等创新产品，甚至作为注重健康的食品配料用于牛、家禽和宠物食品生产商。甘薯的全球栽培印证了该作物的灵活性及其融入多种农业生态、文化和饮食环境的能力。每个地理区域都出产独特的甘薯品种，共同构成了该作物全球遗传多样性的一部分。这种多样性不仅是文化瑰宝，也是育种计划的关键资源，可用于培育能够应对未来挑战的新品种。

甘薯广泛种植于全球热带、亚热带和温带地区。它在自给农业中发挥着关键作用，提供粮食安全与营养；同时，在发展中国家和发达国家，甘薯还通过销售鲜薯以及零食、淀粉、动物饲料等附加值产品而成为经济作物。甘薯的双重角色增强了农业社区的经济韧性，促进了发展中和发达国家的农村发展与减贫。它能在贫瘠土壤中生长，并能耐受干旱和土壤质量差等恶劣生长条件，这增强了甘薯作为可持续食物来源的潜力，也使其能够在气候变化与全球粮食需求不断增长的挑战中站稳脚跟。事实上，在撒哈拉以南非洲，甘薯常常是在毁灭性洪水或干旱之后种植的关键作物之一（Loebenstein and Thottappilly 2009；Low et al. 2017；Scott 2021）。甘薯对多样环境的适应性，加上旨在提高产量、抗病性和营养含量的持续研发努力，确保该作物将继续成为全球粮食安全战略的基石。

甘薯的全球生产由若干关键国家主导。根据联合国粮食及农业组织（FAO）的数据，2018—2022 年间甘薯产量排名前十的国家为：中国、马拉维、尼日利亚、坦桑尼亚、乌干达、印度尼西亚、越南、印度、美国和卢旺达（FAO 2024；图 1.1）。这十个国家体现了甘薯的全球重要性，反映出其在维持生计、改善营养和促进经济稳定方面的作用。国际马铃薯中心（CIP）作为国际农业研究磋商组织（CGIAR）成员，对甘薯改良和种质资源保存负有全球使命，据其估计甘薯种植遍及 100 多个国家。

#fig-cetz("1.1", cetz-fig1-1(), [全球甘薯前十大生产国（FAOSTAT 2018–2022）], width: 15.2cm)

中国是迄今为止甘薯生产的全球领先者，该作物在中国国内及全球供应中均发挥着关键作用（图 1.2）。在中国，甘薯被融入各种菜肴和零食，也用于饲料和工业用途，例如生产淀粉粉丝和酒精。在马拉维、尼日利亚、坦桑尼亚、乌干达和埃塞俄比亚等撒哈拉以南非洲国家，甘薯除了因其对不同气候和土壤的适应性而受到重视外，对粮食安全和营养也至关重要。同时，它已成为消费和创收的重要作物，其可观的产量水平反映出它在该地区许多国家农业部门中日益上升的地位。在越南，甘薯用途多样，从直接食用到用作动物饲料和淀粉生产，使其成为关键的农产品；而在印度尼西亚，甘薯是一种传统食物来源，其在食品加工和增值方面的潜力正日益得到认可。在美国，主要生产橙肉甘薯（OFSP），甘薯被视为高价值作物，并越来越多地被美食界意见领袖称为“超级食物”。这大大提高了该作物的知名度；近年来由于消费者对甘薯作为营养且百搭的食品选择的需求不断增加，美国甘薯种植面积和产量均显著增长。目前，美国是全球最大的甘薯出口国之一，其高质量的收获后贮藏和包装设施能够全年向国内和国际市场供应优质甘薯品种。

#fig-cetz("1.2", cetz-fig1-2(), [甘薯产量的地区占比（FAOSTAT 2018–2022）], width: 12.0cm)

== 甘薯：营养宝库与经济引擎

甘薯以其卓越的营养特性享誉全球。事实上，许多消费者组织将甘薯视为超级食物，它富含碳水化合物、膳食纤维、维生素（尤其是橙肉甘薯中以 β-胡萝卜素形式存在的维生素 A）和矿物质，因而是抗击营养不良和维生素缺乏的重要组成部分（Andrade et al. 2009；Scott 2021；Ojwang et al. 2023）。甘薯块根的薯皮和薯肉颜色多种多样，从白色到乳白色、浅黄到深橙、浅紫到深紫。这些颜色不仅为消费者带来强烈的视觉吸引力，还因薯肉中含有的不同植物化学物质和抗氧化剂而提供宝贵的健康益处——这些物质有助于中和体内自由基、减轻氧化应激并降低慢性疾病风险（Truong et al. 2018）。除了这一显著的颜色谱系之外，甘薯的风味与质地也变化极大：风味从极甜到不甜，质地从细腻绵软到硬实质粉，这取决于贮藏根中的淀粉以及 α-淀粉酶和 β-淀粉酶谱。橙肉甘薯品种的培育与推广在撒哈拉以南非洲影响尤为显著，大幅提高了育龄妇女和幼儿等脆弱人群的维生素 A 摄入量（Low et al. 2017；Girard et al. 2021）。这一营养干预在改善健康结局和降低微量营养素缺乏所致疾病负担方面成效显著；不过，橙肉甘薯品种在风味和质地上的差异无疑影响了它们在那些不习惯其略甜、较细腻口感以及总体更浓郁风味的地区的推广。

除营养价值外，甘薯还在数百万人的经济生计中发挥着关键作用。在许多地区，尤其是撒哈拉以南非洲、东南亚和拉丁美洲，甘薯不仅是主粮作物，也是小农户的重要收入来源。该作物生育期短、投入需求低、增产潜力大，对于农业投入和技术获取有限的资源贫乏农户而言颇具吸引力。此外，甘薯加工增值产品市场方兴未艾，从薯条、薯片等加工食品到果泥，以及作为面包制品的小麦粉替代品，再到淀粉和生物乙醇生产等工业用途，为经济发展和多样化开辟了新途径，有助于农村发展和减贫。在美国，过去 20 年间该作物的产值和消费量大幅上升。目前美国是世界最大的甘薯出口国（FAOSTAT 2024），1996—2000 年与 2019—2023 年相比，收获面积的五年滚动平均值和农场总价值分别增长了 70% 和 224%（USDA-ERS 2024）。

== 甘薯的抗逆性与适应性及其营养地位和对可持续农业的贡献

除营养品质外，甘薯最引人注目的特性之一是其对广泛环境条件的适应能力，其亚热带至温带地区的栽培实践便是很好的例证（Loebenstein and Thottappilly 2009；Grüneberg et al. 2015）。甘薯是一种无性繁殖作物，使用从藤蔓上切取的未生根茎尖和茎段插条，或利用贮藏根萌发的芽苗进行栽植；它对多种逆境表现出显著的复原力，包括干旱、洪涝、贫瘠土壤和病害。在气候变化威胁农业生产力和粮食供应的脆弱地区，这种抗逆性对粮食安全尤为关键。甘薯能够在仅需极少水分和肥料的边际土壤中生长，符合可持续农业原则，减少了食物生产的环境足迹。此外，甘薯在轮作和间作系统中也发挥作用，有助于土壤健康和生物多样性，并提供一种天然的病虫害管理策略，从而最大限度减少对化学投入品的需求。这些做法增强了农业可持续性，支持生态平衡，并为后代保存资源。通过传统育种和基因组辅助育种，正在培育抗逆性更强的新甘薯品种，以确保不同农业生态区的可持续粮食生产体系。

== 甘薯改良的主要里程碑

美国国际开发署（USAID）、麦克奈特基金会（The McKnight Foundation）、合作作物研究计划、比尔及梅琳达·盖茨基金会（BMGF，通过 CIP 和 NCSU 向 CGIAR 提供）、以及洛克菲勒基金会（通过 AGRA，即非洲绿色革命联盟）等组织的长期和短期投入，对推动甘薯研究——尤其是在发展中国家——起到了关键作用。其他机构如世界银行、联合国粮食及农业组织（FAO）、非洲开发银行（AfDB）、欧盟（EU）以及英国外交、联邦与发展办公室（FCDO）在提升甘薯的栽培、营养价值和市场潜力方面也发挥了关键作用。这些投入聚焦于多种甘薯改良需求，包括提高作物产量、开发与推广无病种苗计划、提升营养含量以及增强对环境逆境的抗性。通过这些组织以及许多未在此逐一列名的机构的资助，甘薯在缓解饥饿和营养不良——特别是在发展中国家——方面的作用更加凸显。这些组织及其众多国家和国际合作伙伴在研发计划中发挥了关键作用，致力于释放甘薯作为全球粮食安全、营养与可持续农业关键作物的全部潜力。这种支持使育种、病虫害管理、农艺与种苗生产实践以及价值链改进等方面取得了重大进展，并造福了数以百万计的人口，尤其是在资源匮乏的环境中。

== 传统育种与基因组辅助育种在甘薯中的价值

几个世纪以来，传统育种技术一直是作物改良的基石，依靠选择和杂交植物来组合理想性状。在甘薯中，传统育种通常依赖对具有理想性状（如产量、贮藏根大小、形状和颜色，以及对当地生物和非生物胁迫的抗性）的植株进行反复表型选择和/或混合选择。这培育出了风味更佳、更有营养、对病虫害抗性更强的新品种（Grüneberg et al. 2015；Mwanga et al. 2017）。然而，对于甘薯这样一种复杂的同源六倍体，传统的基于表型的育种方法非常不精确，培育并释放一个新品种往往需要 8—10 年甚至更长时间。在当今瞬息万变的环境和市场下，这实在太长了。由于其多倍体性质，通过杂交产生的每个新的分离幼苗群体都会呈现出大量多样的植株类型以及贮藏根形状、颜色和品质，甘薯育种计划可以借此培育新品种。对于甘薯这类无性繁殖作物而言，这样做的好处是每个基因型都有可能成为一个新品种。然而，甘薯育种既耗时又极其困难，因为很难产生足够大的群体来实施选择：每次成功杂交最多只结四粒植物学种子，且大多数亲本存在孢子体和/或配子体不亲和，导致杂交成功率常常低于 30%。这意味着，要产生为寻找成功新品种所需的最佳性状组合而必须抽样的庞大群体是极其困难的；尽管传统育种方法取得了一些进展，但耗时过长。基因组辅助育种为这一问题提供了解决方案。

== 甘薯基因组辅助育种的兴起

基因组辅助育种已在作物改良中取得重大进展，这些工具正开始对甘薯育种产生影响（Mwanga et al. 2017；Yan et al. 2022）。本书后续各章将深入讨论这些主题。借助 DNA 测序、生物信息学和分子生物学的进步，基因组辅助育种能够精确鉴定和操作控制特定性状的基因。这种精确性大有希望，可在传统方法所需时间的一小部分内加快培育出具有目标改良性状的甘薯品种。

基因组辅助育种的关键方面包括标记辅助选择（MAS）、基因组选择（GS）以及 CRISPR-Cas9 等基因编辑技术。MAS 利用与目标性状连锁的分子标记来加速育种进程，而 GS 则利用全基因组标记数据预测个体的育种值。这些方法可以显著提高抗病性、营养含量、风味与质地以及产量等性状的选择效率。基因组辅助育种也有助于探索甘薯复杂的基因组——由于其多倍体性质，这一基因组尤其富有挑战性。了解性状的遗传基础使育种家能够做出更明智的决策，从而快速培育出优良品种。未来可以设想，基因编辑程序将被用于通过导入改良性状来“修正”原本就不错的品种，其方式类似于许多二倍体自交作物中使用的回交策略。

== 甘薯中传统育种工具与基因组辅助工具的结合

传统育种工具与基因组辅助育种工具的整合具有高度互补性：传统育种可从基因组学提供的洞见（如鉴定与目标性状相关的遗传标记）中大为受益。一个极好的例子是甘薯中针对 β-胡萝卜素和淀粉合成以及根结线虫抗性的 KASP 标记的开发（第 8 章；Fraher 2022）。反过来，基因组辅助方法也因传统育种所积累的植物表型及其与环境互作的经验知识而得到增强。将这些方法结合起来，使育种家能够利用甘薯内部的全部遗传多样性。这种多样性是导入新性状和适应不断变化的环境条件的宝贵资源。

如前所述，甘薯复杂的遗传学是快速培育改良品种的主要障碍。通过整合这些技术，速度与精度均可大大提高。传统育种虽然受益于对表型的直接选择，但速度较慢，且往往受制于性状的遗传复杂性。基因组辅助育种则提供精度和速度，尤其适用于难以测定或受多基因控制的性状——这在甘薯中很常见。这些方法的协同作用可用于加速改良品种的培育（第 12 章）。气候变化、新发病虫害以及可持续农业实践的需要，都要求快速培育出适应性强、抗逆且营养丰富的甘薯品种。传统育种与基因组辅助育种的整合将使人们能够更灵活地应对这些挑战，同时发挥两种方法的优势。

== 基因组辅助育种的未来方向与挑战

甘薯中传统育种与基因组辅助育种的整合面临若干挑战，包括需要在基因组技术方面加强能力建设，尤其是在甘薯为主要作物的发展中国家。此外，还必须解决转基因生物（GMO）和基因编辑作物的伦理考量与监管框架问题，以确保公众接受和市场准入。然而，甘薯改良的未来在于育种技术的持续演进，包括人工智能和机器学习在分析复杂基因组与表型数据方面的潜在应用。这些进步将进一步提高甘薯育种的精度和效率，从而培育出不仅高产、营养丰富，而且能够抵御全球环境变化所带来的挑战的品种。

== 表型组学进展对基因组辅助育种的补充

与基因组学一样，表型组学和数据库开发的进步正在改变甘薯育种计划的运作方式。表型组学是对表型组——即生物体随遗传和环境影响而变化的物理与生化性状的总和——的研究，它为更加精确、快速地鉴定目标性状提供了新工具。由于准确可靠的表型鉴定对于鉴定与特定性状相关的基因以及全面理解不同基因型如何响应环境刺激至关重要，表型组学已成为作物改良领域的基石技术。

高通量表型鉴定技术，如利用各种视频和高速数码相机系统进行的光学成像、利用无人机（UAV）和卫星进行的遥感、可见光和不可见光谱方法（如近红外光谱 NIRS）、高效液相色谱（HPLC）和气相色谱（GC）等化学分析手段，使得快速、准确地测定甘薯的广泛性状成为可能。这些性状包括贮藏根的大小、形状、颜色、营养含量以及对病虫害的抗性。通过自动化数据采集过程，研究人员可以在传统方法所需时间的一小部分内评估数千株植物，从而加速优良基因型的鉴定与选择。通过详细的表型评估，表型组学正越来越多地支持培育营养品质改良的甘薯品种，例如提高维生素、矿物质和抗氧化剂的含量。同时，它也使选择产量更高、整体作物表现更佳的基因型成为可能，从而兼顾营养安全与粮食生产效率的双重挑战。

基因组和表型组数据的激增，促使人们开发复杂的数据库来存储、管理和分析这一海量信息。这些数据库已成为现代作物改良流程不可或缺的组成部分，为数据驱动的决策和育种策略奠定基础（Morales et al. 2022）。诸如第 11 章所介绍的高级数据库，将表型数据与基因组、环境和农艺信息整合起来，为研究人员和育种家创建多维度的资源。这种整合有助于加深对基因型、表型和环境之间复杂相互作用的理解，从而识别与理想甘薯特性相关的性状和基因。这些现代数据库平台设计得易于访问且用户友好，鼓励全球研究界开展合作与数据共享。通过集中管理甘薯数据，这些平台还促进了国际合作、种质与信息交流，并加快了作物改良的步伐。

== 小结

总之，甘薯的前景一片光明。科学界、资助机构和农民的共同努力，加上育种、基因组学和食品科学领域的技术进步，正在为甘薯在全球农业中发挥更大作用铺平道路。甘薯已成为抗击饥饿和营养不良的关键角色，其潜力正日益得到全世界的认可和挖掘。甘薯从孤儿作物转变为日益重要的作物，证明了创新、投入与协作在应对粮食安全和营养领域一些最紧迫挑战方面的力量。然而，甘薯的潜力尚未得到充分挖掘。采后损失、改良品种获取受限以及价值链欠发达等挑战，阻碍了该作物对全球粮食安全和经济发展的贡献。应对这些挑战需要综合努力，包括研发、能力建设和政策支持。同样，人们对甘薯作为富含健康促进化合物的功能性食品的兴趣日益增长，也为食品系统创新提供了契机（Nakitto et al. 2022）。随着消费者对健康与营养意识的增强，对能够提供超越基本营养之健康益处的食品的需求也在增长。甘薯凭借其丰富的营养谱和生物强化潜力，正站在这场潮流的前沿，为开发新型食品和增加全球农民收入提供了大量机会。显然，甘薯已不再是孤儿作物，它是一种充满经济机遇的成熟作物。

*致谢*　本研究经费由比尔及梅琳达·盖茨基金会（OPP1052983 和 OPP1213329）通过甘薯改良基因组工具项目（GT4SP）和甘薯遗传进展与创新种苗系统项目（SweetGAINS）提供，并得到北卡罗来纳州甘薯委员会、北卡罗来纳州作物改良协会（NCCIA）、北卡罗来纳州基础种苗生产者有限公司（NCFSP）以及美国农业部国家食品与农业研究所特色作物研究计划（项目号 2021-51181-35865）的资助。作者声明无利益冲突。

#heading(level: 2, outlined: false, bookmarked: false)[参考文献]
#refs-wrap[
Andrade M, Barker I, Cole D, Dapaah H, Elliott H, Fuentes S, Grüneberg W, Kapinga R, Kroschel J, Labarta R, Lemaga B, Loechl C, Low J, Lynam J, Mwanga R, Ortiz O, Oswald A, Thiele G (2009) Unleashing the potential of sweetpotato in Sub-Saharan Africa: current challenges and way forward. International Potato Center (CIP), Lima, Peru. Working Paper 2009-1, 197 p.

Food and Agriculture Organization (FAO) of the United Nations (2024) FAOSTAT crops and livestock products. https://www.fao.org/faostat/en/#data/QCL. Accessed 04 Apr 2024

Fraher S (2022) Advancing molecular tools for the accelerated release of root-knot nematode resistant sweetpotato varieties. MS Thesis, Dept. of Horticultural Science, North Carolina State University

Girard A, Brouwer A, Faerber E, Grant F, Low J (2021) Orange-fleshed sweetpotato: Strategies and lessons learned for achieving food security and health at scale in Sub-Saharan Africa. Open Agric 6(1):511–536. https://doi.org/10.1515/opag-2021-0034

Grüneberg WJ, Ma D, Mwanga ROM, Carey EE, Huamani K, Diaz F, Eyzaguirre R, Guaf E, Jusuf M, Karuniawan A, Tjintokohadi K, Song Y-S, Anil SR, Hossain M, Rahaman E, Attaluri SI, Somé K, Afuape SO, Adofo K, Lukonge E, Karanja L, Ndirigwe J, Ssemakula G, Agili S, Randrianaivoarivony JM, Chiona M, Chipungu F, Laurie SM, Ricardo J, Andrade M, Fernandes FR, Mello AS, Khan MA, Labonte DR, Yencho GC (2015) Advances in sweetpotato breeding from 1992 to 2012, pp 3–68. In: Low J, Nyongesa M, Quinn S, Parker M (eds) Potato and sweetpotato in Africa: transforming the value chains for food and nutrition security. CAB International, UK, 662 pp

Loebenstein G, Thottappilly G (eds) (2009) The sweetpotato. Springer Science+Business Media, B.V.

Low JW, Mwanga ROM, Andrade M, Carey E, Ball A-M (2017) Tackling vitamin A deficiency with biofortified sweetpotato in sub-Saharan Africa. Glob Food Sec 14:23–30. https://doi.org/10.1016/j.gfs.2017.01.004

Morales N, Ogbonna AC, Ellerbrock BJ, Bauchet GJ, Tantikanjana T, Tecle IY, Mueller LA (2022) Breedbase: a digital ecosystem for modern plant breeding. G3-Genes Gen Genet 4. https://doi.org/10.1093/g3journal/jkac078

Mwanga ROM, Andrade MI, Carey EE, Low JW, Yencho GC, Grüneberg WJ (2017) Sweetpotato. In: Campos H, Caligari PDS (eds) Genetic improvement of tropical crops. Springer, Switzerland. 346 pp.

Nakitto M, Johanningsmeier SD, Moyo M, Bugaud C, de Kock H, Dahdouh L, Forestier-Chiron N, Ricci J, Khakasa E, Ssali RT, Mestres C (2022) Sensory guided selection criteria for breeding consumer-preferred sweetpotatoes in Uganda. Food Qual Prefer 101:104628

Ojwang SO, Okello JJ, Otieno DJ, Mutiso JM, Lindqvist-Kreuze H, Coaldrake P, Mendes T, Andrade M, Sharma N, Gruneberg W, Makunde G (2023) Targeting market segment needs with public good crop breeding investments: a case study with potato and sweetpotato focused on poverty alleviation, nutrition and gender. Front Plant Sci 14:1105079

Scott GJ (2021) A review of root, tuber and banana crops in developing countries: past, present and future. Int J Food Sci Technol 56(3):1093–1114

Truong VD, Avula R, Pecota K, Yencho C (2018) Sweetpotato production, processing, and nutritional quality. In: Siddiq M, Uebersax MA (eds) Handbook of vegetables and vegetable processing, 2nd edn. John Wiley & Sons Ltd. https://doi.org/10.1002/9781119098935.ch35

USDA-ERS (2024) Cash receipts by state. USDA Economic Research Service. Available at: https://data.ers.usda.gov/reports.aspx?ID=17843#P75c06e7c4c1345309ddfdedba11aae3f_2_17iT0R0x33. Accessed 24 Jan 2024

Yan M, Nie H, Wang Y, Wang X, Jarret R, Zhao J, Wang H, Yang J (2022) Exploring and exploiting genetics and genomics for sweetpotato improvement: status and perspectives. Plant Commun 3(5):100332. https://doi.org/10.1016/j.xplc.2022.100332
]
