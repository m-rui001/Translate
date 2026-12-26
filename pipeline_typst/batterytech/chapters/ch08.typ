#import "../template.typ": *

= 第 8 章　性能与成本
#chapmeta([Johannes Büngeler, Bernhard Riegel], [HOPPECKE Batterien GmbH & Co. KG，德国布里隆], [成本；价格；性能；效率；能量密度])


== 8.1 引言

在过去几十年中，人们开发了大量各种各样的电化学储能系统并使其实现了商业化。当今主要的电化学储能系统包括铅酸电池、镍镉和镍氢碱性电池、钠-氯化镍和钠-硫高温电池以及锂离子技术。

每一种独特的电化学储能系统都具有各自的特点。针对具体应用需求而调整的产品变体，以量身定制的性能特性推向市场 \[20\]。这些量身定制的性能特性主要包括能量密度和功率密度、循环寿命、设计寿命以及工作温度范围。

因此，某些应用领域由经过特定调整的电化学系统所主导。由于应用特定需求的复杂性，仅凭表格化的性能数据来选择最合适的电化学储能技术可能颇具挑战。此外，热管理和电池管理等额外的必要系统组件会显著影响整个系统的性能，不应被忽视。

在某一特定应用中，只有当某项技术达到其性能极限、无法再满足该应用已变化或提高的需求时，才会发生技术替代。特定应用中技术更替的其他原因通常是经济性的（如总拥有成本）或环境性的（如重金属禁令、安全问题）。

可持续性方面的因素，如电池材料的回收与再利用，对于希望降低其应用碳足迹（CO₂ footprint）的终端客户而言将变得越来越重要。

以下各小节将分别针对每种技术，讨论其主要性能指标及相关成本。

== 8.2 铅酸电池

直到2010年，铅酸电池一直占据全球电池市场约90%的最大份额。此后，锂离子电池的市场份额持续增长，到2021年，由于电动出行需求的兴起，锂离子电池的市场份额已略高于铅酸电池。

一个多世纪以来，铅电池一直是汽车和工业市场占主导地位的储能系统。

铅酸电池在市场上有两种主要的结构设计。一种是富液式或“排气式”结构，需要维护；另一种是免维护的阀控式（VRLA）电池 \[1\]。

如今，免维护铅酸电池的份额已增至整个铅电池市场的约80%。VRLA电池有两种类型，其区别在于电解质（硫酸）的固定方式：一种将电解质固定在硅胶中，另一种则固定在AGM（吸附式玻璃纤维隔板）材料中。

采用AGM技术的铅酸电池已成为汽车和工业应用领域最重要的技术 \[3\]。AGM型电池的效率高于凝胶型电池，其份额占VRLA市场的85%。

铅酸电池的创新历来由市场驱动，主要来自终端用户应用。这也解释了为何存在种类繁多的电池产品、规格和结构设计。

铅酸电池的正极可以采用管式、平板板栅式或普兰特式（plante）设计，而负极始终采用平板板栅式设计。

表 8.1 展示了最重要的正极设计及其主要性能特性和成本。可以看出，不同类型电极及其性能之间存在显著差异。例如，普兰特电极具有高功率密度，但价格较高且循环寿命较短；相比之下，管式电极的功率密度较低。目前用于VRLA电池的板栅电极与管式电极相比，成本更低、功率密度更高。此外，如“进一步发展”一节所述，双极电极的研发工作仍在持续进行，该电极旨在兼具高性能、更长的循环寿命和更低的价格。

#tabcap("8.1")[铅酸技术所用最重要正极设计的主要性能与成本参数]
#block(width: 100%, breakable: false, above: 0.15em, below: 0.35em)[
  #set text(size: 8.0pt)
  #set par(first-line-indent: 0em, justify: false, leading: 0.56em, spacing: 0.4em)
#table(
  columns: (8.0fr, 6.45fr, 5.0fr, 7.14fr, 5.89fr, 5.89fr),
  stroke: 0.45pt + luma(170),
  inset: (x: 3.0pt, y: 2.3pt),
  align: left + top,
  table.header(table.cell(fill: luma(236))[#align(center)[#strong[电极设计]]], table.cell(fill: luma(236))[#align(center)[#strong[成本]]], table.cell(colspan: 4, fill: luma(236))[#align(center)[#strong[性能]]], [], [], table.cell(fill: luma(236))[#align(center)[#strong[性能分类]]], table.cell(fill: luma(236))[#align(center)[#strong[循环寿命]]], table.cell(fill: luma(236))[#align(center)[#strong[HP（高功率）]]], table.cell(fill: luma(236))[#align(center)[#strong[HE（高能量）]]]),
  table.cell(fill: luma(236))[#align(center)[#strong[Planté]]],
  [很高],
  [高功率],
  [\< 100],
  [+++],
  [+],
  table.cell(fill: luma(236))[#align(center)[#strong[板栅]]],
  [低],
  [低至高],
  [\> 100–1.000],
  [++],
  [+++],
  table.cell(fill: luma(236))[#align(center)[#strong[管式]]],
  [中],
  [中],
  [\> 1.600],
  [+],
  [++],
  table.cell(fill: luma(236))[#align(center)[#strong[双极]]],
  [低（目标）],
  [高],
  [\> 1000（目标）],
  [+++],
  [+++],
  table.cell(fill: luma(236))[#align(center)[#strong[总体范围]]],
  [50–250 €/kWh],
  [],
  [最高 \>1600],
  [\<700 W/kg],
  [\<60 Wh/kg]
)
]
#tabnote[(+) 表示好]
#tabnote[(+++) 非常好]

铅酸电池的主要应用领域如下：

==== 优点

==== 缺点

==== 进一步发展

近年来，铅酸电池在寿命和性能方面经历了许多重要改进。

这些改进包括材料创新，例如在负极中添加新型碳添加剂和膨胀剂以避免负极硫酸盐化，采用新型隔膜材料，以及开发适用于高温环境的更耐腐蚀的合金。这一过程中的突出特点是，这些改进都是针对具体应用量身定制的。这些新设计被称为“先进铅酸电池”，包括双极、铅碳和纯铅薄板技术 \[2\]。

==== 双极铅酸电池

双极和单极设计虽然采用相同的铅基化学体系，但区别在于双极电池中单体电池以三明治结构堆叠，使得一个单体电池的负极板成为下一个单体电池的正极板。将这些单体电池依次堆叠，可以以2 V为增量逐步构建电池的电压。由于单体电池的壁成为单体之间的连接元件，与常规单体电池中的连接方式相比，双极板具有更短的电流路径和更大的表面积。这种结构降低了通常由单体电池内阻引起的功率损耗。在堆叠体的两端，单块极板分别充当最终的负极和正极。这种结构由于极板数量更少且无需汇流排来连接各单体电池，从而减轻了重量。最终结果是获得了一种功率高于常规单极铅基电池的电池设计。

直到不久前，制约双极铅酸电池商业化的主要问题在于缺乏轻质、廉价且耐腐蚀的双极板材料，以及将每个单体电池妥善密封以防止电解液泄漏的技术。

结构上的优点如下：

铅酸电池技术拥有成熟的循环经济体系。铅基电池在寿命终结时会被收集用于回收。在欧盟内部，几乎100%的铅基电池都会被回收，并在闭环体系中以超过80%的高回收效率进行再利用 \[20\]。欧盟铅基电池市场主要由再生材料供应，对原生铅储量的需求较低。

== 8.3 锂离子技术

由于锂相对于氢的标准电极电位最低，为−3.05 V，锂离子电池相比铅酸或镍基等其他广泛使用的技术，能够实现更高的重量能量密度和体积能量密度。

在过去几十年中，锂离子电池凭借其更高的能量密度（80 Wh/kg 对比最高约300 Wh/kg），在便携式和出行应用领域取代了镍氢电池。

目前，预计到2030年锂离子电池的市场增长将超过3 TWh，其中高达85–90%将主要服务于电动出行和储能市场 \[20\]。

得益于标准化和大规模生产，市场的高速增长很可能使每千瓦时的成本降低。

由于正极和负极材料可能存在多种组合，由此产生的锂离子电池表现出适合不同应用类型的特定且独特的性能特性。开发适用于工业和汽车应用的锂离子技术，在材料研究工艺、生产、开发、回收、安全和运输方面仍然是一项挑战 \[4\]。

典型的正极活性材料如下：

电动出行领域最相关的正极材料是NMC材料，目前正对其进行进一步开发，以满足对更高能量密度的主要需求，从而实现更长的续航里程。这导致镍钴锰氧化物（NMC）材料从NMC 111发展到NMC 811，镍含量增加、钴含量降低。通常，这些NMC材料与高容量的负极材料配合使用（图 8.1）。

#figimg("8.1", [最相关的锂离子及后锂电池技术的重量能量密度和体积能量密度], "/figures/fig8.1.png", width: 16.2cm)

表 8.2 和图 8.1 展示了最相关的负极/正极组合的性能和成本参数。

#tabcap("8.2")[NMC 电池最相关负极/正极组合的成本与性能数据]
#block(width: 100%, breakable: false, above: 0.15em, below: 0.35em)[
  #set text(size: 8.4pt)
  #set par(first-line-indent: 0em, justify: false, leading: 0.56em, spacing: 0.4em)
#table(
  columns: (7.58fr, 6.12fr, 7.12fr, 7.63fr, 6.65fr),
  stroke: 0.45pt + luma(170),
  inset: (x: 3.4pt, y: 2.7pt),
  align: left + top,
  table.header(table.cell(fill: luma(236))[#align(center)[#strong[代际]]], table.cell(fill: luma(236))[#align(center)[#strong[2a]]], table.cell(fill: luma(236))[#align(center)[#strong[2b]]], table.cell(fill: luma(236))[#align(center)[#strong[3a]]], table.cell(fill: luma(236))[#align(center)[#strong[3b]]]),
  table.cell(fill: luma(236))[#align(center)[#strong[正极]]],
  [NMC 111],
  [NMC 523–622],
  [NMC 622],
  [NMC 811],
  table.cell(fill: luma(236))[#align(center)[#strong[负极]]],
  [100% C],
  [100% C],
  [C + Si（5–10%）],
  [Si/C 复合材料],
  table.cell(fill: luma(236))[#align(center)[#strong[重量能量密度（Wh/kg）]]],
  [100–170],
  [150–250],
  [180–270],
  [300–350],
  table.cell(fill: luma(236))[#align(center)[#strong[体积能量密度（Wh/l）]]],
  [420–700],
  [520–800],
  [700–970],
  [850–1000],
  table.cell(fill: luma(236))[#align(center)[#strong[成本（€/kWh）]]],
  [100–110],
  [90–100],
  [85–95],
  [65–95]
)
]

电解质通常为有机溶剂中的 LiPF6，并添加各类添加剂以改善某些性能。研发方向之一是能够耐受更高电压、从而实现更高能量密度的电解质。

取决于活性材料组合的不同，某些优缺点会变得或多或少地明显。

==== 优点

==== 缺点

== 8.4 后锂离子电池技术

为应对对高能效、环境可持续储能日益增长的需求，研究人员正在寻找传统锂离子电池的替代方案。这一探索的动因不仅在于提升能量效率，还在于解决当前电池技术对生态和社会的影响。一个关键挑战是开发既耐用稳定、又具备高能量密度和快速充放电能力的电极。

为应对这些挑战，相关研究正聚焦于比传统锂源更丰富、更环保的材料。

基于替代材料的后锂电池技术的探索，既带来挑战，也提供了独特的机遇。

=== 8.4.1 锂全固态电池技术

==== 固态电池的结构

锂固态电池的电化学体系与锂离子电池相似，主要区别在于至少电解质为固态。

全固态电池通常被认为是未来能够实现更高能量的一类电池（见表 8.3 和图 8.2）。而实际的能量提升只有通过用金属锂负极取代石墨才能实现。

#tabcap("8.3")[最主要的后锂离子电池与钠离子电池技术的成本与性能数据]
#block(width: 100%, breakable: false, above: 0.15em, below: 0.35em)[
  #set text(size: 8.4pt)
  #set par(first-line-indent: 0em, justify: false, leading: 0.56em, spacing: 0.4em)
#table(
  columns: (7.99fr, 6.56fr, 6.22fr, 6.08fr, 7.85fr),
  stroke: 0.45pt + luma(170),
  inset: (x: 3.4pt, y: 2.7pt),
  align: left + top,
  table.header([], table.cell(fill: luma(236))[#align(center)[#strong[Li-SSB]]], table.cell(fill: luma(236))[#align(center)[#strong[锂空气电池]]], table.cell(fill: luma(236))[#align(center)[#strong[LiS]]], table.cell(fill: luma(236))[#align(center)[#strong[钠离子电池 RT#super[a]]]]),
  table.cell(fill: luma(236))[#align(center)[#strong[重量能量密度（Wh/kg）]]],
  [280–500],
  [500–800],
  [180–270],
  [90–160 (200)],
  table.cell(fill: luma(236))[#align(center)[#strong[体积能量密度（Wh/l）]]],
  [500–1150],
  [700–850],
  [300–450],
  [215–280],
  table.cell(fill: luma(236))[#align(center)[#strong[成本（€/kWh）]]],
  [尚无商业化产品],
  [尚无商业化产品],
  [尚无商业化产品],
  [40–65]
)
]
#tabnote[#super[a]Adelhelm \[17\]]

#figimg("8.2", [不同电池技术的质量能量密度与体积能量密度], "/figures/fig8.2.png", width: 16.2cm)

固态电池采用由固体材料制成的电解质来替代常用的液态电解质。就全固态电池而言，电极也由固体材料制成 \[5\]。

目前市场上已有固/液混合电芯，它们也被描述为某种类型的固态体系。

SSB 电芯的主要组成部分是负极和正极活性材料以及固体电解质。多种材料都适用于 SSB。

==== 负极活性材料

为实现高能量密度，最有前景的负极活性材料是锂金属和硅。其中锂金属负极被认为最具前景，因为它能在负极侧实现尽可能最高的能量密度。

==== 正极活性材料

不久之后，富镍层状氧化物（NMC、NCA）和磷酸铁锂（LFP）将成为最有可能占主导地位的正极活性材料。这些材料已在最先进的 LIB 中普遍使用。

==== 电解质

对于固态电池，部分固体电解质有可能被纳入电极之中。未来固态电池的主要优点是电芯的能量密度将显著提升，同时由于电解质可燃性较弱，火灾风险也会降低。

与锂离子电芯相比，固态技术无法实现高功率密度。其原因通常是正极与固体电解质相界面处的高 Li⁺ 接触电阻。

固态电芯的开发同时采用聚合物固体电解质和无机固体电解质。无机电解质可分为硫化物和氧化物固体电解质两类。

固态电芯的比能量/能量密度可通过以下方式提升：

与液态电解质锂离子电池相比，固态电池的优点如下：

与液态电解质电芯相比，固态电芯的缺点如下：

此外，由于电解质不可燃（至少陶瓷电解质如此）且耐温性更高，模组/电池包中与安全相关的部件可以减少，从而实现电池系统体积/质量的降低。

=== 8.4.2 锂硫电池

锂硫电池代表了一种新型电池，有望以适中的成本实现高质量能量密度（见表 8.3 和图 8.2）。

==== 设计

锂硫电池通常采用由硫和碳构成的正极以及锂金属负极，以充分利用硫正极的高比容量 \[6\]。

目前，也有采用液态多硫化物溶液替代固态硫电极的方案。这一想法并不新颖，早在 1975 年就已发表。

==== 挑战与机遇

常见锂离子电芯的正极材料是电池中最昂贵的组成部分（占电芯成本的 20% 以上），其中含有钴和镍。两者都是稀缺原材料，在电池大规模生产时其成本往往趋于上升而非下降。在锂硫电池中，这一成本项被消除，有望节省 20% 以上的成本，因为硫非常廉价且供应量大。干法电极制造工艺也可进一步降低生产成本。

其约 2500 Wh/kg 的理论质量能量密度几乎是传统锂离子电池的十倍。

然而，锂硫电池在体积能量密度方面存在劣势。未来的应用场景可能是电池轻量化比体积更重要的场合，例如四旋翼飞行器、飞机和船舶。这些似乎是锂硫电池更为现实的应用。

锂硫电池的循环稳定性（即使用寿命）目前仍很低（限于 200 次循环以内）。预商业化生产的电芯在 350 Wh/kg 的能量密度下仅能实现约 100 次循环。不过，在实验室规模上已实现寿命显著更长、达数千次循环的电芯。

==== 优点

==== 缺点

硫（即正极活性材料）成本低廉且储量丰富，使得锂硫电池比锂离子电池更具吸引力，因为后者在正极制造中需要使用钴和镍等关键材料。锂硫电池因其高能量密度、低成本以及硫的天然丰度而前景可观。

=== 8.4.3 锂空气电池技术

锂空气电池在高效储能应用方面具有巨大潜力，有助于解决未来的能源与环境问题。其极高的理论能量密度具有吸引力，但仍存在各种技术限制有待克服。锂空气电池的性能主要由在正极表面发生的电化学反应决定 \[7\]。各种碳材料及其作为锂空气电池正极材料的适用性受到广泛关注，这是由于它们具有高比表面积和多孔性、轻质以及低生产成本。

在金属空气电池这一类别中，尤其是对锂空气电池的研发开展了大量研究。由于锂是所有金属中电化学电位最高的，这些电池在理论上可实现的所有金属空气系统中提供了远高于其他系统的能量密度 \[8, 18\]。与当前最先进水平相比，希望在实际应用中实现约为其十倍的能量密度，以使基于此类电池的电动汽车续航里程与今天的汽油车相竞争。

然而，这可能需要大量额外的技术和电子设备（例如用于净化空气），这些设备所占的重量和空间会将理论能量密度降低到如此程度，以至于这些电池几乎不比更先进的锂离子电池具有优势。例如，锂空气系统的理论材料能量密度可达 3450 Wh/kg，但如果考虑整个外围系统，可能的能量密度会降低到约 1000 Wh/kg。目前可用的一次性电池的能量密度约为 800 Wh/kg.1.

当前的主要挑战在于实现可接受数量的充电循环，并降低充放电过程中的电压损失。

=== 8.4.4 钠离子室温技术

与当前最先进的高温钠电池相比，即将推出的新型钠离子电池技术在室温下运行。钠离子电池的工作原理与锂离子电池类似。钠离子也在正极和负极之间往返穿梭，以储存和释放能量 \[16\]。

钠在全球范围内的分布显著更均匀，且正极中不含钴和镍等关键原材料，这使得钠系统相比锂离子系统实现了成本降低和环境影响减小 \[15\]。由于与现有锂离子电池在技术上的相似性，钠离子电池的工业化进程可以加速。一个显著的优势是，钠离子电池可以使用与锂离子电池相同的生产设施制造。

对于正极材料——钠离子电池最重要的部分——普鲁士蓝类似物、层状金属氧化物和 NASICON（钠（Na）超离子导体）在不同方面各有优势。基于潜在应用场景的最关键指标是更高的能量密度、更长的使用寿命和更好的低温性能。总体而言，钠电池的成本和安全优势将逐渐凸显。因此，钠离子电池很可能被用于不同的汽车和工业应用。

迄今为止，该技术尚未完全成熟，仍需在实际应用中进行测试。安全问题也尚未得到明确评估，尤其是考虑到在潜在的钠沉积场景中钠的熔点较低。人们认为其低温性能优于锂离子电池。

== 8.5 镍基电池

以镍氢氧化物作为正极材料的碱性电池属于主流电池系统。

该技术最重要的代表是镍镉（NiCd）、镍金属氢化物（NiMh）以及镍锌（NiZn）和镍铁（NiFe）系统。在过去的几十年里，只有 NiCd 和 NiMH 技术在便携式、汽车和工业应用中发挥了重要作用。因此，以下仅讨论 NiCd 和 NiMH 系统的成本和性能。

可以指出，NiCd 和 NiMh 都在当前市场中不占重要地位，仅在小范围内专门用于细分应用。

由于这些系统的性能和成本，可以假设它们将在 2030 年前被其他技术（如锂离子）所取代。

=== 8.5.1 镍镉电池

镍镉电池在过去发挥了重要作用，在某些应用中与铅酸电池竞争。

非常可靠的 NiCd 电池系统的一般优势包括更高的能量密度、更强的耐用性以及高深放电循环寿命——即使在低温下与铅酸电池相比也是如此。

NiCd 系统的电极分为五种类型：袋式电极、烧结电极、塑料粘结电极、镍泡沫电极和纤维电极 \[9\]。

表 8.4 列出了这些电极的关键性能和成本。袋式板电极以其相对较厚的电极为特征，主要用于需要低至中等性能的应用。它一直是不间断电源（UPS）和铁路机车车辆应急电源系统等待机应用的首选。另一方面，烧结电极专为可提供显著功率输出的高功率电池设计。然而，烧结结构在充放电循环过程中会承受机械应力，这可能会影响系统的整体耐用性和寿命。此外，与其他替代方案相比，该技术的成本更高。尽管存在这些局限性，该储能系统仍被应用于航空航天、军事、铁路和车辆等要求高性能和可靠性的严苛领域。

#tabcap("8.4")[最主要的镍镉电池电极设计的成本与性能数据]
#block(width: 100%, breakable: false, above: 0.15em, below: 0.35em)[
  #set text(size: 8.0pt)
  #set par(first-line-indent: 0em, justify: false, leading: 0.56em, spacing: 0.4em)
#table(
  columns: (5.0fr, 6.66fr, 5.0fr, 6.29fr, 6.63fr, 6.41fr),
  stroke: 0.45pt + luma(170),
  inset: (x: 3.0pt, y: 2.3pt),
  align: left + top,
  table.header(table.cell(fill: luma(236))[#align(center)[#strong[电极设计]]], table.cell(fill: luma(236))[#align(center)[#strong[成本]]], table.cell(colspan: 4, fill: luma(236))[#align(center)[#strong[性能]]], [], [], table.cell(fill: luma(236))[#align(center)[#strong[性能分类]]], table.cell(fill: luma(236))[#align(center)[#strong[循环寿命]]], table.cell(fill: luma(236))[#align(center)[#strong[HP（高功率）]]], table.cell(fill: luma(236))[#align(center)[#strong[HE（高能量）]]]),
  table.cell(fill: luma(236))[#align(center)[#strong[袋式极板]]],
  [低],
  [低],
  [\< 1.000],
  [−],
  [+],
  table.cell(fill: luma(236))[#align(center)[#strong[烧结式]]],
  [高],
  [高],
  [\> 2.500],
  [+++],
  [+++],
  table.cell(fill: luma(236))[#align(center)[#strong[纤维式]]],
  [中至高],
  [中至高],
  [\> 3.500],
  [++],
  [++],
  table.cell(fill: luma(236))[#align(center)[#strong[泡沫式]]],
  [中至高],
  [高],
  [\> 2.500],
  [++],
  [+++],
  table.cell(fill: luma(236))[#align(center)[#strong[总成本范围]]],
  [300–450 €/kWh],
  [],
  [最高 \>3500],
  [200–500 W/kg],
  [25–60 Wh/kg]
)
]
#tabnote[(+) 表示良好]
#tabnote[(+++) 表示非常好]

纤维电极通过相应调整电极厚度，可制造高功率和高能量电池。这些电池具有长寿命，因为它们能够补偿循环过程中活性材料的体积变化，从而防止活性材料脱落。它们还具有快速充电能力，便于快速补充能量。这种多功能系统可应用于多个领域，包括铁路机车车辆和自动导引车（AGV）等待机和移动应用。此外，它适用于航空航天和航天飞行应用，在这些应用中高性能、耐用性和可靠性至关重要。

泡沫技术于 20 世纪 80 年代末出现，旨在满足需要更高体积和比能量的能量电池的需求。与烧结技术不同，烧结技术仅允许电极体积的最大 50% 用于活性材料负载，泡沫方法则采用金属镍基底。电极结构通过对聚氨酯泡沫进行电解镍镀层形成，随后在还原性气氛中于高温条件下去除有机芯材。所得各向同性网格状基底具有极高的孔隙率，超过 95%。因此，用于活性材料负载的可用孔隙率比烧结基底增加了约 30%。总体而言，该技术提供了更高的活性材料利用率，并提供更高的孔隙率以提高能量容量，满足更高体积和比能量电池的要求。

镍镉电池的电池设计为棱柱形或螺旋绕制，浸没式或免维护阀控式。

镍镉电池自 20 世纪 50 年代以来一直被制造为免维护、密封式电池系统。

自 2009 年 12 月以来，欧盟仅允许将新的含镉电池用于少数应用，并且必须确保电池在寿命结束时被回收。少数例外情况是用于应急或报警系统的便携式电池，包括应急照明和医疗设备，以及某些工业应用。

由于镉是一种有害重金属并已被禁止用于许多应用，NiCd 电池系统已成为环境相关讨论的主题。这导致 NiCd 在许多应用中被 NiMh 技术所取代。

==== 优点

==== 缺点

=== 8.5.2 镍金属氢化物电池（NiMH）

自20世纪90年代以来，便携式设备消费市场中的镍镉电池已被镍氢电池取代。其原因在于镍氢电池可实现更高的储能能力，以及人们对镉作为环境有害物质的普遍担忧。镍氢电池与镍镉电池相似的单体电压（1.2 V/单体）有利于镍镉技术被镍氢技术轻松替代 \[10\]。

镍氢体系是在20世纪80年代为高能耗电子设备而开发的。在20世纪90年代，镍氢电池是便携式设备的主导电化学储能体系，并于90年代中期被锂离子电池体系取代。锂离子技术展现出更高的质量能量密度和体积能量密度，这对先进的便携式设备至关重要。镍氢电池发挥过非常重要作用的另一个主要应用是二十一世纪初首批混合动力电动汽车的推出。尤其是镍氢电池体系的高功率性能，是其对汽车应用的最大吸引力。

镍氢电池中电极及其他部件的基本技术与为多种应用开发的镍镉电池所用技术非常相似。

镍氢电池首选的电极类型是烧结式电极和泡沫式电极。

镍氢电池实现了两种主要设计：圆柱形和方形。

==== 优点

==== 缺点

== 8.6 钠基电池

=== 8.6.1 高温钠电池

高温钠电池由液态电极和固体电解质（通常为离子导电（如 Na+）陶瓷）构成。这类电池需要相对较高的工作温度（\>300 °C），以使钠基电极保持液态并提高固体电解质的电导率。

主流技术是钠-氯化镍（NaNiCl）电池和钠-硫电池（NaS）。

NaNiCl 和 NaS 电池的使用寿命约为 4500 次循环，效率为 75–86%。若充放电之间间隔时间较长，则必须考虑为维持电池温度所需加热带来的热损失。通过在保温方面采取相应措施，可在一定程度上影响这一损失。

==== 8.6.1.1 钠-氯化镍电池

钠-氯化镍 ZEBRA 电池于 1985 年在南非开发。ZEBRA 一词代表 Zeolite Applied to Battery Research Africa（南非沸石电池研究）。其正极主要由多孔镍基体构成，作为载有氯化镍（NiCl₂）的导电体，并浸渍氯化铝钠（NaAlCl₄）。负极由钠制成 \[11\]。

陶瓷 β-氧化铝用作隔膜和电解质，它允许钠离子通过，但不允许电子在负极与正极之间通过。此类电池的工作温度介于 270 °C 至 350 °C 之间，使电极（活性物质）处于液态（熔融态），同时陶瓷隔膜对钠离子实现高电导率 \[12\]。单体电池的比能约为 120 Wh/kg，标称电压为 2.3 V 至 2.6 V。相对于钠-硫电池的优势在于其反向结构——液态钠位于外侧，从而可以使用廉价的矩形钢壳代替圆柱形镍容器。其装配也得以简化，因为电池材料可以以未充电状态（氯化钠和镍）使用，带电的活性物质仅在首次充电循环中生成。钠-氯化镍电池过去曾用于小批量电动汽车车队以及固定式储能应用。

==== 8.6.1.2 钠-硫电池

这种单体电池由熔融钠制成的负极和浸渍液态硫的石墨织物制成的正极构成，后者采用石墨织物是为了实现导电，因为硫是绝缘体。与 NaNiCl 电池一样，固体电解质 β-氧化铝被用作电解质，其在约 300 °C 以上对 Na+ 离子具有导电性。最佳温度范围为 300 °C 至 340 °C。放电过程中，带正电的钠离子从液态钠进入固体电解质并释放电子。钠离子迁移通过电解质到达正极，在那里形成多硫化钠。单体电压为 2 V。充电时该过程反向进行。

钠-硫电池的一大优势是其单体电池内阻几乎与荷电状态无关。只有在充电接近结束时内阻才会急剧上升，因为电解质中钠离子减少。在正常运行中，所需的工作温度由单体电池自身的耗散功率维持；在待机运行时，则由附加电加热器实现，这会增加电池自身的能耗。

这种电池的一个优点是日历寿命超过 15 年 \[13\]。该技术自 2002 年起已实现商业化，主要用于超过 1 MWh 能量的大型储能 \[14\]。

== 8.7 氧化还原液流电池

氧化还原液流电池自20世纪70年代以来一直在开发中。20世纪80年代开发的钒氧化还原液流电池被认为是研究最充分的氧化还原液流电池体系。

目前的研究工作主要集中在降低设备与维护成本、寻找具有更高能量密度的新电解质体系、为提高性能而进行的电极优化、为降低维护成本而开展的隔膜开发以及电气系统开发。

在氧化还原液流电池中，电解质储存于外部储罐的两个回路中，而电化学反应则在“功率电堆”（反向燃料电池）中进行。与其他电池技术不同，氧化还原液流电池因此允许功率与能量容量独立扩展，使其适用于广泛的固定式应用 \[8, 18\]。

液流电池作为固定式储能主要适用于工业应用（备用电源、负荷管理）、配电网层面（MW 和 MWh 量级、电网管理）以及离网应用和微电网（kW 和 kWh 量级、长期储能）。

这种电池的一个特点是功率（反应器尺寸）可以独立于容量（电解质体积）进行扩展，因为电活性物质（电解质）可以储存在外部储罐中 \[19\]。

寿命。

VRFB（钒氧化还原液流电池）的预期寿命一般为 20 年，前提是建立了温度控制（防止沉淀）和定期对电解质进行内部再初始化（这是当前的技术水平）。

电解质占钒氧化还原液流电池资本成本的很大一部分，由于可以再加工处理，其寿命是无限的。

钒氧化还原液流电池被认为具有无限寿命，因为不存在典型电池体系中的经典老化机制。

迄今为止，文献中已描述了 50 多种不同的液流电池体系，其中只有少数已商业化或正处于商业化阶段。

目前最主要的体系如下：

==== 优点

==== 缺点

== 8.8 结论

选择合适的电化学储能体系需要考虑多种性能因素，如能量密度和功率密度、循环寿命、设计寿命、效率和自放电。然而，储能体系与特定应用需求的兼容性是其选择中最关键的因素。此外，投资成本、总拥有成本、系统安全性、可靠性和可持续性等因素近年来也日益重要，尤其是随着新《欧盟电池法规》的出台 \[21\]。

铅基和镍基体系等传统技术多年来经历了持续的面向应用的开发。这些开发的重点是调整设计（包括外部尺寸、形状和内部电化学设计）以满足特定的电化学要求，例如牵引应用所需的高循环寿命，或 UPS 应用中为保持电荷而优化的设计寿命。表 8.5 概述中所列这些体系的性能数据范围，正是通过相应的内部设计在各种领域实现高性能或满足高能量需求的结果。

#tabcap("8.5")[最重要电池技术的主要性能与成本参数]
#block(width: 100%, breakable: false, above: 0.15em, below: 0.35em)[
  #set text(size: 6.9pt)
  #set par(first-line-indent: 0em, justify: false, leading: 0.56em, spacing: 0.4em)
#table(
  columns: (10.31fr, 8.34fr, 9.0fr, 8.7fr, 9.14fr, 9.14fr, 9.36fr, 9.47fr, 9.54fr),
  stroke: 0.45pt + luma(170),
  inset: (x: 2.2pt, y: 1.7pt),
  align: left + top,
  table.header([], table.cell(fill: luma(236))[#align(center)[#strong[铅酸]]], table.cell(fill: luma(236))[#align(center)[#strong[NiCd]]], table.cell(fill: luma(236))[#align(center)[#strong[NiMH]]], table.cell(fill: luma(236))[#align(center)[#strong[Li-ion NMC]]], table.cell(fill: luma(236))[#align(center)[#strong[Li-ion LFP]]], table.cell(fill: luma(236))[#align(center)[#strong[NaS]]], table.cell(fill: luma(236))[#align(center)[#strong[NaNiCl]]], table.cell(fill: luma(236))[#align(center)[#strong[VRFB]]]),
  table.cell(fill: luma(236))[#align(center)[#strong[质量能量密度（Wh/kg）]]],
  [20–60],
  [25–60],
  [60–80],
  [170–280],
  [100–190],
  [100–120],
  [100–150],
  [20–25],
  table.cell(fill: luma(236))[#align(center)[#strong[比功率（W/kg）]]],
  [75–700],
  [200–500],
  [200–1000],
  [200–2000],
  [200–1000],
  [60–100],
  [100–300],
  [5–15],
  table.cell(fill: luma(236))[#align(center)[#strong[体积能量密度（Wh/l）]]],
  [30–100],
  [120–300],
  [140–300],
  [220–580],
  [140–350],
  [130–140],
  [130–165],
  [15–20],
  table.cell(fill: luma(236))[#align(center)[#strong[100% 荷电状态下的开路电压（V/单体电池）]]],
  [2.12],
  [1.3],
  [1.3],
  [3.7],
  [3.2],
  [2.08],
  [2.58],
  [1.3],
  table.cell(fill: luma(236))[#align(center)[#strong[等效满循环次数]]],
  [500–2000（80% DoD）],
  [1000–3500（100% DoD）],
  [2000–4000（80% DoD）],
  [1500–3500（100% DoD）],
  [2000–5000（100% DoD）],
  [2000–10,000（100% DoD）],
  [2000–10,000（100% DoD）],
  [10,000–16,000（100% DoD）],
  table.cell(fill: luma(236))[#align(center)[#strong[充电时间]]],
  [数小时],
  [数分钟至数小时],
  [数分钟至数小时],
  [数分钟至数小时],
  [数分钟至数小时],
  [数小时],
  [数小时],
  [数小时],
  table.cell(fill: luma(236))[#align(center)[#strong[能量效率（%）]]],
  [75–90],
  [75–85],
  [75–85],
  [90–95],
  [90–95],
  [75–85],
  [75–90],
  [70–75],
  table.cell(fill: luma(236))[#align(center)[#strong[工作温度范围（°C）]]],
  [−25 至 +50],
  [−40 至 +60],
  [−20 至 +50],
  [−20 至 +55],
  [−20 至 +55],
  [−20 至 +60],
  [−40 至 +80],
  [−10 至 +60],
  table.cell(fill: luma(236))[#align(center)[#strong[成本（€/kWh）]]],
  [50–250],
  [300–450],
  [750],
  [130],
  [120],
  [400–600],
  [550–750],
  [600]
)
]

通常，人们比较的是如图 8.2 所示的功率密度与能量密度，或单位能量的成本。然而，这种做法可能产生误导。例如，在基于单位能量含量成本（€/kWh）比较不同系统时，常犯一个错误，因为在许多应用场景中，单位所需功率的成本（€/kW）才更具相关性。高性能电池系统由于其内部设计，按能量含量（€/kWh）计算通常更为昂贵。

此外，对许多应用而言，基于能量吞吐量（循环寿命）来考虑成本意义不大，尤其是当此类系统用作应急电源的备用系统时。

电动汽车（EV）应用中锂离子电池的进展就是一个典型例子。锂离子电池经历了重大发展，以满足电动汽车行业的特定需求。该技术最初用于消费电子产品，随后经过针对性调整，并通过车队试验加以验证，以应对电动汽车的要求。这些试验强调了在电动汽车可接受较低循环寿命（通常为 1000 至 1500 次能量吞吐）的前提下，最大化能量密度的重要性。

相比之下，固定式大规模储能应用需要超过 6000 次能量吞吐的寿命周期，以及长达 20 年的设计寿命。这些要求远高于电动汽车，凸显了不同应用在电池寿命和可靠性方面需求的差异。

面向电动出行应用的锂离子电池的开发表明，需要针对特定应用进行开发，以满足不同应用的独特需求。这一例子突出了定制电池技术以满足特定需求的重要性，正如电动汽车用锂离子电池的发展历程所示。类似地，钠离子电池（RT，室温）等新兴技术预计也将经历类似的发展过程，其特性和性能将被优化，以应对各种应用的特定需求。这种方法确保未来的储能解决方案实现定制化和高效率，与不同行业和领域的多样化需求相契合。

总之，由于出行领域的电气化和可再生能源的并网，对电化学储能系统的需求正在增长。没有一种放之四海而皆准的电池系统能适用于所有应用。市场和应用表明，未来将需要多种不同的主流和新兴储能系统。

因此，在为特定应用选择最优储能系统时，必须仔细考虑该应用的特定要求，以便为给定应用选择最优且可持续的系统。

== 参考文献

#refitem(1, [Bode H (1977) Lead-acid batteries. Wiley, New York])
#refitem(2, [Garche J, Dyer CK (2009) Encyclopedia of electrochemical power sources. Academic Press, Amsterdam, Boston, imprint of Elsevier])
#refitem(3, [Berndt D (1993) Maintenance-free batteries: lead-acid, nickel/ cadmium, nickel/ hydride: a handbook of battery technology. Wiley, New York])
#refitem(4, [Korthauer R (2013) Handbuch Lithium-Ionen-Batterien. Springer Berlin Heidelberg Imprint Springer Vieweg, Berlin, Heidelberg https://doi.org/10.1007/978-3-642-30653-2])
#refitem(5, [Li C et al (2021) An advance review of solid-state battery: challenges, progress and prospects. Sustain Mater Technol 29:e00297. https://doi.org/10.1016/j.susmat.2021.e00297])
#refitem(6, [Chen L, Shaw LL (2014) Recent advances in lithium–sulfur batteries. J Power Sources 267:770–783. https://doi.org/10.1016/j.jpowsour.2014.05.111])
#refitem(7, [Imanishi N, Bruce P, Luntz AC (2014) The lithium air battery: fundamentals. Springer, New York https://doi.org/10.1007/978-1-4899-8062-5])
#refitem(8, [Kurzweil P (2015a) Hochenergiebatterien nach Lithium-Ion. In: Kurzweil P, Dietlmeier OK (eds) Elektrochemische Speicher. Springer Fachmedien Wiesbaden, Wiesbaden, pp 291–341. https://doi.org/10.1007/978-3-658-10900-4\_5])
#refitem(9, [Wang L et al (2022) A critical review on nickel-based cathodes in rechargeable batteries. Int J Miner Metall Mater 29(5):925–941. https://doi.org/10.1007/s12613-022-2446-z])
#refitem(10, [Furukawa N (1994) Development and commercialization of nickel-metal hydride secondary batteries. J Power Sources 51(1–2):45–59. https://doi.org/10.1016/0378-7753(94)01928-2])
#refitem(11, [Böhm H, Bull RN, Prassek A (2014) ZEBRA’s response to the new EUCAR/USABC abuse test procedures. Electric Vehicle Symphosium 15:1998])
#refitem(12, [Sudworth JL (1994) Zebra batteries. J Power Sources 51(1–2):105–114. https://doi.org/10.1016/0378-7753(94)01967-3])
#refitem(13, [Möller K-C (2013) Übersicht über die Speichersysteme/Batteriesysteme. In: Korthauer R (ed) Handbuch Lithium-Ionen-Batterien. Springer Berlin Heidelberg, Berlin, Heidelberg, pp 3–9. https://doi.org/10.1007/978-3-642-30653-2\_1])
#refitem(14, [Hueso KB, Armand M, Rojo T (2013) High temperature sodium batteries: status, challenges and future trends. Energy Environ Sci 6(3):734. https://doi.org/10.1039/c3ee24086j])
#refitem(15, [Vaalma C et al (2018) A cost and resource analysis of sodium-ion batteries. Nat Rev Mater 3(4):18013. https://doi.org/10.1038/natrevmats.2018.13])
#refitem(16, [Titirici M-M, Adelhelm P, Hu YS (eds) (2023) Sodium-ion batteries: materials, characterization, and technology. Wiley-VCH, Weinheim])
#refitem(17, [Adelhelm P (2023) ‘Na-ion batteries: materials and state-of-art’, in AABC 2023. Humboldt-University Berlin, Mainz])
#refitem(18, [Kurzweil P (2015b) Redox-flow-Batterien. In: Kurzweil P, Dietlmeier OK (eds) Elektrochemische Speicher. Springer Fachmedien Wiesbaden, Wiesbaden, pp 343–362. https://doi.org/10.1007/978-3-658-10900-4\_6])
#refitem(19, [Pletcher D, Walsh FC, Wills RGA (2009) Flow-batteries. In: Garche J, Dyer CK (eds) Encyclopedia of electrochemical power sources. Elsevier: Academic Press, Amsterdam, Boston, pp 745–749 https://doi.org/10.1016/B978-044452745-5.00150-7])
#refitem(20, [EUROBAT (2022) White paper: battery innovation roadmap 2030 – version 2.0. Association of European Automotive and Industrial Battery Manufacturers, Brussels, Belgium])
#refitem(21, [European Commission (2023) Proposal for a Regulation of the European Parliament and of the Council on circularity requirements for vehicle design and on management of end-of-life vehicles, amending Regulations (EU) 2018/858 and 2019/1020 and repealing Directives 2000/53/EC and 2005/64/EC, Brussels, Belgium])
