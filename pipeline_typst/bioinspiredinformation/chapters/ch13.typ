#import "../template.typ": *

#h1([第 13 章　基于哈森施泰因-赖夏特方向检测器的仿生知觉决策电路])

#align(center)[#text(size: 9.7pt, fill: luma(68))[Tom Birkoben、Mirko Hansen、Marina Ignatov、Martin Ziegler、Hermann Kohlstedt]]

#block(width: 100%, above: 0.55em, below: 1.05em)[
  #set par(first-line-indent: (amount: 2em, all: true), leading: 0.76em, spacing: 0.65em)
  #set text(size: 9.55pt, fill: luma(42))
  #text(weight: "bold", fill: accent)[摘要]　决策属于生物体神经系统中最重要的原则之一。决策时间（速度）和准确性之间的关键权衡对于生物对环境刺激做出反应至关重要，最重要的是，与生存相关。基于二选一决策实验的灵长类连贯运动任务的深入研究，使人们对神经元信息处理有了深刻的理解，甚至弥补了与行为心理学的差距。成功执行基于眼跳任务的二选一决策实验需要三个基本处理阶段：感觉信号的神经元表示、传入刺激的整合以及将累积信息与阈值进行比较以做出最终决策。根据灵长类决策实验的结果，开发了模拟电子决策电路。我们的概念研究包括显示移动光点的 LED 矩阵（即灵长类动物实验中的任务屏幕）、光电二极管阵列（即灵长类动物的视网膜、感官证据）、基于 Hassenstein-Reichardt 检测器 (HRD) 的运动检测（即基于抑制电路和延迟线的具有高生物相关性的相关型运动检测器），最后是信号积分电路。后一级代表决策单元，通过累积信号的抑制性互耦来实现。完全模拟电路基于积分和发射弛豫振荡器来模拟发射神经元。我们想强调的是，所提出的实时决策系统与神经系统中的生物信息通路密切相关。决策不需要数字计算机和编程，这可能是自主机器人实时数据处理的一种有趣的方法。
  #v(0.18em)
  #set text(size: 9.1pt, fill: luma(58))
  #text(weight: "bold", fill: accent)[关键词]　决策 · 运动检测器 · 脉冲振荡器 · 视觉系统 · 神经形态电路
]

#blist(([运动感知],
  [神经回路],
  [感官处理],
  [脑机接口],
  [运动检测],
  [感觉运动处理],
  [决策的神经生物学机制],))

#h2([1　简介])

生物神经系统与其环境之间卓越的相互作用表现是达尔文主义解释的数百万年进化的结果\[1\]。事实上，人类、哺乳动物甚至无脊椎动物等简单生命形式都很好地适应了永久变化的环境，只有适当的反应才能确保生存。探索从感觉转导、决策神经元群到运动神经元和肌肉的最终反应的整个信号通路是神经科学中具有挑战性的任务。尽管人们对生物神经系统的理解取得了巨大进步，但对从分子长度尺度到系统大小的所有信息处理原理的理解仍然相当缺乏。换句话说，“大脑密码”尚未被理解。因此，到目前为止，还不可能设计出模仿生物信号通路的仿生神经形态系统。当涉及认知任务或模式识别以及极高的功率效率时，生物信息处理的真正好处在其技术垂饰中仍然无法实现。通过关注更简单、更明显的目标来模仿生物神经系统的特定特征，而不是试图立即解决所有问题，会更加高效和务实。该策略在过去已被非常成功地应用\[2\]。我们走同样的路。所提出的工作重点是生物两种选择决策的核心方面及其在紧凑型电池供电模拟电路中的神经形态实现，这可能与机器人领域相关。

本文的组织方式如下：从日常生活中的决策示例开始，简要总结了基于心理物理学实验的模型。此后，通过电路框图来解释与这项工作最相关的模型，即泄漏竞争累加器。该方案被转移到包括 Hassenstein-Reichardt 运动检测器、弛豫型振荡器和延迟线的模拟电路。随后，给出了基于移动点任务的实验结果和技术决策系统的性能。最后，讨论了仿生电子设备和仿生泄漏竞争累加器之间的相似性和差异。

决策研究涵盖广泛的研究领域，如神经科学、心理学、统计学、经济学和机器人学\[3\]。典型决策任务的基本要素如图 1 中易于理解的漫画所示。

#figimg("1", [用于说明二元决策任务的棋盘游戏卡通。黄色棋子可以在岔路口走左边的路径，即很多步骤，但有一条通往目标的保存路径，或者右边的路径，这意味着更少的步骤，但风险更高，因为按住红色区域将导致重置。], "/figures/ch13_fig01.svg", width: 95.3%)

在骰子棋盘游戏中，您（由图 1 中的黄色棋子表示）可能会在到达交叉点时面临两条可能的路径，并且必须做出决定 \[4\]。与左边的路径相比，右边的路径更短（步骤更少），您可能能够更快地到达目标，但路径包含风险字段（标记为红色）。如果运气不好，你的棋子必须回到起点，结果你可能会输掉游戏。我们日常生活中的决策，即使是在后果更为严重的情况下，也是无处不在的。如何用我们大脑或一般哺乳动物的神经元信号通路来解释最终的选择、决定？这个问题是决策研究的核心，在过去几十年中得到了讨论\[3, 5, 6, 7, 8, 9, 10\]。此外，我们想强调的是，决策通常是在有限的时间内做出的，导致决策质量和决策时间之间的权衡，也称为准确性-速度任务\[11, 12, 13\]。

已经开发了两大类决策模型。第一类适用于有价值的替代方案之间的复杂决策\[7, 14, 15\]。在这里，做出最终决定的时间可能需要几分钟甚至更长。第二类，即所谓的顺序采样类型的模型，适用于二进制或多个感知和记忆相关的任务\[3, 8, 16\]。与基于价值的决策相比，响应时间通常约为几秒。图 2 总结了属于第二类（感知任务）的主要决策模型的分类。这些模型通过最简单的决策过程来解释，即选择两个替代证据之一，比如说左，L，或右，R。尽管神经生物学研究表明这两个决策模型类别（有效（图2中的非主题）和感知）在某种程度上有联系\[6, 9, 15\]，但我们将只关注两个替代感知决策模型。顺序采样模型又分为进一步的子组，例如一方面是随机游走模型和扩散过程，另一方面是累加器和计数器模型\[8\]。对于随机游走模型以及累加器/计数器模型，假设噪声输入刺激随着时间的推移而累积（积分），直到达到阈值标准，代表最终决策。然而，在随机游走模型中，证据基于累积单个总数，而累加器/计数器模型证据分别在两个过程中集成，即，在有两种替代方案的情况下，一种针对两个阈值的独特竞赛。

#figimg("2", [感知决策模型的分类。随机步骤模型。这里绘制了两个备选方案之间的差异（例如左 L 信号证据 - 右 R 信号证据）随时间的变化。上限和下限阈值定义了最终决定。子组是随机游走模型和扩散型 Wiener 和 Ornstein-Uhlenbeck 模型； b 在累加器和计数器类型模型中，两个证据随着时间的推移分别积分。尽管如此，两种感官证据的抑制性、交叉耦合确保了不同的最终决定。子组是累加器、泄漏竞争累加器和泊松型模型\[更多详细信息，请参阅\[8\]。在这项工作中，根据泄漏竞争累加器模型实现了模拟电路], "/figures/ch13_fig02.svg", width: 95.3%)

在对决策的理论模型进行概述之后，在感知决策的背景下对神经生物学实验进行了简短的调查，重点关注点运动辨别任务\[8\]。

自从 Newsome 等人首次进行实验尝试以来，视觉扫视决策成为研究灵长类动物视觉信号通路的最重要方法之一 \[5, 17, 18\]。例如，在所谓的连贯运动（两种选择）感觉运动任务中，实验过程如下：在屏幕上显示动态的点集合。其中一些点随机移动，而其他点要么连贯地向左（L）移动，要么向右（R）移动。训练有素的灵长类动物（主要是警觉的恒河猴）观察屏幕上的场景，并在响应时间（通常为 2 秒）后做出决定，即向左或向右扫视眼球，表明其选择（决定）大多数连贯点先前移动的方向。在猴子做出决策的同时，在体内检测视觉皮层神经元的活动。人们发现猴子的行为和神经元活动之间存在明显的相关性。后来，其他心理物理实验，例如奇怪任务和点分离任务被开发出来\[8\]，并扩展到非侵入性方法，例如MEG（脑磁图）、fMRI（功能磁共振成像）和EEG（脑电图）\[19\]。

如上所述，决策是一个生物过程，它通过感知和认知将嘈杂的感官信息转化为行动。因此，最终运动系统执行由高级大脑功能做出的决策，并代表神经系统的权重，并考虑由环境和自身目标设定的可能替代方案。我们想强调的是，奖励以神经系统中存储信息的形式，即生物以前的经历，在决策过程中也有相当大的影响，但在本工作中没有考虑\[15, 20\]。

哪些神经元相关物负责决策？对于二项选择判别器（扫视眼运动）任务，很明显，涉及动眼神经区域，包括中颞区（MT 也称为 V5）、侧顶间区（LIP）、额眼场（FEF）和上丘（SC）。有关相互作用的神经元区域的更多详细信息可以在参考文献中找到。 \[8, 21, 22, 23\]。在图 3 中，示意性地描绘了这些区域及其在非人类灵长类动物大脑中的大致位置。

#figimg("3", [涉及决策的动眼神经系统区域以灵长类动物大脑的草图为例。对于决策神经元相关因素，例如中颞区（MT 也称为 V5）、外侧顶叶区（LIP）、额眼区（FEF）和上丘（SC）], "/figures/ch13_fig03.svg", width: 95.3%)

据信，LIP 区域的神经元通过将感官证据随着时间的推移整合到阈值（即执行两种可能性之一的标准）来介导简单的决策过程。换句话说，决策过程是两个相互竞争的选择之间的竞争。决策过程中的二元相反运动同时难以捉摸，因为需要单一的运动响应。因此，开发了基于不完全独立的感觉系统的模型，包括两个信号通路之间的相互抑制成分。反映扫视眼动实验基本阶段的原理如图 4a \[24, 25\] 所示。灵长类动物面对显示器来执行连贯运动任务。行为任务如同一幅图所示。灵长类动物大脑中的神经元方向敏感运动探测器提取移动点群的视觉强度。更详细地说，向左和向右移动的点的信号由组合神经元累积（随时间积分）。两条信号通路通过抑制性神经元耦合。最后，输出神经元指示决策并触发最终眼跳运动的运动神经元（目标 T$""_1$ - 左或目标 T$""_2$ - 右）。

#figimg("4", [生物感知决策实验的草图。面对点显示器的灵长类动物执行由一组移动点定义的两种选择辨别任务。最终的眼球扫视运动反映了大多数点是向左还是向右移动的决定； b 两种选择判别器任务的受生物学启发的感知决策过程的框图。从左到右，对应于生物吊坠，显示了以下单元：LED（8 $times$ 8）矩阵，用于定义计算机控制的移动点任务，光电二极管受体单元作为视网膜吊坠（5 $times$ 5矩阵），相关型Hassenstein-Reichardt运动检测器（HRD），用于两条路径的两个积分单元，交叉连接的抑制神经元和两个累积单位。相应的生物单位、MT区域和LIP区域被标记为\[7, 26\]], "/figures/ch13_fig04.svg", width: 95.3%)

根据图4a所示的行为任务，构建了神经形态电路，相应的电路设计如图4b所示，并将在下文中进行解释。

#h2([2　材料和方法])

基本部分（图4b中从左到右）是计算机控制的LED矩阵（代表生物实验中的任务屏幕）、光电二极管阵列（即灵长类动物的视网膜、感官证据）、运动检测（即基于抑制电路和延迟线的具有高生物相关性的相关型运动检测器），最后是用于决策的信号积分电路。 LED显示屏通过微控制器接口连接到数字计算机，这样可以在显示屏上实现不同的计算机控制任务。运动检测器基于 Hassenstein-Reichardt 运动检测器 (HRD) 模型，该模型于 1950 年代开发，用于解释昆虫（例如苍蝇）的信号通路 \[27, 28, 29, 30, 31, 32\]。 Barlow 和 Levick 进一步发展了这个概念\[33\]。在继续整个决策系统之前，我们将在下文中更详细地描述 HRD。

HRD 是一个相关型系统，以类似镜子的方式包括两个信号路径，包括光感受器 P$""_(1 \, 2)$、两个延迟线 $tau_(1 \, 2)$ 两个（非线性元件）NL$""_(1 \, 2)$（例如乘法器或否决门）\[27, 33, 34, 35\]。最后将两条路径的信号相减。为了说明 HRD 的功能，图 5a 中显示了一个以正速度（即从左到右）移动的物体 O。首先，如果物体经过，感光器 P$""_1$ 会检测到视觉信号。信号分为两部分，第一部分作为延迟线 $tau_1$ 的输入，而信号的第二部分代表非线性元件 NL$""_2$ 的输入。 HRD 的定性稳态响应如图 5b 所示。对于静态物体（v = 0 厘米/度），输出为零。对于从左向右移动或从左向右移动的物体，HRD 分别提供最大/最小响应信号。这使得昆虫（例如绿雀或果蝇）能够区分具有不同运动方向的物体。对于超过物体最大/最小值的较大绝对速度，两个方向的信号响应逐渐消失。

#figimg("5", [a HRD 的主要组件，包括两个感光器、两个延迟线（$tau_(1 \, 2)$ 两个非线性元件 NL$""_(1 \, 2)$）。信息通路相互交叉； b HRD 响应曲线示意图], "/figures/ch13_fig05.svg", width: 53.6%)

所开发的 HRD 的更详细布局如图 6 所示。从五个光电接收器（光电二极管）接收到的视觉输入连接到五个振荡器单元 Os（第一层）。第一层通过五个延迟线（用 $tau$ 标记）连接到输出，输出进一步连接到包含六个振荡器的另一层 II。第二层的一部分（标记为红色的三个振荡器）和第二层的另一部分（标记为绿色）分别是从左到右运动的指示器，反之亦然。值得一提的是，中间的一条路径被分成每个站点上的两个后续振荡器（一个红色和一个绿色）。松弛型振荡器为兴奋性和抑制性输入提供了实现关键神经元功能的机会，并将在下面进行更详细的解释\[4, 36\]。

#figimg("6", [HRD 电路的视图图，其输入级包括五个感光器、五个输入振荡器（第一层）和五个延迟线（第二层）。六个输出振荡器（第二层）用于指示两个选项（L 或 R）之间的决定。红色和绿色箭头分别对应于对象从左到右或从右到左的移动。右侧站点显示 HRD 的图形符号], "/figures/ch13_fig06.svg", width: 95.3%)

尖峰神经元可以用振荡器模型来表示 \[4, 37\]。振荡器和延迟线是如何以电子方式实现的？图 7a 和图 7b 分别示意性地示出了所实现的张弛型振荡器的电路图，该振荡器包括激励性（MOSFET M$""_e$）和抑制性（MOSFET M$""_i$）耦合方案以及延迟线的电路图。

#figimg("7", [基于可编程单结晶体管 (PUT) 的振荡器的电路方案。两个 MOSFET Me 和 Mi 连接到栅极电阻 RG，并模拟神经元的生物激励兴奋性（通过 M$""_e$）或抑制性（通过 M$""_i$）耦合方案。两个晶体管都显示在灰色框中。 PUT 阴极和地面之间的 LED 可以显示低频振荡 (\<20 Hz)。 PUT 阴极 C 处的脉冲可用于触发其他振荡器或延迟线（信号输出）。与 RG 平行的光电二极管代表接收器矩阵的一个像素（图 6b 中 I 层的输入振荡器）。基于多谐振荡器的延迟线\[38\]。延迟可以通过多谐振荡器的外部电阻R$""_(M 1)$和外部电容C$""_(M 1)$来调节], "/figures/ch13_fig07.svg", width: 64.4%)

#figimg("8", [a PUT 2N 6027 \[39\] 的 np 区域和端子示意图。关键是 n$""_1$ 和 p$""_2$ 区域的内部连接，以实现非平衡载流子效应，这对于 $I - V$ 曲线中的负微分电阻区域 (NDR) 是必需的 \[40\]。 b 针对阳极和阴极之间的正偏压测量的$I - V$曲线。负微分电阻状态清晰可见], "/figures/ch13_fig08.svg", width: 95.3%)

#figimg("9", [上视图：$V_C$ 的特征松弛型电压-时间轨迹（对应于图 7 中的节点 1），代表通过电阻器 R 对电容器充电。下视图：当达到阈值电压 $V_(t h)$（由分压器 $R_1$、$R_G$ 和偏置电压定义）时，PUT 触发（松弛），导致栅极端子 $V_G$ 处出现短暂电压降（对应于图 7 中的节点 2）。对于这组特定参数，振荡器频率约为 25 Hz], "/figures/ch13_fig09.svg", width: 95.3%)

弛豫型振荡器由可编程单结晶体管 (PUT) 组成。 （安森美半导体，Ebers，1952，Floyd 1999）。 PUT 属于硅整流器件类别，具有四个 (npnp) 交替区域（见图 8a）。通过在阳极和阴极之间施加偏置电压，PUT 呈现出具有负微分电阻区域的 $I - V$ 曲线，如图 8b 所示。可编程意味着施加到栅极端子的栅极电压 VG 可修改振荡器频率。张弛型振荡器（见图 7a）的工作原理如下：电容器 C 通过电阻器 R 充电，从而在节点 1 处产生电压 $V_C$。通过达到由分压器 $R_G$、$R_1$ 和偏置电压 VB 定义的电压 $V_(t h)$ = $V_G$ + 0.7 V，PUT“触发”，即电容器 C 的电荷通过阴极端子放电到地，因此循环不断重复。电容器 C（在节点 1 处）和栅极端子 $V_G$（在节点 2 处）的典型电压迹线如图 9 所示。对于低频 (\<20 Hz)，可以使用阴极和地之间的 LED（并与阴极电阻器 $R_C$ 并联）来可视化振荡。使用扩展电路动态修改栅极电阻 $R_G$ 并模拟神经元的兴奋和抑制特性。为了实现这些功能，集成了两个 MOSFET，一个 (M$""_e$) 引发振荡（兴奋性），另一个 (M$""_i$) 抑制振荡。光电二极管是为 I 层所示的振荡器实现的（图 6）。 I 层中的输入振荡器充当光电接口并模拟视网膜的功能。仅当发光光电二极管接收到强度足够高的光刺激时，I 层的振荡器才开始振荡。我们要强调的是，对于 PUT 的基本版本（即栅极端子处没有光电二极管和 MOSFET Me 和 Mi，图 7a），选择参数的方式是为了抑制振荡。这是当电压$V_C$未达到PUT的阈值电压Vth时的情况。仅在外部刺激足够大的特定情况下，可以观察到振荡。在没有任何抑制信号 (M$""_i$) 的情况下，该刺激对于 I 层来说是光学刺激，对于兴奋性输入 (M$""_e$) 处的所有其他振荡器来说是电刺激。然后，通过 PUT 阴极和地之间的 LED 即可轻松看到振荡器的弛豫脉冲。

#figimg("10", [整个决策系统的照片。 LED显示屏与5 $times$ 5 5个感光器阵列面对面。该电路由五个主要子组组成：(1) 通过 Arduino 控制的 LED 矩阵、(2) 第一层振荡器、(3) HRD、(4) 第二层 - 结果 HRD、(5) 累加阶段], "/figures/ch13_fig10.png", width: 95.3%)

图 10 显示了整个决策电路的图片。 LED 矩阵与 5 $times$ 5 五光接收器阵列面对面。由于矩阵不是一一对应的（8 $times$ 8 LED 到 5 $times$ 5 光接收器），因此只有其内部区域被用作活动部分。对于微控制器接口，使用了 Arduino。为了对设备进行编程，使用 USB 将其连接到笔记本电脑。编程时使用了 Arduino 软件的工具。对于向我们的决策系统呈现的典型点任务，LED 矩阵被编程为每列的光追光器。这意味着，例如，对于三个相邻的 LED 列，LED 同时从左到右追逐，而对于其他两列则相反。频率，即柱中一个循环的重复时间约为。 1 秒。在这种移动点的不平衡条件下（更多地从左到右，然后是从右到左）以及类似于生理动机点任务，我们测试了系统的决策能力。

#figimg("11", [受生物学启发的感知决策电路的整个布局。在 S$""_1$ 到 S$""_4$ 阶段获取信号迹线], "/figures/ch13_fig11.svg", width: 95.3%)

#figimg("12", [a 连接到光电二极管阵列一列的 I 层振荡器的五个电压与时间轨迹（见图 6）。该图案代表一排LED灯追逐； b Hassenstein-Reichardt 探测器 (HRD) 的六个电压迹线（见图 6，第二层）。 c 第 I 层光电二极管阵列的布局。连接到标记二极管的振荡器的电压迹线如 (Os$""_(i j)$) 所示], "/figures/ch13_fig12.svg", width: 72.4%)

#h2([3　结果与讨论])

技术决策系统的上述组件针对一列光电探测器进行了总结，并如图 11 所示。每个 HRD 的两个输出（代表 L 和 R）连接到左右累加级。每个累积阶段由一个电容器组成，分别集成左右运动方向的证据。 HRD 和累加级之间的二极管抑制 HRD 振荡器和两个电容器的放电之间的耦合。两个电容器$V_L$和$V_R$的电压($C_L$和$C_R$)用于比较两个证据。为了指示最终决定，电压由两个指示振荡器进行编码。为了获得如图 4 所示的抑制耦合方案，编码的 $V_L$ 和 $V_R$ 分别用作右指示振荡器和左指示振荡器的抑制输入。这确保了两个证据之间本质上的相互影响，如泄漏竞争累加器模型所描述的那样（见图 2）。

为了说明我们的决策系统的功能，包括不同阶段的电压轨迹，我们通过 LED 矩阵定义了一个清晰而简单的任务。仅使用一列进行光追逐并以某种方式进行编程，即光刺激的方向在从左到右和从右到左之间交替，从而建立对称输入。整个周期大约为 1 秒。对于此任务，在图 11 中标记的 S$""_1$ 至 S$""_4$ 阶段测量了以下电压迹线。结果如图 12 所示。在图 12a 中，显示了振荡层 I（阶段 S$""_1$）处的编码光刺激，即 HRD 的输入。五个尖峰序列代表光学图案的感官转变。更详细地，顺序尖峰排列反映了作为相关型运动检测器的输入的编程追逐光级联的时间顺序。 HRD 之后的输出如图 12b 所示（在阶段 S$""_2$），展示了两个运动方向。

在图 13 中，描绘了 S$""_3$ 和 S$""_4$ 处的电压迹线。 S$""_3$表示每个电容器的充电状态。上图中的时间演变反映了决策过程中证据的积累。在任务开始时（t = 0 s），两个信号同时增加，因为系统识别了两种替代方案的证据。在插图中，时间间隔被放大到 2 秒。两个信号的竞争清晰可见。对于大于 0.7 秒的时间，证据 1（黑色）增加，而证据 2（红色）减少。后者是由于放电 MOSFET 在累积阶段 S$""_3$ 建立的负反馈，反映了所实现的抑制功能。我们想强调这些结果与图 2b 所示的生物激励累加器和计数器模型中预测的结果的相似性。电荷状态被编码在 S$""_4$ 阶段两个振荡器的阴极检测到的发射率中。这确保了抵消反应，即在决策过程中，一个证据的增加是以牺牲其他证据为代价的。

#figimg("13", [点辨别任务决策电路的典型结果。上图中显示了 S3 阶段的电压与时间的关系曲线，对应于两个电容器的充电状态（见图 11）。每条迹线代表强度指标，即向左（从 R 到 L 移动，黑线）或向右（从 L 到 R 移动，红线）方向移动的点数。下图描绘了两个输出振荡器的发射率形式的编码信息，用作负反馈], "/figures/ch13_fig13.svg", width: 95.3%)

#h2([4　结论])

总之，我们提出了一种用于两种替代感知移动点任务的仿生模拟电路，该任务从基于生理的辨别实验中得知。灵长类动物动眼区的关键神经元相关物，如已知参与决策判别器任务的中颞区（MT，也称为 V5）、侧顶叶区（LIP）、额眼区（FEF）和上丘（SC），均通过模拟电路进行模拟。基于 Hassenstein-Reichardt 运动探测器、弛豫型振荡器、延迟线、LED 矩阵和光电二极管矩阵的原理，我们的系统解决了简单的二选一决策任务。电路实时处理，不涉及计算机（我们在这里排除用于定义运动任务的笔记本电脑/微控制器）。我们没有开发系统来打破技术系统执行决策的世界纪录，而是专注于一个紧密仿生的版本。模拟了尖峰神经元、抑制性和兴奋性耦合方案以及 Hassenstein-Reichardt 运动检测器等基本原理。

将来可能会以忆阻器件的形式提供奖励，以改变其状态。此外，可以进行系统响应时间与任务难度的研究\[41, 42\]。我们希望我们的方法能够为基于神经生物学原理的机器人领域做出相关贡献。

#h2([参考文献])

#reflist(([Shanahan, T.: The Evolution of Darwinism: Selection, Adaptation and Progress in Evolutionary Biology. Cambridge University Press (2004)],
  [Ignatov, Marina, Ziegler, Martin, Hansen, Mirko, Petraru, Adrian, Kohlstedt, Hermann: A memristive spiking neuron with firing rate coding. Front. Neurosci. 9, 376 (2015)],
  [Gold, J.I., Shadlen, M.N., et al.: The neural basis of decision making. Annu. Rev. Neurosci. 30(1), 535–574 (2007)],
  [Gerstner, W., Kistler, W.M., Naud, R., Paninski, L.: Neuronal Dynamics: From Single Neurons to Networks and Models of Cognition. Cambridge University Press (2014)],
  [Newsome, W.T., Britten, K.H., Movshon, J.A.: Neuronal correlates of a perceptual decision. Nat. 341(6237), 52–54 (1989)],
  [Schall, J.D.: Neural basis of deciding, choosing and acting. Nat. Rev. Neurosci. 2(1), 33–42 (2001)],
  [Glimcher, P.W.: The neurobiology of visual-saccadic decision making. Annu. Rev. Neurosci. 26(1), 133–179 (2003)],
  [Smith, P.L., Ratcliff, R.: Psychology and neurobiology of simple decisions. Trends Neurosci. 27(3), 161–168 (2004)],
  [Shadlen, M.N., Kiani, R.: Decision making as a window on cognition. Neuron. 80(3), 791–806 (2013)],
  [Cassey, P., Heathcote, A., Brown, S.D.: Brain and behavior in decision-making. PLoS Comput. Biol. 10(7), e1003700 (2014)],
  [Wickelgren, W.A.: Speed-accuracy tradeoff and information processing dynamics. Acta Psychol. 41(1), 67–85 (1977)],
  [Uchida, N., Mainen, Z.F.: Speed and accuracy of olfactory discrimination in the rat. Nat. Neurosci. 6(11), 1224–1229 (2003)],
  [Rinberg, Dmitry, Koulakov, Alexei, Gelperin, Alan: Speed-accuracy tradeoff in olfaction. Neuron. 51(3), 351–358 (2006)],
  [Luce, R.D., et al.: Response Times: Their Role in Inferring Elementary Mental Organization, no. 8. Oxford University Press on Demand (1986)],
  [Sugrue, L.P., Corrado, G.S., Newsome, W.T.: Choosing the greater of two goods: neural currencies for valuation and decision making. Nat. Rev. Neurosci. 6(5), 363–375 (2005)],
  [Salzman, C.D., Newsome, W.T.: Neural mechanisms for forming a perceptual decision. Sci. 264(5156), 231–237 (1994)],
  [Zeki, S.M.: Functional organization of a visual area in the posterior bank of the superior temporal sulcus of the rhesus monkey. J. Physiol. 236(3), 549–573 (1974)],
  [Wurtz, R.H., Goldberg, M.E.: Activity of superior colliculus in behaving monkey. 3. cells discharging before eye movements. J. Neurophysiol. 35(4), 575–586 (1972)],
  [Heekeren, H.R., Marrett, S., Bandettini, P.A., Ungerleider, L.G.: A general mechanism for perceptual decision-making in the human brain. Nat. 431(7010), 859–862 (2004)],
  [Nichols, M.J., Newsome, W.T.: The neurobiology of cognition. Nat. 402(6761), C35–C38 (1999)],
  [Shadlen, M.N., Newsome, W.T.: Neural basis of a perceptual decision in the parietal cortex (area lip) of the rhesus monkey. J. Neurophysiol. 86(4), 1916–1936 (2001)],
  [Mazurek, M.E., Roitman, J.D., Ditterich, J., Shadlen, M.N.: A role for neural integrators in perceptual decision making. Cereb. Cortex. 13(11), 1257–1269 (2003)],
  [Sommer, M.A., Wurtz, R.H.: Brain circuits for the internal monitoring of movements. Annu. Rev. Neurosci. 31, 317 (2008)],
  [Shadlen, M.N., Britten, K.H., Newsome, W.T., Movshon, J.A.: A computational analysis of the relationship between neuronal and behavioral responses to visual motion. J. Neurosci. 16(4), 1486–1510 (1996)],
  [Usher, M., McClelland, J.L.: The time course of perceptual choice: the leaky, competing accumulator model. Psychol. Rev. 108(3), 550 (2001)],
  [Shadlen, M.N., Newsome, W.T.: Motion perception: seeing and deciding. Proc. Natl. Acad. Sci. 93(2), 628–633 (1996)],
  [Hassenstein, Bernhard, Reichardt, Werner: Systemtheoretische analyse der zeit-, reihenfolgen-und vorzeichenauswertung bei der bewegungsperzeption des rüsselkäfers chlorophanus. Zeitschrift für Naturforschung B 11(9–10), 513–524 (1956)],
  [Reichardt, W.: Autocorrelation, a principle for evaluation of sensory information by the central nervous system. In: Symposium on Principles of Sensory Communication 1959, pp. 303–317. MIT press (1961)],
  [Zanker, J.M., Srinivasan, M.V., Egelhaaf, M.: Speed tuning in elementary motion detectors of the correlation type. Biol. Cybern. 80(2), 109–116 (1999)],
  [Borst, Alexander: Correlation versus gradient type motion detectors: the pros and cons. Philos. Trans. R. Soc. B Biol. Sci. 362(1479), 369–374 (2007)],
  [Joesch, M., Schnell, B., Raghu, S.V., Reiff, D.F., Borst, A.: On and off pathways in drosophila motion vision. Nat. 468(7321), 300–304 (2010)],
  [Plett, Johannes, Bahl, Armin, Buss, Martin, Kühnlenz, Kolja, Borst, Alexander: Bio-inspired visual ego-rotation sensor for MAVs. Biol. Cybern. 106(1), 51–63 (2012)],
  [Barlow, H.B., Levick, W.R.: The mechanism of directionally selective units in rabbit’s retina. J. Physiol. 178(3), 477 (1965)],
  [Hassenstein, Bernhard: Ommatidienraster und afferente bewegungsintegration. Zeitschrift für vergleichende Physiologie 33(4), 301–326 (1951)],
  [Borst, Alexander, Helmstaedter, Moritz: Common circuit design in fly and mammalian motion vision. Nat. Neurosci. 18(8), 1067–1076 (2015)],
  [Van Vreeswijk, C., Abbott, L.F., Bard Ermentrout, G.: When inhibition not excitation synchronizes neural firing. J. Comput. Neurosci. 1(4), 313–321 (1994)],
  [Izhikevich, E.M.: Dynamical Systems in Neuroscience. MIT press (2007)],
  [Maini, A.K.: Digital Electronics: Principles, Devices and Applications. John Wiley & Sons (2007)],
  [2n6027, 2n6028—programmable unijunction transistor. http:\/\/solarbotics.net/library/datasheets/2N602X.pdf. Accessed 19 Sept 2022],
  [Ebers, J.J.: Four-terminal pnpn transistors. Proc. IRE. 40(11), 1361–1364 (1952)],
  [Hanks, T., Kiani, R., Shadlen, M.N.: A neural mechanism of speed-accuracy tradeoff in macaque area lip. Elife. 3, e02260 (2014)],
  [Heitz, R.P., Schall, J.D.: Neural mechanisms of speed-accuracy tradeoff. Neuron. 76(3), 616–628 (2012)],))
