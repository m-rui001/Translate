#import "../template.typ": *

= 第 6 章　电池市场细分
#chapmeta([Stefan Wolf, Javier Olarte], [VDI/VDE Innovation + Technik GmbH，德国柏林；CIC energiGUNE，Parque Tecnológico de Álava, Albert Einstein，西班牙维多利亚-加斯泰斯（Vitoria-Gasteiz），阿拉瓦省], [电池技术；市场细分；固定式；移动式；便携式])


== 6.1 引言

电池被广泛应用于众多不同的应用场景，其范围从兆瓦时级的并网固定式电池储能系统，到可集成于电子系统中的微瓦时级超小型电池。每种应用场景对电池的要求各不相同。因此，所采用的电池技术之间存在重大差异，这种差异既体现在单体电池层面，也体现在电池系统层面。在许多应用的系统设计阶段，工程师会在成本与应用需求之间进行权衡来选择电池技术，而这一权衡的最佳平衡点因应用而异。科学文献提供了一组用于描述电池特性的关键绩效指标（KPI），使不同电池之间可以相互比较。在许多情况下，这些 KPI 可作为初步参考，用于判断哪种电池技术最适合哪种应用，如图 6.1 所示。

#figimg("6.1", [用于电池技术比较的最有价值的特性或 KPI \[25\]], "/figures/fig6.1.png", width: 16.2cm)

然而，当对应用要求进行更深入的分析时，其他方面也会成为决策过程中的相关因素，即成本、安全性、环境和社会等方面。

因此，电池市场被分割为众多细分市场，这些细分市场不仅在所使用的技术方面，而且在市场规模方面都存在显著差异。按市场规模计，最重要的细分市场是道路车辆用电池。尽管如此，下文仍将描述不同的细分市场，并按其具体要求进行分类。这些细分市场被归为固定式、移动式和便携式三类。

== 6.2 固定式

固定式电池储能系统通常与电网相连。它们提供服务于电网运行的功能，并在时间上解耦电力的生产与消费。这有助于波动性可再生能源发电的并网消纳。此外，它们还可用于削减峰值负荷，从而促进电动汽车和热泵等新负荷的接入。因此，固定式电池储能是电网能源转型的关键技术。图 6.2 概述了不同的储能技术及其在电网中的应用领域。

#figimg("6.2", [固定式储能系统及其用例 \[3\]], "/figures/fig6.2.png", width: 12.84cm)

==== 户用储能

户用电池储能主要用于“电表后端”，通过时间转移本地产生的可再生能源来优化自发自用。最常见的组合是电池户用储能系统与屋顶光伏系统。能量在中午时段储存，在早晚时段馈入家庭电网为电器供电。最优储能容量取决于电价和系统成本、负荷与发电曲线、能耗以及所安装光伏系统的规模。此外，户用电池储能系统还可用于应对供电中断。此类储能系统的典型可用电池容量在 2–15 kWh 范围内 \[27\]。与其他应用不同，电池储能装置的外观美观性在此也是与购买相关的决策标准。

未来几年，户用电池储能的需求将持续增长。市场发展的驱动因素如下所列：

==== 工商业储能

工业和商业用电池储能系统的重点在于削峰和不间断电源（UPS）。削峰用于降低报装负荷，这对制造业企业尤为重要。“电表后端”电池储能系统可以削减负荷峰值。对于功率梯度陡峭的极短负荷峰值，与超级电容器组合使用可能是有益的。在 UPS 应用中，电池储能保障机器和 ICT 系统的电力供应。尤其是对于数据中心的运行，此类 UPS 系统是绝对必需的。此外，工厂和办公楼宇的屋顶越来越多地安装光伏系统。即使发电与用电曲线的重合度通常远高于住宅建筑，仍可通过时间转移来优化自发自用。对比不同储能系统供应商，此类电池储能系统的规模通常在 20 kWh 至 2 MWh 之间 \[10\]。对于此类应用，能量密度所起的作用较小，而价格和潜在的能源成本节约对购买决策有重大影响。

在工业和商业应用中，电池储能系统的使用将持续增长 \[4\]。其主要驱动因素如下所列：

==== 公用事业级储能

并网电池储能可提供图 6.2 中列出的各种辅助服务。电池储能系统既可接入配电网，也可接入输电网。在配电网中，固定式电池储能系统主要用于应对短期波动、稳定电网。波动性可再生能源的馈入以及电动汽车或热泵等新负荷的增加，使配电网承受更大压力。这可能导致电压波动。然而，维持一定的电压范围（+/− 10%）是电气设备可靠运行的关键前提 \[16\]。并网电池储能系统可以通过馈入或吸收有功功率来稳定电网电压。电池系统还可通过逆变器提供无功功率，这同样会影响电网电压。此外，电池储能系统还能对电压梯度起到阻尼作用，从而改善电压质量。在时间转移和削峰运行中，电池储能系统可降低电网负荷。这样，可以减少或延缓电网扩建的需求。在电网崩溃的情况下，并网电池储能可在较小的电网区域内短时维持电力供应。如果电网完全崩溃，此类储能系统还可用于电网的黑启动。

在输电网中使用时，重点在于提供控制功率。电网中发电与用电之间必须保持持续平衡。如果这一平衡被打破，各种平衡措施便会启动，按其提供时间可分为瞬时备用、一次调频备用、二次调频备用、分钟备用以及平衡责任方备用。瞬时备用是对功率失衡的即时补偿。在常规电厂中，它由涡轮机和发电机旋转质量的能量提供，因此也称为旋转备用。一次调频功率必须在数秒内启动并维持数分钟。在德国，启动时间为 15 s，功率须维持最长 15 min \[9\]。以下启动时间适用于德国的功率平衡，其他电力市场也有类似要求 \[24\]。不同电力市场的要求大体相似。二次调频功率必须能在 5 min 内完全启动。分钟备用必须在 15 min 内完全启动，并提供至少 15 min。不过，提供时间也可能长达数小时。如果这些措施仍不充分，平衡责任方将启动更多备用容量。电池储能系统能够以正向（注入能量）或负向（吸收能量）的方式提供所有这些平衡措施。

对并网公用事业级电池储能的需求与所选定的发电结构密切相关。全球持续扩大依赖天气的可再生能源的趋势表明，市场将进一步大幅扩张。然而，市场增长的幅度难以估计。主要影响因素如下所列：

==== 非电池固定式储能

除电池系统和不同的电池化学体系外，还有若干其他储能技术需要在此提及（另见图 6.2），以便与电池技术进行比较。

== 6.3 移动式

电池正日益被用于为各类车辆提供动力——这一领域此前主要由石化燃料和内燃机占据。然而，化石来源的燃料与减缓气候变化的目标不相容。因此，世界各国政府已采取措施，在交通领域逐步淘汰内燃机。例如，在欧盟，除少数豁免情况外，自 2035 年起仅允许新注册零排放车辆 \[13\]。日本和中国力争到 2035 年实现新车销售全面电动化 \[17\]。电池电动汽车是满足这些要求的最先进技术。然而，电动化趋势并不局限于道路交通。采用电池技术的电动化在其他领域也在推进，例如微出行、商用车、航运、轨道交通或航空。这些应用领域差异巨大，适用的电池技术也大不相同。每种电池技术都有其特有的性质，正如每种出行应用都有其特有的需求。表 6.1 展示了哪种电池技术适用于哪种应用的价值分析 \[6\]。

#tabcap("6.1")[电池技术与出行应用的适配性概览]
#block(width: 100%, breakable: false, above: 0.15em, below: 0.9em)[
  #align(center, image("/figures/tab6.1.png", width: 16.2cm))
]

==== 微出行

微出行包括电动自行车、电动滑板车和其他小型电动交通工具。它们主要用于城市环境中的短距离出行。电动滑板车尤其被多家服务商作为“出行即服务”产品在城市中提供。电池通常集成在产品中，或者可以以带外壳的电池包形式整体取出更换。产品的设计和尺寸决定了电池的集成程度。典型的电池容量从几百 Wh 到几 kWh 不等 \[4\]。在这一细分市场中选择合适电池技术的重要标准是成本、能量密度和充电倍率。

微出行设备的出现得益于低成本电池、紧凑而强劲的电机，以及电力电子和控制技术的进步。由于电动自行车、电动滑板车、电动平衡车、电动滑板以及许多其他设备的巨大成功，与其他移动电池应用相比，其市场扩散已更为成熟。尽管同比增长率已降至个位数百分比，微出行市场仍有显著的增长潜力。主要增长驱动因素列举如下：

==== 乘用车

这一类移动应用按市场规模而言是最大的细分市场。因此，乘用车类别值得进一步细分为摩托车、轿车、客车和卡车。

对于电池在摩托车上的应用，充电倍率以及体积能量密度和重量能量密度是主要的决策变量。原因在于可用的安装空间有限，且车辆可容忍重量的限制很窄。典型电池容量在 5–20 KWh 范围内 \[4\]。对于城市交通中动力较弱的轻便摩托车和踏板车，可更换电池也可能是一种选择。在这种情况下，优先考虑的因素转向重量能量密度和成本。此类车辆通常配备 1–5 千瓦时的电池 \[4\]。

电池电动汽车是最大的单一细分市场。根据车辆的尺寸和重量以及预期用途的不同，对电池技术的要求也不同（参见表 6.1）。电池电动汽车通常配备 30 至 110 KWh 的电池 \[14\]，且呈增长趋势。NCM 电芯化学体系被广泛使用。在续航较短、价格较低的车辆中，也使用 LFP。对于低续航的小型车辆，钠离子电池的使用也是可以设想的。对于电动汽车电池技术的选择，最重要的优先因素是成本、体积能量密度和循环寿命。电池通常以电池包的形式永久安装在车辆中，尽管一些汽车制造商也提供电池包的可更换性。这些电池通常配备可以对电池进行冷却或加热的热管理系统。冷却在快充时尤为必要。充电过程中，电池电芯内阻会产生热量，必须加以管理，以免危及电芯的热稳定性。此外，在寒冷环境温度下可以预热电池，为充电做好准备并实现更高的充电倍率。在电池与车辆的集成方面，存在两种相反的趋势。Tesla 和 BYD 等制造商致力于使电池包成为车辆的结构部件 \[28\]。这可以减轻重量并减少所需的安装空间。其他制造商，尤其是 nio，则选择换电系统。这带来了更大的灵活性和更温和的充电方式。然而，这种更大的灵活性是以电池包标准化外形带来的不利影响以及更困难的热管理为代价的。此外，换电基础设施的建设和运营成本相对较高。因此，对于大多数应用而言，车规集成式电池系统可能已经足够。可换电池的汽车主要面向商务人士和差旅销售人员这一客户群体，因为必须建设和运营昂贵的换电基础设施。由于成本溢价，可以预期可换电池汽车最初将在高端市场推出，并由出行需求高且支付意愿强的人群购买。

对于客车，存在两种不同的使用场景。大多数客车用于城市公共交通。这一使用场景的特点是频繁启停以及固定路线。较长的停靠时间（例如在终点站）允许为电池充电。充电可以通过不同方式进行。然而，自动受电弓系统正日益流行。根据路线和充电机会的不同，城市客车配备 200–500 kWh 的电池 \[1, 7\]。由于频繁启停，存在很大的制动能量回收潜力。为了最大限度地利用回收潜力，电池还可以与超级电容器结合使用。这也是与长途客车最大的区别，因为后者通常以恒定速度行驶较长距离。此外，充电停靠的机会也更少。因此，长途客车也提供超过 500 kWh 的更大电池 \[1\]。

在可预见的未来，电池电动汽车将是电池应用最大的细分市场。全球每年销售超过 8000 万辆乘用车 \[11\]。到 2050 年，电池电动汽车将占据这一市场的大部分。在其净零排放情景中，IEA 预测到 2030 年电动汽车的全球市场份额将达到约 60% \[18\]。这一显著的市场增长由以下几个因素驱动，列举如下：

==== 商用车

商用车承担从城市配送服务到国际长途干线货运等各类运输应用。对性能和续航的要求也相应不同。在配送应用中，通常使用总重低于 12 t 的较小车辆。这些车辆的要求与大轿车和皮卡车相似。较重的卡车用于短途运输物流和零售配送。由于每日行驶里程相对较短（不到 400 km），100 kWh 至 500 kWh 的中等电池容量大多已经足够 \[26\]。长途公路货运通常使用配备 350–1000 kWh 范围内较大电池的重型长途卡车 \[5, 26\]。图 6.3 概述了不同应用的出现频率以及所安装电池的平均容量 \[8\]。商用车中最常见的电芯化学体系是 NMC、LFP \[20\]，以及即将推出的 LMFP \[19\]。选择合适电池技术的最重要标准是重量能量密度、循环寿命和成本。与乘用车相比，循环寿命尤为重要。尤其是在长途运输中，车辆寿命期内必须达到超过 1000,000 公里的行驶里程。尽管电池在重量和充电时间方面存在劣势，但电池在长途运输中的高利用率带来了出乎意料的良好成本效益。

#figimg("6.3", [电池电动重型运输的使用场景 \[8\]], "/figures/fig6.3.png", width: 15.51cm)

==== 航运

航运是电池电力推进系统应用的一个困难领域。大型重型船舶需要大量能量，因而也需要格外庞大的电池。尽管如此，电池电力推进系统在航运中的应用正日益增多。最早的应用是游艇、观光内河船和渡轮。这些应用的特点是航线相对较短且附近有充电条件。挪威是全球航运电气化的先驱。该国已宣布自 2026 年起其峡湾将成为世界上第一个海上零排放区 \[21\]。首批电池动力渡轮已投入运营。例如，Bastø Electric 号于 2021 年在奥斯陆峡湾开始运营。该渡轮长 143 米，可容纳 200 辆汽车、24 辆卡车和 600 名乘客。总容量为 4300 kWh 的电池储存能量 \[12\]。此外，在电网连接较差的地区，在码头设置缓冲储能装置为船舶电池充电也可能是有益的。除此之外，电池电力船舶推进系统还可用于沿海货运航运。2022 年发表的一项研究得出结论，在 1000 km 的航程内，电池电力船舶的推进总成本（TCP）与内燃机动力船舶相比具有竞争力 \[22\]。作者估计，具有竞争力的航程长度在不久的将来将增加到约 3300 km。这是由于电池成本预计将进一步下降、能量密度将提高，以及内燃机船舶的 TCP 不断上升。

电池电力驱动在航运中正变得越来越重要。销量最大的推进系统集中在游艇细分市场。然而，客船和集装箱船需要大得多的电池，因此这里也在形成一个可观的市场。最重要的市场驱动因素列举如下：

==== 航空

航空是避免温室气体排放特别困难的行业之一。航空电气化的一个障碍是极其严格的重量限制。因此，推进系统必须提供高能量密度，并且在起飞时还要有高功率密度。此外，还适用非常严格的安全要求，因为飞行中出现的问题可能造成灾难性后果。这种要求组合对新型气候友好型推进系统构成了重大挑战。尽管如此，航空领域仍在考虑使用电池电力推进系统。来自多家制造商的原型机和验证机已经证明了电池动力飞机的技术可行性。这涉及小型短程飞机或垂直起降（VTOL）装置。然而，如果电池要在航空领域发挥重要作用，就必须开发能量密度显著更高的电池技术。研究认为，区域航空运输至少需要 400 Wh/kg 至 750 Wh/kg。如果要为传统窄体飞机设计配备电池电力推进系统，则在区域航线上进行商业运营至少需要 600 Wh/kg 至 820 Wh/kg \[2\]。目前的锂离子技术无法满足这些要求。锂硫电池理论上可以达到所需的能量密度，但仍处于研发阶段。关键挑战将是更高的放电倍率和更长的使用寿命。更大的希望在于固态电池的应用。固态电池同样还有许多挑战需要解决，尤其是改善可制造性。如果到 2020 年代末能够获得具有高能量密度和良好安全特性的固态电池，航空将成为其商业应用最有趣的市场细分之一。但电池电力飞行的挑战不仅仅是更换推进系统。要充分挖掘所有效率潜力，就需要新的飞机设计。要使电池电力航空在客运中得到广泛采用，还需要数十年的进一步发展。这项技术的首批应用将是仅搭载少数乘客的小型短程飞机。

航空是电池电力推进系统未来可能发挥作用的市场细分。但其前提是重大的技术进步。因此，这一市场细分容易成为新型高性能电池的试验场。电池电力设计能否在区域航空运输中发挥更大作用，还取决于替代驱动技术和合成燃料研发所取得的进展。关键市场驱动因素列举如下：

==== 轨道交通

轨道交通可分为城市轻轨和有轨电车运输、区域和长途客运以及重型货运。总体而言，轨道交通已经是一种非常高效且气候友好的运输方式。尽管如此，在各个领域仍存在应当考虑使用电池的应用场景。城市轨道客运已在很大程度上实现电气化。在这里，电池可用于充分利用再生制动能量回收的潜力。根据地形拓扑结构和接触网网络的规模，可回馈到接触网的能量可能是有限的。小型电池有时与超级电容器组合，可作为缓冲储能装置，帮助稳定接触网网络中的电压质量。这可节省高达 30% 的能量 \[15\]。此外，在高密度城市地区铺设有轨电车线路和接触网可能与其他基础设施产生空间冲突。借助小型电池，有轨电车可以在没有接触网的较短区段上行驶。例如，这可以简化交叉路口的交通规划。

长途客运通常配备架空线路，因为长途线路往往运力很高。在区域运输中，电气化线路的比例明显较低。在这里，电池电力列车是柴油动力列车的替代方案。当部分线路采用接触网电气化时尤其如此。列车电池随后可在这些区段充电。首批电池电力列车已投入运营。由于与现有基础设施的良好整合，电池电力区域列车是一个有趣的市场细分。根据线路长度的不同，使用的电池容量超过 300 kWh。由于总重量大且运输能力强，电池电力列车的能耗为 3–8 kWh/km。在完全没有接触网基础设施的地方，电池电力列车最终将不得不与氢燃料电池和合成燃料等其他推进技术竞争。

在重型货运中，电池相对较低的能量密度在长距离运输时成为一个问题。不过，使用电池电力动力系统在技术上也是可行的。然而，更现实的是将电池电力货运机车用于调车作业、厂区内运输和短途区域线路。

轨道交通用电池需要高能量密度。当需要行驶更长距离时，这一点尤为重要。此外，还需要高功率密度，以充分发挥再生制动和快速加速的潜力。另一个重要方面是对极长使用寿命的要求。列车连续运行，在其寿命期内行驶数百万公里。因此，电池必须能够承受大量的充电循环。此外，对安全性和可靠性也有很高的要求。特别是在货运中，还会运输危险品。因此必须避免火灾风险。而且，一旦发生故障，列车可能阻塞一段轨道，这可能导致高昂的后续成本。

对于数量相对较少的大型电池系统而言，轨道交通是一个有趣的市场细分。过去，这里主要将氢动力视为未来技术，而如今人们的兴趣正日益转向电池电力列车。主要市场力量列举如下：

== 6.4 便携式

便携式电池过去一直是最大的市场细分领域。这一市场细分涵盖广泛的应用，包括消费电子、电动工具、医疗设备以及众多其他应用。典型的电池容量在几瓦时范围内。容量高达 1 千瓦时的电池用于电动工具。便携式电池通常直接集成到产品中。根据产品的尺寸、能量需求和使用特性，对电池技术的要求差异很大。因此，这一市场细分为特种电池制造商提供了许多小型利基市场。各种利基应用也为新电池技术的首次商业化提供了有趣的市场准入机会。由于电池应用种类繁多且市场容量相对较小，下文仅对各个应用作简要介绍 \[4\]。

除上述市场细分外，还有许多其他细分市场，如玩具、移动游戏机、运动器材、智能手表或可穿戴电子设备，此处不再详细讨论。然而，应用数量之多表明了特种电池小型制造商的巨大潜力。特殊的要求为新电池技术的引入创造了必要条件。因此，小规模消费电池市场不容忽视。

== 参考文献

#refitem(1, [Aamodt A, Cory K (2021) Kamyria Coney: Electrifying transit: a guidebook for implementing battery electric buses. Online: https://www.nrel.gov/docs/fy21osti/76932.pdf])
#refitem(2, [Adu-Gyamfi BA, Good C (2022) electric aviation: a review of concepts and enabling technologies. Transp Eng 9:100134, ISSN 2666-691X. https://doi.org/10.1016/j.treng.2022.100134])
#refitem(3, [Kebede AA, Kalogiannis T, Van Mierlo J, Berecibar M (2022) A comprehensive review of stationary energy storage devices for large scale renewable energy sources grid integration. Renew Sust Energ Rev 159:112213 https://doi.org/10.1016/j.rser.2022.112213])
#refitem(4, [Avicenne (2020) The worldwide rechargeable battery market 2019–2030. Online: https://www.avicenne.com/reports\_energy.php])
#refitem(5, [Basma H, Beys Y, Rodríguez F (2021) Battery electric tractor-trailers in the European Union: A vehicle technology analysis. Working Paper 2021–29. The internatnional council on clean energy transportation (icct). Online: https://theicct.org/sites/default/files/publications/eu-tractor-trailers-analysis-aug21-2.pdf])
#refitem(6, [Battery Application Breakdown: Spreadsheet. Version 01/01/2023. Online: https://docs.google.com/spreadsheets/d/1BmUIc7glVppOUBByrKPAhSImwjPMJMecZis9XyAKiG8/edit\#gid=0])
#refitem(7, [Beckers CJJ, Besselink IJM, Nijmeijer H (2021) The state-of-the-art of battery electric city buses. In: 34th International Electric Vehicle Symposium and Exhibition (EVS34), Nanjing, Jiangsu. June 25–28, 2021. Online: https://www.researchgate.net/publication/352793138\_The\_State-of-the-Art\_of\_Battery\_Electric\_City\_Buses])
#refitem(8, [Beermann V, Vorholt F (2022) Heavy commercial vehicles boost future battery demand. Online: https://www.ipcei-batteries.eu/fileadmin/Images/accompanying-research/publications/2022-05-BZF\_Kurzinfo\_Marktanalyse\_Q2\_ENG.pdf])
#refitem(9, [Joachim Bertsch, Helena Schweter, Amelie Sitzmann, Hans Ulrich Buhl, Gilbert Fridgen, Marc-Fabian Körner, Anne Miachelis, Vadim Rägo, Thomas Sachs, Miachel Schöpf, Paul Schott (2019) Ausgangsbedingungen für die Vermarktung von Nachfrageflexibilität – Status-Quo-Analyse und Metastudie.. Online: https://www.ewi.uni-koeln.de/cms/wp-content/uploads/2019/12/Studie\_SynErgie\_Metastudie\_Zweite-Auflage\_final.pdf])
#refitem(10, [C.A.R.M.E.N e.V.: Marktübersicht Batteriespeicher 2022 – Informationsangebot. 2023. Online: https://www.carmen-ev.de/wp-content/uploads/2022/04/Marktuebersicht-Batteriespeicher\_2023\_03.pdf])
#refitem(11, [CLEPA: The Transformation Continues | A Look Ahead to 2022 – Market Outlook. 2022. Online: https://clepa.eu/wp-content/uploads/2022/01/Market-Outlook-2022.pdf])
#refitem(12, [electrive.com (2021) World’s largest electric ferry launches in Norway. 2021. Online: https://www.electrive.com/2021/03/02/worlds-largest-electric-ferry-yet-goes-into-service-in-norway/])
#refitem(13, [European Union (EU): ‘Fit for 55’: council adopts regulation on CO 2 emissions for new cars and vans. Press release 28 March 2023. Online: https://www.consilium.europa.eu/en/press/press-releases/2023/03/28/fit-for-55-council-adopts-regulation-on-co2-emissions-for-new-cars-and-vans/])
#refitem(14, [EV Database: Useable battery capacity of full electric vehicles. Website. Checked 28 March 2023. Online: https://ev-database.org/cheatsheet/useable-battery-capacity-electric-car])
#refitem(15, [Fedele E, Iannuzzi D, Del Pizzo A (2021) Onboard energy storage in rail transport: review of real applications and techno-economic assessments. IET Electr Syst Transp 11(4):279–309. https://doi.org/10.1049/els2.12026])
#refitem(16, [FNN: Voltage Regulating Distribution Transformer (VRDT) – Use in Grid Planning and Operation. (2016). Online: https://www.vde.com/resource/blob/1570326/c4c73c2670f47f82071b81eab368b85e/hinweis%2D%2Dront%2D%2Ddownload-englisch-data.pdf])
#refitem(17, [International Energy Agency (IEA): Global EV Outlook 2021 – Accelerating ambitions despite the pandemic. 2021. Online: https://iea.blob.core.windows.net/assets/ed5f4484-f556-4110-8c5c-4ede8bcba637/GlobalEVOutlook2021.pdf])
#refitem(18, [International Energy Agency (IEA): Global EV Outlook 2022 Securing supplies for an electric future. 2022. Online: https://iea.blob.core.windows.net/assets/e0d2081d-487d-4818-8c59-69b638969f9e/GlobalElectricVehicleOutlook2022.pdf])
#refitem(19, [Jana Kirchen: Stärken und Schwächen elektrischer Truck-Architekturen. electrive.net LIVE. 30 August 2022. Online: https://www.electrive.net/2022/08/30/jana-kirchen-von-p3-ueber-staerken-und-schwaechen-elektrischer-truck-architekturen-electrive-net-live/])
#refitem(20, [Mauler L, Dahrendorf L, Duffner F, Winter M, Leker J (2021) Cost-effective technology choice in a decarbonized and diversified long-haul truck transportation sector: a U.S. case study. Online: https://juser.fz-juelich.de/record/904873/files/20211210\_Manuscript.pdf])
#refitem(21, [Norwegian Maritime Authority: Assignment on implementation of zero emissions requirement for cruise ships, tourist boats and ferries in the World Heritage fjords by 2026. 2022. Online: https://www.sdir.no/contentassets/447066ba59bc437a943380fd9f7f6738/eng-publ-oppdrag-om-innretning-av-nullutslipp-for-store-turistskip-og-ferger-i-verdensarvfjordene-fra-2026.pdf?t=1676667074960])
#refitem(22, [Kersey J, Popovich ND, Phadke AA (2022) Rapid battery cost declines accelerate the prospects of all-electric interregional container shipping. Nat Energy 7:664–674. https://doi.org/10.1038/s41560-022-01065-y])
#refitem(23, [Pillot C (2022) The rechargeable battery market and main trends 2020–2030. Avicenne Energy. Online: http://www.energycluster.it/it/eventi/la-filiera-delle-batterie-sfide-e-opportunita-per-la-lombardia/1-batterie-per-il-settore-automotive-mercato-trend-sfide-e-opportunita-pillot-avicenne.pdf])
#refitem(24, [Roberts C (2018) Review of International Grid Codes. Energy Analysis and Environmental Impacts Division Lawrence Berkeley National Laboratory. Online: https://eta-publications.lbl.gov/sites/default/files/international\_grid\_codes\_lbnl-2001104.pdf])
#refitem(25, [Šimić Z, Topić D, Knežević G, Pelin D (2021) Battery energy storage technologies overview. Int J Electr Comput Eng Syst 12:53–65. https://doi.org/10.32985/ijeces.12.1.6])
#refitem(26, [David Smith, Ron Graves, Burak Ozpineci, P.T. Jones, Jason, Lustbader, Ken Kelly, Kevon Walkowicz, Alicia Birky, Grant Payne, Cory Sigler, Jeff Mosbacher Medium- and heavy-duty vehicle electrification – an assessment of technology and knowledge gaps. 2019.. Online: https://info.ornl.gov/sites/publications/Files/Pub136575.pdf])
#refitem(27, [U.S. Department of Energy (DoE) (2021) Battery storage in the United States: an update on market trends. Independent Statistics & Analysis. Online: https://www.eia.gov/analysis/studies/electricity/batterystorage/pdf/battery\_storage\_2021.pdf])
#refitem(28, [Zahng P (2022) BYD supplying batteries to Tesla, first vehicles to roll off line as soon as August, report says. Press report. CNEV Post. 10 August 2022. Online: https://cnevpost.com/2022/08/10/byd-is-supplying-batteries-to-tesla/])
