#import "../template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

#heading(level: 1, outlined: true, bookmarked: true)[第 6 章　铅同位素在矿床地质、成矿作用与勘查中的应用]
#block(width: 100%, above: 0.1em, below: 1.0em)[
  #set par(first-line-indent: 0pt)
  #text(size: 10.2pt, fill: luma(55))[David L. Huston、David C. Champion]
]
#heading(level: 2, outlined: true, bookmarked: true)[摘要]
尽管铅同位素最常用于确定地质事件（包括成矿事件）的年代，但它们也可以提供成矿学许多方面的信息，并可直接用于矿产勘查。铅同位素数据通常报告为标准化为非放射性同位素 #super[204];Pb 的放射性同位素比率（例如 #super[206];Pb/#super[204];Pb、#super[207];Pb/#super[204];Pb 和 #super[208];Pb/#super[204];Pb）。这些比率可用于勘查，以表征矿化类型、金属（即铅）来源并作为矿石的矢量。与铅同位素演化模型相结合，该数据可用于指示成矿年龄和构造环境。原始比率和演化模型可以计算 μ (#super[238];U/#super[204];Pb)、κ (#super[232];Th/#super[238];U) 和 ω (#super[232];Th/#super[204];Pb) 等衍生参数，这些参数提供了有关构造环境的更多信息，并且可以绘制轮廓以识别地壳边界和成矿省。在某些情况下，使用 μ 梯度和其他导出参数绘制的构造边界是对某些矿床类型在空间和时间上分布的基本控制。此外，由铅和其他放射性同位素（例如 Nd）确定的地壳特征可以作为许多矿床类型的省份肥力指标。成本有效的分析技术的发展以及铅和其他同位素数据的大型地理定位数据集的组装，在理解许多矿床类型的成因和定位方面取得了重大进展，特别是当同位素数据与其他独立数据集（例如位场、大地电磁、被动地震和地球化学数据）集成时。

#heading(level: 2, outlined: true, bookmarked: true)[1 引言]

放射性同位素在地质科学中作为计时器具有重要用途，为岩石和地质事件（包括矿化事件）的年龄提供限制（另见 Chelle-Michou 和 Schaltegger 2023；Chiaradia 2023）。放射性同位素的另一个重要但不太广泛的用途是作为地质过程（包括矿化过程）的示踪剂。使用放射性同位素作为示踪剂不仅利用了母体和子体同位素之间的放射性衰变，而且还利用了母体和子体元素之间的地球化学分配：给定体积的岩石的同位素演化不仅受放射性衰变的控制，而且还受到岩石体积内以及岩石体积与其他岩石体积之间的地球化学过程的控制。在本章中，我们回顾了铅同位素数据的空间和时间模式如何用于成矿和构造研究。本卷的其他章节提供了对 Sm-Nd 和 Lu-Hf 同位素系统的类似评论（Champion 和 Huston (2023) 针对 Sm-Nd，Waltenberg (2023) 针对 Lu-Hf）。这三篇综述表明，放射性同位素的时空特征的大尺度变化可用于识别全球到省级范围内的构造和成矿过程，这些信息对于勘查中的区域目标区域选择非常重要。在较小的尺度上，同位素特征和模式可以更直接地用于局部目标定义。

#heading(level: 2, outlined: true, bookmarked: true)[2 铀-钍-铅同位素和地球化学系统]

特定矿物、岩石或地质储层的铅同位素组成是该地质实体（矿物、岩石或储层）形成时存在的铅同位素组成与随后该实体内铀和钍的放射性衰变形成的铅同位素组成的总和。 #super[238];U 通过复杂的反应链衰变为 #super[206];Pb；类似地，#super[235];U 衰减为 #super[207];Pb，#super[232];Th 衰减为 #super[208];Pb。这些链的衰变常数为 0.155125 × 10#super[–9]; yr#super[−1];、0.98485 × 10#super[–9]; yr#super[−1]; 和 0.049475 × 10#super[–9]; yr#super[−1];，对应的半衰期为 4.468 Gyr、0.704 Gyr 和分别为 14.05 Gyr（LeRoux 和 Glendenin 1963；Jaffey 等人 1971）。

对于整个地球，形成时的同位素组成通常取为 4.54 Ga 的 Canyon Diablo 陨石（Tatsumoto 等人，1973 年）的同位素组成，放射性铅的增长取决于时间、#super[238];U、#super[235];U 和 #super[232];Th 的衰变常数，以及 4.54 Ga 处铀、钍和铅的球粒陨石丰度。钍和铅可表示为#super[238];U/#super[204];Pb (μ)、#super[232];Th/#super[238];U (κ)和#super[232];Th/#super[204];Pb (ω)。这些比率的古代值可以使用铅同位素演化模型中测量的铅同位素比率来计算。虽然铀、钍和铅相对于地幔都集中在地壳中（Wedepohl 和 Hartmann 1994；Palme 和 O’Neill 2003），但这些元素的相对分馏不同（图 1），这意味着储层的同位素演化取决于储层形成的地球化学过程。图 2a 显示了假设的地球化学分异事件对铅同位素生长的影响，其中同位素均质储层产生了两个单独的储层。如图所示，两个储层的同位素特征存在差异，相对于第二个较低μ储层，随着时间的推移，μ较高的储层产生更高的#super[206];Pb/#super[204];Pb和#super[207];Pb/#super[204];Pb比率。放射生长的铅同位素（即 #super[206];Pb、#super[207];Pb 和 #super[208];Pb）的浓度通常标准化为不放射生长的 #super[204];Pb 的浓度，以便进行比较。

#fig("1", [主要陆地储层之间铀、钍和铅的浓度以及 U/Pb、Th/U 和 Th/Pb 比率的变化（主要储层的元素浓度来自 McDonough 2003；Palme 和 O’Neill 2003；Rudnick 和 Gau 2003）。主图横坐标表示各储层占据的深度范围], "ch06_fig01.jpg", width: 15.40cm)

#fig("2", [显示铅同位素演化模型的图表。 #super[206];Pb/#super[204];Pb 与 #super[207];Pb/#super[204];Pb 图显示了假设的两阶段铅演化模型中铅同位素组成的变化。该模型假设铅在同位素均质的地球中生长，直到 3.5 Ga，此时（地壳形成）事件会产生两个单独演化的储层。 #super[206];Pb/#super[204];Pb 与 #super[207];Pb/#super[204];Pb (b) 和 #super[206];Pb/#super[204];Pb 与 #super[208];Pb/#super[204];Pb (c) 图表显示了根据 Zartman 和 Doe (1981) 的铅构造模型，主要陆地储层中铀成矿和铅成矿的演化。 (a) 和 (b) 部分经 Zartman 和 Doe (1981) 许可复制；版权所有 1981 爱思唯尔], "ch06_fig02_zh.jpg", width: 7.84cm)

上述情况反映了地壳的形成。由于铀比铅更强烈地分配到地壳中（图1），因此图2a中与较高μ相关的上部轨迹反映了地壳储层，而下部轨迹则反映了残余地幔储层。该情景表明，铅同位素演化的一个重要控制因素是地壳形成，这一过程在现代地球上主要发生在板块边缘。由于U/Pb、Th/Pb和Th/U也在地壳内变化（图1），铅同位素比不仅反映地壳形成，而且反映地壳内发生的地球化学过程。

#heading(level: 2, outlined: true, bookmarked: true)[3 铅同位素演化模型、模型年龄以及 μ、κ 和 ω 值]

一旦确定了同位素储层，就可以使用铅同位素演化模型对储层内铅的生长进行建模。这些数学模型模拟了封闭储层内放射性同位素的生长随地质时间的变化。 Holmes（1946）和Houtermans（1946）独立提出了一个模型，方铅矿（以及其他富铅和贫铀矿物）的铅同位素特征反映了铅在储层中的生长，直到时间t，此时铅从储层中被提取并结晶成方铅矿。由于方铅矿实际上不含铀，因此铀原同位素比率被冻结并密切反映结晶时的“初始”比率。使用方铅矿的测量比率和储层形成时的同位素比率，可以确定两点等时线，并可以估计储层形成以来的时间。 Holmes (1946) 和Houtermans (1946) 将地球（或太阳星云）视为这个水库，并将地球的年龄视为水库形成的时间。因此，根据等时线确定的年龄 t 是自储层形成以来的年龄，在本例中是地球的年龄。随后，研究表明 Holmes-Houtermans 模型会产生错误的年龄，并且已经开发了储层铅演化的其他模型，以允许根据方铅矿同位素比来估计年龄。

这些模型多种多样，并做出不同的假设。在“单阶段”模型中，储层演化是使用初始铅同位素比以及初始 μ、κ 和 ω 值来建模的。然后简单地使用这些初始值和衰变常数来计算作为时间函数的同位素演化。图 2a 中使用单阶段模型，直到化学分化发生为止。大多数单阶段模型在地质上是不合理的，除非在最广泛的范围内，因为它们没有考虑后来的地质/地球化学事件，在此期间铀和钍相对于铅发生分馏。

Maltese 和 Mezger (2020) 最近提出了一种地质上更合理的大块硅酸盐地球（即地壳和地幔）演化的单阶段模型。该模型的开发是为了解决所谓的“未来铅悖论”（Sinha 和 Tilton 1973），其中主要的地壳和地幔铅储层的放射成因性高于假设铅从慢性粒状初始储层生长的预期。它推断，一个相对较小的球粒陨石撞击体 Theia 在约 4.50 Ga（太阳系形成后约 70 Myr）处与富含挥发物的原地球相撞。这次碰撞不仅导致了月球的形成，还形成了由 Maltese 和 Mezger (2020) 模型模拟的块状硅酸盐地球储层。该模型与之前的两阶段模型（见下文）有很大不同，相对较好地解释了块状硅酸盐地球的同位素演化。

两阶段模型开始时与单阶段模型类似，但在演化过程中的某个时刻，假设地球化学或地质事件导致铀、钍和铅之间的分馏，并且形成具有不同同位素演化轨迹的两个同位素储层。在地壳和地幔发生地球化学分异的时刻（3.5 Ga），图2a所示的演化模型变为两阶段模型。两个储层之间的相互作用或交换可以建模为通过改变μ（即使用μ的中间值）分化后形成的两条演化曲线之间的混合。最常用的全球铅同位素演化模型是 Stacey 和 Kramers（1975）的模型，它是一个两阶段模型，它模拟地球化学分异后“陆地”铅的演化。另一个全球模型（Cumming 和 Richards 1975）假设铀、钍和铅之间的分馏连续发生，并假设 U/Pb 和 Th/U 随时间连续变化来模拟铅的增长。尽管这些模型相当好地模拟了全球范围内铅的演化，但形成储层的地质过程比这些相对简单的模型更为复杂。

Doe、Zartman 及其同事（Doe 和 Zartman 1979；Zartman 和 Doe 1981；Zartman 和 Haines 1988）开发了一个更复杂的模型，其中四个主要同位素储库的演化是通过假设铀、钍和铅在储库之间交换时的周期性事件来建模的。在每次事件期间，第四个储层，即所谓的造山带储层，是通过从其他三个储层（地幔、下地壳和上地壳）回收和提取而形成的。该模型基于现代板块构造学的概念，因此得名“铅锤构造学”，尽管 Zartman 和 Haines (1988) 指出，如果板块构造以外的地球动力学过程涉及相似程度的储层相互作用，则该模型对于这些过程仍然有效。

铅构造学的早期版本假设每 400 Myr 发生一次造山运动（Zartman 和 Doe 1981），地幔输入随着时间的推移而减少。后来的版本（例如 Zartman 和 Haines 1988）增加了事件的频率和模型的复杂性，尽管总体趋势相似。必须指出的是，Doe、Zartman 及其同事使用的术语“造山带”并不是经历了造山作用的岩石体积，而是量化了地壳形成的全球分布（Zartman 和 Haines 1988）。

图 2b、c 说明了基于铅构造学版本 II（Zartman 和 Doe 1981）的四大储层的演化。铅矿构造模型很好地再现了四大主要储层的现代同位素特征，各储层的总体演化与自然长期变化相当吻合。铅构造模型强调了四个主要储层的重要差异，特别是下地壳，其中铀成因铅的生长相对于其他储层而言被延迟（尽管铀成因铅的生长与其他储层相似）。因此，铅构造演化曲线已被广泛用于推断许多矿床的储层来源，如下所述。 Doe 和 Zartman (1979) 评估了一系列（主要是年轻的）矿床与铅矿构造模型的对应关系。与其他一般模型一样，模型年龄可能非常不准确，但除了一些明显的例外（例如一些密西西比河谷型矿床），模型中矿床中铅的来源与推断成矿的地质环境一致。

Kramers 和 Tolstikhin (1997) 使用类似的同位素储库之间的同位素和元素交换概念来模拟铅同位素演化。他们的方法与能源部及其同事的方法不同，因为它涉及九个（而不是四个）不同的储层，包括地核，并使用地壳增长率作为模型的输入。与 Doe 及其同事一样，Kramers 和 Tolstikhin (1997) 能够相当好地模拟当今的地壳和地幔储层。

由于全球铅同位素演化模型的不准确，一些工作者（Thorpe et al. 1992；Thorpe 1999；Carr et al. 1995；Sun et al. 1996）建立了模拟省级铅同位素增长的演化模型。这些模型可以非常准确和精确地模拟同位素生长，但直接比较这些模型或将模型扩展到其校准储层之外是有问题的。因此，对于全球或大规模比较，使用全球模型（例如 Stacey 和 Kramers 1975；Cumming 和 Richards 1975；Zartman 和 Doe 1981）更为有效。

如上所述，铅同位素模型年龄假设自分析矿物结晶以来没有发生放射性生长，即铀（和钍）的浓度非常低，以至于结晶以来产生的额外放射性铅可以忽略不计。其他矿物也符合富铅、贫铀和钍的标准。这些矿物中最常见的是钾长石。在许多情况下，测得的钾长石比率实际上与结晶继承的初始比率相同（参见下面有关分析技术的讨论）。不太常见的硒化铅（克劳斯铅矿）、碲化物（阿尔泰石）和硫磺盐（海狸石、褐藻土和菱钠石）矿物也可以进行分析（Thorpe 2008）并保留初始比例。

上述讨论假设感兴趣的矿物自结晶以来一直是一个封闭的系统；如果系统已打开（即由于重结晶、蚀变或第二次矿化事件），同位素比率将反映系统打开时的比率或初始结晶期间产生的铅与重置事件期间引入的铅之间的混合物。

#heading(level: 2, outlined: true, bookmarked: true)[4 分析方法]

对于成矿研究和勘查，最常见的铅同位素分析方法是热电离质谱法 (TIMS) 或多接收器电感耦合等离子体质谱法 (MC-ICP-MS)，对矿物分离物和岩石粉末溶解产生的溶液进行分析。在过去的二十年中，MC-ICP-MS 的发展见证了铅同位素分析的一场革命，与 TIMS 相比，它可以以低得多的成本进行高质量的分析。这主要是因为 MC-ICP-MS 分析比 TIMS 分析更快速且劳动强度更低。

对于 TIMS 和 MC-ICP-MS 分析，使用一系列化学攻击溶解样品，然后使用离子蒸馏柱淘洗以去除基质元素。对于传统的 TIMS 分析，这是 20 世纪 90 年代初中期之前最常见的分析方法；将洗脱液中的铅负载到硅胶-磷酸悬浮液中的铼灯丝上（Cameron 等人，1969），在某些情况下，在添加 #super[202];Pb 或 #super[207];Pb 尖峰后。#footnote[1. 加标物是含有已知丰度和比例的选定铅、铊和/或铀同位素的溶液，添加到样品或样品溶液中以在质谱分析过程中量化质量分馏。]; 电流通过灯丝，铅被电离，使用电势梯度加速，形成光束，使用电磁体按质量分裂，然后使用法拉第杯探测器进行分析。然后使用根据标准确定的分馏因子进行归一化，以校正分析过程中的质量分馏。传统 TIMS 分析的外部分析精度 (2σ) 对于 #super[206];Pb/#super[204];Pb 通常为 0.05%，对于 #super[207];Pb/#super[204];Pb 和 #super[208];Pb/#super[204];Pb 为 0.1%（参见 Carr 等人，1995）。

由于传统分析的精度不足以解决许多地质问题，因此在过去 20-30 年中开发了新方法来提高精度。其中第一个是 TIMS 分析，在 20 世纪 90 年代中期得到广泛使用，其中在加载到灯丝上之前将尖峰添加到等分的洗脱液中。然后如上所述加载和分析加标和未加标等分试样，使用加标分析和 Dodson (1963) 开发的数学方程对未加标分析进行质量分馏校正。双峰 TIMS 分析涉及包含两种同位素的峰（#super[202];Pb-#super[205];Pb：Todt 等人 1993；#super[204];Pb-#super[207];Pb：Woodhead 等人 1995），而三峰分析则更精确，涉及包含三种同位素的峰（#super[204];Pb-#super[206];Pb-#super[207];Pb：Galer 和 Abouchami 1998）。双峰和三峰分析的典型外部分析精度 (2σ) 对于 #super[206];Pb/#super[204];Pb 为 0.008–0.034%，对于 #super[207];Pb/#super[204];Pb 为 0.010–0.047%，对于 #super[208];Pb/#super[204];Pb 为 0.012–0.057%（基于重复分析）来自一系列实验室的 SRM981：Thirlwall 2000）。由于精度的显着提高，双尖峰分析（每个样品需要运行两次质谱仪）的额外时间和费用对于许多地质研究来说是合理的。对于 TIMS 分析方法的更详细描述，读者可以参考上述参考文献以及 Tuttas 和 Habfest (1982)。

对于 MC-ICP-MS 分析，在溶解过程中将含有已知浓度和比例的铊同位素（#super[203];Tl 和 #super[205];Tl：Hirata 1996；Belshaw 等人 1998；Rehkämper 和 Halliday 1998；Woodhead 2002）的掺杂示踪剂溶液等分试样添加到样品中。所得溶液通过离子蒸馏进行纯化，然后将洗脱液吸入 MC-ICP-MS 的电离室中并进行分析。使用根据溶解过程中添加的掺杂同位素确定的质量分馏因子来校正仪器质量分馏；这比传统的 TIMS 分析更精确，但比双峰或三峰 TIMS 分析的精度低。 MC-ICP-MS 分析的典型外部分析精度 (2σ) 为：#super[206];Pb/#super[204];Pb 为 0.018–0.053%，#super[207];Pb/#super[204];Pb 为 0.030–0.047%，#super[208];Pb/#super[204];Pb 为 0.012–0.057% (Thirlwall) 2000；R Maas，2021，个人）。有关 MC-ICP-MS 分析所用方法的更多详细信息，请参见上述参考文献以及 Albarède 等人的文章。 （2004）和贝克等人。 （2004）。

由于钾长石是常见的造岩矿物，相对于铀和钍，铅的浓度较高，因此这些矿物可以提供有关其母岩（例如花岗岩）的初始同位素组成的信息。然而，由于钾长石很容易改变或重结晶，因此它们可以表现出开放系统行为。为了最大限度地减少这些影响并排除放射性铅的影响，使用连续酸浸来分析钾长石和（不太常见的）单斜辉石。通常，第一次浸取使用相对较弱的酸或酸组合（HCl-HNO#sub[3];），然后使用更强的酸（浓HF-HNO#sub[3];）浸出（例如Carr等人，1995）。早期的浸出去除了不稳定的放射性铅，而后期的浸出溶解了矿物晶格中的普通铅，并被视为表征矿物的初始比率的最接近的近似值。

还可以使用两种微量分析技术（二次离子质谱 (SIMS) 和多接收器激光烧蚀电感耦合等离子体质谱 (MC-LA-ICP-MS)）直接从样品中提取用于同位素分析的材料。在这两种情况下，分析点的直径通常低于 100 μm，而 SIMS 分析在某些情况下，宽度小于 10 μm。涉及 SIMS 的方法，包括敏感的高分辨率离子微探针 (SHRIMP)，在 U-Pb 地质年代学中应用最多，由 Chelle-Michou 和 Schaltegger (2023) 进行了描述。吉贡等人。 (2020) 描述了一项研究，该研究记录了 SIMS 分析方铅矿中铅同位素的微尺度变化，如下面有关未来发展的部分所述。涉及 MC-LA-ICP-MS 的方法可能精度较低，并且需要更大的光斑尺寸 (Zametzer et al. 2022)，尽管这些缺点不利于更快速的分析、更低的成本以及分析更大范围样品类型的能力。例如，佩特克等人。 (2010) 分析了流体包裹体中的铅同位素，并利用这些数据推断了宾厄姆峡谷斑岩铜矿区的铅来源（见下文）。 MC-LA-ICP-MS 分析的典型外部精度 (2σ) 为：#super[206];Pb/#super[204];Pb 为 0.10–0.18%，#super[207];Pb/#super[204];Pb 为 0.084–0.17%，#super[208];Pb/#super[204];Pb 为 0.085–0.16%（基于内部长石标准的重复分析） “奥尔巴尼”：Zametzer 等，2022）。

#heading(level: 2, outlined: true, bookmarked: true)[5 铅同位素在成矿研究与勘查中的应用]

在过去的几十年里，铅同位素特征在学术成矿研究和实际勘查中发现了许多用途和潜在用途。最常见的学术用途是使用同位素作为指纹识别工具来识别金属来源区域，但最近同位素特性的空间变化已被用来识别和绘制构造和成矿区的范围、特征、禀赋和起源。对于实际勘查，铅同位素比值的地区尺度变化可以作为矿石的直接矢量，铅同位素比值可以用来区分某些省份的不同矿化类型，铅同位素特征可以指示某些矿床类型的肥力，在某些情况下还可以指示尺寸潜力。下面列出了所有这些用途的示例。这些研究可以使用矿物分离物和整个岩石的分析，尽管解释贫铅样品（矿物分离物和整个岩石）的分析可能会出现问题，因为确定初始比率（这在许多研究中至关重要）需要有关分析样品中铅、铀和钍的年龄和浓度的信息。此外，在此类分析中更难以确定开放系统的行为。尽管如此，下面的一些案例研究除了矿物分离物之外还使用整个岩石样品进行分析。

#heading(level: 3, outlined: true, bookmarked: true)[5.1 确定铅来源]

与在矿床成因研究中收集同位素数据的大多数元素不同，铅通常作为矿石金属从许多收集铅同位素数据的矿床中提取。因此，无需任何假设即可将同位素系统与这些矿床中的矿石金属组合联系起来。金属稳定同位素系统，如铁（Troll et al. 2019；Lobato et al. 2023）、铜（Li et al. 2010；Wilkinson 2023）和锌（John et al. 2008；Mathur and Zhou 2023）也具有这一优势。另一方面，将 Nd-Sm、Re-Os、Hf-Lu 放射成因系统和大多数轻稳定同位素系统与矿石矿物和组合联系起来通常并不简单。铅通常存在于其他矿床类型中，但不被提取，作为矿石组合或与矿石相关的流体包裹体中的痕量或微量元素。在这些情况下，铅同位素也可以用作示踪剂来确定金属来源，尽管需要对铅和具有经济利益的矿物/金属之间的关系进行假设。下面我们给出了一些回收铅和存在但未回收铅的研究示例。必须强调的是，有关该主题的文献非常广泛，因此本综述仅包含部分研究。 Russell 和 Farquhar (1960)，Cannon 等人。 (1961)、Doe 和 Stacey (1974)、Doe 和 Zartman (1979) 以及 Gulson (1986) 总结了其他例子。

#heading(level: 4, outlined: true, bookmarked: true)[5.1.1 对铅为矿石金属的矿床的研究]

尽管铅可从多种矿床类型中回收，但最相关的铅来源是页岩锌铅银矿床、密西西比河谷型锌铅矿床（MVT；包括爱尔兰型矿床）和火山成因块状硫化物矿床（VHMS）。这些矿床类型中铅（以及由此推断的锌）的起源在历史上一直存在争议，随着时间的推移，不同作者提出了涉及地壳或地幔、岩浆热液或淋滤围岩来源的假设。 Brevart 等人的研究作为使用铅同位素解决这些问题的例子。 (1982)，费恩等人。 (1983)，雷尔瓦斯等人。 (2001)，利奇等人。 (2005) 以及 Vaasjoki 和 Gulson (1986) 总结如下。选择这些例子是为了涵盖所有主要类型的铅矿床，并说明使用铅同位素确定铅源的不同方法。

法国中南部的中央高原含有相对较多的小型锌铅矿床和矿点，包括层状页岩矿床、后生碳酸盐岩矿床和交叉脉矿床。这些矿床由被海西期花岗岩侵入的显生宙变沉积岩所孕育。布雷瓦特等人。 （1982）通过对这些矿床中的方铅矿进行分析，确定了两个离散的种群，一个是放射成因较少的种群（种群 1），主要是古生代沉积序列中的碳酸盐岩层状矿床，另一个是放射成因较多的种群（种群 2），主要是脉状矿床，但也包括层状砂岩矿床 Largentiére 矿床（图 3a）。第二个，更多的放射成因群体与钾长石分析确定的海西期花岗岩的同位素组成重叠（Vitrac 等人，1981 年；Brevart 等人，1982 年；图 3a）。这些结果表明存在两个矿化事件，一个同生或早期成岩事件，以及与海西岩浆作用和变形相关的第二个事件。在后一种事件中，铅可能是通过与花岗岩侵入相关的岩浆热液过程获得的，或者是通过花岗岩侵入和结晶后的浸出而获得的。

#fig("3", [#super[206];Pb/#super[204];Pb 与 #super[207];Pb/#super[204];Pb 图显示来自法国中央高原矿床和矿点的富铅矿物的铅同位素组成（Brevart 等人，1982 年）与当地海西期花岗岩的初始同位素组成进行比较（Vitrac 等人，1981 年；Brevart 等人的图表组合）。 1982）； b 日本北陆地区富铅矿物的铅同位素组成，说明了黄色（富铜）和黑色（富锌）铅同位素特征的差异（根据 Fehn 等人 1983 年修改）； c 与来自 Neves Corvo 矿床和其他伊比利亚黄铁矿带块状硫化物矿床的硫化物铅同位素组成相比，来自 Neves Corvo 矿床的锡石铅同位素组成的变化（根据 Relvas 等人 2001 年修改；来自 Marcoux 1998 年的伊比利亚黄铁矿带硫化物数据）； d 尤安米地体中火山成因块状硫化物矿床和造山金矿床的方铅矿和阿尔泰石的铅同位素组成与根据 Cumming 和 Richards (1975) 铅演化模型计算的等时线重叠（根据 Browning 等人 1987 年修改）], "ch06_fig03.jpg", width: 15.40cm)

经过 20 世纪 70 年代末和 80 年代初日本和国际研究人员的系统研究，日本中新世北陆地区的 Zn-Pb-Cu-Ag-Au 矿床成为世界上最了解的矿床之一（Ohmoto 和 Skinner，1983）。这项研究对于理解 VHMS 矿床的成矿过程至关重要。作为该研究计划的一部分，Fehn 等人。 (1983)对该地区的矿床进行了系统的铅同位素研究（主要使用方铅矿分析，辅以全岩矿石分析）以确定铅来源。作者在各个矿床中发现了一致的模式，其中黄色（富铜）矿石样品的放射性成因总体上低于黑色（富锌铅）矿石样品（图 3b）。费恩等人。 (1983) 对这些结果和来自潜在烃源岩的数据的解释表明，富锌铅矿石中的铅主要来自宿主火山序列（或来自相关的侵入岩），而富铜矿石中存在重要的基底铅成分。来源的差异被解释为随着热液系统从较低温度的富锌铅矿化到较高温度的富铜矿化，矿石流体更深地渗透到盆地的结果（Fehn等人，1983）。

葡萄牙早期石炭纪 Neves-Corvo 矿床对于 VHMS 矿床来说是不寻常的，因为矿石中含有锡、铜、锌和铅，这引发了人们对异常锡来源的疑问。 Relvas 等人进行的铅同位素研究。 (2001)，在 Sm-Nd 和 Rb-Sr 同位素系统结果的支持下，表明 Neves Corvo 存在两种类型的铅。图 3c 中的 #super[206];Pb/#super[204];Pb 与 #super[207];Pb/#super[204];Pb 图确定了同位素数据的两个趋势，一个与伊比利亚黄铁矿带中其他 VHMS 矿床相对应的陡峭趋势，以及以锡石分析为特征的较浅趋势。与锡石趋势相关的表观年龄是不现实的（\~934 Ma）。根据动物群组合，该矿床的围岩年龄为斯特鲁尼晚期（354.8-354.0 Ma）（Oliveira 等人，2004 年），硫化物锡石 Rb-Sr 误差年代线和黄铁矿 Re-Os 等时线得出的年龄分别为 347 ± 25 和 354 ± 29 Ma（Relvas 等人，2001 年；穆哈等人，2005）。雷尔瓦斯等人。 (2001) 提出，锡石 Pb-Pb 趋势反映了可能来自岩浆源的更多放射性铅源混合到矿化系统中，尽管这种源没有暴露在该地区。

在合成沉积物中的锌铅矿床时，Leach 等人。 (2005) 记录并比较了世界各地页岩矿床和 MVT 锌铅矿床的铅同位素特征，得出了与这些矿床中铅的来源有关的几个重要结论。最重要的结论是，两种矿床类型中的铅几乎完全来自地壳来源，很少或没有地幔输入。作者还指出了这两种主要沉积物类型的锌铅矿床之间的一些重要差异。他们发现，在沉积物沉积矿床中观察到的铅同位素比的大范围变化大部分是由 MVT 矿床造成的。无论用于计算年龄的模型如何，显生宙 MVT 矿床通常都有未来的模型年龄。

Nier (1938) 最初认识到许多 MVT 矿石的异常放射性特征，后来由 Houtermans (1953) 在美国三州 MVT 地区的 Joplin 矿后领导，将其称为 Joplin 型或 J 型。加农等人。 (1961) 发现虽然许多北美 MVT 矿石含有 J 型铅，但许多欧洲 MVT 矿床却没有； Vaasjoki 和 Gulson (1986) 指出澳大利亚 MVT 矿床含有 J 型铅。除了许多 MVT 矿床的放射成因特征外，Vaasjoki 和 Gulson（1986）还根据其铅同位素特征划分了两种类型的 MVT 矿床：（1）具有同位素均质铅的矿床，以及（2）具有高度异质性铅的矿床，在 #super[206];Pb/#super[204];Pb 与 #super[207];Pb/#super[204];Pb 图上定义了线性阵列。 Vaasjoki 和 Gulson (1986) 发现，前一类沉积物发生在基底仅比盆地稍古老的盆地中，而后一类沉积物发生在比下伏基底显着年轻（至 1300 Myr）的盆地中（图 4）。

#fig("4", [过量放射性铅（Δ#super[206];Pb/#super[204];Pb = 测量的 #super[206];Pb/#super[204];Pb 与使用 Cumming 和 Richards (1975) 模型计算的平均铅之间的差异）与结晶基底和围岩之间的年龄差异（ΔT = 基底年龄 - 主体单元年龄）之间的关系。请注意，除了 Pine Point 之外，所有沉积物的放射源性都随着 ΔT 的增加而增加。], "ch06_fig04.jpg", width: 15.40cm)

解释这些阵列及其高放射性特征的机制是有问题的。加农等人。 （1961）建议（1）在较长时期内放射性铅逐渐积累，或（2）在短时间内将放射性铅与普通铅混合。这两个过程的关键是将放射性铅与普通铅分离。 Chiaradia 和 Fontboté (2003) 证明，在弱酸侵蚀过程中，放射性铅优先从岩粉中浸出，而普通铅在强酸侵蚀过程中优先浸出；在钾长石中也发现了类似的反应（参见 Carr 等人 1995）。这些结果也适用于铅源岩（Ströbele 等，2012），因此，放射性铅比普通铅更容易浸出。

Chiaradia 和 Fontboté (2003) 以及 Ströbele 等人的结合。 (2012) 的结果可以解释两种类型的 MVT 矿床 (Vaasjoki 和 Gulson 1986)。在不同强度的非普遍蚀变过程中，从古老的结晶基底（即花岗岩和高级变质岩）中提取高放射性铅，将产生高度异质性的铅，这是 Vaasjoki 和 Gulson（1986）的（2）型矿床的特征。如果蚀变更加强烈和普遍，并影响低品位变沉积岩和基性岩，则会提取出普通铅，从而导致（1）MVT矿床的均质铅特征。

#heading(level: 4, outlined: true, bookmarked: true)[5.1.2 铅为微量元素或微量元素的矿床研究]

铅以异常微量元素的形式存在于许多类型的矿床中，以方铅矿的形式存在或替代其他矿石和脉石矿物。如上所述，虽然铅同位素数据可用于推断这些矿床中铅的来源，但在从铅同位素数据推断矿石金属来源时必须谨慎行事。下面以西澳大利亚造山金矿床、美国犹他州宾厄姆峡谷斑岩铜矿床和中国大湖金钼矿床为例，说明当铅不是主要矿石成分时，铅同位素确定金属来源的潜在用途和缺陷。

西澳大利亚的伊尔加恩克拉通是太古代造山带的两个主要金矿省之一，另一个是加拿大东部的阿比蒂比亚省。 Yilgarn Craton 的资源和产量总计约 8 克拉黄金（Robert 等人，2005 年）。鉴于当时关于金矿化时间（即同生与表观）的争议，Browning 等人。 (1987) 对来自默奇森省和南十字星省（当前术语为 Youanmi 地体）和东部金矿省（超级地体）的造山金矿、VHMS 和与科马提矿相关的 Ni-Cu-PGE 矿床的方铅矿进行了铅同位素分析，以确定矿化的相对和绝对年龄。在尤安米地体中，布朗宁等人。 (1987) 使用 Cumming 和 Richards (1975) 的演化模型估计 VHMS 矿床的模型年龄在 3050 到 2970 Ma 之间，造山金矿床的模型年龄大多在 2865 到 2755 Ma 之间（图 3d）。尽管这些模型年龄比目前公认的这些矿床年龄早 100–200 Myr（VHMS 矿床约为 2950 Ma；Wang 等人，1998），造山金矿床年龄为 2670–2620 Ma（Robert 等人，2005）），但模型年龄的差异支持金矿床具有表观成因而不是同生成因的解释。东部金矿区超地层的结果不明确：矿脉金的同位素特征与 VHMS 矿床没有足够的差异，无法自信地将矿脉金矿床归因于更年轻的表观遗传起源。东部金矿区的数据表明 μ 存在显着的变异性，Browning 等人。 (1987) 将其归因于东部金矿超地块部分地区存在旧地壳，Oversby (1975) 和后来的铅同位素测绘都强调了这一推论。

在该类型的第一项研究中，Pettke 等人。 (2010) 使用高精度 MC-LA-ICP-MS 分析来确定 Bingham Canyon 斑岩铜矿床中特征明确的流体包裹体的铅同位素组成。这项研究与此处介绍的其他研究的不同之处在于，铅同位素分析是针对矿石流体的。分析的流体包裹体来自与矿石相关的石英，被解释为伪次生包裹体，并且位于包含辉钼矿等矿石矿物的平面上。这些流体包裹体可能含有数百至数千 ppm 的铅，因此优先于分析矿床中的含铅矿物，因为 Pettke 等人考虑了后者。 （2010）更容易受到沉积后同位素扰动的影响。流体包裹体分析定义了一个紧密组，该组在 #super[208];Pb/#super[206];Pb 阵列的放射源性更强的一端绘制，而 #super[207];Pb/#super[206];Pb 空间则由流体包裹体、钾长石和方铅矿数据定义（图 5a）。该阵列趋向于 MORB 源地幔的放射性较少的当今值。在 #super[206];Pb/#super[204];Pb 与 #super[207];Pb/#super[204];Pb 空间中，流体包裹体数据还定义了一个紧密阵列，该阵列位于使用区域（相对于宾汉峡谷）交代地幔捕虏体数据定义的次大陆岩石圈地幔趋势和方铅矿分析的紧密分组之间（图 5b）。结合蒙特卡罗模拟，Pettke 等人。 （2010）对数据的解释表明，宾厄姆峡谷岩浆和矿化是通过次大陆岩石圈地幔的融化而产生的，这些岩石圈地幔是在怀俄明克拉通下方的古元古代期间向北倾俯冲过程中交代化的。他们进一步认为，这种古老的交代地幔可能是美国西部主要斑岩铜钼和钼矿床形成的关键。人们日益认识到预先存在的交代地幔的重要性是形成斑岩铜矿（Richards 2009）和世界各地其他矿床类型的关键。

#fig("5", [#super[208];Pb/#super[206];Pb 与 #super[207];Pb/#super[206];Pb (a) 和 #super[206];Pb/#super[204];Pb 与 #super[208];Pb/#super[204];Pb (b) 图表显示了来自 Bingham Canyon 矿床和相关岩浆岩的流体包裹体、方铅矿和岩浆钾长石的铅同位素组成（根据 Pettke 等人修改等，2010）。显示现今 MORB 源地幔组成 (A) 和 MORB 源地幔演化 (B) 的油田来自 Kramers 和 Tolstikhin (1997)], "ch06_fig05.jpg", width: 10.51cm)

Ni等人的研究。 （2012）关于中国大湖矿床的研究表明了使用多种放射性同位素系统（在本例中为 U-Th-Pb、Rb-Sr 和 Sm-Nd）来确定金属和流体来源的演变趋势。大湖金钼矿床是中国中部秦岭造山带太古宙至古元古代太华超群的混合岩和黑云斜长片麻岩中的构造控制型石英脉矿床。对与辉钼矿共生的热液独居石的 SHRIMP U-Pb 分析表明，主要成矿事件的年龄为 218 ± 5 Ma（Li 等，2011）；数据还表明，同位素扰动接近 125 Ma。大湖矿床的初始铅同位素比（以及 #super[87];Sr/#super[86];Sr#sub[218];、#sub[Ma]; 和 ε#sub[Nd, 218 Ma];）与所在太华超群的铅同位素比不同（图 6），表明铅（以及 Sr 和 Nd：图 6a）以及可能的金和钼至少部分来自外源。矿石中的铅同位素数据定义了从放射源较多的围岩到放射源较少的源（图中的假设流体）的总趋势，特别是在 #super[206];Pb/#super[204];Pb 与 #super[207];Pb/#super[204];Pb 图上（图 6b）。基于所使用的三种放射性同位素系统，Ni 等人。 (2012) 认为铅、锶和钕——以及由此推断的成矿流体金和钼——要么来自贫乏的地幔，要么来自耐火的俯冲洋板。矿石的同位素组成表明该流体与以太华超群为代表的围岩储层混合。

#fig("6", [显示中国大湖矿床同位素特征的图表：(a) #super[87];Sr/#super[86];Sr#sub[218 Ma]; 与 ε#sub[Nd, 218 Ma]; 图，(b) #super[206];Pb/#super[204];Pb 与 #super[207];Pb/#super[204];Pb 图（根据 Ni 等人 2012 年修改）。在这两张图中，同位素值已根据成矿时间 (218 Ma) 进行校正；矿石和围岩的同位素组成以字段显示，个别分析以符号显示。假设的矿石流体在与沉积地点的围岩储层混合之前也显示为场。 (b) 部分还包括 Zartman 和 Doe (1981) 的铅构造演化曲线], "ch06_fig06.jpg", width: 12.48cm)

#heading(level: 4, outlined: true, bookmarked: true)[5.1.3 用铅同位素确定金属源——买家注意]

与用作地球化学和地质过程示踪剂的其他同位素系统和元素一样，在评估使用铅同位素确定的金属来源时必须考虑许多因素。其中包括矿化后铅同位素比可能发生变化、铅和其他矿石金属的来源可能不同的可能性，以及解决来源的模糊性。

为了对成矿系统中的铅同位素系统学进行可靠的解释，同位素系统的特征必须是成矿时的特征。如上所述，可以通过在随后的矿化事件期间添加普通铅或通过铀和钍的衰变导致的放射性铅矿化后向内生长来将铅引入到矿化样品中。将铅同位素数据解释为源示踪剂时，必须考虑这两个过程，并在可能的情况下进行纠正。

在回收铅的矿床中，铅同位素特征直接反映了矿石金属的来源，但在未回收铅的矿床中，隐含的假设是铅的来源与矿石金属的来源相似（例如上述情况中的铜、金或钼）。正如布朗宁等人所记录的那样。 (1987) 和麦克诺顿等人。 （1993），并由休斯顿等人强调。 （2014），东部金矿超地块造山金矿床的铅同位素特征非常狭隘，表明铅的当地地壳来源。尽管根据铅同位素数据推断金的地壳来源很诱人，但铅和金可能具有不同的来源，并且无法明确推断地壳金的来源。

Ni 等人的数据。 (2012) 强调了使用铅同位素来识别金属来源的模糊性。尽管存在大湖矿床中金、钼和铅的来源是否相同的问题，但铅的来源有些模糊。如图6b所示，矿液的铅同位素组成位于Zartman和Doe（1981）下地壳和地幔储层之间，这与矿液中铅的重要成分来自下地壳的可能性以及Ni等人的首选解释一致。 （2012）地幔或海洋板块来源。也许从此类研究中得出的更重要的结果是可以将哪些储层排除在金属来源之外。就大湖矿床而言，上地壳和造山带储层都可以被排除在铅（可能还有钼和金）的潜在来源之外，这对成因模型产生了重要的限制。

#heading(level: 3, outlined: true, bookmarked: true)[5.2 模型年龄、μ和成矿年龄]

铅同位素演化模型可用于给定的铅同位素分析，以确定模型年龄、μ、κ 和 ω。必须强调的是，这些参数取决于所使用的模型——使用例如 Stacey 和 Kramers (1975) 模型确定的模型年龄、μ κ 和 ω 与使用 Cumming 和 Richards (1975) 模型确定的模型不同。模型年龄不能被视为等同于地质年代——有许多过程会影响先导演化模型，从而影响模型年龄。事实上，模型年龄和独立确定的矿化年龄之间差异的空间变化可以用来推断这些过程。

在演化模型产生的参数中，模型年龄和 μ 与成矿研究最相关。尽管使用局部校准的铅演化模型可以产生准确且精确的模型年龄（例如Thorpe等人，1992年；Thorpe 1999；Carr等人，1995年；Sun等人，1996年），该模型的很大一部分（基于Thorpe（1999）模型对加拿大阿比蒂比省火山成因块状硫化物矿床的应用，约20%）年龄可能不准确；全球模型的准确性甚至更低。模型年龄应仅被视为指示性的，并使用更可靠的技术来确定矿化年龄。由于多种原因，模型年龄不准确，例如应用了不合适的模型。年龄不准确的另一个可能原因是使用的同位素比率不是初始比率。对 U/Pb 和 Th/Pb 比率较低的样品（例如方铅矿或其他富含 Pb 的矿物，以及一些整块岩石）进行分析可得出初始比率。作为一般规则，铅浓度超过 1000 ppm 的样品会产生初始比率，除非它们还含有异常高浓度的 U 和/或 Th。钾长石的渗滤液分析也可以得出初始比率，但贫铅样品（例如大多数整块岩石和许多黄铁矿）的分析需要针对铀和钍衰变导致的铅结晶后向内生长进行校正。只有已知铅引入年龄以及 U/Pb 和 Th/Pb 时，这种情况才会发生。如果发生第二次铅引入事件，即使是富铅材料的测量比率也将不是初始比率。在进行铅同位素研究时，应寻求初始比率，并且最好对矿床或岩石单元进行多次分析。

#heading(level: 3, outlined: true, bookmarked: true)[5.3 使用铅同位素数据进行同位素绘图]

地理信息系统空间数据分析包的开发和大量放射成因分析的可用性使得区域到大陆尺度的同位素测绘成为可能，由此产生的地图不仅对成矿作用而且对构造学都有影响。然而，甚至在 GIS 分析发展之前，许多工作者就已经认识到同位素数据可以绘制构造边界。例如，几十年前，Rb-Sr数据已被用来识别和绘制北美西科迪勒拉山脉（Armstrong等人，1977年；Kistler和Peterman，1978年；Burchfiel和Davis，1981年）和澳大利亚东部（Webb和McDougall，1968年）的元古代边缘。 Bennett 和 DePaolo (1987) 使用钕同位素绘制了西科迪勒拉元古代地壳的范围，Zartman (1974) 定义了美国西部广泛的铅同位素区。 Wooden 和他的同事（Wooden 和 Aleinikoff 1987；Wooden 和 Miller 1990；Wooden 和 DeWitt 1991）利用亚利桑那州和加利福尼亚州铅同位素比率的详细变化来确定元古代省之间的边界区域，该边界区域在广义上对应于由钕同位素数据定义的边界（图 7）。此外，Chiaradia 等人。 (2006) 确定了中亚阿尔泰造山带独特的铅同位素省和边界，Tessalina 等人。 (2016) 定义了乌拉尔造山带南部从西向东 VHMS 沉积物 μ 的系统性减少。在后一项研究中，较高的 μ 区与弧后区相关，而较低的 μ 区与岛弧相关。托斯达尔等人。 (1999)总结了早期研究的许多结果，说明了铅同位素测绘在构造和成矿研究中的潜力。

#fig("7", [地图 (a) 显示了美国西部的铅同位素和钕同位素省份（根据 Wooden 和 DeWitt 1991 年修改；Nd 省份由 Bennett 和 DePaolo 1987 年修改）。 (a) 中的颜色表示 Wooden 和 deWitt (1991) 定义的铅同位素省的范围。棕色粗线表示 Bennett 和 DePaolo (1987) 定义的钕同位素区之间的边界；粗蓝线定义了亚利桑那州中部和亚利桑那州南部铅同位素亚省之间的边界（Wooden 和 deWitt 1991）。插图 (b) 显示了亚利桑那州中部和（主要是）亚利桑那州西北部的莫哈维铅同位素省份 ΔJ (Delta Jerome) 的空间变化（根据 Duebendorfer 等人 2006 年修改）。 Wooden 和 DeWitt (1991) 将 ΔJ 参数定义如下：“为了强调这些样品之间 #super[207];Pb/#super[204];Pb 的差异，使用了归一化技术。计算了模型 1.70 Ga #super[207];Pb/#super[204];Pb—#super[206];Pb/#super[204];Pb 等时线，该等时线通过来自 United Verde 的方铅矿铅同位素数据杰罗姆矿山（#super[206];Pb/#super[204];Pb = 15.725，#super[207];Pb/#super[204];Pb = 15.270，#super[208];Pb/#super[204];Pb = 35.344）对于任何给定的样品 a 测量的 #super[206];Pb/#super[204];Pb。可以计算出落在该模型等时线上的 #super[207];Pb/#super[204];Pb 比率，通过从样本值中减去模型值并乘以 100，将从样本中测量到的 #super[207];Pb/#super[204];Pb 与计算值进行比较。这个得出的数字称为 Delta Jerome 值。], "ch06_fig07.jpg", width: 15.40cm)

然而，这些研究并没有制作显示铅同位素比率变化和导出参数的地图，而是制作了显示省份边界的广义地图（例如图 7a）、关于省份或宽幅横断面位置的一般说明（例如 Chiaradia 等人 2006 年）。尽管以这种方式示出的结果产生了有用的趋势，但在地图图像上绘制轮廓（或映射）结果可以显示使用其他技术不明显的微妙之处。 Duebendorfer 等人最早绘制了铅同位素参数空间变化的一些研究。 （2006）和休斯顿等人。 （2005）。杜本多弗等人。 (2006) 详细表明，亚利桑那州中部和莫哈韦铅同位素（子）省之间的边界带最初由 Wooden 和 Miller (1990) 定义，相对复杂，有许多离散的新生地壳区域（图 7b），被解释为裂谷盆地。如 Duebendorfer 等人所示。 (2006)，导出的铅同位素参数的映射（在本例中为 ΔJ (delta Jerome) 参数；定义参见图 7 的标题）可以识别更通用的方法中未显示的模式的细微变化。此外，这些更微妙的变化可能具有成矿和勘查意义，如下所述。然而，应该指出的是，Duebendorfer 等人的研究列出了详细信息。 （2006）需要相对较高的数据密度。需要强调的是，数据密度对同位素测绘产生的模式有显着影响；这些模式在数据密度低的区域不可靠。

下面我们描述了一些最近的研究，其中显示了在省和大陆尺度上绘制的铅同位素数据参数变化的地图。其中包括休斯顿等人的研究。 Blichert-Toft 等人 (2005, 2014) 在西澳大利亚太古宙 Yilgarn 克拉通和加拿大阿比蒂比-瓦瓦亚省 (Abitibi-Wawa Subprovince) （2016）在欧洲，以及休斯顿等人。 （2016，2017）在澳大利亚东部的塔斯曼元素。 Champion 和 Huston (2016, 2023) 提供了铅（和 Nd）同位素测绘的更多示例。

#heading(level: 4, outlined: true, bookmarked: true)[5.3.1 西澳大利亚州东部金矿区超地体和加拿大阿比蒂比-瓦瓦省的铅同位素测绘]

休斯顿等人。 (2005, 2014) 使用来自加拿大东部金矿超地层和阿比蒂比-瓦瓦亚省的新太古代造山金和 VHMS 矿床的铅同位素数据，利用阿比蒂比-瓦瓦铅同位素演化模型绘制了 μ 的空间变化图（Thorpe 等人，1992 年；Thorpe，1999 年）。东部金矿超级地体的结果定义了一个内部、北向的低 μ 区域，该区域对应于低 T#sub[2DM]; 区域（T#sub[2DM]; 是使用两阶段钕演化模型从贫化地幔中提取的模拟年龄（详细信息参见 Champion 和 Huston (2023)），使用花岗岩钕数据绘制（图 8；另参见 Champion 和 Cassidy 2008；Champion 和 Huston 2016， 2023）数据还定义了横跨艾达断层的 T#sub[2DM]; 的主要梯度，该断层将东部金矿超级地体与西部的 Youanmi 地体分开。 (7.69-7.96) 高于东部金矿超级地体 (8.05-9.05)，只有后者地体中的北向低 μ 区 (8.05-8.15) 接近阿比蒂比-瓦瓦亚省观测到的值。 Huston 等人 (2014) 将这些低 μ 区解释为具有更大地幔输入的伸展区，并发现大多数 VHMS 矿床位于他们发现，根据铅和钕同位素数据确定，太古代和元古代 VHMS 矿床优先与新生地壳相关，新生区域和省份的资源禀赋明显高于较演化区域（图 9：Champion 和 Huston，2016 年），相比之下，与科马提矿相关的硫化镍 (KANS) 矿床与较演化地壳的关系更为密切。东部金矿超级地体（图 8）中，KANS 矿床很常见，来自阿比蒂比-瓦瓦省的有限数据表明，该幼年地体中的少数 KANS 矿床与更演化的特征有关。 1983）和 8.28 ± 0.12（Marbridge 矿床：Deloule 等人，1989），远高于当地 VHMS 矿石的范围。

#fig("8", [东部金矿超地层中 T#sub[2DM];（a：来自花岗岩分析）和 μ（b：来自火山成因块状硫化物和造山金矿床）的变化（根据 Huston 等人 2014 年修改）。分析的位置和矿床类型（主要来自 Browning 等人，1987 年）以不同的符号显示。还显示了主要与科马提岩相关的硫化镍矿床的位置；来自这些沉积物的数据并未用于确定 μ 的变化], "ch06_fig08.jpg", width: 15.40cm)

#fig("9", [该图显示了选定的太古代地体中火山孕育的块状硫化物矿床的总贱金属（Zn + Pb + Cu）的赋存关系，这些地体根据铅和钕同位素数据根据地壳特征（幼年或演化）进行分类（根据 Champion 和 Huston 2016 年修改）], "ch06_fig09.jpg", width: 15.40cm)

最近，Zametzer 等人。 (2022) 对沿着跨越东部金矿超级地体和 Youanmi 地体之间边界的横断面的花岗岩中的钾长石进行了 MC-LA-ICP-MS 分析。这项研究使用了最初的钕 T#sub[2DM]; 研究中使用的相同花岗岩样本（Champion 和 Cassidy 2008），并证明与 T#sub[2DM]; 数据一样，从铅同位素数据得出的参数（例如 μ 和 ω）在艾达断层上也有所不同，与东部金矿超地体相比，来自 Youanmi 地体的花岗岩具有更进化（更高 μ）的铅同位素特征。扎梅策等人。 (2022) 研究表明，钕和铅数据中的空间变化与遗传有关。

#heading(level: 4, outlined: true, bookmarked: true)[5.3.2 欧洲铅同位素测绘]

布利歇尔-托夫特等人。 (2016) 使用欧洲一系列矿床的矿石铅同位素分析来确定模型年龄，并使用 Stacey 和 Kramers (1975) 模型计算 μ 和 #super[232];Th/#super[204];Pb 值。计算出的模型年龄与欧洲主要构造旋回（斯维科芬尼期、泛非期、瓦里斯期、加里东期和阿尔卑斯期：图10）相匹配，并且与欧洲主要成矿时代的年龄一致。显示 Blichert-Toft 等人单独分析的 μ 和 ω (#super[232];Th/#super[204];Pb) 值的图。 （2016）显示了系统模式，特别是与欧洲的构造分区进行比较时。图 11 使用 Blichert-Toft 等人的数据。 （2016）计算了类似于东部金矿超地体和阿比蒂比-瓦瓦子省（见上文）和塔斯曼元素（见下文）的μ图。

#fig("10", [来自欧洲的主要模型年龄直方图（使用 Stacey 和 Kramers 1975 年模型），显示与主要构造周期的对应关系（根据 Blichert-Toft 等人 2016 年修改）], "ch06_fig10.jpg", width: 15.40cm)

#fig("11", [μ 的变化主要根据对富铅矿化样品的分析确定，覆盖欧洲构造边界（用于构建图像的铅同位素数据来自 Blichert-Toft 等人 2016 年；构造边界来自 Plant 等人 2005 年；Lahtinen 等人 2005 年；Richards 2015 年；Faure 和 Farrière 2022 年）。还指出了重要的火山孕育的大量硫化物区], "ch06_fig11.jpg", width: 15.40cm)

总体而言，南欧的特征是比北欧更高的 μ（图 11：Blichert-Toft 等，2016），但在这个广泛的细分范围内也有一些区域与构造边界和成矿域相对应。在北欧，加里东造山带的特点是低μ。在不列颠群岛北部，加里东造山带和阿瓦隆尼亚之间的边界以 μ 梯度为标志，爱尔兰中部地区的碳酸盐岩锌铅矿床与该梯度密切相关（Hollis 等人，2019）。 Avalonia 的特点是 μ 值较高，为 9.6-9.9（图 11）。瓦里斯造山带北部的 μ 值较低（大多为 9.5–9.6），但在法国南部，该构造区的 μ 值较高，为 9.7–9.9。该梯度大致对应于瓦里斯造山带内冈瓦纳地体的北部边界（参见 Plant et al. 2005）。高山造山带的值主要为 9.7-9.9，但也有离散的低 μ 区域。 μ 沿着中欧阿尔卑斯造山带和瓦里斯坎造山带之间的缝合线急剧减小。

在北欧，Svecofennia 的 μ 变化很大，具有低 μ 和高 μ 的离散区域。 μ 较低的梯度标志着西部和西北边缘，分别为跨斯堪的纳维亚花岗斑岩带和加里东造山带。在 Svecofennia 内，Skellfteå、Kaitele 和 Bothnia 域的 μ 值低于 Ulmeå。 Bergslagen 和 Tavastia 域。这些地体的不同 μ 特征与 Svecofennia 组装中多种微内容物的参与一致（Lahtinen 等人，2005）。

与太古代和全球古元古代省一样，欧洲的古元古代和显生宙 VHMS 区和省也与低 μ 区相关。 Skellefte、挪威 Caledonide、Pontide 和 Troodos VHMS 省份位于 μ \< 9.6 的区域（大部分 \< 9.5：图 11）。即使是伊比利亚黄铁矿带的 μ 值也低于南部和西部地区。因此，VHMS 沉积物与幼年（低 μ）地壳域的关联，如太古宙中所指出的（Huston 等人，2014 年），在欧洲显生宙域中也可见到。

μ 梯度与构造边界的关系以及 μ 特征与构造域的关系表明，欧洲（和其他地方）的铅同位素演化反映了并可用于绘制构造域图。此外，对这些域中铅的演化进行建模可以提供对产生这些域的过程的深入了解（Blichert-Toft et al. 2016）。数据表明，可以使用铅同位素特征和/或梯度来定义成矿省（参见 Hollis 等人，2019）。

#heading(level: 4, outlined: true, bookmarked: true)[5.3.3 澳大利亚东部塔斯曼元素铅同位素测绘]

休斯顿等人。 (2016, 2017) 使用从矿床和矿点的富铅样品的铅同位素分析中得出的一系列参数绘制了澳大利亚东部的显生宙塔斯曼元素图。这项研究是在 Carr 等人对同一领域进行的早期研究之后进行的。 (1995) 提出了所使用的大部分数据以及解释同位素变异性的演化模型。图 12a 显示 μ 的变化反映了省份边界以及矿产省份。例如，沿着东部拉克兰和中部拉克兰之间的大部分边界出现强烈的μ梯度。高μ中央拉克兰拥有沃加锡省的锡矿床，而东拉克兰中部的低μ区域与麦格理斑岩铜金省非常接近。休斯顿等人。 (2017) 讨论了塔斯曼元素 μ 图中存在的其他模式，以及该图与使用花岗岩中的钕同位素数据构建的 T#sub[2DM]; 图的广泛相似性（图 12c）。

#fig("12", [显示塔斯曼单元及其周围地区 μ (#super[238];U/#super[204];Pb) (a)、Δt (b) 和 T#sub[2DM]; (c) 变化的图表。 (a) 和 (b) 部分是使用 Cumming 和 Richards (1975) 先导进化模型确定的。], "ch06_fig12.jpg", width: 15.40cm)

Carr 等人无法完全解释塔斯曼元素中铅同位素的变化。 (1995) 演化模型，该模型是为拉克兰造山带开发的，它模拟了同位素数据的扩散，这是随着时间演化的两个铅源（拉克兰地壳和拉克兰地幔）相互作用的结果。图13a比较了来自塔斯曼元素南部的寒武纪（520-490 Ma）矿床和志留纪（435-420 Ma）矿床的同位素特征以及Carr等人提出的两个铅源的演化。 （1995）。对于该模型旨在解释的志留纪矿床，它效果很好，独立确定的矿化年龄与模型年龄相似。当扩展到拉克兰造山带之外时，该模型就会崩溃：拉克兰地壳曲线模拟了拉坎造山带井以西的寒武纪沉积物（Kamantoo、Eclipse 和 Cymbric Vale）的年龄，但塔斯马尼亚西部雷德山火山（Rosebery、Que River、Hellyer、Mount Lyell 和 Henty）的寒武纪沉积物的模型年龄太年轻了约 200 迈尔。使用 Lachlan 地幔模型（图 13a），塔斯曼元素（亚拉拉山和 Ponto）西缘的一些寒武纪沉积物的年龄超过 200 迈尔。

#fig("13", [塔斯曼元素选定矿床的铅同位素数据与铅同位素演化曲线的比较：寒武纪火山成因块状硫化物和志留纪斑岩相关矿床与 Carr 等人的 Lachlan 地壳和 Lachlan 地幔曲线。 （1995）； b 寒武纪火山成因块状硫化物及相关矿床具有四组分同位素演化模型，该模型由两组分原太平洋系统（Carr等人（1995）的Lachlan地幔曲线和同时代地幔曲线）和两组分原澳大利亚系统（Carr等人（1995）的Lachlan地壳曲线和同时代地幔曲线）组成。对于原始太平洋系统和原始澳大利亚系统，第二条曲线是通过改变与原始 Carr 等人相关的 μ 来计算的。 （1995）曲线。虚线是拉克兰地壳曲线和拉克兰地幔曲线之间的混合线], "ch06_fig13.jpg", width: 12.05cm)

这些差异可以通过扩展 Carr 等人的研究来解决。 (1995) 模型使得拉克兰地壳和拉克兰地幔源被认为是两个铅同位素系统的一部分。如果拉克伦地幔曲线的 μ 值增加到 10.2，所得的演化曲线产生的模型年龄与塔斯马尼亚西部沉积物的年龄非常匹配。类似地，如果拉克伦地壳曲线的μ减小到13.0，所得的演化曲线产生的年龄与西塔斯曼元素沉积物的年龄相匹配（图13b）。基于这些关系，休斯顿等人。 （2016，2017）表明，塔斯曼元素的形成涉及两个同位素系统的相互作用，其中包括地壳和地幔成分：一个以在很大程度上向西倾斜的俯冲过程中被消耗的原太平洋板块为特征，第二个以覆盖板块中预先存在的原澳大利亚地壳为特征。塔斯曼元素中铅同位素的绝大多数变异性可以通过这四个来源之间的混合来有效解释（图13b）。从地质角度看，西塔斯马尼亚地体是塞尔温地块（或 Vandieland）的一部分，该地块被认为是澳大利亚增生的外来地块（Cayley 2011），与两个独立同位素系统的模型一致。

图 12b 说明了参数 Δt 的变化，即矿化年龄和模型年龄之间的差异。由于用于计算 Δt 的 Cumming 和 Richards (1975) 模型具有与 Carr 等人的 Lachlan 地壳曲线相似的演化过程。 （1995）。塔斯曼元素西部大陆部分的负值至接近零的值表明原始澳大利亚的影响占主导地位，而强正的 Δt 值（特别是在塔斯马尼亚西部和新英格兰造山带）表明强烈的原始太平洋影响。休斯顿等人。 (2017) 解释了麦格理铜金省的低μ、正 Δt 特征，以反映俯冲太平洋板块挥发物的影响。由于两个同位素系统都具有低 μ 和高 μ 成分，因此 Δt 的模式与 μ 的变化无关：一些低 μ 区域具有正的原太平洋 Δt 特征，而其他区域则具有接近零到负的原澳大利亚 Δt 特征。

#heading(level: 4, outlined: true, bookmarked: true)[5.3.4 铅同位素测绘的潜在问题——年轻玩家的一些陷阱]

本次审查的一个重要观察结果是用于绘制铅同位素变化图或模型的各种参数。其中许多参数（例如 ΔJ 和 Δ#super[207];Pb/#super[204];Pb）都是本地定义的，尽管它们在定义它们的本地区域中工作，但并不具有普遍适用性。此外，在许多情况下，同位素图谱使用源自局部先导演化模型的参数，而不是更通用的模型，例如 Stacey 和 Kramers (1975) 或 Cumming 和 Richards (1975)。使用本地模型使得地图之间的直接比较变得困难。然而，应该强调的是，尽管不同进化模型得出的参数绝对值不同，但观察到的模式应该是相似的。

与其他地球化学数据一样，铅同位素数据的轮廓受数据密度的强烈影响。在低数据密度或无数据的区域中，常用的轮廓包可能会产生伪影，因此应严格考虑低数据密度区域中的图案以及没有数据屏蔽的区域。

#heading(level: 2, outlined: true, bookmarked: true)[6 铅同位素数据在勘查中的应用]

虽然铅同位素数据没有被广泛认为是直接工具，但它可以而且已经用于矿产勘查，从省份到矿床规模。在全省范围内，铅同位素可用于评估特定地区不同类型矿化的肥力。在矿区范围内，铅同位素数据有许多用途，包括评估潜在矿床类型和潜在规模以及定义矿石矢量。

#heading(level: 3, outlined: true, bookmarked: true)[6.1 推断成矿肥力]

如上所述，在全省范围内，铅（以及类似的 Nd）同位素可以指示某些矿床类型的肥力。这一点在 VHMS 矿床中得到了最好的体现，其中最肥沃的省份出现在同位素幼年地体中。相比之下，KANS 矿床更肥沃的省份同位素演化程度更高。尽管这首先是在太古代省份中记录的，但新出现的数据表明，肥沃的 VHMS 省份与幼年地体的关系也适用于较年轻的省份（见上文）。

从大规模来看，霍利斯等人。 （2019）和休斯顿等人。 (2020) 记录了爱尔兰中部、北澳大利亚锌带和北美北科迪勒拉主要爱尔兰式和页岩块状硫化物矿床的关联，梯度分别为 μ（以及 κ 和 ω）。这些梯度被解释为标记克拉通边缘，并且在地球物理数据集中也可见（Huston 等人，2020）。

#heading(level: 3, outlined: true, bookmarked: true)[6.2 存款类型和规模]

自从 Cannon 等人的开创性工作以来。 (1961)，许多工作者提出，铅同位素特征可以表明勘查早期阶段矿床/矿点的类型和潜在的规模。许多矿产省的特点是存在不同类型的矿床，确定矿床类型对于开发和应用勘查模型非常重要，尽管有限的地质数据可能会造成困难。由于铅同位素数据反映了铅的来源和矿化年龄，因此它们可以提供矿化起源的早期指示。下面我们给出了在勘查早期阶段使用铅同位素数据对矿产和铁帽进行分类的示例。然后我们讨论铅同位素特征可以指示尺寸潜力的建议。

#heading(level: 4, outlined: true, bookmarked: true)[6.2.1 矿床类型指纹识别，塔斯马尼亚西部案例研究]

Gulson 等人描述了勘查计划期间铅同位素指纹识别的一个示例。 （1987）在澳大利亚塔斯马尼亚州西部。西塔斯马尼亚是澳大利亚矿化最丰富的省份之一，拥有多种矿床类型，包括寒武纪 VHMS 及相关矿床、奥陶纪爱尔兰式或 MVT 矿床以及泥盆纪花岗岩相关锡矿床。古尔森等人。 (1987) 表明这些组的主要矿床具有不同的铅同位素特征（图 14）。然后使用这些特征对一系列样本介质（蒸汽沉积物、土壤、戈桑/暴露、钻屑和钻芯）中的矿物出现进行分类和排序。另一个使用铅同位素数据确定矿床来源的例子是美国爱达荷州和蒙大拿州的科达伦地区，那里的铅同位素数据将中元古代科迪勒拉型矿脉矿床与第三纪侵入岩相关的矿脉矿床区分开来（Zartman 和 Stacey 1971）。

#fig("14", [#super[206];Pb/#super[204];Pb 与 #super[207];Pb/#super[204];Pb 图比较了埃利奥特湾地区的矿产远景区与澳大利亚塔斯马尼亚州西部的主要矿床（由 Gulson 等人 1987 年编制）。对于这项以寒武纪 VHMS 矿床为目标的研究，与主要寒武系矿床重叠的远景优先于与主要泥盆系矿床重叠的远景], "ch06_fig14.jpg", width: 15.40cm)

#heading(level: 4, outlined: true, bookmarked: true)[6.2.2 铁帽成因判别]

早期勘查的一项重要任务是确定地表铁矿石的来源——它们是真实的（即与矿化有关）还是虚假的铁矿石？根据层状（VHMS 和页岩）Zn-Pb 矿床的数据，Gulson 和 Mizon（1979）发现真正的铁帽通常具有非常一致的铅同位素特征，其绘制接近于局部确定的生长曲线，并给出与预期年龄一致的模型年龄。相比之下，假戈桑的特点是比率可变，产生的模型年龄明显比预期年龄年轻。与上述矿床指纹识别一样，铅同位素数据有可能对地表铁栅进行早期排序，从而节省时间和金钱。

#heading(level: 4, outlined: true, bookmarked: true)[6.2.3 潜在矿床规模推断]

铅同位素数据在勘查中最早建议的用途之一是推断该数据可用于指示矿床规模（例如 Cannon 等人，1961 年）。早期研究者（Cannon et al., 1961; Stacey et al., 1967; Stacey and Nkomo 1968; Zartman and Stacey 1971; Doe 1978; Stacey and Hedlund 1983）发现，在以侵入体为中心的热液系统中，靠近致因侵入体的较大沉积物往往比周边地区具有更少的放射性和更均匀的同位素特征。存款。在这些系统中心形成的较大矿床可能主要是与侵入物相关的同质、放射源性较低的铅，而较小的外围矿床则包含来自围岩的放射源性铅的较大成分。

用于推断矿床规模的另一个特征是同位素数据的均匀性：大型矿床比小型矿床或矿点具有更均匀的铅同位素比率。这种关系已被认为适用于一系列矿床类型，包括造山金矿床（Browning 等人，1987 年）、MVT（Foley 等人，1981 年）和页岩块状硫化物矿床（Carr 等人，2001 年；Large 等人，2005 年）矿床。大型矿床的同位素特征可能是大型热液系统使铅同位素特征均一化的结果，而小型矿床的异质同位素特征可能表明利用不同金属来源的较小热液系统占主导地位。

在对铅同位素数据作为矿床规模指示的效用进行严格评估时，Gulson（1986）引用了几个以统一铅同位素数据为特征的小型矿床的例子。此外，在 Zeehan 地区（澳大利亚塔斯马尼亚），位于系统核心的最大矿床的特点是放射性同位素特征更强（Huston 等人，2017 年）。因此，矿床规模和铅同位素特征之间的关系似乎并不一致，并且在绿地省份的勘查效用有限，尽管它们可能在铅同位素特征已得到更好确定的棕地省份中有用。

#heading(level: 3, outlined: true, bookmarked: true)[6.3 找矿标志]

除了区分矿床类型之外，铅同位素比率也被用作来自一系列样品介质的矿石的矢量。例如，在加拿大马尼托巴省的雪湖区，贝尔和富兰克林（Bell 和 Franklin，1993）发现，来自蒂尔样品细粒部分的放射性最低的铅同位素比率位于奇塞尔湖沉积物的冰下，这表明来自蒂尔的铅同位素数据可以用作冰川地体中的载体。此外，铅同位素比可以为矿化省份地下水和地表水中的矿石提供矢量，如下所述。必须强调的是，使用铅同位素作为找矿标志和矿床类型鉴别器的使用具有很强的地方性：特征根据矿产省份和矿床类型而不同，因此使用时需要进行本地定向研究。

#heading(level: 4, outlined: true, bookmarked: true)[6.3.1 加拿大新不伦瑞克省雷斯蒂古什矿床地表水和地下水中的铅同位素]

莱伯恩等人。 (2009) 进行了一项综合研究，记录了新不伦瑞克省巴瑟斯特区奥陶纪 Restigouche VHMS 矿床矿石样品中铅同位素组成的变化。他们发现该矿床的矿石同位素组成与该地区其他 VHMS 矿床的同位素组成相似，但与该矿床的火山和沉积母岩不同，后者的放射性显着更强（图 15）。他们还发现，在矿床附近采样的地表水和地下水具有矿石特征，但由于火山岩和沉积岩的风化，远端地下水具有更多的放射性铅同位素成分（图15）。同样，在新南威尔士州布罗肯希尔地区，de Caritat 等人。 (2005)发现矿床附近的地下水铅同位素成分反映了矿床的成分；此外，地下水数据还可用于确定矿化类型。

#fig("15", [#super[206];Pb/#super[204];Pb 与铅浓度 (ppm) 的关系图，比较加拿大新不伦瑞克 Restigouche 矿床及其周围地表水和地下水的同位素组成（根据 Leybourne 等人 2009 年修改）], "ch06_fig15.jpg", width: 15.40cm)

#heading(level: 3, outlined: true, bookmarked: true)[6.4 小结与初学者的潜在误区]

如上所述，铅同位素在勘查中具有广泛的潜在用途，包括确定矿产区的肥力、识别控制主要矿床的地壳边界、指纹矿床（和戈桑）类型以及作为矿石的直接载体。另一个建议的用途是预测潜在的矿床规模。尽管确定矿床规模的标准尚未达到其早期潜力（例如 Gulson 1986），但异质铅同位素特征确实表明许多（但不是全部）矿床类型（即页岩蕴藏的块状硫化物、VHMS 和造山金矿床，但不是 MVT 矿床）的小型矿床。

在该地区勘查中铅同位素的使用在勘查规模上很大程度上是经验性的，并且是针对具体地点或地区的。尽管在地区和远景规模的数据集中可能会出现特定的模式，但在进行主要数据收集之前进行定向研究以验证铅同位素的效用非常重要。与铅同位素的其他用途一样，如果可能的话，在勘查中直接使用铅同位素时最好确定初始比率。

#heading(level: 2, outlined: true, bookmarked: true)[7 结论和未来发展]

与许多其他科学领域一样，铅同位素领域在过去二十年中发生了巨大变化。使用MC-ICP-MS和MC-LA-ICP-MS等新分析技术，分析成本下降，精度提高，分析材料类型多样化。这些发展，加上大型数据集的可用性不断增加以及数据表示和分析的新方法（例如 GIS），使得铅和其他放射性同位素在成矿和勘查中的使用取得了重大进展。特别是区域铅同位素演化模型的发展提高了模型年龄、微尺度分析技术的准确性，铅同位素数据与其他放射成因和稳定同位素系统的结合可以更好地约束矿石和相关金属的来源，大数据集和GIS的结合可以构建显示铅同位素比值变化的地图以及具有成矿和构造意义的μ和Δt等衍生参数。

在勘查中，铅同位素有多种用途。区域铅同位素（和 Nd 同位素）测绘可以识别某些类型矿床具有较高潜力的区域。例如，在太古代和元古代地体中，VHMS 沉积物往往在新生地壳中更为丰富，可以使用铅（和钕）同位素来绘制地图。此外，铅同位素特征可以区分不同类型的矿化，例如塔斯马尼亚西部的 VHMS 与花岗岩相关的锡，或者肥沃的戈桑与贫瘠的戈桑。有人认为同位素均质矿床比同位素异质矿床更大。最后，铅同位素可以用作经验载体，在营地进行矿石开采以达到沉积规模，使用一系列介质，从少量的方铅矿到地下水和耕地。

分析技术和 GIS 的最新发展开辟了铅同位素在成矿、矿石和构造研究中的一系列应用。特别是，流体包裹体的高精度激光烧蚀铅同位素分析（Pettke et al. 2010）提供了直接对矿石流体取样的机会，并且，如果流体包裹体受到良好约束，则可以直接了解铅在流体流动和矿石沉积过程中的行为。对矿石矿物进行微尺度采样的机会与氧、硫和硼等其他同位素系统微分析能力的发展所带来的机会类似（Sharp 1990；Eldridge 等人 1987；Foster 等人 2018；Troll 等人 2019）。例如，Gigon 等人。 (2020) 通过 SIMS 分析记录了澳大利亚北领地 HYC（麦克阿瑟河）矿床方铅矿中铅同位素的明显微尺度变化。他们将这些变化解释为两种铅来源之间的混合，但“批量”高精度双尖峰方铅矿分析并未显示出相同的趋势（例如 Carr 等人，2001 年）；造成这种结果二分法的原因尚未得到解决。随着一系列介质中铅同位素的空间分辨微分析变得更加广泛，新的见解将会出现。

然而，进步的机会远远超出了微分析研究的范围。在区域背景下，钍源铅的同位素测绘以及U-Th-Pb同位素系统与其他放射性同位素系统（例如Sm-Nd和Re-Os）的组合有可能为了解地壳和地幔不同部分在成矿和构造中的作用提供新的见解。例如，铀成因和铀成因铅的组合可能限制下地壳到中地壳在成矿作用中的作用。从大陆到流体包裹体尺度的放射性同位素研究为了解矿区到矿点对矿石形成的控制提供了潜力，这些数据将有助于开发遗传和勘查模型，用于区域选择和矢量定位。

#heading(level: 2, outlined: true, bookmarked: true)[参考文献]
#block(width: 100%, above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt)
  #bibitem(1, [Albarède F, Telouk P, Blichert-Toft J, Boyet M, Agranier A, Nelson B (2004) Precise and accurate isotopic measurements using multiple-collector ICPMS. Geochim Cosmochim Acta 68:2725–2744])
  #bibitem(2, [Armstrong RL, Taubeneck WH, Hales PO (1977) Rb–Sr and K-Ar geochronometry of Mesozoic granitic rocks and their Sr isotopic composition, Oregon, Washington, and Idaho. Geol Soc Am Bull 88:397–411])
  #bibitem(3, [Baker J, Peate D, Waight T, Meyzen C (2004) Pb isotopic analysis of standards and samples using a 207 Pb- 204 Pb double spike and thallium to correct for mass bias with a double-focusing MC-ICP-MS. Chem Geol 211:275–303])
  #bibitem(4, [Barrie CT, Cousens BL, Hannington MD, Bleeker W, Gibson HL (1999) Lead and neodymium isotope systematics of the Kidd Creek mine stratigraphic sequence and ore, Abitibi Subprovince, Canada. Econ Geol Mon 10:497–510])
  #bibitem(5, [Bell K, Franklin JM (1993) Application of lead isotopes to mineral exploration in glaciated terrains. Geology 21:1143–1146])
  #bibitem(6, [Belshaw NS, Freedman PA, O’Nions RK, Frank M, Guo Y (1998) A new variable dispersion double-focussing plasma mass spectrometer with performance illustrated for Pb isotopes. Int J Mass Spectrom 181:51–58])
  #bibitem(7, [Bennett VC, DePaolo DJ (1987) Proterozoic crustal history of the western United States as determined by neodymium isotopic mapping. Geol Soc Am Bull 99:674–685])
  #bibitem(8, [Blichert-Toft J, Delile H, Lee C-T, Stos-Gale Z, Billström K, Anderson T, Hannu H, Albarède F (2016) Large-scale tectonic cycles in Europe revealed by distinct Pb isotope provinces. Geochem Geophy Geosyst 17:3854–3864])
  #bibitem(9, [Brevart O, Dupré B, Allegre CJ (1982) Metallogenic provinces and the remobilization process studied by lead isotopes; lead-zinc ore deposits from the southern Massif Central, France. Econ Geol 77:564–575])
  #bibitem(10, [Browning P, Groves DI, Blockley JG, Rosman KJR (1987) Lead isotope constraints on the age and source of gold mineralization in the Archean Yilgarn Block, Western Australia. Econ Geol 82:971–986])
  #bibitem(11, [Burchfiel BC, Davis GA (1981) Triassic and Jurassic tectonic evolution of the Klamath Mountains-Sierra Nevada geologic terrane. In: Ernst WG (ed) The geotectonic development of California (Rubey Volume 1). Prentice-Hall, Englewood Cliffs, pp 50–70])
  #bibitem(12, [Cameron AE, Smith DH, Walker RL (1969) Mass spectrometry of nanogram-size samples of lead. Anal Chem 41:525–526])
  #bibitem(13, [Cannon RS Jr, Pierce AP, Antweiler JC, Buck KL (1961) The data of lead isotope geology related to problems of ore genesis. Econ Geol 56:1–38])
  #bibitem(14, [Carr GR, Dean JA, Suppel DW, Heithersay PS (1995) Precise lead isotope fingerprinting of hydrothermal activity associated with Ordovician to Carboniferous metallogenic events in the Lachlan fold belt of New South Wales. Econ Geol 90:1467–1505])
  #bibitem(15, [Carr GR, Denton GJ, Korsch MJ, Parr J, Andrew AS, Whitford D, Wyborn LAI, Sun S-S (2001) User friendly isotope technologies in mineral exploration: northern Australia Proterozoic basins. Australian Mineral Industry Research Association Final Report P480])
  #bibitem(16, [Cayley RA (2011) Exotic crustal block accretion to the eastern Gondwanaland margin in the Late Cambrian—Tasmania, the Selwyn Block, and implications for the Cambrian-Silurian evolution of the Ross, Delamerian, and Lachlan orogens. Gondwana Res 19:628–649])
  #bibitem(17, [Champion DC (2013) Neodymium depleted mantle model age map of Australia: explanatory notes and user guide. Geosci Austr Rec 2013/44])
  #bibitem(18, [Champion DC, Cassidy KF (2008) Using geochemistry and isotopic signatures of granites to aid mineral systems studies: an example from the Yilgarn Craton. Geoscience Australia Record 09:7–16])
  #bibitem(19, [Champion DC, Huston DL (2016) Radiogenic isotopes, ore deposits and metallogenic terranes: novel approaches based on regional isotopic maps and the mineral systems concept. Ore Geol Rev 76:229–256])
  #bibitem(20, [Champion DC, Huston DL (2023) Applications of Nd isotopes to ore deposits and metallogenic terranes; using regional isotopic maps and the mineral systems concept. In: Huston DL, Gutzmer J (eds), Isotopes in economic geology, metallogensis and exploration, Springer, Berlin, this volume])
  #bibitem(21, [Chelle-Michou C, Schaltegger U (2023) U-Pb dating of mineral deposits: from age constrains to ore-forming processes. In: Huston DL, Gutzmer J (eds), Isotopes in economic geology, metallogensis and exploration, Springer, Berlin, this volume])
  #bibitem(22, [Chiaradia M (2023) Radiometric dating applied to ore deposits: theory and methods. In: Huston DL, Gutzmer J (eds), Isotopes in economic geology, metallogensis and exploration, Springer, Berlin, this volume])
  #bibitem(23, [Chiaradia M, Fontboté L (2003) Separate lead isotope analyses of leachate and residue rock fractions: implications for metal source tracing in ore deposit studies. Mineral Deposita 38:185–195])
  #bibitem(24, [Chiaradia M, Konopelko D, Seltmann R, Cliff RA (2006) Lead isotope variations across terrane boundaries of the Tien Shan and Chinese Altay. Mineral Deposita 41:411–428])
  #bibitem(25, [Cumming GL, Richards JR (1975) Ore lead isotope ratios in a continuously changing Earth. Earth Planet Sci Lett 28:155–171])
  #bibitem(26, [de Caritat P, Kirste D, Carr G, McCulloch M (2005) Groundwater in the Broken Hill region, Australia: recognising interaction with bedrock and mineralisation using S, Sr and Pb isotopes. Appl Geochem 20:767–787])
  #bibitem(27, [Deloule E, Gariepy C, Dupre B (1989) Metallogenesis of the Abitibi greenstone belt of Canada: a contribution from the analyses of trace lead in sulfide minerals. Can J Earth Sci 26:2429–2540])
  #bibitem(28, [Dodson MH (1963) A theoretical study of the use of internal standards for precise isotopic analysis by the surface ionization technique: part I. General first-order algebraic solutions. J Sci Instrum 40:289–295])
  #bibitem(29, [Doe BR, Stacey JS (1974) The application of lead isotopes to the problems of ore genesis and ore prospect evaluation: a review. Econ Geol 69:757–776])
  #bibitem(30, [Doe BR (1978) The applicaton of lead isotopes to mineral prospect evaluation of Cretaceous-Tertiary magmatothermal ore deposits in the western United States. In: Watterson JR, Theobald PK (eds) Proceedings of the 7th International Geochemical Exploration Symposium, Golden, Colorado. pp 227–232])
  #bibitem(31, [Doe BR, Zartman RE (1979) Plumbotectonics, the Phanerozoic. In: Barnes HL (ed) Geochemistry of hydrothermal ore deposits, 2nd edn. Wiley, New York, pp 22–70])
  #bibitem(32, [Duebendorfer EM, Chamberlain KR, Fry B (2006) Mojave-Yavapai boundary zone, southwestern United States: a rifting model for the formation of an isotopically mixed crustal boundary zone. Geology 34:681–684])
  #bibitem(33, [Eldridge CS, Compston W, Williams IS, Walshe JL, Both RA (1987) In situ microanalysis for 32 S 34 S ratios using the ion microprobe SHRIMP. Intl J Mass Spectr Ion Proc 76:65–83])
  #bibitem(34, [Faure M, Farriere J (2022) Reconstructing the Variscan terranes in the Alpine basement: facts and arguments for an Alpidic orocline. Geosciences 12:65. https:\/\/doi.org/10.3390/geosciences12020065])
  #bibitem(35, [Fehn U, Doe BR, Delevaux MH (1983) The distribution of lead isotopes and the origin of Kuroko ore deposits in the Hokuroku district, Japan. Econ Geol Mon 5:488–506])
  #bibitem(36, [Foley NK, Sinha AK, Craig JR (1981) Isotopic composition of lead in the Austinville-Ivanhoe Pb–Zn district, Virginia. Econ Geol 76:2012–2017])
  #bibitem(37, [Foster GL, Marschall HR, Palmer MR (2018) Boron isotope analysis of geological materials. Adv Isot Geochem 7:13–31])
  #bibitem(38, [Galer SJG, Abouchami W (1998) Practical application of lead triple spiking for correction of instrumental mass discrimination. Mineral Mag 62A:491–492])
  #bibitem(39, [Gigon J, Deloule E, Mercadier J, Huston DL, Richard A, Annesley AR, Wygralak AS, Skirrow RG, Mernagh TP, Masterman K (2020) Tracing metal sources for the giant McArthur River Zn–Pb deposit (Australia) using lead isotopes. Geology 48:478–482])
  #bibitem(40, [Glen RA (2013) Refining accretionary orogen models for the Tasmanides of eastern Australia. Aust J Earth Sci 60:315–370])
  #bibitem(41, [Gulson BL (1986) Lead isotopes in mineral exploration. Dev Econ Geol 23, 245])
  #bibitem(42, [Gulson BL, Mizon KJ (1979) Lead isotopes as a tool for gossan assessment in base metal exploration. J Geochem Explor 11:299–320])
  #bibitem(43, [Gulson BL, Large RR, Porritt PM (1987) Base metal exploration of the Mount Read Volcanics, western Tasmania; Pt. III, application of lead isotopes at Elliott Bay. Econ Geol 82:308–327])
  #bibitem(44, [Hirata T (1996) Lead isotopic analyses of NIST standard reference materials using multiple collector inductively coupled plasma mass spectrometry coupled with a modified external correction method for mass discrimination effect. Analyst 121:1407–1411])
  #bibitem(45, [Hollis SP, Doran AL, Menuge JF, Daly JS, Güven J, Piercey SJ, Cooper M, Turney O, Unitt R (2019) Mapping Pb isotope variations across Ireland: from terrane delineation to deposit-scale fluid flow. In: Proceedings of the 15th SGA Biennial Meeting, 27–30 August 2019, Glasgow, Scotland, pp 1196–1199])
  #bibitem(46, [Holmes A (1946) An estimate of the age of the earth. Nature 157:680–684])
  #bibitem(47, [Houtermans FG (1946) Die Isotopen-Haufigkeiten im naturlichen Blei und dasAalter des Urans. Naturwissenschaften 33:185–187])
  #bibitem(48, [Houtermans FG (1953) Determination of the age of the earth from isotopic composition of meteoritic lead. Nuovo Cimento 10:1623–1633])
  #bibitem(49, [Huston DL, Champion DC, Cassidy KF (2005) Tectonic controls on the endowment of Archean cratons in VHMS deposits: evidence from Pb and Nd isotopes. Mineral deposit research: meeting the global challenge. Springer, Berlin Heidelberg, pp 15–18])
  #bibitem(50, [Huston DL, Champion DC, Cassidy KF (2014) Tectonic controls on the endowment of Neoarchean cratons in volcanic-hosted massive sulfide deposits: evidence from lead and neodymium isotopes. Econ Geol 109:11–26])
  #bibitem(51, [Huston DL, Champion DC, Mernagh TP, Downes PM, Jones P, Carr G, Forster D, David V (2016) Metallogenesis and geodynamics of the Lachlan Orogen: new (and old) insights from spatial and temporal variations in lead isotopes. Ore Geol Rev 76:257–267])
  #bibitem(52, [Huston DL, Champion DC, Morrison G, Maas R, Thorne JP, Carr G, Beams S, Bottrill R, Chang Z-S, Dhnaram C, Downes PM, Forster DB, Gemmell JB, Lisitsin V, McNeill A, Vicary M (2017) Spatial variations in lead isotopes, Tasman Element, eastern Australia. Geoscience Australia Record 2017/09])
  #bibitem(53, [Huston DL, Champion DC, Czarnota K, Hutchens M, Hoggard M, Ware B, Richards F, Tessalina S, Gibson GM, Carr G (2020) Lithospheric-scale controls on zinc-leas-silver deposits of the North Australian Zinc Belt: evidence from isotopic and geophysical data. Exploring for the Future: extended abstracts, Geoscience Australia, Canberra, https:\/\/doi.org/10.11636/135130])
  #bibitem(54, [Jaffey AH, Flynn KF, Glendinin LE, Bentley WC, Essling AM (1971) Precision measurement of half-lives and specific activities of 235 U and 238 U. Phys Rev C 4:1889])
  #bibitem(55, [John SG, Rouxel OJ, Craddock PR, Engwall AM, Boyle EA (2008) Zinc stable isotopes in seafloor hydrothermal vent fluids and chimneys. Earth Planet Sci Lett 269:17–28])
  #bibitem(56, [Kistler RW, Peterman ZE (1978) Reconstruction of crustal blocks of California on the basis of initial strontium isotopic composition of Mesozoic granitic rocks. US Geol Surv Prof Paper 1071, 17])
  #bibitem(57, [Kramers JD, Tolstikhin IN (1997) Two terrestrial lead isotope paradoxes, forward transport modelling, core formation and the history of the continental crust. Chem Geol 139:75–110])
  #bibitem(58, [Lahtinen R, Korja A, Nironen M (2005) Paleoproterozoic tectonic evolution. In: Lehtinen M, Nurmi PA, Rämö OT (eds) Precambrian geology of Finland—key to the evoluton of the Fennoscandian Shield. Elsevier BV, Amsterdam, pp 481–532])
  #bibitem(59, [Large RR, Bull SW, McGoldrick PJ, Walters W, Derrick GM, Carr GR (2005) Stratiform and strata-bound Zn–Pb–Ag deposits in Proterozoic sedimentary basins, northern Australia. Econ Geol 100th Anniv 931–963])
  #bibitem(60, [Leach DL, Sangster DF, Kelley KD, Large RR, Garven G, Allen CR, Gutzmer J, Walters S (2005) Sediment-hosted Pb–Zn deposits: a global perspective. Econ Geol 100 Anniv 561–607])
  #bibitem(61, [LeRoux LJ, Glendenin LL (1963) Half-life of thorium-232. In: Proceedings of national conference on nuclear energy, Pretoria, South Africa, p 83])
  #bibitem(62, [Leybourne MI, Cousens BL, Goodfellow WD (2009) Lead isotopes in ground and surface waters: fingerprinting heavy metal sources in mineral exploration. Geochem Explor Env Anal 9:115–123])
  #bibitem(63, [Li W, Jackson SE, Pearson NJ, Graham S (2010) Copper isotopic zonation in the Northparkes porphyry Cu–Au deposit, SE Australia. Geochim Cosmochim Acta 74:4078–4096])
  #bibitem(64, [Li N, Chen YJ, Fletcher IR, Zeng QT (2011) Triassic mineralization with Cretaceous overprint in the Dahu Au–Mo deposit, Xiaoqinling gold province: constraints from SHRIMP monazite U–Th–Pb geochronology. Gondwana Res 20:543–552])
  #bibitem(65, [Lobato LM, Figueiredo e Silva RC, Angerer T, Mendes, M, Hagemann S, Halversn GP (2023) Fe isotopes applied to BIF-hosted iron ore deposits. In: Huston DL, Gutzmer J (eds), Isotopes in economic geology, metallogensis and exploration, Springer, Berlin, this volume])
  #bibitem(66, [Maltese A, Mezger K (2020) The Pb isotope evolution of Bulk Silicate Earth: constraints from its accretion and early differentiation history. Geochim Cosmochim Acta 271:179–193])
  #bibitem(67, [Marcoux E (1998) Lead isotope systematics of the giant massive sulfide deposits in the Iberian Pyrite Belt. Mineral Deposita 33:45–58])
  #bibitem(68, [Mathur R, Zhao Y (2023) Copper isotopes used in mineral exploration. In: Huston DL, Gutzmer J (eds) Isotopes in economic geology, metallogensis and exploration, Springer, Berlin, this volume])
  #bibitem(69, [McDonough WF (2003) Compositional model for the earth’s core. Treatise Geochem 2:547–568])
  #bibitem(70, [McNaughton NJ, Groves DI, Witt WK (1993) The source of lead in Archaean lode gold deposits of the Menzies-Kalgoorlie-Kambalda region, Yilgarn Block, Western Australia. Mineral Deposita 28:495–502])
  #bibitem(71, [Munhá J, Relvas JMRS, Barriga FJAS, Conceição P, Jorge RCGS, Mathur R, Ruiz J, Tassinari CCG (2005) Osmium isotope systematics in the Iberian Pyrite Belt. Mineral deposit research: meeting the global challenge. Springer, Berlin, pp 663–666])
  #bibitem(72, [Ni ZY, Chen YJ, Li N, Zhang H (2012) Pb–Sr–Nd isotope constraints on the fluid source of the Dahu Au–Mo deposit in Qinling Orogen, central China, and implication for Triassic tectonic setting. Ore Geol Rev 46:60–67])
  #bibitem(73, [Nier AO (1938) Variations in the relative abundances of common lead from various sources. J Am Chem Soc 60:1571–1576])
  #bibitem(74, [Ohmoto H, Skinner BJ (eds) (1983) The Kuroko and related volcanogenic massive sulfide deposits. Econ Geol Mon 5])
  #bibitem(75, [Oliveira JT, Pereira Z, Carvalho P, Pacheco N, Korn D (2004) Stratigraphy of the tectonically imbricated lithological succession of the Neves Corvo mine area, Iberian Pyrite Belt, Portugal. Mineral Deposita 39:422–436])
  #bibitem(76, [Oversby VM (1975) Lead isotopic systematics and ages of Archaean acid intrusives in the Kalgoorlie-Norseman area. Western Australia: Geochim Cosmochim Acta 39:1107–1125])
  #bibitem(77, [Palme H, O’Neill HSC (2003) Cosmochemical estimates of mantle composition. Treatise Geochem 2:1–38])
  #bibitem(78, [Pettke T, Oberli F, Heinrich CA (2010) The magma and metal source of giant porphyry-type ore deposits, based on lead isotope microanalysis of individual fluid inclusions. Earth Planet Sci Lett 296:267–277])
  #bibitem(79, [Plant JA, Whittaker A, Demetriades A, De Vuvi B, Lexa J (2005) The geological and tectonic framework of Europe. In: Salminen R (ed) FOREGS geochemical atlas of Europe, Part I: backgraound information, methodology and maps. Geological Survey of Finland, Espoo])
  #bibitem(80, [Rehkämper M, Halliday AN (1998) Accuracy and long-term reproducibility of lead isotopic measurements by multiple- collector inductively coupled plasma mass spectrometry using an external method for correction of mass discrimination. Int J Mass Spectrom 181:123–133])
  #bibitem(81, [Relvas JMRS, Tassinari CCG, Munhá J, Barriga FJAS (2001) Multiple sources for ore-forming fluids in the Neves-Corvo VHMS deposit of the Iberian pyrite belt (Portugal): strontium, neodymium and lead isotope evidence. Mineral Deposita 36:416–427])
  #bibitem(82, [Richards JP (2009) Postsubduction porphyry Cu–Au and epithermal Au deposits: products of remelting of subduction-modified lithosphere. Geology 37:247–250])
  #bibitem(83, [Richards JP (2015) Tectonic, magmatic, and metallogenic evolution of the Tethyan orogen: from subduction to collision. Ore Geol Rev 70:323–345])
  #bibitem(84, [Robert F, Poulsen KH, Cassidy KF, Hodgson CJ (2005) Gold metallogeny of the Superior and Yilgarn Cratons. Econ Geol 100th Anniv 1001–1033])
  #bibitem(85, [Rudnick RL, Gao S (2003) Composition of the continental crust. Treatise Geochem 3:1–64])
  #bibitem(86, [Russell RD, Farquhar RM (1960) Lead isotopes in geology. Interscience, New York, p 243])
  #bibitem(87, [Sharp ZD (1990) A laser-based microanalytical method for the in situ determination of oxygen isotope ratios of silicates and oxides. Geochim Cosmochim Acta 54:1353–1357])
  #bibitem(88, [Sinha AK, Tilton GR (1973) Isotopic evolution of common lead. Geochim Cosmochim Acta 37:1823–1849])
  #bibitem(89, [Stacey JS, Hedlund DC (1983) Lead-isotopic compositions of diverse igneous rocks and ore deposits from southwestern New Mexico and their implications for early Proterozoic crustal evolution in the western United States. Geol Soc Am Bull 94:43–57])
  #bibitem(90, [Stacey JS, Kramers JD (1975) Approximation of terrestrial lead isotope evolution by a two stage model. Earth Planet Sci Lett 26:207–221])
  #bibitem(91, [Stacey JS, Moore WJ, Rubright RD (1967) Precision measurements of lead isotope ratios: preliminary analyses from the U.S. mine, Bingham Canyon. Utah. Earth Planet Sci Lett 2:489–499])
  #bibitem(92, [Stacey ZRE, Nkomo IT (1968) A lead isotope study of galenas and selected feldspars from mining districts in Utah. Econ Geol 63:796–814])
  #bibitem(93, [Ströbele F, Staude S, Pfaff K, Premo WR, Hildebrandt LH, Baumann A, Pernicka E, Markl G (2012) Pb isotope constraints on fluid flow and mineralization processes in SW Germany. N Jb Miner Abh 189:287–309])
  #bibitem(94, [Sun S-S, Carr GR, Page RW (1996) A continued effort to improve lead-isotope model ages. AGSO Res Newsl 24:19–20])
  #bibitem(95, [Tatsumoto M, Knight RJ, Allégre CJ (1973) Time differences in the formation of meteorites as determined from the ratios of lead-207 to lead-206. Science 180:1279])
  #bibitem(96, [Tessalina SG, Herrington RJ, Taylor RN, Sundblad K, Maslennikov VV, Orgeval JJ (2016) Lead isotopic systematics of massive sulphide deposits in the Urals: applications for geodynamic setting and metal sources. Ore Geol Rev 72:22–36])
  #bibitem(97, [Thirlwall MF (2000) Inter-laboratory and other errors in Pb isotope analyses investigated using a 207 Pb– 204 Pb double spike. Chem Geol 163:299–322])
  #bibitem(98, [Thorpe RI (1999) The Pb isotope linear array for volcanogenic massive sulfides deposits of the Abitibi and Wawa Subprovinces, Canadian Shield. Econ Geol Mon 10:555–576])
  #bibitem(99, [Thorpe R (2008) Release of lead isotope data in 4 databases: Canadian, western Superior, foreign, and whole rock and feldspar. Geol Survey Canada Open File 5664])
  #bibitem(100, [Thorpe RI, Hickman AH, Davis DW, Mortensen JK, Trendall AF (1992) Constraints to models for Archean lead evolution from precise zircon U–Pb geochronology for the Marble Bar Region, Pilbara Craton, Western Australia. In: Glover JE, Ho SE (eds) The Archaean; terrains, processes and metallogeny; proceedings volume for the Third International Archaean Symposium. Geology Department (Key Centre) & University Extension, The University of Western Australia Publication vol 22, pp 395–407])
  #bibitem(101, [Tilton GR (1983) Evolution of the depleted mantle: the lead perspective. Geochim Cosmochim Acta 47:1191–1197])
  #bibitem(102, [Todt W, Cliff RA, Hanser A, Hofmann AW (1993) Re-calibration of NBS lead standards using a 202 Pb + 205 Pb double spike. Terra Nova 5, 396, Terra Abstracts supplement 1])
  #bibitem(103, [Tosdal RM, Wooden JL, Bouse RM (1999) Pb isotopes, ore deposits and metallogenic terranes. Rev Econ Geol 12:1–28])
  #bibitem(104, [Troll V, Weis F, Jonsson E, Andersson U, Majidi S, Hogdahl K, Harris C, Millet M-A, Chinnasamy S, Kooijman E, Nilsson K (2019) Global Fe–O isotope correlation reveals magmatic origin of Kiruna-type apatite-iron-oxide ores. Nature Commun 10:1712. https:\/\/doi.org/10.1038/s41467-019-09244-4])
  #bibitem(105, [Tuttas D, Habfast K (1982) High precision lead isotope ratio measurements. Finnigan MAT Appl Rep 51])
  #bibitem(106, [Vaasjoki M, Gulson BL (1986) Carbonate-hosted base metal deposits; lead isotope data bearing on their genesis and exploration. Econ Geol 81:156–172])
  #bibitem(107, [Vitrac AM, Albarede F, Allègre CJ (1981) Lead isotopic composition of Hercynian granitic K-feldspars constrains continental genesis. Nature 291:460–464])
  #bibitem(108, [Wang Q, Schiǿtte L, Campbell IH (1998) Geochronology of supracrustal rocks from the Golden Grove area, Murchison Province, Yilgarn Craton, Western Australia. Aust J Earth Sci 45:571–577])
  #bibitem(109, [Waltenberg K (2023) Application of Lu–Hf isotopes to ore geology, metallogenesis and exploration. In: Huston DL, Gutzmer J (eds) Isotopes in economic geology, metallogensis and exploration, Springer, Berlin, this volume])
  #bibitem(110, [Webb AW, McDougall I (1968) The geochronology of the igneous rocks of eastern Queensland. J Geol Soc Aust 15:313–346])
  #bibitem(111, [Wedepohl KH, Hartmann G (1994) The composition of the primitive upper earth’s mantle. In: Meyer HOA, Leonardos OH (eds) Kimberlites, related rocks and mantle xenoliths. Companhia de Pesquisa de Recursos Minerais, Rio de Janeiro, pp 486–495])
  #bibitem(112, [Wilkinson JJ (2023) The potential of Zn isotopes in the science and exploration of ore deposits. In: Huston DL, Gutzmer J (eds) Isotopes in economic geology, metallogensis and exploration, Springer, Berlin, this volume])
  #bibitem(113, [Wooden JL, Aleinikoff JN (1987) Pb isotopic evidence for Early Proterozoic crustal evolution in the southwestern US. Geol Soc Am Abstr Programs 19(7):897])
  #bibitem(114, [Wooden JL, DeWitt E (1991) Pb isotopic evidence for the boundary between the early Proterozoic Mojave and central Arizona crustal provinces in western Arizona. Arizona Geol Soc Dig 19:27–50])
  #bibitem(115, [Wooden JL, Miller DM (1990) Chronologic and isotopic framework for Early Proterozoic crustal evolution in the eastern Mojave Desert region, SE California. J Geophys Res: Solid Earth 95(B12):20133–20146])
  #bibitem(116, [Woodhead JD (2002) A simple method for obtaining highly accurate Pb isotope data by MC-ICP-MS. J Anal at Spectrom 17:1381–1385])
  #bibitem(117, [Woodhead JD, Volker F, McCulloch MT (1995) Routine lead isotope determination using a lead-207-lead-204 double spike: a long-term assessment of analytical precision and accuracy. Analyst 120:35–39])
  #bibitem(118, [Zametzer A, Kirkland CL, Hartnady MIH, Barham M, Champion DC, Bodorkos S, Smithies RH, Johnson SP (2022) Applications of Pb isotopes in granite K-feldspar and Pb evolution in the Yilgarn Craton. Geochim Cosmochim Acta 320:279–303. https:\/\/doi.org/10.1016/j.gca.2021.11.029])
  #bibitem(119, [Zartman RE (1974) Lead isotope provinces in the Cordilleran of the western United States and their geological significance. Econ Geol 69:792–805])
  #bibitem(120, [Zartman RE, Doe BR (1981) Plumbotectonics—the model. Tectonophysics 75:135–162])
  #bibitem(121, [Zartman RE, Haines SM (1988) The plumbotectonic model for Pb isotopic systematics among major terrestrial reservoirs—a case for bi-directional transport. Geochim Cosmochim Acta 52:1327–1339])
  #bibitem(122, [Zartman RE, Stacey JS (1971) Lead isotopes and mineralization ages in Belt Supergroup rocks, northwestern Montana and northern Idaho. Econ Geol 66:849–860])
]
