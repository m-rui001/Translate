#import "../template.typ": *

#h1([第 15 章　受生物启发的高能效神经元])

#align(center)[#text(size: 9.7pt, fill: luma(68))[Xiaoyan Cheng、Sebastian Simmich、Finn Zahari、Tom Birkoben、Maximiliane Noll、Tobias Wolfer、Eckhard Hennig、Robert Rieger、Hermann Kohlstedt、Andreas Bahr]]

#block(width: 100%, above: 0.55em, below: 1.05em)[
  #set par(first-line-indent: (amount: 2em, all: true), leading: 0.76em, spacing: 0.65em)
  #set text(size: 9.55pt, fill: luma(42))
  #text(weight: "bold", fill: accent)[摘要]　硅神经元代表不同级别的生物细节和准确性，作为复杂性和功耗之间的权衡。就这种权衡和与神经元行为模型的高度相似性而言，松弛型振荡器电路通常会产生良好的折衷方案来模拟神经元。在本章中，提出了两个示例性的松弛型硅神经元，它们模拟能量消耗在 nJ/spike 规模下的神经行为。第一个提出的完全 CMOS 弛豫 SiN 基于数学 Izhikevich 模型，可以模拟各种生理上可观察到的尖峰模式。在 0.35 $mu$m CMOS 技术中给出了各种生物学上合理的输出模式和两种 SiN 耦合过程的结果。第二种是基于张弛振荡器和模拟忆阻器件的新型超低频混合 CMOS 忆阻 SiN。混合 SiN 直接模拟生理尖峰频率范围内（小于 100 Hz）的神经元行为。张弛振荡器采用 0.13 $mu$m CMOS 技术实现和制造。通过在测量中通过模拟忆阻器件耦合两个张弛振荡器来模拟尖峰神经元之间的同步行为，演示了自主神经元同步过程。
  #v(0.18em)
  #set text(size: 9.1pt, fill: luma(58))
  #text(weight: "bold", fill: accent)[关键词]　硅神经元 · Izhikevich 模型 · CMOS-忆阻混合电路 · 积分点火 · 超低频弛豫振荡器 · 人工突触 · 模拟忆阻器件 · 神经元同步
]

#blist(([镜像神经元],
  [生物医学微器件],
  [尖峰时间依赖性可塑性],
  [生物纳米电子学],
  [神经回路],
  [振荡器],
  [神经元系统的动态建模],))

#h2([1　简介])

生物物种能够很好地适应其环境，这是地球上一亿年进化的结果。由于空间、时间和能量的限制，生物神经系统中的生物信息处理在进化过程中朝着能力和资源消耗之间的最佳状态塑造\[1, 2, 3\]。它为技术系统提供了一个基准，特别是当涉及到复杂的大脑功能时，例如意识意识或决策，这些功能在有限的体积（即大脑的空间）内消耗令人难以置信的少量能量\[4\]。尽管超大规模集成（VLSI）技术不断取得显着进展，但数字处理器和生物计算系统之间仍然存在差距\[5, 6\]。

神经形态工程出现并致力于开发具有可比生物计算和能源效率的智能机器\[6, 7, 8, 9, 10, 11, 12\]。最近，仿生硅神经元 (SiN) 和人工神经网络已被广泛研究和开发，以模仿生物计算方案 \[13, 14, 15\]。神经系统是一个细粒度并行处理和高度链接的神经网络\[5, 6, 16, 17\]。因此，生物计算系统对于某些任务（如感知处理或模式识别）的巨大优势来自于其实时模拟计算，其中数据处理（例如计算和学习）和数据存储（即内存）密不可分。然而，基于冯·诺依曼架构的数字处理器执行二进制计算时，数据处理和存储严格分离\[6, 18, 19\]。因此，很大一部分功耗分布在处理单元和存储器之间的数据传输上。因此，能够实时模拟计算的人工神经元最近在硅神经元设计中受到越来越多的关注\[20\]。此外，由于与神经元行为模型的高度相似性，松弛型振荡器在最近的研究中引起了更多的关注\[21, 22\]。

在本章中，介绍了两个示例性的高能效弛豫型硅神经元。这两个模拟硅神经元代表了人工神经元设计中两种有前途的发展策略。一种策略是完全 CMOS 技术，基于数学神经元模型（此处：Izhikevich 模型）对神经元进行尖峰放电，并生成广泛的生理上可观察到的尖峰模式。这些人工神经元的尖峰频率（即运行速度）远高于生物神经元的尖峰频率（例如，生物神经元的典型平均放电频率在高达 100 Hz 的范围内）。另一种策略是混合硅神经元，它使用 CMOS 模拟振荡器和模拟忆阻器件来实现神经元和突触电路。这些混合 SiN 直接模拟神经元在生物频率下的行为。这里介绍的两种 SiN 都允许实时模拟计算而不是二进制数据处理，并能够在未来实现大规模单片模拟神经网络。

在介绍两个示例性SiN的细节之前，首先介绍一下混合SiN中使用的模拟忆阻器件。然后在第4节中介绍了基于Izhikevich模型的低功耗SiN。 2 包括理论、拓扑、仿真和测量结果。昆虫。图3描述了基于低频张弛振荡器的混合SiN。为了理解忆阻耦合的同步过程，首先介绍了单振荡器的设计和测量结果。随后，分别通过 RC 网络和模拟忆阻器件对两个脉冲耦合振荡器的自主同步过程进行了实验验证。最后，在Sect.中做一个简短的总结。 4 完成本章。

通过使用具有数字开关行为的掺银-$upright("TiO")_(2 - x)$-Al忆阻器件，两个自持张弛振荡器的相互忆阻耦合已在实验上成功实现\[22\]。与掺银-$upright("TiO")_(2 - x)$-Al忆阻器件相比，基于接口的忆阻器件，例如具有模拟开关行为（即电阻的连续变化）的双势垒忆阻器件（DBMD）\[23\]，其行为与神经系统中的突触更加相似。因此，为了更接近地模拟神经元的同步过程，在第 3 节中。 3.3.3 在我们的实验中，将采用基于接口的设备作为人工突触。下面提供了 DBMD 的简要概述。有兴趣的读者可以参阅文献以获取更多详细信息\[23, 24, 25, 26, 27, 28, 29, 30\]。

#figimg("1", [双势垒忆阻器件的示意性结构 a 和电流密度与电压特性（以半对数刻度上的绝对值绘制）（b）。 b 转载自 \[23\]（根据 CC BY 4.0 许可 — https:\/\/creativecommons.org/licenses/by/4.0/）], "/figures/ch15_fig01.png", width: 95.3%)

双势垒忆阻器件的示意图如图1a所示。它由 Nb/NbO$""_(upright("z"))$/$upright("Al")_2 upright("O")_3$/$upright("Nb")_x upright("O")_y$/Au 材料堆叠 \[23, 28\] 组成，其中 Nb 和 Au 分别是底部和顶部电极，而$upright("Al")_2 upright("O")_3$ 充当隧道势垒，而 $upright("Nb")_x upright("O")_y$/Au 界面形成类肖特基接触 \[23, 24, 29\]。这些器件是通过在 100 mm 晶圆上对所有材料进行直流磁控溅射而生产的，无需破坏真空，随后通过标准光刻、剥离和蚀刻进行结构化\[23, 24\]。图1b显示了DBMD的典型绝对值电流密度与电压$\( \| italic("J") \| - italic("V") \)$磁滞曲线\[23\]。存在逐渐的电阻切换行为\[23\]，而不是数字忆阻器件\[22\]观察到的突然电阻跳跃。在 $\| italic("J") \| - italic("V")$ 测量中，电压从 0 V 斜坡上升至 3 V，以将器件从初始高电阻状态 (HRS) 设置为低电阻状态 (LRS)。随后，电压下降至 -2 V，然后返回至 0 V 以重置器件。将电压施加到顶部电极，同时底部电极接地。使用低电压（例如 0.5 V）可以无损读取器件状态。由肖特基势垒获得的具有高非线性度的类似二极管的特性有利于集成到无源交叉阵列中\[27\]，因为与正偏置电压相比，负偏置电压下的电流可以忽略不计。这些器件还可以通过使用不同幅度和宽度的电压脉冲来逐渐切换\[26\]。宽度在毫秒范围内或更长的脉冲会发生切换。非线性开关过程还取决于电压幅度。此外，忆阻状态随着时间的推移向HRS松弛\[23\]。这些影响在第 4 节所示的耦合实验中得到考虑。 3.3.3.由于类似二极管的特性，当向忆阻器件施加正电压时，两个振荡器之间的主要相互作用发生，即连接到顶部电极的振荡器的输出电压较高，连接到底部电极的振荡器的输出电压较低，如第 1 节所示。 3.3.3.

#h2([2　基于 Izhikevich 模型的低功耗神经元])

2003年，Izhikevich提出了一个数学模型\[31\]，描述了皮质神经元的尖峰和爆发行为。该模型结合了 Hodgkin-Huxley 类型 \[32\] 的生物学合理性和集成火力模型 \[33\] 的计算效率。在\[31\]中它被描述为一个二维系统：

#eqblock("1", $v' = 0.04 v^2 + 5 v + 140 - u + I$)

#eqblock("2", $u' = a \( b v - u \)$)

其中 $v'$ 和 $u'$ 分别是 v 和 u 对时间的导数：v 代表膜电压； u 是膜恢复变量，为膜电压提供负反馈\[31\]。变量 I 将传入的突触电流添加到系统中。 (1) 和 (2) 中的所有变量以及参数 a 和 b 都是无量纲的。

#figimg("2", [基于 Izhikevich 模型的低功耗神经元框图], "/figures/ch15_fig02.png", width: 93.1%)

在\[13\]中，Izhikevich模型是在0.35 $mu$m CMOS技术中实现的，该技术由单个神经元的14个晶体管组成。该神经元的输出代表在轴突处测量的膜电位，可通过五个不同的输入进行调节。图 2 显示了神经元的不同输入和一个输出。只要突触后输入 $V_(m e m)$ 处的电流没有超过阈值，输出 $I_(s y n)$ 就会保持在静息电位。通过改变输入 $V_c$、$V_d$ 和 $V_(t h)$，可以生成不同的生物学上合理的尖峰模式 \[13\]。神经元使用 $70 times thin 40 thin mu upright("m")^2$ 的硅面积，功耗为 8 pJ/尖峰。

该神经元的原理图如图 3 所示。我们对 \[13\] 中提出的电路进行了修改，以用于低功耗模拟神经网络。如图3所示，电流输入$I_(s y n)$直接连接到膜电压输出。在没有额外电流输出的神经网络中，第一个神经元的输入电流将直接耦合到第二个神经元。然而，在图 2 所示的生物神经元中，电流输入 $I_(s y n)$ 与轴突电压 $V_(m e m)$ 是分开的。因此，在电路中添加了提供电流$I_(a x o n)$的专用电流输出节点。该输出可以用来表示向突触传播的动作电位。此外，我们对原电路的偏置电路进行了修改。我们不是通过 $V_(b i a s)$ 进行电压偏置，而是使用镜像输入电流 $I_(b i a s)$ 进行电流偏置。这使得集成电路中的偏置控制更加灵敏。

神经元电路可以分为四个部分：代表细胞膜的电路，特别是膜电压（图 3，蓝色）、慢变量（图 3，绿色）、比较器（图 3，黄色）和轴突输出（图 3，橙色）。薄膜电路对电容器 $I_(s y n)$ 上的 $C_(m e m)$ 电流进行积分。比较器控制晶体管，将薄膜电容放电至尖峰之间的静止电压。该电压电平由施加的输入电压 $V_c$ 定义。慢速可变电路表示方程。 (2)、减缓膜电压的去极化。输入电压 $V_d$ 控制电容器 $C_u$ 上存储的电荷量。

#figimg("3", [神经元电路示意图，分为四部分：膜电压（蓝色）、慢变量（绿色）、比较器（黄色）和轴突输出（橙色）], "/figures/ch15_fig03.png", width: 95.3%)

图 4 给出了神经网络的一种可能配置。第一层神经元输出电流连接到第二层的突触输入。耦合强度通过可编程加权电流镜的轴突输出电流来设置。尽管神经元是相互连接的，但每个神经元的单独膜电压可以通过输出 $V_(m e m)$ 进行监控。这样做时，可以使用不同膜电压的信息来组合神经网络的输出。

#figimg("4", [神经网络中多个神经元的配置], "/figures/ch15_fig04.png", width: 95.3%)

图3所示电路采用0.35 $mu$m CMOS技术实现，并在Cadence设计环境中进行仿真。当刺激电流施加到输入时，它能够生成多种生物学上合理的尖峰模式。通过改变上一节中介绍的控制参数，神经元的输出会发生变化。

该电路可以采用该技术的 3V 标称工作电压，也可以采用 1.5V 降低功耗。不同的工作模式能够生成不同的输出模式。最简单的模式——单尖峰——如图 5 所示。输入电流在膜电容上积分，直到膜电压达到阈值电压并产生尖峰。尖峰之后，慢速变量使电路在短时间内复位。该模式由电源电压 $V_(D D) =$ 3 V、$V_d = V_c = 0$、$V_(upright("th")) =$ 700 mV、$I_(b i a s) = 1 thin mu$A 和 $I_(s y n) =$ 200 nA 生成。所有电压均参考 $V_(s s)$ (–1.5 V/–750 mV)。尽管尖峰频率远高于生物神经元的频率，但尖峰形状是真实的。

#figimg("5", [电路尖峰膜电压的模拟瞬态波形], "/figures/ch15_fig05.png", width: 95.3%)

#figimg("6", [a 膜尖峰电压的瞬态波形。 b (a) 的状态轨迹], "/figures/ch15_fig06.png", width: 91.1%)

当 $V_c = 100$ mV 和 $I_(s y n) = 1 thin mu$A 时，会生成复位偏移为 100 mV 的快速尖峰（如图 6a 所示）。 $I_(s y n)$的值越大，$C_(m e m)$充电越快；因此，膜电压更快地达到比较器的阈值电压。图 6b 中的状态轨迹表明电路达到了极限环。与\[13\]中的电路相比，这种情况发生得非常快。此外，在此状态下只有非常小的抖动。

在低功耗配置中，电源电压降低至 1.5 V，$I_(b i a s)$ 设置为 20 nA，$I_(s y n)$ 设置在 100 nA 和 1 $mu$A 之间。为了公平比较不同的电路实现和尖峰模式，经常报告每个尖峰的能耗，将尖峰称为最小的计算单元。因此，电路消耗的总电流在单个尖峰事件的时间内积分并乘以电源电压。在低功耗操作下，模拟每个尖峰的能耗为 8-10 pJ，这与 \[13\] 中实现的结果非常一致。

#figimg("7", [稳定过程中耦合神经元的 $V_(m e m)$。 b 沉降过程中振幅的变化。 c 沉降过程中频率的变化], "/figures/ch15_fig07.png", width: 69.6%)

两个神经元如图 4 所示连接形成一个简单的网络。神经元 1 的电流输出 $I_(a x o n)$ 连接到神经元 2 的电流输入 $I_(s y n)$。神经元均在低功耗配置下运行，变量设置为 $V_c =$130 mV、$V_d = 0$ V、$V_(t h) =$540 mV， $I_(s y n 1) =$300 nA 和 $I_(s y n 2) =$200 nA，其中 $I_(s y n 1)$ 应用于神经元 1，$I_(s y n 2)$ 应用于神经元 2。因此，两个神经元生成具有不同尖峰频率的相同尖峰模式。通过评估不同的 $V_(m e m)$ 输出可以看到每个神经元的状态。神经元1和2的膜电压如图7a所示。大约 30 $mu$ 秒后，两个神经元都被锁定并同步振荡。图 7b 显示了振幅的变化，而图 7c 显示了稳定过程中频率的变化。正如预期的那样，最初较快的神经元 1 保持不变，而神经元 2 将其输出更改为与神经元 1 相同的频率。因此，频率首先上升到接近神经元 1 的频率，但随后下降到 830 Hz，然后再次开始上升。此外，振幅在稳定过程中会发生变化。虽然神经元 2 的频率很慢（在 15 到 20 $mu$ 之间），但其幅度很高，因为 $C_(m e m)$ 中可以存储更多能量。当两个神经元稳定到相同的频率后，神经元 1 的幅度仍然大于神经元 2 的幅度，因为神经元之间的 $I_(s y n)$ 不同。

该电路采用 0.35 $mu$m CMOS 技术实现和制造。图 8a 显示了芯片的显微照片，其中矩形表示电路的位置。图 8b 展示了该神经元的相关布局，面积为 33.4 $times$ 55.9 $mu upright("m")^2$

#figimg("8", [已制作模具的照片，标记尺寸为 $33.4 thin times thin 55.9 thin mu upright("m")^2$。 b 所呈现神经元的布局], "/figures/ch15_fig08.png", width: 95.3%)

#figimg("9", [恒定电流输入期间不同输出模式的测量：频率为 900 Hz 的缓慢简单尖峰。 b 频率为 30 kHz 的快速简单尖峰。 c 周期性爆发行为。 d 非周期性爆发行为], "/figures/ch15_fig09.png", width: 95.3%)

对于所有测量，神经元均在低功耗模式下运行（电源电压 1.5 V）。所有变量输入均使用笔记本电脑控制的多功能输入/输出卡在外部生成。图 9a-d 显示了在恒定 $I_(s y n)$ 输入期间测量的输出波形。图 9a 显示了简单的慢尖峰（$V_c = V_d =$ 0 V、$V_(t h) =$ 0.9 V、$I_(b i a s) =$ 20 nA、$I_(s y n) =$ 200 nA）。频率约为 900 Hz，因此接近生物尖峰频率。此外，刺突的形状与生物刺突的形状非常一致。通过将输入电压更改为 $V_c =$ 100 mV 并设置 $V_(t h) =$ 0.96 V，神经元产生快速尖峰，如图 9b 所示。尖峰以 30 kHz 的频率发射。由于频率较高，神经元无法完全放电至$V_c$。图 9c 显示了周期性突发（$V_c =$ 0.1 V、$V_d =$ 0.1 V、$V_(t h) =$ 0.85 V 和 $I_(s y n) = 1 thin mu$A）。神经元产生三个非常快的尖峰，然后周期性地放电到 $V_c$。相反的“非周期性爆发”如图 9d 所示。设置与周期性突发的设置相同，不同之处在于 $V_d$ 设置为 $V_(d d)$。

#h2([3　超低频混合 CMOS 忆阻硅神经元])

尖峰神经元的同步和记忆被广泛接受并解释为生物大脑中神经元信号处理（例如识别、感知和意识）的基本机制\[17, 34, 35, 36, 37, 38, 39, 40\]。在神经形态工程中，为了模拟神经元活动，实现了将这些生物机制转移到电子电路的多种方法\[10, 41, 42, 43\]。近年来的研究表明，由张弛振荡器和忆阻器件组成的混合 CMOS 忆阻硅神经元构建的神经拟态系统是神经拟态计算的一种有前途的候选者，因为它们允许人们以高能效和高封装密度的方式详细模拟神经元同步和突触功能 \[11, 19, 22, 44, 45, 46, 47, 48, 49\]。图 10 给出了一个例子。它展示了一项基于两个离散自持张弛振荡器与掺银-$T i O_(2 - x)$-Al 忆阻器件耦合的实验，以模拟神经元集成的基础耦合和自主同步方案\[22\]。更具体地说，两个固有振荡频率分别为 543 Hz 和 414 Hz 的张弛振荡器通过包含单个忆阻器件的电阻电容网络进行脉冲耦合。正如预期的那样观察到同步过程，即左侧“慢速”振荡器最终跟随右侧“快速”振荡器。

#figimg("10", [两个相互耦合的自持张弛振荡器的离散设置框图，固有频率分别为 $f_(1 N) =$ 414 Hz 和 $f_(2 N) =$ 543 Hz。 M(x,t)（中）是忆阻电阻网络，其中x是存储过程的状态变量], "/figures/ch15_fig10.png", width: 95.3%)

该实验成功证明，通过两个张弛振荡器的忆阻脉冲耦合，生物学的两个相关动态方面（记忆和同步）可以转移到小型紧凑系统中的电子电路中。未来，大规模脉冲耦合忆阻振荡器网络的构建预计将有助于模拟更高的认知功能和感知过程。超大规模集成（VLSI）电路因其多种优点而被证明是一种可行的解决方案：高度复杂的神经网络连接、高效的并行计算和实时处理\[7, 12, 19, 20, 50\]。然而，为了将图10中给出的实验中的设计直接转移到神经形态VLSI网络，实验中的振荡器结构有两个限制：首先，振荡器基于可编程单结晶体管（PUT；2N2067）、分立电阻器和电容器。需要寻找一种新的电路结构来使用VLSI中的基本元件（即CMOS晶体管）来替代PUT；此外，上述实验中振荡器的振荡频率和静态功耗受到分立电阻和电容的限制。特别是对于生物频率应用（频率应小于100赫兹及以下），在定制片上设计中实现超大电阻或电容来满足超低频要求是不可行的。因此，迫切需要一种新型集成弛豫型振荡器。

在本节中，我们提出了一种混合 CMOS 忆阻硅神经元的研究，该神经元由采用 CMOS 技术设计和实现的单片超低频张弛振荡器和前面介绍的模拟忆阻器件组成。首先介绍了所提出的张弛振荡器的电路设计、仿真和测量结果。然后，通过电阻耦合系统的实验来解释和检验脉冲耦合振荡器的原理。最后，通过忆阻耦合系统的实验演示了自主同步过程。这种混合 SiN 具有很强的生物学导向性，为大型神经形态 VLSI 系统铺平了道路。

本节介绍采用 130 nm IHP 技术制造的弛豫型振荡器的设计、振荡机制、仿真和测量结果。采用3.3 V电源电压来满足用于实现片上振荡器之间耦合的模拟忆阻器件的状态转换要求。为了使振荡器自维持，这里采用负微分电阻（NDR）电路。

所提出的集成自持张弛振荡器\[9\]的架构如图11所示。为了克服先前实验中振荡器结构引起的超大电阻或电容集成的障碍，它采用pA级的充电电流来实现ms级的充电时间和生物振荡频率。仅 MOS 电流基准 $I_(R E F)$ (1 nA) \[51\] 的输出电流通过两对 NMOS 电流镜（N3 和 N4、N3 和 N5）以及两对 PMOS 电流镜（P1 和 P3、P2 和 P4）进行镜像，以提供充电电流 $I_c$ (250 pA) 和输出级电流分别为 $I_o$ (3 nA)。为了提高电流镜的精度，采用了共源共栅电流镜结构（但此处未示出）。此外，输出级电流$I_o$流入可配置的二极管连接的堆叠NMOS晶体管（N6、N7、N8和N9）以产生输出电压$V_g$，其调节负微分电阻（NDR）电路的阈值电压$V_(t h G)$\[52\]。它避免了图10所示的实验设计的结构中电阻器尺寸或功耗的困难权衡。NDR电路由PMOS晶体管P5、一对NMOS晶体管N1和N2以及可配置的二极管连接的堆叠NMOS晶体管组成。

通过对可编程电容器 $C_c$ 应用数字配置，可以调节振荡频率。它由大小为 1、2、4、8 和 16 $C_0$ 的二进制加权电容组成。考虑芯片面积和减少寄生效应，单位电容$C_0$设计为0.94 pF，尺寸为25 $mu$m $times$ 25$mu$m。这使得编程范围为 0.94 pF 至 30 pF。另外，可调晶体管N2可以调整NDR区域。另一个可配置模块是二极管连接的堆叠 NMOS 晶体管，它将输出电压 $V_g$ 控制在 2.6–2.8 V 范围内，以确保忆阻器件的状态转换。

#figimg("11", [所提出的振荡器原理图，旨在代表图 10 中的分立振荡器。输出电压端口 $V_g$ 是与外部的接口], "/figures/ch15_fig11.png", width: 95.3%)

#figimg("12", [振荡器输出电压$V_g$与内部电位$V_a$和$V_c$的时序图； $t_c$ 表示充电 $C_c$ 所需的时间，而 $t_d$ 为其放电时间 ($C_c = 4.7$} pF, f $=$ 19.7 Hz)], "/figures/ch15_fig12.png", width: 95.3%)

图 12 示出了在 f= 19.7 Hz 和 $C_c$= 4.7 pF 条件下电压 $V_a$、$V_g$ 和 $V_c$ 的时序图。当电路上电时，$V_a$ 和 $V_g$ 的电位为零，P5 截止。来自 P3 的恒定充电电流 $I_c$ 开始流入可编程电容器 $C_c$，电位 $V_a$ 线性上升至 $V_(a H)$。同时，来自P4的输出级电流$I_o$流入二极管连接的堆叠NMOS晶体管并产生输出电压$V_g$。为了确保 P5 在 $V_a$ 到达 $V_(a H)$ 之前保持关闭，输出电压 $V_g$ 应在 $V_a$ 达到 $V_(a H)$ 之前达到 $V_(g H)$。 $V_g$从0到$V_(g H)$的时间取决于输出级电流$I_o$和$C_L$端口的寄生电容。考虑到来自 I/O Pad 的寄生电容和 PCB 上的附加测试点，为了确保 $V_g$ 更早到达 $V_(g H)$，这里选择的 $I_o$ (3nA) 比 $I_c$ (250pA) 大 12 倍。当电压$V_a$达到NDR的开启电压$V_(t h G)$（即图12中的$V_(a H)$）时，晶体管P5导通，$C_c$开始放电，$I_c$电流流入N1。它产生电位 $V_c$ 并打开 N2。在设计中，N2 的尺寸足够大，当其 $V_(g s)$ 等于 $V_c$ 并具有较小的漏源电压 $V_(d s)$（即 $V_g$）时，N2 的尺寸足以吞噬来自 $I_o$ 的所有电流。 N2的漏源电压随即被拉低（即输出电压$V_g$被拉低为$V_(g L)$）。这加速了 $C_c$ 的放电并生成尖峰信号 $V_c$。

电容$C_c$放电，直到电压$V_a$达到$V_(a L)$，N1和N2的栅极电压$V_c$也下降，从而减少N2的漏极电流。 $I_o$ 流回二极管连接的堆叠 NMOS 晶体管。因此，$V_g$ 变高并关闭 P5。然后，下一个充电阶段开始。从图12的仿真波形可以看出，$V_a$是锯齿型信号，$V_g$是矩形脉冲型信号，$V_c$是神经元尖峰型信号。

#figimg("13", [$V_a$–$I_c$不同N2值的直流特性，显示负微分电阻区域。随着 N2 尺寸 (W/L) 的增加，NDR 面积减小], "/figures/ch15_fig13.png", width: 95.3%)

具有不同大小的 N2 的所提出的振荡器的 $V_a$–$I_c$ DC 特性如图 13 所示。NDR 区域的宽度随 N2 的大小而变化；例如，N2的长宽比为240，当$V_a$小于$V_(t h G)$时，P5被截断。当$V_a = V_(t h G)$时，P5导通，振荡器进入NDR区域，其中电压$V_a$随着$I_c$的增加而减小。

负电阻区域一直延伸到谷点，其中电流由 $I_(s a t)$ 定义。超过谷点后，$V_a$ 的进一步增加会导致 $I_c$ 的增加。该区域就是所谓的饱和区域，在为基于振荡的应用设计的电路中应避免该区域。选择合适的N2大小，以保证充电电流$I_c$应大于$I_(t h G)$，从而保证振荡器的开启，且不超过$I_(s a t)$。为此，为了确保$I_c$（即250pA）处于NDR区域，N2的W/L应小于240。在设计中，考虑到工艺偏差，N2的W/L确定为220，并在振荡器中添加4位晶体管组来校准N2的大小。晶体管组的单位尺寸为 $W \/ L = 1 mu$m/1 $mu$m。

#figimg("14", [核心面积为 0.05546 $upright("mm")^2$ 的芯片照片。该工作的三个主要部分，即电流基准（顶部）、振荡器核心（中间）和可编程电容器组（底部）如图所示], "/figures/ch15_fig14.png", width: 95.3%)

#figimg("15", [布局后模拟和测量振荡频率以及计算的每个尖峰能量与可编程电容的关系], "/figures/ch15_fig15.png", width: 95.3%)

#figimg("16", [测量电流与 IC 数量的关系], "/figures/ch15_fig16.png", width: 95.3%)

如图14所示，芯片布局的总面积为0.05546 mm$""^2$，包括电流基准、可编程电容器组和振荡器的核心。单个振荡器的模拟静态功耗为 24 nW，不包括电流基准的功耗，因为电流基准将与未来神经形态网络中的其他振荡器共享。电流基准的功耗为255 $mu$W。图 15 根据布局后仿真和测量结果总结了不同配置下所提议振荡器的性能。每个尖峰能量定义为单个振荡器核心在尖峰周期内积分的功耗（有功功率）。布局后仿真表明，其变化范围为 0.8 nJ/尖峰至 7.12 nJ/尖峰，并且振荡频率可通过对片上电容器进行编程在 3.15 至 81.30 Hz 之间调节。总共对10个芯片进行了键合和测试。测试了电流基准的输出，如图 16 所示。七个芯片在低频神经形态应用的可接受范围内。与仿真结果相比，测试结果中芯片9的振荡频率在3.58至13.01 Hz之间可编程。当充电电容较小时（从 1 到 15 $C_0$），振荡频率相对较低，因为相对于较小的充电电容 $C_c$，PCB 和芯片封装的振荡器输入端的寄生电容相对较大。在神经形态网络应用的集成片上设计中可以减少寄生效应。

在之前的工作中，Ignatov 等人研究了由分立可编程单结晶体管 (PUT) 和数字型忆阻器件构建的两个弛豫型振荡器的耦合。本节讨论了两个片上振荡器之间的两种类型的耦合实验。第一个实验使用 RC 网络作为中介，旨在检查两个振荡器的同步功能。在第二个实验中，两个振荡器通过模拟忆阻器件耦合。由于其忆阻特性，该测试使我们能够进一步观察从不同步到同步的自主过渡过程。这个过渡阶段模仿神经元信号的同步过程\[45, 46\]。

两个振荡器通过 RC 网络的耦合系统如图 17 所示。耦合网络内的两个电容器 $C_1 = C_2$ 形成两个振荡器之间的直流电势去耦。由 $R_C$ 和 $C_1$ 连接的 $C_2$ 串联组成的耦合网络是一个无源高通滤波器，其截止频率 $f_c$ 由以下公式确定\[22\]：

#eqblock("3", $f_c = frac(1, pi R_c C_1)$)

在非耦合状态下（即没有 RC 网络），振荡器 1 的固有频率 $f_(1 N)$ 与振荡器 2 的固有频率 $f_(2 N)$ 不同。因此，$f_(1 N) < f_(2 N)$，频率差为 $Delta f_N = f_(2 N) - f_(1 N)$。

#figimg("17", [与RC网络的耦合测试], "/figures/ch15_fig17.png", width: 95.3%)

#figimg("18", [同步阶段耦合过程波形], "/figures/ch15_fig18.png", width: 95.3%)

RC网络耦合系统上电后，在$t_0$时，栅极电压$V_(g 1)$和栅极电压$V_(g 2)$被充电为$V_(g H)$（图18下图中的蓝色和绿色曲线）。此时，由于$V_(g 1) = V_(g 2)$，RC网络中没有电流流过。当电容器 $V_(a 1)$ 和 $V_(a 2)$ 充电时，来自振荡器 1 的电压 $V_(a H)$（图 18 上图中的绿色虚线曲线）和来自振荡器 2 的电压 $C_(c 1)$（图 18 上图中的蓝色虚线曲线）向 $C_(c 2)$ 线性上升分别为恒定充电电流$I_(c 1)$和$I_(c 2)$，如图18所示。由于$C_(c 1)$和$C_(c 2)$所选择的充电电容的差异，$V_(a 2)$提前达到开启电压$V_(a H)$ $V_(a 1)$，为$C_(c 2) < C_(c 1)$，在相同充电电流的条件下(即$I_(c 1) = I_(c 2) = I_c$)。同时，$V_(g 2)$ 在 $t_1$ 时刻先于 $V_(g 1)$ 下降。因此，从$V_(g 2)$到地存在一条低电阻信号路径，并且$V_(g 2)$的减小导致$V_(g 1)$和$V_(g 2)$之间的电压差。有电流通过 RC 网络从 $V_(g 1)$ 流向 $V_(g 2)$。当 $V_(g 2)$ 在 $V_(g L)$ 处下降为 $V_(g L) approx 0$ ($t_(1 d)$) 时，因此 $V_(g 1)$ 为

#eqblock("4", $V_(g p 1) = R_c dot.op I_(R C)$)

其中，$I_(R C)$为$t_(1 d)$时刻流经耦合电阻的电流。 $I_c$主要来自于$I_(O 1)$和$V_(g 1)$节点处寄生电容的放电电流。为了确保振荡器 1 跟随更快的振荡器 2（即两个振荡器同步），$V_(a H 1)$（$upright("V")_(upright("a1"))$ 时刻的 $t_(1 d)$ 的值）应该是大于 $V_(o n)$ 的阈值电压 $V_(g p 1)$，以便打开 pmos振荡器 1 中的晶体管 $P 5 \_ 1$ 并导致 $C_(c 1)$ 进入自放电状态。然后，由于$upright("V")_(upright("g1"))$振荡器1的开启，$V_(g L)$被下拉至$P 5 \_ 1$。之后，两个振荡器再次独立进入自维持充电状态，重复同步过程。结果，两个自持振荡器以相同的频率 $f_(2 N)$ 同步。

因此，RC耦合两个振荡器同步所需的$R_c$可以计算为

#eqblock("5", $V_(g p 1) = R_c dot.op I_(R C) lt.eq \( V_(a H 1) - V_(o n) \)$)

因此，

#eqblock("6", $R c lt.eq frac(\( V_(a H 1) - V_(o n) \), I_(R C)) \,$)

其中 $V_(a H 1)$ 由下式确定

#eqblock("7", $I_c dot.op t_(1 d) = V_(a H 1) dot.op C_(c 1)$)

因此，

#eqblock("7", $V_(a H 1) = frac(I_c dot.op t_(1 d), C_(c 1)) approx frac(I_c, f_(2 N) dot.op C_(c 1))$)

其中，$t_(1 d) approx T_2$。由 $I_c dot.op T_(1 N) = I_c \/ f_(1 N) = V_(a H) dot.op C_(c 1)$，其中，$T_(1 N)$ 是振荡器 1 的固有振荡周期，我们可以得到

#eqblock("8", $C_(c 1) = frac(I_c, f_(1 N) dot.op V_(a H)) .$)

代入方程式8 代入等式。 7、我们得到

#eqblock("9", $V_(a H 1) = V_(a H) dot.op f_(1 N) \/ f_(2 N) .$)

因此，

#eqblock("10", $R_c lt.eq frac(\( V_(a H) dot.op f_(1 N) / f_(2 N) - V_(o n) \), I_(R C)) = frac(\[ V_(a H) dot.op \( 1 - frac(Delta f_N, f_(2 N)) \) - V_(o n) \], I_(R C))$)

从方程。由图10可知，当两个振荡器的频率比$f_(1 N) \/ f_(2 N)$变小时(即$Delta f_N \/ f_(2 N)$较大)，$R_c$应该更小，这样两个振荡器才能同步。因此，我们可以得到以下结论：在相同的$f_(2 N)$值下，耦合电阻与频率比成正比，与频率差成反比。

为了验证上述结论，进行了五次实验，相应的结果总结在表1中。当频率比（$f_(1 N) \/ f_(2 N)$）从0.207变化到0.889时，相对频率差（$Delta f_N \/ f_(2 N)$）从0.793到0.111相同地减小，最大耦合电阻同步所需的 $R_c$ 从 564 k$Omega$ 增加到 251 M$Omega$。 $R_c$ 的变化符合我们的预期，因为等式： 10是通过忽略寄生因素得出的。

#tab("1", [同步最大耦合电阻测量结果], table(
  columns: 6,
  stroke: 0.45pt + luma(165),
  inset: (x: 5pt, y: 4pt),
  align: (col, row) => if col == 0 { left + top } else { center + top },
  table.hline(stroke: 0.85pt + accent),
  table.header([#strong[振荡器]], [#strong[充电电容($C_0$)]], [#strong[振荡器的固有频率(Hz)]], [#strong[频率。比率（$f_(1 N) \/ f_(2 N)$）]], [#strong[频率。差异。 ($Delta f_N \/ f_(2 N)$)]], [#strong[耦合电阻 ($M Omega$)]]),
  table.hline(stroke: 0.55pt + accent),
  [f1], [32], [2.8], table.cell(rowspan: 2)[0.207], table.cell(rowspan: 2)[0.793], table.cell(rowspan: 2)[0.564],
  [f2], [2], [13.5],
  [f1], [16], [4.5], table.cell(rowspan: 2)[0.333], table.cell(rowspan: 2)[0.667], table.cell(rowspan: 2)[0.599],
  [f2], [2], [13.5],
  [f1], [9], [6.4], table.cell(rowspan: 2)[0.475], table.cell(rowspan: 2)[0.526], table.cell(rowspan: 2)[0.701],
  [f2], [2], [13.5],
  [f1], [32], [2.8], table.cell(rowspan: 2)[0.622], table.cell(rowspan: 2)[0.378], table.cell(rowspan: 2)[11],
  [f2], [29], [4.5],
  [f1], [20], [4.0], table.cell(rowspan: 2)[0.889], table.cell(rowspan: 2)[0.111], table.cell(rowspan: 2)[251],
  [f2], [29], [4.5],
  table.hline(stroke: 0.85pt + accent),
))

在本节中，选择模拟忆阻器件作为耦合系统中的耦合元件。这里，使用与上面介绍的 DBMD 具有相似电气特性的器件。这些器件采用 HfO$""_2$ 而不是 Nb$""_x$O$""_y$。虽然典型的 |J|-V 曲线如下所示，但器件性能的详细分析将在其他地方发布。该电路演示了由于模拟忆阻器件中的电阻变化而产生的自主锁相和频率同步过程。

为了测试忆阻耦合系统的性能，将两个振荡器与模拟忆阻器件组装在单个测试 PCB 中，如图 19a 所示。测试PCB的结构如图19b所示。具有较低振荡频率的振荡器1 $f_(1 N)$和具有较高振荡频率的振荡器2 $f_(2 N)$分别通过串联的直流去耦电容器$C_1$和$C_2$连接到忆阻器件的顶部和底部电极（BE）。在缓冲 AD820 放大器之后，使用 PicoScope 3000 系列混合信号示波器记录两个振荡器的栅极电压（$V_(g 1)$ 和 $V_(g 2)$），该放大器具有高输入阻抗低输入偏置电流，以减少信号电流的损耗。

#figimg("19", [忆阻耦合测试系统], "/figures/ch15_fig19.png", width: 95.3%)

包含模拟忆阻器件的 $5 thin times thin 5$ mm$""^2$ 芯片的布局如图 20a \[48\] 所示。它包含 25 个子单元，排列成 5x5 阵列。除2个子单元（Tcells，灰色框）包含测试结构外，其余23个子单元均可用于实验。面积大小从 100 $mu$m$""^2$ 增加到 2500 $mu$m$""^2$ \[图 20b 中用“1”到“6”编号\] 的六个器件位于单个子单元 \[23, 48\] 中。为了将忆阻器件与两个振荡器连接起来，将芯片粘合到图20c所示的JLCC 44芯片载体上，并对一些面积为400 $mu$m$""^2$（尺寸3）的器件进行引线键合以进行实验。基于 HfO$\| italic("J") \| - italic("V")$ 的器件的典型 $""_2$ 磁滞如图 20d 所示。然后将JLCC 44芯片载体放入测试PCB上的PLCC 44插座中，连接两个振荡器，如图19所示进行实验。

#figimg("20", [a 包含模拟忆阻器件的 $5 thin times thin 5$ mm$""^2$ 芯片的布局。 b 子单元的布局。 c 芯片粘在 JLCC 44 芯片载体上并进行引线键合。 d 基于 HfO$\| italic("J") \| - italic("V")$ 的器件的典型 $""_2$ 磁滞], "/figures/ch15_fig20.png", width: 84.8%)

如上所述，频率比($f_(1 N)$/$f_(2 N)$)越大，同步所需的耦合电阻就越大。因此，当频率比（$f_(1 N)$/$f_(2 N)$）很大时，两个振荡器可以立即同步，而无需小的耦合电阻。忆阻器件的初始电阻值足够小，足以实现它们的相互耦合和同步。然而，对于较小的频率比 ($f_(1 N)$/$f_(2 N)$)，两个振荡器需要较小的耦合电阻来实现同步。当初始电阻值不够小时，只要忆阻器件的电阻逐渐减小至式(1)定义的$R_c$即可。 10、两个振荡器可以同步。

#figimg("21", [忆阻耦合的同步过程： 上图：$f_1$和$f_2$是两个自持振荡器的瞬态频率变化。忆阻器件的连续电阻变化引起异步阶段（DS阶段）、中间阶段（I阶段）和同步阶段（S阶段）。中图：$V_(g 1)$和$V_(g 2)$信号的瞬态波形。下图：$V_(g 1)$和$V_(g 2)$信号在非同步阶段（黄色背景）和同步状态（绿色背景）的瞬态波形放大，整个同步过程中对应的时隙分别由中图中的黄色条和绿色条标记], "/figures/ch15_fig21.png", width: 95.3%)

图 21 显示了两个振荡器与忆阻器件耦合的代表性同步过程。本实验中使用了面积大小为 400 $mu$m$""^2$ 的器件，在图 20b 中编号为“3”。通过考虑器件的开关动态和保持特性，两个振荡器1和2的固有频率分别为$f_(1 N)$ = 2.24 Hz和$f_(2 N) =$ 5.90 Hz。最初，由于忆阻器件的高电阻，两个自维持振荡器无法同步（即它们处于异步状态（DS））。在振荡器2的每个放电周期中，当$V_(g 1)$达到$V_(g p 1) = R_M dot.op I_M$（约0V）时，$V_(g 2)$被下拉至$V_(g L)$，其中$R_M$为忆阻器件的电阻， $I_M$ 是振荡器 2 每次放电期间流经忆阻器件的电流。因此，较快振荡器（在本例中为振荡器 2）的每次放电都会触发 $V_(g 1)$ 放电为 $V_(g p 1)$。在此期间，施加在忆阻器件的顶部电极和忆阻器的底部电极上的电压$V_(g p 1)$为$V_(g L)$。电压差发生在较快振荡器的每个放电周期，并逐渐改变忆阻器件的电阻值。只要耦合忆阻器件的电阻下降小于由式(1)计算出的$R_c$。如图10所示，然后$V_(g p 1) lt.eq V_(a H 1) - V_(o n)$，振荡器1可以跟随振荡器2的节奏。在这个实验中，大约125秒后，由于忆阻器件从高电阻状态到低电阻状态的状态转换，两个振荡器同步。

在图21的上图中，给出了振荡器1和2的瞬态频率变化。在异步状态阶段（DS阶段），振荡器1的频率等于其固有频率（$f_1 = f_(1 N) =$ 2.24 Hz，由0.3 V阈值电压计算）。在前 66 秒内，振荡器网络保持不同步，直到达到中间阶段（I 阶段）。中间状态的特征在于振荡器1的频率以不规则的时间间隔在频率$f_(2 N)$和$f_(1 N)$之间跳跃。中间阶段结束，直到 125 秒达到同步阶段（S 阶段），此时两个振荡器的相位和频率同步。在同步状态阶段，振荡器2的每个$V_(g 2)$脉冲触发振荡器1完全放电并产生全栅极脉冲(即$V_(g 1)$的幅度从$V_(g H)$到地)。振荡器 2 在整个时间段内以其固有频率 $f_(2 N)$ 振荡。

#h2([4　结论])

在这项工作中，两种类型的生物学上合理的硅神经元已在集成电路技术中实现。第一个低功耗尖峰硅神经元受到数学 Izhikevich 模型的启发，并由采用 0.35 $mu$m CMOS 技术实现的张弛振荡器构建。在低功耗工作模式下，它实现了每个尖峰的能耗为 8$tilde.op$10 pJ，并且仿真结果展示了两个耦合神经元的同步过程。测量结果表明，它可以模仿各种生理上可观察到的尖峰模式。这种面积和能量高效的全 CMOS 硅神经元可用作集成在大规模模拟 VLSI 系统中的通用神经元电路。第二种超低频混合 SiN 可实现低于 100 Hz 的生物尖峰频率，且能耗在 0.8–7.12 nJ/尖峰范围内。为了模拟基本的神经网络，提出了两个由外部模拟忆阻器件耦合的集成超低频张弛振荡器。介绍并分析了这种基本神经网络的自主神经元同步过程。在 CMOS 技术中实现生物学上合理的振荡器以及在硅晶圆上制造的模拟忆阻器件为未来实现大规模混合模拟集成神经网络铺平了道路。

#h2([参考文献])

#reflist(([Darwin, C.: On the origin of species: a facsimile of the first edition. Harvard University Press (1964)],
  [Brodal, P.: The Central Nervous System: Structure and Function. Oxford University Press (2004)],
  [Bullmore, E., Sporns, O.: Complex brain networks: graph theoretical analysis of structural and functional systems. Nat. Rev. Neurosci. 10, 186–198 (2009)],
  [Poon, C.-S., Zhou, K.:Neuromorphic silicon neurons and large-scale neural networks. Front. Neurosci. 5 (2011)],
  [Chicca, E., Indiveri, G.: A recipe for creating ideal hybrid memristive-CMOS neuromorphic processing systems. Appl. Phys. Lett. 116, 120501 (2020). https:\/\/doi.org/10.1063/1.5142089],
  [Beyond von Neumann. Nat. Nanotechnol. 15, 507 (2020). https:\/\/doi.org/10.1038/s41565-020-0738-x],
  [Mead, C.: Analog VLSI and Neural Systems. Addison-Wesley, Reading, MA (1989)],
  [Mead, C.: Neuromorphic electronic systems. Proc. IEEE 78(10), 1629–1636 (1990). https:\/\/doi.org/10.1109/5.58356],
  [Cheng, X., Birkoben, T., Kohlstedt, H., Bahr, A.: A CMOS integrated low-power, ultra-low-frequency relaxation oscillator for neuromorphic applications. In: 2021 IEEE 64th International Midwest Symposium on Circuits and Systems (MWSCAS), 978-1-6654-2461-5/21 (2021)],
  [Torrejon, J., Riou, M., Araujo, F.A., Tsunegi, S., Khalsa, G., Querlioz, D., Bortolotti, P., Cros, V., Yakushiji, K., Fukushima, A., Kubota, H., Yuasa, S., Stiles, M.D., Grollier, J.: Neuromorphic computing with nanoscale spintronic oscillators. Nature 547, 428–431 (2017)],
  [Mahadevaiah, M.K., Perez, E., Wenger, Ch., Grossi, A., Zambelli, C., Olivo, P., Zahari, F., Kohlstedt, H., Ziegler, M.: Reliability of CMOS Integrated Memristive HfO2 Arrays with Respect to Neuromorphic. In: Computing IEEE International Reliability Physics Symposium (IRPS) (2019)],
  [Chicca, E., Stefanini, F., Bartolozzi, C., Indiveri, G.: Neuromorphic electronic circuits for building autonomous cognitive systems. Proc. IEEE 102, 1367–1388 (2014)],
  [Wijekoon, J.H.B., Dudek, P.: Compact silicon neuron circuit with spiking and bursting behaviour. Neural Netw. 21(2), 524–534 (2008). (The official journal of the International Neural Network Society)],
  [Oh, S., Shi, Y., del Valle, J. et al.: Energy-efficient Mott activation neuron for full-hardware implementation of neural networks. Nat. Nanotechnol. 16, 680–687 (2021). https:\/\/doi.org/10.1038/s41565-021-00874-8],
  [Jiao, X., Akhlaghi, V., Jiang, Y., Gupta, R. K.: Energy-efficient neural networks using approximate computation reuse. In: 2018 Design, Automation & Test in Europe Conference & Exhibition (DATE), pp. 1223–1228 (2018). https:\/\/doi.org/10.23919/DATE.2018.8342202],
  [Pfeiffe, M., Pfeil, T.: Deep learning with spiking neurons: opportunities and challenges. Front. Neurosci. 12 (2018)],
  [Von der Malsburg, C.: The Correlation Theory of Brain Function. Models of Neural Networks, pp. 95–119. Springer New York (1994)],
  [Kasabov, N., Sengupta, N., Scott, N.: From von Neumann, John Atanasoff and ABC to Neuromorphic computation and the NeuCube spatio-temporal data machine. In: 2016 IEEE 8th International Conference on Intelligent Systems (IS), pp. 15–21 (2016). https:\/\/doi.org/10.1109/IS.2016.7737434],
  [Ziegler, M.: Memristive Devices for Neuronal Systems. Postdoctoral thesis. Christian-Albrechts-Universität zu Kiel, Faculty of Engineering (2015)],
  [Douglas, R., Mahowald, M., Mead, C.: Neuromorphic analogue VLSI. Ann. Rev. Neurosci. 18, 255–281 (1995)],
  [Gerstner, W., Kistler, W.M.: Spiking Neuron Models: Single Neurons, Populations, Plasticity. Cambridge University Press (2002)],
  [Ignatov, M., Hansen, M., Ziegler, M., Kohlstedt, H.: Synchronization of two memristively coupled van der pol oscillators. Appl. Phys. Lett. 108(8), 084–105 (2016)],
  [Hansen, M., Ziegler, M., Kolberg, L., Soni, R., Dirkmann, S., Mussenbrock, T., Kohlstedt, H.: A double barrier memristive device. Sci. Rep. (2015)],
  [Hansen, M., Ziegler, M., Kohlstedt, H.: Double barrier memristive devices for neuromorphic computing. In: IEEE International Conference on Rebooting Computing (ICRC) (2016)],
  [Solan, E., Dirkmann, S., Hansen, M., Schroeder, D.,Kohlstedt, H., Ziegler, M.,Mussenbrock, T., Ochs, K.: An enhanced lumped element electrical model of a double barrier memristive device. J. Phys. D Appl. Phys. 50 (2017)],
  [Hansen, M., Zahari, F., Ziegler, M., Kohlstedt, H.: Double-barrier memristive devices for unsupervised learning and pattern recognition. Front. Neurosci. 11 (2017)],
  [Hansen, M., Zahari, F., Kohlstedt, H., Ziegler, M.: Unsupervised Hebbian learning experimentally realized with analogue memristive crossbar arrays. Sci. Rep. 8, 8914 (2017)],
  [Strobel, J., Hansen, M., Dirkmann, S., Neelisetty, K.K., Ziegler, M., Haberfehlner, G., Popescu, R., Kothleitner, G., Chakravadhanula, V.S.K., Kübel, C., Kohlstedt, H., Mussenbrock, T., Kienle, L.: In depth nano spectroscopic analysis on homogeneously switching double barrier memristive devices. J. Appl. Phys. 121(24), 245307 (2017)],
  [Dirkmann, S., Hansen, M., Ziegler, M., Kohlstedt, H., Mussenbrock, T.: The role of ion transport phenomena in memristive double barrier devices. Sci. Rep. 6 srep35686 (2016)],
  [Zahari, F., Schlichting, F., Strobe, J., Dirkmann, S., Cipo, J., Gauter, S., Trieschmann, J., Marquardt, R., Haberfehlner, G., Kothleitner, G., Kienle, L., Mussenbrock, T., Ziegler, M., Kersten, H. and Kohlstedt, H.: Correlation between sputter deposition parameters and I-V characteristics in double-barrier memristive devices. J. Vac. Sci. Technol. B 37, 061203 (2019)],
  [Izhikevich, E.M.: Simple model of spiking neurons. IEEE Trans. Neural Netw. 14(6), 1569–1572 (2003)],
  [Hodgkin, A.L., Huxley, A.F.: A quantitative description of membrane current and its application to conduction and excitation in nerve. J. Physiol. 117, 500–544 (1952)],
  [Knight, B.W.: Dynamics of encoding in a population of neurons. The J. General Physiol. 59, 734–766 (1972)],
  [Engel, A.K., Fries, P., Singer, W.: Dynamic predictions: oscillations and synchrony in top-down processing. Nat. Rev. Neurosci. 2, 704–716 (2001)],
  [Gerstner, W., Kistler, W. M., Naud, R., Paninski, L.: Neuronal Dynamics: From Single Neurons to Networks and Models of Cognition. Cambridge University Press (2014)],
  [Buzsáki, G.: Rhythms of the Brain. Oxford University Press (2006)],
  [Singer, W.: Neuronal synchrony: a versatile code for the definition of relations. Neuron 24, 49–65 (1999)],
  [Singer, W., Gray, C.M.: Visual feature integration and the temporal correlation hypothesis. Ann. Rev. Neurosci. 18, 555–586 (1995)],
  [Von der Malsburg, C.: The what and why of binding. Neuron 24, 95–104 (1999)],
  [Fries, P.: A mechanism for cognitive dynamics: neuronal communication through neuronal coherence. Trends Cogn. Sci. 9(10), 474–480 (2005)],
  [Nikonov, D.E., Csaba, G., Porod, W., Shibata, T., Voils, D., Hammerstrom, D., Young, I.A., Bourianoff, G.I.: Coupled-oscillator associative memory array operation for pattern recognition. IEEE J. Explor. Solid-State Comput. Dev. Circ. 1, 85–93 (2015)],
  [Raychowdhury, A., Parihar, A., Smith, G.H., Narayanan, V., Csaba, G., Jerry, M., Porod, W., Datta, S.: Computing with networks of oscillatory dynamical systems. Proc. IEEE 107(1) (2019)],
  [Csaba, G., Porod, W.: Coupled oscillators for computing: a review and perspective. Appl. Phys. Rev. (2020)],
  [Zahari, F., Hansen, M., Mussenbrock, T., Ziegler, M., Kohlstedt, H.: Pattern recognition with TiOx-based memristive devices. AIMS Mater. Sci. (2015)],
  [Ignatov, M.: Emulation of Neural Dynamics in Neuromorphic Circuits Based on Memristive Devices. Doctoral thesis, Christian-Albrechts-Universität zu Kiel, Faculty of Engineering (2017)],
  [Ignatov, M., Ziegler, M., Hansen, M. Kohlstedt. H.: Memristive stochastic plasticity enables mimicking of neural synchrony: memristive circuit emulates an optical illusion. Sci. Adv. 3, e1700849 (2017)],
  [Hansen, M., Zahari, F., Kohlstedt, H., Ziegler, M.: Unsupervised Hebbian learning experimentally realized with analogue memristive crossbar arrays. Sci. Rep. (2018)],
  [Hansen, M.: On the Development of Memristive Devices for Electroforming-free and Analog Memristive Crossbar Arrays. Doctoral thesis, Christian-Albrechts-Universität zu Kiel, Faculty of Engineering (2017)],
  [Wenger, C., Zahari, F., Mahadevaiah, M. K., Perez, E., Beckers, I., Kohlstedt, H., Ziegler, M.: Inherent stochastic learning in CMOS integrated HfO2 arrays for neuromorphic computing. IEEE Electron Device Lett. (2019)],
  [Liu, S., Kramer, J., Indiveri, G., Delbrück T., Douglas, R.: Analog VLSI. MIT Press (2002)],
  [Sayed, G.M., Mendoza-Ponce, P., Krautschneider, W., Kuhl, M.: Ultra-low-power self-biased 1 nA current reference circuit for medical monitoring devices in 350 nm and 180 nm cmos technology. In: ANALOG 2018; 16th GMM/ITG-Symposium, pp. 1–4 (2018)],
  [Gonzalez, G.: Foundations of Oscillator Circuit Design. Artech House (2007)],))
