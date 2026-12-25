#import "../template.typ": *

#h1([第 9 章　忆阻开关：从单个纳米粒子到复杂纳米粒子网络])

#align(center)[#text(size: 9.7pt, fill: luma(68))[Niko Carstens、Maik-Ivo Terasa、Pia Holtz、Sören Kaps、Thomas Strunskus、Abdou Hassanien、Rainer Adelung、Franz Faupel、Alexander Vahl]]

#block(width: 100%, above: 0.55em, below: 1.05em)[
  #set par(first-line-indent: (amount: 2em, all: true), leading: 0.76em, spacing: 0.65em)
  #set text(size: 9.55pt, fill: luma(42))
  #text(weight: "bold", fill: accent)[摘要]　神经形态工程框架中的新颖硬件概念旨在克服当前计算机技术的基本限制，并能够进行高效的海量数据处理。为了实现这一目标，研究能够在电子设备中实现忆阻开关的材料系统，以及帮助理解忆阻开关的基本机制和动力学的分析方法是不可避免的。在本章中，我们在不同尺度上讨论了基于银金属丝形成的忆阻开关，提供了关于金属丝稳定性和集体行为开始的见解。提出了一种非常规的 cAFM 方法，旨在将忆阻系统直接集成在悬臂的顶点，而不是通常的接触。这有助于出于基础研究的目的，在长时间尺度上对丝状忆阻开关动力学进行纳米级探测，这一点通过由 Ag/Si_3N_4/Au 组成的典型电化学金属化 (ECM) 系统得到了证明。此外，还讨论了 AgAu 和 AgPt 贵金属合金纳米粒子 (NP) 在忆阻器件中的应用，特别关注器件的可扩展性。对于最小尺寸，封装在 SiO_2 中的单个 AgPt-NP 通过稳定的扩散开关进行工作。最后，评估了基于 NP 的忆阻开关网络自组装制造的两个概念的集体开关动态：用 AgAu-NP 装饰的亚渗透 CNT 网络和处于渗透阈值的 Ag-NP 网络。混合CNT/AgAu-NPs网络表现出扩散和双极开关的混合形式，这对于定制保留时间非常有趣，而渗透Ag-NP网络的网络动力学受多个亚稳态之间的持续转变控制，这使得它们对于储层计算和其他神经形态计算方案很有趣。
  #v(0.18em)
  #set text(size: 9.1pt, fill: luma(58))
  #text(weight: "bold", fill: accent)[关键词]　忆阻器件 · 扩散型开关 · 自组装网络 · 纳米粒子 · 神经形态工程 · 动态网络
]

#blist(([纳米加工和纳米图案化],
  [纳米晶体学],
  [纳米材料],
  [纳米技术],
  [国家电子管理系统],
  [纳米孔],
  [神经形态计算中的忆阻器件],))

#h2([1　简介])

几十年来，通过极端的制造技术和材料工程，晶体管的小型化满足了对计算数据处理日益增长的需求，晶体管在现代计算机技术中发挥着基本构建单元的作用。随着物联网或自动驾驶等当前需要大量数据处理的发展，传统计算机技术在不久的将来可能无法满足对计算能力的需求\[1\]。原因之一与物理限制有关，因为单个晶体管的尺寸接近原子尺度，例如基本的集成密度限制或由于无意的隧道电流而丢失的信息\[2\]。另一个原因是现代计算机系统的冯·诺依曼架构预定义的信息处理和存储单元严格分离，因为两个单元之间的大量数据传输的持续时间演变成瓶颈。在可预见的未来，必须填补计算机技术的空白，才能保持处理不断增加的海量数据的能力。神经形态工程领域伴随着非常规计算方案，其目的是通过在新型硬件中实现生物计算原理来克服上述限制\[3, 4\]。忆阻器件在仿生硬件的实现中发挥着基础作用。它们是两端无源电路元件，其内部状态（由器件的电阻表示）对外部电压或电流刺激敏感\[5\]。此属性允许实现神经形态计算的关键功能，例如并行性、内存计算和可塑性 \[2\]。此外，忆阻器件的功能可以扩展到忆阻传感，这意味着忆阻和敏感特性的结合\[6\]。大量的工作致力于开发显示忆阻行为的材料系统以及对负责忆阻切换特性的纳米级过程的理解，这导致了多种忆阻材料系统表现出不同的忆阻切换动力学\[7\]。一个例子是模拟非易失性开关，它是神经形态电路中长期记忆的潜在电气特性，并使人工神经网络的硬件实现成为可能。扩散开关具有类似阈值的易失性动态，有利于短期记忆的实现和神经形态电路中非线性的结合，这都是大脑功能所固有的\[8, 9\]。

除了价态变化\[10\]和相变机制\[11\]之外，电化学金属化（ECM）对于设计具有忆阻特性的材料特别感兴趣。 ECM 依赖于氧化还原反应和活性金属物质（如银或铜）的离子传输，在施加外部电场时在纳米级开关间隙中 \[12\]。 ECM 器件中的开关动力学主要由活性金属物质组成的细丝的可重构形成和断裂决定。通过严格限制运行期间流经器件的电流或限制活性金属物质的量，可以将 ECM 器件的运行限制在扩散状态 \[13\]。理解和控制设备运行期间控制灯丝演化的复杂过程仍然是当前的挑战。特别是，开关动态中固有的随机性（就开关电压从周期到周期的变化而言）的研究还不够充分。随机性可能会阻碍某些应用程序（例如选择器设备）的开发，但也可以像真随机数生成器的设计一样被利用\[14, 15\]。

神经形态硬件开发中的一个关键问题是从单个忆阻单元升级到具有巨大复杂性的网络组件的挑战。规避大量接线程序的有前途的方法依赖于忆阻开关单元的自组装。报告表明，Au \[16, 17\] 或 Sn \[18\] 或 Ag 纳米线 \[19, 20\] 的纳米颗粒 (NP) 可以用作自组装网络的基本忆阻构建单元。这种网络能够通过具有短期记忆和时间相关性的复杂动态切换模式进行响应，这都是储层计算等概念的关键要求\[21\]。最大化开关单元自组装网络的复杂性并因此接近神经复杂性的可行策略是利用临界性，其中网络动态由复杂的相关模式控制，类似于在神经组织中观察到的模式\[22, 23\]。当系统内部的连接处于渗透转变状态时，忆阻开关单元网络可以在临界动态下运行\[24\]。材料系统设计的发展和忆阻单元网络中涌现属性的更深入表征可能是仿生计算策略的重大进步。

在本章中，我们讨论基于银的丝状开关的基础研究以及在根本不同的规模上实现器件的方法，范围从单个开关结到复杂的网络行为。首先，提出了一种非常规的导电原子力显微镜（cAFM）方法，可以深入了解单个银丝的长期开关动力学和固有随机性。此外，还讨论了银基双金属贵金属纳米粒子作为单个忆阻开关单元的应用。主要重点是当忆阻系统从单个开关单元扩大到开关单元的宏观组装时所产生的影响，即单个纳米粒子的特征保留到什么规模以及何时出现集体行为。因此，最后一节讨论了通过两种不同方法实现的宏观组装，其中银基贵金属纳米粒子被纳入复杂的网络中：第一种方法包括随机组装的碳纳米管网络，以银基纳米粒子作为局部开关单元，而第二种方法涉及处于渗流阈值的银纳米粒子的自组装网络。

#h2([2　通过非常规的 cAFM 方法深入了解单灯丝开关])

新型神经形态硬件的开发进展直接依赖于对引起忆阻作用的基本单元的理解。在基于 ECM 的器件以及自组装忆阻开关网络中，这个基本单元是单个金属丝，它定义了纳米间隙的导电（低电阻状态，LRS）或绝缘（高电阻状态，HRS）状态。在基于 ECM 的设备中，大多数情况下只有一根灯丝，它主导着整个设备的行为 \[25\]。考虑到有源灯丝的典型直径为 10 nm 量级，这意味着器件运行期间的所有忆阻作用都高度局部化在纳米尺度上，并且与制造过程中定义的器件几何尺寸无关 \[26\]。单丝开关动力学中固有随机特征的分析特别令人感兴趣，因为它们对可能的应用设置了基本限制。相反，在自组装忆阻开关网络中，丝状开关在空间上分布在整个网络中的大量纳米间隙上，并且网络响应是由不同丝状态之间复杂的相互作用产生的。在这样的网络中，为了了解单个元件在集体网络动态中的作用，对单丝开关的研究同样是不可避免的。

CAFM 发展成为探测纳米尺度电特性的重要工具，并通常用于对开关灯丝进行局部研究 \[27\]。然而，传统 cAFM 方法的一个突出缺点与悬臂的热漂移有关，因为它给悬臂相对于所研究的灯丝的位置带来了不确定性。热漂移的程度通常超过 10 nm h^−1，这超出了灯丝的典型尺寸。当测量单个灯丝的长期电响应时，这尤其成问题。为了解决这个问题，可以应用一种非常规的 cAFM 方法来探测单丝忆阻开关的长期响应 \[28\]。忆阻器件不是传统的接触，而是直接集成在导电悬臂的顶端。通过这种方式，可以使用 cAFM 仪器将功能化悬臂可靠地接触到充当惰性对电极的任何表面。这种方法如图 1 所示。

#figimg("1", [本研究中采用非常规的 cAFM 方法。忆阻系统不是传统的接触方式，而是通过 PVD 方法集成在悬臂的顶端。功能化悬臂与惰性反电极表面（本研究中为金和 ITO）接触，形成基于 ECM 的忆阻器配置。由于丝状开关直接限制在顶点，因此这种方法可以通过传统的 cAFM 仪器在纳米尺度上进行更可靠的长期测量。根据 CC-BY 4.0 许可从 \[28\] 复制], "/figures/ch09_fig01.svg", width: 95.3%)

典型的忆阻系统由几纳米薄银层组成，覆盖着 Si_3N_4 上的介电层，通过传统的物理气相沉积 (PVD) 技术沉积在悬臂的顶端。悬臂梁的基础涂层选择Au，以保证悬臂梁具有良好的导电性和电化学钝性。与惰性反电极表面接触的功能化悬臂的配置定义了要探测的完整 ECM 装置。在两种不同的配置下研究了用 Ag/Si_3N_4 功能化的悬臂梁： 使用 Au 或氧化铟锡 (ITO) 作为惰性反电极。这种方法为基础研究提供了两个决定性的优势。首先，通过灯丝的忆阻作用被直接限制在悬臂的顶点。因此，导致悬臂在反电极表面上横向运动的热漂移不会导致探针和开关位置的任何分离。随着热漂移效应的减轻，使用传统的 cAFM 仪器可以对丝状开关活动进行可靠的纳米级长期测量。这种方法的另一个优点涉及选择实验配置的灵活性，因为相同的功能化悬臂可以接触不同的反电极。这使得研究同一灯丝在不同界面上的开关活动成为可能。

下面，基于从与 Au 表面接触的 Ag/Si_3N_4 功能化的悬臂收集的数据来讨论单灯丝的长期开关。以 1.2 nN 的良好控制力保持接触，以提供非侵入性测量条件。对电极通过 -2.6 至 2.6 V 之间的电压扫描进行偏置，并在 18 小时内连续记录电流响应，从而产生超过 12,000 个开关周期。在测量过程中，应用 1 GΩ 串联电阻来限制电流并保护悬臂梁免受银过度扩散的影响。图2a和2b分别示出了发生在顶点的丝状开关机制和示例性开关周期。最初，在零偏压条件下，样品处于 HRS 状态，因为探针和反电极之间不存在稳定的灯丝。在对对电极施加偏压（向任一极性）时，样品中的阳极位点会触发 Ag 的电化学氧化，导致 Ag^+ 离子释放到介电层中。 Ag^+ 离子是可移动的，可以在 Si_3N_4 层中迁移，直到它们在样品中的阴极位点被还原，并在其中聚集为金属银。通过这种机制，金属银在介电层中重新配置，直到连续的细丝桥接 Si_3N_4 层，从而导致 LRS 发生切换事件。该时刻在电流响应中表示为 SET 事件，电流水平（以蓝色突出显示）仅受外部 1 GΩ 串联电阻的限制。当来自 LRS 的电压偏置减小时，在达到零偏置之前会观察到 RESET 事件。这背后的物理机制是由于界面能量最小化而导致银丝自发分解成单独的簇\[13\]。事实上，灯丝只有在特定阈值电压以上才稳定，这是扩散忆阻开关最突出的特征。在长期测量的所有周期中，95%的周期显示出明显的扩散切换，这表明该方法的测量条件稳定且非侵入性。应该注意的是，内置的 1 GΩ 电阻是开关被限制在扩散状态的原因。一方面，有限的电流仅允许形成更容易自发分解的细丝。另一方面，在 SET 切换时刻，外部施加的电势的主要部分转移到串联电阻，这显着减小了灯丝两端的磁场。

#figimg("2", [a 样品中丝状开关过程中发生的物理机制。 b 长期测量的代表性周期。集成在悬臂上并与 Au 表面接触的 Ag/Si_3N_4 系统的运行由于 1 GΩ 串联电阻而产生了扩散开关特性。扩散开关的显着特征是，LRS 仅在高于特定阈值电压时稳定，并且在零偏置条件下不稳定。 c 来自一个功能化悬臂的相同灯丝在不同对电极表面上的操作：Au（黑色）和ITO（红色）。在 ITO 中检测到电流响应的非线性，这表明存在能量势垒，而在 Au 上的同一灯丝运行期间未观察到能量势垒。 d 长期测量中 100 个连续周期的表示。可以看出，SET和RESET阈值电压具有统计性质。根据 CC-BY 4.0 许可从 \[28\] 复制], "/figures/ch09_fig02.png", width: 95.3%)

在另一个实验中，研究了使用 Au 或 ITO 作为对电极界面的后果。为此，相同悬臂的Ag/Si_3N_4系统首先与Au接触，随后与ITO接触。这种方法的决定性优势在于，可以在不同的基于 ECM 的设备配置下连续测量探测相同的有源灯丝。因此，活性电极或介电层带来的所有影响（例如缺陷结构或细丝形态）可能会干扰不同配置的可比性，但最终保持恒定。与此相反，在传统的交叉点装置中，对不同对电极变化的研究只能以失去完全相同灯丝的直接可比性为代价\[29, 30\]。图 2c 描绘了每个电极在 Au（黑色）和 ITO（红色）上运行 50 个连续周期期间的电流响应。可以看出，与 Au 的连接将开关窗口驱动至较低的电压。以粗线绘制的代表性开关周期（扫描速度：每个周期 4 s）显示了正状态下 0.3 V 的 RESET 电压和 1.9 V 的 SET 电压之间的开关窗口。此外，我们发现，在与 Au 连接时，LRS 遵循线性特性，这表明灯丝和反电极表面之间的接触是纯欧姆的。在随后的测量中将触点切换为 ITO 导致了根本不同的电气特性。在这种配置中，开关窗口转移到更高的电压（在正状态下高于 2.5V），并且电流-电压依赖性表现出很强的非线性。这表明在灯丝和 ITO 表面之间的界面处出现了能量势垒。

对相同功能化悬臂的长期测量为研究扩散切换的固有统计性质提供了可能性。为此，对 Au 进行了长期表征。图 2d 描绘了长期测量中的 100 个连续周期。很明显，SET 和 RESET 事件不是由固定阈值电压触发的，而是具有一定程度的随机性。尽管投入了大量精力来设计具有最小开关变化的丝状系统，但很难完全抑制它。因此，对统计本质的深入理解是不可避免的。在图 3a 中，每个周期的所有四个阈值电压（任一极性的设置和复位）均根据周期数绘制。一个值得注意的观察结果是，阈值电压的演变在某些情况下显示出数百个周期的显着趋势（在图中突出显示为高相关性）。然而，在其他情况下（突出显示为低相关性），阈值电压具有很强的随机性。这一观察结果表明，连续周期中的开关特性存在部分相关性，并且相关程度随着长期测量而变化。为了阐明这一点，通过皮尔逊系数对切换统计中的线性相关性进行了量化。对于两个指示的方案，各个阈值电压与之前循环中各自的前一个值相关。这种量化在图 10 和 12 中可视化。图3b和图3d分别示出了高相关状态下相对于正极性的SET和RESET电压，以及图3b和3d。图 3c 和 3e 具有相同的特征电压，但处于低相关范围。在高相关性范围内，SET 和 RESET 的皮尔逊系数值分别为 0.879 和 0.889，而在低相关性范围内，SET 和 RESET 的皮尔逊系数值分别为 0.435 和 0.581。这支持了这样的观察结果：阈值电压在统计上并不是彼此独立的，而是受开关动态的相关性影响，这对实际器件的设计提出了基本限制。

#figimg("3", [从 Ag/Si_3N_4 系统对 Au 的长期测量中提取的开关统计数据。 a 绘制了特征阈值电压（正极性时设置（红色）和重置（绿色），负极性时设置（蓝色）和重置（黑色））与周期数的关系。突出显示了两种情况：一种显示阈值电压演变的系统趋势（标记为高相关性），另一种显示强随机性（低相关性）。通过将各个阈值电压与高相关性区域（b、d）中的 SET 和 RESET 以及低相关性区域（c、e）中的 SET 和 RESET 之前的循环中的相应前值相关联，在两个区域中通过皮尔逊系数来量化线性相关性。根据 CC-BY 4.0 许可从 \[28\] 复制], "/figures/ch09_fig03.png", width: 95.3%)

#h2([3　用于扩散开关的贵金属合金纳米颗粒])

将忆阻作用限制在纳米尺度的一种有趣方法在于从传统的块状平面有源电极向纳米结构有源电极或纳米粒子的转变。使用纳米结构电极（例如纳米锥）对铜基丝状忆阻器件的开关均匀性具有有益的影响\[31\]。纳米粒子最近作为忆阻开关器件的构建模块引起了人们的关注，并且很容易使用，可以通过调整介电层内部的电场来增强再现性\[32\]，也可以充当移动金属阳离子的来源\[8, 33\]。使用AgAu和AgPt合金纳米粒子，将预定义电场增强和受限移动阳离子库的优点结合起来，并在不同长度尺度上研究扩散忆阻作用，范围从单个纳米粒子到多层纳米复合材料。限制移动物种库对于实现稳定的扩散转换至关重要，因为非挥发性丝的形成与移动物种的较大质量传输密不可分。双金属纳米粒子的使用特别有前途，因为可以通过纳米粒子的成分和尺寸有效限制切换位置处的移动物质的数量\[33\]。图 4 概述了在此背景下研究的不同设备设置。由 Haberland 型气体聚集源制造的 AgPt 和 AgAu-NP 作为基本的忆阻构建单元。为了获得 AgAu 或 AgPt 等合金纳米粒子，通过引入多组分靶材方法扩展了基于磁控管的哈伯兰型气体聚集源中气相合成的概念\[34, 35, 36\]。这里，采用的是定制靶材，而不是平面块状靶材，该靶材由带有沟槽的银靶材和嵌入的金或铂丝组成。使用这种方法，显着提高了更贵金属的材料使用，并且可以在操作中定制和控制 NP 合金成分。有关 NP 沉积方法的更多详细信息可以在其他地方找到 \[35, 36\]。将合金纳米颗粒封装在由 SiO_2 组成的介电层中（在 Ar/O_2 气氛中通过反应脉冲直流溅射从 Si 靶上沉积）完成了忆阻器件的设置。

#figimg("4", [设备设置正在调查中。 AgAu 和 AgPt-NP 作为基本忆阻构建单元，并被封装到 SiO_2 中，形成完整的基于 ECM 的忆阻器件。左：通过 cAFM 测试单个 NP 开关性能的实验装置。右图：通过宏观探针在多个 NP 和 SiO_2 层堆叠上测试了基于 NP 的方法的放大能力。根据 CC-BY 4.0 许可从 \[33\] 复制], "/figures/ch09_fig04.png", width: 95.3%)

与绝大多数基于 ECM 的设备相比，活性物质（本例中为银）的储存库不是连续电极的形式，而是嵌入两个惰性电极之间的介电层中。这项研究的一个主要重点是探索这一概念的可扩展性，这是有关设备实现的一个关键方面。因此，这个概念在两个不同的尺度上进行了测试：首先，通过 cAFM 测试了单个合金 NP 的开关性能，这体现了可扩展范围的最低极限。其次，制造了由多个纳米粒子和SiO_2层堆叠组成的宏观器件来表征放大能力。

用于在纳米级实现忆阻器件的基于 NP 的方法具有多种优势。介电层内纳米粒子的位置有效地预先定义了细丝形成的路径，这对于较低纳米尺度的器件集成至关重要。纳米粒子表面的固有电场集中进一步增强了忆阻作用的强烈局部化。由于导致细丝形成的机制是由电场驱动的，因此预计使用纳米粒子将大大促进忆阻切换。此外，应用合金纳米粒子代替元素对应物提供了额外的自由度来调整忆阻作用。对于此处介绍的 AgAu 和 AgPt 合金系统，Ag 是活性物质，而对于更贵重的成分，Au 或 Pt 是完全惰性的，并将保留在介电层内的其位置，这有望促进灯丝路径的长期锚定。

为了理解合金纳米颗粒作为忆阻器件构建块的忆阻作用，首先必须了解单个纳米颗粒的水平开关。为此，通过连续沉积8 nm SiO_2、稀疏填充因子的AgPt-NPs和2 nm SiO_2，制备了封装在SiO_2中的AgPt-NPs的堆叠系统。应用 cAFM 设置来识别 NP 的位置，并通过导电尖端在 -7 和 +7 V 之间扫描驱动电压来测量单个 AgPt-NP 位置的电流响应，而常见的 Au 薄膜用作背电极。在此测量中应用了 101 MΩ 的串联电阻，以限制流经系统的电流。在此测量中，观察到超过 2000 个周期的稳定扩散忆阻切换。测量的基本结果如图 5 所示。

#figimg("5", [通过 cAFM 探测 -7 至 +7 V 之间的电压扫描，对封装在 SiO_2 中的单个 AgPt-NP 进行忆阻性能表征的基本结果。 a 显示了 70 个连续循环的图，代表单个 NP 的扩散开关行为。 b 显示超过 2000 个连续周期的阈值电压统计数据。根据 \[33\] 的 CC-BY 4.0 许可改编], "/figures/ch09_fig05.png", width: 95.3%)

单个 AgPt-NP 的忆阻行为与扩散切换相匹配，因此遵循与上一节中针对单灯丝切换所述的相同定性特征。这如图 5a 所示，其中绘制了测量中的 70 个连续周期。图 5b 给出了超过 2000 个连续周期的阈值电压统计数据。同样在 NP 的情况下，开关特性也具有相当程度的随机性。有趣的是，无需执行初始电铸步骤即可实现稳定的开关状态。单个 AgPt-NP 系统中扩散开关行为的起源不仅取决于外部电流限制（如上一节中的功能化悬臂装置），还取决于体银电极的缺失。合金 NP 方法允许严格限制 Ag 的量（即通过小的 NP 直径或 Ag 与贵合金组分之间的低比率），因此提供了通过提供不足的 Ag 来构建非挥发性灯丝来将系统限制为扩散切换状态的自由度。

此外，通过对宏观设备的研究测试了基于 NP 的方法的可扩展性。为此，类似于 cAFM 测量，制造并表征了由多层 SiO_2 层和 AgAu 或 AgPt-NP 组成的样品。为了考虑 SiO_2 分离层厚度产生的影响，AgAu 样品在 NP 沉积之间选择了 2 nm 的有效 SiO_2 厚度，而 AgPt 样品则选择了 4 nm。使用直径为 125 µm 的软 Pt 探针接触样品。在使用 1 MΩ 串联电阻限制电流的情况下，通过电压扫描再次对样品施加应力。图 6a 和 6b 分别展示了基于 AgAu 或 AgPt-NP 的宏观器件测量的电流响应和阈值切换统计数据。一般来说，可以观察到，尽管样品内的多个开关结预计有助于细丝的形成，但单个 NP 已知的扩散开关特性得以保留。不同合金系统的比较表明，AgAu 样品的 HRS 允许可测量的传导，而 AgPt 样品的 HRS 隐藏在实验仪器的噪声水平中。这些观察结果可以与 SiO_2 分离层的不同厚度相关。在 AgAu 样品中，较低的 SiO_2 厚度可能会产生显着的漏电流，而 AgPt 样品中 4 nm 的 SiO_2 层厚度可实现有效的绝缘。

#figimg("6", [基于 NP 的方法的升级。宏观器件是通过SiO_2层和AgPt或AgAu-NPs的多层堆叠制造的。样品通过宏观 Pt 探针（直径 125 µm）接触，并通过电压扫描进行表征。 a 和 b 分别显示了具有 AgAu 和 AgPt-NP 的系统在正偏压下的开关周期和提取的开关统计数据。根据 CC-BY 4.0 许可从 \[33\] 复制], "/figures/ch09_fig06.png", width: 95.3%)

#h2([4　忆阻网络中基于 Ag 的分布式 NP 交换])

除了单个忆阻器的深刻表征和器件工程之外，如何构建具有大量忆阻开关单元的功能网络的问题也带来了进一步复杂的挑战。这些挑战可以通过两种不同的范例来解决：要么通过硬连线忆阻器件的常规且精确设计的排列，就像在交叉阵列中所做的那样，要么依靠自组装机制来实现忆阻开关单元在整个网络中的随机分散。在最后一节中，将讨论在自组装原理下制造基于 Ag-NP 的忆阻开关网络的两种策略。

在本节中，从研究单个 NP 或仅少数 NP 的垂直堆叠，讨论基于 NP 的忆阻切换到水平方向的转变。为了实现忆阻切换现象垂直所需的纳米级距离，各种薄膜沉积技术已经成熟。然而，在横向方向上，只有电子束光刻\[37, 38\]等复杂技术才能提供必要的分辨率，以在电极之间产生纳米级间隙，从而实现忆阻切换。在本节中，讨论了一种与上一节中描述的双金属纳米粒子相结合的横向纳米间隙制造以及忆阻开关的新方法\[39\]。

这种方法基于在传统紫外光刻制造的电极之间沉积碳纳米管（CNT），其中电极之间的间距为几微米。控制沉积，使碳纳米管形成稀疏网络，随后的焦耳加热步骤消除了电极之间任何现有的导电路径。然后，该网络在碳纳米管之间呈现纳米级间隙，从而实现忆阻切换现象。为了实现其预期功能，CNT 网络必须满足某些要求：

#blist(([该网络必须填充电极之间的空间，以便所有电极都与 CNT 网络电接触。],
  [碳纳米管必须精细分散，这样碳纳米管就不会出现密集的团聚，否则会阻碍后续的焦耳加热步骤。],
  [该网络必须低于渗透点但足够密集，以便各个管之间的距离在纳米范围内。],
  [碳纳米管不得大量涂有表面活性剂或其他添加剂，否则会阻碍焦耳加热步骤中短路路径的消除。],))

根据这些要求，通过将乙醇与干燥的原始 CNT 和少量 PEDOT:PSS 混合，开发了一种定制的 CNT 分散体。该混合物已用高功率超声波发生器进行超声波处理，以打碎 CNT 束并将其分散，而 PEDOT:PSS 则防止 CNT 重新团聚并保持其精细分散。尽管 PEDOT:PSS 充当表面活性剂，但少量使用并不会对焦耳加热步骤产生不利影响。使用乙醇作为溶剂可以进行快速旋涂沉积，其中单滴分散体随后在恒定旋转下滴到基底上，使得网络中碳纳米管的密度可以很好地控制。稀疏的碳纳米管网络如图 7a 所示。通过施加高达 30 V 的电压，通过焦耳加热去除 CNT 网络中导致电极短路的导电路径。

#figimg("7", [植入 AgAu 纳米颗粒的 CNT 网络的形态和开关行为。 a + b 没有a和b沉积AgAu NP的稀疏CNT网络的SEM显微照片。 c 具有 NP 的 CNT 网络的电流-电压周期，显示出扩散忆阻开关行为。 d 电流-电压循环显示通过施加反向电压实现双极复位机制（参见箭头 4）。 e 时间分辨电流测量显示 LRS 的保留情况。根据 CC-BY 4.0 许可改编，来自 \[39\]], "/figures/ch09_fig07.svg", width: 93.3%)

AgAu NPs 已通过 Haberland 型气体聚集源沉积到 CNT 网络上，这已在上一节中讨论过。纳米颗粒沉积过程的渗滤点已通过操作中电流测量确定。它已用于将 NP 密度调整到略低于渗滤点，以便颗粒之间的距离处于较低的纳米范围内，如图 7b 所示。植入 AgAu NP 的 CNT 网络表现出 ECM 型忆阻开关，其开关行为表现出扩散和双极特性的混合。电流-电压测量结果如图 7c 和 d 所示。图 7c 描述了扩散开关模式，其中当低于电压阈值时，LRS 重置为 HRS（参见图 5）。此外，图 7d 显示了当快速循环到反向电压状态时重置电阻状态的能力，这是双极忆阻器的一个特征。

时间分辨电流测量如图 7e 所示，它表示保留时间，即降低施加电压后达到 HRS 的时间。低于电压阈值，扩散和表面张力会导致银丝崩溃。然而，灯丝的厚度以及其中银的含量决定了其寿命\[13\]。因此，有人提出，沉积的纳米粒子为细丝的形成提供了有限的银库。银原子的量是有限的，因此不能形成稳定的细丝。但仍然有足够的银来形成足够粗的细丝，以显示出较长的使用寿命。

保留时间也可以被描述为设备的“记忆跨度”，因为它会记住其电阻状态。虽然在非易失性存储器应用中，保留时间应该尽可能长以防止数据丢失，但秒级保留可用于短期记忆效应。短期记忆是存储仅在有限时间内需要的信息的有效方式，因为它会自动再次忘记该信息，因此不必显式重置。

除了上一节的网络之外，本节还讨论了另一种大规模忆阻开关网络实现方法，该方法仅使用金属纳米粒子来构建网络。由哈伯兰型气体聚集源合成的元素银纳米粒子，类似于第 2 节中讨论的忆阻双金属银基纳米粒子。 3，被用作此类网络中的基本忆阻构建单元。网络形成是通过化学惰性电极之间的 Ag-NP 的随机组装（通过沉积过程的统计性质实现）来完成的。由此产生的网络由电连接的银纳米颗粒簇的复杂排列以及不同簇之间的潜在开关间隙组成。系统规模由电极间距定义，并且可以轻松设置为水平电极几何形状的大型系统。通过仔细调整渗流跃迁处的 NP 填充因子，可以实现具有最大复杂性（就亚稳态网络配置数量最大化而言）的 NP 网络系统 \[24\]。渗透 NP 网络的示意图如图 8a 所示。在亚临界状态下，由于缺少具有整个系统规模的电流路径，因此不可能有网络响应。除此之外，在超临界状态下，由于存在主导网络响应的稳定电流路径，预计网络复杂性将大大降低。然而，应该指出的是，超临界状态下的纳米粒子网络仍然能够表现出动态响应，这是由于连接的纳米粒子之间的界面缺陷（例如晶界）的重新配置而导致的，正如据报道，金纳米粒子网络高于渗流阈值\[17\]。恰好在渗透阈值（标志着相变的关键状态）处，网络配置位于无连接和完全连接之间的某个点，并允许多种不同亚稳态网络配置之间的持续转换\[40\]。图 8b 示意性地显示了潜在切换间隙指示下的 Ag-NP 网络。网络的状态通过两个电极之间的电导来获取，该电导由网络上所有开关间隙的配置决定。受到外部干扰时，例如在电极上施加电压刺激，可以触发各个开关间隙处的局部忆阻开关，这导致其他开关间隙上的电势差重新分布。因此，某个位置的忆阻切换可能会引起网络中其他间隙的切换，从而导致分布在整个网络上的切换间隙的复杂相互作用。图 8c 描绘了渗滤 Ag-NP 网络对 5 V 直流偏置的网络响应。可以看出，网络动态受超过 1 小时运行期间多个亚稳态电导状态之间持续转变的控制。没有迹象表明网络收敛到可定义的电导状态，这与第 2 节中基于 NP 的较低规模的设备形成鲜明对比。 3.图8d显示了来自Sect.的垂直AgPt-NP器件观察到的电导状态的概率密度。 3（参见图 6，右）和渗透 Ag-NP 网络。这种比较强调，对于小规模基于 NP 的忆阻器件，可微分的电导状态（即 LRS 和 HRS）主导着操作，而大规模 NP 网络的情况并非如此。相反，对于渗透 NP 网络，可微分的电导状态正在减弱，这可以被视为多个开关结集体行为的指标。这种行为对于像水库计算这样的神经形态计算概念来说可能很有趣，它需要相互作用的非线性元素的复杂网络，能够将输入信息映射到网络中的时间动态\[41\]。

#figimg("8", [由 Ag-NP 组成并处于渗透阈值的网络行为。 a 示意性渗透曲线显示根据填充因子将网络状态分类为亚临界、超临界和临界状态。 b示意性地显示了关键网络状态，其中没有全局连接持续存在，但网络状态是由多个交换间隙的配置定义的。 c 显示了施加 5 V 恒定外部偏压时的网络响应。d 显示了 AgPt 多层器件的不同电阻状态的分布，如第 1 节中所述。 3（左）并从（c）（右）所示的 Ag-NP 网络响应中提取], "/figures/ch09_fig08.png", width: 68.5%)

#h2([5　结论])

在本章中，我们在不同的器件实现和系统规模中观察到了银介导的电阻状态重新配置，范围从单个灯丝到开关间隙的复杂组件。通过在悬臂顶点直接实现忆阻材料系统而不是传统接触，可以大大促进通过 cAFM 对单个银丝的长期开关动力学进行基础研究，因为它减轻了热漂移效应造成的数据重要性的损失。利用这种方法来研究丝状扩散开关动力学的周期变化。据观察，单个灯丝的开关动态变化不能被视为纯粹随机的，但必须考虑潜在的相关效应。此外，AgAu 和 AgPt 合金 NP 已被发现是具有广泛开关特性的扩散忆阻器件的有前途且多功能的构建块。通过 cAFM 对单个银基合金纳米粒子进行的研究表明，单个纳米粒子已经可以充当基本的忆阻构建单元。纳米粒子在忆阻器件中的应用开辟了多种设计机会，例如纳米粒子表面的固有场增强、与块状电极相比，纳米粒子位置处的忆阻作用的高度局域化以及通过纳米粒子尺寸和成分精确调节活性物质的数量，这对于稳定器件的扩散开关机制非常重要。最后，讨论了两种利用不同稀疏程度的自组装原理构建大规模忆阻开关网络的方法。第一种方法由稀疏 CNT 网络和 AgAu-NP 组成，稀疏 CNT 网络建立静态网络拓扑，AgAu-NP 实现网络中相邻 CNT 站点之间的忆阻切换。这种混合 CNT/AgAu-NPs 网络表现出扩散和双极开关的混合形式。第二种方法仅处理由 Ag-NP 组成的网络，其填充因子在渗透阈值附近。 Ag-NP 网络与低规模网络的不同之处在于不存在稳定且可定义的电导态。渗透型 Ag-NP 网络的网络动力学并没有明确区分为 LRS 或 HRS，而是由多个亚稳态之间的持续转变控制，这使得它们对于神经形态计算方案很有趣，其中需要将信息的时空映射到复杂的模式。

#h2([参考文献])

#reflist(([Jeong, D.S., Kim, K.M., Kim, S., Choi, B.J., Hwang, C.S.: Memristors for energy-efficient new computing paradigms. Adv. Electron. Mater. 2, 1–27 (2016). https:\/\/doi.org/10.1002/aelm.201600090],
  [Kendall, J.D., Kumar, S.: The building blocks of a brain-inspired computer. Appl. Phys. Rev. 7 (2020).https:\/\/doi.org/10.1063/1.5129306],
  [Zhang, T., Yang, K., Xu, X., Cai, Y., Yang, Y., Huang, R.: Memristive devices and networks for brain-inspired computing. Phys. Status Solidi - Rapid Res. Lett. 13, 1–21 (2019). https:\/\/doi.org/10.1002/pssr.201900029],
  [Yang, J.Q., Wang, R., Ren, Y., Mao, J.Y., Wang, Z.P., Zhou, Y., Han, S.T.: Neuromorphic engineering: from biological to spike-based hardware nervous systems. Adv. Mater. 32, 1–32 (2020). https:\/\/doi.org/10.1002/adma.202003610],
  [Zidan, M.A., Strachan, J.P., Lu, W.D.: The future of electronics based on memristive systems. Nat. Electron. 1, 22–29 (2018). https:\/\/doi.org/10.1038/s41928-017-0006-8],
  [Vahl, A., Carstensen, J., Kaps, S., Lupan, O., Strunskus, T., Adelung, R., Faupel, F.: Concept and modelling of memsensors as two terminal devices with enhanced capabilities in neuromorphic engineering. Sci. Rep. 9, 1–9 (2019). https:\/\/doi.org/10.1038/s41598-019-39008-5],
  [Wang, J., Zhuge, F.: Memristive synapses for brain-inspired computing. Adv. Mater. Technol. 4, 1–20 (2019). https:\/\/doi.org/10.1002/admt.201800544],
  [Wang, Z., Joshi, S., Savel’ev, S.E., Jiang, H., Midya, R., Lin, P., Hu, M., Ge, N., Strachan, J.P., Li, Z., et al.: Memristors with diffusive dynamics as synaptic emulators for neuromorphic computing. Nat. Mater. 16, 101–108 (2017). https:\/\/doi.org/10.1038/nmat4756],
  [Midya, R., Wang, Z., Asapu, S., Joshi, S., Li, Y., Zhuo, Y., Song, W., Jiang, H., Upadhay, N., Rao, M., et al.: Artificial Neural Network (ANN) to Spiking Neural Network (SNN) converters based on diffusive memristors. Adv. Electron. Mater. 5, 1–7 (2019). https:\/\/doi.org/10.1002/aelm.201900060],
  [Lim, E.W., Ismail, R.: Conduction mechanism of valence change resistive switching memory: a survey. Electron. 4, 586–613 (2015). https:\/\/doi.org/10.3390/electronics4030586],
  [Edwards, A.H., Barnaby, H.J., Campbell, K.A., Kozicki, M.N., Liu, W., Marinella, M.J.: Reconfigurable memristive device technologies. Proc. IEEE 103, 1004–1033 (2015). https:\/\/doi.org/10.1109/JPROC.2015.2441752],
  [Cha, J.H., Yang, S.Y., Oh, J., Choi, S., Park, S., Jang, B.C., Ahn, W., Choi, S.Y.: Conductive-bridging random-access memories for emerging neuromorphic computing. Nanoscale 12, 14339–14368 (2020). https:\/\/doi.org/10.1039/d0nr01671c],
  [Wang, W., Wang, M., Ambrosi, E., Bricalli, A., Laudato, M., Sun, Z., Chen, X., Ielmini, D.: Surface diffusion-limited lifetime of silver and copper nanofilaments in resistive switching devices. Nat. Commun. 10, 1–9 (2019). https:\/\/doi.org/10.1038/s41467-018-07979-0],
  [Wang, Z., Rao, M., Midya, R., Joshi, S., Jiang, H., Lin, P., Song, W., Asapu, S., Zhuo, Y., Li, C., et al.: Threshold switching of Ag or Cu in dielectrics: materials, mechanism, and applications. Adv. Funct. Mater. 28, 1–19 (2018). https:\/\/doi.org/10.1002/adfm.201704862],
  [Jiang, H., Belkin, D., Savel’Ev, S.E., Lin, S., Wang, Z., Li, Y., Joshi, S., Midya, R., Li, C., Rao, M., et al.: A novel true random number generator based on a stochastic diffusive memristor. Nat. Commun. 8 (2017). https:\/\/doi.org/10.1038/s41467-017-00869-x],
  [Minnai, C., Bellacicca, A., Brown, S.A., Milani, P.: Facile fabrication of complex networks of memristive devices. Sci. Rep. 7, 1–8 (2017). https:\/\/doi.org/10.1038/s41598-017-08244-y],
  [Mirigliano, M., Decastri, D., Pullia, A., Dellasega, D., Casu, A., Falqui, A., Milani, P.: Complex electrical spiking activity in resistive switching nanostructured Au two-terminal devices. Nanotechnology 31 (2020). https:\/\/doi.org/10.1088/1361-6528/ab76ec],
  [Bose, S.K., Mallinson, J.B., Gazoni, R.M., Brown, S.A.: Stable self-assembled atomic-switch networks for neuromorphic applications 64 (2017), 5194–5201],
  [Stieg, A.Z., Avizienis, A.V., Sillin, H.O., Martin-Olmos, C., Aono, M., Gimzewski, J.K.: Emergent criticality in complex turing B-type atomic switch networks. Adv. Mater. 24, 286–293 (2012). https:\/\/doi.org/10.1002/adma.201103053],
  [Sillin, H.O., Aguilera, R., Shieh, H.H., Avizienis, A.V., Aono, M., Stieg, A.Z., Gimzewski, J.K.: A theoretical and experimental study of neuromorphic atomic switch networks for reservoir computing. Nanotechnology 24 (2013). https:\/\/doi.org/10.1088/0957-4484/24/38/384004],
  [Du, C., Cai, F., Zidan, M.A., Ma, W., Lee, S.H., Lu, W.D.: Reservoir computing using dynamic memristors for temporal information processing. Nat. Commun. 8, 1–10 (2017). https:\/\/doi.org/10.1038/s41467-017-02337-y],
  [Pike, M.D., Bose, S.K., Mallinson, J.B., Acharya, S.K., Shirai, S., Galli, E., Weddell, S.J., Bones, P.J., Arnold, M.D., Brown, S.A.: Atomic scale dynamics drive brain-like avalanches in percolating nanostructured networks. Nano Lett. 20, 3935–3942 (2020). https:\/\/doi.org/10.1021/acs.nanolett.0c01096],
  [Shirai, S., Acharya, S.K., Bose, S.K., Mallinson, J.B., Galli, E., Pike, M.D., Arnold, M.D., Brown, S.A.: Long-range temporal correlations in scale-free neuromorphic networks. Netw. Neurosci. 4, 432–447 (2019). https:\/\/doi.org/10.1162/netn_a_00128],
  [Mallinson, J.B., Shirai, S., Acharya, S.K., Bose, S.K., Galli, E., Brown, S.A.: Avalanches and criticality in self-organized nanoscale networks. Sci. Adv. 5, eaaw8438 (2019). https:\/\/doi.org/10.1126/sciadv.aaw8438],
  [Chekol, S.A., Menzel, S., Ahmad, R.W., Waser, R., Hoffmann-Eifert, S.: Effect of the threshold kinetics on the filament relaxation behavior of ag-based diffusive memristors. Adv. Funct. Mater. 32 (2022). https:\/\/doi.org/10.1002/adfm.202111242],
  [Valov, I.; Waser, R.; Jameson, J.R.; Kozicki, M.N. Erratum: Electrochemical metallization memories—fundamentals, applications, prospects. Nanotechnology 22 (2011).https:\/\/doi.org/10.1088/0957-4484/22/28/289502],
  [Yang, Y., Huang, R.: Probing memristive switching in nanoionic devices. Nat. Electron. 1, 274–287 (2018). https:\/\/doi.org/10.1038/s41928-018-0069-1],
  [Carstens, N., Vahl, A., Gronenberg, O., Strunskus, T., Kienle, L., Faupel, F., Hassanien, A.: Enhancing reliability of studies on single filament memristive switching via an unconventional cafm approach. Nanomaterials 11, 1–16 (2021). https:\/\/doi.org/10.3390/nano11020265],
  [Ke, J.J., Wei, T.C., Tsai, D.S., Lin, C.H., He, J.H.: Surface effects of electrode-dependent switching behavior of resistive random-access memory. Appl. Phys. Lett. 109 (2016).https:\/\/doi.org/10.1063/1.4963671],
  [Lübben, M., Menzel, S., Park, S.G., Waser, R., Valov, I.: SET kinetics of electrochemical metallization cells: influence of counter-electrodes in SiO_2/Ag based systems. Nanotechnology 28 (2017)],
  [Kim, H.J., Park, T.H., Yoon, K.J., Seong, W.M., Jeon, J.W., Kwon, Y.J., Kim, Y., Kwon, D.E., Kim, G.S., Ha, T.J., et al.: Fabrication of a Cu-Cone-Shaped cation source inserted conductive bridge random access memory and its improved switching reliability. Adv. Funct. Mater. 29, 1–13 (2019). https:\/\/doi.org/10.1002/adfm.201806278],
  [Choi, B.J., Torrezan, A.C., Norris, K.J., Miao, F., Strachan, J.P., Zhang, M.X., Ohlberg, D.A.A., Kobayashi, N.P., Yang, J.J., Williams, R.S.: Electrical performance and scalability of Pt dispersed SiO_2 nanometallic resistance switch. Nano Lett. 13, 3213–3217 (2013). https:\/\/doi.org/10.1021/nl401283q],
  [Vahl, A., Carstens, N., Strunskus, T., Faupel, F., Hassanien, A.: Diffusive memristive switching on the nanoscale, from individual nanoparticles towards scalable nanocomposite devices. Sci. Rep. 9, 1–10 (2019). https:\/\/doi.org/10.1038/s41598-019-53720-2],
  [Haberland, H., Karrais, M., Mall, M., Thurner, Y.: Thin films from energetic cluster impact: a feasibility study. J. Vac. Sci. Technol. A Vacuum, Surfaces, Film. 10, 3266–3271 (1992). https:\/\/doi.org/10.1116/1.577853],
  [Drewes, J., Vahl, A., Carstens, N., Faupel, F., Strunskus, T.: Enhancing composition control of alloy nanoparticles from gas aggregation source by in operando optical emission spectroscopy 1–11 (2021). https:\/\/doi.org/10.1002/ppap.202000208],
  [Vahl, A., Strobel, J., Reichstein, W., Polonskyi, O., Strunskus, T., Kienle, L., Faupel, F.: Single target sputter deposition of alloy nanoparticles with adjustable composition via a gas aggregation cluster source. Nanotechnology 28, (2017). https:\/\/doi.org/10.1088/1361-6528/aa66ef],
  [Puzyrev, Y.S., Shen, X., Zhang, C.X., Hachtel, J., Ni, K., Choi, B.K., Zhang, E.X., Ovchinnikov, O., Schrimpf, R.D., Fleetwood, D.M., et al.: Memristive devices from ZnO nanowire bundles and meshes. Appl. Phys. Lett. 111, (2017). https:\/\/doi.org/10.1063/1.5008265],
  [Le, P.Y., Murdoch, B.J., Barlow, A.J., Holland, A.S., McCulloch, D.G., McConville, C.F., Partridge, J.G.: Electroformed, self-connected tin oxide nanoparticle networks for electronic reservoir computing. Adv. Electron. Mater. 6, 1–7 (2020). https:\/\/doi.org/10.1002/aelm.202000081],
  [Terasa, M.I., Holtz, P., Carstens, N., Kaps, S., Faupel, F., Vahl, A., Adelung, R.: Sparse CNT networks with implanted AgAu nanoparticles: a novel memristor with short-term memory bordering between diffusive and bipolar switching. PLoS One 17, 1–12 (2022). https:\/\/doi.org/10.1371/journal.pone.0264846],
  [Shew, W.L., Plenz, D.: The functional benefits of criticality in the cortex (2013).https:\/\/doi.org/10.1177/1073858412445487],
  [Tanaka, G., Yamane, T., Benoit, J., Nakane, R., Kanazawa, N., Takeda, S., Numata, H., Nakano, D., Hirose, A.: Recent advances in physical reservoir computing: a review. Neural Netw. 115, 100–123 (2019). https:\/\/doi.org/10.1016/j.neunet.2019.03.005],))
