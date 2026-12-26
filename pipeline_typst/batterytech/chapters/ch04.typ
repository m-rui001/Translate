#import "../template.typ": *

= 第 4 章　除电池之外的储能技术概述
#chapmeta([Eva Schischke, Anna Grevé, Ulrike Ehrenstein, Christian Doetsch], [德国奥博豪森 Fraunhofer 环境、安全与能源技术 UMSICHT 研究所；德国奥博豪森 Fraunhofer UMSICHT 研究所], [储能；电力整合；非电池技术；Power-to-X；生态足迹])


== 4.1 引言

储能系统按其储能介质类型分为机械、电气、电化学、化学和热能储能系统。机械储能系统主要由抽水蓄能、空气储能和飞轮储能系统组成。

电气储能系统直接将电能储存在超级电容器和超导磁能储能装置中。电化学储能通常被称为电池，包括铅酸、锂离子、钠硫以及氧化还原液流电池。化学和热能储能系统包括例如氢、合成燃料和温水。除了其他储能系统外，它们还通过实现部门耦合而成为能源转型的基本要素。

建立部门耦合概念以及此外的 power-to-X 概念的核心要点，在于可再生能源电力对能源转型的重要性以及将这种电力整合到各经济部门的需求。Power-to-X 技术是能够实现这种整合的技术，除了储能外还包括材料利用路径。它们可按其概念分为例如 power-to-power、power-to-gas、power-to-liquid 或 power-to-heat \[5\]。

就本章所关注的储能技术而言，图 4.1 按储能容量和储存时长对不同储能技术进行了排序。具有高容量和长储存时长的储能系统被称为长期储能，可用于季节性储能或与供热和出行部门的部门耦合。相比之下，具有较低容量和短储存时长的技术被称为短期储能，通常用于短期平衡应用。

#figimg("4.1", [按储能容量和放电时间排序的不同类型储能系统概述], "/figures/fig4.1.png", width: 15.85cm)

电气、机械和电化学储能应用通常指 power-to-power 应用，其功能仍局限于电力部门。这些应用可按能源系统的相应分段进行分组。图 4.2 展示了这些应用的概述。根据应用类型的不同，不同的储能技术更适合提供所需的服务。

#figimg("4.2", [按能源系统相应分段排序的 power-to-power 储能应用概述], "/figures/fig4.2.png", width: 14.65cm)

将电力部门与其他部门（例如热能、工业或交通部门）相连接的电转X（Power-to-X）概念被称为部门耦合。部门耦合是能源转型的重要组成部分，因为它能够对各个部门的脱碳做出决定性贡献 \[35\]。

储能技术的生态足迹涵盖多个方面。从摇篮到坟墓（cradle-to-grave）的视角来看，存在不同的生命周期阶段。首先是生产阶段，它包括生产本身（含所有必要材料）以及建设（含运输过程以及所需的能源和水，以及由此产生的排放和废弃物）。其次是替代措施以及由储能系统自身在运行过程中消耗能量而产生的额外排放。此外，由于储能运行的非理想效率低于 100 %，储存能量还伴随着能量损失。在“寿命终结”阶段，重点在于拆解、分离和处置材料以及回收，包括为此所需的能量消耗和排放 \[14\]。尤其是各过程链整体排放的关键取决于上游能源系统（化石或可再生）的排放以及储能系统的往返效率。在以近乎零排放的能源组合下，服务寿命、容量和效率等技术方面因素成为决定性的影响因素 \[22\]。

== 4.2 机械储能：抽水蓄能

=== 4.2.1 工作原理

抽水蓄能（PHES）是最常见的大规模储能系统之一，利用水的势能。在电力过剩时，水被抽入更高的水库（上水库）。在需求时，该过程被逆转，势能在短反应时间内通过发电机转化为电力 \[20\]。

能量密度取决于上下水库之间的高差，范围为 70 至 600 米，对应的能量密度为 200–1600 Wh/m³ \[21\]。

存在两种不同的设计原理：串联式设计和泵涡轮机的使用。在串联式设计中，泵和涡轮机被设计为独立单元，而泵涡轮机既可作为泵也可作为涡轮机运行。抽水蓄能电站主要以高储能容量和快速的运行就绪性为特征。

全球安装的储能容量中超过 96 % 由抽水蓄能系统组成。表 4.1 显示了自 1990 年以来全球抽水蓄能的安装额定功率和容量。

#tabcap("4.1")[全球抽水蓄能系统装机额定功率与额定容量 \[8\]]
#block(width: 100%, breakable: false, above: 0.15em, below: 0.35em)[
  #set text(size: 8.4pt)
  #set par(first-line-indent: 0em, justify: false, leading: 0.56em, spacing: 0.4em)
#table(
  columns: (6.0fr, 7.13fr, 7.44fr),
  stroke: 0.45pt + luma(170),
  inset: (x: 3.4pt, y: 2.7pt),
  align: left + top,
  table.header(table.cell(fill: luma(236))[#align(center)[#strong[年份]]], table.cell(fill: luma(236))[#align(center)[#strong[装机额定功率（MW）]]], table.cell(fill: luma(236))[#align(center)[#strong[装机额定容量（MWh）]]]),
  table.cell(fill: luma(236))[#align(center)[#strong[2020]]],
  [181.041],
  [601.684],
  table.cell(fill: luma(236))[#align(center)[#strong[2010]]],
  [133.348],
  [448.477],
  table.cell(fill: luma(236))[#align(center)[#strong[2000]]],
  [106.841],
  [396.301],
  table.cell(fill: luma(236))[#align(center)[#strong[1990]]],
  [84.989],
  [330.191]
)
]

抽水蓄能系统的储能时长从数小时到数天不等，反应时间在秒级，因此既用于大宗能源服务，也用于辅助服务。

=== 4.2.2 生态足迹

在所有储能系统中，抽水蓄能系统的服务寿命最长，为 50–150 年 \[2\]。由于其设计，它们既不会出现高往返效率的退化，也不会出现容量退化。然而，由于其体积能量密度较低，抽水蓄能电站需要用于储水湖的大面积以及上下水库之间足够高的坡度。实际上，这意味着 PHES 主要部署在具有天然高差的地区。

PHES 建设的主要材料是混凝土#footnote[钢铁生产需要以沙子为原材料，而沙子已成为稀缺资源。然而，它并未列入2020年欧盟关键原材料清单，而该清单是本章评估关键材料的依据。]和钢材。尽管这些材料在生产过程中具有显著的 CO₂ 排放，但它们的长服务寿命使这些排放显得不那么突出。所需材料在全球范围内都可获得，因此没有值得一提的关键性问题。运行和调试主要包括拦河坝建设或连接现有湖泊，可能对当地生态系统造成许多负面后果。尤其是不断变化的水位可能对动植物以及可能的旅游用途产生负面影响。即使在现代设计（如岩溶电站）中，泵、管道或涡轮机几乎不可见，对自然的干预也常常被受影响者持怀疑态度或完全拒绝。因此，“自 20 世纪 70 年代以来，尤其是在欧洲国家，这导致了公众对这些储能设备的接受度持续下降” \[1\]。

由于服务寿命特别长，退役、拆解和回收在 PHES 中处于次要地位。同时，这里安装的对处置具有关键性的材料也很少。

== 4.3 机械储能：压缩空气储能

=== 4.3.1 工作原理

压缩空气储能基于空气的压缩以及在地质地下空腔（例如盐穴）中以约 100 bar 的压力储存。在放电时，压缩空气被释放并膨胀，以驱动燃气轮机发电。由于空气在膨胀过程中会冷却，因此在释放时必须加热。在此，区分了非绝热（diabatic）和绝热（adiabatic）压缩空气储能。

在放电非绝热压缩空气储能（D-CAES）时，释放的空气通过使用天然气或燃料的燃烧进行加热。因此，D-CAES 系统是由天然气燃烧开式循环涡轮机和电力储能系统组成的混合系统。

在绝热压缩空气储能（A-CAES）中，压缩循环中产生的热量通过热能储存（TES）储存。在放电时，储存的热能用于加热释放的空气。压缩机出口温度可达 600 °C 以上。热空气被送入一个为所施加的内部压力设计的 TES，并且足够绝缘以最小化热损失。TES 可以由陶瓷、混凝土或天然岩石材料制成。在这种配置中，不需要额外的燃烧循环。

两座大型 D-CAES 分别于 1978 年和 1991 年在德国汉尔托夫（Huntorf）和美国麦金托什（McIntosh）建成。它们用于一般传统能源系统的能量时间转移和旋转备用。由于非绝热储能系统仍依赖化石燃料，研究自此以来一直集中在 A-CAES 上。首批商业化 A-CAES 于 2020 年在中国和美国投入运行，以支持这些系统中可再生发电的增加。表 4.2 概述了全球压缩空气储能系统的安装额定功率和容量。

#tabcap("4.2")[全球压缩空气储能系统装机额定功率与额定容量 \[8\]]
#block(width: 100%, breakable: false, above: 0.15em, below: 0.35em)[
  #set text(size: 8.4pt)
  #set par(first-line-indent: 0em, justify: false, leading: 0.56em, spacing: 0.4em)
#table(
  columns: (23.12fr, 6.43fr, 6.97fr),
  stroke: 0.45pt + luma(170),
  inset: (x: 3.4pt, y: 2.7pt),
  align: left + top,
  table.header(table.cell(fill: luma(236))[#align(center)[#strong[年份]]], table.cell(fill: luma(236))[#align(center)[#strong[装机额定功率（MW）]]], table.cell(fill: luma(236))[#align(center)[#strong[装机额定容量（MWh）]]]),
  table.cell(fill: luma(236))[#align(center)[#strong[2020]]],
  [1.614],
  [40.087],
  table.cell(fill: luma(236))[#align(center)[#strong[2010]]],
  [400],
  [2.860],
  table.cell(fill: luma(236))[#align(center)[#strong[2000]]],
  [400],
  [2.860],
  table.cell(fill: luma(236))[#align(center)[#strong[1990（虽然 \[8\] 未提及1990年之前建成的任何压缩空气储能（CAES），但德国洪托夫（Huntorf）的CAES电站建于1978年，根据文献 \[30\] 的数据纳入本表）]]],
  [290],
  [560]
)
]

=== 4.3.2 生态足迹

CAES 的机器服务寿命为 30–50 年，仅次于最高值，而盐穴的服务寿命甚至更长。此外，它们既不会出现介质退化也不会出现容量退化。然而，由于其体积能量密度较低，压缩空气储能电站需要用于储存压缩空气的大型、耐压、主要位于地下的容积。这些盐穴主要是通过浸出专门创建的盐穴。由于成本原因，其他类型的储存容积尚未实施。因此，只有存在或可创建盐穴的地区才被考虑用于 CAES。

与 PHES 相比，CAES 对材料（钢材、混凝土）的使用显著降低，主要集中在包含压缩机和涡轮机的机房。#footnote[对于抽水蓄能（PHES）而言，机房所用材料与建造水库所需的材料相比数量很少。] 与 PHES 相比，CAES 组件生产过程中的 CO₂ 排放相对较低。然而，必须注意的是，当盐穴被排空时，必须通过用温水冲洗来处置极高的盐负荷。这可能会通过长管道在建设过程中导致进一步排放，或通过排入河流影响动植物。

在运行过程中，D-CAES 系统额外燃烧天然气产生的 CO₂ 排放占主导地位。可以假设约 98 % 的总 CO₂ 排放发生在运行阶段 \[24\]。具有热储存的现代概念（A-CAES）不需要额外的天然气，因此从排放角度来看显著更具吸引力。两种类型的建设都需要很少的空间，因为系统的大部分位于地下。因此，除了浸出和建设阶段外，CAES 很少被受影响者持怀疑态度或被拒绝。

由于服务寿命特别长，退役、拆解和回收在 CAES 中处于次要地位。同时，使用的对处置具有关键性的材料也很少。

== 4.4 机械储能：飞轮储能

=== 4.4.1 工作原理

飞轮以旋转能的形式储存电能。飞轮由电动机驱动或加速，从而储存能量。可储存的能量取决于转速，因为它与质量转动惯量和角速度的平方成正比。如有需要，动能可通过发电机重新转换为电能。由于轮子的转速在储能和放电时都会变化，因此需要频率转换器将发电机产生的电压适配到电网频率 \[20, 26\]。

在最佳运行条件下，飞轮的效率可达 95 %。为了将相对较高的静态损耗（约为每小时 20 %）尽可能降低——这些损耗主要由轴承和飞轮本身的摩擦引起——飞轮通常在真空腔室中运行。此外，还采用带超导体的磁轴承，其损耗比滚动轴承或滑动轴承显著降低 \[11\]。

飞轮具有快速的放电时间（在秒级），功率密度高达 10,000 W/kg \[20\]。

飞轮储能系统主要用于短时储能应用，持续时间从毫秒到分钟，例如电能质量服务 \[1\]。这也可以从表 4.3 中看出，其中飞轮储能系统的安装额定功率显著高于安装额定容量。

#tabcap("4.3")[全球飞轮储能系统装机额定功率与额定容量 \[8\]]
#block(width: 100%, breakable: false, above: 0.15em, below: 0.35em)[
  #set text(size: 8.4pt)
  #set par(first-line-indent: 0em, justify: false, leading: 0.56em, spacing: 0.4em)
#table(
  columns: (6.0fr, 6.28fr, 6.5fr),
  stroke: 0.45pt + luma(170),
  inset: (x: 3.4pt, y: 2.7pt),
  align: left + top,
  table.header(table.cell(fill: luma(236))[#align(center)[#strong[年份]]], table.cell(fill: luma(236))[#align(center)[#strong[装机额定功率（MW）]]], table.cell(fill: luma(236))[#align(center)[#strong[装机额定容量（MWh）]]]),
  table.cell(fill: luma(236))[#align(center)[#strong[2020]]],
  [972],
  [97],
  table.cell(fill: luma(236))[#align(center)[#strong[2010]]],
  [865],
  [0.2],
  table.cell(fill: luma(236))[#align(center)[#strong[2000]]],
  [0],
  [0]
)
]

=== 4.4.2 生态足迹

与电池储能系统相比，飞轮储能系统在大多数情况下具有超过 20 年的长使用寿命。此外，由于其设计，它们既不会出现往返效率的退化，也不会出现容量的退化。然而，必须在排放平衡中考虑自放电，后者主要源于空气和轴承摩擦。

由于飞轮——与 PHES 和 CAES 不同——不将能量储存在水或空气介质中，而是储存在旋转质量中，因此材料的使用具有相关性。所用材料主要是纤维增强复合材料（例如 CFRP）或钢。从采购角度来看，这些材料应被归类为不太关键，但钢的生产会使平衡中增加 CO₂ 排放，而复合材料的回收非常困难，甚至不可能。从安全角度来看，飞轮必须防止爆裂，因为通常高速旋转的质量具有高风险潜力。这通常通过为飞轮建造防护结构或将飞轮埋入地下来加以考虑。因此，不应预期该技术存在接受度问题 \[1\]。

在运行过程中，由于自放电会产生根本性损耗。对于缓慢旋转的钢制飞轮，这些损耗往往高于复合材料飞轮，但即便如此，与其他储能技术相比也并非可以忽略。因此，运行模式（平均储存期）具有重要意义，即损耗随储存期延长而增加，因此在这种情况下，CO₂ 排放——假设为化石能源混合——在运行期间远高于生产期间 \[24\]。

由于飞轮的使用寿命较长，退役、拆解和回收在飞轮中所起的作用比电池储能小得多。同时，安装的对处置具有关键性的材料几乎没有。对于复合材料飞轮，材料仍然是处置的挑战，而且与钢不同，它们目前还无法回收。

== 4.5 电化学储能：氧化还原液流电池

=== 4.5.1 工作原理

液流电池是一种可充电电池，以两种不同的电解质——一种带正电荷，一种带负电荷——作为储能介质。最常用的电解质系统是钒-钒或铁-铬。该技术最大的优势之一是功率和能量额定值之间的解耦，因为储罐容积和电堆尺寸（活性表面积）可以独立缩放。

电解质储存在外部储罐中，仅在充电和放电时通过两条独立的液压回路泵送到电池单体中。运行时，在阳极和阴极发生氧化和还原过程，将电能在充电时转化为化学能，在放电时再转化回电能。两个半电池由离子选择性膜隔开。由于阳极液和阴极液储存在独立的储罐中，液流电池的自放电率接近于零。此外，由于电池电极不主动参与化学反应，液流电池具有深度放电耐受性 \[12\]。

氧化还原液流电池一直在持续开发，自 2010 年以来已变得更加常用，如表 4.4 所示。其应用范围从私人住宅中的小规模用户侧应用到提供大宗能量和辅助服务。最常见的氧化还原液流电池类型是钒氧化还原液流电池 \[1\]。

#tabcap("4.4")[全球氧化还原液流电池储能系统装机额定功率与额定容量 \[8\]]
#block(width: 100%, breakable: false, above: 0.15em, below: 0.35em)[
  #set text(size: 8.4pt)
  #set par(first-line-indent: 0em, justify: false, leading: 0.56em, spacing: 0.4em)
#table(
  columns: (6.0fr, 6.15fr, 6.76fr),
  stroke: 0.45pt + luma(170),
  inset: (x: 3.4pt, y: 2.7pt),
  align: left + top,
  table.header(table.cell(fill: luma(236))[#align(center)[#strong[年份]]], table.cell(fill: luma(236))[#align(center)[#strong[装机额定功率（MW）]]], table.cell(fill: luma(236))[#align(center)[#strong[装机额定容量（MWh）]]]),
  table.cell(fill: luma(236))[#align(center)[#strong[2020]]],
  [319],
  [1.236],
  table.cell(fill: luma(236))[#align(center)[#strong[2010]]],
  [9],
  [19],
  table.cell(fill: luma(236))[#align(center)[#strong[2000]]],
  [3],
  [0.8]
)
]

与锂离子电池相比，氧化还原液流电池的优势在于储能功率和储能容量的分离，因此可以根据应用分别选择。

=== 4.5.2 生态足迹

从生态评估角度来看，氧化还原液流电池与传统电池在许多方面存在差异。这里的关键点是，能量通常储存在两种液体中，这些液体储存在传统容器中，大多由塑料制成。设计上的决定性优势在于，容量可以根据应用精确适配，而不考虑输出，因此不会因输出或容量过大而造成不必要的材料消耗。

有利的是，主要使用的材料（塑料、铝）几乎没有或仅具有较低的关键性（钒），因为全球有许多处于先进阶段的新勘探项目 \[9, 28, 33\]。然而，必须考虑到，储能介质——与例如抽水蓄能电站不同——是一种昂贵的可回收材料，而且钒（最常用的电解质）需要安全容纳，因为它是一种不能释放到环境中的重金属。同时，这些大多为双层壁储存容器与一些锂离子电池相比，在安全性方面具有优势，因为后者由于其设计，每个电芯中都细密分布着有风险的材料（例如 NMC 电芯中的钴）。同样，大多为水基的电解质不会构成任何火灾危险，与锂离子电池不同。

在运行期间——如果既不储存也不取用——仅发生少量自放电。然而，在储存和取用时，泵送阳极液和阴极液通过电堆电芯的泵是主要的能量消耗者，这相当于自放电。因此，钒氧化还原液流电池约 70 % 的往返效率也显著低于其他电池类型。因此，运行模式具有重要意义，即损耗随储存期延长而降低，但在频繁充放电时显著升高。在这种情况下，CO₂ 排放——假设为化石能源混合——在运行期间远高于更高效的储能系统。这一方面不适用于以可再生能源为主的能源混合。

从生态角度来看，最大的优势在于储存液体通常属于单一类型、未受污染且为液态。它们可以在运行期间轻松再生，并在使用寿命结束时简单泵出并回收，几乎没有材料损失（与钒相关）。从纯经济角度来看，电解质的价值在这里是优势，因为回收更具价值 \[3\]。同时，回收对钒的关键性产生积极影响，因为钒可以被回收并用于新的 VRFBs。储能介质的老化及其相关退化也显著低于传统电池。假设使用寿命可达 20 年，这使得生产排放得到了合理的评估 \[15\]。

== 4.6 热能储能：电转热

=== 4.6.1 工作原理

电转热应用利用电力来产生或再分配热量。因此，它们用于耦合这两个部门。热量例如在电极锅炉、电锅炉中产生，或通过使用热泵产生。

在电极锅炉中，直接电阻加热的工作原理得以应用\[16\]，即电流流经待加热介质而产生热量。电热锅炉则按照电阻加热的工作原理运行，其中导电的加热元件升温，然后将热量传递给周围可储存的介质。这两种锅炉也都适用于蒸汽生产。这两种工艺都是成熟的技术，结构简单、维护成本低，可以不同规模实施，因此适用于家庭、商业或工业应用。大规模应用中的电极锅炉主要与热网结合使用，或用于生产过热蒸汽\[18\]。

在热泵中，电能被用来通过载热介质将热量从热源转移到需要加热的位置。该转移在一个循环过程中进行，载热介质在其中被压缩、液化、膨胀和蒸发。在蒸发过程中，载热介质吸收热能，然后在冷凝过程中将热量释放给待加热的位置或介质。总体而言，在循环过程中，所输送的热量被提升到更高的温度水平\[27\]。热泵利用环境热量，因此循环过程所需的电能量少于该过程所产出的能量。热泵的热效率因此非常高，但随系统类型和环境条件的不同而有很大差异。热泵种类繁多，其区别在于工艺（压缩/蒸发或采用其他物理原理）和热源（如地下水、环境空气、废热）\[6\]。

如果将热泵与储热系统相结合，就能为能源转型创造一种更高价值的利用方式：通过储存电转热过程产生的热量，这些技术既有助于满足供热侧的需求，又有助于以最佳方式将可再生电力整合到能源系统中并提供所需的灵活性。这样，它们以有利于能源转型的方式将电力部门与供热部门耦合起来。

通过制冷设备以电力制取冷量（电转冷）也属于热技术领域，同样可与合适的储存方案相结合\[32\]。不过，不设中间储存的电力热利用也是可行的，例如通过电阻加热器提供空间供暖或为工业提供工艺热。如果这类技术有助于使此前以其他方式运行的工艺实现电气化，那么它们就发挥了“电转”的作用。

=== 4.6.2 生态足迹

电转热系统在生态方面必须将能量转换单元与热能储存分开考虑。储热罐大多设计为带保温层的简易热水罐，使用寿命很长，且不含风险材料。热泵的使用寿命在10–15年之间。

就所用材料而言，关注点主要在热泵上，因为它们通常含有关键制冷剂——其他材料（标准金属）可视为无风险。迄今主要使用的制冷剂是氟化或部分卤化的制冷剂，其使用受到欧盟法规（EU 517/2014，F-Gas 法规）的限制\[1\]。与此同时，这些 PFAS（全氟烷基物质）在生态辩论中备受关注，因为它们被认为是持久性的且具有潜在毒性。因此，发展方向是丙烷等天然制冷剂。但在此过程中，必须考虑制冷剂潜在的易燃性和爆炸性。这可能是唯一会导致电转热技术接受度略有下降的方面。

运行过程中几乎没有损耗。储热系统——视储存期长短而定——会因向外界散热而存在较低的自放电。由于效率高，热泵与天然气相比、甚至与电锅炉相比，都显著降低了 CO₂ 排放。此外，转换效率、储存效率或容量均不会出现衰减。

由于使用寿命长，退役、拆解和回收在电转热系统中的作用较小，尤其是在储热罐方面。只有热泵的制冷剂必须进行安全处置。

== 4.7 化学储能：电转气

=== 4.7.1 工作原理

电转气技术与物质转化过程相关。利用电流可以引发多种化学反应。气态产物可通过各种电解工艺、电弧工艺、微波等离子体活化或使用 CO₂ 的一步电合成等方式获得\[10\]。通过电解水可获得氢气和氧气作为产物。相关的电解工艺在灵活性、效率和技术成熟度上各不相同。最成熟并已进入市场的是碱性电解（AEL），其次是质子交换膜电解（PEM），再往后（差距较大）是在高温下运行的固体氧化物电解池（SOEC）电解。在电解槽中，水被施加到电极上的电流分解，电极由电解质包围，并通过半透膜分隔为阳极室和阴极室，从而可以分别收集氢气和氧气。AEL 使用碱性电解质和离子导电膜作为隔膜，而 PEM 使用固体电极膜组件来实现必要的分隔。SOEC 同样以固体电解质作为隔膜。由于运行温度高，这里使用水蒸气而非液态水\[29\]。

通过共电解，可以由反应物水和二氧化碳生产合成气（氢气、一氧化碳）\[4\]。电弧工艺可由甲烷生产乙炔和氢气\[17\]。微波等离子体活化可将二氧化碳分解为一氧化碳和氧气\[25\]。电合成可用于由二氧化碳和水生产烯烃，尤其是乙烯\[34\]。除了这些直接的电转气产物外，还可以合成其他间接以电力为基础的气态产物。例如，通过氢气路径，借助化学或生物甲烷化可获得甲烷作为间接电转气产物\[13\]。电弧工艺和化学甲烷化处于较高的技术成熟度（TRL）水平，共电解和生物甲烷化处于中等 TRL 水平，而电合成和微波等离子体活化则处于较低 TRL 水平。

电转气工艺生产的气体有助于部门耦合，因为它们可以在不同部门中以物质或能源方式加以利用，而且其可储存性使各部门的特定需求能够在时间上与电力生产解耦。电转气产物氢气和甲烷对储能系统尤为重要，因为它们可以在热电联产（CHP）系统或燃料电池中重新转化为电能，从而以能源方式加以利用。

=== 4.7.2 生态足迹

迄今为止，电解槽的使用寿命仅为个位数年限，具体取决于电解槽类型（AEL 或 PEM）和运行参数。而且——与电池储能类似——效率会出现衰减。

所用材料（膜、催化剂）价格昂贵，其中一些（催化剂）可以回收，但膜无法回收。由于某些催化剂材料特别稀有（如铱），有必要在电解槽生产发展的同时建立一个回收产业\[19\]。

在电解模式下，与目前普遍采用的天然气重整相比，CO₂ 排放可降低约 90%\[31\]。由于电解工艺目前的效率仅约为 60–70%，显而易见，如果电解所用电力中化石能源占比很高，在极端情况下排放的 CO₂ 甚至会多于直接由天然气制氢。此外，还必须考虑到——如果氢气在高压下（300–700 bar）储存——压缩还需要额外的能量消耗。

退役、拆解和回收在电解槽中扮演重要角色，这既是因为催化剂稀有且昂贵，也是因为其使用寿命较短\[1\]。

== 4.8 结论

本章对储能与能量转换技术的综述表明，储能的可能性范围广泛，同时还能为其他部门提供服务。这也说明，没有任何单一技术能够独立提供成功能源转型所需的全部服务。从功率应用所需的短期储能，到平衡应用所需的中期储能，再到季节性平衡所需的长期储能，不同类型的储能系统为能源系统提供了各自的优点。然而，它们也各有缺点，从关键材料的使用到成本和总体效率，再到回收问题。各种储能技术中哪些将成为成功能源转型的关键技术，取决于不断变化的边界条件，如成本和回收，以及关键材料的可得性。但可以肯定的是，储能本身就是实现能源转型的一项关键技术。

== 参考文献

#refitem(1, [Altendorfer et al (2022) Ökonomischer, ökologischer und systemischer Wert von netzgekoppelten Energiespeichern. https://www.vdi.de/ueber-uns/presse/publikationen/details/oekonomischer-oekologischer-und-systemischer-wert-von-netzgekoppelten-energiespeichern])
#refitem(2, [Bauer C, Bollinger R, Tuchschmid M, Faist-Emmenegger M et al (2017) Wasserkraft. Final Report Ecoinvent No. 6-VIII. In: Dones R et al (eds) Sachbilanzen von Energiesystemen: Grundlagen für den ökologischen Vergleich von Energiesystemen und den Einbezug von Energiesystemen in Ökobilanzen für die Schweiz. Dübendorf, CH. (2007)])
#refitem(3, [Baumann, Manuel, Jens Peters, Marcel Weil et al (2019) Exploratory multicriteria decision analysis of utility-scale battery storage technologies for multiple grid services based on life-cycle approaches. Energy Technol (Weinheim, Germany) 8(11):1901019-N/a. https://doi.org/10.1002/ente.201901019])
#refitem(4, [Becker WL, Braun RJ, Penev M, Melaina M (2012) Production of Fischer–Tropsch liquid fuels from high temperature solid oxide co-electrolysis units. Energy (Oxford) 47(1):99–115. https://doi.org/10.1016/j.energy.2012.08.047])
#refitem(5, [Berger A, Bluhm H, Ehrenstein U, Heinbach K, Dunkelberg E, Hirschl B (2020) Systematik Im power-to-X-Ansatz – identifikation, charakterisierung und clusterung der power-to-X-technologien. Zeitschrift Für Energiewirtschaft 44(3):177–193. https://doi.org/10.1007/s12398-020-00281-x])
#refitem(6, [Carroll P, Chesser M, Lyons P (2020) Air source heat pumps field studies: a systematic literature review. Renewable & Sustainable Energy Reviews 134:110275. https://doi.org/10.1016/j.rser.2020.110275])
#refitem(7, [CNESA (2021) The thermal energy storage subsystem of the world’s first 100MW compressed air energy storage demonstration project began to install, http://en.cnesa.org/new-blog/2021/6/1/the-thermal-energy-storage-subsystem-of-the-worlds-first-100mw-compressed-air-energy-storage-demonstration-project-began-to-install\#%2Finformation%2FinforDetail =. Accessed 4 Apr 2023])
#refitem(8, [DOE (2023) Tu Nguyen. ‚DOE global energy storage database”, Sandia National Laboratories, 2021. Accessed 10 Mar 2023, https://sandia.gov/ess-ssl/gesdb/public/statistics.html])
#refitem(9, [Doetsch C, Burfeind J (2022) Vanadium Redox Flow Batteries. In Storing Energy: With Special Reference to Renewable Energy Sources, pp 227–246. https://doi.org/10.1016/B978-0-12-803440-8.00012-9])
#refitem(10, [Ehrenstein et al (2021) Ehrenstein, Ulrike, Berger, Angelina, Grevé, Anna, and Fraunhofer-Institut für Umwelt, Sicherheits- und Energietechnik: ProPower: Systemanalyse Power2Products - ökonomische und sozial-ökologische Auswirkungen einer sektorübergreifenden Nutzung von Strom; Teilprojekt A: Technische Analyse: Schlussbericht: Laufzeit: 01.01.2018-31.03.2021 (Deutsch)])
#refitem(11, [Fraunhofer (2013) Fraunhofer UMSICHT: Machbarkeitsstudie für ein GuD-Kraftwerk mit Druckluftspeicher zur Kompensation fluktuierender Stromeinspeisung. Abschlussbericht für das Bayerische Staatsministerium für Wirtschaft, Infrastruktur, Technologie und Verkehr. Fraunhofer UMSICHT. Sulzbach-Rosenberg, Oberhausen, 2013])
#refitem(12, [Girschik J, Kopietz L, Joemann M, Grevé A, Doetsch C et al (2021) Redox flow batteries: stationary energy storages with potential. Chemie Ingenieur Technik 93(4):523–533. https://doi.org/10.1002/cite.202100001])
#refitem(13, [Götz M, Lefebvre J, Mörs F, Koch AMD, Graf F, Bajohr S, Reimert R, Kolb T (2016) Renewable power-to-gas: a technological and economic review. Renew Energy 85:1371–1390. https://doi.org/10.1016/j.renene.2015.07.066])
#refitem(14, [Immendoerfer A, Tietze I, Hottenroth H, Viere T (2017) Life-cycle impacts of pumped hydropower storage and battery storage. Int J Energy Environ Eng 8(3):231–245. https://doi.org/10.1007/s40095-017-0237-5])
#refitem(15, [Jiang HR, Sun J, Wei L, Wu MC, Shyy W, Zhao TS (2019) A high power density and long cycle life vanadium redox flow battery. Energy Storage Mater 24(2020):529–540. https://doi.org/10.1016/j.ensm.2019.07.005])
#refitem(16, [Lupi S (2017) Direct resistance heating. Fundamentals of Electroheat: Electrical Technologies for Process Heating, pp 287–352. https://doi.org/10.1007/978-3-319-46015-4\_5])
#refitem(17, [Markowz G (2014) Power-to-Chemistry ® Strom speichern im industriellen Maßstab. Presentation at Innovationskongress Berlin, EVONIK Industries 7])
#refitem(18, [Maruf M, Islam N, Morales-España G, Sijm J, Helistö N, Kiviluoma J (2022) Classification, potential role, and modeling of power-to-heat and thermal energy storage in energy systems: a review. Sustain Energy Technol Assessment 53:102553. https://doi.org/10.1016/j.seta.2022.102553])
#refitem(19, [Minke C, Suermann M, Bensmann B, Hanke-Rauschenbach R (2021) Is iridium demand a potential bottleneck in the realization of large-scale PEM water electrolysis? Int J Hydrogen Energy 46(46):23581–23590. https://doi.org/10.1016/j.ijhydene.2021.04.174])
#refitem(20, [Neupert et al (2009) Fraunhofer-Institut Für Naturwissenschaftlich-Technische Trendanalysen-INT-, Euskirchen Energiespeicher: Technische Grundlagen Und Energiewirtschaftliches Potenzial Stuttgart: Fraunhofer-IRB-Verlag, 2009])
#refitem(21, [Oertel D (2008) Energiespeicher – Stand Und Perspektiven. Sachstandsbericht Zum Monitoring »Nachhaltige Energieversorgung. https://doi.org/10.5445/IR/1000103107])
#refitem(22, [Oliveira L, Messagie M, Mertens J, Laget H, Coosemans T, Van Mierlo J (2015) Environmental performance of electricity storage systems for grid applications, a life cycle approach. Energy Convers Manag 101:326–335. https://doi.org/10.1016/j.enconman.2015.05.063])
#refitem(23, [Rahman, Gemechu E, Oni AO, Kumar A (2021) Energy and environmental footprints of flywheels for utility-scale energy storage applications. E-Prime 1:100020. https://doi.org/10.1016/j.prime.2021.100020])
#refitem(24, [Rahman MM, Oni AO, Gemechu E, Kumar A (2022) Chapter 11 – environmental impact assessments of compressed air energy storage systems: a review. In: In environmental assessment of renewable energy conversion technologies. Elsevier, pp 249–276. https://doi.org/10.1016/B978-0-12-817111-0.00003-6])
#refitem(25, [Rooij V et al (2018) Plasma for electrification of chemical industry: a case study on CO 2 reduction. Plasma Phys Contr Fusion 60(1):1–7. https://doi.org/10.1088/1361-6587/aa8f7d])
#refitem(26, [Ruddel A (2003) Investire network – investigation of storage technologies for intermittent renewable energies: evaluation and recommended R&D strategy, storage technology report ST6: flywheel, CCLRC-Rutherford Appleton Laboratory. https://epubs.stfc.ac.uk/work/12246036])
#refitem(27, [Sadjjadi BS, Gerdes J-N, Sauer A (2022) Energy flexible heat pumps in industrial energy systems: a review. Energy Report 9:386–394. https://doi.org/10.1016/j.egyr.2022.12.110])
#refitem(28, [Simandl GJ, Paradis S (2022) Vanadium as a critical material: economic geology with emphasis on market and the main deposit types. Appl Earth Sci 131:218–236. https://doi.org/10.1080/25726838.2022.2102883])
#refitem(29, [Smolinka T, Garche J (2021) Electrochemical power sources: fundamentals, systems, and applications: hydrogen production by water electrolysis. Elsevier. https://doi.org/10.1016/C2018-0-05096-3])
#refitem(30, [Sterner M, Stadler I (2014) Energiespeicher: bedarf, technologien, integration. Springer Vieweg, Berlin. ISBN 3642373801 https://doi.org/10.1007/978-3-642-37380-0])
#refitem(31, [Valente A, Iribarren D, Dufour J (2017) Harmonised life-cycle global warming impact of renewable hydrogen. J Clean Prod 149:762–772. https://doi.org/10.1016/j.jclepro.2017.02.163])
#refitem(32, [Urbaneck, T. (2012) Kältespeicher: Grundlagen, Technik, Anwendung. München: Oldenbourg Wissenschaftsverlag GmbH.])
#refitem(33, [Weber et al (2018) Life cycle assessment of a vanadium redox flow battery. Environ Sci Technol 52(18):10864–10873. https://doi.org/10.1021/acs.est.8b02073 PubMed])
#refitem(34, [Weidner E, Pflaum H (2017) Leitprojekt ‘Strom Als Rohstoff’. In: Ressourceneffizienz. Springer Berlin Heidelberg, Berlin, Heidelberg, pp 197–238. https://doi.org/10.1007/978-3-662-52889-1\_11])
#refitem(35, [Wietschel M, Plötz P, Klobasa M, Müller-Kirchenbauer J, Kochems J, Hermann L, Grosse B, Nacken L, Küster M, Naumann D, Kost C, Fahl U, Timmermann D, Albert D (2018) Sektorkopplung – Was Ist Darunter Zu Verstehen? Zeitschrift Für Energiewirtschaft 43(1):1–10. https://doi.org/10.1007/s12398-018-0241-3])
