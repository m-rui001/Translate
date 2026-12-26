#import "../template.typ": *
#import "../figures/figures.typ": *
#chapter-head(7, [核能发电经济学], [Power Generation from Nuclear Energy], [Valerie Faudon])

政府间气候变化专门委员会（IPCC）将核能与可再生能源以及配备碳捕集与封存（CCS）的化石燃料并列为低碳能源。截至目前，核能已在30多个国家投入使用，并具备大规模部署能力。各国公众对核能的看法差异很大，并对能源政策产生重大影响：英国等一些国家正在发展核能以实现气候目标并保障供应安全，而德国等其他国家则决定逐步淘汰核能。

在2019年的一次会议上，IPCC主席指出，“核电既有相当大的潜力，也存在相当大的不确定性”（Lee 2019）。他补充说，除公众意见外，核电未来几年面临的真正挑战是“与其他非化石燃料技术相比具有成本竞争力，并比过去快得多地部署核电”。他对核能界代表说：“我祝你们成功应对这些挑战，因为气候需要它所能获得的一切帮助。”

本章讨论核能经济学。内容涵盖核能经济学基础，并评述现有机组长期运行和新核电项目的成本驱动因素。随后回顾有关核能可为整个电力系统带来的价值以及在放松管制市场批发电价形成中作用的最新研究。

#heading(level: 3, outlined: true, bookmarked: true)[1 提示：核能的当前与预期作用]

如今，核能为全球低碳电力供应作出重要贡献：

#list-item([•], [截至2020年，全球约有450座核反应堆运行（IAEA n.d.），总装机容量超过400 GWe。核能占全球发电总量的10%以上（OECD-IEA 2019），在欧盟占25%。])

#list-item([•], [得益于核能，自1970年以来已避免超过60 Gt的CO2排放（OECD-IEA 2019），相当于电力部门五年的CO2排放量。核能是世界第二大低碳能源，仅次于水电，也是经合组织（OECD）第一大低碳能源。])

国际机构已指出，要实现2050年碳中和，包括核能在内的所有低碳技术都不可或缺。

#list-item([•], [根据IPPC，“减少与能源相关的CO2排放的战略是稳健且广为人知的：大幅提高能效、扩大电气化以及推动电力供应脱碳”（Lee 2019）。SR1.5报告在“决策者摘要”中描述了四条“1.5C”路径，预计到2050年核电产量将达到目前的2至6倍。])

#list-item([•], [根据IEA，为实现气候目标，清洁电力的扩张速度需要达到目前的三倍（OECD-IEA 2019）。除对能效和可再生能源的大规模投资外，这一路径还应使全球能源电力生产到2040年增加80%。])

#list-item([•], [欧盟委员会的最新参考情景证实，核能与可再生能源的结合将成为2050年无碳能源结构的基础（European Commission 2018）。届时，核能将占总量的约18%。])

#heading(level: 3, outlined: true, bookmarked: true)[2 核能经济学基础]

#heading(level: 4, outlined: true, bookmarked: true)[2.1 生产成本]

核能发电成本与其他任何能源一样，通常包括三个不同组成部分：

#list-item([•], [资本成本：其在新电站平准化度电成本中占比很高，因为包括建设电站的初始投资。核能与风能、太阳能一样，属于高度资本密集型产业。在初始折旧期过后，资本成本的占比会下降，在核电站长期运行的情况下尤其如此。])

#list-item([•], [电站运营成本：包括燃料成本以及运营与维护成本（O&M）。燃料成本占比通常对化石燃料和生物质能较高，对风能和太阳能为零，而对核能则被认为较低，铀的平均成本估计占核电生产总成本的5%。因此，核电站受燃料价格波动的影响小于化石燃料电站：燃料成本上升50%，总体发电成本仅增加5%（Cour des Comptes 2014）。])

#list-item([•], [外部成本：与燃煤或燃气电站不同，核能属于低碳技术，产生的空气污染很少甚至没有。此外，由于受到高度监管，核能必须计入为电站退役以及乏燃料和废物管理与处置提供资金的成本准备。不过，外部成本还可能包括处理超出保险限额的严重事故的成本：在实践中，这类风险（潜在成本高而概率极低）由政府承担。])

#heading(level: 4, outlined: true, bookmarked: true)[2.2 核电站收入]

发电成本是电力零售价格的三个组成部分之一，另外两部分是输配电基础设施成本和税收。

在所谓受监管市场中，发电收入通过监管程序确定，并由公共事业管理机构监督。在“放松管制”市场中，所发电力在批发市场上交易，价格即时按照“merit order”（经济优先次序）逻辑确定：由于电力无法大规模储存，为满足给定需求水平，各类发电机组按照边际成本递增的顺序被调用。

如前所述，核电站燃料成本低，因此边际成本也低：它们通常仅次于燃料成本为零或接近于零的机组（如水电、风电和太阳能）被调用，而先于火电厂（燃煤或燃气）被调用。决定核电站收入的批发电价将由边际机组的可变成本决定，边际机组通常是火电机组。

#heading(level: 3, outlined: true, bookmarked: true)[3 核能长期运行的经济性]

在发达经济体中，目前运行的大多数核电站建于1990年之前，核电装机容量的平均年龄为35年（OECD-IEA 2019）。大多数现役核电站的初始设计寿命为40年，但工程评估已确认它们可以运行更长时间（在美国可达60年甚至80年）。对这些国家而言，支持低碳产能的最快、最便宜的方式之一是实施“长期运行”计划（图7.1）。

过去几年，许多较老核电站的运营方一直在投资此类计划，有些还同时提高了装机容量（即所谓“功率提升”）。在美国，目前有95座核反应堆运行（IAEA n.d.），占全国总发电量的20%，约占美国低碳发电量的50%。约有88座已更新过一次运行许可证，将寿命从40年延长至60年（Patel 2019）。然而，由于其中大多数到2029年将接近这一20年延长期的终点，预计许多反应堆将申请第二次续期，再延长20年。2019年12月，美国核管理委员会（NRC）首次签发运行许可证续期，批准佛罗里达州的2台核反应堆运行超过60年、最长至80年。1

#heading(level: 4, outlined: true, bookmarked: true)[3.1 核电站长期运行的成本驱动因素]

成本估算受反应堆类型、电站状况和监管要求影响（IAEA 2018）。大部分成本与电站翻新有关，特别是更换主要部件以缓解老化或

#fig-image("7.1", [部分国家\/地区核电装机容量年龄结构。（来源：OECD-IEA \[2019\]）], "/figures/fig_07_7_1.png", w: 88%)

技术过时。但成本也来自为满足国家许可证要求变化而进行的安全提升：例如，这些要求源自运行经验教训、行业实践变化和运行经验反馈，或源自事故（如福岛第一核电站）研究和教训。电站投运时未曾考虑到的许多新系统或系统配置可能会被增设。在某些情况下，翻新和安全提升会伴随功率提升，这包括新的许可成本、燃料循环变化以及更换其他一些部件。

#heading(level: 4, outlined: true, bookmarked: true)[3.2 核电站长期运行的竞争力]

根据OECD-IEA（2019），延长核电站寿命是“到2040年提供低碳电力来源最具成本效益的方式之一”。延长轻水堆核电站运行寿命的资本成本通常在每吉瓦5亿美元至11亿美元之间，延长期限为10至20年。与核电长期运行项目相关的平准化度电成本（LCOE）通常在每兆瓦时40–60美元之间。2 正如第四部分将看到的，当考虑核能作为可调度、高可用率（过去20年核电容量因子一直保持在78%至83%之间）、低碳电力来源的全部价值时，核电站延寿的竞争力会更加有利。在下图中，“价值调整平准化度电成本（VALCOE）”是IEA的一项新指标，它将技术成本与对这些价值的估算结合起来（图7.2）。

#fig-image("7.2", [2018年美国各技术平准化度电成本。（来源：IEA，2018年美国各技术平准化度电成本，IEA，巴黎 https:\/\/www.iea.org\/data-and-statistics\/charts\/lcoe-by- technology-in-the-united-states-2018）], "/figures/fig_07_7_2.png", w: 88%)

#heading(level: 3, outlined: true, bookmarked: true)[4 新核电项目经济性]

全球在建核反应堆数量为54座（OECD-IEA 2019），其中大多数位于亚洲，也有一些位于欧洲和美洲。

#heading(level: 4, outlined: true, bookmarked: true)[4.1 近期项目延误与成本超支相关挑战]

过去十年，正如OECD核能机构（NEA）总干事威廉·马格伍德（William Magwood）所言，“若干OECD国家的显著成本超支和延误已对核电竞争力构成挑战，并正在推高对未来项目的风险认知”（OECD-NEA 2020）。随着行业从“第二代”反应堆向安全性更高但建设更复杂的“第三代”反应堆过渡，全球大多数“首台套”（FOAK）项目相对初始估算都出现了显著延误，如表7.1所示：

这种情况在大型复杂基础设施项目的交付中相当常见，尤其是FOAK项目，经济学文献对此已有充分记载。一个众所周知的例子是英吉利海峡隧道的建设，其最终造价是最初预算的两倍。许多研究（McKinsey 2013; Merrow et al. 1981; Yemm et al. 2012）还强调了这些项目前期的“乐观偏差”，以及后续项目中的“快速学习”阶段。

核电项目的延误因两类国家情况而异。一方面，有些国家随时间持续建设新反应堆，或者是因为仍在建设其初始机组群（中国），或者是因为已开始更新部分机组群（俄罗斯）。具有标志性的是，首台投入使用的第三代反应堆在俄罗斯，而首台启动的欧洲压水堆（EPR）在中国。另一方面，有些国家（法国、芬兰、美国）已经停止建设10至15年：这些国家不仅不得不面对首批项目（FOAK）相关的挑战，还必须重新提升其技能和供应链，使其达到核反应堆建设所需的标准。

#heading(level: 4, outlined: true, bookmarked: true)[4.2 新核电项目成本驱动因素]

与可再生能源项目（风电、光伏和水电）一样，核电生产成本在很大程度上由建设阶段的投资成本主导。在一般情形下（见图7.3），据估计投资成本约占生产成本的三分之二。投资成本的一半以上将是建设成本。此外，核电项目的现金流结构要求前期动员大量资本。建设周期和成本，连同资本成本，决定核电站的经济绩效。电站建成后，其运维和燃料成本较低且可预测。

#tab-block("7.1", [近期首台套第三代\/第三代改进型（Gen-III\/III+）项目的建设成本], [
  #set par(first-line-indent: 0pt, justify: false, leading: 0.68em)
  #set text(size: 7.4pt)
  #table(
    columns: (1.55fr, 1.00fr, 1.00fr, 1.00fr, 1.00fr, 1.00fr, 1.00fr, 1.00fr, 1.00fr),
    inset: (x: 3.2pt, y: 2.6pt),
    align: (left + top, center + top, center + top, center + top, center + top, center + top, center + top, center + top, center + top),
    stroke: none,
    table.hline(stroke: 0.85pt),
    table.header([#text(weight: "bold")[类型]], [#text(weight: "bold")[国家]], [#text(weight: "bold")[机组]], [#text(weight: "bold")[开工年份]], [#text(weight: "bold")[初始公布建设工期（年）]], [#text(weight: "bold")[实际建设工期（年）]], [#text(weight: "bold")[装机容量（MW）]], [#text(weight: "bold")[初始公布预算（\$\/kM）]], [#text(weight: "bold")[实际建设成本（\$\/kM）]]),
    table.hline(stroke: 0.45pt),
    [AP1000], [中国], [三门1、2号], [2009], [5], [9], [2 × 1000], [2044], [3154],
    [AP1000], [美国], [沃格特勒3、4号], [2013], [4], [8\/9], [2 × 1117], [4300], [8600],
    [APR1400], [韩国], [新古里3、4号], [2012], [5], [8\/10], [2 × 1340], [1828], [2410],
    [EPR], [芬兰], [奥尔基洛托3号], [2005], [5], [16], [1 × 1630], [2020], [›5723],
    [EPR], [法国], [弗拉芒维尔3号], [2007], [5], [15], [1 × 1600], [1886], [8620],
    [EPR], [中国], [台山1、2号], [2009], [4、5], [9], [1 × 1660], [1960], [3222],
    [VVER1200], [俄罗斯], [新沃罗涅日II-1、II-2号], [2008], [4], [8\/10], [2 × 1114], [2244], [暂无数据],
    table.hline(stroke: 0.85pt),
  )
], note: [资料来源：作者根据NEA整理。])

#fig-image("7.3", [生产与投资成本。（来源：OECD，SFEN）], "/figures/fig_07_7_3.png", w: 88%)

在评估新核电项目成本时，贴现率对LCOE影响很大，而贴现率会因借款人是政府还是私人主体而有很大差异。OECD-NEA（2015）的一项敏感性分析显示，在7%的贴现率下，平均电站建设费用将为45€\/MWh，而在3%的贴现率下仅为20€\/MWh。

#heading(level: 4, outlined: true, bookmarked: true)[4.3 新核电项目成本降低潜力]

近年来，若干报告和研究（OECD-NEA 2020; SFEN 2018）考察了项目经验教训以及降低新核电项目建设成本和资本成本的驱动因素。本节将借鉴这些成果。

从FOAK项目中得到的最重要经验教训和成本驱动因素是，详细设计必须在建设开始前完成并准备就绪，以便将设计规格转化为供应链的具体要求和各建设阶段的计划。例如，在芬兰EPR建设中，对核能复兴的预期以及获得先发优势的希望，促使Areva-Siemens以尚未完成的设计投标，这暴露出大量调整需求；鉴于项目复杂性，这些调整是延误和成本超支的主要部分。相反，台山EPR建设则受益于相关设计以及从弗拉芒维尔（Flamanville）项目获得的第一批经验教训：根据Folz报告（2019），法国弗拉芒维尔3号机组建设的最终成本估计为124亿欧元，而台山两台EPR的总成本估计为123亿欧元，即每台60亿欧元。

除这一关键经验教训外，近期研究还确定了大量降低成本的机会，如图7.4所述：

#fig-image("7.4", [核能成本与风险降低驱动因素。（来源：作者根据OECD-NEA 2020整理）], "/figures/fig_07_7_4.png", w: 88%)

在FOAK阶段，电站设计与有效项目管理之间的相互作用带来一系列降低成本的机会：一个关键例子是在设计过程早期就让供应链参与，以整合建设所需的所有要求。在FOAK之后阶段，持续改进和创新可以带来更多机会：一个例子是预计将“系统工程”和“项目寿命管理”方法引入核工业，这些方法已在航空领域成功实施，可使特定项目中的所有参与方从设计到建设共享相同数据。

从更长期看，与任何其他类型的项目、产品或服务一样，建设成本降低的主要驱动因素是系列效应。当设计成熟度达到适当水平后，设计配置应当冻结，并尽可能多次地系统复制。这样首先可以看到计划效应（研究、鉴定和测试工作可在多个机组间共享）以及供应链中的生产率效应：得益于确定订单带来的可预见性，供应商可以规划和优化其资源与生产工具。20世纪80年代法国核电机组群建设的反馈表明，通过成对建设反应堆可实现最大系列效应（单一厂址建设一对机组可降低成本15%），而至少三对机组的系列建设可降低成本30%（Cour des Comptes 2014; SFEN 2018）。据报道，阿联酋近期四台机组的巴拉卡（Barakah）项目——其首台机组于2020年7月首次达到临界——首台与第四台机组之间的成本降幅已超过50%（Gogan 2019）。或许正是借鉴了这些结论，印度近期确认将建设总计16台相同的700 MW反应堆（IANS 2020），并在首批机组建成后，对……实行“舰队模式”建设。

最后，上文已经说明平准化度电成本对折现率何等敏感。以英国欣克利角C项目为例，英国国家审计署（NAO）表明，通过在各利益相关方之间更好地分配风险，财务成本存在大幅节约的潜力（NAO 2017）。例如，若要求的税后资本回报率从9%（接近EDF Energy在该项目中采用的比率）降至6%（将该项目视为具有相关投资框架的公共基础设施），消费者每千瓦时成本将降低三分之一。还需进一步研究，以确定能够让风险在各参与方之间合理分配的最佳项目治理方式。2019年，英国政府就所谓的受监管资产基础模式（RAB）启动咨询——该模式已用于能源网络等其他形式的基础设施。由于消费者将在电厂建成前就在能源账单中被加收附加费，该模式将降低项目的资本成本（FT 2020）。然而，一些人提出，政府直接出资会是更合理、更有效的解决方案（Ford 2020）。

EDF首席执行官表示，通过充分利用各项成本驱动因素，该公司未来在法国核能项目的目标成本应处于50–70 €\/MWh区间，远低于近期公布的弗拉芒维尔3号机组最新估算值110–120 €\/MWh（Cour des Comptes 2020）。

#heading(level: 4, outlined: true, bookmarked: true)[4.4 颠覆性创新的理由：小型模块化反应堆（SMRs）]

大型第三代核电机组项目的工期延误和成本超支，使人们对一种规模更小、设计更简单的新型颠覆性概念产生了更大兴趣。小型模块化反应堆（SMRs）被定义为等效电功率不超过300 MWe的反应堆，单座反应堆所需的前期资本支出不会那么高，并且将按批量化建设进行设计。事实上，它们有可能在异地专用设施中制造，以提高施工质量和效率，随后在厂址独立安装，或逐模块组装成一座大型核电厂。

除传统的基荷电力外，SMRs还能开拓新的市场和应用：其较小的规模和被动安全特性更适合电网规模较小、核电经验较少的国家。在幅员辽阔的国家，它们可为岛屿（如印度尼西亚）、孤立场址（矿山）和偏远地区（加拿大北部或西伯利亚）供电。在美国，它们可以棕地场址为目标，替代已退役的燃煤电厂。最后，它们还可作为储能的替代方案，在可变可再生能源占比高的电网中进行负荷跟踪，为地方区域供热系统生产热量并实现脱碳（中国或芬兰），进行海水淡化（沙特阿拉伯），或提供低碳工业热并推动复杂工业流程脱碳。

全球有多个不同规模和设计的SMR项目正在推进。其中最先进的可能是美国的NuScale项目，该项目得到美国能源部支持，已达成多个许可审批里程碑，目前正在爱达荷州筹备其首台套项目。

要使SMRs到21世纪30年代初成为可信的选项，就必须在21世纪20年代开发出成功的原型，以证明所公布的优势。特别是，它们需要在系列效应以及简化和标准化方面实现既定目标，尤其因为它们必须抵消某些规模不经济，例如安全系统方面的规模不经济。进入全球市场对于培育批量生产经济性是必要的，但这只有在监管和产业协调统一的情况下才有可能。

#heading(level: 3, outlined: true, bookmarked: true)[5 关于核能价值的新研究]

面对需求的持续变化和不确定性，为保持电力供需的持续平衡，传统电力系统一直依赖可调度发电，如火电厂和水电；这些电源在某些情况下可提供很大的灵活性，因为它们能够在接到通知后短时间内快速增减出力。

所有脱碳情景都表明，未来电力系统需要整合越来越多的可变容量——主要是风电和太阳能发电——以实现气候目标。然而，与此同时，它们还需要关停传统的可调度燃煤和燃气电厂，以实现电力部门净零排放。这是一场真正的范式转变，将对电力系统的管理方式及其成本产生重大影响。

#heading(level: 4, outlined: true, bookmarked: true)[5.1 发电成本之外：“系统成本”概念]

当可变可再生能源（风电和太阳能）占比较低时，其可变性可以很容易地被系统吸收。然而，随着其占比上升，引入可变可再生能源（风电、太阳能光伏）将需要额外的备用容量（如储能）和调节能力（如需求灵活性），以保证电能质量和供需平衡。这还涉及加强电网。在比较不同技术的发电成本时，这些效应会带来需要纳入电力系统的额外成本。经济合作与发展组织核能署（OECD-NEA）最近的一项研究（2019）显示，当可变可再生能源在电力结构中的占比从10%提高到75%时，这些“系统成本”可能从7 €\/MWh增至近45 €\/MWh。

在这一新范式下，讨论每种生产方式的竞争力时，已不能再脱离其所在系统的特征：我们必须考虑电力系统内部的相互依存关系（不可调度电源的占比、储能设施的限制以及其他灵活性来源）以及电力市场结构。新型核电作为一种能够以最低功率运行的低碳电源，实际上必须根据其向系统提供的服务，与水电等其他可控电源，或配备碳捕集与封存的化石燃料电源（煤电、气电）进行比较。

#heading(level: 4, outlined: true, bookmarked: true)[5.2 麻省理工学院（MIT）研究显示，最低成本碳中和组合包含一定份额核电]

麻省理工学院最近的一项研究（2018）详细探讨了实施碳约束如何影响世界不同地区（美国、英国、中国）的最优发电结构。如果碳约束不是决定性因素，那么化石燃料（无论是煤炭还是天然气）通常是成本较低的发电选择。在适度的碳排放约束下，可再生能源发电通常能提供成本较低的替代方案。然而，随着世界寻求电力部门碳排放的更深度削减，可再生能源增量电力的成本会急剧上升。

该研究结论认为，最低成本组合包含相当大比例的核电，且随着核电成本下降，这一比例会显著提高。“深度脱碳”水平——即电力部门排放目标远低于50 gCO2\/kWh——在低碳解决方案组合中纳入核电，有助于尽量降低不断上升的系统成本，从而使实现严格的排放目标更加现实（相比之下，目前全球电力部门排放平均约为500 gCO2\/kWh）。降低核电技术成本，有助于降低实现甚至更为温和的脱碳目标（如100 gCO2\/kWh的排放目标）的成本。

#heading(level: 4, outlined: true, bookmarked: true)[5.3 迈向电力市场监管的重大变革]

多项研究（OECD-NEA 2019；SFEN 2020）表明，随着可变可再生能源在电力结构中占比提高，电价波动性将大幅上升：太阳能和风能发电量很高的时期（会出现价格极低、有时甚至为负的时段）与发电量很低的时期（会出现价格极高的时段）将交替出现。因此，这些研究得出结论：随着可变可再生能源部署规模扩大，其对系统的价值会下降；这对它们在仅能量市场中的融资能力具有重要影响。

在这种环境下，法国核能学会（SFEN）最近的一项研究表明，低碳组合中相当大比例的核电对稳定电价发挥重要作用；由于核电的边际成本不为零，它具有可调度性，能够进行负荷跟踪，以支持太阳能和风能发电的并网消纳。它还为电网提供频率服务，并长期运行（至少60年）。

总体而言，由于大多数发电技术将不得不依靠数量有限的市场高价时段来回收投资成本，这将使投资者更难预测其未来收入。

#heading(level: 3, outlined: true, bookmarked: true)[6 结论]

在2019年报告中，经济合作与发展组织国际能源署（OECD-IEA）针对打算保留核电选项的国家提出了几项主要建议。第一项是保持核电选项开放，并在安全可行的情况下尽可能授权延长现有核电站的运行寿命。第二项是重视可调度性，并以能够恰当体现维持电力安全所需系统服务价值的方式设计电力市场，包括容量可用性和频率控制服务。总体而言，国际能源署建议重视非市场效益，并据此给予相应报酬。

#refs-heading()

#ref-entry[Cour des Comptes (2014) Le coût de production de l’énergie nucléaire, actualisation 2014, Paris, mai. https:\/\/www.ccomptes.fr\/sites\/default\/files\/EzPublish\/ 20140527\_rapport\_cout\_production\_electricite\_nucleaire.pdf]

#ref-entry[Cour des Comptes (2020) La filière EPR, Paris, Juillet https:\/\/www.ccomptes.fr\/fr\/ publications\/la-filiere-epr]

#ref-entry[European Commission (2018): The Commission calls for a climate neutral Europe by 2050, November 28 https:\/\/ec.europa.eu\/clima\/news\/commission-callsclimate-neutral-europe-2050\_en]

#ref-entry[Folz, J.-M. (2019) La construction de l’EPR de Flamanville—Rapport au President Directeur Général d’EDF https:\/\/www.vie-publique.fr\/sites\/default\/files\/rapport\/pdf\/271429.pdf]

#ref-entry[Ford, J. (2020) Britain needs new nuclear, and the government should fund it, Financial Times June 1, 2020.]

#ref-entry[FT (2020) Cost of new Sizewell C nuclear plant put at £20bn, June 26.]

#ref-entry[Gogan, K. (2019), “The potential for nuclear cost reduction”, presentation at IAEA Atoms 4 Climate Conference, Vienna, 7–11 October 2019.]

#ref-entry[IAEA (2018) Economic Assessment of the Long-Term Operation of Nuclear Power Plants: Approaches and Experience, IAEA Nuclear Energy Series NP-T-3.25 https:\/\/www.iaea.org\/publications\/11162\/economic-assessment-of-the-longterm-operation-of-nuclear-power-plants-approaches-and-experience]

#ref-entry[Lee, H. (2019) speech at IAEA’s International Conference on Climate Change and the Role of Nuclear Power; video available at http:\/\/streaming.iaea.org\/21230; transcript available at https:\/\/ideesrecuessurlenergie.wordpress.com\/2019\/10\/19\/ hoesung-leespeech-ipcc-president-from-the-iaea-conference\/]

#ref-entry[IAEA (n.d.) Power Reactor Information System (PRIS) https:\/\/pris.iaea.org\/ PRIS\/home.aspx]

#ref-entry[IANS (2020) Four More Nuclear Power Units with Total Capacity of 3400 MW to Be Built In Haryana, Tamil Nadu. Swarajya magazine July 29, 2020 https:\/\/swarajyamag.com\/news-brief\/four-more-nuclear-power-units-with-total-capacityof-3400-mw-to-be-built-in-haryana-tamil-nadu]

#ref-entry[McKinsey and Co. (2013) A risk-management approach to a successful infrastructure project, Working Paper on Risks n° 52, https:\/\/www.mckinsey.com\/industries\/ capital-projects-and-infrastructure\/our-insights\/a-risk-management-approachto-a-successful-infrastructure-project]

#ref-entry[Merrow, E. M. et al. (1981) Understanding Cost Growth and Performance Shortfalls]

#ref-entry[MIT (2018) The Future of Nuclear Energy in a Carbon Constrained World https:\/\/ energy.mit.edu\/wp-content\/uploads\/2018\/09\/The-Future-of-Nuclear-Energyin-a-Carbon-Constrained-World.pdf]

#ref-entry[NAO (2017) Hinkley Point C—Report by the Comptroller and Auditor General https:\/\/www.nao.org.uk\/wp-content\/uploads\/2017\/06\/Hinkley-Point-C.pdf]

#ref-entry[OECD-IEA (2019) Nuclear Power in a Clean Energy System May 2019 https:\/\/www. iea.org\/reports\/nuclear-power-in-a-clean-energy-system]

#ref-entry[OECD-NEA (2015) Projected Costs of Generating Electricity https:\/\/www.oecd-nea. org\/ndd\/pubs\/2015\/7057-proj-costs-electricity-2015.pdf]

#ref-entry[OECD-NEA (2019) The Cost of Decarbonization: Systems Costs with High Shares of Nuclear and Renewables https:\/\/www.oecd-nea.org\/ndd\/pubs\/2019\/7299system-costs.pdf]

#ref-entry[OECD-NEA (2020) Unlocking reductions in the construction costs of nuclear http:\/\/www.oecd-nea.org\/ndd\/pubs\/2020\/7530-reducing-cost-nuclearconstruction.pdf]

#ref-entry[Patel, S (2019) NRC Issues First Subsequent License Renewals, Extends Nuclear Reactor Life to 80 Years, Power Magazine December 11, 2019 https:\/\/www.powermag.com\/nrc-issues-first-subsequent-license-renewals-extends-nuclearreactor-life-to-80-years\/]

#ref-entry[SFEN (2018) Les coûts de production du nouveau nucléaire français https:\/\/new.sfen. org\/note-technique\/les-couts-de-production-du-nouveau-nucleaire-francais\/]

#ref-entry[SFEN-CL (2020) Peut-on prendre le risque de ne pas renouveler le parc nucléaire français? https:\/\/new.sfen.org\/note-technique\/peut-on-prendre-le-risque-de-ne-pasrenouveler-le-parc-nucleaire-francais\/]

#ref-entry[Yemm, R. et al. (2012) Pelamis: experience from concept to connection, Phil. Trans. R. Soc. A (2012) 370, 365–380 https:\/\/royalsocietypublishing.org\/doi\/pdf\/ 10.1098\/rsta.2011.0312]
