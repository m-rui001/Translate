#import "../template.typ": *
#import "../figures/figures.typ": *
#chapter-head(12, [潮汐与波浪发电], [Power Generation from Tides and Waves], [])

#heading(level: 3, outlined: true, bookmarked: true)[Dhruv Bhatnagar、Danielle Preziuso 和 Rebecca O’Neil，Jan Alam、Saptarshi Bhattacharya 和 Sarmad Hanif 撰稿]

#heading(level: 3, outlined: true, bookmarked: true)[1 引言]

海洋波浪和潮汐有潜力满足世界能源需求的很大一部分。水的密度高于空气，海洋力量强大，而且全球沿海地区往往人口密集，存在相应的电力负荷。然而，迄今为止，海洋资源能量捕获技术的商业开发仍然有限：2018年全球仅发电1.2 TWh，而全球电力需求为23,000 TWh（International Energy Agency 2019a, b）。

目前，海洋能装置的成本和技术不确定性仍然是扩大应用规模的主要障碍。然而，随着可再生能源技术日趋成熟，并通过政策干预、经济发展、发电激励和有力的研发计划变得更具可行性，海洋能技术越来越有希望实现商业化。

本章讨论迄今为止海洋能项目的发展、部署和运营的经济因素以及未来的商业化路径。虽然海洋可再生能源技术包括海洋温差转换技术和海流装置等多种装置，但本章重点关注波浪能和潮汐能领域。

#heading(level: 3, outlined: true, bookmarked: true)[2 资源、技术与部署]

潮流能捕获装置和波浪能转换器（WECs）在设计、规模、开发阶段和技术成熟度方面可能存在很大差异。鉴于这种多样性，评估经济潜力最有用的共同参照是潮汐能和波浪能资源特征及其赋存情况。

#heading(level: 4, outlined: true, bookmarked: true)[2.1 潮流能装置]

潮流通常由地球自转、天体相对于地球的位置以及当地水深地形（即海洋深度和地形）驱动。潮流是双向的，但通常是一维的，因为特定潮汐通常沿一个矢量涨落。潮汐装置可以安装在海底并抬升至水流中，也可以悬挂在水面。最终，可捕获的能量多少取决于潮流速度。

最简单且最主要的潮流能装置形式是水平轴流式水轮机，其外形大致类似水平轴风力发电机，运行方式也相似。目前正在开发多种其他装置类型，包括潮汐风筝、振荡水翼、导管式水轮机和螺旋式水轮机（Roberts et al. 2016; U.S. Department of Energy 2015）。所有这些技术都不同于潮汐拦河坝：后者配置用于从潮位变化而非潮汐水平水流中提取能量，并已商业应用数十年。

由于资源特性，潮汐能被认为具有可变性，但其变化高度可预测，这不同于其他可再生资源（如风能和太阳能），后者需要大量短期预测和能量储备来补偿天气状况。潮汐模式通常呈正弦曲线，但在短距离内强度和模式可能出现巨大差异。如图12.1所示，相距不到20英里，美国西北部华盛顿州阿德默勒尔蒂湾（Admiralty Inlet）的最大流速在一天内可能达到华盛顿州塞奎姆湾（Sequim Bay）最大流速的两倍以上，并随时间呈现显著不同的资源模式。

#heading(level: 4, outlined: true, bookmarked: true)[2.2 潮流能装置部署]

尽管潮汐装置尚未实现公用事业规模部署，但已有成功的并网部署和样机测试。迄今为止最成熟的潮流涡轮机装置是 SIMEC Atlantis Energy 的 SeaGen 装置，安装于英国北爱尔兰斯特兰福德湾（Strangford Lough），于2008年并网（MacEnri et al. 2013）。在该装置于2019年完全退役之前，这套1.2 MW系统在其寿命期内发电超过11.6 GWh，这些电力由 ESB Independent Energy 通过购电协议购买（SIMEC Atlantis Energy 2019; Renewable Technology 2017）。

#fig-image("12.1", [美国华盛顿州阿德默勒尔蒂湾和塞奎姆湾的潮流流速\[米\/秒\]。数据来自《美国潮流能发电潜力评估》（Haas et al. 2011）], "/figures/fig_12_12_1.svg", w: 88%)

近年来，欧洲海洋能源中心（EMEC）已接纳并测试了多个样机，包括 Orbital Marine Power 的 SR2000 潮流涡轮机，该机组于2016年在该设施下水。在 EMEC 运行的前12个月里，这套2 MW浮式双涡轮机系统发电超过3 GWh（Orbital Marine Power 2020）。北美也开展了试点项目，Sustainable Marine Energy 于2019年2月在加拿大新斯科舍省格兰德通道（Grand Passage）测试其280 kW的 PLAT-I 潮流能平台。该项目迄今已成功发电，且未对海洋野生动物造成明显负面影响。不过，该项目尚未并网（Sustainable Marine Energy 2019a）。

2019年9月，Sustainable Marine Energy 宣布获得新斯科舍省能源与矿业部颁发的许可证，可通过购电协议向 Nova Scotia Power 售电。该公司预计将与 Minas Tidal LP 合资，在芬迪湾开发9 MW潮汐能装机容量（Sustainable Marine Energy 2019b）。法罗群岛电力公司 SEV 于2018年11月授予 Minesto 一份购电合同，部署两套其潮汐风筝装置。欧盟委员会的中小企业工具计划于2019年6月向 Minesto 和 SEV 提供250万欧元赠款，以支持这些装置的安装（Minesto）。截至2020年4月，作为“深绿岛屿模式项目”（Deep Green Island Mode Project）的一部分，Vestmannasund 两套潮汐风筝的选址许可均已获批（Minesto 2020a）。

#heading(level: 4, outlined: true, bookmarked: true)[2.3 波浪能转换器]

波浪从根本上是一种波动的能源。海洋表面波由风在海面上的运动形成。一旦产生，它们可以传播很远的距离。当它们到达远离生成区域的地点时，被称为涌浪。虽然波浪在峰值强度和平均强度之间表现出很大变化，但也呈现季节性规律。海洋波浪的行为可按振幅、相位和方向性分类。

与潮汐能装置不同，波浪能转换器有多种设计（Falcão 2010; Drew et al. 2009）。点吸收器、振荡波浪涌装置、衰减器和振荡水柱是最常见的装置分类，其中前三类技术通常由一个或多个浮体组成，利用波浪引起的浮体与参考系（如海床）之间的相对平移运动和\/或旋转运动发电。振荡水柱的不同之处在于，它由一个被困在水柱上方的气柱组成；入射波浪导致水柱升降，推动空气通过涡轮机，从而发电。大多数装置为“波浪到电力”式，即在单个装置内发电，然后在阵列内汇集，并通过输出电缆将电力输送至岸上。其他液压装置专为近岸环境设计，将水泵送到岸上的发电设备。

#heading(level: 4, outlined: true, bookmarked: true)[2.4 波浪能转换器（WEC）部署]

与潮流能装置一样，波浪能转换器尚未实现商业开发，但世界各地已部署和测试了多种波浪能转换器，其中许多已接入当地电网。2011年，西班牙电力公司 Ente Vasco de la Energía 支持在西班牙穆特里库（Mutriku）港口防波堤中集成部署一套300 kW振荡水柱系统。该系统也是世界上首个接受测试的多涡轮机波浪能转换器系统（International Energy Agency—Ocean Energy Systems 2016）。在澳大利亚，Carnegie Clean Energy 已部署多个成功的试点项目。花园岛（Garden Island）附近的珀斯项目包括三个完全浸没的浮标，它们接入电网并连续运行了12个月。该项目还配套建设了一座海水淡化厂以生产淡水（Carnegie Clean Energy），澳大利亚国防部根据购电协议签订了发电采购合同（Sawyer 2017）。北美也已有并网波浪能转换器部署。美国首个并网装置是 Northwest Energy Innovations 于2015年在美国海军夏威夷波浪能测试场部署的18 kW Azura 技术装置（Whitlock 2015）。

#heading(level: 3, outlined: true, bookmarked: true)[3 成本驱动因素]

#heading(level: 4, outlined: true, bookmarked: true)[3.1 技术成本驱动因素]

与现有其他发电技术相比，波浪能和潮汐能装置的预期部署成本相对较高。如上所述，部署一直由小规模项目或试点组成，旨在水中测试技术、其发电情况、与海洋环境的相互作用以及并入电力系统的情况。由于缺乏制造标准化、供应链协同，也未能与海事行业应用交叉以实现规模经济和供应保障，项目所需的装置开发仍是定制化过程，从而带来建设成本和延误。

海洋运行环境带来特殊危害，相应地也带来新的、不可避免的成本。海水含有会腐蚀材料和涂层的矿物质。水生生物会与部署装置相互作用，引发环境问题并触发监管要求。波浪能装置有意设计为可移动，机械部件外露，且浸没深度不断变化。潮汐和波浪能装置将需要特殊防护，如先进涂层、耐腐蚀材料或防护外壳。由于供应链定制化、船舶和设备专用以及作业窗口有限，海上部署可能受到限制。世界各地的研发计划推动了战略性投资以降低这些成本（U.S. Department of Energy 2019b; International Energy Agency 2019b）。单个波浪能转换装置的额定功率输出容量必须显著高于其平均功率输出，以应对波浪强度的自然波动（Yu et al. 2018）。

#heading(level: 4, outlined: true, bookmarked: true)[3.2 系统成本：平准化度电成本]

平准化度电成本（LCOE）是比较不同发电技术成本效益的最常用指标。例如，常被引用的 Lazard 估算即按 LCOE 比较各种技术（Lazard 2019）。与单位额定功率安装成本等简单表示方法相比，LCOE 通过考虑实际发电量，能更全面地反映能源项目的情况。

LCOE 指标将项目全寿命期成本的现值与项目全寿命期内将产生的能量之比。LCOE 的单位是单位能量的货币量，在美国即美元\/千瓦时。其计算如图12.2所示：

该指标认识到项目成本随时间变化，以及可再生能源项目的选址决定资源强度和可用能量。发电量的差异会影响 LCOE 等式的分母：项目每年可生产的能量越多，

#fig-image("12.2", [平准化度电成本的简化公式], "/figures/fig_12_12_2.svg", w: 96%)

度电成本就越低。在政府考虑激励新技术时，LCOE 在很大程度上一直是首选指标，也是判断哪些创新技术接近商业可行性以及是否可考虑纳入未来年度投资的主要筛选标准。

小型和早期开发的潮流能与波浪能项目的 LCOE 估算范围为：潮流能400—800美元\/MWh（Jenne et al. 2015; IEA-OES 2015），波浪能250—2000美元\/MWh（IEA-OES 2015）。相比之下，在加利福尼亚州选址的太阳能为49美元\/MWh、风能为57美元\/MWh、联合循环天然气发电厂为119美元\/MWh（Neff 2019）。

波浪能和潮汐能 LCOE 值的高度可变范围也反映在电力公用事业部门规划文件所用的估算中。对按2019年美元调整后的美国公用事业综合资源规划（IRPs）进行审查发现，潮汐能和波浪能部门从最低值到最高值的成本比均超过6:1。海上风电的范围较低，为5:1。这一范围仍仅以极少数数据点表示：潮汐能数值只有4个观测值可供概括，而海上风电和波浪能各有8个观测值。见图12.3。

相对于其他发电资源，潮汐和波浪能装置的估计 LCOE 要高出约一个数量级。由于潮汐和波浪能装置尚未商业化，且价值范围宽泛也证明了这一点，这些成本估算仍是猜测，不能被视为未来平准化度电成本的可靠比较基准或衡量标准。太阳能电池板和风力涡轮机在早期开发阶段也曾有类似高的平准化度电成本。2010年，公用事业规模太阳能光伏（PV）的全球加权平均 LCOE 约为370美元\/MWh。自那时以来，平准化度电成本已下降77%（IRENA）。

研究表明，波浪能装置有潜力与海上风电场共址，因为这两种发电资源可以互补，共址可降低两种资源单位发电量的成本（Reikard et al. 2015; Chozas et al. 2012）。同样，储能特别适合与潮汐能项目配对。潮汐能固有的可预测性和周期性使其非常适合与有限容量的储能装置耦合。与储能混合有可能通过减少功率输出随时间的波动来改变潮汐能项目的竞争力；然而，引入储能会增加项目成本，并因往返效率而略微减少现场净发电量（Zhou et al. 2013; Ben Elghali et al. 2019）。

#fig-image("12.3", [美国公用事业综合资源规划（IRPs）中报告的潮汐发电、波浪发电和海上风电 LCOE（折算为2019年美元）。数据点部分透明，因此颜色较深的点表示不止一份 IRP 报告了所示数值的 LCOE。（Cooke et al. 2020）], "/figures/fig_12_12_3.svg", w: 88%)

尽管 LCOE 被广泛使用并涵盖可再生能源项目的经济寿命期，但它只能反映特定能源项目价值的一部分。LCOE 未能捕捉发电商提供的其他一系列潜在价值流，尤其是对电网运行至关重要的服务（The University of Texas at Austin Energy Institute 2020; Ueckerdt et al. 2013）。过去，当能源系统完全由可调度资源组成——其出力可调节以满足负荷，且技术属性差异很小（即大型集中式发电厂，运行数十年，所需土地和燃料供应量相近）——LCOE 是直接比较不同技术的合适指标。如今，人们日益认识到各种技术属性和差异化因素的范围，以及除简单电能之外对电网可靠性的贡献，这些都需要衡量和计入。

仅从成本角度看，海上能源项目要与陆上能源项目竞争总是面临挑战。因此，评估潮汐能和波浪能资源相对于未来电网条件的经济竞争力，更好的方法是依据这些资源的独特价值和属性，而不是仅依据其成本。为了考察未来潜在的开发市场和经济机遇，本章其余部分讨论潮汐能和波浪能装置可为全球能源系统提供的独特或竞争优势价值。

#heading(level: 3, outlined: true, bookmarked: true)[4 经济价值：相关市场与应用]

虽然在海洋环境中运行会带来成本影响，但在某些市场中，波浪能和潮汐能资源的这一属性可能提供竞争优势。开发机会可能存在于多种市场，特别是偏远和岛屿社区、军事基地，以及受限电网和可再生能源占比较高的电网。此外，海事应用也可能提供市场机会。

#heading(level: 4, outlined: true, bookmarked: true)[4.1 偏远和岛屿社区]

在电价高且稳定燃料供应（如柴油）获取困难的地方，潮汐能和波浪能开发更具前景。这些地方往往是拥有小型电网的偏远和岛屿社区。

岛屿和沿海社区往往处于气候影响的最前沿，并且有强烈的动力转向更清洁的能源（Dornan and Shah 2016）。除了提供清洁能源外，偏远社区可再生能源资源的开发还可以在创造就业、经济发展和减少排放方面带来效益（Shirley and Kammen 2013）。潮汐能和波浪能资源有助于避免化石燃料使用的影响，并应对与其他可再生能源技术整合相关的挑战（即太阳能或风能的波动性、间歇性和缺乏可预测性）。研究表明，海洋能资源可以避免为偏远沿海地点进行输电投资（Robertson 2010; Moazzen et al. 2016）；作为一种可预测的资源，海洋能所需的整合成本仅为其相关成本的一小部分，并支持其他资源的整合；并且，要实现可再生能源的高物理渗透水平，具有季节性变化的冬季峰值资源（如海洋能）可能很有价值。在能源组合中使用海洋能可以增加资源多样性，降低对电网和燃料供应中断的脆弱性，并减少对燃料价格波动的敞口。

以下示例突出了与潮汐能和波浪能装置相关的独特价值，并说明了更广泛的市场机会潜力。

#heading(level: 4, outlined: true, bookmarked: true)[4.2 法罗群岛（资源互补性）]

法罗群岛的电力公司 SEV 已评估使用潮汐能，作为其实现 100% 可再生能源发电组合的途径之一。SEV 发现，潮汐能可以提供稳定且可预测的出力，与风能、水力发电和太阳能光伏等其他季节性变化的资源形成互补。SEV 预计，这些资源与抽水蓄能和电池相结合，可以使其成功且可靠地实现 100% 清洁发电组合。否则，这将需要对风能和太阳能资源进行大量过度建设（Katsaprakakis et al. 2019）。该电力公司目前正在开展前述试点项目，以展示潮汐能的利用；如果成功，打算用更大的潮汐涡轮机组扩大这一工作（Minesto 2020b）。

#heading(level: 4, outlined: true, bookmarked: true)[4.3 阿拉斯加（燃料供应与资源可得性）]

美国阿拉斯加州有若干偏远社区。其中许多社区未接入大型电网，能源自给自足，主要或完全依赖柴油发电提供电力（Beatty et al. 2010）。人们对于利用可再生能源为这些社区提供可靠且不依赖燃料的电力有着浓厚兴趣，以减轻使用柴油发电的高昂成本，这些成本源于高昂的燃料成本（由于运输）和供应链的不确定性。运输的柴油燃料可能因天气或其他因素而中断，因此使用本地、可靠且可得的资源可能带来韧性效益。阿拉斯加的伊吉吉格（Igiugig）社区已部署了一台河流水流装置，其原理类似于潮汐能；尤卡塔特（Yukatat）社区正在评估波浪能转换器的潜力，以测试这些资源提供电力的能力，并减少其对化石燃料发电的使用和依赖（Alaska Center for Energy and Power 2016; ORPC 2020）。

#heading(level: 4, outlined: true, bookmarked: true)[4.4 加勒比和印度洋岛屿（土地利用）]

波浪能和潮汐能装置的另一个优势是陆地占地面积小，仅限于一条电缆和用于并网的岸上辅助设备。岛屿上土地是稀缺商品，且面临多种用途竞争。随着可再生能源需要大幅增加以实现气候目标，在可用土地稀缺的地区将可再生能源资源布置在海上，其效益日益增加。在 2017 年为加勒比公用事业公司编制的综合资源规划中，Pace Global 发现利用海洋能，特别是海洋温差能转换（OTEC），具有优势，因为与其他资源相比，其开发所需土地显著更少（Pace Global 2017）。同样，塞舌尔能源委员会批准了一项为期 25 年的购电协议，用于在马埃岛附近潟湖建设一个 4 MW 的漂浮式太阳能项目；非洲法律支持机制指出，该电站提供清洁能源发电，同时避免了岛屿土地受限的挑战（Bellini 2020）。

#heading(level: 4, outlined: true, bookmarked: true)[4.5 军事基地]

世界各地有若干偏远军事基地：位于一国大陆边界内但未接入电网的偏远前哨，或位于岛屿或他国领土上的偏远前哨。能源是军事行动的关键需求，这些基地必须始终拥有可靠电力，尤其是在恶劣天气事件和军事冲突期间；当这些基地严重依赖进口柴油时，这就成为问题（Defense Science Board 2016）。同样，还有许多接入电网的基地依赖电网输送的电力，而在应急事件中这种电力容易中断（Samaras et al. 2019）。例如，2011 年 4 月，一场龙卷风使位于阿拉巴马州亨茨维尔的美国陆军红石兵工厂基地停电八天，导致基地关闭，关键活动依赖柴油备用发电机。到停电结束时，这些发电机的燃料储备几乎耗尽（Marqusee et al. 2017）。

近来，军队已探索使用替代资源，特别是配备储能的资源，以减少对柴油的依赖；这不仅避免了成本和排放，还实现了其首要目标，即在柴油供应不再可得时确保行动持续进行（Samaras et al. 2019）。潮汐能和波浪能装置由于具有更好的可预测性和周期性，可以替代化石燃料发电；例如在微电网中与间歇性可再生能源技术和储能结合实施时，可支持负荷。此外，与太阳能或风能相比，潮汐能和波浪能装置可以通过提供更高水平的持续发电来增强韧性（Newman 2020）。下面的图 12.4 使用微电网调度模型的输出突出了这一价值。该箱线图显示了在 100 次模拟中，对于一个由柴油发电机、电池、太阳能光伏和潮汐能供电的假设负荷微电网，在不同电网停电时长下确保能源供应时，通过增加潮汐能资源而非太阳能光伏资源所带来的可再生能源容量、电池容量、柴油发电机容量和柴油燃料消耗的削减百分比。

#heading(level: 4, outlined: true, bookmarked: true)[4.6 受限电网与高比例可再生能源电网]

发电来源可能远离大型和偏远沿海电力负荷，这意味着需要输电基础设施来确保这些长距离的可靠电力输送。沿海地区的输电服务可能受到容量限制，使得难以向系统增加新的电力负荷，从而抑制经济增长。安装新的输电基础设施是一项成本高昂且受空间约束的事情（ScottMadden 2020）。此外，沿海输电和配电线路可能是单点故障，一旦线路突然不可用，这些社区便没有冗余（Hasan et al. 2013）。我们在美国北卡罗来纳州的沿海城市看到了这方面的例子，在那里极端

#fig-image("12.4", [在 100 次模拟中，对于一个由柴油发电机、电池、太阳能光伏和潮汐能供电的微电网所服务的假设负荷，在不同停电时长下，通过增加额外的海洋可再生能源（MRE）而非光伏容量来满足 100% 正常运行时间，所导致的所需可再生能源容量、电池容量、发电机容量和燃料使用量的削减百分比。（Newman 2020）], "/figures/fig_12_12_4.svg", w: 88%)

天气事件（如飓风）以及不可预见的偶发事件导致主要旅游地点大面积停电（Bohatch 2017; Dalesio 2014）。

在此类受限地区布置潮汐能和波浪能装置，可以提供清洁可再生能源，并为系统带来独特效益，例如推迟或减少对配电和输电系统的投资、提供辅助服务（如频率和电压支持）以及改善局部电能质量。另一个效益是支持原本能源受限地区的经济发展（Oregon Department of Energy 2012）。最后，为实现可再生能源目标所需的基础设施扩建，特别是当政策包含资源邻近性要求时（例如直接接入某个州或特定电力公司的电力系统），可能对可用土地造成难以承受的需求，从而为潮汐能和波浪能资源创造另一个机会（ScottMadden 2020）。

波浪能和潮汐能装置的出力将比太阳能或风能等可再生能源更可预测。这一优势使潮汐能和波浪能资源能够以其他多种方式为电网带来效益，包括容纳最优数量的互补资源、管理配电和输电系统，以及因持有更少运行备用而降低成本。波浪能和潮汐能的发电特性在年度、季节和日周期尺度上与风能和太阳能资源的可得性互补。这些资源填补了可再生能源发电水平日益提高的电网中的关键资源时序缺口。更广泛的多元化可再生能源组合带来地理多样性，支持资源充裕性，并降低可靠性风险。

#heading(level: 4, outlined: true, bookmarked: true)[4.7 苏格兰（储能整合）]

2018 年，Nova Innovation 将特斯拉电池储能系统与苏格兰的设得兰潮汐阵列整合，并扩大了该场址的发电容量（Renewable Energy Magazine 2018）。该系统可以在发电高峰时储存多余的潮汐能，然后在装置出力较低或无出力期间释放储存的潮汐能。由于其净发电出力相对平稳，该设施被称为全球首个“基荷”潮汐发电设施（Nova Innovation 2019）。

通过与储能耦合，潮汐能或波浪能设施可以实现更好的可控性，并提供可调度的发电形式。研究人员已探索将非电池储能解决方案与海洋能耦合。虽然规模相对较小，但一套产氢能力为 220 kg H2\/日的电解槽已利用潮流能装置原型机作为电力输入而开发出来，该电解槽利用电力分解水以产生氢气（H2）（ITM Power 2017）。该系统产生的氢气可以在需求增加时用于发电，其持续时间可能远长于标准商业电池技术目前通常允许的四小时限制。这样的系统还可以用于为燃料电池车辆和其他交通系统供应燃料（U.S. Department of Energy 2019a）。这些进展表明，将海洋能装置与各类储能耦合可以创造新的价值流。

#heading(level: 4, outlined: true, bookmarked: true)[4.8 澳大利亚（可再生能源整合）]

随着澳大利亚在其电力系统中部署更多可再生能源资源，该国已认识到需要支持性技术和资源多样性来帮助整合这些可再生能源。波浪能和潮汐能的利用可以通过降低发电特性的整体波动性，减少系统容量和平衡需求。这种多样性还可以产生自然的韧性效应：整体发电特性的地理多样性越高，因应急事件而中断的可能性就越低。因为可再生能源发电将带来重大的可靠性管理挑战。相比之下，波浪能将在季节周期内保持稳定发电，并能填补发电缺口以提供可靠的电力服务。澳大利亚联邦科学与工业研究组织（CSIRO）已评估澳大利亚的波浪能潜力，发现该国南部海岸线的波浪能资源可满足澳大利亚高达 11% 的能源总需求（CSIRO 2020）。

#heading(level: 4, outlined: true, bookmarked: true)[4.9 为蓝色经济供电]

近期推进波浪能和潮汐能技术商业化的一种策略，是为现有和新兴海事部门（称为“蓝色经济”）的电力需求开发这些技术。满足海事部门的电力需求需要在较小规模上进行有针对性的技术开发，并具备适合海事环境需求的专门特性。这些市场包括海洋观测、海水淡化、海水矿物开采和水产养殖（LiVecchi et al. 2019）。虽然这种方法可能推进海洋能技术的商业化，但在上述情形下为传统电网供电仍然具有最大的经济机会。

#heading(level: 3, outlined: true, bookmarked: true)[5 结论]

考虑到潮汐能和波浪能资源的规模，以及推动电力系统向更清洁、脱碳方向发展的政策动力，可以合理预期潮汐能和波浪能将在世界各地实现商业化和部署。在清洁能源资源选择有限、这些部署的海洋属性带来额外价值，或电网条件需要潮汐能和波浪能资源独特属性的环境中，情况尤其可能如此。

#refs-heading()

#ref-entry[Alaska Center for Energy and Power. 2016. “Yakutat Wave Energy Resource Assessment.” Alaska Center for Energy and Power. Accessed May 18. http:\/\/acep. uaf.edu\/projects-(collection)\/yakutat-wave-energy-resource-assessment.aspx.]

#ref-entry[Azzellino, Arianna, Vincenzo Ferrante, Jens Peter Kofoed, Caterina Lanfredi, and Diego Vicinanza. 2013. “Optimal siting of offshore wind-power combined with wave energy through a marine spatial planning approach.” International Journal of Marine Energy 3–4: e11-e25. https:\/\/doi.org\/10.1016\/j.ijome.2013.11.008, http:\/\/www.sciencedirect.com\/science\/article\/pii\/S2214166913000349.]

#ref-entry[Beatty, Scott J., Peter Wild, and Bradley J. Buckham. 2010. “Integration of a wave energy converter into the electricity supply of a remote Alaskan island.” Renewable Energy 35 (6): 1203–1213. https:\/\/doi.org\/10.1016\/j.renene.2009.11.040, http:\/\/www.sciencedirect.com\/science\/article\/pii\/S096014810900528X.]

#ref-entry[Bellini, Emiliano. 2020. “Quadran International wins Seychelles tender for large-scale floating PV with bid of \$0.095\/kWh.” PV Magazine. Last Modified January 10 2020. Accessed May 18. https:\/\/www.pv-magazine.com\/2020\/01\/10\/quadranwins-seychelles-tender-for-large-scale-floating-pv-with-bid-of-0-095-kwh\/.]

#ref-entry[Ben Elghali, Seifeddine, Rachid Outbib, and Mohamed Benbouzid. 2019. “Selecting and optimal sizing of hybridized energy storage systems for tidal energy integration into power grid.” Journal of Modern Power Systems and Clean Energy 7 (1): 113–122. https:\/\/doi.org\/10.1007\/s40565-018-0442-0.]

#ref-entry[Bohatch, Emily. 2017. “No light in sight: North Carolina barrier islands could be without power for weeks.” USA Today. Last Modified July 28, 2017. Accessed September 23. https:\/\/www.usatoday.com\/story\/news\/2017\/07\/28\/north-carolina-barrierislands-without-power-no-timeline-restoration\/519972001\/.]

#ref-entry[Bryden, I. G., and D. M. Macfarlane. 2000. “The utilisation of short term energy storage with tidal current generation systems.” Energy 25 (9): 893–907. https:\/\/doi. org\/10.1016\/S0360-5442(00)00020-7, http:\/\/www.sciencedirect.com\/science\/ article\/pii\/S0360544200000207.]

#ref-entry[Carnegie Clean Energy. “CETO 5—Perth Wave Energy Project.” Carnegie Clean Energy. Accessed June 17. https:\/\/www.carnegiece.com\/project\/ ceto-5-perth-wave-energy-project\/.]

#ref-entry[Chozas, Julia Fernandez, H. C. Sørensen, and N. E. Helstrup Jensen. 2012. Economic Benefit of Combining Wave and Wind Power Productions in Day-Ahead Electricity Markets.]

#ref-entry[Cooke, A.L., R.S. O’Neil, and D.C. Preziuso. 2020. Review of Marine Renewable Energy in Integrated Resource Plans. PNNL-29862. Richland, WA: Pacific Northwest National Laboratory. (Anticipated.)]

#ref-entry[CSIRO. 2020. “Wave Energy in Australia.” CSIRO. Last Modified April 29 2020. Accessed May 18. https:\/\/www.csiro.au\/en\/Research\/OandA\/Areas\/Marinetechnologies\/Ocean-energy\/Wave-energy.]

#ref-entry[Dalesio, Emery. 2014. “Arthur hits North Carolina coast just before holiday.” Associated Press. Accessed September 23. https:\/\/krcgtv.com\/news\/local\/ arthur-hits-north-carolina-coast-just-before-holiday-08-14-2015.]

#ref-entry[Defense Science Board. August 2016. Task Force on Energy Systems for Forward\/Remote Operating Bases: Final Report. Defense Science Board (Washington, D.C.: Defense Science Board). https:\/\/dsb.cto.mil\/reports.htm.]

#ref-entry[Dornan, M., and K. U. Shah. 2016. “Energy policy, aid, and the development of renewable energy resources in Small Island Developing States.” Energy Policy 98: 759–767. https:\/\/doi.org\/10.1016\/j.enpol.2016.05.035. ‹Go to ISI›:\/\/ WOS:000387300300073.]

#ref-entry[Drew, B., A. R. Plummer, and M. N. Sahinkaya. 2009. “A review of wave energy converter technology.” Proceedings of the Institution of Mechanical Engineers, Part A: Journal of Power and Energy 223 (8): 887–902. https:\/\/doi.org\/10.124 3\/09576509JPE782.]

#ref-entry[Falcão, António F. de O. 2010. “Wave energy utilization: A review of the technologies.” Renewable and Sustainable Energy Reviews 14 (3): 899–918. https:\/\/doi. org\/10.1016\/j.rser.2009.11.003, http:\/\/www.sciencedirect.com\/science\/article\/ pii\/S1364032109002652.]

#ref-entry[Fernandez, JC, HC Sorensen, and NE Helstrup. 2012. Economic benefit of combining wave and wind power productions in day-ahead electricity markets. (International Conference on Ocean Energy). https:\/\/www.icoeconference.com\/publication\/ economic\_benefit\_of\_combining\_wave\_and\_wind\_power\_productions\_in\_day\_ ahead\_electricity\_markets\/.]

#ref-entry[Fraunhofer ISE. 2020. Recent Facts about Photovoltaics in Germany. Fraunhofer ISE (Fraunhofer ISE). https:\/\/www.ise.fraunhofer.de\/content\/dam\/ise\/en\/documents\/publications\/studies\/recent-facts-about-photovoltaics-in-germany.pdf.]

#ref-entry[Haas, K.A., Fritz, H.M., French, S.P., Smith, B.T., and Neary, V. 2011. Assessment of Energy Production Potential from Tidal Streams in the United States. Georgia: Georgia Tech Research Corporation.]

#ref-entry[Hasan, Kazi Nazmul, Tapan Kumar Saha, Mehdi Eghbal, and Deb Chattopadhyay. 2013. “Review of transmission schemes and case studies for renewable power integration into the remote grid.” Renewable and Sustainable Energy Reviews 18: 568–582. https:\/\/doi.org\/10.1016\/j.rser.2012.10.045, http:\/\/www.sciencedirect.com\/science\/article\/pii\/S1364032112005965.]

#ref-entry[International Energy Agency—Ocean Energy Systems (IEA-OES). 2015. International Levelised Cost of Energy for Ocean Energy Technologies: An analysis of the development pathway and Levelised Cost of Energy trajectories of wave, tidal and OTEC technologies. IEA Technology Collaboration Programme for Ocean Energy Systems (OES) (IEA Technology Collaboration Programme for Ocean Energy Systems (OES)).]

#ref-entry[———. 2016. Ocean Energy Systems Annual Report. (International Energy Agency The Executive Committee of Ocean Energy Systems). https:\/\/report2016.oceanenergy-systems.org\/.]

#ref-entry[International Energy Agency. 2019a. “Global energy demand rose by 2.3% in 2018, its fastest pace in the last decade.” International Energy Agency,. Last Modified 28 March 2019. https:\/\/www.iea.org\/news\/global-energy-demand-rose-by-23-in2018-its-fastest-pace-in-the-last-decade.]

#ref-entry[———. 2019b. Tracking Power. (Paris, France: International Energy Agency). https:\/\/ www.iea.org\/reports\/tracking-power-2019.]

#ref-entry[IRENA. 2019. Future of Solar Photovoltaic: Deployment, investment, technology, grid integration and socio-economic aspects (A Global Energy Transformation: paper), International Renewable Energy Agency, Abu Dhabi. https:\/\/irena.org\/-\/media\/ Files\/IRENA\/Agency\/Publication\/2019\/Nov\/IRENA\_Future\_of\_Solar\_ PV\_2019.pdf.]

#ref-entry[ITM Power. 2017. “World’s first tidal-powered hydrogen generated at EMEC.” Accessed May 2. http:\/\/www.itm-power.com\/news-item\/worlds-first-tidalpowered-hydrogen-generated-at-emec.]

#ref-entry[Jenne, D.S., Y.-H Yu, and V. Neary. 2015. “Levelized Cost of Energy Analysis of Marine and Hydrokinetic Reference Models.” 3rd Marine Energy Technology Symposium, Washington, D.C. NREL\/CP-5000-64013.]

#ref-entry[John, Jeff St. 2020. “Transmission Emerging as Major Stumbling Block for State Renewable Targets.” Greentech Media. Last Modified January 15 2020. Accessed May 19. https:\/\/www.greentechmedia.com\/articles\/read\/transmission-emergingas-major-stumbling-block-for-state-renewable-targets.]

#ref-entry[Katsaprakakis, Dimitris Al, Bjarti Thomsen, Irini Dakanali, and Kostas Tzirakis. 2019. “Faroe Islands: Towards 100% R.E.S. penetration.” Renewable Energy 135: 473–484. https:\/\/doi.org\/10.1016\/j.renene.2018.12.042, http:\/\/www.sciencedirect.com\/science\/article\/pii\/S0960148118314733.]

#ref-entry[Lazard. 2019. “Levelized Cost of Energy and Levelized Cost of Storage 2019.” Lazard. Last Modified November 7 2019. Accessed May 18. https:\/\/www.lazard.com\/perspective\/lcoe2019.]

#ref-entry[Lehmann, Marcus, Farid Karimpour, Clifford A. Goudey, Paul T. Jacobson, and Mohammad-Reza Alam. 2017. “Ocean wave energy in the United States: Current status and future perspectives.” Renewable and Sustainable Energy Reviews 74: 1300–1313. https:\/\/doi.org\/10.1016\/j.rser.2016.11.101, http:\/\/www.sciencedirect.com\/science\/article\/pii\/S1364032116308164.]

#ref-entry[LiVecchi, A., A. Copping, D. Jenne, A. Gorton, R. Preus, G. Gill, R. Robichaud, R. Green, S. Geerlofs, S. Gore, D. Hume, W. McShane, C. Schmaus, and H. Spence. 2019. Powering the Blue Economy; Exploring Opportunities for Marine Renewable Energy in Maritime Markets. U.S. Department of Energy (Washington, D.C.: Office of Energy Efficiency and Renewable Energy U.S. Department of Energy). https:\/\/ www.energy.gov\/sites\/prod\/files\/2019\/03\/f61\/73355.pdf.]

#ref-entry[MacEnri, J, M Reed, and T Thiringer. 2013. “Influence of tidal parameters on SeaGen flicker performance.” Philosophical Transactions of the Royal Society A. https:\/\/doi. org\/20120247, https:\/\/royalsocietypublishing.org\/doi\/10.1098\/rsta.2012.0247.]

#ref-entry[Magagna, Davide, and Andreas Uihlein. 2015. “Ocean energy development in Europe: Current status and future perspectives.” International Journal of Marine Energy 11: 84–104. https:\/\/doi.org\/10.1016\/j.ijome.2015.05.001, http:\/\/www.sciencedirect.com\/science\/article\/pii\/S2214166915000181.]

#ref-entry[Marqusee, Jeffrey, Craig Schultz, and Dorothy Robyn. 2017. Power Begins at Home: Assured Energy for U.S. Military Bases. Reston, VA: Noblis. https:\/\/www.pewtrusts. org\/\~\/media\/assets\/2017\/01\/ce\_power\_begins\_at\_home\_assured\_energy\_for\_ us\_military\_bases.pdf]

#ref-entry[Minesto. “Faroe Islands—tidal energy to reach 100% renewable by 2030.” Minesto. https:\/\/minesto.com\/projects\/faroe-islands.]

#ref-entry[———. “Faroe Islands—tidal energy to reach 100% renewable by 2020a. “Minesto secures all permits for Faroe Islands’ installations.” Minesto. Last Modified April 1 2020a. Accessed May 18. https:\/\/minesto.com\/news-media\/ minesto-secures-all-permits-faroe-islands%E2%80%99-installations.]

#ref-entry[———. “Faroe Islands—tidal energy to reach 100% renewable by 2020b. “Minesto signs PPA with electric utility SEV for utility-scale tidal energy installations.” Minesto. Last Modified February 19 2020. https:\/\/minesto.com\/news-media\/ minesto-signs-ppa-electric-utility-sev-utility-scale-tidal-energy-installations.]

#ref-entry[Moazzen, I., B. Robertson, P. Wild, A. Rowe, and B. Buckham. 2016. “Impacts of large-scale wave integration into a transmission-constrained grid.” Renewable Energy 88: 408–417. https:\/\/doi.org\/10.1016\/j.renene.2015.11.049. ‹Go to ISI›:\/\/WOS:000368563900039.]

#ref-entry[Neff, Bryan. 2019. Estimated Cost of New Utility-Scale Generation in California: 2018 Update. (California Energy Commission). https:\/\/ww2.energy.ca. gov\/2019publications\/CEC-200-2019-005\/CEC-200-2019-005.pdf.]

#ref-entry[Newman, S. 2020. “Marine Renewable Energy Meta-Analysis with the Microgrid Component and Optimization for Resilience (MCOR) Tool.” Richland, WA: Pacific Northwest National Laboratory. (Anticipated.)]

#ref-entry[Nova Innovation. 2019. “Bluemull Sound, Shetland.” Nova Innovation Ltd. Accessed September 10. https:\/\/www.novainnovation.com\/bluemull-sound.]

#ref-entry[Orbital Marine Power. 2020. “Orbital Marine Power Takes Final Lessons from SR2000 Tidal Turbine and Brings Prototype Programme to a Close.” August 12, 2020. https:\/\/orbitalmarine.com\/orbital-marine-power-takes-final-lessons-fromsr2000-tidal-turbine-and-brings-prototype-programme-to-a-close\/.]

#ref-entry[Oregon Department of Energy. 2012. “Why Wave Energy?: Why wave energy is good for Oregon’s energy systems” https:\/\/digital.osl.state.or.us\/islandora\/object\/ osl%3A12964\/datastream\/OBJ\/view]

#ref-entry[ORPC. 2020. “RivGen® Power System.” ORPC Inc. Accessed May 18. https:\/\/www. orpc.co\/our-solutions\/scalable-grid-integrated-systems\/rivgen-power-system.]

#ref-entry[Pace Global. 2017. 2017 Integrated Resource Plan Report Prepared for: Caribbean Utilities Company. (Pace Global).]

#ref-entry[Reikard, Gordon, Bryson Robertson, and Jean-Raymond Bidlot. 2015. “Combining wave energy with wind and solar: Short-term forecasting.” Renewable Energy 81: 442–456. https:\/\/doi.org\/10.1016\/j.renene.2015.03.032, http:\/\/www.sciencedirect.com\/science\/article\/pii\/S0960148115002141.]

#ref-entry[Renewable Technology. 2017. “Strangford Lough Tidal Turbine, Northern Ireland.” https:\/\/www.renewable-technology.com\/projects\/strangford-lough-tidal-turbinenorthern-ireland\/.]

#ref-entry[Renewable Energy Magazine. 2018. “Tesla Battery Storage Successfully Integrated with Tidal Energy Array.” Accessed November 6. https:\/\/www.renewableenergymagazine.com\/ocean\_energy\/tesla-battery-storage-successfully-integratedwith-tidal-20181031.]

#ref-entry[Roberts, A; Thomas, B; Sewell, P; Khan, Z; Balmain, S; Gillman, J. 2016. “Current tidal power technologies and their suitability for applications in coastal and marine areas.” Ocean Engineering and Marine Energy. https:\/\/link.springer.com\/content\/pdf\/10.1007%2Fs40722-016-0044-8.pdf.]

#ref-entry[Robertson, Bryson. 2010. Ocean Wave Energy Generation on the West Coast of Vancouver Island and the Queen Charlotte Islands. Vol. 3.]

#ref-entry[Samaras, Constantine, William J. Nuttall, and Morgan Bazilian. 2019. “Energy and the military: Convergence of security, economic, and environmental decision-making.” Energy Strategy Reviews 26: 100409. https:\/\/doi.org\/10.1016\/j.esr.2019.100409, http:\/\/www.sciencedirect.com\/science\/article\/pii\/S2211467X19301026.]

#ref-entry[Sawyer, Tim. 2017. “Perth Wave Energy Project.” Tethys. Last Modified January 24 2017. Accessed May 18. https:\/\/tethys.pnnl.gov\/project-sites\/perth-waveenergy-project.]

#ref-entry[ScottMadden. 2020. Informing the Transmission Discussion. WIRES (WIRES). https:\/\/wiresgroup.com\/wp-content\/uploads\/2020\/01\/ScottMadden\_WIRES\_ Informing-the-Transmission-Discussion\_2020\_0113\_FINAL.pdf]

#ref-entry[Shirley, R., and D. Kammen. 2013. “Renewable energy sector development in the Caribbean: Current trends and lessons from history.” Energy Policy 57: 244–252. https:\/\/doi.org\/10.1016\/j.enpol.2013.01.049. ‹Go to ISI›:\/\/ WOS:000318530300029.]

#ref-entry[SIMEC Atlantis Energy, 26 July 2019. “Atlantis Successfully Decommissions 1.2 MW SeaGen Tidal System in Industry First,” https:\/\/simecatlantis.com\/2019\/07\/26\/ meygen-operational-update-3-2\/.]

#ref-entry[Stoutenburg, E. D., N. Jenkins, and M. Z. Jacobson. 2010. “Power output variations of co-located offshore wind turbines and wave energy converters in California.” Renewable Energy 35 (12): 2781–2791. https:\/\/doi.org\/10.1016\/j.renene.2010.04.033. ‹Go to ISI›:\/\/WOS:000280379400020.]

#ref-entry[Sustainable Marine Energy. 2019a. “Results of First Phase PLAT-I Testing at Grand Passage.” Sustainable Marine Energy Ltd. Last Modified June 6th, 2019. https:\/\/]

#ref-entry[———. 2019b. “SME reveals plans for 9MW Pempa’q Tidal Energy Project.” Sustainable Marine Energy Ltd. Last Modified September 30th, 2019. https:\/\/sustainablemarine.com\/news\/pempaq-project.]

#ref-entry[The University of Texas at Austin Energy Institute. 2020. “The Full Cost of Electricity.” The University of Texas at Austin. Accessed May 19. https:\/\/energy.utexas.edu\/ policy\/fce.]

#ref-entry[U.S. Department of Energy. 2015. “Advancing Clean Electric Power Technologies: Technology Assessments.” In Quadrennial Technology Review 2015.]

#ref-entry[———. 2019a. H2\@Scale: Enabling Affordable, Reliable, Clean, and Secure Energy across Sectors. U.S. Department of Energy, Office of Energy Efficiency and Renewable Energy (Washington, D.C.). https:\/\/www.energy.gov\/sites\/prod\/files\/2019\/09\/ f67\/fcto-h2-at-scale-handout-2019.pdf.]

#ref-entry[———. 2019b. Water Power Technologies Office 2019 Peer Review Final Report. U.S. Department of Energy, Office of Energy Efficiency and Renewable Energy (Washington, D.C.). https:\/\/www.energy.gov\/eere\/water\/2019-water-powerprogram-peer-review-report-and-presentations.]

#ref-entry[Ueckerdt, Falko, Lion Hirth, Gunnar Luderer, and Ottmar Edenhofer. 2013. “System LCOE: What are the costs of variable renewables?” Energy 63: 61–75. https:\/\/doi. org\/10.1016\/j.energy.2013.10.072, http:\/\/www.sciencedirect.com\/science\/article\/pii\/S0360544213009390.]

#ref-entry[Whitlock, Robin. 2015. “Azura wave energy device deployed at US Navy test site.” Renewable Energy Magazine. Last Modified 18 June 2015. Accessed May 19. https:\/\/www.renewableenergymagazine.com\/ocean\_energy\/azura-wave-energydevice-deployed-at-us-20150618.]

#ref-entry[Yu, Yi-Hsiang, Nathan Tom, and Dale Jenne. 2018. “Numerical Analysis on Hydraulic Power Take-Off for Wave Energy Converter and Power Smoothing Methods.” ASME 2018 37th International Conference on Ocean, Offshore and Arctic Engineering.]

#ref-entry[Zhou, Zhibin, Mohamed Benbouzid, Jean Frédéric Charpentier, Franck Scuiller, and Tianhao Tang. 2013. “A review of energy storage technologies for marine current energy systems.” Renewable and Sustainable Energy Reviews 18: 390–400. https:\/\/ doi.org\/10.1016\/j.rser.2012.10.006, http:\/\/www.sciencedirect.com\/science\/ article\/pii\/S1364032112005485.]
