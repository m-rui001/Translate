#import "../template.typ": *

= 第 9 章　锂离子电池的原材料与回收
#chapmeta([Shannon Helen Davies, Paul Christensen, Thomas Holberg, Joao Avelar, Oliver Heidrich], [廷德尔气候变化研究中心，工程学院，纽卡斯尔大学，纽卡斯尔，英国；工程学院，纽卡斯尔大学，纽卡斯尔，英国；TES – Sustainable Technology Solutions（TES），雷克林豪森，德国], [锂离子电池（LIBs）；材料；回收；立法；安全])


== 9.1 引言

由锂离子电池（LIB）驱动的电动汽车（EV）已迅速成为汽油车和柴油车最受欢迎的替代方案。未来 5–10 年，由于政策制定者和汽车制造商共同推动电动汽车发展，LIB 市场将呈指数级增长 \[25\]。这种推动将不可避免地导致原材料需求增加，这对于锂和钴等具有高经济重要性的关键原材料（CRM）尤为值得关注 \[25\]。此外，LIB 在电动汽车中的使用寿命仅为 8–10 年，LIB 废弃物流量将大幅增加 \[39\]。这一点尤为重要，因为到 2025 年，英国的报废 LIB 动态库存可能超过 100,000 个电池包，即 42,000 吨 LIB 废弃物 \[39\]。

鉴于报废 LIB 中所含材料的经济价值以及未来几年预计产生的废弃物数量，最经济且最环保的选择是对其进行再利用或回收。考虑到 2022 年出现了自 2010 年有记录以来 LIB 电池包价格的首次上涨，这一点更加重要 \[24\]。价格上涨主要源于原材料和电池组件价格的上涨以及不断加剧的通货膨胀。

过去十年回收工艺的发展使回收材料的纯度大幅提高，从而可以减少对原材料的依赖，并缓解镍和钴等材料天然储量所承受的部分压力。最先进的回收工艺包括火法冶金、湿法冶金和直接回收 \[37\]。然而，即使是最先进的技术，在回收效率、显著的环境影响和安全危害方面也面临挑战 \[22\]。安全危害从电池的初次使用一直延续到最终处置，英国 48% 的废弃物火灾归因于 LIB \[4\]。值得注意的是，如果电动汽车的销量如预测般增长，此类火灾将显著增加。

本章首先简要回顾并分析 LIB 的价值链、与原材料相关的供应风险，以及使用这些材料（无论是原始用途还是二次利用）对全球的影响。随后详细描述现有的三种 LIB 回收工艺及各工艺的材料产出率，并讨论这些回收工艺带来的机遇与问题。我们简要讨论电池回收立法，并描述与 LIB 运输、处理和回收相关的一些安全风险，重点阐述 LIB 火灾的主要风险及防火措施。本章最后总结本研究的主要发现。有关电池循环经济的更多总体考虑（包括再利用和二次利用），读者可参阅本书第 2 章。

== 9.2 电池的组成

=== 9.2.1 电池家族及其正极化学体系

要理解 LIB 所用材料相关的供应和安全风险，必须考虑目前市场上众多 LIB 所采用的各种活性正极化学体系。当前市场上的 LIB 采用多种锂金属氧化物作为正极，石墨作为负极 \[29\]。

大多数现有 LIB 的混合金属氧化物正极使用铝集流体，石墨负极使用铜集流体，唯有钛酸锂（#emph[Li]₄#emph[Ti]₅，LTO）两者均使用铝 \[23\]。正极材料通常用三个字母缩写表示，并由此成为电池本身的命名。例如，钴酸锂（#emph[LiCO]₂）缩写为 LCO，于 1991 年作为首个主要商用 LIB 技术问世 \[50\]。由于钴含量高且钴价飙升，LCO 电池的制造成本已变得非常昂贵。LCO 还存在热稳定性不足和容量快速衰减的问题。尽管如此，它仍被大量用于移动设备 \[46\]。

下一代 LIB 于 1996 年问世，采用锰酸锂（#emph[LiMn]₂#emph[O]₄，LMO）正极 \[23\]。用镍和锰替代正极中的钴确实使 LMO 比 LCO 更便宜，但导致其在高温下循环稳定性欠佳 \[46\]。

最常用于中高端电动汽车（EV）的是镍锰钴酸锂电池（#emph[LiNi]ₓ#emph[Mn]#sub[y]#emph[Co]#sub[1 − x − y]#emph[O]₂，NMC），因其高能量密度和低功耗而受到青睐 \[45\]。NMC 电池是一个所谓的“家族”，因为三种金属可以任意组合，从而在同一家族内形成多种正极化学体系。最常见的四种化学体系是 NMC-111、NMC-532、NMC-622 和 NMC-811，数字表示活性正极材料中镍-锰-钴的比例。NMC 电池家族于 2004 年首次商业化，在比功率、寿命、成本、安全性和比能量方面均表现出色 \[31\]。

与 NMC 类似的是镍钴铝酸锂正极（#emph[LiNi]#sub[0.8]#emph[Co]#sub[0.15]#emph[Al]#sub[0.05]#emph[O]₂，NCA）。NCA 同样具有高比能量、高功率和长寿命，但比 NMC 更昂贵 \[31\]。

最后一个例子是磷酸铁锂电池（#emph[LiFePO]₄，LFP），广泛用于中低端电动汽车，它以牺牲能量密度为代价换取了安全性、更好的环境表现和低生产成本，这得益于正极中不含钴 \[45\]。近年来 LFP 电池的市场份额大幅增长，从 2018 年占全球电动汽车市场约 10% 增长到 2022 年的约 40% \[9\]。原因之一是 LFP 电池在中国市场广受欢迎，特斯拉最近宣布将在中国市场的 Model 3 中使用 LFP 电池 \[13\]。公共交通电气化的推进也发挥了作用。这归因于诸多因素：正极中不含钴降低了生产成本、使用磷酸盐提高了稳定性、电极耐过充稳定性增强以及更高的耐热性。所有这些因素使 LFP 被广泛应用于公交车 \[44\]。

=== 9.2.2 完整电池包

回收商的关注点大多在于提取活性正极材料中所含的铜、镍、钴等有价金属 \[40\]。尽管如此，如图 9.1 所示，活性正极材料最多仅占 LIB 相对重量的 35%。软包电池的重量在 75 至 225 g 之间，具体取决于电池正极化学体系。

#figimg("9.1", [LIB 的相对重量百分比。（基于 Sommerville \[40\]）], "/figures/fig9.1.png", width: 16.2cm)

锂离子单体电池有三种主要形状和尺寸：圆柱形、软包和方形。这三种“外形规格”均用于 LIB 的大型应用，包括电动汽车和电池储能系统（BESS）。在电动汽车电池包中，单体电池以串联、并联或混合配置组成模组。

每个模组还配有自身的电气和热控制组件 \[38\]。模组再以串联、并联或两者组合的方式连接，构成电池包。模组可以通过机械锁定、焊接或粘接固定在一起，这在制造上是一个相当大的缺点，因为它们因此特别难以拆卸。电池包本身置于塑料或金属外壳中，其中还包含整个电池包的电池管理系统和热管理系统。

== 9.3 电池正极材料及相关供应风险

LIB 的活性组分为负极和正极，两者由有机电解质隔开，即溶解在有机溶剂中的导电盐（LiPF₆）。负极通常为石墨碳材料，但近年来硅作为替代材料出现，其比容量显著更高 \[51\]。非活性组分包括聚合物隔膜、铜和铝集流体，以及金属或塑料外壳。

受资源限制约束的材料大多是正极内部所含的材料，以及因其含锂而受限的电解质 \[35\]。目前市场上大多数锂离子电池（LIB）的正极都含有锂、钴、镍和锰，这是由于它们具有较高的能量密度。表 9.1 展示了这些金属的估算用量，以每千瓦时所需的千克数表示，针对五种常见的正极材料。

#tabcap("9.1")[三种电池正极的典型原材料需求（Li、Co、Ni 和 Mn），单位 kg/kWh \[20\]]
#block(width: 100%, breakable: false, above: 0.15em, below: 0.35em)[
  #set text(size: 8.0pt)
  #set par(first-line-indent: 0em, justify: false, leading: 0.56em, spacing: 0.4em)
#table(
  columns: (5.0fr, 5.0fr, 5.0fr, 5.0fr, 5.0fr, 5.0fr),
  stroke: 0.45pt + luma(170),
  inset: (x: 3.0pt, y: 2.3pt),
  align: left + top,
  table.header([], table.cell(fill: luma(236))[#align(center)[#strong[类型]]], table.cell(fill: luma(236))[#align(center)[#strong[锂]]], table.cell(fill: luma(236))[#align(center)[#strong[钴]]], table.cell(fill: luma(236))[#align(center)[#strong[镍]]], table.cell(fill: luma(236))[#align(center)[#strong[锰]]]),
  table.cell(fill: luma(236))[#align(center)[#strong[LCO]]],
  [],
  [0.11],
  [0.96],
  [0.00],
  [0.00],
  table.cell(fill: luma(236))[#align(center)[#strong[NCA]]],
  [],
  [0.10],
  [0.13],
  [0.67],
  [0.00],
  table.cell(rowspan: 3, fill: luma(236))[#align(center)[#strong[NMC]]],
  [111],
  [0.15],
  [0.40],
  [0.40],
  [0.37],
  [622],
  [0.13],
  [0.19],
  [0.61],
  [0.20],
  [811],
  [0.11],
  [0.09],
  [0.75],
  [0.09]
)
]

采用锂钴氧化物（LCO）正极的电池通常需要约 0.11 kg/kWh 的锂和 0.96 kg/kWh 的钴（表 9.1）。然而，镍钴铝（NCA）电池通常需要显著更少的钴，仅约 0.13 kg/kWh，因为它们主要含镍，约 0.67 kg/kWh。镍锰钴（NMC）电池的原材料需求因所使用的电池家族成员而异。例如，NMC-111 含有约 0.40 kg/kWh 的镍、锰和钴，而 NMC-811 则需要 0.75 kg/kWh 的镍，以及分别约 0.19 和 0.20 kg/kWh 的钴和锰。实际上，这意味着一辆使用 100kWh NCA 电池的特斯拉 Model S \[25\] 需要 10 kg 的锂、13 kg 的钴和 67 kg 的镍。

下一节描述了用于锂离子电池（LIB）制造的元素所关联的供应链，特别是正极中所含的元素。

=== 9.3.1 钴、锂与镍

预计仅用于电动汽车电池和储能，欧盟到 2030 年将需要锂的 18 倍和钴的 5 倍，并且到 2050 年这一需求将再增加三倍，相比于目前供应整个欧盟经济的水平 \[1\]。这将不可避免地导致不仅在欧盟而且全球范围内的供应问题，并已使这两种材料都被列入欧盟的关键原材料（CRMs）名单 \[14\]。

钴、锂和镍需求的显著增长在图 9.2 中得到了体现，其中可以清楚地看到采用低钴甚至无钴正极化学体系的锂离子电池（LIB）具有吸引力。在 Xu 等人 \[49\] 建模的两种情景中，已知的全球钴储量到 2050 年可能会耗尽。钴储量还面临地理分布高度集中的额外挑战，部分位于存在政

#figimg("9.2", [至2040年全球原材料需求 \[20\]], "/figures/fig9.2.png", width: 16.2cm)

因此，钴市场波动剧烈，价格从2012年的每吨31,000美元上涨至2018年的每吨93,000美元，并在2022年再次达到峰值 \[2300, 28\]。图 9.3 充分展示了这种波动性。这一上涨导致各技术路线的正极材料成本上升了5–64%，证明了该行业对原材料的高度依赖 \[46\]。此外，钴的供应风险评分从2007年的49（即该元素尚不构成关键风险）急剧上升至2017年的60，使其成为电池正极中所含元素里最关键的元素 \[46\]。

#figimg("9.3", [2010年2月至2023年8月的钴价波动 \[43\]], "/figures/fig9.3.png", width: 16.2cm)

钴在电池化学体系中发挥着重要作用，可提供高能量密度和稳定的电池性能，因此在不久的将来钴不太可能从锂离子电池（LIB）正极中被完全淘汰 \[2\]。这有利于回收产业，因为钴是火法冶金和湿法冶金回收所产生收益的主要来源。凭借适当的回收设施和进一步的发展，该行业可以摆脱对矿产钴的依赖，转而使用从废旧锂离子电池中回收的钴。

锂面临着与钴大体相同的供应问题。到2025年，锂的需求有可能超过当前的生产能力 \[49\]，Xu 等人 \[49\] 的一种情景分析甚至得出结论：已探明的锂储量可能在2050年之前被耗尽。

电池制造商正试图减少对钴的依赖，但对锂却并非如此；这或许是因为锂储量的分布较少集中在冲突地区。尽管如此，在2012–2013年间，锂的供应风险评分仍大幅跃升，从52升至57 \[46\]。锂的问题在于，目前该行业似乎并未尝试减轻对锂的依赖。这进一步表明，高效且具成本效益的回收对于从废旧锂离子电池中回收锂是必不可少的，同时还要确保回收的锂具有足够高的品质，以用于未来的锂离子电池制造。

除锂离子电池之外，锂和钴还有多种其他用途。例如，钴具有磁性，与铝和镍合金化后可用于制造特别强大的磁体。钴的高温强度也使其在喷气涡轮发电机的发展中尤为重要。较表面化的用途是，几个世纪以来钴一直被用于制造蓝色颜料。锂是一种非常轻的金属，常与其他金属合金化以制造轻质装甲板，铝锂合金则被用于飞机和高速列车。有趣的是，碳酸锂可以作为情绪稳定剂用于治疗重度抑郁症患者，但这种药物对大脑的完整作用机制尚未完全明了。

虽然镍的关键程度不及锂和钴，但其储量仍然令人担忧，据预测，到2040年仅电动汽车（EV）就可能需要与2019年全球原生镍产量相当的镍量 \[49\]。与锂一样，Xu 等人 \[49\] 的一种情景预测认为镍的已探明储量将在2050年前耗尽。Wentker 等人 \[46\] 的研究在很大程度上印证了这一点，该研究预测按当前开采速度，镍储量将在35年内枯竭。这一点令人担忧，因为人们普遍认为高镍低钴电池化学体系的采用速度已超出预期，仅欧盟的镍需求在2017年至2060年间就可能增长60倍 \[2\]。

行业从高锂含量电池的转向只是将负担转移到了镍储量上。图 9.4 中所展示的镍需求相对于钴需求的预计急剧增长很好地描绘了这一点。尽管高镍化学体系的锂离子电池具有更高的能量密度，因而能够达到电动汽车所需的续航里程，但人们对这类电池的稳定性仍存在一些担忧，尤其是氧化镍锂电池，经过二十年的深入研究仍未达到商业化水平 \[2\]。然而，回收镍所产生的收益远低于钴，由于行业正向高镍低钴电池化学体系转变，这可能会影响回收的经济可行性，因为其将更加依赖于波动剧烈的镍价 \[2\]。

#figimg("9.4", [高镍正极被广泛采用情况下欧洲电动汽车对钴和镍的需求 \[2\]], "/figures/fig9.4.png", width: 16.2cm)

=== 9.3.2 锰

锰的供应来自矿石和废料的开采，矿石包括锰矿和铁矿\[42\]。开采的锰的大部分来自南非和澳大利亚，分别占26%和17%，而中国主导加工和消费\[42\]。Helbig 等人\[23\]发现，锰的供应风险评分为52分，在锂离子电池（LIB）所用的所有原材料中尤其处于平均水平。锰的最显著供应风险指标来自静态可采储量和可替代性。静态可采储量仅为34年，是原材料中第三低的，而可替代性评分为4，是第二低的\[23\]。这意味着当前易于获取的锰储量将在仅34年内耗尽，且作为锂离子电池组成部分的锰几乎没有可替代材料，同时保持电池容量和寿命。这两个因素都意味着回收锰的纯度必须足以再用于锂离子电池，从而摆脱对储量的依赖。

=== 9.3.3 其他材料

铜、钢、铝和石墨也是废旧锂离子电池中发现的材料。Xu 等人\[49\]预测，对于铜、铝和石墨，所有已知储量在至少2050年之前都超过电动汽车（EV）制造的需求。然而，对于天然石墨存在轻微担忧，因为2019年64%的天然石墨产自中国，这可能导致全球大国之间政治冲突造成的供应可靠性低下\[49\]。尽管这并非理想，但事实是合成石墨已开始主导锂离子电池负极市场，2018年占56%的份额，这既由于其性能提升，也由于其成本降低\[49\]。

然而，向硅基负极的转变——这似乎是趋势——将缓解这些担忧，因为地壳中硅的丰度为25.8%\[26\]。硅基负极还在电解质中提供良好的化学稳定性，提高电池安全性，且地壳中硅的丰度降低了整体成本。

尽管这些材料对锂离子电池的制造，以及因此对回收，是必需的，但与其他材料相比它们缺乏关键性，使其关注度较低。然而，为了根据欧盟、美国和中国等地区新的电池监管框架实现不断提高的回收效率，无论这些成分多小，都必须回收它们。

== 9.4 锂离子电池回收

=== 9.4.1 可用的回收工艺

由于锂离子电池内部材料的价值，它们必须被安全有效地回收。所有回收都是开环或闭环。开环回收是最常见的形式，其中从回收过程中回收的材料必须经过一系列精炼过程才能再次使用\[37\]。闭环回收，被视为最佳情景，是指从回收过程中回收的材料处于正确的化学形态和足够的纯度水平，可直接在其被回收的产品中再次使用\[37\]。

全球正在增长的回收设施数量，如图 9.5 所示。每个公司由于对三种可用回收工艺之一采用各自独特的做法，或采用两种工艺的组合，而实现不同的回收产率。

#figimg("9.5", [全球回收设施的位置，红点大小代表回收能力（吨/年）], "/figures/fig9.5.png", width: 16.2cm)

三种主要的废旧锂离子电池回收工艺被广泛使用：火法冶金、湿法冶金和直接正极回收（以下简称直接回收）。火法和湿法冶金工艺都被用于有效回收电子废弃物中的金属。这些工艺中可回收的材料列于表 9.2 中。列出的回收工艺都不完美，正在进行改进工作。大多数改进围绕提高产率或纯度、减少原材料或能源的使用以及减少废物\[18\]。

#tabcap("9.2")[不同回收技术可回收的材料]
#block(width: 100%, breakable: false, above: 0.15em, below: 0.35em)[
  #set text(size: 8.4pt)
  #set par(first-line-indent: 0em, justify: false, leading: 0.56em, spacing: 0.4em)
#table(
  columns: (21.38fr, 24.0fr, 19.54fr),
  stroke: 0.45pt + luma(170),
  inset: (x: 3.4pt, y: 2.7pt),
  align: left + top,
  table.header(table.cell(fill: luma(236))[#align(center)[#strong[火法冶金]]], table.cell(fill: luma(236))[#align(center)[#strong[湿法冶金]]], table.cell(fill: luma(236))[#align(center)[#strong[直接回收]]]),
  table.cell(fill: luma(236))[#align(center)[#strong[(1) 铜化合物 (2) 铁化合物 (3) 产物中的 Co⁺² (4) 产物中的 Ni⁺² (5) 锂化合物 (6) 骨料（来自炉渣）]]],
  [(1) 铜 (2) 钢 (3) 铝 (4) 石墨 (5) 塑料 (6) 碳酸锂 (7) 产物中的 Co⁺² (8) 产物中的 Ni⁺² (9) 产物中的 Mn⁺² (10) 电解液溶剂 (11) 电解质盐],
  [(1) 铜 (2) 钢 (3) 铝 (4) 石墨 (5) 塑料 (6) NMC (7) 电解液溶剂 (8) 电解质盐]
)
]

==== 火法冶金回收工艺

火法冶金回收是当今使用最广泛的金属回收技术之一。火法冶金工艺利用高温提取和纯化原材料。图 9.6 描绘了通用火法冶金回收工艺的流程，其中废旧锂离子电池，无论是破碎的还是完整的，都被送往熔炼厂，熔炼厂燃烧电池中的电解质和塑料以提供热量，并且通过熔炼过程产生的气体被处理。

#figimg("9.6", [火法冶金回收工艺的流程图], "/figures/fig9.6.png", width: 12.01cm)

锂离子电池中的石墨/碳和铝作为金属的还原剂并被氧化，而锂离子电池中的钴、镍、铜和铁构成了锍。其余材料，包括氧化铝和锂，最终进入炉渣。重要的是要注意，炉渣可用作铺路的骨料或用作水泥生产的辅助材料，且正在进行从炉渣中回收锂的研究\[40\]。

锍经过酸浸出过程然后沉淀以生产铁和铜化合物。随后，锍可进一步加工以生产钴和镍化合物；所用工艺是溶剂萃取后再沉淀。这些化合物也可通过湿法冶金完全分离。

目前利用火法冶金回收的设施是Accurec和Umicore\[40\]。在比利时Hoboken的Umicore设施中，只有大于鞋盒大小的模块或电池包才需要在回收过程前拆解\[40\]。参见表 9.2 以获取通过火法冶金回收可回收材料的清单。

==== 湿法冶金回收工艺

图 9.7 描绘了通用湿法冶金回收工艺的流程。湿法冶金使用水溶液，如酸和盐，溶解金属，然后后续步骤从溶液中回收金属。

#figimg("9.7", [左：废旧锂离子电池的煅烧或干燥及随后的通用湿法冶金回收工艺。右：TES 使用的湿法冶金工艺], "/figures/fig9.7.png", width: 16.2cm)

被湿法冶金回收的废旧锂离子电池必须首先被放电和拆解，然后才能被破碎。这很重要，因为为了使湿法冶金具有成本效益，必须确保最小的额外材料暴露于该过程\[40\]。在某些情况下，电解质中的粘结剂和溶剂等有机化合物随后被燃烧掉，并会排放二氧化碳。TES，一家全球锂离子电池回收公司，为此使用惰性大气条件下的破碎和真空干燥后再冷凝，如图 9.7 右图所示。电解质中的有机溶剂将被回收，残余的氟和磷将在湿法冶金工艺的纯化步骤中被去除。

破碎后，该过程由几个物理分离过程组成，以将铝、铜和钢作为金属废料、塑料和黑色物料分离出来，随后是对黑色物料的浸出过程。最后一步包括溶剂萃取和沉淀以生产钴-镍-锰化合物，并有潜力提取碳酸锂，可用于生产新的正极材料\[11\]。然而，市场对正确比例的高纯度材料的需求证明了进一步分离为单独的钴-镍-锰化合物是合理的。德国的Duesenfeld和法国的Recupyl都使用这一过程，但仅在小规模上，将大部分黑色物料出售给冶金行业\[40\]。Umicore在火法冶金后进行湿法冶金，以进一步分离过渡金属化合物\[40\]。

==== 直接回收

图 9.8 描绘了通用直接回收工艺的流程。直接回收描述了电池组件在不破坏其化学结构的情况下被回收的过程。为此，废旧锂离子电池必须首先被放电和拆解，然后才能被穿孔。

#figimg("9.8", [通用直接回收工艺的流程图], "/figures/fig9.8.png", width: 11.89cm)

为了回收电解液溶剂和盐类，需对其进行超临界 CO₂ 萃取。随后将其余的锂离子电池破碎，再经过若干物理分离工艺、密度分离和泡沫浮选，分别回收塑料、金属、负极材料和正极材料 \[11\]。最后一步是对回收的正极材料进行再锂化，即将其浸入加热的锂溶液中以恢复正极的锂化学计量比，从而产出再生正极粉体。

直接回收目前在工业界尚未得到任何应用，但它是首选方法，因为活性材料可以被直接再利用，而无需先还原为化合物或盐类等原料 \[40\]。

=== 9.4.2 不同回收工艺的回收率

如前所述，各公司回收工艺的独特性导致材料回收率和纯度各不相同。本节将给出 Everbatt 中所建模的通用工艺产生的统计数据 \[11\]。无论怎样强调高材料回收率和高纯度对于缓解全球材料储备压力的重要性都不为过。在整个行业内追求闭环回收应当是最终目标。

图 9.9 展示了一个通用回收循环，其中给出了锂离子电池单体可能被回收的潜在路径，工艺以紫色表示，中间产品以蓝色表示。在实践中，一些大型回收企业遵循左侧路径，采用火法与湿法冶金工艺相结合的方式。图 9.9 中未显示的是，一些回收企业仅产出由活性材料（即金属氧化物和碳）组成的“黑粉”，随后将其出售用于火法或湿法冶金回收 \[40\]。

#figimg("9.9", [通用回收循环。工艺以紫色表示，中间产品以蓝色表示。（基于 Sommerville 等 \[40\]）], "/figures/fig9.9.png", width: 15.96cm)

火法冶金和湿法冶金工艺对输入中钴的回收率均达 98%，效率如此之高，因此应当持续推动废旧锂离子电池的回收以实现钴的再利用，尤其是考虑到钴市场的高波动性和较低的自然储量 \[11\]。

锂的材料回收效率不如钴，仅为 90%，而且采用火法冶金回收锂时，炉渣必须经过湿法冶金处理，从而增加了回收成本，使其对回收企业的吸引力下降 \[11\]。这意味着回收企业回收锂的可能性较低，进而增加了对原生材料的依赖。所幸的是，与钴一样，镍在火法冶金和湿法冶金回收中的材料回收效率均为 98% \[11\]。只有湿法冶金回收能够回收锰，但其回收效率同样为 98% \[11\]。铜和钢在所有三种回收工艺中的材料回收效率均为 90%。而铝和石墨仅在湿法冶金和直接回收中达到 90% 的材料回收效率 \[11\]。

=== 9.4.3 回收带来的机遇

锂离子电池闭环回收的首要优势在于可以节约原材料。当锂、钴和镍等材料对锂离子电池的运行至关重要却相对稀缺时，开发能够缓解自然资源储备压力的回收工艺就至关重要。据估计，回收可节约高达 51% 的开采原材料，此外还能减少开采和还原过程中化石燃料和核能的使用 \[8\]。

锂离子电池相比一次电池的一个优势在于其可以被重新利用并获得第二次生命。电动汽车中的锂离子电池一旦超过质保期（通常为 8–10 年）即被归类为寿命终止（EOL）；然而，制造商和开发商均认为，锂离子电池在此之后仍保有初始容量的 70–80% \[39\]。在重新利用之前，可能需要对锂离子电池进行一些改造，例如更换损坏的单体电池或为非电动汽车用途重新配置电池包 \[5\]，但据估计，重新用于固定式储能应用的锂离子电池在达到绝对寿命终止之前还有额外 10 年的第二寿命 \[39\]。第二寿命锂离子电池的另一个好处在环境和经济方面都很有价值，因为它们可以减少来自电网的直接能源消耗 \[39\]。

来自手机等小型设备的锂离子电池二次利用的理念已在发展中国家进行了试验，主要是在未接入国家电网的偏远地区。第二寿命锂离子电池可以连接到太阳能电池板充电，然后用于为基于 LED 的系统供电 \[8\]。这是一种安全、可靠且可持续的家居照明方式，有助于替代蜡烛和煤油灯。Costa 等 \[8\] 发现，在手机标准使用寿命（2 年）中使用过的锂离子电池仍含有 1250 次循环。这意味着一块 12 V、3.1A 的电池能够每晚为 5 W 的 LED 灯供电 4 小时，持续 3 年，而该装置本身仅需 35 美元，而煤油灯平均每年使用成本为 54 美元 \[8\]。

火法冶金回收已被证明在经济上可行，且有利于大规模运营 \[30\]。湿法冶金回收具有诸多环境优势，例如运行温度低，且与火法冶金工艺相比 CO₂ 排放更低 \[5\]。在经济上，湿法冶金回收因可回收材料增多及其质量提升而更具优势。湿法冶金工艺通过使用强无机酸将金属浸出到溶剂中，使寿命终止电池中所含的大部分金属在萃取和分离后得以回收。使用盐酸、硫酸和硝酸等无机酸可实现锂和钴 99% 的溶解 \[30\]。

=== 9.4.4 回收的局限性

锂离子电池回收的首要局限在于闭环回收并不存在；回收材料无法用于同类产品，而只能降级利用。这是由于废弃物处理（即破碎）过程中不可避免地存在一定程度的材料互混，以及金属少量分散到铝和钢等大宗回收金属中，从而降低了其质量。尽管从锂离子电池中回收的钴可用于传感器和电机的钐钴磁体 \[34\]，但大多数回收材料最终被用于材料质量要求较低的产品。为弥补这一点，通常将原生材料与再生材料混合，以满足其他产品的材料要求。

火法冶金回收工艺迄今为止可能已催生了相对成功的商业模式，但这种情况很可能发生改变。尽管该工艺简单、成熟且在回收前无需分选，但仍存在诸多缺点 \[5\]。火法冶金回收需要消耗大量能量对废气进行处理，才能安全排放到环境中 \[47\]。此外，该工艺本身需要极高的温度，使其能耗极高 \[30\]。而且，锂、铝和锰等金属无法在如此高的温度下回收，同时锂离子电池制造中钴含量不断降低的趋势意味着该工艺产生的收入将会下降。这是因为回收的钴为火法冶金回收贡献了 50–70% 的收入，因此钴含量降低会导致收入减少和利润缺失。遗憾的是，近期趋势表明，镍含量更高、钴含量更低的电池（如 NMC-811 电池）因能量密度更高、环境可持续性更好和制造成本更低而日益流行 \[48\]。

火法冶金工艺的另一个缺点是锂和铝都会夹带在工艺炉渣中，因此需要进一步的工艺才能回收。英国目前将其大部分废旧锂离子电池出口到比利时 Umicore 公司，该公司采用火法冶金工艺；这意味着锂和铝损失于炉渣中，因为处理炉渣在经济上不可行 \[47\]。然而，Umicore 最近已采用进一步的工艺从炉渣中回收锂 \[5\]。尽管这在材料回收方面是积极的，但额外的工艺不仅增加了总回收成本，也增加了环境成本。

与火法冶金回收一样，湿法冶金回收也主要依赖钴回收来产生大部分收入，在本例中占 40–60%。如上所述，低镍高钴的成分意味着对 NMC-811 电池进行湿法冶金回收在经济上并不可行。然而，与火法冶金回收不同，NMC-532 和 NMC-622 电池在湿法冶金回收时每公斤仍能产生利润。除了这一优势外，湿法冶金工艺产出的材料纯度高，同时还能回收大部分锂离子电池组分 \[5\]。

与火法冶金不同，湿法冶金工艺在回收开始前需要人工深度放电和拆解，这需要相当大的存储空间，并因人工成本增加和整体复杂性提高而推高总成本 \[5\]。

湿法冶金回收还会通过浸出和沉淀操作产生大量废水。所需的处理既增加了环境负担，也提高了整体回收成本。另一个成本增加的来源是溶液中某些元素（如钴、镍、锰、铁、铜和铝）性质相近而难以分离 \[5\]，尤其是水介质中的钴和镍。这就需要溶剂萃取，因而需要储存和处理大量含有机磷酸盐添加剂的有机溶剂。纯化步骤会产生例如 Al(OH)₃、FeO.OH、CaF₂、CaPO₄ 等物质，这些可能需要作为危险废物处理。

直接回收是所建模的回收工艺中最新的一个，目前仍处于电动汽车锂离子电池回收的开发阶段 \[25\]，这是它的主要劣势。直接回收的另一个缺点是，在回收过程开始之前需要进行严格的分选，因为回收前必须确切知道正极的化学体系。这是由于该工艺缺乏灵活性：投入什么就必须产出什么 \[5\]。这就引出了一个问题：该工艺是否适用于不断变化的现实；在市场已被各种不同正极化学体系饱和的情况下，一次只能回收一种特定化学体系的工艺如何能持续？尽管这是一个重要的问题，但事实上，直接回收在所有回收工艺中产生的收入最高，因此其净回收利润也以相当大的优势位居首位 \[25\]。这些总体经济优势表明，对直接回收的研究必须继续，以确保其能够在商业规模上可持续地应用。

=== 9.4.5 电池回收立法

有电池回收就有电池回收立法。目前中国、欧盟和美国这三大市场的立法都侧重于保护当地环境和人类健康 \[32\]。

欧盟最初的电池指令于 2006 年发布，而 2023 年发布的新《电池法规》将在 2006 年欧盟电池指令的基础上建立并取代它，直接聚焦于行业快速发展所带来的挑战 \[16\]。Melin 等人 \[32\] 将新法规划分为四个关键要素，所有这些要素对于提升锂离子电池的可持续性都至关重要：第一，该法规旨在提高电池整个生命周期的透明度和可追溯性；第二，它强制要求在整个生命周期内进行碳足迹声明并设定最高阈值，以应对电池的气候影响；第三，强调循环性，通过提高收集和回收效率并强制使用回收材料，尤其是针对 2kWh 以上的电池；第四，将废弃物处理商纳入电池管理系统（BMS），实时验证电池的健康状态，并在电池回收之前判断其是否具有再利用或再用途的潜力。

尽管欧盟拥有多项支持整个电池链条研究与创新的指令，但它未能保障供应链的关键环节，如原材料开采、精炼和电池制造 \[32\]。美国的情况也大致相同，虽然通过特斯拉在制造领域处于前沿，但在电池原材料的精炼、生产和回收方面仍依赖全球市场 \[2300\]。

市场由中国主导，中国占据了超过三分之二的市场份额 \[32\]。这得益于蓬勃发展的电动汽车电池产业以及政府以补贴和投资激励形式提供的强力支持 \[32\]。中国还自 2018 年起实施了《新能源汽车动力蓄电池回收利用管理暂行办法》\[32\]。这些办法涵盖了电池用于二次利用（梯次利用）的重新分级最低标准、处理报废电池工厂的回收效率，以及获得补贴资格所需的条件。当这些措施在 2019 年进一步收紧时，其严格程度甚至超过了欧盟计划在十年后实施的法规 \[16\]。

在美国，尽管拜登政府已宣布交通电动化为首要优先事项，并提出了高达 \$1740 亿的投资方案，但在强制实施生产者责任延伸（EPR）或推行循环经济原则方面，美国仍落后于欧盟和中国。对中国企业实施的严格措施——这些企业已在材料精炼、电池生产和成熟的回收基础设施方面占据主导地位——使它们能够轻松符合欧盟法规。新兴市场与成熟市场之间的这种失衡导致了各种意想不到的后果。例如，如此严格的措施可能通过增加合规成本导致创新扭曲，损害竞争力。此外，欧洲电动汽车制造商必须遵守新的更严格法规，其选择空间将比监管较少的美国更为受限，并且由于中国竞争对手拥有更大、更成熟的市场份额，欧洲制造商还面临被其击败的风险 \[32\]。

欧盟法规确实旨在负责任地发展欧洲电动汽车产业的供应链，回收处于这一工作的前沿。然而，法规并不要求回收材料必须在欧洲采购，也不限制可回收物的来源必须为报废电池 \[16\]。这将使那些在中国和韩国等市场运营、在电池材料生产（包括回收材料的使用）方面经验丰富得多的企业处于更有利的位置来满足这些法规。这可能导致欧洲的材料生产商和电池制造商实际上被挤出自己的市场。

业界提出的一项新法规是为每块进入市场的电池配备数字电池护照（DBP）。数字产品护照本身并不新颖，它们已存在一段时间，用于帮助价值链利益相关方实现可持续的产品管理 \[36\]。然而，这一概念最近引起了电池政策制定者的关注，欧盟委员会正在实施数字电池护照 \[15\]。该政策明确要求在 2026 年 1 月之前为工业电池和电动汽车电池实施数字电池护照 \[16\]。欧盟已实施了三项主要的报废电池政策：最高碳足迹阈值、可回收材料的最低份额以及数字电池护照。数字电池护照的主要目标是实现可持续的产品生命周期管理并促进保值流程，进而促进可持续和循环的价值链 \[3\]。然而，由于数字电池护照的开发目前由非政府机构推进，其范围缺乏明确的规范，导致整个行业不一致。

电池立法涵盖锂离子电池的整个生命周期，从制造到初次使用，再到收集、处理、回收和处置。生命周期本身伴随着诸多影响，涵盖环境、社会和经济三个方面。

锂离子电池生命周期的各个步骤已在本章中介绍过；然而，贯穿锂离子电池整个生命周期但尚未讨论的一个重要因素，是锂离子电池的使用和处置所带来的安全风险及其社会影响。这些风险如何融入锂离子电池的生命周期，如图 9.10 的流程图所示。在下一节中，我们将讨论这些风险，并探讨如何最好地降低它们。

#figimg("9.10", [锂离子电池生命周期流程图], "/figures/fig9.10.png", width: 16.2cm)

== 9.5 报废电池的当前安全问题

=== 9.5.1 报废管理与回收

目前，尽管该行业在地球脱碳进程中发挥着关键作用，英国和欧洲的锂离子电池回收设施却寥寥无几。然而，几乎每天都有关于垃圾车和回收设施中因锂离子电池引发火灾的报道 \[33\]。在美国，代价更为惨重，且不仅限于经济损失，还造成了人员受伤甚至死亡。这使得美国的物料回收设施出于保险方面的顾虑，越来越不愿意接收与锂离子电池相关的火灾事故。

Eunomia 的一份报告发现，每年约有 201 起废弃物火灾直接由锂离子电池引起 \[4\]。尽管这些火灾在严重程度和持续时间上差异很大，但据估计，这些火灾每年给英国造成 1.58 亿英镑的损失 \[4\]。这些成本大部分由废弃物处理场运营商承担；然而，对社会、环境和消防部门造成的损失估计约为 1600 万英镑。该报告还将废弃物火灾分为四个等级，1 级最严重，4 级最轻，发现 3 级火灾发生频率最高，因此造成的成本影响也最大，每年超过 1.28 亿英镑 \[4\]。

在美国，情况更加严峻，Fire Rover 的一份报告估计，锂离子电池废弃物火灾每年造成的损失高达 12 亿美元 \[17\]。即使该报告的作者认为火灾数量被低估了，废弃物火灾仍呈现出令人担忧的逐年增长趋势。尽管并非所有火灾都被直接归因于锂离子电池，但锂离子电池被列为设施火灾数量增加的四大原因之一，这些火灾已造成 49 人受伤和 2 人死亡，受伤人数较 Fire Rover 2018 年的报告增加了 158% \[17\]。

目前，这些火灾是由手机等小型可充电设备中的小型锂离子电池引起的。然而，电池行业在不断变化，更重要的是在持续增长，来自电动汽车和二次利用应用的大量报废锂离子电池即将涌现。这将使回收设施必须处理的废弃物流更加多样化，而全球替代化石燃料的浪潮可能意味着回收设施中当前的火灾“流行病”只是暴风雨前的平静 \[33\]。

锂离子电池可以储存大量能量，但这些能量必须以安全、可控的方式释放。如果电池因滥用而释放能量，就会释放出有毒、易燃且可能爆炸的气体，以及重金属细颗粒；这一过程被称为热失控。电池的破碎和穿刺很容易引发热失控，而这正是回收设施中的常见操作。电池被破碎时，隔膜可能被刺穿，从而使正负极接触并发生短路。此时，产生的热量会引起有机溶剂的热解和其他放热反应，生成一种混合气体，其中包括氢气（高达 50%）、二氧化碳、一氧化碳、乙烷和乙烯等小分子有机物、氢氟酸和盐酸，以及氰化氢。当这些气体从单体电池中排出时——圆柱形和方形电池通过安全阀排出，软包电池则因破裂而排出——气体会携带残留有机溶剂的细小液滴，形成浓厚的白色蒸气云 \[6\]。热失控会产生体积巨大的蒸气云，例如高达约 6000 L/kWh \[21\]，因此排出时处于高压状态：蒸气云若被立即点燃，会产生长达数米的火焰。延迟点燃则可能并且已经导致过无约束蒸气云爆炸（UVCE）\[10\]，如此大体积的蒸气云甚至使小型锂离子电池（包括电动滑板车和电动自行车）也引发过 UVCE。

一种常见做法是将道路交通事故（RTC）车辆垂直堆放，并用磁性抓爪和叉车移动它们。但对于电动汽车而言，这种做法行不通，因为可能受损的电池包存在风险，众所周知，电池包可能在事故发生数小时、数天甚至数周后才被点燃 \[41\]。因此，人们普遍接受的做法是，事故电动汽车应存放在 10–20 m 的隔离区内。

尽管最大的隐患在于受损或被滥用的锂离子电池，但众所周知，电动汽车也曾发生过明显的自燃现象，虽然原因尚不明确，但最常见的推测包括电池管理系统（BMS）故障、设计和/或制造缺陷，或制造过程中的某些污染 \[7\]。

对锂离子电池风险和危害认识的缺乏令人担忧；政府层面似乎有所认识，但公众显然完全不知情：一个例子是公众购买网上销售的备用电动自行车电池并用焊接方式自行组装而引发的火灾事故。目前，企业可以向公众出售二手电动汽车电池包，甚至是受损或缺失 BMS 的电池，且没有任何安全警示。虽然这在目前可能并不违法，但却是极其不负责任的。如果不了解保护系统的复杂性或被滥用电池的危害，对个人和公共安全造成损害的风险便不容低估 \[7\]。显然，电池滥用（如快速充电）确实会使电池失稳，并可能使热失控的起始温度降至室温 \[27\]，而受损的电动汽车电池爆炸风险更高。锂离子电池在规定的温度和充电范围内使用是安全稳定的，但当误用导致伤亡时，责任应由谁承担？

=== 9.5.2 减少废弃物火灾

减少锂离子电池引发的废弃物火灾最直接的方法，首先是确保电池不会进入残余垃圾和混合回收垃圾流。有两项易于实施的短期措施可能有助于实现这一目标：一是为家庭提供单独的路边电池和小型废弃电子电气设备（WEEE）收集服务；二是增加电池和小型 WEEE 的零售收集点数量 \[4\]。

然而，责任不能仅仅落在消费者身上；相反，必须有配套的政策机制来资助废旧锂离子电池收集体系的系统性变革。最有效的方法是在完善收集体系的同时，通过经济手段激励或约束消费者，防止其不当处置电池。这些政策可能包括：禁止将电池投入残余垃圾和混合回收垃圾流，并对违规者处以罚款；对电池和小型 WEEE 实施强化生产者责任延伸（EPR）制度，由生产者出资并协调改进收集工作，并反映火灾造成的成本；建立押金返还制度（DRS）或其他激励机制，鼓励消费者返还废旧锂离子电池和小型 WEEE 进行回收；以及在 WEEE EPR 体系中引入费用调节机制，使生产者为其产品中便于消费者拆卸电池的设计特征支付更低的费用 \[4\]。

此外，WEEE 管理体系中显然存在问题，火灾数量的增加正是需要变革的一个信号。GRINNER 项目旨在解决这一问题。该项目由欧盟（EU）“地平线欧洲”计划资助，将专注于减少 WEEE 管理链条中由锂离子电池引发的火灾 \[12\]。计划是开发一个利用 X 射线探测器数据和拾取-放置机器人数据的 AI 电池检测系统。该系统将使用 X 射线探测器分析 X 射线数据，检测含有电池的废弃物，然后由基于视觉的拾取-放置机器人将其移除 \[12\]。这些机器人将实现商业化，并可轻松集成到现有的 WEEE 及其他回收环境中，在电池和其他电子废弃物被破碎和压实废弃物的机器损坏之前，安全有效地将其提取出来。

电池本身也包含多种提升热稳定性的方法。例如，每块电池都配有电池管理系统（BMS），用于控制和防止可能导致失效的状况，如过充和过放 \[19\]。BMS 还使电池以最佳应用性能和长寿命运行。除 BMS 外，所有电池还配有热管理系统（TMS），以维持 20 至 40 °C 的最佳工作温度，并使各模块之间的温差保持在最小 \[19\]。整体而言，电池舱的设计也考虑了防火要求，其结构设计能够承受事故冲击，并设有通风口以释放积聚的压力 \[19\]。

== 9.6 结论

显而易见，电动汽车革命正在深入推进，随之而来的是大量的原材料需求和不断产生的电池废弃物。

在如此多样化的产品市场中，电池制造商有众多选择，从低成本的 LFP 电池到高容量的 NCA 电池。这一市场的多样性也带来了问题，因为用于生产电池正极的许多材料存在相当严重的材料关键性问题，尤其是锂和钴。虽然市场似乎正在远离高钴含量电池，但由于锂具有稳定作用，锂的使用仍将持续。此外，摆脱钴的趋势催生了更高镍含量电池的发展，只是将负担转移到了镍储量上。

由于废旧锂离子电池（LIB）由多种有毒和稀有材料构成，将其囤积或填埋并不可行，因此其产生的废物流需要可持续、低成本、高产出的管理体系，例如回收。回收市场已经历变革：火法冶金回收最初是最流行的回收方法，但该方法无法回收锂。这促使湿法冶金回收日益流行，该方法材料回收率高且环境成本低。由于直接回收仍处于相对起步阶段，尚未实现商业化应用；然而，这种回收方法是行业实现闭环回收的最佳机会。

回收 LIB 有一些非常明显的优势，其中最主要的是缓解原材料储量的压力。然而，同样重要的是要考虑在首次应用中达到使用寿命终点（EOL）的 LIB 的二次利用。例如，电动汽车中的 LIB 仅在 8–10 年后即达到其在电动汽车中的 EOL，但仍保有 70–80% 的容量。这些电池可以在固定式储能中获得第二次生命，储存太阳能等可再生能源，并在高需求时释放，从而缓解国家电网的压力。来自小型电子设备的小型 LIB 也可以类似方式用于为单个电子设备供电。

由于闭环回收（即将回收产物用于同类产品的方法）尚未实现，回收产物只能降级利用。通常，回收的材料会与其他原材料混合，以获得正确的配比，用于材料质量要求较低的产品。这只是 LIB 回收的局限之一；其他局限还包括回收过程产生的危险废物，以及 LIB 回收在经济上仍不可行、需要政府补贴来填补缺口的事实。

回收工厂的安全问题已被证明是一个真实的隐忧，而这还没有考虑到大量大型电动汽车电池即将进入废物流。迄今为止，LIB 引发的火灾已给英国和美国经济造成数十亿美元的损失，如果没有足够的政策干预来防止废旧 LIB 进入常规废物流，损失还将继续。由于热失控风险很高，废旧 LIB 不能像铅酸电池那样处理；报废车辆堆放高达 20 米的时代早已一去不复返。

本章介绍了正极化学体系以及每种正极最重要原材料所面临的供应风险。讨论了摆脱高钴化学体系的趋势、对镍储量的影响，以及锰等其他材料的低可替代性。本章还介绍了不同的回收工艺，并对每种工艺作了简要说明，配有流程图。随后讨论了各工艺的回收率，以及我们在回收 LIB 时面临的机遇与问题，即环境效益与产物降级利用。本章涵盖电池回收立法，包括生产者责任延伸制度（DBP）及其如何助力循环经济的采用。最后概述了 LIB 生命周期各阶段的安全问题，特别关注 LIB 废物流的极高风险。

== 致谢

本研究得到工程与自然科学研究理事会（资助编号 EP/S024069/1）和 TES 的支持。研究工作在可持续电推进博士培训中心内完成。

== 参考文献

#refitem(1, [Alves Dias P, Blagoeva D, Pavel C, Arvanitidis N (2018) Cobalt: demand-supply balances in the transition to electric mobility, vol 10. European Commission, Joint Research Centre, EUR-Scientific and Technical Research Reports Publications Office of the European Union, p 97710])
#refitem(2, [Baars J, Domenech T, Bleischwitz R, Melin HE, Heidrich O (2021) Circular economy strategies for electric vehicle batteries reduce reliance on raw materials. Nat Sustain 4:71–79 https://doi.org/10.1038/s41893-020-00607-0])
#refitem(3, [Berger K, Schöggl J-P, Baumgartner RJ (2022) Digital battery passports to enable circular and sustainable value chains: conceptualization and use cases. J Clean Prod 353:131492 https://doi.org/10.1016/j.jclepro.2022.131492])
#refitem(4, [Brown M, Hilton M, Crossette S, Horton I, Hickman M, Mason R, Brown A (2021) Cutting lithium-ion battery fires in the waste industry. Eunomia Research & Consulting, Bristol])
#refitem(5, [Chen M, Ma X, Chen B, Arsenault R, Karlson P, Simon N, Wang Y (2019) Recycling end-of-life electric vehicle lithium-ion batteries. Joule 3:2622–2646 https://doi.org/10.1016/j.joule.2019.09.014])
#refitem(6, [Christensen P, Milojevic Z, Wise M, Ahmeid M, Attidekou P, Mrozik W, Dickmann N, Restuccia F, Lambert S, Das P (2021a) Thermal and mechanical abuse of electric vehicle pouch cell modules. Appl Therm Eng 189:116623 https://doi.org/10.1016/j.applthermaleng.2021.116623])
#refitem(7, [Christensen PA, Anderson PA, Harper GD, Lambert SM, Mrozik W, Rajaeifar MA, Wise MS, Heidrich O (2021b) Risk management over the life cycle of lithium-ion batteries in electric vehicles. Renew Sust Energ Rev 148:111240 https://doi.org/10.1016/j.rser.2021.111240])
#refitem(8, [Costa CM, Barbosa JC, Gonçalves R, Castro H, Del Campo F, Lanceros-Méndez S (2021) Recycling and environmental issues of lithium-ion batteries: advances, challenges and opportunities. Energy Storage Materials 37:433–465 https://doi.org/10.1016/j.ensm.2021.02.032])
#refitem(9, [Crownhart C (2023) What’s next for batteries. Available: https://www.technologyreview.com/2023/01/04/1066141/whats-next-for-batteries/ . Accessed 4 Apr 2023])
#refitem(10, [Cui Y, Liu J, Cong B, Han X, Yin S (2022) Characterization and assessment of fire evolution process of electric vehicles placed in parallel. Process Saf Environ Prot 166:524–534 https://doi.org/10.1016/j.psep.2022.08.055])
#refitem(11, [Dai Q, Spangenberger J, Ahmed S, Gaines L, Kelly JC, Wang M (2019) EverBatt: a closed-loop battery recycling cost and environmental impacts model. Argonne National Lab(ANL), Argonne, IL https://doi.org/10.2172/1530874])
#refitem(12, [Dennis P (2022) New EU-funded project aims to prevent fires caused by batteries at e-waste recycling facilities \[Online\]. Circular Available: https://www.circularonline.co.uk/news/new-eu-funded-project-aims-to-prevent-fires-caused-by-batteries-at-e-waste-recycling-facilities/ . Accessed 8 Dec 2022])
#refitem(13, [Dunn J, Slattery M, Kendall A, Ambrose H, Shen S (2021) Circularity of lithium-ion battery materials in electric vehicles. Environ Sci Technol 55:5189–5198 PubMed https://doi.org/10.1021/acs.est.0c07030])
#refitem(14, [European Commission (2020a) Critical raw materials resilience: charting a path towards greater security and sustainability, Brussels])
#refitem(15, [European Commission (2020b) A new circular economy action plan for a cleaner and more competitive Europe. European Commission, Brussels, pp 1–20])
#refitem(16, [European Union (2020) Proposal for a regulation of the European parliament and of the council concerning batteries and waste batteries, repealing Directive 2006/66/EC and amending Regulation (EU) No 2019/1020. European Commission, Brussels])
#refitem(17, [Fogelman R (2021) August 2021 fire report: EPA’S Report Proves It’s Time For Government Intervention \[Online\]. Michigan, USA: FireRover. Available: https://firerover.com/august-2021-fire-report-epas-report-proves-its-time-for-government-intervention/ . Accessed 8 Dec 2022])
#refitem(18, [Gaines L (2019) Profitable recycling of low-cobalt lithium-ion batteries will depend on new process developments. One Earth 1:413–415 https://doi.org/10.1016/j.oneear.2019.12.001])
#refitem(19, [Ghiji M, Novozhilov V, Moinuddin K, Joseph P, Burch I, Suendermann B, Gamble G (2020) A review of lithium-ion battery fire suppression. Energies 13:5117 https://doi.org/10.3390/en13195117])
#refitem(20, [Gifford S (2022) Lithium, cobalt and nickel: the gold rush of the 21st century. Changes 2050(6):500])
#refitem(21, [Gully B, Helgesen H, Skogtvedt J, Kostopoulos D (2019) Technical reference for Li-ion battery explosion risk and fire suppression. DNV GL 1025])
#refitem(22, [Harper G, Sommerville R, Kendrick E, Driscoll L, Slater P, Stolkin R, Walton A, Christensen P, Heidrich O, Lambert S (2019) Recycling lithium-ion batteries from electric vehicles. Nature 575:75–86 PubMed https://doi.org/10.1038/s41586-019-1682-5])
#refitem(23, [Heidrich O, Ford AC, Dawson RJ, Manning DA, Mohareb E, Raugei M, Rajaeifar MA (2022) LAYERS: a decision-support tool to illustrate and assess the supply and value chain for the energy transition. Sustainability 14(12):7120])
#refitem(24, [Helbig C, Bradshaw AM, Wietschel L, Thorenz A, Tuma A (2018) Supply risks associated with lithium-ion battery materials. J Clean Prod 172:274–286 https://doi.org/10.1016/j.jclepro.2017.10.122])
#refitem(25, [IEA (2022) Global EV Outlook 2022. IEA, Paris])
#refitem(26, [Lander L, Cleaver T, Rajaeifar MA, Nguyen-Tien V, Elliott RJ, Heidrich O, Kendrick E, Edge JS, Offer G (2021) Financial viability of electric vehicle lithium-ion battery recycling. Iscience 24:102787 PubMed PubMedCentral https://doi.org/10.1016/j.isci.2021.102787])
#refitem(27, [Liu H, Sun Q, Zhang H, Cheng J, Li Y, Zeng Z, Zhang S, Xu X, Ji F, Li D (2022) The application road of silicon-based anode in Lithium-ion batteries: from liquid electrolyte to solid-state electrolyte. Energy Storage Materials 55:244 https://doi.org/10.1016/j.ensm.2022.11.054])
#refitem(28, [Liu J, Duan Q, Ma M, Zhao C, Sun J, Wang Q (2020) Aging mechanisms and thermal stability of aged commercial 18650 lithium ion battery induced by slight overcharging cycling. J Power Sources 445:227263 https://doi.org/10.1016/j.jpowsour.2019.227263])
#refitem(29, [Lme (2022) LME cobalt official prices graph \[Online\]. LME. Available: https://www.lme.com/Metals/EV/LME-Cobalt\#Price+graphs . Accessed 8 Dec 2022])
#refitem(30, [Lyu H, Sun X-G, Dai S (2021) Organic cathode materials for lithium-ion batteries: past, present, and future. Adv Energy Sustain Res 2:2000044 https://doi.org/10.1002/aesr.202000044])
#refitem(31, [Makwarimba CP, Tang M, Peng Y, Lu S, Zheng L, Zhao Z, Zhen A-G (2022) Assessment of recycling methods and processes for lithium-ion batteries. Iscience 104321:104321 https://doi.org/10.1016/j.isci.2022.104321])
#refitem(32, [Malik M, Chan KH, Azimi G (2022) Review on the synthesis of LiNixMnyCo1-x-yO2 (NMC) cathodes for lithium-ion batteries. Mater Today Energy 101066])
#refitem(33, [Melin HE, Rajaeifar MA, Ku AY, Kendall A, Harper G, Heidrich O (2021) Global implications of the EU battery regulation. Science 373:384–387 PubMed https://doi.org/10.1126/science.abh1416])
#refitem(34, [Mrozik W, Rajaeifar MA, Heidrich O, Christensen P (2021) Environmental impacts, pollution sources and pathways of spent lithium-ion batteries. Energy Environ Sci 14:6099–6121 https://doi.org/10.1039/D1EE00691F])
#refitem(35, [Nordelöf A, Poulikidou S, Chordia M, Bitencourt de Oliveira F, Tivander J, Arvidsson R (2019) Methodological approaches to end-of-life modelling in life cycle assessments of lithium-ion batteries. Batteries 5:51 https://doi.org/10.3390/batteries5030051])
#refitem(36, [Olivetti EA, Ceder G, Gaustad GG, Fu X (2017) Lithium-ion battery supply chain considerations: analysis of potential bottlenecks in critical metals. Joule 1:229–243 https://doi.org/10.1016/j.joule.2017.08.019])
#refitem(37, [Portillo-Barco C, Charnley F (2015) Data requirements and assessment of technologies enabling a product passport within products exposed to harsh environments: a case study of a high pressure nozzle guide vane. Int J Prod Lifecycle Manag 8:253–282 https://doi.org/10.1504/IJPLM.2015.074145])
#refitem(38, [Rajaeifar MA, Raugei M, Steubing B, Hartwell A, Anderson PA, Heidrich O (2021) Life cycle assessment of lithium-ion battery recycling using pyrometallurgical technologies. J Ind Ecol 25:1560 https://doi.org/10.1111/jiec.13157])
#refitem(39, [Saw LH, Ye Y, Tay AA (2016) Integration issues of lithium-ion battery into electric vehicles battery pack. J Clean Prod 113:1032–1045 https://doi.org/10.1016/j.jclepro.2015.11.011])
#refitem(40, [Skeete J-P, Wells P, Dong X, Heidrich O, Harper G (2020) Beyond the EVent horizon: battery waste, recycling, and sustainability in the United Kingdom electric vehicle transition. Energy Res Soc Sci 69:101581 https://doi.org/10.1016/j.erss.2020.101581])
#refitem(41, [Sommerville R, Zhu P, Rajaeifar MA, Heidrich O, Goodship V, Kendrick E (2021) A qualitative assessment of lithium ion battery recycling processes. Resour Conserv Recycl 165:105219 https://doi.org/10.1016/j.resconrec.2020.105219])
#refitem(42, [Sun P, Bisschop R, Niu H, Huang X (2020a) A review of battery fires in electric vehicles. Fire Technol 56:1361–1410 https://doi.org/10.1007/s10694-019-00944-3])
#refitem(43, [Sun X, Hao H, Liu Z, Zhao F (2020b) Insights into the global flow pattern of manganese. Resources Policy 65:101578 https://doi.org/10.1016/j.resourpol.2019.101578])
#refitem(44, [Trading Economics (2023) Cobalt \[Online\]. Tradingeconomics.com . Available: https://tradingeconomics.com/commodity/cobalt . Accessed 29 July 2023])
#refitem(45, [Vasconcelos DDS, Tenório JAS, Botelho Junior AB, Espinosa DCR (2023) Circular recycling strategies for LFP batteries: a review focusing on hydrometallurgy sustainable processing. Metals 13:543 https://doi.org/10.3390/met13030543])
#refitem(46, [Wang M, Liu K, Dutta S, Alessi DS, Rinklebe J, Ok YS, Tsang DC (2022) Recycling of lithium iron phosphate batteries: status, technologies, challenges, and prospects. Renew Sust Energ Rev 163:112515 https://doi.org/10.1016/j.rser.2022.112515])
#refitem(47, [Wentker M, Greenwood M, Asaba MC, Leker J (2019) A raw material criticality and environmental impact assessment of state-of-the-art and post-lithium-ion cathode technologies. J Energy Storage 26:101022 https://doi.org/10.1016/j.est.2019.101022])
#refitem(48, [Winslow KM, Laux SJ, Townsend TG (2018) A review on the growing concern and potential management strategies of waste lithium-ion batteries. Resour Conserv Recycl 129:263–277 https://doi.org/10.1016/j.resconrec.2017.11.001])
#refitem(49, [Wood M, Li J, Ruther RE, Du Z, Self EC, Meyer HM III, Daniel C, Belharouak I, Wood DL III (2020) Chemical stability and long-term cell performance of low-cobalt, Ni-rich cathodes prepared by aqueous processing for high-energy Li-ion batteries. Energy Storage Mater 24:188–197 https://doi.org/10.1016/j.ensm.2019.08.020])
#refitem(50, [Xu C, Dai Q, Gaines L, Hu M, Tukker A, Steubing B (2020) Future material demand for automotive lithium-based batteries. Commun Mater 1:1–10 https://doi.org/10.1038/s43246-020-00095-x])
#refitem(51, [Yoshino A (2012) The birth of the lithium-ion battery. Angew Chem Int Ed 51:5798–5800 https://doi.org/10.1002/anie.201105006])
#refitem(52, [Zhao X, Lehto V-P (2020) Challenges and prospects of nanosized silicon anodes in lithium-ion batteries. Nanotechnology 32:042002 https://doi.org/10.1088/1361-6528/abb850])
