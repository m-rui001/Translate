#import "../template.typ": *

= 第 11 章　大气二氧化碳与变化的海洋化学
#author-line[凯·G·舒尔茨和达米安·T·马赫]

== 缩略语与缩写

CA 碳酸盐碱度 DIC 溶解无机碳 IPCC 政府间气候变化专门委员会 Ωarag 文石饱和状态 Ωcalc 方解石饱和状态 POC 颗粒有机碳 ppm 百万分率 Pg 皮克 TA 总碱度 TOC 总有机碳

== 11.1 引言

“他们称之为污染，我们称之为生命”是一句臭名昭著的名言，它忽略了许多关于为什么CO₂（CO2）对海洋造成严重问题的事实。但在我们开始之前，让我们从头开始。

地球上的所有生物体都需要一组特定的元素才能生长。就植物而言，这些元素需要通过光合作用在称为初级生产的过程中合成有机物，而就动物而言，这些元素可以通过消耗植物材料或捕食其他动物来直接吸收。在这方面，关键元素之一是碳。作为许多重要有机化合物（如糖、蛋白质和核酸（包含遗传信息））的分子主链，碳可以被视为生命的基石。类似的要求也适用于植物和动物界之外的细菌、真菌和病毒。然而，碳不仅仅在生物体之间交换。事实上，地球上存在着更大的水库以及其间的通量，特别是在海洋环境中（图11.1）。总的来说，它们被称为全球碳循环。

== 11.2 全球碳循环

地球上最大的碳库是地壳和上地幔（即岩石圈）中的沉积岩。它比所有其他储层的总和大约大三个数量级 (×1000)（Falkowski 等，2000），但它的汇率最慢（图 11.1）。因此，需要对这些通量进行相对较大的变化，并且通常需要较长的地质时间尺度（大约数千至数百万年）才能显着影响其他储层规模。

第二大碳库是海洋，在表层海洋中发现了大约 900 Pg（1 Pg 等于 1015 克或 109，即 10 亿吨），在中层和深海中发现了大约 37,100 Pg，大部分以溶解无机碳 (DIC) 的形式存在。

（专栏 11.1）。鉴于地表和深海以及大气之间的交换率相对较大，微小的变化可能会导致显着的重新分配，例如在大气中，大气是较小的水库之一。例如，根据回归计算，假设深海平均 DIC 富集度为 50 µmol kg−1（比较图 11.2a），海水总体积约为 1.3 × 1018 m3，平均深度为 3.7 km（Eakins 和 Sharman 2010），关闭有机碳泵（见下文）很容易使大气 CO2 水平翻倍。

在陆地上，土壤中储存的死亡有机物构成了最大的碳库。在几年到几千年的时间尺度上，这三个易于互换的碳库（陆地土壤、大气和海洋）之间的重要联系是生物体。在这方面，植物通过光合作用吸收CO₂并利用光作为能源来积累生物质，这一过程称为初级生产，从而发挥着关键作用。有趣的是，陆地和海洋的净初级生产是相似的（每年约 50 Pg C），净初级生产是植物白天固定的碳总量与这些生物体在白天和夜间再次呼吸产生的CO₂（以产生维持细胞功能的代谢能量，特别是在黑暗中）之间的平衡。

然而，在海洋环境中，植物固定的碳量比陆地植物（450-650 Pg C）少约 100 倍（约 3 Pg C）。这是因为在陆地上，植物中储存的大部分碳是结构性的（例如树干），只有一小部分通过光合作用积极参与碳固定（例如叶子）。结构碳需要对抗重力，并通过尽可能多地接触光线来获得相对于其他植物的竞争优势（例如，想象一棵树遮住了下面的草）。在海洋中，微小的单细胞藻类（称为浮游植物）在初级生产中占主导地位。由于这些生物体漂浮在阳光照射的海洋表面，并不断被风和洋流移动，因此不需要（或有助于）最大限度地暴露在阳光下的结构碳。

#fig("11.1", image("../figures/fig11.1.jpg"), [工业化前（参考年 1750）黑色碳循环的主要库（Pg C）和通量（箭头 - Pg C yr−1）示意图（IPCC 2013）。红色的是人类——])

#boxhead[专栏 11.1　基本碳酸盐化学]

在水中，CO₂ (CO2) 以溶解气体 (CO2(aq)) 的形式存在，水合为 H2CO3 并解离后，以碳酸氢盐 (HCO3) 的形式存在。

2−)。由于 CO2(aq) 和 H2CO3 在化学上不可分离，因此它们通常简称为 CO2。所有物质的浓度总和就是溶解无机碳 (DIC)，其定义如方程式 1 所示。 11.1

(11.1) DIC = \[CO2\] + \[HCO3−\] + \[CO32−\]

基本的酸碱平衡由方程式给出。 11.2

(11.2) CO2 + H2O ⇋HCO3−+ H+ ⇋CO32−+ 2H+

碳酸盐化学中的另一个关键概念是总碱度（TA），它可以定义为质子受体超过质子供体的过量（Dickson 1981）。本质上，TA可以被视为海洋抵抗pH变化的缓冲能力。 TA 可以表示为（Zeebe 和 Wolf-Gladrow 2001）方程。 11.3：

TA = \[HCO3−\] + 2\[CO32−\] + \[B(OH4)−\] + \[OH−\]

#h(0em)+ \[HPO42−\] + 2\[PO43−\] + \[H3SiO4−\]

#h(0em)+ \[NH3\] + \[HS−\] −\[H+\]F −\[HSO4−\]

−\[HF−\] −\[H3PO4\] + · · · · · · ·

(11.3)

最后两项说明了碱度的次要成分，例如有机酸的共轭碱和次要质子供体。

在这个相互关联的系统中，三种 DIC 成分对总浓度的相对贡献由 pH 值控制（图 11.2）。然而，值得注意的是，任何一种 DIC 成分（即 TA）浓度的变化都会同样导致 pH 值的变化。

#fig("11.2", image("../figures/fig11.2.jpg"), [专栏 11.1 CO2、HCO3 的相对贡献])

2− 总体 DIC 作为 pH（总氢离子标度）的函数，也称为 Bjerrum 图，并使用 Mehrbach 等的碳酸化学计量平衡常数计算。 (1973) 并由 Dickson 和 Millero 改装 (1987)

在工业革命开始之前，这种全球碳循环被认为处于准稳态（Pongratz et al. 2009），这意味着碳进出水库的流量大致平衡（图11.1）。然而，自那时以来发生了重大变化，但在我们讨论这些之前，我们应该仔细研究海洋内的碳循环。

== 11.3 物理和生物碳泵

所谓的碳泵描述了从海洋表面到深处溶解的无机碳和总碱度的通量。它们在浓度梯度下运行，它们的相对强度驱动着CO₂空气-海洋气体交换的方向（图11.3b）。

物理碳泵的原理是当温暖的海水变冷时CO₂的溶解度会增加。随后，当北大西洋和南极洲周围寒冷的高纬度地区形成海冰时，富含 DIC 的地表水变得特别稠密（由于盐度高）并下沉（图 11.3b）。高纬度地区的这种深水形成是造成大规模海洋环流和水团在深部流动的原因

从北大西洋到南大西洋，进入印度洋和太平洋，它们最终受到上升流的影响，并作为表面洋流返回北大西洋。生物碳泵可分为两部分；有机碳（或软组织）泵和碳酸盐计数器泵。顾名思义，后者在海洋表层大气CO₂吸收方面的运作方式与前者相反（图 11.3b）。

有机碳泵由海洋浮游植物（微观单细胞植物）驱动，如上所述，它们通过光合作用将CO₂固定在阳光照射的表层海洋中的有机物中。当颗粒的密度高于周围海水时，大部分碳最终会以颗粒形式而不是溶解的有机部分形式沉积到海底。在向下运输过程中，大部分颗粒有机碳 (POC) 将通过细菌呼吸转化回 CO2，每年排出的约 11 Pg 中只有一小部分会被埋在沉积物中（比较图 11.1 和 11.3b）。

碳酸盐反泵由公海生物形成的碳酸钙（CaCO3）驱动，主要是钙化浮游植物（颗石藻）和浮游动物（有孔虫和翼足类动物）。随着 CaCO3 的沉淀使碳酸盐化学平衡向较低 pH 方向移动，

#fig("11.3", image("../figures/fig11.3.jpg"), [a 北大西洋 57.3° N/39.5° W（实线）和热带太平洋 15° N/135° W（虚线）的溶解无机碳 (DIC) 和总碱度 (TA) 的深度剖面，取自 Alvarez (1997) 和 Goyet 等。 (1997)，b 分别是两个碳泵的示意图。它们可以分为物理溶解度泵（a中的黑色箭头）、有机碳泵（a中的绿色箭头）和碳酸盐计数器泵（a中的黄色箭头）。与大西洋剖面相比，太平洋深处 DIC 和 TA 较高的原因是不与大气接触的时间和水龄。一般来说，水体年龄越大，在深处发生的颗粒有机碳（POC）呼吸和碳酸钙（CaCO3）溶解就越多。图片：K.舒尔茨])

因此，CO₂含量越高（专栏 11.2），海洋储存CO₂的能力就会减少。目前，CaCO3 在大部分表层海洋中是一种稳定的矿物质，这是一个重要的事实，因为一些生物严重依赖这些矿物质（详细信息请参见 第 11.4.2 节）。然而，CaCO3 的密度比海水大，因此海底会有稳定的 CaCO3 降雨，估计每年大约有 1 Pg C。随着饱和状态随着深度压力的降低而降低，其中大约 90% 会溶解，水最终会变得不饱和。尽管与光合作用相比，海洋表面形成的 CaCO3 对 CO2 空气-海气交换具有直接相反的影响，但 CaCO3 被认为可以增强有机碳泵的效率，因为 POC 的聚集体和密度大得多的 CaCO3 会更快下沉（Klaas 和 Archer 2002；De La Rocha 和 Passow 2014）。这会将呼吸作用转移到更深的层，并使产生的CO₂在更长时间内远离大气接触。因此，这将增加表面到深度的 DIC 梯度，并允许更多的大气CO₂储存在深处。

然而，压载水对海洋 CO2 吸收的积极影响是否超过 CaCO3 产生的负面影响很难调和，但模型表明它们可能会相互抵消（例如 Barker 等，2003 年；Kvale 等，2021）。虽然这两个碳泵控制着海洋中的生物地球化学元素循环，但它们是全球碳循环这一更大图景的一部分，而全球碳循环目前受到人类活动的干扰。

== 11.4 人为引起的全球碳循环变化

自十八世纪末工业革命开始以来，石油、天然气和煤炭等化石燃料的燃烧以及水泥生产伴随着温室气体CO₂（CO2）的排放。加上土地利用和森林砍伐的变化，这些人为排放显着改变了陆地、海洋和大气之间的碳流动，影响各自的水库规模（图11.1）。化石燃料和水泥生产产生约 430 Pg 的碳，其中约 275 Pg 已在大气中积累。据估计，约 235 Pg 来自土地利用变化，约 165 Pg 进入了海洋，陆地碳汇估计为约 225 Pg。长期以来，这被认为是CO₂增强光合作用的结果，加上大量氮和磷作为肥料释放到环境中，促进了过去 100 年的生长。虽然这个简单的质量平衡

与各种动态植被模型的估计类似（Le Quéré等，2018），最近有人提出，目前人为碳的年度土地汇几乎有一半与陆地生物量储存的增加无关。相反，它包括未转化为CO₂的化石燃料（即塑料和沥青）、收获的木制品和混凝土结构中水泥碳化吸收的CO₂。因此，目前很难对陆地碳汇的生物组成部分给出一个数字。

然而，人类引起的全球碳循环变化，特别是大气变化，正在通过影响地球的辐射平衡，导致平均表面温度升高，从而推动气候变化。虽然经过数十年的研究，这是科学界公认的事实——政府间气候变化专门委员会 (IPCC) 第一份气候变化评估报告可以追溯到 1990 年代，最新报告于 2021 年发布 (IPCC 1990, 2021)——但仍有一些活动人士反对这一科学共识。一个令人难忘的轶事是2006年5月新保守主义智库竞争企业研究所发布的电视广告。该视频似乎针对的是阿尔·戈尔的电影《难以忽视的真相》，该电影当时即将在全球影院上映，强调了基于化石燃料的经济与气候变化之间的联系。为了消除大气中CO₂含量增加对地球气候系统的负面影响，并提及植物在光合作用中利用CO₂来生长的事实，该广告以“CO₂：他们称之为污染，我们称之为生命！”的主张告终。

今天，我们面临的情况是，到本世纪末，全球气温似乎不太可能稳定在比工业化前水平高 1.5 摄氏度的水平（IPCC 2018）。这是 2015 年批准《联合国巴黎协定》的 179 个国家所采用的目标，旨在将温度驱动的全球气候变化（例如冰融化、海平面上升和极端天气事件加剧）的威胁控制在可控范围内。然而，这些并不是大气CO₂含量增加的唯一问题，因为它还对世界海洋产生直接影响。

=== 11.4.1 海洋酸化

在过去 250 年中，大气中CO₂水平从 280 ppm（百万分之一）稳步上升到 2022 年的 417 ppm（Friedlingstein 等，2022）。由于海气界面的平衡，实质上

#fig("11.4", image("../figures/fig11.4.jpg"), [在以南极大陆为中心的所有三个主要海洋盆地中发现的人为CO₂浓度（深度以米为单位）。根据测得的氧气、DIC、盐度和温度进行的计算遵循 Sarmiento 和 Gruber (2006) 中概述的原理，并在 Schulz 和 Riebesell (2011) 中详细描述。太平洋（Feely 等，2013a；b）、大西洋（Wanninkhof 等，2013；Peltola 等，2013）和印度洋（Feely 等，2013c；d）的数据来自 CLIVAR 重复水文学项目的横断面。图片：K.舒尔茨])

少量的人为CO₂也进入了海洋（图 11.4）。当 CO2 溶解在海水中时，会形成碳酸，从而降低其 pH 值（公式 11.2）。这就是所谓的海洋酸化，并被称为气候变化的“邪恶双胞胎”（Pelejero et al. 2010）。自工业革命以来，海洋的 pH 值已下降约 0.1 个单位，相当于酸度增加约 30%（请注意，pH 值是对数）。 pH值的下降改变了碳酸盐化学形态（专栏 11.1），对海洋中的许多关键物种具有潜在的重大影响。

=== 11.4.2 海洋酸化对海洋碳循环关键生物和过程的潜在影响

随着人们认识到持续的海洋酸化可能对海洋生物和生态系统构成威胁，对潜在生物反应的研究在过去二十年中呈指数级增长。今天的研究数量可能有数千项（比较 Gattuso 和 Hansson 2011）。由于涵盖所有这些超出了本章的范围，因此我们将重点关注对全球碳循环影响的关键群体和过程。

最先怀疑受到海洋酸化影响的群体之一是产生碳酸钙（CaCO3）（或钙化）的生物体。原因是 CO2 引起的 pH 值降低会降低碳酸根离子浓度（专栏 11.2），从而降低钙化底物的可用性，进而对 CaCO3 沉淀速率产生负面影响（Broecker 和 Takahashi 1966）。如今，大多数研究（包括荟萃分析）确实发现大多数海洋类群的钙化率受到海洋酸化的负面影响。这包括硬珊瑚、钙化浮游植物（海洋食物网底部的海洋碳循环和海洋碳循环的一个非常重要的分类单元图 11.5）、藻类、有孔虫、翼足类和软体动物（Gattuso和Hansson 2011；Kroeker等2010、2013；Schulz等2011）。 2017），尽管必须承认存在物种特异性差异和敏感性。

在这方面，有趣的是，关于钙化对海洋酸化的敏感性的生理机制仍然存在持续的争论。钙化是细胞严格控制下的一个过程，涉及离子跨膜的扩散和运输。虽然人们一致认为钙化速率是 CaCO3 沉淀处内部饱和状态的函数，但关键问题是它是由哪个外部大量海水碳酸盐化学参数控制的。

#fig("11.5", image("../figures/fig11.5.jpg"), [现代海洋中钙化浮游植物的多样性，例如 Umbilicosphaera sibogae、b Emiliania huxleyi、c Braarudosphaera bigelowii、d Coronosphaera binodata、e Gephyrocapsa oceanica 和 f Acanthoica quattrospina。图片：M. Dawes。有关球石藻-全球碳循环相互作用的详细信息，请参阅 Rost 和 Riebesell (2004)])

呃内德。对于颗石藻，有实验证据表明它正在降低海水 pH 值，这不利于钙化（例如 Bach 等，2015）。基本原理是减少内部到外部的电化学质子梯度，这被认为会增加去除 CaCO3 沉淀产生的质子的成本（例如 Gafar 等，2019 年及其参考文献）（专栏 11.2）。这些基本原理也可能是其他海洋生物钙化敏感性的机制。虽然这一想法最近得到了提倡（Cyronak 等，2016a，b），但也受到了争议（Waldbusser 等，2016）。

海洋生物的另一个关键群体（当涉及全球碳循环时）是光合自养生物。由于它们利用光能在光合作用中固定CO₂，因此可以预期这一过程可以从海洋酸化中受益。事实上，（钙化藻类除外）存在因海洋酸化而增加光合作用的趋势。然而，光合作用钙化生物（例如珊瑚和颗石藻）似乎比非钙化生物（例如海洋初级生产力的主要贡献者）受益要少。硅藻、肉质藻类和海草（Kroeker 等，2010 年、2013）\]。再次强调，敏感性是因物种而异的。

虽然大多数关于海洋酸化对海洋钙化和初级生产影响的实验都是针对单一物种进行的，但为了预测未来的变化，有必要考虑生态系统层面的重要因素，例如物种相互作用（例如捕食和资源竞争）。这需要更大规模的操纵性现场研究或与整个社区的操纵性孵化。前者的一个很好的例子是实验，该实验表明整个珊瑚礁的净钙化率（包括沉积物中从珊瑚到珊瑚藻和有孔虫的各种钙化剂）随着 pH 值的降低而降低，反之亦然（Albright 等，2016 年，2018）。珊瑚礁生态系统未来的生存取决于这种复杂的预算，并考虑到所有 CaCO3 沉淀和溶解过程。此外，包括珊瑚和沉积物在内的质量平衡计算表明，低于 2.55 的海水文石饱和度状态，珊瑚覆盖率 5% 的珊瑚礁可能会发生净溶解（Eyre 等，2018）。根据未来的CO₂排放情景，这一阈值可能会在本世纪之交之前就达到（IPCC 2013），特别是对于经历天然富含CO₂的深水上升的珊瑚礁，例如沿澳大利亚东海岸记录的那样，加剧了海洋酸化（Schulz等，2019）。

#boxhead[专栏 11.2　碳酸钙]

矿物碳酸钙 (CaCO3) 的形成导致碳酸盐化学形态的重新分布，从而降低 pH 值和 CO3

2− 离子，并增加 CO2 浓度。这可以通过认识到 CO3 2− 离子浓度可以表示为 TA-DIC 来理解，简化方程。 11.1 和 11.3 如等式所示。 11.4：

(11.4) TA ≈CA = \[HCO3−\] + 2\[CO32−\]

CA 表示碳酸盐碱度，如方程式所示。 11.5：

(11.5) DIC ≈\[HCO3−\] + 2\[CO32−\]

这些是典型海水中的有效近似值，因为 CA 对总碱度的贡献约为 95%，而 CO2 对 DIC 的贡献不到 1%。由于 CaCO3 的形成使 TA 降低的程度是 DIC 的两倍，因此它们之间的差异（即 CO32− 离子浓度）减小。这相当于 Bjerrum 图中碳酸盐化学形态向左移动（图 11.1），导致 pH 值降低和 CO2 浓度增加。人们承认，实际的酸碱再平衡更为复杂，因为总体 DIC 浓度正在变化（假设 Bjerrum 图中恒定），但方向的变化是相同的（详细信息请参见 Zeebe 和 Wolf-Gladrow 2001）。

=== 海洋酸化和饱和状态

海洋酸化也会降低碳酸根离子的可用性（公式 11.2）。这对于控制矿物碳酸钙 (CaCO3) 的饱和状态至关重要，碳酸钙有两种主要多晶型，即溶解度较高的文石和溶解度较低的方解石。这些矿物质在海水中是否稳定取决于它们各自的饱和状态，定义如式（1）所示。 11.6：

(11.6) 阿拉格/计算 =

钾盐

其中 Ksp 表示文石或方解石平衡时温度和盐度相关的溶解度积，\[Ca2+\] 和 \[CO32−\] 表示海水中各自的浓度。因此，海水 Ω 水平高于 1 表明水柱中矿物质条件稳定，而水平低于 1 CaCO3 将开始溶解。

在评估海洋酸化对海洋初级生产力主要驱动因素的影响时，中生态系统已被证明是一个非常宝贵的工具。它们是足够大的孵化单位，可以容纳多个营养级别的生物群落（例如初级生产者、初级消费者和次级消费者）。迄今为止，大多数中生态系统研究尚未发现海洋酸化对自养生物量积累的积极影响（参见 Bach 等，2017 年；Maugendre 等，2017 年；Schulz 等，2017 年，以及其中的参考文献）。这表明，潜在增强的光合作用（比较单物种实验）的产物可以通过放牧有效地转移到营养阶梯上，或者通过细菌呼吸进行再矿化，或者物种组成的变化具有缓冲作用。尽管现阶段尚未完全了解潜在机制，但大多数实验已发现物种组成的变化。在这方面重复出现的模式是，当发现影响时，海洋酸化会对小型微微真核生物丰度产生积极影响，而颗石藻丰度则会受到负面影响（Schulz et al. 2017）。就硅原子而言，它们的丰度大多受到积极影响，并转向更大的物种（Bach 和 Taucher 2019）。这些发现有可能显着改变海洋碳循环，并反馈给气候系统（见下文）。然而，浮游植物群落组成的变化也可能通过食物质量的变化（Rossoll等，2012）或通过破坏初级生产者和鱼类之间的重要联系（即通过产生毒素的有害藻华破坏浮游动物群落）来改变向更高营养级的转移效率并影响鱼类生产。

最后但并非最不重要的一点是，不仅需要在空间和时间上扩大实验规模，以纳入物种相互作用、竞争和自然变异所需的现实性，而且还需要评估与持续的海洋酸化同步变化的其他环境驱动因素的相互作用影响（Riebessel 和 Gattuso 2014）——通常被称为人为压力源。这些包括但不限于增加表面海洋温度，这会增强分层，从而减少混合层深度，这被认为会增加光照，但会降低初级生产的养分可用性。

=== 11.4.3 海洋酸化对生物地球化学元素循环的潜在影响

生物碳泵效率和/或强度的变化必然会影响海气CO₂气体交换（比较图11.3）。因此，持续的海洋酸化驱动的变化将构成一个反馈循环，要么放大要么抑制不断增加的大气CO₂水平（Riebesell等，2009）。如上所述，在阳光照射的表层海洋中产生的颗粒有机物的矿物压载（CaCO3或生物二氧化硅）增强了有机结合的CO₂向深海的输送，否则这些有机物几乎呈中性浮力。因此，CaCO3 产量的减少被认为会对出口通量产生负面影响（例如 Armstrong 等，2002 年；Boyd 和 Doney，2002）。然而，实验评估已被证明是困难的，部分原因是由于涉及的距离很远（数千米）。然而，在较小尺度（十米）的中生态实验中，人们发现海洋酸化显着降低了世界性颗石藻 Emiliania Huxleyi 的水华形成潜力（图 11.5），从而使沉积的有机碳量减少了约四分之一（Riebesell 等，2018）。由于这与 CaCO3 产量减少导致下沉速度降低直接相关（Bach 等，2016），因此假设这种机制也在真实海洋中运行可能是合理的。当涉及硅藻（另一种重要的压载矿物）生产生物二氧化硅时，由于对海洋酸化的反应更加多变，情况更加复杂（Bach 和 Taucher 2019）。尽管最近预计未来海洋中硅藻对初级生产的总体贡献将减少（Trèguer 等，2018），但南大洋除外，但在南大洋，硅藻产生的多孔二氧化硅压载物的量被发现随着海洋酸化而减少（Petrou 等，2019）。

许多实验中发现，由于海洋酸化，微型浮游植物从较大型向较小型的转变（参见 Schulz 等，2017 年及其参考文献），可能对有机碳向深度的通量以及大气中的CO₂水平产生类似的影响。这是基于对一些具有显着微型浮游植物群落贡献的公海地点的较低出口效率的观察，尽管局部和季节性存在相当大的变化（参见De La Rocha和Passow 2014年的评论）。

总之，关于海洋酸化对海洋表层碳循环影响的实验表明，积极的反馈可能超过消极的反馈，从而放大了大气CO₂水平的增加。

== 11.5 展望

如果不减少人为CO₂排放，未来的海洋将继续变得更加酸性。根据CO₂排放情景，外推至 2100 年表明 pH 值将进一步下降约 0.2-0.3 个单位（IPCC 2013）。目前很难预测与海洋酸化相关的所有反馈机制的方向和幅度，但显然会对某些生物和生态系统产生重大影响。

要成功减少人为CO₂排放，需要立法和技术进步的结合。为了遏制CO₂排放，已经采取了几项重大措施，例如《联合国巴黎协定》和加拿大《温室气体污染价格法》等国家安排。然而，尽管采取了这些重要步骤，截至目前CO₂排放量仍在增加（Le Quéré 等，2018），这凸显了我们进一步加强努力的必要性。在技术进步方面，领先的多结电池太阳能电池板的效率已达到约 46%（Green 等，2018），全球可再生能源产量正在增加（不幸的是，需求也在增加），可满足 2020 年全球电力需求的近 30%（IEA 2020）。随着技术的不断进步以及立法工具的实施，零排放的未来是可以实现的，但它是否足够快还有待观察。

== 11.6 小结

碳被认为是生命的基石。它在生物体之间交换，但地球上有更大的水库和通量，特别是在海洋环境中。碳库包括地壳和上地幔（主要）、海洋、陆地土壤以及较小范围内的大气中的沉积岩。自工业革命以来发生了重大变化，当时全球碳循环（碳进出水库的流动）在准稳态下接近平衡（Pongratz 等，2009）。

碳泵是生物泵或物理泵，并在浓度梯度下运行。它们的相对优势驱动着CO₂海气交换的方向，并控制海洋中的生物地球化学元素循环。当温暖的海水变冷时，CO₂溶解度的增加会驱动物理碳泵。当北大西洋和南极洲周围的海冰形成时，富含 DIC 的地表水的密度和下沉会增加。这正在推动大规模的海洋环流。

生物碳泵包括有机碳泵和碳酸盐计数器泵，它们在吸收大气CO₂方面以相反的方向运行。有机碳泵是由来自海洋表层的颗粒有机物质的持续降雨驱动的，这些颗粒有机物质是通过光合作用产生的。在下沉过程中，大多数颗粒有机碳将通过细菌呼吸转化回CO₂。碳酸盐计数器泵由海洋生物形成的 CaCO3 驱动，CaCO3 的沉淀使碳酸盐化学平衡向较低 pH 方向移动，从而提高 CO2 浓度。

工业革命以来的人为CO₂排放，以及土地利用和森林砍伐的变化，显着改变了陆地、海洋和大气之间的碳流动。这些人为引起的全球碳循环变化，特别是大气变化，正在推动当前的气候和海洋变化。在过去 250 年中，大气中CO₂浓度从 280 ppm 增加到 417 ppm（2022）。截至目前，大量CO₂已进入海洋，导致海洋酸化，地表水的 pH 值降低了约 0.1 个单位（相当于酸度增加了 30%）。这很可能对众多海洋关键物种产生越来越大的影响。此外，关于海洋酸化对海洋表面碳循环影响的实验表明，正反馈效应可能会放大大气中CO₂含量的增加。需要结合立法和技术进步来减少人为CO₂排放并缓解全球气候/海洋变化。

== 11.7 学习问题与活动

1. 描述 pH 如何影响水中 CO2、CO32− 和 HCO3− 的比例，反之亦然。 2. 讨论各种碳泵以及它们如何影响海洋碳循环。 3. 描述海洋表层CaCO3 的形成如何对光合作用对CO2 气海气体交换产生相反的影响。

4. 解释“饱和状态”的含义，以及它与钙化海洋生物的关系。 5. 总结《联合国巴黎协定》，并报告有关其实施情况的最新信息。

== 参考文献

#ref-entry[Albright R, Caldeira L, Hosfelt J, Kwiatkowski L, Maclaren JK, Mason BM, Nebuchina Y, Ninokawa A, Pongratz J, Ricke KL, Riv- lin T (2016) Reversal of ocean acidification enhances net coral reef calcification. Nature 531:362–365]
#ref-entry[Albright R, Takeshita Y, Koweek DA, Ninokawa A, Wolfe K, Rivlin T, Nebucchina Y, Young J, Caldeira K (2018) Carbon dioxide addition to coral reef waters suppresses net community calcifica- tion. Nature 555:516–519]
#ref-entry[Alvarez MS (1997) Carbon dioxide, hydrographic, and chemical data obtained during the R/V discovery cruise in the North Atlan- tic Ocean during WOCE Section A25 (7 August–17 September 1997). US Department of Energy, Carbon Dioxide Information Analysis Center, Oak Ridge National Laboratory, Oak Ridge, Tennessee. https:/​/doi.org/10.3334/CDIAC/otg.WOCE\_A25. http:/​/cdiac.ornl.gov/ftp/oceans/CARINA/Discovery/74DI230/]
#ref-entry[Armstrong RA, Lee C, Hedges JI, Honjo S, Wakeham SG (2002) A new mechanistic model for organic carbon fluxes in the ocean based on the quantitative association of POC with ballast miner- als.]
#ref-entry[Deep-Sea Res II 49:219–236]
#ref-entry[Bach LT, Taucher J (2019) CO2 effects on diatoms: a synthesis of more than a decade of ocean acidification experiments with nat- ural communities.]
#ref-entry[Ocean Sci 15:1159–1175]
#ref-entry[Bach LT, Riebesell U, Gutowska MA, Federwisch L, Schulz KG (2015) A unifying concept of coccolithophore sensitivity to changing carbonate chemistry embedded in an ecological frame- work.]
#ref-entry[Prog Oceanogr 135:125–138]
#ref-entry[Bach LT, Boxhammer T, Larsen A, Hildebrandt N, Schulz KG, Riebesell U (2016) Influence of plankton community structure on the sinking velocity of marine aggregates.]
#ref-entry[Glob Biogeochem Cy- cles 30:1145–1165]
#ref-entry[Bach LT, Alvarez-Fernandez S, Hornick T, Stuhr A, Riebesell U (2017) Simulated ocean acidification reveals winners and losers in coastal phytoplankton. PLoS ONE 12(11):e0188198]
#ref-entry[Barker S, Higgins JA, Elderfield H (2003) The future of the carbon cycle: review, calcification response, ballast and feedback on at- mospheric CO2.]
#ref-entry[Philos Trans Roy Soc Lond a: Math Phys Eng Sci 361(1810):1977–1999]
#ref-entry[Boyd PW, Doney SC (2002) Modelling regional responses by marine pelagic ecosystems to global climate change. Geophys Res Lett 29(16):53-2–53-4]
#ref-entry[Broecker WS, Takahashi T (1966) Calcium carbonate precipitation on the Bahama Banks. J Geophys Res 171:1575–1602]
#ref-entry[Cyronak T, Schulz KG, Jokiel PL (2016a)]
#ref-entry[The Omega myth: what really drives lower calcification rates in an acidifying ocean.]
#ref-entry[ICES J Mar Sci 73:558–562]
#ref-entry[Cyronak T, Schulz KG, Jokiel PL (2016b) Response to Waldbusser et al. (2016b): ‘Calcium carbonate saturation state: on myths and this or that stories’.]
#ref-entry[ICES J Marine Sci 7:569–571]
#ref-entry[Dickson AG (1981) An exact definition of total alkalinity and a procedure for the estimation of alkalinity and total inorganic carbon from titration data.]
#ref-entry[Deep-Sea Res 28:609–623]
#ref-entry[Dickson AG, Millero FJ (1987) A comparison of the equilibrium constants for the dissociation of carbonic acid in seawater media.]
#ref-entry[Deep-Sea Res 34:1733–1743]
#ref-entry[De La Rocha C, Passow U (2014) 8.4—The biological pump. In: Holland H, Turekian K (eds) Treatise on geochemistry, vol 8, 2nd edn. Elsevier, Amsterdam, pp 93–122]
#ref-entry[Eakins BW, Sharman GF (2010) Volumes of the world’s oceans from ETOPO1. NOAA National Geophysical Data Center, Boul- der, CO. Available at https:/​/www.ngdc.noaa.gov/mgg/global/ etopo1\_ocean\_volumes.html. Accessed 22 Feb 2022]
#ref-entry[Eyre BD, Cyronak T, Drupp P, De Carlo EH, Sachs JP, Andersson AJ (2018) Coral reefs will transition to net dissolving before end of century. Science 359:908–911 Falkowski P, Scholes RJ, Boyle E, Canadell J, Canfield D, Elser J, Gruber N, Hibbard K, Hoegberg P, Linder S, Mackenzie FT, Moore B III, Pedersen T, Rosenthal Y, Seitzinger S, Smetacek V, Steffen W (2000) The global carbon cycle: a test of our knowl- edge of Earth as a system. Science 290:291–296]
#ref-entry[Feely RA, Sabine CL, Millero FJ, Langdon C, Fine RA, Bullister JL, Hansell DA, Carlson CA, McNichol A, Key RM, Byrne RH, Wanninkhof R (2013a) Dissolved inorganic carbon (DIC), to- tal alkalinity, dissolved organic carbon (DOC), chlorofluorocar- bons, temperature, salinity and other hydrographic and chemi- cal variables collected from discrete samples and profile observa- tions during the R/V Roger Revelle Cruise CLIVAR\_P16S\_2005 (EXPOCODE 33RR20050109) in the South Pacific Ocean from 2005-01-09 to 2005-02-19 (NODC Accession 0108095). Ver- sion 3.3. National Oceanographic Data Center, NOAA. Dataset. https:/​/doi.org/10.25921/09v7-bq08]
#ref-entry[Feely RA, Sabine CL, Millero FJ, Langdon C, Fine RA, Bullister JL Hansell DA, Carlson CA, McNichol A, Key RM, Byrne RH, Wanninkhof R (2013b) dissolved inorganic carbon (DIC), total alkalinity, pH on total scale, partial pressure of carbon dioxide (pCO2), temperature, salinity and other hydrographic and chem- ical variables collected from discrete samples and profile obser- vations during the R/V Thomas G. Thompson Cruise CLIVAR\_ P16N\_2006 (EXPOCODE 325020060213) in the Pacific Ocean from 2006-02-13 to 2006-03-30 (NODC Accession 0108062). Ver- sion 2.2.]
#ref-entry[National Oceanographic Data Center, NOAA. Dataset. https:/​/doi.org/10.25921/bvaz-zm17]
#ref-entry[Feely RA, Sabine CL, Dickson AG, Wanninkhof R, Hansell DA (2013c) Dissolved inorganic carbon (DIC), total alkalinity, tem- perature, salinity and other variables collected from discrete sam- ple and profile observations during the R/V Roger Revelle Cruise CLIVAR\_I08S\_2007 (EXPOCODE 33RR20070204) in the In- dian Ocean from 2007-02-04 to 2007-03-17 (NODC Accession 0108119). Version 2.2.]
#ref-entry[National Oceanographic Data Center, NOAA. Dataset. https:/​/doi.org/10.3334/CDIAC/OTG.CLI- VAR-I08S-2007]
#ref-entry[Feely RA, Sabine CL, Millero FJ, Wanninkhof R, Hansell DA (2013d) Dissolved inorganic carbon (DIC), total alkalinity, pH on sea water scale, temperature, salinity and other variables col- lected from discrete sample and profile observations during the R/V Roger Revelle Cruise CD139, CLIVAR I09N\_2007 (EX- POCODE 33RR20070322) in the Indian Ocean from 2007-03- 22 to 2007-05-01 (NODC Accession 0110791). Version 2.2. Na- tional Oceanographic Data Center, NOAA. Dataset. https:/​/ doi.org/10.3334/CDIAC/OTG.CLIVAR-I09N-2007]
#ref-entry[Friedlingstein P et al. (2022)]
#ref-entry[Global Carbon Budget 2022.]
#ref-entry[Earth Syst Sci Data 14:3811–4900. https:/​/essd.copernicus.org/ar- ticles/14/4811/2022/essd-14-4811-2022-discussion.html Gafar NA, Eyre BD, Schulz KG (2019) Particulate inorganic to organic carbon production as a predictor for coccolithophorid sen- sitivity to ongoing ocean acidification. Limnol Oceanogr Lett 4:62–70 Gattuso J-P, Hansson L (2011. Ocean acidification.]
#ref-entry[Oxford University Press, Oxford, p 408]
#ref-entry[Goyet C, Key RM, Sullivan KF, Tsuchiya M (1997) Carbon dioxide, hydrographic, and chemical data obtained during the R/V Thomas Washington Cruise TUNES-1 in the equatorial Pacific Ocean (WOCE Section P17C). ORNL/CDIAC-99, NDP- 062. Carbon Dioxide Information Analysis Center, Oak Ridge National Laboratory, Oak Ridge, Tennessee. https:/​/doi. org/10.3334/CDIAC/otg.ndp062]
#ref-entry[Green MA, Hishikawa Y, Dunlop ED, Levi DH, Hohl-Ebinger J, Ho-Baillie AWY (2018) Solar cell efficiency tables (version 51). Prog Photovolt Res Appl 26(1):3–12 IEA (International Energy Agency) (2020) Global energy review 2020. https:/​/www.iea.org/reports/global-energy-review-2020/ renewables. Accessed 11 Jan 2022 IPCC (Intergovernmental Panel on Climate Change) (1990) Climate Change. In: Houghton J, Jenkins G, Ephraums J (eds) The IPCC Scientific Assessment, Working Group I. Cambridge University Press, Cambridge, p 351. Available at https:/​/www.ipcc.ch/site/ assets/uploads/2018/03/ipcc\_far\_wg\_I\_full\_report.pdf. Accessed 7 Feb 2022 IPCC (Intergovernmental Panel on Climate Change) (2013) In: Stocker TF, Qin D, Plattner G-K, Tignor M, Allen SK, Bo- schung J, Nauels A, Xia Y, Bex V, Midgley PM (eds) Climate Change 2013: the physical science basis. Contribution of Work- ing Group I to the Fifth Assessment Report of the Intergovern- mental Panel on Climate Change. Cambridge University Press, Cambridge, p 1535. Available at https:/​/www.ipcc.ch/report/ ar5/wg1/. Accessed 7 Feb 2022 IPCC (Intergovernmental Panel on Climate Change) (2018) Summary for policymakers. In: Masson-Delmotte V, Zhai P, Pörtner HO, Roberts D, Skea J, Shukla PR, Pirani A, Moufouma-Okia W, Péan C, Pidcock R, Connors S, Matthews JBR, Chen Y, Zhou X, Gomis XI, Lonnoy E, Maycock T, Tignor M, Water- field T (eds) Global warming of 1.5 °C. An IPCC special report on the impacts of global warming of 1.5 °C above pre-indus- trial levels and related global greenhouse gas emission pathways, in the context of strengthening the global response to the threat of climate change, sustainable development, and efforts to eradi- cate poverty. World Meteorological Organization, Geneva, p 24. Available at https:/​/www.ipcc.ch/sr15/chapter/spm/. Accessed 7 Feb 2022 IPCC (Intergovernmental Panel on Climate Change) (2021) In: Masson-Delmotte V, Zhai P, Pirani A, Connors SL, Péan C, Berger S, Caud N, Chen Y, Goldfarb L, Gomis MI, Huang M, Leitzell K, Lonnoy E, Matthews JBR, Maycock TK, Waterfield T, Yele- kçi O, Yu R, Zhou B (eds) Climate Change 2021: the physical sci- ence basis. Contribution of Working Group I to the Sixth Assess- ment Report of the Intergovernmental Panel on Climate Change. Cambridge University Press, Cambridge (in press)]
#ref-entry[Kirschbaum MUF, Zeng G, Ximenes F, Giltrap DL, Zeldis JR (2019) Towards a more complete quantification of the global car- bon cycle. Biogeosciences 16:831–846]
#ref-entry[Klaas C, Archer DE (2002) Association of sinking organic matter with various types of mineral ballast in the deep sea: implica- tions for the rain ratio. Glob Biogeoch Cycles 16(4):63-1–63-14]
#ref-entry[Kroeker KJ, Kordas RL, Crim RN, Singh GG (2010) Meta-analysis reveals negative yet variable effects of ocean acidification on ma- rine organisms.]
#ref-entry[Ecol Lett 13:1419–1434]
#ref-entry[Kroeker KJ, Kordas RL, Crim R, Hendriks IE, Ramajo L, Sing GS, Duarte CM, Gattuso J (2013) Impacts of ocean acidification on marine organisms: quantifying sensitivities and interaction with warming.]
#ref-entry[Glob Change Biol 19:1884–1896]
#ref-entry[Kvale K, Koeve W, Mengis N (2021) Calcifying phytoplankton demonstrate an enhanced role in greenhouse atmospheric CO2 regulation.]
#ref-entry[Front Mar Sci 7:583989]
#ref-entry[Le Quéré C, Andrew RM, Friedlingstein P, Sitch S, Hauck J, Pongratz J, Pickers PA, Korsbakken JI, Peters GP, Canadell JG, Ar- neth A, Zheng B (2018) Global carbon budget 2018. Earth Syst Sci Data 10(4):2141–2194]
#ref-entry[Maugendre L, Guieu C, Gattuso J-P, Gazeau F (2017) Ocean acidification in the Mediterranean Sea: Pelagic mesocosm experiments. a synthesis.]
#ref-entry[Estuarine Coastal Shelf Sci 186:1–10]
#ref-entry[Mehrbach C, Culberson CH, Hawley JE, Pytkowicz RM (1973) Measurement of the apparent dissociation constants of car- bonic acid in seawater at atmospheric pressure.]
#ref-entry[Limnol Oceanogr 18:897–907]
#ref-entry[Pelejero C, Calvo E, Hoegh-Guldberg O (2010) Paleo-perspectives on ocean acidification. Trends Ecol Evol 25(6):332–344]
#ref-entry[Peltola E, Wanninkhof R, Feely RA, Hansell DA, Castle RD, Greeley D, Zhang J-Z, Millero FJ, Gruber N, Bullister JL, Taylor G (2013) Partial pressure (or fugacity) of carbon dioxide, dis- solved inorganic carbon, pH, alkalinity, temperature, salinity and other variables collected from discrete sample and profile ob- servations using alkalinity titrator, CTD and other instruments from NOAA Ship RONALD H. BROWN in the North Atlan- tic Ocean and South Atlantic Ocean from 2003-06-04 to 2003-08- 11 (NODC Accession 0108061). Version 3.3.]
#ref-entry[National Oceano- graphic Data Center, NOAA. Dataset. https:/​/doi.org/10.3334/ CDIAC/OTG.NDP085]
#ref-entry[Petrou K, Baker KG, Nielsen DA, Hancock AM, Schulz KG, Davidson AT (2019) Acidification diminishes diatom silica production in the Southern Ocean.]
#ref-entry[Nat Clim Chang 9:781–786]
#ref-entry[Pongratz J, Reick CH, Raddatz T, Claussen M (2009) Effects of anthropogenic land cover change on the carbon cycle of the last millennium.]
#ref-entry[Glob Biogeochem Cycles 23:Gb4001]
#ref-entry[Riebesell U, Gattuso JP (2014) Lessons learned from ocean acidification research.]
#ref-entry[Nat Clim Change 5:12–14]
#ref-entry[Riebesell U, Körtzinger A, Oschlies A (2009) Sensitivities of marine carbon fluxes to ocean change. Proc Natl Acad Sci 106(49):20602– 20609]
#ref-entry[Riebesell U, Aberle-Malzahn N, Achterberg EP, AlguerólMuñiz M, Alvarez-Fernandez S, Arístegui J, Bach LT, Boersma M, Box- hammer T, Guan W, Haunost M (2018) Toxic algal bloom in- duced by ocean acidification disrupts the pelagic food web.]
#ref-entry[Nat Clim Change 8:1082–1086]
#ref-entry[Rossoll D, Bermúdez R, Hauss H, Schulz KG, Riebesell U, Sommer U Winder M (2012) Ocean acidification-induced food quality de- terioration constrains trophic transfer. PloS one 0034737]
#ref-entry[Rost B, Riebesell U (2004) Coccolithophores and the biological pump responses to environmental changes. In: Thierstein H, Young J (eds) Coccolithophores: from molecular processes to global impact. Springer, Berlin, pp 99–125]
#ref-entry[Sarmiento JL, Gruber N (2006) Ocean biogeochemical dynamics.]
#ref-entry[Princeton University Press, Princeton, p 503]
#ref-entry[Schulz KG, Riebesell U (2011) Versauerung des Meerwassers durch anthropogenes CO2. In: Lozán J, Graßl H, Reise K (eds) Warn- signal Klima: Die Meere - Änderungen und Risiken. Universität Hamburg, Hamburg, pp 160–163]
#ref-entry[Schulz KG, Bach LT, Bellerby RGJ, Bermúdez R, Büdenbender J, Boxhammer T, Czerny J, Engel A, Ludwig A, Meyerhöfer M, Larsen A, Paul AJ, Sswat M, Riebesell U (2017) Phytoplankton blooms at increasing levels of atmospheric carbon dioxide: ex- perimental evidence for negative effects on prymnesiophytes and positive on small picoeukaryotes.]
#ref-entry[Front Marine Sci 4:64]
#ref-entry[Schulz KG, Hartley S, Eyre BD (2019) Upwelling amplifies ocean acidification on the East Australian Shelf: implications for ma- rine ecosystems. Front Mar Sci 6:636 Trèguer P, Bowler C, Moriceau B, Dutkiewicz S, Gehlen M, Aumont O, Bittner L, Dugdale R, Finkel Z, Iudicone D, Jahn O, Guidi L, Lasbleiz M, Leblanc K, Levy M, Pondaven P (2018) Influence of diatom diversity on the ocean biological carbon pump.]
#ref-entry[Nat Geo- sci 11:27–37]
#ref-entry[Waldbusser G, Hales B, Haley BA (2016) Calcium carbonate saturation state: on myths and this or that stories.]
#ref-entry[ICES J Mar Sci 73:569–571]
#ref-entry[Wanninkhof R, Doney SC, Castle RD, Millero FJ, Bullister JL, Hansell DA, Warner MJ, Langdon C, Johnson GC, Mordy C (2013) Partial pressure (or fugacity) of carbon dioxide, dissolved inorganic carbon, pH, alkalinity, temperature, salinity and other variables collected from discrete sample and profile observations using alkalinity titrator, barometric pressure sensor and other instruments from NOAA Ship RONALD H. BROWN in the South Atlantic Ocean, South Pacific Ocean and Southern Oceans from 2005-01-11 to 2005-02-24 (NODC Accession 0108153). Ver- sion 3.3.]
#ref-entry[National Oceanographic Data Center, NOAA. Dataset. https:/​/doi.org/10.3334/CDIAC/OTG.NDP087]
#ref-entry[Zeebe RE, Wolf-Gladrow D (2001) CO2 in seawater: equilibrium, kinetics, isotopes. Elsevier oceanography series, vol 65. Elsevier Sci- ence BV, Amsterdam, p 346 Open Access This chapter is licensed under the terms of the Creative Commons Attribution 4.0 International License (http:/​/creativecom- mons.org/licenses/by/4.0/), which permits use, sharing, adaptation, distribution and reproduction in any medium or format, as long as you give appropriate credit to the original author(s) and the source, provide a link to the Creative Commons license and indicate if changes were made. The images or other third party material in this chapter are included in the chapter’s Creative Commons license, unless indicated other- wise in a credit line to the material. If material is not included in the chapter’s Creative Commons license and your intended use is not permit- ted by statutory regulation or exceeds the permitted use, you will need to obtain permission directly from the copyright holder.]

