#import "../template.typ": *

#h1([第 17 章　海马学习行为的仿真：从忆阻学习到行为测试])

#align(center)[#text(size: 9.7pt, fill: luma(68))[Christian Kaernbach、Thorsten Bartsch、Maximilian Brütt、Annika Hanert、Nick Diederich、Martin Ziegler]]

#block(width: 100%, above: 0.55em, below: 1.05em)[
  #set par(first-line-indent: (amount: 2em, all: true), leading: 0.76em, spacing: 0.65em)
  #set text(size: 9.55pt, fill: luma(42))
  #text(weight: "bold", fill: accent)[摘要]　神经形态工程涉及在硬件中模拟生物学习和记忆过程。忆阻器件（即非易失性存储器件）的使用在过去十年中极大地推动了该领域的发展。然而，当今的大部分努力都是针对人工智能计算方法的硬件实现，而对生物计算方法的仿真则较少追求。然而，后者蕴藏着信息技术的巨大潜力。然而，为此，必须识别生物学中依赖于网络的认知功能并将其转移到技术系统中。在本章中，我们将展示一种可能的方法。以海马体（哺乳动物大脑中负责学习新信息的中央结构）为例，展示了如何通过人类行为测试来研究基本认知功能，以及如何将其功能分解为网络依赖功能。此外，还展示了如何在忆阻网络模型中技术上再现这些功能。
  #v(0.18em)
  #set text(size: 9.1pt, fill: luma(58))
  #text(weight: "bold", fill: accent)[关键词]　神经形态计算 · 忆阻器件 · 学习 · 信息处理 · 认知系统
]

#blist(([学习与记忆],
  [芯片实验室],
  [神经工程],
  [脑机接口],
  [神经模型],
  [表观遗传记忆],
  [基于事件感知的神经形态计算],))

#h2([1　简介])

神经形态工程可以追溯到 Carver Mead，他在 20 世纪 80 年代使用当时新的硅技术来模拟神经系统的生物回路 \[1\]。他的工作动机是希望更好地了解大脑的功能并部分重现技术系统中的复杂过程。除了米德之外，物理学家、诺贝尔奖获得者理查德·费曼和数学家约翰·霍普菲尔德也是神经形态工程之父。理查德·费曼在去世时在黑板上写下了“我无法创造的东西，我不明白”的一句话，为该领域的几代科学家提供了动力。近年来，神经形态工程引起了巨大的技术兴趣，因为它还通过提供可以更好地满足人工智能需求的硬件来实现人工智能（AI）领域的应用\[2\]。在这种背景下，神经形态系统现在被视为受生物学启发的计算架构的硬件实现，并且该领域已经显着扩展，特别是在过去十年中\[2, 5, 56\]。

在硬件中实现生物计算架构的重要组件是忆阻器件（也称为忆阻器），它允许在硬件中模拟本地生物学习范例，特别是模拟突触可塑性 \[2, 3, 4\]。忆阻器件是两端电子器件，通过施加电信号来改变其电阻，并且即使在电信号关闭后也能保持这种变化\[5\]。因此，此类设备属于非易失性存储设备，并且正如我们将展示的那样，非常适合用作神经形态系统中的人工突触 \[6\]。

神经元之间耦合强度的变化，即突触可塑性，是生物神经系统中学习和记忆过程的重要组成部分，并形成动态生物信息处理的细胞相关性\[7\]，我们将在第 1 节中更详细地考虑。 2.1.因此，通过忆阻器件模拟细胞学习形式是神经形态系统开发的核心，并且需要在忆阻器件内模拟关键的神经信息过程。然而，这直接提出了一个问题：对设备的要求是什么，哪些功能对于生物信息处理和记忆形成的网络级过程是必不可少的。因此，了解神经网络架构和学习规则以设计合适的忆阻器件是必不可少的。然而，这对生物学提出了关于信息过程如何在我们的大脑中运作的进一步问题。在这里，全球网络水平允许更高形式的学习并决定我们的行为和行动\[64\]。

尽管科学家几个世纪以来一直在研究我们的大脑如何工作以及信息处理的秘密是什么，但人们对大脑的功能还没有完全了解，而且我们距离真正理解生物信息处理还很远\[64\]。然而，在神经生物学中，过去几十年来，在探索大脑不同网络的介观水平上的信息处理和特别是记忆形成方面取得了重大进展\[8\]。神经生物学领域取得的进展不仅使人们对认知功能背后的计算过程有了更深入的了解，而且揭示了负责这些过程的神经回路和网络架构的结构基础。这些发展为研究认知过程的结构和功能之间的关系提供了绝佳的机会，特别关注记忆功能，作为技术仿真和建模的模型。在这种背景下，在记忆形成中发挥关键作用的海马体（如第 2.2 节所述）已成为利用忆阻器件模拟神经生物学学习模式的特别有前途的候选者。除了大量的解剖学发现之外，还确定了海马体相关和网络依赖的记忆功能（例如空间导航、模式完成和模式分离），这些功能可归因于海马体中不同的神经元网络\[9\]。这使得能够以人类行为测试的形式在全球范围内研究学习和记忆功能，这是《教派》的主题。 3. 然而，这提出了使用适当的测试来研究学习形式并获取有关海马体表现的尽可能详细的信息的挑战\[9\]。从全球网络学习形式的功能关系出发，我们将在第三节中展示。 4 如何在基于忆阻器件的神经形态网络中重现这些内容。我们将特别解决哪些设备属性对于模拟突触可塑性以模拟基于网络的学习形式很重要的问题。

因此，在这本书的章节中，我们想要解决神经形态工程的原始动机，并展示网络依赖学习形式的生物范式如何适应忆阻器件的模拟。此外，我们演示了如何以可以通过简单网络结构描述的方式提取和重建记忆形成的全局功能。目的是展示如何构建从多维全球网络级别到细胞级别的概念桥梁。为此，我们遵循图1所示的系统学，并演示如何模拟细胞学习形式，使其可以在多维网络级别内转移，即如何从突触和神经元的微观结构转移到只有少数连接的神经元的介观结构，再到神经系统的宏观结构。

#figimg("1", [记忆学习行为的建模：模拟细胞学习形式并将其集成到神经元回路架构中以模仿认知行为。为此，必须搭建一座从细胞层面到多维网络层面的桥梁], "/figures/ch17_fig01.png", width: 95.3%)

#h2([2　神经生物学学习原理])

学习和记忆的基础是单个神经元之间连接的活动依赖性变化。这些变化是通过暂时加强或减少突触连接来实现的，被称为突触可塑性\[7\]。突触可塑性描述了通过连接的输入细胞的重复或持续活动来提高突触传递效率。

长时程增强（LTP）是突触可塑性的经典范例，被认为是记忆形成的细胞基础。这种细胞现象最初由 Bliss 和 Lømo 于 1973 年在海马体的 CA3^脚注 1 区域描述\[10\]。然而，大多数 LTP 实验都是在海马 CA3 和 CA1 区域的交界处进行的\[65\]。因此，对连接 CA3 和 CA1 区域的轴突^脚注 2 进行短时高频刺激可以引起兴奋性突触后反应电位 (EPSP) 的持续增强（见图 2）。这些电位从 CA3 到 CA1 的传递是通过神经递质谷氨酸传递到电压依赖性 NMDA（N-甲基-D-天冬氨酸）受体，从而谷氨酸流入触发 Schaffer 侧支和 CA1 锥体细胞之间突触的 EPSP。这种触发 EPSP 的高频刺激会持续增强 CA1 突触，从而持久增强两个神经元之间的信号传输。这种引发的突触可塑性对 LTP 作为中枢神经系统 (CNS) 信息存储的替代品的记忆形成做出了至关重要的贡献 \[11\]。在这个依赖于输入的细胞兴奋性增加的过程中，突触传递效率通过突触连接的功能放大和加权在数小时至数天内增加。与 LTP 不同的是，长期抑郁 (LTD) 是指突触传递强度降低，可以通过低频刺激引起。 LTP/LTD 具有四个主要特性（见图 2）：(i) 输入特异性，即 LTP 仅发生在该突触连接处；(ii) 关联性，即较强突触连接处的同时活动使得关联性较弱突触处发生 LTP；(iii) 协作性，即 LTP 可以通过输入信号的协作活动引起；(iv) 持久性、突触传递数小时至数周内增加。

#figimg("2", [海马 CA1 区的长时程增强 (LTP) 特性，以接收强刺激和弱刺激的单个锥体细胞为例：a 协作性、b 关联性和 c 特异性。长时程增强前后的突触后反应电位（EPSP：兴奋性突触后电位）概述在每张图的右侧。改编自\[7\]], "/figures/ch17_fig02.png", width: 95.3%)

与 LTP 相关的 NMDA 受体也被认为与高阶网络活动的形成密切相关，即海马位置细胞表征导致认知图和 θ 节律 \[12, 13\]。研究表明，学习确实直接诱导 CA1 中的 LTP 过程 \[11\]；此外，LTP 维护的障碍会导致已存储信息的空间记忆中断 \[14\]。重要的是，CA1 区记忆形成的这些基本机制在人类神经记忆障碍中也可能受到破坏，例如短暂性全面遗忘症和阿尔茨海默病 \[15\]。

突触可塑性的另一个相关因素是尖峰时间依赖性可塑性（STDP）和配对脉冲易化（PPF）。在这些可塑过程中，突触传递的增强是通过在几到几百毫秒的关键时间窗口内耦合输入信号来实现的。 STDP 的详细描述在第 2 节中给出。 4.

前面讨论的突触可塑性机制是大脑记忆和学习的基础。然而，记忆和学习，即时间局部框架内的记忆和事件，需要更复杂的网络结构。各种类型记忆的生物基质可以分配给大脑的不同区域\[16\]。特别是，我们个人经历的情景记忆内容严重依赖于海马体\[17, 18\]。一个有效的记忆系统（即最小干扰和最大容量）必须提供至少两种认知功能：首先，将经验作为单个事件快速存储（从而避免“覆盖”类似信息——“灾难性干扰”），其次，当遇到类似事件时检索这些记忆\[19\]。

在这种情况下，这里强调海马体的两个功能，即模式分离和模式完成，因为它们是编码和检索事件的基本认知过程\[19, 20\]。关于源自计算方法的模式分离和完成过程的理论一直得到啮齿类动物研究的支持（参见 21 的综述）。最近使用现代成像技术记录的人类数据表明，模式完成和分离在人类（和其他哺乳动物）学习中发挥着关键作用，并且会受到衰老或退化过程的影响，例如在阿尔茨海默病中\[21, 22\]。

模式分离和模式完成的示意图如图 3a 所示。模式完成允许通过先前存储的表示来“完成”不完整的表示。模式分离是唯一且不重叠（正交）地表示和存储相似表示的过程。这种信息歧视的生物学意义在于，新信息不会覆盖以前存储的类似信息。覆盖会导致灾难性的干扰，并最终导致没有新的学习。

#figimg("3", [海马体模式分离和模式完成的示意图。模式分离提供了相似和重叠信息的独特表示，而模式完成则统一了相似和重叠的表示。 b 海马功能的形式化回路。通过穿孔束的输入是进入海马体的输入路径。 DG：通过异关联网络（通过呈现另一类别的信息来完成一条信息）的 EC 介导活动模式的出现和自组织。 CA3：兴奋性循环连接（12,000 个侧枝/CA3 细胞）介导自联想编码和情景记忆内容的回忆，即在部分信息呈现后完成记忆内容。此外，从 EC 到 CA3（2600 个连接/CA3 单元）的直接投影提供了已知信息的呈现。 Schaffer 侧支循环编码并介导 CA3 活性和 CA1 活性之间的关联（直接来自 EC）。此外，还存在从 CA3 到 DG 的循环连接。 CA1：来自 EC 的直接输入形成新的表示，将其与来自 CA3（比较器函数）的预测表示进行比较。改编自\[21\]], "/figures/ch17_fig03.png", width: 95.3%)

各个海马区的网络拓扑示意图如图 3b 所示。海马齿状回 (DG) 和 CA3 区分别具有模式分离和完成的功能。循环轴突侧支作为模式完成的基础，进而实现自动关联网络\[23\]。具体来说，信息通过穿孔路径从内嗅皮层 (EC) 直接路由到 DG 和 CA3 中的子网络。此外，这些子网络通过它们自己的循环抵押品接收进一步的预测。 CA3 中的网络还从 DG 的颗粒细胞接收有关苔藓纤维的信息。特别是，CA3 中独特的循环网络充当自动关联网络，能够在不完整刺激呈现的背景下完成先前存储的信息。从 DG 到 CA3 的苔藓通路用于在新学习的背景下建立单独的模式表示并减少干扰，而来自 EC 的直接输入可以检索或呈现已知信息。动物实验数据证明齿状回网络对于模式分离是必要的，而 CA3 网络对于模式完成至关重要 \[21\]。最后，CA1 将来自 EC 的新表示与来自 CA3 的预测表示进行比较，并具有比较器功能（参见图 3b \[39\]）。

基于模式分离处理计算模型的理论和基于海马位置细胞重新映射来测量行为结果的实验啮齿动物研究都证实了 DG/CA3 网络在模式分离中发挥着至关重要的作用 \[24\]。人类研究通过功能磁共振成像研究支持了这一发现，该研究测量了对模式分离进行征税的行为范式期间海马区域的活动\[22, 25\]。

该网络功能的进一步特征在于，所表示的网络电路在三维空间中多层布置，以导致计算能力的增加。模式分离功能遵循从 DG 到 CA3 单元的稀疏连接原则（每个 C3 单元 46 个输入）\[9\]。此外，这些网络中的信息存储需要用于增强或减弱突触传递的 LTP（见图 3b）。此外，这些网络表现出显着的容错能力（优雅降级），因为由于丢失组件而导致的错误可以通过分布式表示来补偿。

#h2([3　研究动物和人类的海马功能])

在日常生活中，由于不断变化的环境条件需要连续的助记词处理，对我们的记忆系统提出了很高的要求。如《小节》所示。 2.2，这种功能通过依赖于认知网络的模式完成和模式分离功能在海马体中映射。这些功能减少了记忆与相似事件的概括之间的干扰，从而有助于记忆的形成\[21\]。然而，挑战在于研究这些功能，特别是识别与记忆性能有关的网络依赖机制，如图 1 所示。特别是，阐明海马子场处理在人类模式分离和完成中的作用具有挑战性。

在本节中，我们将展示通过应用针对人类非语义记忆的行为测试可以在多大程度上优化这一点。在这里，我们将首先讨论经典的记忆测试，特别是助记符相似性任务（MST，\[27\]）。我们进一步展示了如何在两种人类海马损伤模型中研究模式分离任务中的行为：首先，遗忘症中选择性 CA1 亚区损伤，其次，患有罕见脑部炎症（LGI1 脑炎）的患者群体中 DG/CA3 亚区优先神经变性。这些自然海马损伤模型有助于检查和理解解剖结构与模式分离性能之间的因果关系。使用感觉刺激而不是物体描述来开发 MST 的替代方案，即视觉感觉记忆任务 (VSMT)，然后结束本节。

经典标准识别测试仅具有两种类型的刺激，即旧刺激和新刺激（参见例如26）。这两种类型的刺激通常称为“重复”（针对旧刺激）和“箔”（针对新刺激）。受计算神经科学概念的启发，出现了记忆子功能的新概念，包括模式分离和完成。人类的行为模式分离通常通过特定的样本匹配任务来测量，其中包括第三种类型的刺激，即所谓的“诱饵”\[21, 22\]。诱饵是与旧刺激相似但不相同的刺激。在适当的时候，参与者现在会得到三种回答可能性，即“旧”、“新”和“相似”。

一个包含诱饵的既定测试是助记符相似性任务（MST，\[27\]，见图 3.1）。该记忆测试包括日常物品的编码阶段和检索阶段（示例参见参考文献\[27\]）。在编码过程中，参与者被要求将这些刺激分类为室内或室外物体。在那个时间点，参与者不知道他们必须在稍后的时间点记住刺激。在回忆过程中，参与者会看到旧的、新的和类似的刺激，并给出相应的三种反应可能性。据推测，这些相似的诱饵会对海马模式分离进行征税，因此正确识别相似的诱饵表明成功的模式分离能力，而将类似的诱饵与其相应的目标混淆将表明对模式完成的偏见。 MST 的优点是使用日常物品，可以应用于神经系统疾病患者和老年参与者。

记忆障碍通常是由神经系统疾病或衰老导致的海马功能损伤引起的\[28, 29\]。在下一节中，目的是展示人类海马体对模式分离的机制贡献，并展示在记忆信息巩固过程中海马体内的神经生物学过程。巩固是指在初始获取（编码）为持久形式后记忆的（依赖于时间的）稳定。为了研究这些受试者，我们研究了选择性海马损伤的记忆受损患者的自然海马损伤模型。

尽管可以使用功能性 MRI 来测试海马的区域神经活动（例如，参见参考文献 \[25\]），但这些研究缺乏有关子场特定计算过程的因果关系的机制方面以及海马结构及其功能的因果作用的信息。因此，我们检查了两种海马损伤模型，其中特定的海马亚区因神经系统疾病而受损，如图5所示。

在研究 I \[38\] 中，短暂性全面遗忘症 (TGA) 作为海马 CA1 神经元选择性破坏的模型。 TGA 的特点是突然的认知缺陷，仅限于急性期的顺行性遗忘，并在 24 小时内恢复。通常，限制在 CA1 区域的局灶性病变可以在 MR 成像中检测到 \[30, 31\]。因此，有人认为 TGA 期间 CA1 的选择性损伤会导致模式分离缺陷。

研究二\[43\]旨在进一步阐明海马亚区对模式分离的因果作用。在这里，研究了极其罕见的患者群体。对 LGI1 抗体呈阳性的炎症性脑病患者进行了检查。这些患者出现边缘（-海马）脑炎，伴有持续性记忆缺陷（所谓的LGI1脑炎；\[32, 33\]），并且海马系统有结构性损伤\[34, 35\]。本研究的目的是调查 DG 和 CA3 的模式分离性能，这些性能主要受 LGI1 脑炎引起的神经炎症变化的影响 \[36, 37\]。该假设表明 DG 和 CA3 亚区内的炎症病变与海马模式分离相关。

海马 CA1 网络在模式分离和识别记忆中的作用。

在这里，我们使用 TGA 作为 CA1 缺陷的自然损伤模型研究了 CA1 神经元在模式分离性能中的关键中继功能 \[38\]。 CA1 内的信息处理的特点是比较双重传入投射——从 EC 通过穿通路径，从 CA3 通过 Schaffer 络脉 \[19, 23, 39\]。 CA1 内这两个预测的整合被认为有助于新皮质长期存储的立即检索和巩固 \[9\]。关于 CA1 神经元对人类模式分离过程的贡献，我们的结果补充了计算模型和实验动物模型中当前开发的概念\[40\]。模式分离功能由 DG 中继和促进，DG 又假设通过从 EC 到 CA3 的神经信号的稀疏编码来去相关重叠记忆\[9\]。为了将助记信息传输到海马外区域，CA3 投射到 CA1 区域，即主要海马输出区域 \[39, 41\]。选择性 CA1 功能障碍导致 DG/CA3 网络到新皮质的分离信息传输受损，导致行为层面的模式分离性能无效 \[38\]。这表明 CA1 本身并不在神经水平上进行模式分离，而是将记忆信息从 DG/CA3 网络中继到新皮质区域。作为对我们研究结果的补充，这一假设适用于模式分离性能对海马 DG 体积的依赖性结果，但与 CA1 体积的相关性较弱 \[38, 43\]。 CA1 体积的识别记忆作用可以通过 CA1 的中心位置概念化为海马回路投影的功能读出。通过测量 LGI1 脑炎的海马体积，我们发现 CA1 的体积是识别记忆的最佳预测因子 \[43\]。 EC 和 CA3 的双重传入投射的整合有助于记忆痕迹的恢复，从而促进环境线索的识别 \[42\]。总之，这些结果证实了 CA1 参与模式分离和识别记忆过程的观点。因此，海马回路对参与海马依赖性记忆形成的新皮质区域的功能读出高度依赖于子网络内的动态。

模式分离中的齿状回网络

理论模型表明，DG 通过将重叠的输入模式转换为不同的、非重叠的表示来执行模式分离\[17, 20\]。汉纳特等人。 \[43\] 有证据表明，与 CA2/3 和 CA1 区域的体积相比，DG 体积是行为模式分离的最佳预测因子。 DG 在模式分离过程中的这种功能模型已通过啮齿类动物的电生理记录得到证实\[24\]。在助记符相似性识别范式中，高分辨率功能磁共振成像已经提供了人类 DG 内类似分离活动的证据 \[25\]。这些结果通过呈现模式分离和 DG 之间的结构-功能关系来补充我们的发现。这些发现也与之前的研究一致，之前的研究表明 DG 的体积越大，与重叠项目的更好区分相关 \[44, 45\]。

总之，我们对神经系统患者的研究结果阐明了人类海马体的作用及其特定子领域对模式分离和记忆巩固的贡献。研究发现，海马 DG 以及完整的 CA1 神经元对于人类的模式分离至关重要。我们还证明，通过 DG 的体积可以最好地预测模式分离，而识别记忆与 CA1 的体积相关性更强。然而，我们还发现，由于仅限于 CA1 神经元的损伤而导致的损伤会损害模式分离性能。这些结果强调并完善了当前关于海马 DG 内海马依赖性记忆处理作为关键“模式分离器”的观点，而 CA1 本质上参与将助记符输出转移到新皮质长期存储。

当信息从短期记忆转移到长期记忆时，海马体发挥着重要作用。原则上，这可以是任何类型的信息。在这里，我们将重点关注分类语义信息和非分类感官非语义信息之间的区别。

在信息处理过程中，原始的感觉信息可能会丰富语义内容：一首诗的单词字母最初只不过是黑白区域的图案。这种感官黑白图案被处理为字母，字母形成单词，单词传递意义。同样，MST 刺激的感官颜色模式（见图 4）在经过处理、解释和识别时也获得了意义。例如，四叶草可能被某些人视为好运的象征。语义内容按层次类别进行组织：四叶草是三叶草类别的一部分，三叶草是植物类别的一部分。

#figimg("4", [助记相似性任务的示意图。四叶草存在于编码和测试阶段；这是“重复”刺激的一个例子。所描绘的编码刺激中不存在油罐；这可能是一个新的刺激，一个“陪衬”。测试阶段显示的海马与编码阶段显示的海马相似但不完全相同；它代表一种“诱惑”刺激。野餐篮也是如此], "/figures/ch17_fig04.png", width: 95.3%)

#figimg("5", [人类海马损伤模型。 a–c 研究 1.a T2 加权和弥散加权磁共振成像 (DWI) 显示 TGA 患者的代表性病变局限于海马 CA1 区。 b 参与研究 1 的 TGA 患者的所有 DWI/T2 病变概述，转移至阿蒙尼斯角解剖模板，显示选择性 CA1 病变\[38\]。 c TGA 患者在所有诱饵相似性水平（黑色）方面均表现出 MST 测量的模式分离性能严重受损。从 TGA 恢复后，相同患者的表现（灰色）与健康对照参与者（白色）相同。 d-f 研究 2 \[43\]。 d T1 加权磁共振成像显示，与因 LGI1 脑炎导致 DG 和 CA3 区体积损失的患者相比，代表性健康对照参与者的海马亚区分割。 e) 与健康对照相比，海马 DG 体积越大，则预测患者（全圆）的 MST 测量的模式分离性能越好。 f) 海马 DG 和 CA3 体积减少的患者表现出模式分离性能从高相似性到低相似性的显着逐渐增加。然而，健康对照组在从高度相似的诱饵到与目标相似度较低的诱饵的模式分离方面表现出明显更好的性能。 \* p \< 0.05, \*\* p \< 0.01], "/figures/ch17_fig05.png", width: 95.3%)

当存在这样的语义内容时，输入的原始感觉形式就失去了重要性；记忆这些信息更多地基于较高的表征而不是较低的表征\[46\]。然而，与此类语义刺激相关的含义的确切数量和内容可能因人而异。花匠在看到四叶草的照片时可能会联想到与兔子饲养员完全不同的事物。这导致了保留性能的巨大变化，而这种变化不受实验者的控制。

这里我们选择非语义的感官信息。此类信息显示的行为特征与已知的语义信息相同\[47\]。因此，它可以作为海马体通常处理的信息类型的示例。由于没有以不同的层次分类结构组织语义信息，因此它消除了由于关联的数量、类型和链接不同而导致的保留性能差异。此外，在类别刺激下，相似性判断也会受到多种无法控制的影响。动物学家可能会与外行人不同地判断两个海马描述的相似性。基本海马功能的第一个尝试性神经形态模型不应该处理作用于两个刺激的感知相似性的高级表征。这是考虑感官刺激的主要原因。

第二个也是同样重要的原因是通过混合感官刺激来对相似性进行参数控制而不丧失有效性。可以混合感官刺激以创建具有任何所需相似程度的中间刺激。这对于确定模式完成和分离大小的研究特别重要，并且不能使用 MST 提供的分类刺激来完成。人们无法将四叶草的图片与油罐的图片混合起来，以获得介于四叶草和油罐之间并且可以可靠识别的物体的图片。

感觉记忆通常有两种形式。例如，Cowan \[48\] 描述了短听觉存储和长听觉存储，短听觉存储将信息保留长达 300 毫秒，而长听觉存储将听觉信息保留至少几秒钟。请注意，所谓的长存储的生命周期对应于经典短期记忆的生命周期。然而，有充分的证据表明，感觉信息可以存储更长时间，与长期记忆的经典发现相似（有关综述，请参见参考文献\[49\]）。换句话说，在经典的记忆实验中没有理由不使用感觉刺激；至于伴随模式分离和完成概念而来的新范式，感觉刺激提供了相似性参数控制的优势。

视觉感觉记忆任务 (VSMT) 以类似于 MST 的方式评估模式分离和完成，使用感觉刺激而不是对象的描述。此外，它还进行了与 MST 作者提出的分析不同的分析：它不是减去 3 × 3 响应矩阵的某些条目，而是根据经典高斯信号检测理论进行分析 \[50\]。高斯 SDT 假设监控量（在我们的案例中为熟悉度）在决策轴上呈正态分布，不同刺激类别（箔、诱饵、重复）具有相同的标准差。只是手段不同，重复的熟悉度最高，而衬托的熟悉度最低。针对特定响应的决策（在我们的例子中是“旧”、“相似”或“新”）是根据该决策轴上的标准做出的。具有一定熟悉度的刺激类别（诱饵、重复）与具有最低熟悉度的刺激类别（箔）的分布平均值之间的差异是所谓敏感性（d'）的度量。量化诱饵与其各自目标的物理相关性的可能性允许在一方面的物理相关性和另一方面以 d’ 表示的心理相似性之间建立心理物理关系。

图 6a 显示了 VSMT 中使用的刺激的两个示例，第二个示例是第一个示例的诱饵。刺激由灰度视觉粉红噪声组成，即具有 1/f 空间频率分布的视觉噪声。粉红噪声的使用受到以下发现的启发：自然图像显示空间频率的 1/f 分布，并且皮质细胞恰好适应这种空间频率分布 \[51\]。然后，该粉红噪声受到高斯包络的影响，平滑刺激边界处噪声的灰度变化，并将它们最显着地保留在刺激的中心。该措施应防止基于刺激边界处出现的视觉伪影来记忆策略。

#figimg("6", [视觉感觉记忆任务 (VSMT)：VSMT 的两个刺激示例。下刺激对上刺激的诱惑：两个刺激的灰度值的物理相关性是r^2 = 0.69，即两个刺激之一的灰度值方差的69%是由于另一个刺激的灰度值的方差造成的。 b 诱饵 (r \< 1) 和目标 (r = 1) 的灵敏度作为诱饵-目标相关性的函数。如果后者表示为四次相关（r^4），则测量的灵敏度接近线性关系。 c VSMT 的示例性行为结果。随着诱饵和目标之间的相关性增加，响应“新”的频率降低，而响应“旧”的频率增加。响应“相似”的频率遵循非单调过程，在大约 r^4 = 0.5 处增加到最大值，然后减少。这些结果的对称性表明，粉红噪声刺激的物理灰度值的四次相关性可以很好地预测心理相似性，以灵敏度值 d’ 表示], "/figures/ch17_fig06.png", width: 95.3%)

分析以 d' 值表示的诱饵和目标灵敏度作为物理诱饵-目标相关性的函数，我们发现了一个心理物理定律，它将灵敏度与诱饵和目标灰度值的四次相关性联系起来：d' ∝ r_LT^4，其中 r_LT 是诱饵和目标的相关性。图 6b 说明了两种不同混合算法（称为混合和像素替换）的结果。图6c示出了示例性行为数据，其中已经选择了诱饵相关性，使得它们在四次相关轴上等距分布以获得等距敏感性。

当使用感觉刺激时，可以根据熟悉度判断来定量检查模式分离的过程，即相似刺激之间的区分。然而，为了测试模式的完整性，需要一个识别指标。这可以通过让参与者命名刺激来实现：如果通过说出其名称来识别模式，则可以验证是否完成了片段模式。

因此，我们测试了参与者学习感官刺激名称并在学习后立即和一周后正确识别它们的能力。图 7 显示了学习后和一周后的命名性能。命名表现是针对“命中”（即试验）和“未命中”（即试验）计算的，其中参与者正确地将刺激识别为目标，即试验中，参与者声称（旧）刺激是新的，但仍被要求猜测名称。显然，命中的命名性能优于未命中的命名性能，但仍远高于未命中的机会水平。最重要的是，命名性能在一周后并没有大幅下降。

#figimg("7", [学习后（测试 1）和一周后（测试 2）立即命名感官刺激的表现。命名性能是针对命中和未命中独立建立的], "/figures/ch17_fig07.png", width: 95.3%)

后面的数据说明，感觉刺激可以用来测试短期记忆向长期记忆的转变，这是海马体在人类记忆中的主要作用。由于缺乏高级语义表示的影响，并且具有构建具有任何所需相似程度的刺激的可能性的额外优势，它们提供了直接比较海马体神经形态模型与人类行为表现的绝佳机会。

#h2([4　神经形态研究途径])

在上一小节中，我们展示了模式完成和模式分离对于记忆形成的特殊重要性及其对大脑高级认知功能的重要性。为了在神经形态系统中模拟这些功能，与细胞学习范式的桥梁非常重要。特别是，这需要以通过本地构建块确保全局功能的方式重建细胞学习和网络架构。本小节将介绍一种可能的方法，特别使用忆阻器件。基于赫布学习理论，我们将展示如何将该理论应用于忆阻器件，以及如何使用它来构建能够模拟海马学习论坛的网络架构。

早在 1949 年，心理学家唐纳德·赫布就怀疑局部神经元活动与突触连接变化之间存在时间关系。今天，这种关系被称为赫布学习规则，其内容如下\[52\]：“当细胞 A 的轴突足够接近以刺激细胞 B 或重复或持续地参与激发它时，一个或两个细胞中会发生一些生长过程或代谢变化，从而使 A 作为激发 B 的细胞之一的效率增加。”现在，这句话经常更简单地说：“一起放电的神经元连接在一起。”因此，信号的时间相关性决定了突触连接的加强。从最初的意义上来说，这仅包括学习过程，类似的规则也适用于忘却。 Stent 在 1973 年对此进行了扩展，内容如下：“当突触后神经元活跃的同时，神经连接不活跃，神经连接就会减弱，或者如果它们活跃，神经连接也会减弱，但始终无法使突触后细胞激发动作电位”\[53\]。

虽然赫布的学习规则为细胞学习机制提供了直观的方法，但正式的定量模型描述需要数学方法。以下参考文献。 \[54\]，这可以通过突触可塑性的特征来获得。如上所述，突触可塑性的一个基本特征是输入特异性。这意味着前神经元 $omega_(i j)$ 和后神经元 $j$ 之间突触权重 $i$ 的变化仅取决于局部变量，因此仅取决于突触位点可用的信息。这可以用数学公式表示如下\[54\]：

#eqblock("1", $frac(d omega_(i j), d t) = F (omega_(i j) \, A_j \, A_i)$)

这里，突触前和突触后活动 $A_j$ 或 $A_i$ 由电压相关函数 $A_(i \( j \)) = g (u_(i (j)))$ 给出，其中 $F \( omega_(i j) \, A_j \, A_i \)$ 是一个依赖于学习过程的函数，我们将在接下来更详细地指定。细胞学习的一个重要特性是协作性。这意味着当神经元同时活跃时，突触权重会发生变化。这允许函数 $F \( omega_(i j) \, A_j \, A_i \)$ 的简单 ansatz：

#eqblock("2", $F (omega_(i j) \, A_j \, A_i) = alpha A_j dot.op A_i$)

,

其中α是一个正常数（α \> 0），称为学习率。然而，使 α 与权重相关是有用的，这样就可以排除无限的权重增长：

#eqblock("3", $alpha (omega_(i j)) = gamma dot.op (1 - omega_(i j))$)

由于 $gamma$ 是正常数，并且如果 $omega_(i j)$ 在 0 和 1 之间归一化，则获得权重饱和度。细胞学习的第三个重要属性是关联性。这使得本地学习规则可以从细胞级别转移到多维网络级别\[54\]。此外，竞争考虑了共享突触资源的限制，这导致权重只能以牺牲其他突触权重为代价来增长。实现竞争的一种常用且简单的可能性是用于后神经元激活的自适应阈值电压（或有时称为滑动阈值）\[54, 55\]。

神经形态电子学本质上涉及电路和系统中生物信息处理的实现\[1\]。因此，通过电子设备模拟突触可塑性是神经回路硬件实现的一个重要方面。在这种背景下，忆阻器件近年来显示出其潜力，并越来越多地用作人工神经网络中突触的替代品\[2\]。接下来，我们将展示如何使用赫布学习理论\[56\]来描述它们。然而，首先给出忆阻器件概念的简短正式介绍。

#figimg("8", [用忆阻器件模拟突触可塑性：用于模拟突触功能的忆阻器件的示意图。忆阻层中原子结构的变化导致器件电阻值的变化。 b 长时程增强 (LTP) 的模拟：诱导 LTP 后，根据前神经元的活动，突触后电位 (PSP) 的去极化会持续增加。这可以通过忆阻器件内丝状导电结构的分叉来再现。 （改编自\[56\]）], "/figures/ch17_fig08.png", width: 95.3%)

在最简单的形式中，忆阻器件（也称为忆阻器）由金属绝缘体金属结构组成，如图 8a 所示。绝缘体是忆阻层，在施加电压时会改变其电阻。因此，该器件对电信号具有记忆效应，这也解释了记忆电阻的名称。忆阻器件的想法可以追溯到 Leon Chua，他首先在数学理论中正式描述了电子设备的类别 \[57\]。根据 Chua 的研究，忆阻器件的电流-电压特性（I-V 曲线）可以通过以下一组微分方程来描述：

#eqblock("4", $I = G (x \, V \, t) dot.op V upright(w i t h) frac(d x, d t) = f (x \, V \, t) \,$)

其中 x 称为状态变量，范围在 0 到 1 之间，而 f(x,V,t) 是描述外部电压刺激下状态动态的函数。电导 $G (x \, V \, t)$ 称为磁感，可以通过 \[58\] 链接到状态变量

#eqblock("5", $G = x dot.op G_(o n) + (1 - x) dot.op G_(o f f) .$)

这里 $G_(o n)$ 和 $G_(o f f)$ 分别是器件的最大和最小电导。 2007 年，HP 实验室的科学家将 Chua 在 20 世纪 70 年代提出的这一理论与电阻材料的电阻开关特性联系起来 \[59\]。在此类材料中，局部原子构型的变化会导致器件电阻的变化\[2\]。因此，函数 f(x,V,t) 描述了忆阻层内电压驱动的原子重组\[59\]。

使用忆阻器件模拟突触可塑性如图 8b 所示。当施加高电压时，忆阻层内的原子构型会发生变化。此处显示的是金属原子注入绝缘忆阻层，在器件的两个电极之间构建金属桥。这会导致器件电阻发生永久性变化，并可以模拟长时程增强 (LTP)。此外，通过施加足够的负电压，金属桥可以被破坏。这会再次增加忆阻器件的电阻，这可以被识别为长期抑制（LTD）。忆阻器件的一个特殊属性是它们还具有逐渐的电阻变化，这可以用来模拟赫布的学习。因此，利用赫布学习理论和忆阻器方程，可以确定以下关系：

#eqblock("6", $frac(d omega_(i j), d t) arrow.r frac(d x_(i j), d t) = 1 / G_(upright("on")) - G_(upright("off")) frac(d G_(i j), d t) = f (x_(i j) \, g (u_(i j)) \, t)$)

因此，可以通过忆阻器件中的电压驱动电阻切换机制来模拟突触可塑性。这里，$f (x_(i j) \, g (u_(i j)) \, t)$ 表示电压相关函数，描述忆阻器件上的电压曲线。结果表明，对于忆阻器件，该方程可以用逻辑方程 \[60\] 来识别：

#eqblock("7", $f (x_(i j) \, g (u_(i j)) \, t) = beta (x_(i j) \, g (u_(i j)) \, t) x_(i j) (t) (1 - x_(i j))$)

值得注意的是，该方程具有与状态和电压相关的学习率 $beta$，因此与正常的逻辑回归不同。这考虑到了忆阻器件的特殊属性，其功能机制通常基于离子过程并具有阈值属性。因此，器件电阻的变化取决于电压刺激的持续时间和幅度，以及当前的电阻状态\[60\]。虽然 $beta$ 的具体形式取决于忆阻器件的类型及其物理特性，但已经可以在抽象（描述性）层面做出一些重要的陈述：（i）在最简单的情况下，电压函数 $g (u_(i j))$ 可以由忆阻器件上的电压降来表示，即通过电压在一个电极上保持恒定电势$u_j$ 在相反的电极处。 (ii) 根据参考文献\[60\]，学习率线性依赖于状态变量($beta = gamma x_(i j) u_j$)，因此在Hebbian学习理论框架下模拟突触学习过程的忆阻状态变化可以概括为：

#eqblock("8", $frac(d x_(i j), d t) = gamma \( 1 - x_(i j) \) x_(i j)^2 dot.op u_j$)

因此，我们在赫布学习理论的框架内有了一个忆阻器件的紧凑模型。图 9a 显示了使用该模型在 1 V 和 -1 V 之间扫描电压 $u_j$ 所获得的 I-V 曲线（见箭头）。其中，状态相关学习率$beta (u_j)$（红色曲线）与状态无关学习率$beta (x_(i j) \, u_j)$（黑色曲线）进行比较。可以看出，通过考虑学习率中的状态变量，得到置位过程（正电压时）和重置过程（负电压时）之间的不对称性。此外，状态变量依赖特性导致更强的非线性。为了更好的可视化，状态变量$x$的变化如图9b所示，函数$f$如图9c所示。人们可以看到，随着电压变化的时间进程，状态相关学习率（黑色曲线）的非线性行为明显更强，这与真实忆阻器件的阈值行为一致。 \[4\] 显示了如何通过为 $beta (x_(i j) \, g (u_(i j)) \, t)$ 选择合适的表示来使该模型适应实际设备特性。然而，在下文中，我们将更详细地讨论该模型的生物学合理性，并展示如何使用它来重现突触可塑性。

#figimg("9", [忆阻器件的现象学模型，具有状态相关学习率 $beta (u_j)$ （红色曲线）和状态无关学习率 $beta (x_(i j) \, u_j)$ （黑色曲线）。 a 1 V 和 -1 V 之间电压扫描的 I-V 曲线。 b 相应状态变量的变化。 (c) 所使用的两个函数的比较], "/figures/ch17_fig09.png", width: 95.3%)

为了证明忆阻赫布学习模型的生物学合理性，我们将遵循参考文献\[6\]并首先考虑LTP和LTD的仿真。为此，首先模拟电压钳方法并与从海马 CA1 神经元获得的生理数据进行比较。忆阻学习模型获得的结果如图10所示。为此，突触后电位被用作恒定电压偏移（$u_j = V_(p o s t)$），同时电压脉冲序列被施加到前神经元侧（参见图10a）。如图 10b 所示，这导致忆阻器件的电阻状态根据突触后偏移 $V_(p o s t)$ 进行设置或重置。这里，$u_(s e t)$代表改变器件状态的临界电压。因此，突触后电位决定了忆阻细胞的电阻是增加（模拟LTD）还是减少（模拟LTD），与\[61\]的生理数据非常一致，如图9c所示。

#figimg("10", [使用忆阻学习模型模拟电压钳法测量长时程增强和长时程抑制。 a 忆阻器件上电压函数的示意图。 b 在模拟中，突触后接触用作电压偏移，同时电压施加到突触前连接。 u_set描述了忆阻器件所需的设置电压。 c 与来自 CA1 区域海马神经元的数据相比，模型获得的电阻值变化作为突触后电压的函数（实线）。 （改编自\[6\]）], "/figures/ch17_fig10.png", width: 95.3%)

突触学习的一个重要特性是突触前侧与突触后侧的神经元活动之间的时间相关性。在这种情况下，尖峰神经网络（SNN）已被证明可以很好地模拟生物神经网络中的信息处理。 SNN 中信息编码的核心组件由网络神经元提供，其活动以尖峰模式（电压脉冲序列）进行编码。刺激的强度被转化为许多尖峰。因此，采用全有或全无原则，这意味着如果输入刺激（可以用电流 $I_(i n)$ 表示）使突触后电位 $u_j$ 去极化到超过临界阈值 $theta_(t h r e s)$，则会生成短电压脉冲（尖峰）。根据刺激强度，会产生更多或更少的尖峰。因此，神经元的高活动可以通过大量尖峰来识别，即与仅产生几个尖峰的弱输入电流相比具有更高的频率。从数学上讲，这可以在泄漏积分和激发神经元模型的框架内非常优雅地表示，该模型通常由以下方程给出：

#eqblock("9", $frac(d u_j, d t) = F (u_j) + delta dot.op I_(i n) (t)$)

这里 $F (u_j)$ 是描述电压积分的函数，必须更详细地定义，而 $delta$ 是常数。对于 $F (u_j)$ 的确定有几种可能性，\[54\] 给出了一个很好的概述。在此考虑的背景下，我们使用由以下表达式指定的二次泄漏积分激发 (QIF) 神经元模型：

#eqblock("10", $C frac(d u_j, d t) = g_L (u_j - u_r) (u_j - u_c) + I_(i n) (t)$)

,

其中 $g_L$ 是具有每电压维度电导率的常数，$C$ 是膜电容，$u_r$ 是静息电位，$u_c$ 是神经元自感应尖峰的阈值电位。 QIF 神经元模型生成的电压曲线 $u_j \( t \)$ 的示意图如图 11a 所示。在这里，一旦 $u_j$ 超过阈值 $theta_(t h r e s)$}，来自神经元 A 或 B（橙色或黑色）的尖峰信号总是会传输到网络。在参考文献6中使用的模型中，神经元模型也以这样的方式扩展：当图11a中描绘的两个神经元的小网络中的一个神经元出现尖峰时，相应的另一个神经元的当前值用于偏移电位$V_(p o s t)$。然后，可以根据另一个神经元的相应值 $u_j (t)$ 增加 (LTP) 或减少 (LTD) 突触权重。

#figimg("11", [尖峰时间依赖性可塑性 (SDTP) 的仿真。 a 用于模拟 STDP 的两个泄漏积分和激发神经元网络的示意图和时间过程。当一个神经元放电时，另一个神经元各自的电压值用于改变耦合两个神经元的忆阻器件的电阻状态（由灰色箭头表示）。这里 u_t 描述了设置和重置忆阻器件之间的阈值 b 示意性表示 STDP 描述的尖峰顺序以及通过模型（红线）获得的 SDTP 曲线与测量数据（点）的比较。 c 尖峰顺序对尖峰对频率的依赖性。实线是模拟结果，而点是真实神经元的测量值。在右图中，忆阻器件的模型通过泄漏率进行了扩展，这导致了低频下更好的匹配。 （该图改编自\[6\]）], "/figures/ch17_fig11.png", width: 95.3%)

正如已经提到的，尖峰的时间顺序与 SNN 相关。在这种情况下，一个重要的学习模式是尖峰时间依赖性可塑性（STDP），如图 11b 所示。 STDP 是赫布学习的一种非对称形式，允许无向神经元网络中存在因果关系。它指定如果前神经元在后神经元之前活跃则突触连接强度增强（增强），如果后神经元在前神经元之前活跃则突触连接强度降低（抑制）（参见图11b）。如果选择神经元 A 作为前神经元，选择神经元 B 作为后神经元，则可以使用忆阻 Hebbian 学习规则在该网络中模拟 SDTP，如图 11b 所示。这里，模型的参数被调整以显示与 Bi 和 Poo 的实验数据良好的一致性\[61\]。然而，导致网络中单向连接的 STDP 时间顺序对于整个频率范围无效。对于频率高于 40 Hz 的尖峰模式，来自突触前和突触后神经元的尖峰的时间顺序被取消，如图 11c 所示的皮质锥体神经元示例（红色和蓝色数据点）\[62\]。为了在模型中重现这种行为，选择尖峰序列（A 和 B）之间的固定时间延迟 $plus.minus 10$ ms，以便各个尖峰配对彼此保持恒定。因此，参考文献\[6\]考虑了两种情况：(i)电阻状态在两个后续电压脉冲之间保持恒定，(ii)由于离子忆阻器件中常见的连续复位机制，电阻值在这些脉冲之间增加\[4\]。结果，图 11c（红色和蓝色曲线）表明，在模型中可以很好地模拟不对称和对称行为之间的过渡。后者与网络中双向连接的形成尤其相关，我们将在下一章中看到。此外，可以说，器件电阻状态的低且自主重置可改善低于 10 Hz 的低频下的匹配。

生物网络中的学习和记忆形成与网络拓扑密切相关\[63\]。因此，单个神经元之间的连接决定了网络如何响应外部刺激以及如何处理信息。在机器学习中，拓扑以神经元层的形式固定，层之间的连接由训练过程决定，而在生物神经网络中，拓扑的很大一部分是由学习过程本身形成的。在此过程中，以前不存在的网络之间形成了连接，因此网络随着其任务而增长。

在电子电路中模拟不断增长的网络很难在硬件中实现，但全对全连接网络（即每个神经元都与其他神经元连接的网络）提供了一个简单的机会，可以更进一步地研究生物网络拓扑的发展。一个很好的例子是海马体的 DG 和 CA3 区域，它们充当上述基本任务模式完成和模式分离的生物角色模型。这被认为是联想记忆的基础，其特点是输入信息按顺序且彼此独立地存储。因此，即使仅部分呈现，也可以检索和恢复存储的信息。在海马体的网络拓扑中，可以为此目的识别 DG 和 CA3 区域中的循环连接，形成自动关联网络。这可以通过全对全网络来很好地建模\[6\]。

参考文献的忆阻网络模型。 \[6\]以全对全网络的形式模拟这两个关键功能，即顺序学习和模式完成，如图12所示。因此，使用忆阻学习模型，并以两种不同的方式将外部信息呈现给网络：（i）并行应用视觉模式的各个像素，（ii）顺序应用视觉模式的各个像素。为了更好地解释，图12a示出了示意图。这两种情况下获得的连接矩阵分别如图 12b 和 c 所示，用于模式完成和顺序学习。对于模式补全，结果表明，使用忆阻学习模型，在较高频率下双向连接性会增加，这可以通过图 12c 中所示的行为来解释。单向连接模式是学习过程中顺序模式呈现情况下的结果（见图12c）。

#figimg("12", [海马结构的忆阻网络模型，用于模拟全对全网络背景下的模式完成和顺序学习。 a 测试模式和网络拓扑。模式呈现给网络的方式产生了不同的网络拓扑。 b 在模式完成的情况下（模式A和A'）学习不同重复频率后的网络连接矩阵。 c 保留连接矩阵，以便在学习期间顺序创建测试图案的像素。 （改编自\[6\]）], "/figures/ch17_fig12.png", width: 95.3%)

这允许根据输入数据的呈现来塑造网络的拓扑。后者对于生物网络中的学习特别重要，因为它允许依赖于经验的学习，即取决于信息的呈现方式（已经获得的经验）、网络的拓扑以及神经网络的功能的变化。因此，存储器可以塑造系统的性能。这是与情景记忆相关的一个重要特征，其中事件按时间顺序联系起来。

#h2([注释])

#nlist(([1.CA：阿蒙尼斯角。],
  [2.谢弗抵押品。],))

#h2([参考文献])

#reflist(([Mead, C., Ismail, M.: (eds.): Analog VLSI Implementation of Neural Systems, vol. 80. Springer Science & Business Media (1989)],
  [Ielmini, D., Ambrogio, S.: Emerging neuromorphic devices. Nanotechnology 31(9), 092001 (2019)],
  [Adam, G.C., Khiat, A., Prodromakis, T.: Challenges hindering memristive neuromorphic hardware from going mainstream. Nat. Commun. 9, 5267 (2018)],
  [Hansen, M., Zahari, F., Ziegler, M., Kohlstedt, H.: Double-Barrier memristive devices for unsupervised learning and pattern recognition. Front. Neurosci. 11 (2017)],
  [Waser, R., Wuttig, M.: Memristive Phenomena - from fundamental physics to neuromorphic computing: Lecture Notes: Spring School organized by Peter Grünberg Institute, Forschungszentrum Jülich and Physics Institutes, RWTH Aachen University, Jülich Aachen Research Alliance, Section Fundamentals of Future Information Technology (JARA-FIT): in collaboration with universities, research institutes and industry (Forschungszentrum Jülich, Zentralbibliothek) (2016)],
  [Diederich, N., Bartsch, T., Kohlstedt, H., Ziegler, M.: A memristive plasticity model of voltage-based STDP suitable for recurrent bidirectional neural networks in the hippocampus. Sci. Rep. 8, 9367 (2018)],
  [Kandel, E.C., Schwartz J.H., Jessell T.M.: Principles of Neuronal Science, 3rd edn. Elsevier Science Publishing, Amsterdam (1991)],
  [Andersen, P., Morris, R., Amaral, D., Bliss, T., O’Keefe, J., (eds.): The Hippocampus Book. Oxford University Press (2006)],
  [Rolls, E.T.: The mechanisms for pattern completion and pattern separation in the hippocampus. Front Syst. Neurosci. 7, 74 (2013)],
  [Bliss, T., Schoepfer, R.: Neuroscience. Controlling the ups and downs of synaptic strength, Science 304, 973 (2004)],
  [Whitlock, J.R., Heynen, A.J., Shuler, M.G., Bear, M.F.: Learning induces long-term potentiation in the hippocampus. Science 313, 1093 (2006)],
  [Bliss, T., Collingridge, G., Morris, R.: Long-Term Potentiation Enhancing Neuroscience for 30 Years. Oxford University Press, New York (2004)],
  [Larson, J., Lynch, G.: Role of N-methyl-D-aspartate receptors in the induction of synaptic potentiation by burst stimulation patterned after the hippocampal 0-rhythm. Brain Res. 441, 111 (1988)],
  [Pastalkova, E., Serrano, P., Pinkhasova, D., Wallace, E., Fenton, A.A., Sacktor, T.C.: Storage of spatial information by the maintenance mechanism of LTP. Science 313, 1141 (2006)],
  [Bartsch, T., Schonfeld, R., Muller, F.J., Alfke, K., Leplow, B., Aldenhoff, J., Deuschl, G., Koch, J.M.: Focal lesions of human hippocampal CA1 neurons in transient global amnesia impair place memory. Science 328, 1412–1415 (2010)],
  [Squire, L.R., Zola, S.M.: Structure and function of declarative and nondeclarative memory systems. Proc. Natl. Acad. Sci. U. S. A. 93, 13515–13522 (1996)],
  [McClelland, J.L., McNaughton, B.L., O’Reilly, R.C.: Why there are complementary learning systems in the hippocampus and neocortex: insights from the successes and failures of connectionist models of learning and memory. Psychol. Rev. 102, 419–457 (1995)],
  [Scoville, W.B., Milner, B.: Loss of recent memory after bilateral hippocampal lesions. J. Neurol. Neurosurg. Psychiatry 20, 11–21 (1957)],
  [O’Reilly, R.C., McClelland, J.L.: Hippocampal conjunctive encoding, storage, and recall: avoiding a trade-off. Hippocampus 4, 661–682 (1994)],
  [Marr, D.: Simple memory: a theory for archicortex. Philos. Trans. R. Soc. B Biol. Sci. 262, 23 (1971)],
  [Yassa, M.A., Stark, C.E.: Pattern separation in the hippocampus. Trends Neurosci 34(10), 515–525 (2011)],
  [Bakker, C.B., Kirwan, M.M., Stark, C.E.: Pattern separation in the human hippocampal CA3 and dentate gyrus. Science 319, 1640 (2008)],
  [Lisman, J.E.: Relating hippocampal circuitry to function: recall of memory sequences by reciprocal dentate-CA3 interactions. Neuron 22, 233 (1999)],
  [Leutgeb, J.K., Leutgeb, S., Moser, M.-B., Moser, E.I.: Pattern separation in the dentate gyrus and CA3 of the Hippocampus. Science 315, 961 (2007)],
  [Berron, D., Schütze, H., Maass, A., Cardenas-Blanco, A., Kuijf, H.J., Kumaran, D., Düzel, E.: Strong evidence for pattern separation in human dentate gyrus. J. Neurosci. 36, 7569–7579 (2016)],
  [Strong, M.H., Strong, E.K.: The nature of recognition memory and of the localization of recognitions. Am. J. Psychol. 27(3), 341–362 (1916)],
  [Stark, S.M., Stevenson, R., Wu, C., Rutledge, S., Stark, C.E.L.: Stability of age-related deficits in the mnemonic similarity task across task variations. Behav. Neurosci. 129(3), 257–68 (2015)],
  [Bartsch, T., Wulff, P.: The hippocampus in aging and disease: from plasticity to vulnerability. Neuroscience 309, 1–16 (2015)],
  [Small, S.A., Schobel, S.A., Buxton, R.B., Witter, M.P., Barnes, C.A.: A pathophysiological framework of hippocampal dysfunction in ageing and disease. Nat Rev Neurosci 12, 585–601 (2011)],
  [Bartsch, T., Alfke, K., Deuschl, G., Jansen, O.: Evolution of hippocampal CA-1 diffusion lesions in transient global amnesia. Ann. Neurol. 62, 475–480 (2007)],
  [Bartsch, T., Alfke, K., Stingele, R., Rohr, A., Freitag-Wolf, S., Jansen, O., Deuschl, G.: Selective affection of hippocampal CA-1 neurons in patients with transient global amnesia without long-term sequelae. Brain 129, 2874–2884 (2006)],
  [Bettcher, B.M., et al.: More than memory impairment in voltage-gated potassium channel complex encephalopathy. Eur. J. Neurol. 21, 1301–1310 (2014)],
  [Butler, C.R., Miller, T.D., Kaur, M., Baker, I.W.S., Boothroyd, G.D., Illman, N.A., Rosenthal, C.R., Vincent, A., Buckley, C.J.: Persistent anterograde amnesia following limbic encephalitis associated with antibodies to the voltage-gated potassium channel complex. J. Neurol. Neurosurg. Psychiatry 85, 387–391 (2014)],
  [Irani, S.R., Michell, A.W., Lang, B., Pettingill, P., Waters, P., Johnson, M.R., Schott, J.M., Armstrong, R.J.E., S Zagami, A., Bleasel, A.F., Somerville, E.R., Smith, S.M.J., Vincent, A.: Faciobrachial dystonic seizures precede Lgi1 antibody limbic encephalitis. Ann. Neurol. 69 (2011)],
  [Malter, M.P., Frisch, C., Schoene-Bake, J.-C., Helmstaedter, C., Wandinger, K.-P., Stoecker, W., Urbach, H., Surges, R., Elger, C.E., Vincent, A., Bien, C.G.: Outcome of limbic encephalitis with VGKC-complex antibodies. Relation to antigenic specificity. J. Neurol. 261, 1695–1705 (2014)],
  [Finke, C., Prüss, H., Heine, J., Reuter, S., Kopp, U.A., Wegner, F., Then Bergh, F., Koch, S., Jansen, O., Münte, T., Deuschl, G., Ruprecht, K., Stöcker, W., Wandinger, K.-P., Paul, F., Bartsch, T.: Evaluation of cognitive deficits and structural hippocampal damage in encephalitis with leucine-rich, glioma-inactivated 1 antibodies. JAMA Neurol. 74, 5059 (2017)],
  [Miller, T.D., Chong, T.T., Aimola Davies, A.M., Ng, T.W.C., Johnson, M.R., Irani, S.R., Vincent, A., Husain, M., Jacob, S., Maddison, P., Kennard, C., Gowland, P.A., Rosenthal, C.R.: Focal CA3 hippocampal subfield atrophy following LGI1 VGKC-complex antibody limbic encephalitis. Brain 140, 1212–1219 (2017)],
  [Hanert, A., Pedersen, A., Bartsch, T.: Transient hippocampal CA1 lesions in humans impair pattern separation performance. Hippocampus (2019)],
  [Knierim, J.J., Neunuebel, J.P.: Tracking the flow of hippocampal computation: pattern separation, pattern completion, and attractor dynamics. Neurobiol. Learn. Mem. 129, 38–49 (2016)],
  [O’Reilly, R.C., Rudy, J.W.: Computational principles of learning in the neocortex and hippocampus. Hippocampus 10(4), 389–397 (2000)],
  [Insausti, R., Amaral, D.G.: Hippocampal formation. In: Paxinos, G., (ed.), The Human Nervous System, pp. 871–914. Elsevier (2004)],
  [Hasselmo, M.E., Eichenbaum, H.: Hippocampal mechanisms for the context-dependent retrieval of episodes. Neural Netw. 18, 1172–1190 (2005)],
  [Hanert, A., Rave, J., Granert, O., Ziegler, M., Pedersen, A., Born, J., Finke, C., Bartsch, T.: Hippocampal dentate gyrus atrophy predicts pattern separation impairment in patients with LGI1 encephalitis. Neuroscience 400, 120–131 (2019)],
  [Dillon, S., Tsivos, D., Knight, M.J., McCann, B., Pennington, C.M., Shiel, A.I., Conway, M.E., Newson, M.A., Kauppinen, R.A., Coulthard, E.J.: The impact of ageing reveals distinct roles for human dentate gyrus and CA3 in pattern separation and object recognition memory. Sci. Rep. 7 (2017)],
  [Doxey, C.R., Kirwan, C.B.: Structural and functional correlates of behavioral pattern separation in the hippocampus and medial temporal lobe. Hippocampus 25, 524–533 (2015)],
  [Craik, F.I.M., Tulving, E.: Depths of processing and the retention of words in episodic memory. J. Exp. Psychol. Gen. 104, 268–294 (1975)],
  [Kaernbach, C.: The memory of noise. Exp. Psychol. 51(4), 240–248 (2004)],
  [Cowan, N.: On short and long auditory stores. Psychol. Bull. 96, 341–370 (1984)],
  [Winkler, I., Cowan, N.: From sensory to long-term memory: evidence from auditory memory reactivation studies. Exper. Psychol. 52(1), 3–20 (2005)],
  [Green, D.M., Swets, J.A.: Signal Detection Theory and Psychophysics. John Wiley, New York (1966)],
  [Field, D.J.: Relations between the statistics of natural images and the response properties of cortical cells. J. Opt. Soc. Am. A 4(12), 2379–2394 (1987)],
  [Hebb, D.O.: The Organization of Behavior: A Neuropsychological Theory, vol. 11. \[print.\]. Wiley, New York (1974)],
  [Stent, G.S.: A physiological mechanism for Hebb’s postulate of learning. Proc. Natl. Acad. Sci. 70(4), 997 (1973). https:\/\/doi.org/10.1073/pnas.70.4.997],
  [Gerstner, W., Kistler, W.M., Naud, R., Paninski, L.: Neuronal Dynamics: From Single Neurons to Networks and Models of Cognition. Cambridge University Press, Cambridge (2014)],
  [Bienenstock, E.L., Cooper, L.N., Munro, P.W.: Theory for the development of neuron selectivity: orientation specificity and binocular interaction in visual cortex. J. Neurosci. 2(1), 32 (1982). https:\/\/doi.org/10.1523/JNEUROSCI.02-01-00032.1982],
  [Ziegler, M., Wenger, C., Chicca, E., Kohlstedt, H.: Tutorial: concepts for closely mimicking biological learning with memristive devices: principles to emulate cellular forms of learning. J. Appl. Phys. 124(15), 152003 (2018). https:\/\/doi.org/10.1063/1.5042040],
  [Chua, L.: Memristor-the missing circuit element. IEEE Trans. Circuit Theory 18(5), 507–519 (1971). https:\/\/doi.org/10.1109/TCT.1971.1083337],
  [Yang, J.J., Strukov, D.B., Stewart, D.R.: memristive devices for computing. Nat. Nanotechnol. 8(December), 13 (2012)],
  [Strukov, D.B., Snider, G.S., Stewart, D.R., Williams, R.S.: The missing memristor found. Nature 453(7191), 80–83 (2008)],
  [Ziegler, M.C., Riggert, M., Hansen, T.B., Kohlstedt, H.: Memristive Hebbian plasticity model: device requirements for the emulation of Hebbian plasticity based on memristive devices. IEEE Trans. Biomed. Circuits Syst. 9(2), 197–206 (2015). https:\/\/doi.org/10.1109/TBCAS.2015.2410811],
  [Bi, G., Poo, M.: Synaptic modifications in cultured hippocampal neurons: dependence on spike timing, synaptic strength, and postsynaptic cell type. J. Neurosci. 18, 10464–10472 (1998)],
  [Sjöström, P.J., Turrigiano, G.G., Nelson, S.B.: Rate, timing, and cooperativity jointly determine cortical synaptic plasticity. Neuron 32, 1149–1164 (2001). https:\/\/doi.org/10.1016/S0896-6273(01)00542-6],
  [Fornito, A., Zalesky, A., Bullmore, E.T.: Fundamentals of Brain Network Analysis. Academic, Amsterdam (2016)],
  [Buzsáki, G.: Rhythms of the Brain. Oxford University Press (2006)],
  [Ziegler, M., Kohlstedt, H.: Memristive models for the emulation of biological learning. In: Memristor Computing Systems, pp. 247–272. Springer International Publishing, Cham (2022)],))
