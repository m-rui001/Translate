#import "../template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

#heading(level: 1, outlined: true, bookmarked: true)[第 5 章　钕同位素在矿床与成矿省中的应用：区域同位素填图与成矿系统概念]
#block(width: 100%, above: 0.1em, below: 1.0em)[
  #set par(first-line-indent: 0pt)
  #text(size: 10.2pt, fill: luma(55))[David C. Champion、David L. Huston]
]
#heading(level: 2, outlined: true, bookmarked: true)[摘要]
尽管放射性同位素历来被用于矿床成因研究中，用于年龄测定和作为示踪剂，但在这里，我们记录了区域和大陆尺度的 Sm-Nd 同位素数据和衍生同位素图的使用，以协助成矿解释，包括识别成矿地体。对于 Sm-Nd 系统，计算出的 Nd 模型年龄与时间无关，对于小比例尺同位素图最有价值。通常，当岩石的同位素特征与模拟（地幔）储层处于同位素平衡时，使用一阶段或两阶段贫化地幔模型年龄（T#sub[DM,]; T#sub[2DM];）来推断年龄。另一个优点是，Nd 模型年龄通过多种假设提供了对某个区域大陆地壳的大致年龄的估计。因此，由花岗岩等岩石构建的区域和大陆尺度 Nd 模型年龄图可以有效地对中下地壳进行采样，因此可以提供约束区域内地壳性质的代理。它们在成矿分析中的应用越来越广泛，特别是与成矿系统方法相结合时，该方法认识到矿床是从矿芽到克拉通的地质过程的结果。这些地图可以根据经验和/或预测来识别和定位可能指示成矿地体或构成成矿地体一部分的大部分成矿系统。这里提供的例子包括观察到的矿产区和同位素域之间的空间关系；识别古老和/或厚的克拉通块体；确定有利于矿化的构造体系；识别可能表明裂谷或原始弧的同位素幼年带；识别界定成矿地体边界或描绘流体通道的地壳断裂；以及作为基线图。当然，对 Sm-Nd 和类似同位素图的任何分析都基于与地质、地球化学和地球物理信息数据的整合。未来该领域的研究应重点关注全省乃至全球范围内整个岩石圈的时空演化，以更有效地瞄准矿产勘查。这必须涉及放射性同位素数据与其他数据的整合，特别是地球物理数据，其优点是能够直接对地壳和岩石圈进行成像，并且与总是不完整的同位素数据集相比具有更连续的性质。

#heading(level: 2, outlined: true, bookmarked: true)[1 引言]

钐-钕 (Sm-Nd) 同位素通常用于经济地质学研究，不仅用于地质年代学，还用作对矿化和地质过程提供约束的示踪剂。作为示踪剂 Sm-Nd 数据限制了矿化的年龄和来源、流体通道、金属来源和矿化过程。有大量关于放射性同位素的使用的文献；评论论文包括 Tosdal 等人。 (1999)，兰伯特等人。 (1999)，以及 Ruiz 和 Mathur 1999)。最近，Sm-Nd 等同位素的使用已扩展到区域规模的成矿分析，重要的是利用来自矿化和未矿化岩石的同位素数据（例如，Champion 2013；Champion 和 Huston 2016）。这是建立在认识到区域尺度同位素数据可以帮助识别成矿地体的基础上的（Zartman 1974；Farmer 和 DePaolo 1984；Wooden 等人 1998）。这种方法受益于现有的大量同位素数据和图形软件，这使得能够快速、可重复地生成区域到大陆尺度的同位素图。 Sm-Nd 系统的例子包括 Cassidy 等人的研究。 (2002)、Champion 和 Cassidy (2007、2008)、Champion (2013)、Huston 等人。 (2014)，莫尔等人。 （2013）和吴等人。 （2021）。 Champion (2013) 的澳大利亚地图是第一张针对整个大陆制作的 Sm-Nd 同位素图，是在澳大利亚大陆范围内绘制的。

在 Zartman (1974) 等开创性研究之后，同位素分布模式对于成矿作用的有用性已得到越来越多的认可。尽管这些研究最初受到经验主义的推动（Zartman 1974；Wooden 等人 1998；Cassidy 和 Champion 2004；Huston 等人 2005、2014），但现在受到成矿系统概念的强烈影响（Wyborn 等人 1994），该概念认识到矿床虽然规模较小，但却是由发生的地质过程产生的，并且可以在更大尺度上绘制地图（图 1：例如，McCuig 等人，2010 年；Hronsky 等人，2016 年；区域 Sm-Nd 同位素图最有用的是较大的营地到大陆尺度的尺度，例如推断大陆到省尺度的岩石圈结构和建筑。这不仅将已知的矿床置于背景中，而且还允许通过限制地球动力学环境、流体和岩浆路径以及能源和金属来源来瞄准未发现的矿床。

#fig("1", [成矿系统模型和示例。成矿系统模型，说明生产矿床所需的一系列过程。这些过程在一系列空间和时间尺度上运行（根据 Huston 等人，2016 年修改）。 b 卡通图解说明对于特定矿床可能重要的潜在过程。请注意相对于矿床规模的较大规模范围（根据澳大利亚科学院 2012 年进行了广泛修改）], "ch05_fig01.jpg", width: 11.67cm)

因此，本贡献详细介绍了 Sm-Nd 同位素系统，该系统已使用了 40 多年（Farmer 和 DePaolo 1983、1984；Bennett 和 DePaolo 1987），并且有大型区域同位素数据集可用（例如 Fraser 等人 2020）。它讨论了 Sm-Nd 同位素和同位素图对不同成矿系统的用途和影响，重点关注克拉通到地区尺度。例子包括识别通常控制矿化地点的岩石圈边界，利用同位素特征确定肥沃的成矿区，以及根据同位素特征确定对矿化至关重要的岩石类型。我们提出了 Sm-Nd 系统的一般原理；识别与时间无关的同位素变量；并展示如何使用这些变量来生成对成矿研究有用的同位素图。这里提出的大部分讨论和用法都适用于其他同位素系统，特别是 Lu-Hf（Osei 等人，2021；Waltenberg 2023）和 U-Th-Pb（Champion 和 Huston，2016；Huston 和 Champion 2023）。

#heading(level: 2, outlined: true, bookmarked: true)[2 Sm–Nd 同位素体系]

由于有许多关于同位素系统学的综述（例如，Faure 1977；Dickin 1995），特别是关于 Sm-Nd 系统的综述（例如，DePaolo 1988；Champion 和 Huston 2016），因此这里仅提供简要介绍。

描述 Sm-Nd 系统随时间演化的方程可以写成如下：

#eqn("1", $ (""^143 "Nd" /""^144 "Nd")_(("now")) = (""^143 "Nd" /""^144 "Nd")_(("initial")) + (""^147 "Sm" /""^144 "Nd")_(("now")) * ("e"^(lambda "t") - 1) $)

其中： λ = #super[147];Sm 至 #super[143];Nd 的衰变常数（6.54 × 10#super[–12]; yr#super[-1];：Dickin 1995），（现在）= 当前测量的同位素丰度，（初始）= 过去时间 t 时的同位素丰度，t = 最后一次同位素扰动岩石的年龄（以年为单位）。同位素扰动年龄可以记录岩石的岩浆年龄、变质年龄或成矿年龄。

对于成矿研究中经常使用的示踪剂应用，通常更有用的初始母体/子体比率（初始比率）可以确定如下：

#eqn("2", $ (""^143 "Nd" /""^144 "Nd")_(("initial")) = (""^143 "Nd" /""^144 "Nd")_(("now")) - (""^147 "Sm" /""^144 "Nd")_(("now")) * ("e"^(lambda "t") - 1) $)

初始 #super[143];Nd/#super[144];Nd 比率可以报告为与球粒陨石地球参考模型的偏差（ε#sub[Nd];，以万分之一报告）（CHUR = 球粒陨石均匀储层：DePaolo 和 Wasserburg 1976）：

#eqn("3", $ epsilon_("Nd") = 10000 * [(""^143 "Nd" /""^144 "Nd")_("Sample" ("T")) - (""^143 "Nd" /""^144 "Nd")_("CHUR" ("T"))] / (""^143 "Nd" /""^144 "Nd")_("CHUR" ("T")) $)

尽管使用了初始 #super[143];Nd/#super[144];Nd 比率和 ε#sub[Nd]; 值，但后者在 ε#sub[Nd]; 时间图上具有优势，其中耗尽的地幔和地壳储层具有明显的特征。

#heading(level: 2, outlined: true, bookmarked: true)[3 Sm–Nd 地球化学体系]

同位素系统的行为和同位素数据的解释主要是母体同位素和子体同位素的相对地球化学行为的函数。对于 Sm-Nd 同位素系统，母体同位素和子体同位素都是镧系元素或稀土元素 (REE)，它们都具有非常相似的地球化学性质。因此，Sm 和 Nd 在大多数地质过程中具有相似的、可预测的地球化学行为，导致常见地壳岩石中 Sm/Nd 的分馏非常小，且变化极小（表 1）。确实发生的分馏主要与镧系元素收缩有关，其中原子序数较高的镧系元素的原子半径逐渐变小。因此，Nd比Sm更不相容，并且Nd优先富集在熔体中。因此，部分熔化和分步结晶等过程会导致差异化程度更高的端元中轻稀土含量更高，Sm/Nd 比率更低（DePaolo 1988）。因此，地壳富含轻稀土元素，并且与补充贫化的地幔储层相比，其 Sm/Nd 含量也较低。地幔和地壳储层的 Sm/Nd 差异导致这两个储层随时间的推移而出现不同的同位素行为（DePaolo 和 Wasserburg 1976；Bennett 和 DePaolo 1987；DePaolo 1988；表 1；图 2）。

#tabcap("1", [地幔和地壳储层的平均 Nd 和 Sm 浓度（百万分之一）以及 Sm/Nd 比率])
#block(width: 100%, breakable: true)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #set text(size: 8.4pt)
  #table(
    columns: (0.250fr, 0.250fr, 0.250fr, 0.250fr,),
    inset: 4.2pt,
    stroke: 0.35pt + luma(160),
    align: (x, y) => if y < 1 { center + horizon } else { left + top },
    table.header(
      table.cell(fill: accent-soft)[储库],
      table.cell(fill: accent-soft)[Nd],
      table.cell(fill: accent-soft)[Sm],
      table.cell(fill: accent-soft)[Sm/Nd],
    ),
    [上地壳],
    [27],
    [4.7],
    [0.17],
    [中地壳],
    [25],
    [4.6],
    [0.18],
    [下地壳],
    [11],
    [2.8],
    [0.26],
    [全地壳],
    [20],
    [3.9],
    [0.20],
    [OIB],
    [38.5],
    [10.0],
    [0.26],
    [MORB],
    [9.8],
    [3.25],
    [0.26],
    [E-MORB],
    [9.0],
    [2.6],
    [0.29],
    [N-MORB],
    [7.3],
    [2.63],
    [0.36],
    [亏损地幔],
    [0.71],
    [0.27],
    [0.38],
    [硅酸盐土],
    [1.25],
    [0.41],
    [0.33],
    [散装土],
    [0.84],
    [0.27],
    [0.32],
    [球粒陨石],
    [0.474],
    [0.154],
    [0.32],
  )
]

#fig("2", [Epsilon Nd (ε#sub[Nd];) 通过时间和模型年龄图（在 Champion 2013 之后修改）。 a 大陆地壳储层与互补贫化地幔储层中ε#sub[Nd];的时间积分行为。稀土元素示意图显示了储层之间 Sm/Nd 比率（标准化为球粒陨石）的理想化变化。 CHUR 等于球粒状均匀储层。 b Nd 模型年龄。单级 Nd 模型年龄（T#sub[CHUR];、T#sub[DM];）假设 Sm/Nd 没有分馏（= 测量的比率）。样本演化曲线与地幔演化曲线（球粒岩 (CHUR) 或贫化地幔 (DM)）的交点定义了模型年龄。两阶段模型年龄 (T#sub[2DM];) 假设在原岩地壳历史的某个时刻 Sm/Nd 发生了变化。对于长英质岩浆岩来说，这通常是岩浆时代。对于早于岩浆年龄的年龄，使用模型 #super[147];Sm/#super[144];Nd 比率，通常是平均大陆地壳的比率。为了计算 ε#sub[Nd];，必须为 DM 和 CHUR 储层分配 #super[147];Sm/#super[144];Nd 和 #super[143];Nd/#super[144];Nd 的值。这里使用的 DM 值分别是 0.2136 和 0.513163], "ch05_fig02.jpg", width: 15.13cm)

#super[147];Sm (10#super[6]; Gyr) 的长半衰期和镧系元素的地球化学特性使 Sm-Nd 系统成为记录地壳发育的理想选择。由于半衰期长，Nd 同位素特征的显着变化需要很长的时间范围，这使得 Sm-Nd 系统对于识别古代地壳非常有用。通过将幼年地幔成分掺入花岗质岩浆中，添加同位素幼年物质的同位素效应主要取决于添加的幼年物质的体积。由于相对于地幔物质而言，稀土元素在花岗岩中富集，因此花岗岩的 Nd 同位素特征通常对添加大量此类地幔物质不敏感。例如，柯克兰等人。 (2013) 表明，澳大利亚中部马斯格雷夫省元古代富含 REE 的花岗岩的同位素特征对添加多达 85% 的地幔输入不敏感。虽然是一个极端的例子，但这种行为意味着 Sm-Nd 系统可以用来有效地“透视”许多地壳过程，并可以提供有关岩石来源性质的信息（DePaolo 1988）。对于花岗岩等大量地壳岩石来说，这提供了一个潜在的强大代理来限制花岗岩内出现的各种地壳块的性质，即实际上广泛地绘制了地壳图，从而绘制了地壳生长的时间，如 Bennett 和 DePaolo (1987) 所证明的那样。

#heading(level: 2, outlined: true, bookmarked: true)[4 模式年龄与存留年龄]

虽然初始比率和相关测量（如 ε#sub[Nd];）在比较相似年龄的岩石时很有用，但方程式中隐含的时间因素。 (2)和(3)使得不同年龄的岩石的比较变得有问题。这个问题可以通过计算模型年龄来解决，即测量的岩石最后与从中提取岩石的模型储层处于同位素平衡时的年龄。如果根据同一模型计算模型年龄，则它是对 Sm-Nd 系统中不同年龄岩石的同位素数据进行空间比较的最简单方法。由Sm-Nd系统确定的模型年龄（Nd模型年龄）近似于一个省大陆地壳的平均年龄（McCulloch和Wasserburg 1978；DePaolo 1981、1988；Farmer和DePaolo 1983、1984；Liew和McCulloch 1985；Bennett和DePaolo 1987；McCulloch 1987；图1）。 2）由于地幔和地壳储层中 Nd 同位素特征的不同时间积分行为（图 2），以及许多地壳过程中 Sm/Nd 的“最小”变化。因此，Nd 模型年龄估计的是岩石与其模拟来源（通常是贫乏地幔）分离的时间。这种方法对于岩浆岩最有用，但已用于所有岩石类型（McCulloch 和 Wasserburg 1978）。

尽管历史上模型年龄是假设球粒状地幔（T#sub[CHUR];）计算的，但在认识到贫化上地幔是提取地壳的主要储层之后，现在大多数模型年龄都是假设贫化地幔作为源地计算的（T#sub[DM];：DePaolo 1981，1988）。已经开发了几种模型来模拟贫化地幔的演化。其中包括假设地幔日益耗尽的模型（DePaolo 1981），以及本文使用的线性耗尽模型，该模型假设从 ε#sub[Nd]; = 0（约 4.56 Ga 到今天的 + 10）线性耗尽（图 2）。 McCulloch (1987) 还开发了一个线性模型，假设损耗从 2.75 Ga 开始。最近的研究表明，地幔的年龄大约为 2.75 Ga。 3.5–3.7 Ga 可能是球粒陨石（例如，Hiess 和 Bennett 2016），因此模型与 McCulloch（1987）类似，但耗尽开始于约 3.5-3.7 Ga。 3.5–3.7 Ga 可能更有效。然而，这是一个有争议的活跃研究领域。它主要基于 Lu-Hf 研究，很明显，Sm-Nd 可能与 Lu-Hf 同位素系统脱钩（例如，Vervoort 2011；Vervoort 等人 2019、2020），Sm-Nd 的损耗开始得更早。这种明显的解耦可能反映了 Sm-Nd 系统的干扰（例如，Hammerli 和 Kemp 2021）。在这个问题得到解决之前，我们仍然使用回到 4.5 Ga 的线性耗尽模型作为耗尽地幔生长曲线和计算 Nd 模型年龄的首选模型。线性消耗模型导致较旧的计算模型年龄。鉴于在同位素测绘中，模型年龄的相对空间变化比绝对年龄更受关注，因此模型的选择预计不会对同位素测绘得出的结果和结论产生重大影响。

模型年龄也可以使用单阶段或多阶段（主要是两阶段）模型来确定。单阶段模型（图2）推断，Sm/Nd 的主要变化发生在地幔提取过程中，并且地壳过程（例如，分步结晶、污染、蚀变）并未显着改变该比率。尽管在地球化学上不切实际（参见表 1 中地壳储层的 Sm/Nd 变化），但单阶段模型是许多早期研究的一个特征，并且确实提供了有用的结果（例如，Bennett 和 DePaolo 1987）。当样本演化曲线与地幔演化曲线接近平行时，随着 Sm/Nd 的增加，单阶段模型年龄 (T#sub[DM];) 变得越来越容易出错，因此不应计算 #super[147];Sm/#super[144];Nd 比率超过 1.4-1.5 的模型年龄。这通常不是问题，因为大多数长英质火成岩的 #super[147];Sm/#super[144];Nd 比率在 0.09 和 0.12 之间（例如，Sun 等人，1995）。

两阶段模型年龄（表示为 T#sub[2DM];）通常用于长英质火成岩（Liew 和 McCulloch 1985），以校正由于部分熔融、分步结晶、岩浆混合、污染或热液蚀变导致的 Sm/Nd 比率变化。两阶段模型使用测量的 #super[147];Sm/#super[144];Nd 比率来模拟独立确定的岩石岩浆年龄的演化。从岩浆年龄到模拟提取年龄，假设的 #super[147];Sm/#super[144];Nd 比率用于计算样品演化（图 2）。在本次综述中，使用了 0.11 的 #super[147];Sm/#super[144];Nd 比率，该比率基于 Rudnick 和 Gau (2003) 报道的上大陆 Sm 和 Nd 的平均浓度。对于给定的样本或研究，T#sub[2DM]; 可能比 T#sub[DM]; 年轻或年长，具体取决于假定的年龄以及所使用的测量和假定的 #super[147];Sm/#super[144];Nd 比率。两阶段模型年龄在区域基础上提供更一致的年龄（Champion 和 Cassidy 2008），并允许确定具有高测量值 #super[147];Sm/#super[144];Nd 的样品的年龄。

停留年龄 (T#sub[Res];) 模拟了从地幔中提取的模拟地壳与样本的熔化和结晶之间的年龄差异，也可以用作同位素图中的变量，并使用以下公式计算：

#eqn("4", $ "T"_("Res") = "T"_(2 "DM") - "T"_("magmatic") $)

停留年龄指示了花岗岩源被提取和源被重新加工（熔化）以生产花岗岩之间的时间。由大部分新生（即年轻）地壳改造形成的花岗岩将比由较老地壳形成的花岗岩具有更年轻的存留年龄。将 T#sub[2DM]; 和 T#sub[Res]; 与岩浆年龄和继承锆石年龄等地质年代学数据相结合，可以对某个地区的地壳年龄、地壳改造和熔化的年龄以及单个花岗岩单元的原岩进行限制。

必须强调的是，模型年龄和存留年龄只是模型的表达，模型之间的绝对年龄是不同的。正如许多工作者所讨论的（DePaolo 1988；Kemp 等人 2009；Vervoort 和 Kemp 2016），产生岩石同位素特征的过程是复杂的，并且 Sm-Nd 模型年龄计算包含许多假设，正如上面讨论的以及 Champion 和 Huston（2016 年）以及 Vervoort 和 Kemp（2016 年）详细概述的那样。例如，长英质火成岩的年龄模型，如果从表面上看，意味着所讨论的岩石的来源是均质的，并且是在单一事件中形成的，但这种假设很少是正确的。此外，即使满足这些标准，模型年龄仍然只是一个近似值，具有许多不确定性。有大量证据表明其来源复杂，因为许多研究已经证明了地壳、幼年和同化成分的混合作用（Kemp 等人，2007 年、2009 年；Fisher 等人，2017 年）。在这种复杂的开放系统中，计算出的 Nd 模型年龄最好解释为所有先前地壳生长事件的平均年龄。重要的是，正如 Champion 和 Huston (2016) 所讨论的，最适用的是模式年龄的地区差异，而不是绝对年龄。这些相对变化凸显了地幔通量、地壳生长和地球动力学环境的区域变化。此外，以区域方式使用同位素数据，尤其是在年龄范围较大的区域，往往会消除和淡化这些“次要”影响。正如 Champion 和 Huston (2016) 所示，当考虑到地图比例时，这一点是显而易见的。覆盖较大区域（1000 公里以上）的小尺度图像比大尺度图像（数百公里）表现出的数据分散性明显更少（噪声更少）。使用同位素图时需要考虑这一点，特别是使用大比例尺图时。对于成矿分析，最常用的是大陆到区域尺度的同位素图。

#heading(level: 2, outlined: true, bookmarked: true)[5 成矿系统和 Sm-Nd 同位素特征的时空变化]

成矿系统方法的优点是增加对地质地体（即具有共同构造历史的区域）的 4D（空间和时间）演化的了解，可以有效地更好地了解该地体的成矿作用，从而更有效地进行矿物勘查（McCuaig 等人，2010 年；Huston 等人，2016 年）。这包括获得对地体岩石圈、其结构及其在空间和时间上的演化的更多了解（图1b）。放射性同位素非常适用于地质年代学的目的，并且作为示踪剂，能够限制岩石圈的性质、组成和演化。这种方法的例子，使用Sm-Nd同位素数据与来自长英质火成岩的其他地球化学和地质年代学数据集相结合来帮助限制地壳演化，包括美国西部（例如，Zartman 1974；Farmer和DePaolo 1983、1984；Bennett和DePaolo 1987；Wooden等人1998），以及最近的澳大利亚（Champion和休斯顿 2016）。由于花岗岩主要来源于中下陆壳，其体积可能为X0至X00 km#super[3];，这些岩石可以约束地壳生长的演化。对花岗岩和相关岩石的研究为这些岩石所在的地壳域的起源提供了间接的限制（Farmer 和 DePaolo 1983，1984）。

如上所述，同位素数据中的大多数信息可以通过评估同位素特征的空间和长期变化来获得（图 3）。时间变化可以通过时间切片来包含（例如，Mole et al. 2014；Champion and Huston 2016；Osei et al. 2021），或通过使用与时间无关的同位素变量（例如模型年龄）。记录同位素参数的地理变化依赖于数据分类。区域同位素数据（例如 Nd 模型年龄）的快速、客观可视化最好使用计算机辅助成像（包括插值图像）来生成，其中数据被分组并按类别显示（图 4）。图 4 显示了 Nd 模型年龄的区域变化，与仅从同位素数据推断出的模式（图 3）很好地对应，并限制了皮尔巴拉克拉通的地壳生长。插值的结果在某种程度上取决于所使用的插值过程和用于对插值结果进行分类的技术（即，使用等间隔、百分位数、自然间隔等来识别间隔），这两者都会影响生成的图像。在考虑插值技术后（Slocum 等人，2009 年），Champion 和 Huston（2016 年）得出结论，使用数据值中的自然间隔进行自然邻域分类最适合 Sm-Nd 模型年龄图像，并产生类似于手动轮廓产生的结果。

#fig("3", [西澳大利亚皮尔巴拉克拉通的两阶段贫乏地幔模型年龄 (a) 和 ε#sub[Nd]; (b) 与岩浆年龄（根据 Champion 和 Huston 2016 年修改）。同位素数据点按地质省份进行着色：东皮尔巴拉地体与西皮尔巴拉超地体的卡拉萨、Regal 和 Sholl 地体（见图 4）。东皮尔巴拉地体显示，随着岩浆年龄的降低，ε#sub[Nd]; 逐渐减小，而 T#sub[2DM]; 近似恒定（表 2 中的 1 类行为），这与旧地壳的改造一致，幼年岩浆的参与最少。东皮尔巴拉地体西部的 2.95–2.85 Ga 岩浆活动是个例外，其中包括更重要的幼年岩浆成分（较年轻的 T#sub[2DM];，更正的 ε#sub[Nd];），可能与西皮尔巴拉超地体的地壳生长有关（Champion 和 Smithies 2000；Smithies 等，2005）。数据在空间上如图 4 所示。数据来源如 Champion (2013) 中报告。根据 Champion 和 Huston (2016) 进行修改], "ch05_fig03.jpg", width: 13.60cm)

#fig("4", [西澳大利亚皮尔巴拉克拉通的网格 Nd 两阶段贫乏地幔模型年龄 (T#sub[2DM];) 图。还显示了用于创建网格的同位素数据（Champion 2013 中报告的数据和数据源）。还显示了： Karratha 和 Regal 地体与 Sholl 地体之间的边界（所有三个地体组成了西皮尔巴拉超级地体）；西皮尔巴拉超级地块和东皮尔巴拉地块之间的边界以及东皮尔巴拉地块和库拉纳地块之间的边界（命名法遵循 van Kranendonk 等人，2007 年）。没有样本的区域中的网格颜色基于插值，可能与下面更深的地壳没有关系。根据 Champion 和 Huston (2016) 进行修改], "ch05_fig04.jpg", width: 15.40cm)

同位素参数（例如模型年龄）的绝对值不如地理和/或长期变化有用。 Champion 和 Huston（2016）阐释了此类地图的解释以及它们的优点和缺点。除了数据平滑/平均、无数据区域和插值伪影等问题之外，一致的困难还涉及同位素数据本身的模糊性以及各种可能的解释。这些图像必须与原始数据（ε#sub[Nd]; 时间图和 T#sub[2DM]; 时间图）结合使用，以充分了解每个区块内的同位素特征和复杂性，并与其他地质和地球物理数据结合使用，包括来自其他同位素系统的数据和图像（U–Th–Pb：Huston 和 Champion 2023；Lu–Hf：Osei 等人 2021）。

#heading(level: 2, outlined: true, bookmarked: true)[6 使用放射性同位素图和成矿系统：具体示例]

尽管放射性同位素已在成矿研究中以多种方式使用，但这里感兴趣的是大陆到区域尺度的同位素图。这些比例尺的地图可用于识别各种成矿系统的大比例成分和过程（Champion 和 Huston，2016）：

#bulletlist([确定成矿系统和同位素域之间的关系。例子包括：西澳大利亚 Yilgarn Craton 的造山金、火山成因块状硫化物 (VHMS) 贱金属和科马提岩相关镍矿床 (KANS)（Cassidy 和 Champion 2004；Cassidy 等人 2005；Huston 等人 2005；Mole 等人 2013、2014；Champion 和 Huston 2016；Osei 等人等2021）；美国西部（Zartman 1974）和中亚造山带（Wu et al. 2021）的斑岩铜和钼矿床；和澳大利亚元古代 IOCG 带（Skirrow 2013）。这些经验相关性可以被提取、测试并用作预测工具。奥塞等人。 (2021) 提供了提取和测试 Yilgarn 克拉通同位素特征与矿床之间相关性的一个很好的例子。同样，休斯顿等人。 (2014) 显示了最初在 Yilgarn 克拉通观察到的相关性如何适用于一般的太古代和元古代 VHMS 矿床。], [识别可能具有更大金属禀赋和其他有利成矿特征的克拉通块体（例如，较厚岩石圈区域将地幔熔融集中在其边缘周围（Begg 等人，2010 年；Mole 等人，2014 年）。最近，Hoggard 等人（2020 年）证明，较厚岩石圈边缘与世界沉积物托管金属矿床的位置一致，并提出了长寿命金属矿床的作用。这种古老的稳定边缘在同位素图中应该很明显，Huston 等人（2020）使用 Pb 同位素表明，这种关系确实存在，并且它们的底层地幔岩石圈也可能是为后来的再加工提供金属来源的焦点（例如，Groves 等人，2010）。显示了中亚造山带地壳厚度和同位素特征之间的关系，斑岩铜金和斑岩铜钼矿床的相对分布与同位素特征和地壳厚度有关，斑岩铜金矿床位于同位素较年轻的薄地壳区域。], [建立古老的大陆边缘，特别是增生边缘，这是斑岩铜和相关矿床的有利地点，特别是伴随着幼年同位素特征的地方（Champion 2013；Wu et al. 2021）。这还包括识别和绘制此类增生造山带内大陆碎片的能力。例如，吴等人。 （2021）能够使用 Sm-Nd 同位素测绘来绘制克拉通的范围、微大陆和新生地壳块的位置。坎普等人。 (2009, 2020) 以及 Champion 和 Huston (2016) 根据幼年同位素特征识别了澳大利亚东部的解释岛弧碎片。这些碎片对于后来的成矿系统可能很重要，因为增生造山带可能涉及岩石圈交代作用，并为以后的再加工提供金属来源（Groves 等，2010）。], [识别表明扩张和/或裂谷以及相关矿床的幼年带，例如 VHMS（Huston 等人，2014 年）或原始弧壳中形成的矿床（例如，斑岩铜-金：Champion 和 Huston，2016 年；Wu 等人，2021 年）。], [认识到地壳断裂代表主要断层和缝合线，或者是流体和岩浆的通道（Wooden 等，1998）。这种断裂也可能描绘出成矿地体的边界（VHMS 矿床，Huston 等人，2014 年；斑岩矿床，Zartman 1974 年）。], [构建基线图，确定具有高岩浆（尤其是地幔）通量的空间或时间区域，并且这些区域已被较年轻的地壳生长所覆盖。])

上述许多内容反复组合作用，并在下面进行讨论，以强调从概念成矿系统到勘查目标的步骤（McCuaig 等，2010）。

#heading(level: 3, outlined: true, bookmarked: true)[6.1 Yilgarn克拉通区域钐-钕同位素特征及其与镍、铜-锌-铅和金矿床的关系]

在 Yilgarn 克拉通，Yilgarn 克拉通花岗岩的区域性 Sm-Nd 特征与一系列矿化类型相对应，包括 KANS、VHMS 和造山金矿床（图 5；Cassidy 等，2002，2005；Huston 等，2005，2014；Champion 和 Cassidy，2008）。奥塞等人。 （2021）使用 Sm-Nd 和 Lu-Hf 同位素并采用更严格的统计方法，表明 KANS 矿床在空间上与具有预先存在的演化地壳的地体相关，如 Nd T#sub[2DM]; 模型年龄所确定的（Cassidy 等人，2005 年；图 5）。奥塞等人。 (2021) 完善了这种关系，并表明这些矿床位于较古老的克拉通块体的边缘，而不是内部。尽管科马提石类型和年龄存在差异，但这种关系仍然存在。卡西迪等人。 (2005) 推断造山金矿床与较古老的地壳地体之间的关系，Osei 等人再次更新。 （2021）显示了一种更复杂的关系，尽管仍然位于旧地壳的边缘。 KANS 和 VHMS 矿床之间也存在全球性的对立关系（Groves 和 Batt 1984；Cassidy 等人 2005）。休斯顿等人。 （2005，2014）和 Osei 等人。 (2021)表明，Yilgarn 克拉通的 VHMS 矿床与同位素原始地壳区域有关（Nd 模型年龄接近岩浆年龄，即具有年轻居住（T#sub[Res];）年龄）。后者与年龄无关，并且很容易识别年轻（幼年）与较老的地壳区域。在长英质岩浆年龄范围较小的地区，T#sub[Res]; 图与 T#sub[2DM]; 图非常相似。两者都效果很好，而且 Yilgarn Craton 的 T#sub[Res]; 地图还可以识别幼年带及其与 VHMS 矿床的空间关联。

#fig("5", [a 按大小划分的 Yilgarn 克拉通中金、b 镍（硫化镍）和火山成因块状硫化物 (Pb-Zn) 矿床的位置，叠加在网格两阶段贫乏地幔模型年龄 (T#sub[2DM];) 地图上。由 305 个数据点构建的图像。数据和数据来源参见Champion (2013)，其中数字有所修改。没有样本的区域中的网格颜色纯粹基于插值，可能与下面的地壳没有关系。矿床位置来自澳大利亚地球科学 (2022)。 Cassidy 等人的 Yilgarn Craton 地体边界。 （2006）。 WAE = 西澳大利亚元素，CAE = 中澳大利亚元素。元素边界如休斯顿等人。 （2012）。请参阅 Osei 等人。 (2021) 查看同一地区的更多更新图像。根据 Champion 和 Huston (2016) 进行修改], "ch05_fig05.jpg", width: 13.35cm)

伊尔加恩同位素-矿床对应的原因尚不清楚，特别是镍和金矿床与同位素演化程度更高的地壳之间的联系。在某种程度上，这反映了地壳同位素特征解释的不确定性，即它是成矿系统的直接特征还是仅仅是其他一些重要特征的代表。随后的工作（Huston 等人，2014 年；Osei 等人，2021 年）推断了两者，VHMS 矿床反映了前者，KANS 矿床反映了后者。

金禀赋与中间 T#sub[2DM]; 的同位素域关联的原因更加神秘，并且已经提出了几种机制（Cassidy 等人，2005 年；Osei 等人，2021 年）。布卢伊特等人。 (2010)，Czarnota 等人。 (2010) 和 McCuaig 等人。 (2010) 认为 Nd 模型年龄图确定了古克拉通边缘附近的岩石圈规模结构。这与 Goldfarb 和 Santosh (2014) 的模型没有什么不同，这些模型表明中国胶东省显生宙金矿床中的深层（可能与板片相关）成矿流体沿着大陆尺度断层系统进入上地壳。此类断层发生在旧克拉通边缘附近，很容易通过 Sm-Nd 等同位素系统识别。正如 Osei 等人所概述的那样。 (2021)这些岩石圈结构也可能控制着岩浆的位置，例如sanukitoids和煌岩，提供了金矿床位置与岩浆和可能将金带入地壳的岩浆路径之间的可能联系(例如，Beakhouse 2007)。最近在澳大利亚皮尔巴拉克拉通发现的 Hemi 金矿就是这种可能的 sanukitoid 协会的一个例子（De Gray Mining Ltd 2022）。该矿床以及相关的矿床与大约一条矿带密切相关。 2.945 Ga sanukitoid 侵入位于黑德兰港西南部的 Mallina 盆地，位于一个同位素较年轻的区域，该区域接近 Sholl 地体，但也延伸到邻近较老的东皮尔巴拉地体的最西部分（Smithies 和 Champion 2000；图 3、4）。

#heading(level: 4, outlined: true, bookmarked: true)[6.1.1 同位素域和与科马提岩相关的镍矿床：受岩石圈结构控制？]

许多作者对 Yilgarn 地壳域中 KANS 矿床的分布进行了评估。 Barnes 和 Fiorentini (2010a, b, 2012) 发现，在 Yilgarn，Yilgarn 的镍资源集中在卡尔古利地体，这表明这种集中是由于科马提岩浆大量且长时间地流入卡尔古利地体的因素造成的，遵循 Begg 等人的克拉通边缘模型。 （2010；图6）。该模型表明，来自上涌地幔柱的科马提岩熔体从较厚的岩石圈区域引导到较薄的岩石圈区域，并伴随着减压熔融。 Yilgarn Nd 同位素图（Champion 和 Cassidy，2007 年、2008 年；Mole 等人，2013 年；Osei 等人，2021 年）与该模型一致，因为它清楚地识别了代表旧大陆边缘（Begg 等人，2010 年）和/或边缘盆地（Krapez 等人，2000 年）的两个岩石圈块之间的断裂。摩尔等人。 (2014) 使用继承锆石的 Lu-Hf 数据及其 U-Pb 年龄，表明类似的结构也可能控制了更古老的科马提岩岩浆事件和相关的 KANS 矿床。

#fig("6", [Begg 等人的广义模型。 (2010) 说明了撞击地幔羽流优先流向较薄岩石圈内的硫化镍沉积物，并随后沿着厚岩石圈块（\> 150 km）的边缘定位，例如岩石圈。与介入边缘盆地 (a) 或沿着古老的古边缘 (b)。任一模型都适用于 Yilgarn Craton（图 5）。经 Begg 等人修改。 (2010)], "ch05_fig06.jpg", width: 15.40cm)

地壳同位素图定义了岩石圈结构。贝格等人。 (2010)总结了岩石圈结构，特别是克拉通边缘较薄的岩石圈，更有利于 KANS 和相关矿床的几种机制。这些机制包括地幔柱的优先流动和伴随的部分熔体进入这些区域，以及这些熔体沿着大规模断层系统进入地壳。同位素系统识别了克拉通到地区尺度的有利区域，而其他因素（例如硫的可用性）控制着地区规模的矿化（Fiorentini 等，2012）。

钐-钕同位素图（例如图 5）清楚地识别了旧大陆边缘，并且可用于勘查目标作为识别此类结构的代理。例如，皮尔巴拉的 Nd 同位素图（图 4）识别了旧克拉通边缘，而旧边缘的识别对于许多其他成矿系统也很重要。

对于 Nd 同位素数据和镍矿化之间的相关性还有其他可能的解释。麦奎格等人。 (2010) 和 Fiorentini 等人。 (2012) 强调了其他指标，例如长英质火山岩和 VHMS 沉积物的位置，以识别伸展带，这些伸展带与旧大陆边缘一样，是科马提岩熔岩的另一个活跃通道。这与 Osei 等人的观点一致。 (2021) 他们证明 Ni-Cu-PGE 矿化位于旧地壳的边缘。幼年同位素带还可以识别 Yilgarn 克拉通内明显的主要伸展带，特别是在东部金矿超级地体中。这些幼年同位素带与更多同位素演化带接壤，可以推断 KANS 成矿系统在空间上与二级伸展带密切相关。这两种机制很可能在伊尔加恩克拉通中都起作用，尽管规模不同。

#heading(level: 4, outlined: true, bookmarked: true)[6.1.2 同位素域与火山成因块状硫化物矿床]

休斯顿等人。 (2005, 2014)，以及随后的 Osei 等人。 (2021)，显示了 Yilgarn 克拉通和更年轻的地壳中 VHMS 沉积物分布之间的经验关系，如较年轻的 T#sub[2DM]; 所确定的（图 7）。休斯顿等人。 (2014) 也表明与方铅矿中的 Pb 同位素有类似的关系。他们利用花岗岩中的 Nd 同位素与矿石矿物中的 Pb 同位素特征之间的密切对应关系来表明，幼年 Nd 特征反映了 VHMS 成矿系统的一个关键方面。更重要的是，他们建议该特征可用于预测勘查目标中的 VHMS 矿床。休斯顿等人。 (2014)对此进行了进一步研究，并证明了禀赋与同位素特征之间存在密切关系，至少对于世界各地的太古代（可能还有元古代）VHMS 省份来说是如此。 VHMS 矿床与新生同位素带的关联强烈表明新生地壳生长与 VHMS 矿化之间存在联系。高赋域中的钕和铅数据表明与预先存在的地壳的相互作用有限。休斯顿等人。 (2014) 认为，同位素数据表明拉张带中的 VHMS 矿床具有有利的环境，其特点是高温新生岩浆和广泛的构造。

#fig("7", [加拿大和澳大利亚太古宙克拉通地块中火山成因块状硫化物矿床的铜、锌、铅和铜-铅-锌组合金属赋存量（以吨/公里#super[2];为单位）图，突出显示具有幼年同位素特征的地块（Whundo、Teutonic、Cue和Abitib-Wawa）的蕴藏量要大得多。 Huston 等人的表 3 中的捐赠数据。 （2014），由富兰克林等人更新。 （2005）。根据 Champion 和 Huston (2016) 进行修改], "ch05_fig07.svg", width: 15.40cm)

#heading(level: 3, outlined: true, bookmarked: true)[6.2 氧化铁-铜-金矿床和同位素梯度：绘制旧大陆边缘图？]

Skirrow (2013) 表明，许多氧化铁铜金 (IOCG) 区域与同位素梯度相关（图 8），这是在大陆和区域尺度上观察到的一种关系。这些梯度可能记录了早期的增生大陆边缘。越靠近大陆边缘，同位素特征就越年轻，如美国西南部（Bennett 和 DePaolo，1987 年）和澳大利亚东部塔斯曼造山带（Kemp 等人，2007 年；Champion 等人，2010 年）等大陆边缘所见。 IOCG 省份的增生边际已被推断出来（Skirrow 2013）。其中包括伊萨山地区的 1.85 Ga 和可能约 1.95 Ga（Korsch 等人，2011 年；McDonald 等人，1997 年；Gregory 等人，2008 年），年龄约为 1.95 Ga。南部阿伦塔地区为 1880–1650 Ma（Zhao 和 McCulloch 1995；Scrimgeour 等人，2005）；高勒克拉通地区为 1.85 Ga，可能为 2.5 Ga（Swain 等人，2005；Payne 等人，2009；Korsch 等人，2011；）。正如 Champion 和 Huston (2016) 所指出的，北领地南部的同位素数据向南变得越来越原始，这与相对较长寿命或偶发性的增生边缘一致（图 9）。

#fig("8", [澳大利亚网格化两阶段贫化地幔模型年龄 (T#sub[2DM];) 地图上的氧化铁铜金 (IOCG) 省份图（Champion 2013）。更新自斯基罗 (2013)。正如 Skirrow (2013) 所指出的，这些矿产区与区域 T#sub[2DM]; 地图中的表观梯度（断裂）之间存在良好的相关性。有关 Sm-Nd 数据源，请参阅 Champion (2013)。元素命名遵循 Huston 等人。 (2012)], "ch05_fig08.jpg", width: 15.40cm)

#fig("9", [北领地长英质火成岩的两阶段贫乏地幔模型 (T#sub[2DM];) 年龄与纬度关系（根据 Champion 和 Huston 2016 年修改）。请注意，随着纬度的降低，最小和最大 T#sub[2DM]; 普遍减小，以灰色区域和黑色箭头突出显示。这在北纬20度以南地区尤其明显。数字修改自 Champion (2013)；请参阅该参考资料了解 Sm-Nd 数据和数据源], "ch05_fig09.svg", width: 15.40cm)

其他人（例如，Skirrow 2010）根据奥林匹克大坝 IOCG 矿床的地震反射数据推断出与旧边缘的关联。格罗夫斯等人。 （2010）解释说，大型 IOCG 矿床位于克拉通内环境中，但接近区域同位素模式表明的岩石圈边界。格罗夫斯等人。 （2010）还表明，在超大陆形成后不久（100-200 Myr 内）就形成了更大的 IOCG，这表明年龄数据可以帮助识别潜在的 IOCG 省份。然而，这种关系部分反映了 IOCG 存款的分类。例如，Groves 等人推断北领地 Tennant Creek 的 IOCG 矿床。 (2010) 解释为高品位金 (+Cu) 矿床，而不是真正的 IOCG，是在努纳超大陆形成过程中生成的（Huston 等人，2012）。

鉴于 IOCG 矿床与克拉通边缘/缝合线的关联，Groves 等人。 (2010) 假设岩石圈地幔的俯冲相关交代作用可能是 IOCG 成矿系统中的重要元素。地幔岩石圈的部分熔体将铜、金和挥发物输送到地壳中，尽管当地的乡村岩石可能提供了铀（Skirrow 等人，2007 年）。这些岩石圈熔体可能已经被氧化（例如，Rowe 等人，2009 年），并且携带铜和金的能力增强（例如，Jégo 等人，2010 年；Loucks，2014 年）。源自交代化岩石圈的火成岩的存在与同位素图中明显梯度的区域相结合，可能会突出显示具有 IOCG 矿物潜力的区域。交代岩石圈的熔体不一定具有幼年同位素特征，因为交代作用的时间和负责交代作用的俯冲成分中沉积物的存在可能会产生演化的同位素特征。

例如，塔斯马尼亚的塔斯马尼亚侏罗纪辉绿岩已经演化出特征（ε#sub[Nd]; \~ -6），尽管这些岩石被解释为源自与俯冲相关的交代地幔岩石圈（Hergt 等，1989）。最近，Lu 等人。 （2013）强调了与中国扬子克拉通西部斑岩铜矿化相关的同位素演化镁铁质岩浆，他们认为这些岩浆源自古代交代化的岩石圈地幔。

Johnson 和 McCulloch (1995) 以及 Skirrow 等人。 （2007）根据 Sm-Nd 同位素特征与 Cu 含量之间的相关性，提出年轻地幔熔体的铜来源于巨大的奥林匹克大坝矿床，尽管没有令人信服的证据表明这些是岩石圈熔体。 Arndt（2013）指出，此类来源不太可能产生大量熔体。然而，这并没有改变 Nd（和 Pb）同位素特征与 IOCG 带之间的明显关系，正如 Skirrow（2013 年；图 8）所指出的那样。

同位素数据还可以通过地壳居住地图 (T#sub[Res];) 进行可视化。这种方法可以应用于 Gawler Craton，那里广泛分布的花岗岩的年龄（约 1860-1570 Ma）比公认的 IOCG 矿化年龄（约 1600-1570 Ma；Skirrow 等，2007）相似或稍老。因此，地壳居住图（图 10）提供了 IOCG 成矿过程中高勒地壳特征的图像。图 10 显示同位素数据支持高勒克拉通两侧存在大陆边缘。这种关系与地质关系一致，表明高勒克拉通西南部大约在 1997 年有一个会聚边缘设置。 1630–1610 马和约。 1700 Ma（Swain 等人，2008 年；Ferris 和 Schwartz，2004 年；Payne 等人，2010 年）。这就提出了为什么 IOCG 矿化集中在高勒克拉通东部和东北边缘而不是克拉通其他地方的问题，并建议对矿化位置进行额外控制。例如，矿化可能部分反映了地幔熔体集中到岩石圈较薄的区域。 Skirrow (2010) 提出了奥林匹克大坝省的一个模型，其中分层导致了镁铁质和超镁铁质岩浆作用，这些岩浆集中到分层区域，最终导致矿化。 Sm-Nd 同位素数据中或许有证据表明存在这种地幔衍生的岩浆通量，最好通过特定的时间切片同位素图来观察。

#fig("10", [高勒克拉通的地壳存留年龄图，基于大约 1997 年的 T#sub[Res];。该克拉通的 2000–1550 Ma 花岗岩。高勒克拉通和库纳莫纳克拉通的轮廓以及高勒克拉通的地质区域来自 Ferris 等人。 （2002）。相关数据及数据来源参见Champion（2013）。根据 Champion 和 Huston (2016) 进行修改], "ch05_fig10.jpg", width: 15.40cm)

#heading(level: 4, outlined: true, bookmarked: true)[6.2.1 细化 IOCG 勘查空间——同位素时间切片图]

时间切片 Nd 模型年龄图有效地提供了任何特定地质事件（例如 IOCG 矿化）发生时地壳的同位素快照。这样的图可以简单地构建。例如，对于 1800 Ma，模型年龄可简单计算如下：

#eqn("5", $ "T"_(2 "DM" ( 1800 #h(0em) "Ma" )) = "T"_(2 "DM") - 1800 space #h(0em) "for" #h(0em) "all" #h(0em) "T"_(2 "DM") > 1800 #h(0em) "Ma" $)

在岩浆作用年龄范围有限的省份，这将生成与 T#sub[Res]; 地图类似的图像。在岩浆年龄范围较大的省份，可以制作基于Nd模型年龄的伪时间切片图（图11）。

#fig("11", [澳大利亚南澳大利亚地块高勒克拉通和库纳莫纳克拉通的模型年龄时间切片图（A：2500 Ma；B：1800 Ma；C：1550 Ma）。奥林匹克 IOCG 油田（以奥林匹克大坝 IOCG 矿床命名；摘自 Skirrow 2013 年）在 A 和 C 中用橙色虚线表示。请注意位于奥林匹克大坝 IOCG 矿床周围的持久的年轻同位素海湾（a、b 和 c 上“Olympic”一词附近）。有关 Sm-Nd 数据和数据来源，请参阅 Champion (2013)。根据 Champion 和 Huston (2016) 进行修改], "ch05_fig11.jpg", width: 9.03cm)

高勒克拉通特别适合这种方法，因为长英质岩浆活动跨越了 1500 密尔（Reid 和 Hand 2012）。图11显示了2500、1800和1550Ma时间切片，对应于太古宙、中间（矿化前）和紧邻矿化后克拉通结构。奥林匹克大坝IOCG省横跨2500 Ma及较老地壳的边缘，在较年轻的时间切片中，同位素数据沿该边缘分区，南部为老地壳块，北部为幼年湾。该海湾与奥林匹克大坝矿床重合（图11c）。尽管该区域可能代表了可追溯到太古代的长期幼年特征，但更有可能的是，它反映了接近成矿时间的幼年后太古代地壳生长（Skirrow等人，2007年），与幼年铜来源一致（Johnson和McCulloch，1995年）。

同时期地幔输入的进一步证据在于 Hiltaba Suite 岩浆作用（约 1595-1570 Ma）的长英质岩石，这些岩石在朝向矿床的方向上变得越来越 A 型（Budd 2006），这与朝向矿床的更大地幔输入一致（Budd 2006）。金属可以通过岩浆-热液过程从同时期的镁铁质/超镁铁质岩浆作用中衍生出来，或者从这种预先存在的岩石中浸出（Campbell 等人，1998）。这两个过程都与 Groves 等人的模型一致。 (2010)如果镁铁质/超镁铁质岩浆作用是由岩石圈的部分熔融产生的，并且至少部分与Begg等人的观点一致。 （2010）模型中，镁铁质-超镁铁质岩浆作用沿着地壳断裂集中到奥林匹克大坝周围的区域。 1550 Ma 时间切片（图 11c）近似 Hiltaba 岩浆作用和 IOCG 形成期间的地壳特征。更重要的是，沿着同位素定义的古大陆缝合线的更年轻同位素带的位置可能突出了更有利的勘查目标。

#heading(level: 3, outlined: true, bookmarked: true)[6.3 基于放射特征的预测分析：与花岗岩相关的矿化]

Ishihara (1977, 1981) 首先认识到花岗岩岩浆的氧化还原状态似乎对相关的成矿作用具有一定的控制作用。这些研究的扩展表明花岗岩岩浆的化学演化程度也控制着成矿作用（Blevin 和 Chappell 1992；Blevin 等人 1996；Thompson 等人 1999；Lang 等人 2000；Blevin 2004；图 12）。汤普森等人。 （1999）表明，稀有金属（Sn、Mo 和 W）矿床与弧后或弧后/非弧后伸展环境中的大陆物质有关，而铜±金矿床与更原始的地壳弧有关，与弧岩石的氧化性质一致（Parkinson 和 Arculus 1999）。最近，Richards (2011) 和 Loucks (2014) 提出了水在与电弧相关的岩浆中对铜矿化的重要附加作用。

#fig("12", [Blevin 等人修改后的 Rb/Sr 比率与 Fe#sub[2];O#sub[3];/FeO 比率图。 （1996）。该图说明了岩浆的氧化程度和成分演化（基于全岩成分）与相关矿化中的主要商品之间的关系。 Blevin (2004) 的侵入相关金矿 (IRGD) 领域。 b 氧逸度与岩浆中总铁浓度的关系图，也显示了构造环境。汤普森等人之后修改了情节。 (1999) 和 Lang 等人。 (2000)], "ch05_fig12.jpg", width: 10.60cm)

这些关系表明，Sm-Nd（和其他）同位素数据可以通过识别具有更多幼年同位素特征的区域来描绘斑岩铜和铜-金矿床的预期区域。在澳大利亚新南威尔士州的麦格理岛弧，最新奥陶纪-最早志留纪斑岩铜-金矿床与同位素幼年岩浆作用有关（Cooke等人，2007年；图13）。尽管数据集中的数据点数量有限，但区域和国家规模的 T#sub[2DM]; 和 T#sub[Res]; 图像很好地映射了该域（图 13）。 T#sub[Res]; 地图还突出显示了新英格兰造山带北部的同位素幼年区域，该区域蕴藏着已知的铜金矿床，例如昆士兰中部历史上重要的摩根山矿床。摩根山与被解释为与原始大陆弧（Morand 1993）或岛弧（Murray and Blake 2005）有关的岩石有关。尽管与这些铜金矿床相关的岩浆岩在同位素上是原始的，但使用 T#sub[Res]; 图像比使用 T#sub[2DM]; 图像更好地区分它们。前一张图像更好地识别了潜在的矿化单元，因为它们关注的是岩浆年龄非常接近模型年龄的区域。无论如何，很明显，两张同位素图（T#sub[2DM]; 和 T#sub[Res)]; 都表明了适合斑岩和相关矿床的幼年带，即使分析样本的数量很少。这些区域也可以在其他同位素图中识别，例如 ε#sub[Nd]; 与时间的关系（参见 Champion 2013）。

#fig("13", [塔斯曼元素及周边地区（澳大利亚南部 (SAE) 和北部 (NAE) 元素）的网格 Nd 存留年龄地图上叠加的铜-金矿床位置。铜金矿床（来自澳大利亚地球科学的澳大利亚矿山地图集，可通过其门户网站 https:\/\/portal.ga.gov.au/persona/minesatlas 下载）显示为蓝色圆圈。还显示了塔斯曼元素的德拉默造山带、拉克兰造山带、汤姆森造山带和莫斯曼造山带。许多铜金矿床和存留年龄较轻的区域之间存在良好的相关性，特别是在拉克兰造山带中部和新英格兰造山带中部。这两个区域之外的铜金矿床几乎完全与岩浆无关。用于创建网格的 Nd 样本的位置显示为黑色圆圈。 Champion (2013)给出了数据和数据来源，之后对数字进行了修改。 Delamerian、Lachlan、Thomson、Mossman 和新英格兰 (NEO) 造山带的边界由 Stewart 等人修改。 (2013)], "ch05_fig13.jpg", width: 13.15cm)

最近，吴等人。 (2021) 证明了 Nd 同位素特征和地图与中亚造山带 (CAOB) 中许多斑岩铜-金和铜-钼矿床之间的类似关系。利用广泛的 Sm-Nd 同位素数据集，他们能够绘制克拉通以及微大陆和新生地壳块的位置和范围。吴等人。 （2021）能够表明斑岩矿床在空间上主要位于同位素幼年地壳内，克拉通或微大陆的边缘，类似于澳大利亚东部的记录。此外，与 Thompson 等人一致。 (1999；图 12)，Wu 等人。 (2021)表明，与斑岩铜-金矿床相比，斑岩铜-钼矿床通常发现于同位素含量较低的新生地壳中。吴等人。 (2021) 进一步进行了分析，在估计每个矿床的地壳厚度（基于母花岗岩的 Sr/Y 和 La/Yb 比率）后，能够定义斑岩矿床的 εNd 和地壳厚度之间的负线性相关性。在该方案中，斑岩铜-金矿床与更薄、同位素更年轻的地壳相关，而斑岩铜-钼矿床与更厚、同位素演化程度更高的地壳相关。 Loucks (2014) 在他对显生宙斑岩矿化的综述中也证明了类似的结果，表明铜-金斑岩的特征是 Sr/Y 比普遍低于贫金铜斑岩。这些结果也与 Thompson 等人的一般观察一致。 （1999）。 CAOB 和澳大利亚东部的同位素数据表明，具有斑岩铜和铜金矿床潜力的区域的勘查搜索空间可以有效地缩小到具有幼年同位素特征的区域。

当然，通常的警告也适用。钕和其他同位素数据识别了潜在的幼年地体，但没有传达任何关于其他重要因素的信息，例如当前地壳暴露的深度、斑岩和相关矿床的保存程度、隆起速率、变质程度和其他因素。斑岩铜金矿床在更成熟的大陆弧中也很常见，尽管根据同位素特征来划分这些矿床存在更多问题。此外，如 Lu 等人所示。 (2013)，与斑岩铜相关的岩浆，即使是沿着缝合带，也不需要具有幼年同位素特征，特别是如果古代交代化的岩石圈参与了此类岩浆的成因。

#heading(level: 3, outlined: true, bookmarked: true)[6.4 同位素测绘和增生构造背景]

同位素图可以与表征成矿系统的其他特征（包括构造环境）相结合。一个例子是对增生造山带的识别，这些造山带通常含有特定的成矿系统，例如形成斑岩铜和相关矿床的成矿系统（Hronsky 等，2012）。增生边缘通常的特征是随着边缘的演变，幼年同位素特征逐渐向外并随着时间的推移而增加。该梯度可用于区域勘查目标，如美国西部（Farmer 和 DePaolo 1983；Bennett 和 DePaolo 1987）、澳大利亚东部（Kemp 等人，2009；Champion 等人，2010；图 8）和北领地南半部（图 9）的数据所示。柯林斯等人。 （2011）建议可以区分不同类型的造山系统。例如，可以根据同位素特征来识别主要是增生的（或内部：环太平洋）与主要是碰撞的（或外部：南欧）。尽管我们总体上同意这个概念，但 Champion（2013）指出，“内部”造山带的同位素特征并不是唯一的（表 2）。

#tabcap("2", [长英质岩浆作用中 T 2DM 和 ε Nd 的长期变化及可能的解释])
#block(width: 100%, breakable: true)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #set text(size: 8.4pt)
  #table(
    columns: (0.222fr, 0.259fr, 0.259fr, 0.259fr,),
    inset: 4.2pt,
    stroke: 0.35pt + luma(160),
    align: (x, y) => if y < 1 { center + horizon } else { left + top },
    table.header(
      table.cell(fill: accent-soft)[类型],
      table.cell(fill: accent-soft)[随年龄减小的变化],
      table.cell(fill: accent-soft)[解释],
      table.cell(fill: accent-soft)[实例],
    ),
    [1],
    [T#sub[2DM]; 近似恒定（尤其是最大值） ε#sub[Nd]; 递减],
    [对现有地壳进行大规模改造任何新生组分的输入都是神秘的],
    [美国西南部（Bennett 和 DePaolo 1987）；东皮尔巴拉地块，西澳大利亚（2013 年冠军）],
    [2],
    [T#sub[2DM]; 递减 ε#sub[Nd]; \~ 常数],
    [涉及先存的地壳和新生组分（年轻地壳的改造和/或直接地幔输入）。],
    [北领地 Pine Creek-Tennant Creek-Tanami-Aileron 省（2013 年冠军）],
    [3],
    [T#sub[2DM]; 减少（显着） ε#sub[Nd]; 增加],
    [大量的新生组分输入（通常与长寿命的增生造山带有关）。先前存在的古老地壳变薄或基本消失。可能与重要的沉积成分有关。],
    [塔斯曼造山带（例如 Kemp 等人，2007 年）；美国西部（Farmer 和 DePaolo 1983）],
  )
]

不同尺度的同位素图可用于表征许多成矿系统的较大尺度成分，这些成分指示成矿区。正如 McCuaig 等人所讨论的。 (2010)，勘查模型基于在一定范围内使用许多地质、地球化学和地球物理数据集。同位素图（包括基于 Sm-Nd 数据的同位素图）是与其他数据集集成的多个层之一。这种整合的一个例子是将同位素数据与地球物理数据解释的地壳边界结合使用（例如，Korsch 和 Doublier 2016）。

#heading(level: 2, outlined: true, bookmarked: true)[7 放射性同位素的未来发展和原位分析]

放射性同位素原位分析方法的最新发展催生了许多适用于成矿系统研究的创新方法。其中包括对辅助矿物（如磷灰石和其他富含稀土元素的辅助相）进行原位 Sm-Nd 分析（Fisher 等人，2017 年、2020 年；Hammerli 和 Kemp，2021 年），这使得能够评估颗粒内的遗传成分，并能够表征这些遗传成分的同位素特征的时间变化，特别是在可从 U-Pb 分析中获得独立年龄数据的情况下（Fisher 等人，2017 年）。这项工作大部分还处于起步阶段，因此目前无法获得区域数据集。这些数据最终可能提供的很好的例子可以使用 Lu-Hf 同位素系统来说明，该系统的行为与 Sm-Nd 系统相当（Vervoort 和 Patchett 1996；Chauvel 等人 2008）。使用 Lu-Hf 数据进行锆石调查矿化的区域同位素图的例子包括 Mole 等人。 （2014），王等人。 (2016) 和 Osei 等人。 （2021）。

摩尔等人。 (2014) 确定了从 Yilgarn 提取的锆石的遗传域和异晶域的 Lu-Hf 特征和 U-Pb 年龄。根据这些数据，他们制作了一系列时态 Lu-Hf 快照（3050-2820 Ma、2820-2720 Ma 和 2720-2600 Ma）。这些快照表明伊尔加恩克拉通是由几个太古代微大陆形成的。这些快照启用了 ca 之间关系的记录。 2.9 Ga 和约。 2.7 Ga科马提岩矿床和古地壳结构。约。 Mole等人的2.7 Ga克拉通边缘。 (2014) 与根据 Sm-Nd 全岩数据确定的结果相匹配 (Champion 和 Cassidy 2007, 2008)。摩尔等人。然而，（2014）在 Yilgarn 西南部发现了另一个地壳块。

Mole 等人开发的技术。 （2014）是仅根据同位素模型年龄编译的时间图像的进步（图11），因为前者可以排除由于与较年轻的地壳生长、岩浆混合和其他过程相关的幼年输入而产生的复杂性。但这种方法并非没有问题，特别是来自沉积岩的锆石中存在继承成分。对于此类锆石，其携带的同位素信息可能并不代表宿主侵入体总体区域的地壳，而可能是从其他省份带入的。这在太古宙省份（例如 Yilgarn 和 Pilbara 克拉通）问题较少，因为沉积岩并不是地质的重要组成部分（Champion 2013）。这与沉积岩更丰富的较年轻地体形成鲜明对比（例如，澳大利亚东部：Kemp 等人，2009 年），特别是在考虑碎屑锆石的传输距离时（Sircombe 1999）。然而，沉积成分的可能影响对于全岩 Nd 图来说也是有问题的（Champion，2013）。

Mole 等人的方法。 (2014) 提供了一个很好的例子，说明通过对 Sm-Nd 副矿物进行原位微量分析也可以实现什么目标。更重要的是，正如 Fisher 等人所概述的那样。 (2017) 以及 Hammerli 和 Kemp (2021)，结合使用原位 Lu-Hf、Sm-Nd 分析和其他同位素系统，为破译花岗岩和其他岩石内成分的同位素特征提供了强有力的方法，从而制作更可靠的同位素图。许多研究（Mole 等人，2013 年、2014 年；Osei 等人，2021 年）已经将原位 Lu-Hf 分析与全岩 Sm-Nd 数据相结合。在这一点上，考虑到 Sm-Nd 和 Lu-Hf 的可比行为和模型年龄计算，没有理由不能生成使用这两种系统的混合地图（例如，Fraser 等人，2020）。

#heading(level: 2, outlined: true, bookmarked: true)[8 与互补同位素系统和地球物理数据集的联系]

放射性同位素研究对于理解和限制矿化具有巨大潜力，不仅可以作为金属源示踪剂，而且如此处所示，还可以作为有利地质环境、岩石圈结构和地球动力学环境的指标。这一贡献主要集中在基于长英质岩浆岩的 Sm-Nd 数据的同位素图上。显然，我们还可以做更多的事情。显然，第一步是更好地链接和集成不同的同位素系统。 U-Th-Pb 系统使用矿石矿物中的同位素（Huston 等人，2020 年）提供了一个例子。 Champion 和 Huston (2016) 讨论了连接这两个系统的各个方面，并表明，尽管不普遍，但这两个系统通常传达相似的信息：具有旧或新 Nd 模型年龄的区域分别与高或低 μ (#super[238];U/#super[204];Pb) 的区域相关。 Huston 等人提供了 Nd-Pb 相关性的一个很好的例子。 (2014) 针对耶尔加恩克拉通 (Yilgarn Craton) 的 VHMS 矿床。花岗岩区域的 Nd 同位素数据与矿化区域的 Pb 同位素数据之间的联系对于花岗岩相关的矿化来说可能并不令人惊讶，但对于非岩浆成矿系统（例如页岩中的 Zn-Pb 矿床）来说却是出乎意料的。同位素系统之间的这种联系需要以更可靠的方式进行研究。特别是，还应该调查某一系统的区域模式（例如矿化样品中的 U-Th-Pb）与花岗岩中的 Sm-Nd（或 Lu-Hf）的区域模式不同的区域，这一点在皮尔巴拉克拉通的部分地区就很明显（参见 Champion 和 Huston 2016）。

进一步的工作还可以将这里的同位素映射方法扩展到其他同位素系统和样本介质。由于成矿系统通常涉及整个岩石圈以及上层软流圈（Huston 等人，2016），因此整个岩石圈，包括地幔组成部分，应该如 Begg 等人所示绘制地图。 （2009）非洲。因此，未来的同位素测绘应侧重于在一定范围内表征整个岩石圈，将多种同位素系统应用于不同的岩石类型和矿物，并将结果与​​地质、地球化学和地球物理数据相结合。

最近，利用被动/主动地震、大地电磁学和其他方法等数据集，在岩石圈地球物理测绘方面取得了重大进展。此类地球物理数据集可在许多尺度上使用，包括某些数据集的全球尺度（Kennett 和 Salmon 2012；Kennett 等人 2013；Priestley 和 McKenzie 2013；Hoggard 等人 2020）。与同位素数据集相反，地球物理数据通常收集在系统网格中。结合这两种数据类型可以实现显着的附加解释能力。这种好处是双向的，因为地球物理数据是对当前情况的衡量，并且不提供时间分辨率。整合后的同位素数据将有助于提供这种时间框架。正如 Begg 等人所证明的那样。 （2009），地球物理数据的充分利用取决于与其他数据集的集成，包括地质年代学、地球化学和岩石学数据，包括同位素和数据（O’Reilly 和 Griffin，2006；Griffin 等，2013）。

Re-Os 系统是一种尚未在同位素测绘中得到系统应用的同位素系统。与 Sm-Nd、Lu-Hf 和 U-Th-Pb 等同位素系统相比，该系统可能对岩石圈地幔的生长和性质提供更好的约束（Shirey 和 Walker 1998；Carlson 2005）。这种潜力很重要，因为它提供了岩石圈地幔和地壳之间的联系，而地壳可以通过 Sm-Nd 和 U-Th-Pb 系统更有效地表征。格雷戈里等人。例如，（2008）将伊萨山（澳大利亚昆士兰州）的铜矿化与可能在俯冲过程中产生的交代化岩石圈地幔岩石圈联系起来，该岩石圈与与 Sm-Nd 数据成像相似的古边缘相关。使用Re-Os系统提取地幔岩石圈的模型年龄（包括地幔模型年龄和模型耗尽年龄；T#sub[RD];）可以根据岩石圈地幔样品（地幔结核等：Pearson等，1995；O’Reilly和Griffin，2006）确定。由于这些样本的可用性有限，任何未来的 Re-Os 测绘项目都必须依赖于地幔岩浆等替代物（参见 Gregory 等人，2008 年）。

绘制岩石圈地幔图对于成矿系统非常重要，因为成矿系统在演化的某个时刻涉及岩石圈地幔的交代作用。交代化的岩石圈地幔可能是许多矿物类型的矿金属或挥发物的重要来源，例如正岩浆镍-铜-铂族元素、IOCG、斑岩铜-金和钍-稀土矿床（Zhang et al. 2008；Groves et al. 2010；Hronsky et al. 2012；Griffin et al. 2013）。张等人。 （2008）认为，与溢流玄武岩有关的沉积物的形成涉及与交代岩石圈相互作用的地幔柱，并且位于太古代和/或古元古代的地壳块内或边缘。格里芬等人。 （2013）将这种解释扩展到涉及许多其他成矿系统的（俯冲相关）交代地幔岩石圈的改造（熔化）。然而，交代化的地幔在成矿系统中的作用是有争议的，Arndt (2013) 提出了反对这种参与的反驳论点。

如果交代岩石圈对于与大型火成岩省和俯冲作用相关的成矿系统很重要，那么通过同位素和其他数据（例如大地电磁）识别交代地幔区域对于区域选择很有价值（例如，Hronsky 等，2012）。即使地幔交代作用不是一个重要的过程（Arndt 2013），同位素图仍然提供有关其他过程的信息。如前所述，岩石圈-软流圈边界的地形对于 KANS 和其他正射岩浆成矿系统可能同样重要（Begg 等，2010）。因此，尽管与具有特定岩石圈结构的成矿系统相关的根本原因因成矿模型而异，但由 Sm-Nd 和其他同位素系统生成的数据集和图像可以识别该结构，从而识别肥沃的成矿地体。

#heading(level: 2, outlined: true, bookmarked: true)[9 结论]

尽管 Sm-Nd 同位素数据历来被用于成矿研究中以确定年龄和金属来源，但这些数据以区域到大陆同位素图的形式呈现，有助于识别对许多成矿系统有利的成矿地体。这种方法得到了易于下载的大型、空间（在某些情况下是时间）受限的数据包的帮助（Fraser et al. 2020）。与现有的二维插值软件相结合，可以使用各种同位素变量在区域到大陆尺度上重复生成同位素图，从而可以对类似的大区域进行成矿解释。成矿系统方法增强了对这些同位素图的解释，在该方法中，矿床被认为是在广泛尺度上发生的地质过程的产物。

同位素数据和地图的使用很大程度上取决于所使用的母体同位素和子体同位素的相对地球化学行为以及分析的岩石类型和矿物。对于此处详述的 Sm-Nd 系统，最大的分馏出现在贫化地幔和大陆地壳之间。这意味着Sm-Nd系统可用于有效地“透视”许多地壳过程，以提供有关花岗岩来源的信息。这包括模型年龄计算，通过几个假设，该模型年龄计算近似地壳的平均年龄。对于像花岗岩这样的大体积岩石，模型年龄是一个很好的代理，它限制了花岗岩所在的地壳块的特征。利用这些花岗岩的 Sm-Nd 数据构建的区域到大陆比例的地图增强了这种能力。这些地图可用于识别指示许多成矿系统的成矿带的成矿系统的更大规模部分。用途示例包括：

#bulletlist([展示特定成矿系统和特征同位素域的关联；], [识别古老和/或厚的克拉通块体；], [识别有利于矿化的构造体系；], [绘制指示裂谷或原始弧区域的同位素幼年区域图；], [识别由于各种原因使成矿系统局部化的地壳断裂和可能的缝合线；和], [制作基线图，帮助识别以岩浆（尤其是地幔）输入为特征的区域/时期。])

由于目前的勘查模型是利用多种尺度的多种不同类型的地质、地球化学和地球物理数据构建的，同位素图只是集成的另一层。未来的工作应重点关注包括岩石圈地幔在内的整个岩石圈的时空演化，以协助更有效的矿物勘查。这必须涉及放射性同位素数据与其他数据的整合，特别是地球物理数据，其优点是能够直接对岩石圈进行成像，并且比通常明显块状的同位素数据集具有更连续的性质。

#heading(level: 2, outlined: true, bookmarked: true)[参考文献]
#block(width: 100%, above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt)
  #bibitem(1, [Arevalo R Jr, McDonough WF (2010) Chemical variations and regional diversity observed in MORB. Chem Geol 271:70–85])
  #bibitem(2, [Arndt N (2013) The lithospheric mantle plays no active role in the formation of orthomagmatic ore deposits. Econ Geol 108:1953–1970])
  #bibitem(3, [Australian Academy of Science (2012) Searching the deep earth—a vision for exploration geoscience in Australia. Australian Academy of Science, Canberra, p 42])
  #bibitem(4, [Barnes SJ (2010a) Fiorentini ML (2010a) Komatiite-hosted nickel sulphide deposits: what’s so special about the Kalgoorlie Terrane. Geol Surv West Austr Rec 18:281–283])
  #bibitem(5, [Barnes SJ (2010b) Fiorentini ML (2010b) Comparative lithogeochemistry of komatiites in the Eastern Goldfields Superterrane and the Abitibi Greenstone Belt, and implications for distribution of nickel sulphide deposits. Geol Surv West Austr Rec 20:23–26])
  #bibitem(6, [Barnes SJ, Fiorentini ML (2012) Komatiite magmas and Ni sulfide deposits: a comparison of variably endowed Archean terranes. Econ Geol 107:755–780])
  #bibitem(7, [Beakhouse GP (2007) Gold, granite and Late Archean tectonics: a Superior province perspective. Geosci Austr Rec 2007(14):191–195])
  #bibitem(8, [Begg GC, Griffin WL, Natapov LM, O’Reilly SY, Grand S, O’Neill CJ, Poudjom Djomani Y, Deen T, Bowden P (2009) The lithospheric architecture of Africa: seismic tomography, mantle petrology and tectonic evolution. Geosphere 5:23–50])
  #bibitem(9, [Begg GC, Hronsky JAM, Arndt NT, Griffin WL, O’Reilly SY, Hayward N (2010) Lithospheric, cratonic, and geodynamic setting of Ni–Cu–PGE sulfide deposits. Econ Geol 105:1057–1070])
  #bibitem(10, [Bennett VC, DePaolo DJ (1987) Proterozoic crustal history of the western United States as determined by neodymium isotopic mapping. Bull Geol Soc America 99:674–685])
  #bibitem(11, [Blevin PL (2004) Redox and compositional parameters for interpreting the granitoid metallogeny of eastern Australia: implications for gold-rich ore systems. Res Geol 54:241–252])
  #bibitem(12, [Blevin PL, Chappell BW (1992) The role of magma sources, oxidation states and fractionation in determining the granitoid metallogeny of eastern Australia. Trans Roy Soc Edinburgh Earth Sci 83:305–316])
  #bibitem(13, [Blevin PL, Chappell BW, Allen CM (1996) Intrusive metallogenic provinces in eastern Australia based on granite source and composition. Trans Roy Soc Edinburgh Earth Sci 87:281–290])
  #bibitem(14, [Blewett RS, Henson PA, Roy IG, Champion DC, Cassidy KF (2010) Scale integrated architecture of a world-class gold mineral system: the Archaean eastern Yilgarn Craton, Western Australia. Precambrian Res 183:230–250])
  #bibitem(15, [Budd AR (2006) The Tarcoola goldfield of the central Gawler gold province, and the Hiltaba association granites, Gawler craton, South Australia. Unpublished PhD thesis, Australian National University, p 507])
  #bibitem(16, [Campbell IH, Compston DM, Richards JP, Johnson JP, Kent AJR (1998) Review of the application of isotopic studies to the genesis of Cu–Au mineralisation at Olympic Dam and Au mineralisation at Porgera, the Tennant Creek district and Yilgarn Craton. Austr J Earth Sci 45:201–218])
  #bibitem(17, [Carlson RW (2005) Application of the Pt–Re–Os isotopic systems to mantle geochemistry and geochronology. Lithos 82:249–272])
  #bibitem(18, [Cassidy KF, Champion DC (2004) Crustal evolution of the Yilgarn Craton from Nd isotopes and granite geochronology: implications for metallogeny. Univ West Australia Pub 33:317–320])
  #bibitem(19, [Cassidy KF, Champion DC, McNaughton NJ, Fletcher IR, Whitaker AJ, Bastrakova IV, Budd AR (2002) Characterization and metallogenic significance of Archaean granitoids of the Yilgarn Craton, Western Australia. Australian Mineral and Industry Research Association Project P482/MERIWA Project M281, final report, p 514])
  #bibitem(20, [Cassidy KF, Champion DC, Huston DL (2005) Crustal evolution constraints on the metallogeny of the Yilgarn Craton. In: Mao J, Bierlein FP (eds) Mineral deposit research: meeting the global challenge. Springer, Berlin/Heidelberg, pp 901–904])
  #bibitem(21, [Cassidy KF, Champion DC, Krapež B, Barley ME, Brown SJA, Blewett RS, Groenewald PB, Tyler IM (2006) A revised geological framework for the Yilgarn Craton. Geol Surv West Austr Rep 2006/8])
  #bibitem(22, [Champion DC (2013) Neodymium depleted mantle model age map of Australia: explanatory notes and user guide. Geosci Austr Rec 2013/044. https:\/\/doi.org/10.11636/Record.2013.044])
  #bibitem(23, [Champion DC, Cassidy KF (2007) An overview of the Yilgarn Craton and its crustal evolution. Geosci Austr Rec 14:8–13])
  #bibitem(24, [Champion DC, Cassidy KF (2008) Using geochemistry and isotopic signatures of granites to aid mineral systems studies: an example from the Yilgarn Craton. Geosci Austr Rec 09:7–16])
  #bibitem(25, [Champion DC, Huston DL (2016) Radiogenic isotopes, ore deposits and metallogenic terranes: novel approaches based on regional isotopic maps and the mineral systems concept. Ore Geol Rev 76:229–256])
  #bibitem(26, [Champion DC, Smithies RH (2000) The geochemistry of the Yule Granitoid Complex, East Pilbara Granite–Greenstone Terrane; evidence for early felsic crust. Geol Surv West Austr 1999–2000 Ann Rev 42–48])
  #bibitem(27, [Champion DC, Bultitude RJ, Blevin PL (2010) Geochemistry and isotope systematics of Carboniferous to Triassic felsic magmatism in northeastern Australia—putting the New England Orogen in its place. In: Buckman S, Blevin PL (eds) New England Orogen 2010. Proceedings of a conference held at the University of New England, Armidale, New South Wales, Australia, November 2010. University of New England, Armidale, pp 112–118])
  #bibitem(28, [Chauvel C, Lewin E, Carpentier M, Arndt NT, Marini J-C (2008) Role of recycled oceanic basalt and sediment in generating the Hf–Nd mantle array. Nat Geosc 1:64–67. https:\/\/doi.org/10.1038/ngeo.2007.51])
  #bibitem(29, [Collins WJ, Belousova EA, Kemp AIS, Murphy JB (2011) Two contrasting Phanerozoic orogenic systems revealed by hafnium isotope data. Nat Geosc 4:333–337. https:\/\/doi.org/10.1038/NGEO1127])
  #bibitem(30, [Cooke DR, Wilson AJ, House MJ, Wolfe RC, Walshe JL, Lickfold V, Crawford AJ (2007) Alkalic porphyry Au–Cu and associated mineral deposits of the Ordovician to Early Silurian Macquarie Arc, New South Wales. Austr J Earth Sci 55:445–463])
  #bibitem(31, [Czarnota K, Champion DC, Cassidy KF, Goscombe B, Blewett RS, Henson PA, Groenewald PB (2010) Late Archaean geodynamic processes: how the Eastern Goldfields Superterrane evolved in time and space. Precambrian Res 183:175–202])
  #bibitem(32, [De Grey Mining Limited (2022) 6.8Moz Hemi Maiden Mineral Resource drives Mallina Gold Project. Unpublished De Grey Mining Limited announcement to the Australian Stecurities Exchange, 23 June 2021. https:\/\/degreymining.com.au/asx-releases/])
  #bibitem(33, [DePaolo DJ (1981) Neodymium isotopes in the Colorado Front Range and crust–mantle evolution in the Proterozoic. Nature 291:193–196])
  #bibitem(34, [DePaolo DJ (1988) Neodymium isotope geochemistry: an introduction. Springer-Verlag, Berlin, p 187])
  #bibitem(35, [DePaolo DJ, Wasserburg GJ (1976) Nd isotopic variations and petrogenetic models. Geophys Res Lett 3:249–252])
  #bibitem(36, [Dickin AP (1995) Radiogenic isotope geology. Cambridge University Press, Cambridge, p 490])
  #bibitem(37, [Farmer GL, DePaolo DJ (1983) Origin of Mesozoic and Tertiary granite in the western United States and implications for pre-Mesozoic crustal structure I. Nd and Sr isotopic studies in the geocline of the northern Great Basin. J Geophy Res 88:3379–3401])
  #bibitem(38, [Farmer GL, DePaolo DJ (1984) Origin of Mesozoic and Tertiary granite in the western United States and implications for pre-Mesozoic crustal structure II. Nd and Sr isotopic studies of unmineralised and Cu- and Mo-mineralized granite in the Precambrian craton. J Geophy Res 89:10141–10160])
  #bibitem(39, [Faure G (1977) Principles of isotope geology, 2nd edn. Wiley, New York, p 589])
  #bibitem(40, [Ferris GM, Schwarz MP, Heithersay P (2002) The geological framework, distribution and controls of Fe-oxide Cu–Au mineralisation in the Gawler Craton, South Australia. Part I—geological and tectonic framework. In: Porter TM (ed) Hydrothermal iron oxide copper-gold and related deposits: a global perspective, vol 2. PGC Publishing, Adelaide, pp 9–31])
  #bibitem(41, [Ferris GM, Schwarz M (2004) Definition of the Tunkillia Suite, western Gawler Craton. MESA J 34:32–41])
  #bibitem(42, [Fiorentini ML, Beresford SW, Barley ME, Duuring P, Bekker A, Rosengren N, Cas R, Hronsky J (2012) District to camp controls on the genesis of komatiite-hosted nickel sulfide deposits, Agnew-Wiluna greenstone belt, Western Australia: insights from the multiple sulfur isotopes. Econ Geol 107:781–796])
  #bibitem(43, [Fisher CM, Hanchar JM, Miller CF, Phillips S, Vervoort JD, Whitehouse MJ (2017) Combining Nd isotopes in monazite and Hf isotopes in zircon to understand complex open-system processes in granitic magmas. Geology 45:267–270. https:\/\/doi.org/10.1130/G38458.1])
  #bibitem(44, [Franklin JM, Gibson HL, Jonasson IR, Galley AG (2005) Volcanogenic massive sulfide deposits. Econ Geol 100th Anniv 523–560])
  #bibitem(45, [Fraser GL, Waltenberg K, Jones SL, Champion DC, Huston D.L, Lewis CJ, Bodorkos S, Forster M, Vasegh D, Ware B, Tessalina S (2020) An isotopic atlas of Australia. In: Czarnota K, Roach I, Abbott S, Haynes M, Kositcin N, Ray A, Slatter E (eds) Exploring for the Future: Extended Abstracts. Geoscience Australia, Canberra. https:\/\/doi.org/10.11636/133772])
  #bibitem(46, [Geoscience Australia (2022) Australian Mines Atlas. Geoscience Australia, Canberra. https:\/\/portal.ga.gov.au/persona/minesatlas])
  #bibitem(47, [Goldfarb R, Santosh M (2014) The dilemma of the Jiaodong gold deposits: are they unique? Geosc Front 5:139–153. https:\/\/doi.org/10.1016/j.gsf.2013.11.001])
  #bibitem(48, [Gregory MJ, Schaefer BF, Keays RR, Wilde AR (2008) Rhenium–osmium systematics of the Mount Isa copper orebody and the Eastern Creek Volcanics, Queensland, Australia: implications for ore genesis. Mineral Deposita 43:553–573])
  #bibitem(49, [Griffin WL, Begg GC, O’Reilly SY (2013) Continental-root control on the genesis of magmatic ore deposits. Nat Geosci 6:905–910. https:\/\/doi.org/10.1038/NGEO1954])
  #bibitem(50, [Groves DI, Batt WD (1984) Spatial and temporal variations of Archaean metallogenic associations in terms of evolution of granitoid-greenstone terrains with particular emphasis on the Western Australian shield. In: Kroner A, Hanson GN, Goodwin AM (eds) Archaean geochemistry. Springer-Verlag, Berlin, pp 73–98])
  #bibitem(51, [Groves DI, Bierlein FP, Meinert LD, Hitzman MW (2010) Iron oxide copper-gold (IOCG) deposits through Earth history: implications for origin, lithospheric setting, and distinction from other epigenetic iron oxide deposits. Econ Geol 105:641–654])
  #bibitem(52, [Hammerli J, Kemp AIS (2021) Combined Hf and Nd isotope microanalysis of co-existing zircon and REE-rich accessory minerals: high resolution insights into crustal processes. Chem Geol 581(2021):120393. https:\/\/doi.org/10.1016/j.chemgeo.2021.120393])
  #bibitem(53, [Hiess J, Bennett VC (2016) Chondritic Lu/Hf in the early crust–mantle system as recorded by zircon populations from the oldest Eoarchean rocks of Yilgarn Craton, West Australia and Enderby Land, Antarctica. Chem Geol 427:125–143. https:\/\/doi.org/10.1016/j.chemgeo.2016.02.011])
  #bibitem(54, [Hergt JM, Chappell BW, McCulloch MT, McDougall I, Chivas AR (1989) Geochemical and isotopic constraints on the origin of the Jurassic dolerites of Tasmania. J Petrol 30:841–883])
  #bibitem(55, [Hoggard MJ, Czarnota K, Richards FD, Huston DL, Jaques AL, Ghelichkhan S (2020) Global distribution of sediment-hosted metals controlled by craton edge stability. Nat Geosc 13:504–510. https:\/\/doi.org/10.1038/s41561-020-0593-2])
  #bibitem(56, [Hronsky JMA, Groves DI, Loucks RR, Begg GC (2012) A unified model for gold mineralisation in accretionary orogens and implications for regional-scale exploration targeting methods. Mineral Deposita 47:339–358])
  #bibitem(57, [Huston DL, Champion DC (2023) Applications of lead isotopes to ore geology, metallogenesis and exploration. In: Huston DL, Gutzmer J (eds), Isotopes in economic geology, metallogensis and exploration, Springer, Berlin, this volume])
  #bibitem(58, [Huston DL, Champion DC, Cassidy KF (2005) Tectonic controls on the endowment of Archean cratons in VHMS deposits: evidence from Pb and Nd isotopes. In: Mao J, Bierlein FP (eds) Mineral deposit research: meeting the global challenge. Springer, Berlin/Heidelberg, pp 15–18])
  #bibitem(59, [Huston DL, Blewett RS, Champion DC (2012) Australia through time: a summary of its tectonic and metallogenic evolution. Episodes 35:23–43])
  #bibitem(60, [Huston DL, Champion DC, Cassidy KF (2014) Tectonic controls on the endowment of Neoarchean cratons in volcanic-hosted massive sulfide deposits: evidence from lead and neodymium isotopes. Econ Geol 109:11–26. https:\/\/doi.org/10.2113/econgeo.109.1.11])
  #bibitem(61, [Huston DL, Mernagh TP, Hagemann SG, Doublier M, Fiorentini M, Champion DC, Jaques AL, Czarnota K, Cayley R, Skirrow R, Bastrakov E (2016) Tectono-metallogenic systems—the place of mineral systems within tectonic evolution. Ore Geol Rev 76:168–210. https:\/\/doi.org/10.1016/j.oregeorev.2015.09.005])
  #bibitem(62, [Huston DL, Champion DC, Czarnota K, Hutchens M, Hoggard MJ, Ware B, Richards F, Gibson GM, Carr G, Tessalina S (2020) Lithospheric-scale controls on zinc–lead–silver deposits of the North Australian Zinc Belt: evidence from isotopic and geophysical data. In: Czarnota K, Roach I, Abbott S, Haynes M, Kositcin N, Ray A, Slatter E (eds) Exploring for the Future: Extended Abstracts. Geoscience Australia, Canberra. https:\/\/doi.org/10.11636/134276])
  #bibitem(63, [Ishihara S (1977) The magnetite-series and ilmenite-series granitic rocks. Mining Geol 27:293–305])
  #bibitem(64, [Ishihara S (1981) The granitoid series and mineralization. Econ Geol 75th Anniv 458–484])
  #bibitem(65, [Jégo S, Pichavant M, Mavrogenes JA (2010) Controls on gold solubility in arc magmas: an experimental study at 1000 °C and 4 kbar. Geochim Cosmochim Acta 74:2165–2189])
  #bibitem(66, [Johnson JP, McCulloch MT (1995) Sources of mineralising fluids for the Olympic Dam deposit (South Australia): Sm–Nd isotopic constraints. Chem Geol 121:177–199])
  #bibitem(67, [Kemp AIS, Hawkesworth CJ, Foster GL, Paterson BA, Woodhead JD, Hergt JM, Gray CM, Whitehouse MJ (2007) Magmatic and crustal differentiation history of granitic rocks from Hf–O isotopes in zircon. Science 315:980–983])
  #bibitem(68, [Kemp AIS, Hawkesworth CJ, Collins WJ, Gray CM, Blevin PL, EIMF (2009) Isotopic evidence for rapid continental growth in an extensional accretionary orogen: the Tasmanides, eastern Australia. Earth Planet Sci Lett 284:455–466])
  #bibitem(69, [Kemp AIS, Blevin PL, Norman MD (2020) A SIMS U–Pb (zircon) and Re–Os (molybdenite) isotope study of the early Paleozoic Macquarie Arc, southeastern Australia: implications for the tectono-magmatic evolution of the paleo-Pacific Gondwana margin. Gondwana Res 82:73–96. https:\/\/doi.org/10.1016/j.gr.2019.12.015])
  #bibitem(70, [Kennett BLN, Salmon M (2012) AuSREM: Australian seismological reference model. Austr J Earth Sci 59:1091–1103. https:\/\/doi.org/10.1080/08120099.2012.736406])
  #bibitem(71, [Kennett BLN, Fichtner A, Fishwick S, Yoshizawa K (2013) Australian Seismological Reference Model (AuSREM): mantle component. Geophys J Int 192:871–887. https:\/\/doi.org/10.1093/gji/ggs065])
  #bibitem(72, [Kirkland CL, Smithies RH, Woodhouse AJ, Howard HM, Wingate MTD, Belousova EA, Cliff JB, Murphy RC, Spaggiari CV (2013) Constraints and deception in the isotopic record; the crustal evolution of the west Musgrave Province, central Australia. Gondwana Res 23:759–781. https:\/\/doi.org/10.1016/j.gr.2012.06.001])
  #bibitem(73, [Korsch RJ, Doublier MP (2016) Major crustal boundaries of Australia and their significance in mineral systems targeting. Ore Geol Rev 76:211–228. https:\/\/doi.org/10.1016/j.oregeorev.2015.05.010])
  #bibitem(74, [Korsch RJ, Kositcin N, Champion DC (2011) Australian island arcs through time: geodynamic implications for the Archean and Proterozoic. Gondwana Res 19:716–734])
  #bibitem(75, [Krapez B, Brown SJA, Hand J, Barley ME, Cas RAF (2000) Age constraints on recycled crustal and supracrustal sources of Archaean metasedimentary sequences, Eastern Goldfields Province, Western Australia: evidence from SHRIMP zircon dating. Tectonophysics 322:89–133])
  #bibitem(76, [Lambert DD, Foster JG, Frick LR, Ripey EM (1999) Re–Os isotope geochemistry of magmatic sulfide ore systems. Rev Econ Geol 12:29–58])
  #bibitem(77, [Lang JR, Baker T, Hart CJR, Mortensen JK (2000) An exploration model for intrusion-related gold systems. Soc Econ Geol Newsl 40:1–15])
  #bibitem(78, [Liew TC, McCulloch MT (1985) Genesis of granitoid batholiths of Peninsular Malaysia and implications for models of crustal evolution: evidence from a Nd–Sr isotopic and U–Pb, zircon study. Geochim Cosmochim Acta 49:587–600])
  #bibitem(79, [Loucks RR (2014) Distinctive composition of copper-ore-forming arc magmas. Austr J Earth Sci 61:5–16. https:\/\/doi.org/10.1080/08120099.2013.865676])
  #bibitem(80, [Lu Y-J, Kerrich R, Kemp AIS, McCuaig TC, Hou Z-Q, Hart CJR, Li Z-X, Cawood PA, Bagas L, Yang Z-M, Cliff J, Belousova EA, Jourdan F, Evans NJ (2013) Intracontinental Eocene-Oligocene porphyry Cu mineral systems of Yunnan, western Yangtze Craton, China: compositional characteristics, sources, and implications for continental collision metallogeny. Econ Geol 108:1541–1576. https:\/\/doi.org/10.2113/econgeo.108.7.1541])
  #bibitem(81, [McCuaig TC, Beresford S, Hronsky J (2010) Translating the mineral systems approach into an effective exploration targeting system. Ore Geol Rev 38:128–138])
  #bibitem(82, [McCulloch MT (1987) Sm–Nd isotopic constraints on the evolution of Precambrian crust in the Australian continent. Am Geophys Union Geodyn Ser 17])
  #bibitem(83, [McCulloch MT, Wasserburg GJ (1978) Sm–Nd and Rb–Sr chronology of continental crust formation. Science 200:1003–1011])
  #bibitem(84, [McDonald GD, Collerson KD, Kinny PD (1997) Late Archean and Early Proteozoic crustal evolution of the Mount Isa Block, northwest Queensland, Australia. Geology 25:1095–1098])
  #bibitem(85, [McDonough WF (2003) Compositional model for the Earth’s core. Treatise Geochem 2:547–568])
  #bibitem(86, [McDonough WF, Sun S-S (1995) Composition of the Earth. Chem Geol 120:223–253])
  #bibitem(87, [Mole DR, Fiorentini ML, Cassidy KF, Kirkland CL, Thebaud N, McCuaig TC, Doublier MP, Duuring ML, Romano SS, Maas R, Belousova EA, Barnes SJ, Miller J (2013) Crustal evolution, intra-cratonic architecture and the metallogeny of an Archaean craton. Geol Soc London Spec Pub 393. https:\/\/doi.org/10.1144/SP393.8])
  #bibitem(88, [Mole DR, Fiorentini ML, Thebaud N, Cassidy KF, McCuaig TC, Kirkland CL, Romano SS, Doublier MP, Belousova EA, Barnes SJ, Miller J (2014) Archean komatiite volcanism controlled by the evolution of early continents. Proc Nat Acad Sci 111:10083–10088. https:\/\/doi.org/10.1073/pnas.1400273111])
  #bibitem(89, [Morand VJ (1993) Stratigraphy and tectonic setting of the Calliope Volcanic Assemblage, Rockhampton area, Queensland. Austr J Earth Sci 40:15–30])
  #bibitem(90, [Murray CG, Blake PR (2005) Geochemical discrimination of tectonic setting for Devonian basalts of the Yarrol Province of the New England Orogen, central coastal Queensland: an empirical approach. Austr J Earth Sci 52:993–1034])
  #bibitem(91, [O’Reilly SY, Griffin WL (2006) Imaging global chemical and thermal heterogeneity in the subcontinental lithospheric mantle with garnets and xenoliths: geophysical implications. Tectonophysics 416:289–309])
  #bibitem(92, [Osei KP, Kirkland CL, Mole DR (2021) Nd and Hf isoscapes of the Yilgarn Craton, Western Australia and implications for its mineral systems. Gondwana Res 92:253–265. https:\/\/doi.org/10.1016/j.gr.2020.12.027])
  #bibitem(93, [Palme H, Jones A (2003) Solar system abundances of the elements. Treatise Geochem 1:41–61])
  #bibitem(94, [Parkinson IJ, Arculus RJ (1999) The redox state of subduction zones: insights from arc-peridotites. Chem Geol 160:409–423])
  #bibitem(95, [Payne JL, Hand M, Barovich KM, Reid A, Evans DAD (2009) Correlations and reconstruction models for the 2500–1500 Ma evolution of the Mawson Continent. Geol Soc London Spec Pub 323:319–355])
  #bibitem(96, [Payne JL, Ferris G, Barovich KM, Hand M (2010) Pitfalls of classifying ancient magmatic suites with tectonic discrimination diagrams: an example from the Paleoproterozoic Tunkillia Suite, southern Australia. Precambrian Res 177:227–240])
  #bibitem(97, [Pearson DG, Carlson RW, Shirey SB, Boyd FR, Nixon PH (1995) Stabilisation of Archaean lithospheric mantle: a Re–Os isotope study of peridotite xenoliths from the Kaapvaal craton. Earth Planet Sci Lett 134:341–357])
  #bibitem(98, [Priestley K, McKenzie DP (2013) The relationship between shear wave velocity, temperature, attenuation and viscosity in the shallow part of the mantle. Earth Planet Sci Lett 381:78–91])
  #bibitem(99, [Reid AJ, Hand M (2012) Mesoarchean to Mesoproterozoic evolution of the southern Gawler Craton, South Australia. Episodes 35:216–225])
  #bibitem(100, [Richards JP (2011) High Sr/Y arc magmas and porphyry Cu ± Mo ± Au deposits: just add water. Econ Geol 106:1075–1081. https:\/\/doi.org/10.2113/econgeo.106.7.1075])
  #bibitem(101, [Rowe MC, Kent AJR, Nielsen RL (2009) Subduction Influence on oxygen fugacity and trace and volatile elements in basalts across the Cascade Volcanic Arc. J Petrol 50:61–91])
  #bibitem(102, [Rudnick RL, Gao S (2003) Composition of the continental crust. In: Treatise on geochemistry, vol 3, pp 1–65])
  #bibitem(103, [Ruiz J, Mathur R (1999) Metallogenesis in continental margins: Re–Os evidence from porphyry copper deposits in Chile. Rev Econ Geol 12:59–72])
  #bibitem(104, [Salters VJM, Stracke A (2004) Composition of the depleted mantle. Geochem Geophys Geosyst 5:Q05B07. https:\/\/doi.org/10.1029/2003GC000597])
  #bibitem(105, [Scrimgeour IR, Kinny PD, Close DF, Edgoose CJ (2005) High-T granulites and polymetamorphism in the southern Arunta Region, central Australia: evidence for a 1.64 Ga accretional event. Precambrian Res 142:1–27])
  #bibitem(106, [Shirey SB, Walker RJ (1998) The Re–Os system in cosmochemistry and high-temperature geochemistry. Ann Rev Earth Planet Sci 26:423–500])
  #bibitem(107, [Sircombe KN (1999) Tracing provenance through the isotope ages of littoral and sedimentary detrital zircon, eastern Australia. Sediment Geol 124:47–67])
  #bibitem(108, [Skirrow RG (2010) “Hematite-group” IOCG ± U ore systems: tectonic settings, hydrothermal characteristics, and Cu–Au and U mineralizing processes. Geol Assoc Can Short Course Notes 20:39–58])
  #bibitem(109, [Skirrow RG (2013) Australia’s iron oxide Cu–Au provinces: world-class opportunities. Presentation given at Prospectors and Developers Association of Canada (PDAC) Convention, Toronto, Canada, 3–6 March 2013])
  #bibitem(110, [Skirrow RG, Bastrakov EN, Barovich K, Fraser GL, Creaser RA, Fanning CM, Raymond OL, Davidson GJ (2007) Timing of iron oxide Cu–Au–(U) hydrothermal activity and Nd isotope constraints on metal sources in the Gawler Craton, South Australia. Econ Geol 102:1441–1470])
  #bibitem(111, [Slocum TA, McMaster RB, Kessler FC, Howard HH (2009) Thematic cartography and geovisualization, 3rd edn. Pearson Prentice Hall, New Jersey, p 561])
  #bibitem(112, [Smithies RH, Champion DC (2000) The Archean high-Mg diorite suite: links to tonalite-trondhjemite-granodiorite magmatism and implications for Early Archean crustal Growth. J Petrol 41:1653–1671])
  #bibitem(113, [Smithies R, Champion DC, Van Kranendonk MJ, Howard HM, Hickman AH (2005) Modern-style subduction processes in the Mesoarchaean: geochemical evidence from the 3.12 Ga Whundo intra-oceanic arc. Earth Planet Sci Lett 231:221–237])
  #bibitem(114, [Stewart AJ, Raymond OL, Totterdell JM, Zhang W, Gallagher R (2013) Australian Geological Provinces, 2013.01 edition, scale 1:2500000. Geoscience Australia, Canberra, Australia])
  #bibitem(115, [Sun S-S, McDonough WF (1989) Chemical and isotopic systematics of oceanic basalts: implications for mantle composition and processes. Geol Soc London Spec Pub 42:313–345])
  #bibitem(116, [Sun S-S, Warren RG, Shaw RD (1995) Nd isotope study of granites from the Arunta Inlier, central Australia: constraints on geological models and limitation of the method. Precambrian Res 71:301–314])
  #bibitem(117, [Swain G, Woodhouse A, Hand M, Barovich K, Schwarz M, Fanning CM (2005) Provenance and tectonic development of the late Archaean Gawler Craton, Australia; U–Pb zircon, geochemical and Sm–Nd isotopic implications. Precambrian Res 141:106–136])
  #bibitem(118, [Swain G, Barovich K, Hand M, Ferris G, Schwarz M (2008) Petrogenesis of the St Peter Suite, southern Australia: arc magmatism and Proterozoic crustal growth of the South Australian Craton. Precambrian Res 166:283–296])
  #bibitem(119, [Thompson JFH, Sillitoe RH, Baker T, Lang JR, Mortensen JK (1999) Intrusion-related gold deposits associated with tungsten-tin provinces. Mineral Deposita 34:323–334])
  #bibitem(120, [Tosdal RM, Wooden JL, Bouse RM (1999) Pb isotopes, ore deposits and metallogenic terranes. Rev Econ Geol 12:1–28])
  #bibitem(121, [Van Kranendonk MJ, Smithies RH, Hickman AH, Champion DC (2007) Paleoarchean development of a continental nucleus: the East Pilbara Terrane of the Pilbara Craton, Western Australia. Dev Precambrian Geol 15:307–337])
  #bibitem(122, [Vervoort J (2011) Evolution of the depleted mantle—revisited. AGU Fall Meeting Abstracts, p 06. https:\/\/ui.adsabs.harvard.edu/abs/2011AGUFM.V43E..06V])
  #bibitem(123, [Vervoort JD, Kemp AIS (2016) Clarifying the zircon Hf isotope record of crust–mantle evolution. Chem Geol 425:65–75])
  #bibitem(124, [Vervoort JD, Patchett PJ (1996) Behavior of hafnium and neodymium isotopes in the crust: constraints from Precambrian crustally derived granites. Geochim Cosmochim Acta 60:3717–3733. https:\/\/doi.org/10.1016/0016-7037(96)00201-3])
  #bibitem(125, [Vervoort JD, Fisher CM, Kemp AI, Salerno RA (2019) Resolving the conflicting Hf and Nd isotope records of early Earth crust-mantle evolution. AGU Fall Meeting Abstracts. abstract \#V43D-0121. https:\/\/ui.adsabs.harvard.edu/abs/2019AGUFM.V43D0121V])
  #bibitem(126, [Vervoort J, Fisher C, Salerno R (2020) Resolving the Hf–Nd paradox of early Earth crust-mantle evolution. EGU General Assembly 2020, Online, 4–8 May 2020, EGU2020-13269. https:\/\/doi.org/10.5194/egusphere-egu2020-13269])
  #bibitem(127, [Waltenberg K (2023) Application of Lu–Hf isotopes to ore geology, metallogenesis and exploration. In: Huston DL, Gutzmer J (eds), Isotopes in economic geology, metallogensis and exploration, Springer, Berlin])
  #bibitem(128, [Wang C, Bagas L, Lu Y, Santosh M, Du B, McCuaig TC (2016) Terrane boundary and spatio-temporal distribution of ore deposits in the Sanjiang Tethyan Orogen: Insights from zircon Hf-isotopic mapping. Earth-Sci Rev 156:39–65. https:\/\/doi.org/10.1016/j.earscirev.2016.02.008])
  #bibitem(129, [Wooden JL, Kistler RW, Tosdal RM (1998) Pb isotopic mapping of crustal structure in the northern Great Basin and relationships to Au deposit trends. US Geol Surv Open-File Rep 98–338:20–33])
  #bibitem(130, [Wu C, Chen H, Lu Y (2021) Crustal structure control on porphyry copper systems in accretionary orogens: insights from Nd isotopic mapping in the Central Asian Orogenic Belt. Mineral Deposita 57:631–641])
  #bibitem(131, [Wyborn LAI, Heinrich CA, Jaques AL (1994) Australian Proterozoic mineral systems: essential ingredients and mappable criteria. Austr Inst Mining Metall Pub Ser 5(94):109–115])
  #bibitem(132, [Zartman RE (1974) Lead isotopic provinces in the Cordillera of the western United States and their geologic significance. Econ Geol 69:792–805])
  #bibitem(133, [Zhang M, O’Reilly SA, Wang K-L, Hronsky J, Griffin WL (2008) Flood basalts and metallogeny: the lithospheric mantle connection. Earth-Sci Rev 86:145–174])
  #bibitem(134, [Zhao J, McCulloch MT (1995) Geochemical and Nd isotopic systematics of granites from the Arunta Inlier, central Australia: implications for Proterozoic crustal evolution. Precambrian Res 71:265–299])
]
