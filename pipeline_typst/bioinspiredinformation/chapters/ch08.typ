#import "../template.typ": *

#h1([第 8 章　利用忆阻网络的仿生计算波数字方法])

#align(center)[#text(size: 9.7pt, fill: luma(68))[Dennis Michaelis、Karlheinz Ochs]]

#block(width: 100%, above: 0.55em, below: 1.05em)[
  #set par(first-line-indent: (amount: 2em, all: true), leading: 0.76em, spacing: 0.65em)
  #set text(size: 9.55pt, fill: luma(42))
  #text(weight: "bold", fill: accent)[摘要]　仿生计算是一种很有前途的方法，可以解决对于最先进的计算方法来说过于复杂的问题。这是一个高度跨学科的研究领域，因为它需要专业知识，范围从理解生物有机体（心理学、生理学、动物学、生物学、生物化学）到构建电路（电气工程、物理学）。本章重点介绍理论电路设计和概念，以抽象地将生物行为映射到理想化电路。我们利用特殊的数字仿真技术作为数字复制电路的工具，从而弥合从生物行为观察到硬件电路设计的差距。应用示例包括神经元振荡器的参数优化、步态模式生成、多神经元通信、神经可塑性和视错觉。实现多种仿生电路设计的基本电路元件是忆阻器，它本质上是一个具有记忆功能的电阻器。由于忆阻器很难用当前的技术水平制造，因此数字仿真器是加速开发周期和研究下一代电路的有用工具。
  #v(0.18em)
  #set text(size: 9.1pt, fill: luma(58))
  #text(weight: "bold", fill: accent)[关键词]　忆阻器 · 电路 · 仿真 · 神经形态工程 · 自组织
]

#blist(([生物医学微器件],
  [生物纳米电子学],
  [仿生工程],
  [基因电路工程],
  [仿生技术],
  [仿生机器人],
  [神经形态计算中的忆阻器件],))

#h2([1　简介])

值得注意的是，数字仿真器与硬件仿真器不同，并且自然具有一些优点，尽管它通常更难构建。硬件模拟器使用电气设备来模拟所需电气系统的行为。由于电路中电压和电流的信号处理意义的固有计算并行性，这样的仿真电路是一种强大的工具。然而，此类仿真器通常是硬连线的，并且感兴趣系统中的参数变化需要重新设计电气硬件\[1, 2\]。这使得硬件仿真器有些不灵活，因为需要对仿真电路中的电气设备进行物理交换，有时甚至需要部分或完全重新设计电路。相反，软件仿真可以以数字方式改变参数值。这不仅可以实现简单且省时的参数更改，还可以进行操作内参数操作，这意味着甚至可以在运行时更改参数。因此，参数优化和敏感性分析等程序是可能的，如\[3\]中所示。然而应该提到的是，数字仿真是有代价的。首先，需要在模数（A/D）和数模转换器（D/A）的帮助下实现适当的接口\[4\]。其次，与硬件仿真器相比，数字仿真器的设计通常更加复杂，因为在有限精度算术下运行的数字仿真器不得改变整个系统的稳定性。

#h2([2　数字仿真技术])

波数字概念 \[5\] 考虑了上述所有内容，并且在这里被用作数字仿真技术，因为众所周知，它可以保留数字信号处理意义上的无源性等能量特性 \[6, 7\]。它产生了一种计算量大的并行算法，可以在 DSP 或 FPGA 和 ASIC 上实现，用于集成电路中的实时应用\[8, 9\]。下面给出了波浪数字概念的简短概述。

#figimg("1", [用电量 u、i（左）和用端口电阻 R（右）定义波量 a、b 的端口], "/figures/ch08_fig01.png", width: 95.3%)

图1中的电压u和电流i通过任意正常数R（称为端口电阻）和双射变换与入射波a和反射波b相关

#eqblock("1", $mat(delim: "[", a; b) = mat(delim: "[", 1,  #hide[-] R; 1,  - R) mat(delim: "[", u; i) \, quad R > 0 .$)

因此，为了获得基于参考电路的波动数字模型，必须将所有电气设备及其基尔霍夫互连网络分别在波动数字域中逐端口转换，然后再次逐端口连接它们。例如，由以下描述的电阻电压和电流源

#eqblock("2", $u = e - R_0 i quad upright("and") quad i = j - G_0 u \,$)

分别具有源电阻 $R_0$ 或源电导 $G_0$ 和输入 e、j。使用双射变换（1），它们的波数字流图描述为

#eqblock("3", $a = \[ 1 - 𝜚 \] e + 𝜚 b quad upright("and") quad a = \[ 1 + 𝜚 \] R j + 𝜚 b \,$)

分别为 $𝜚 = \[ R_0 - R \] \/ \[ R_0 + R \]$，参见表 1. 在理想源的情况下，内部电阻消失，因此

#eqblock("4", $R_0 = 0 arrow.l.r.double 𝜚 = - 1 quad upright("and") quad G_0 = 0 arrow.l.r.double 𝜚 = 1 \,$)

得到简化的表达式

#eqblock("5", $a = 2 e - b quad upright("and") quad a = 2 R j + b .$)

#tab("1", [波浪数字源], table(
  columns: 3,
  stroke: 0.45pt + luma(165),
  inset: (x: 5pt, y: 4pt),
  align: (col, row) => if col == 0 { left + top } else { center + top },
  table.hline(stroke: 0.85pt + accent),
  table.header([#strong[元素]], [#strong[电路]], [#strong[波流图]]),
  table.hline(stroke: 0.55pt + accent),
  [电压源], [], [],
  [电流源], [], [],
  table.hline(stroke: 0.85pt + accent),
))

其他选定的非电抗元件包括电阻器，其特点是

#eqblock("6", $u = Z i quad arrow.l.r.double quad b = 𝜚 a \,$)

与 $𝜚 = \[ Z - R \] \/ \[ Z + R \]$。由于梯形积分规则在无源性和稳定性方面的有益特性\[6\]，在离散化和部署梯形积分规则后，电容器和电感器成为波数字域中的简单延迟元件。通过定义步长$T = t_k - t_(k - 1)$，可以得到

#eqblock("7", $b \( t_k \) = a \( t_(k - 1) \) quad upright("and") quad b \( t_k \) = - a \( t_(k - 1) \) \,$)

分别针对电容器和电感器，在将其端口电阻分别选择为 $R = T \/ \[ 2 C \]$ 和 $R = \[ 2 L \] \/ T$ 后。其对应的波形数字流程图如表2所示。

#tab("2", [精选波形数字电抗元件], table(
  columns: 3,
  stroke: 0.45pt + luma(165),
  inset: (x: 5pt, y: 4pt),
  align: (col, row) => if col == 0 { left + top } else { center + top },
  table.hline(stroke: 0.85pt + accent),
  table.header([#strong[元素]], [#strong[电路]], [#strong[波流图]]),
  table.hline(stroke: 0.55pt + accent),
  [电容器], [], [],
  [电感器], [], [],
  table.hline(stroke: 0.85pt + accent),
))

现在已经介绍了选定的电气设备及其相应的波流图，下面讨论它们的端口连接。由于所有波量始终与其各自的端口电阻相关，因此只有具有相同端口电阻的元件才能立即连接。虽然某些元件允许任意（但为正）选择端口电阻（例如电阻器），但其他元件则不提供这种自由度，例如电容器或电感器。为了仍然能够连接具有不同端口电阻的元件，使用代表基尔霍夫并联和串联互连的并联和串联适配器。描述基尔霍夫串联互连的基本方程是

#eqblock("8", $bb(1)^T bold(u) = 0 quad upright("and") quad bold(i) = bb(1) i_0 \,$)

其中 $bb(1) = \[ 1 dots.h 1 \]^T$ 是适当维度的全一向量。当电量被波量代替时，参见。 (1)、关系式

#eqblock("9", $bold(b) = \[ bold(1) - bold(gamma) bb(1)^T \] quad upright("with") quad gamma = frac(2 bold(R) bb(1), bb(1)^T bold(R) bb(1))$)

出现，其中 $bold(1)$ 是合适维度的单位矩阵，$bold(R) = upright("diag")_(mu = 1)^n R_mu$，其中 $R_mu$ 是第 $mu$ 个端口的端口电阻。同样，基尔霍夫并行互连描述为

#eqblock("10", $bb(1)^T bold(i) = 0 quad upright("and") quad bold(u) = bb(1) u_0$)

在电域中，产生波动关系

#eqblock("11", $bold(b) = \[ bb(1) bold(gamma)^T - bold(1) \] quad upright("with") quad gamma = frac(2 bb(1)^T bold(G), bb(1)^T bold(G) bb(1)) \,$)

与 $bold(G) = bold(R)^(- 1)$。基尔霍夫串联和并联适配器各自的波形数字符号如表3所示。

#tab("3", [Wave 数字适配器], table(
  columns: 3,
  stroke: 0.45pt + luma(165),
  inset: (x: 5pt, y: 4pt),
  align: (col, row) => if col == 0 { left + top } else { center + top },
  table.hline(stroke: 0.85pt + accent),
  table.header([#strong[元素]], [#strong[电路]], [#strong[波流图]]),
  table.hline(stroke: 0.55pt + accent),
  [四口并联], [], [],
  [四端口串联], [], [],
  table.hline(stroke: 0.85pt + accent),
))

#h2([3　忆阻神经元振荡器])

著名的 Morris-Lecar 模型是描述神经元膜电位行为的二阶模型 \[10\]。其电路结构如图2（左上）所示，基本方程为

#eqblock("12", $C frac(upright("d") u, upright("d") t) = i_(upright("App")) - g_(upright("Ca")) \( u \) \[ u - E_(upright("Ca")) \] - z upright("G")_(upright("K1")) \[ u - E_(upright("K")) \] - upright("G")_(upright("L")) \[ u - E_(upright("L")) \] \,$)

与非线性电阻器和忆阻器描述

#eqblock("13", $g_(upright("Ca")) \( u \) & = G_(upright("Ca1")) sigma (frac(u - upright("U")_(upright("Ca1")), upright("U")_(upright("Ca2")))) \,$)

#eqblock("14", $frac(upright("d") z, upright("d") t) & = \[ z_oo \( u \) - z \] upright("F")_(upright("K")) cosh (frac(u - upright("U")_(upright("K1")), 2 upright("U")_(upright("K2")))) \, quad upright("with") quad z_oo \( u \) = sigma (frac(u - upright("U")_(upright("K1")), upright("U")_(upright("K2")))) \,$)

分别，其中 $sigma \( dot.op \)$ 是 sigmoid 函数，电容器对变化的膜电位进行建模，$E_(upright("L"))$ 和 $G_(upright("L"))$ 对漏电流行为进行建模。 $E_(upright("Ca"))$ 是实现具有生物学意义的钙 (Ca) 浓度值的电压偏移，并且 (13) 描述的非线性电阻器 $g_(upright("Ca")) \( u \)$ 模拟 Ca 通道的打开和关闭行为。同样，电压偏移 $E_(upright("K"))$ 旨在实现具有生物学意义的钾 (K) 浓度值，并且 (14) 描述的忆阻器 $W_(upright("K")) \( z \, u \)$ 模拟 K 通道的打开和关闭行为 \[11\]。这里的非线性电阻器模拟钙通道的打开和关闭行为，而忆阻器则解释钾通道的打开和关闭行为。

#figimg("2", [Morris-Lecar 神经元模型的波数字流图。其与电路（左上）的结构、端口对应关系变得明显], "/figures/ch08_fig02.png", width: 87.9%)

动作电位的一个基本重要阶段是超极化阶段，其中膜电位暂时降至静息电位以下。这与多种学习机制相关，例如尖峰时间依赖性可塑性\[12\]。 \[11\] 中给出的参数集的问题是，对于所施加电流 $i_(upright("App"))$ 的多个值，超极化相位缺失。为了尽可能找到存在超极化相位的参数集，进行了基于波数字仿真的参数优化\[3\]。电路的波形数字模型如图 2（右下）所示，是通过电路的电气元件和基尔霍夫互连结构的端口转换而获得的。因此，电路和波形数字流程图之间的结构相似性是显而易见的。在那里，某些波量之间的隐含关系以橙色突出显示。为了处理这些问题，使用了定点迭代\[13\]。由于波浪数字模型具有实时能力，因此操作中的参数操作可以在运行时实现参数优化。

对于仿真结果，在左侧端口放置一个理想电流源来模拟施加的电流 $i_(upright("App"))$，并在右侧端口观察所得的膜电位。图 3 给出了以 \[11\] 的最新参数作为参考并与 \[3\] 优化参数进行比较的对恒定输入 $i_(upright("App")) = 69 med upright(mu A)$ 的反应的动作电位出现。

#figimg("3", [具有来自 \[3\] 的优化参数的 Morris-Lecar 模型的恒定电流与 \[11\] 中的参数相比], "/figures/ch08_fig03.png", width: 95.3%)

以下为收集整理。参考参数组的膜电位永远不会低于其静息电位$Phi_(upright("ref")) = - 60.86 med upright("mV")$。重要的超极化阶段确实缺失的亮点。相反，优化后的参数导致膜电位下降更深，同时静息电位$Phi_(upright("opt")) = - 49.35 med upright("mV")$增加。这导致了明显的超极化阶段，如图 3 中的绿色区域所示。总之，通过波数字模型进行了复杂的操作中参数优化，从而产生了生物学上更有意义的行为。

#h2([4　刺激驱动的拓扑形成])

忆阻器是一种适合监督拓扑形成的电气器件，这方面的首次预研究已在\[14\]中完成。为了扩展这个概念，我们考虑了神经元的描述性草图及其耦合强度，如图 4(i) 所示。它们特别用于生物学中以可视化神经元设置\[15\]。在这种情况下，节点象征神经元，箭头代表（单向）突触。这些数字表示 0 和 1 之间的耦合强度，其中 $+$ 和 - 符号分别代表兴奋性和抑制性耦合。由于多种原因，基于这些描述的电路的合成具有挑战性。当旨在实现单向突触耦合时，可能会出现最大的问题，因为电路中电压和电流的传播等效应通常不是单向的，因此无法摆脱反馈。

#figimg("4", [(i)：具有耦合强度和抑制/兴奋耦合的概念神经元网络，以负/正符号表示。 (ii)：合成波流图], "/figures/ch08_fig04.png", width: 95.3%)

下面解释图 4(ii) 的波浪数字模型如何实现这些任务。为此，这里将波数字概念用作建模工具，因为该过程在波域而不是电域中更直观，随后将变得显而易见\[16\]。最后，由于其与最终波形数字模型直接对应，因此获得了适当的电路。随后在狗的步态模式的背景下验证该模型。图 5 显示了所提出的突触模型来综合图 4(i) 的场景。它由一个四端口环行器和两个附加电阻 $R_1$ 和 $R_2$ 组成，这两个电阻负责耦合强度和耦合类型（正反射系数的激励或负反射系数的抑制）。为了解释其功能，反射系数表示为

#eqblock("15", $𝜚_mu = frac(R_mu - R, R_mu + R) \, med mu in { 1 \, 2 } .$)

在本文中，这些反射系数的特殊情况很有趣。具体来说，它认为

#eqblock("16", $R_mu arrow.r oo quad & arrow.l.r.double quad 𝜚_mu = 1 \,\
R_mu arrow.r 0 quad & arrow.l.r.double quad 𝜚_mu = - 1 \,\
R_mu = R quad & arrow.l.r.double quad 𝜚_mu = 0 .$)

可以看出，整个频谱 $𝜚_mu in \[ - 1 \, 1 \]$ 都经历过，并且反射系数的符号由电阻值 $R_mu$ 是否小于或大于循环电阻 R 来确定。特别有趣的是 $R_mu = R$ 的情况，因为这导致 $𝜚_mu = 0$。这种情况很特殊，因为它允许单向耦合。当功率流计算为

#eqblock("16", $mat(delim: "[", p_(upright("pre,in")); p_(upright("post,in"))) = mat(delim: "[", 0,  𝜚_2^2; 𝜚_1^2,  0) mat(delim: "[", p_(upright("pre,out")); p_(upright("post,out"))) \,$)

哪里

#eqblock("18", $p_(upright("pre,in")) = frac(b_(upright("pre"))^2, 4 R) \, med p_(upright("pre,out")) = frac(a_(upright("pre"))^2, 4 R) \, #h(2em) p_(upright("post,in")) = frac(b_(upright("post"))^2, 4 R) \, med p_(upright("post,out")) = frac(a_(upright("post"))^2, 4 R)$)

以及突触前和突触后端口的总功耗

#eqblock("19", $p_(upright("pre")) = p_(upright("pre,in")) - p_(upright("pre,out")) \, #h(2em) p_(upright("post")) = p_(upright("post,in")) - p_(upright("post,out")) .$)

很明显，$𝜚_1 = 0$ 禁止任何能量从突触前神经元流向突触后神经元，反之亦然。$𝜚_2 = 0$。因此，如果反射系数之一为零，则可以实现单向耦合；如果两者都为零，则可以实现完全去耦。有了这些见解，就可以合成与图 4(i) 场景相对应的电路，如图 4(ii) 所示。很明显，与电量的描述相比，散射参数描述的性质与概念图更加相似。因此，根据具体情况，波数字概念不仅可以成为一种强大的仿真技术，而且还可以成为一种多功能建模工具，可以实现在电领域中相当不直观但在波领域中很容易访问的视角。

#figimg("5", [左：提议的突触模型设计为波数字模型。右：其对应的电路], "/figures/ch08_fig05.png", width: 95.3%)

为了验证上述概念的正确功能，我们检查了狗步态模式背景下的一个简单应用示例。更具体地说，研究了跑步、起搏和小跑的步态模式。为了分析这些模式，创建了两个具有以下特征的子组 $cal(S)_1$ 和 $cal(S)_2$

#nlist(([1. 子组内的每个组件都与同一子组内的每个其他组件同步（组内同步），],
  [2. 子组 $cal(S)_1$ 的每个分量与子组 $cal(S)_2$ 的每个分量都是异步的（组间异步）。],))

通过这些分类，可以通过将狗的四条腿分配给子组 $cal(S)_1 \, cal(S)_2$ 来建立上述三种步态模式。

#figimg("6", [四个互连、优化的 Morris-Lecar 神经元振荡器的输出信号模仿狗的步态，从奔跑 ($t lt.eq T_1$) 到起搏 ($T_1 < t lt.eq T_2$)、小跑 ($T_2 < t lt.eq T_3$) 到静止 ($t > T_3$)。每种颜色代表狗腿的运动，如顶部所示], "/figures/ch08_fig06.png", width: 95.3%)

对于仿真场景，四个优化的波数字神经元振荡器，参见。教派。如图 3 和 \[3\] 所示，每个神经元都与狗的一条腿相关联，如图 6 顶部草图所示。它们代表了负责腿运动的神经元群。这方面的第一个结果已发表在\[16\]中。选择的神经元振荡器模型是图 2 中优化的 Morris-Lecar 神经元模型，其参数如 \[3\] 中提到的。图 6 顶部的草图表示组内同步（实线箭头）和组内异步（虚线箭头）。这里，组内同步是通过与边权重$+ 1$的双向耦合来实现的，而组内异步是通过与边权重$- 1$的双向耦合来实现的。尽管为四个神经元的膜电位选择了任意但不同的初始条件，但仅在两次振荡后就实现了所需的模式，并且确实代表了走狗的步态模式，参见。图 6. 在 $t = T_1$ 处，边缘权重突然改变为起搏步态模式。请注意，尽管拓扑变化是突然的，但过渡行为实际上是平滑且稳定的。事实上，在切换后的前四次振荡期间，几乎看不到相位变化，只是幅度暂时减小。请注意，在过渡阶段，神经元的潜在突触互连与其相对行为不匹配。因此，它们会破坏性地相互作用，直到这个过渡阶段完成。这是在 $t = T_1 = 250 thin upright("ms")$ 之后大约 10 次振荡后的情况。当突触耦合权重再次改变以模仿 $t = T_2 = 1000 thin upright("ms")$ 的小跑步态模式时，可以观察到类似的行为。在过渡阶段，神经元活动和潜在突触互连的星座不一致，振幅会衰减。然后，在大约 6 次振荡后，膜电位的相对位置开始变化，直到在大约 14 次振荡后完成。请注意，此处突触耦合权重的变化再次突然，但过渡仍然平滑。这是非常理想的，因为这意味着狗能够改变步态而不翻倒。在 $t = T_3 = 1625 thin upright("ms")$ 处，当前激励莫里斯-勒卡神经元的电流被关闭，因此仅在一次振荡后就以平稳的方式实现了静止。总而言之，成功地模拟了狗从奔跑到静止的减速过程，在此过程中模仿了其多种步态模式。值得一提的一个重要细节是，在此应用示例中，超极化阶段始终存在，这可以通过动作电位最小值始终超过静息电位 $Phi_(upright("opt")) = - 49.35 thin upright("mV")$ 来观察。这再次凸显了改进的Morris-Lecar神经元模型\[3\]。

同样明显的是，这里提出的步态模式生成器与神经元活动的同步密切相关，以形成具有生物学意义的行为。关于线性（化）电路同步的更一般的研究已经在\[17, 18\]以及伊辛机\[19\]的背景下进行。此外，在这种情况下的第一个结果引发了更复杂的结果，在步态模式生成\[20\]和步态模式分类\[21\]的情况下结合了轴突生长。

#figimg("7", [设置迷宫来模拟两个神经元的通信，它由节点 $phi_mu$ 及其互连 $cal(C)_mu$ 组成], "/figures/ch08_fig07.png", width: 95.3%)

需要研究如何将信息从原始神经元最佳地传输到目标神经元，即以最小的延迟量。这个问题可以通过图论来表述，其中节点代表神经元，边缘模仿突触。这样做的任务类似于解决迷宫，其中迷宫的入口说明原始神经元，出口说明目标神经元。这里利用的模拟并行性不同于计算并行性，并且使得问题的解决方案能够优于所有已知的图论算法\[22\]。迷宫的结构代表神经网络的结构，其中假设仅存在最近邻突触耦合并且存在障碍物，例如障碍物。墙意味着这些特定的相邻神经元之间不存在突触耦合。第一次预调查已在\[23\]中完成。该概念还可用于确定最长而不是最短路径，这也是一个计算复杂的问题\[24\]。

将所有神经元电位 $phi_(mu nu)$ 和所有突触电流 $j_kappa$ 分别堆叠在向量 $bold(phi)$ 和 $bold(j)$ 中，允许迷宫拓扑的压缩表示法，参见图 7. 突触电压 $bold(v)$ 由各个神经元电位差获得，可表示为

#eqblock("17", $bold(v) = bold(N)^T bold(phi) \( u \) \,$)

其中 $bold(N)$ 是关联矩阵，电压 u 是起始神经元电位 $phi_mu = u$ 和目标神经元电位 $phi_nu = 0$ 之间的电位差。因此，根据特勒根定理，突触电流 $bold(j)$ 和神经元电流 $bold(i)$ 之间的关系为

#eqblock("18", $bold(i) = bold(N j) \,$)

其中 $i = - bold(e)_mu^T bold(i) = bold(e)_nu^T bold(i)$。

#figimg("8", [双神经元通讯的突触模型], "/figures/ch08_fig08.png", width: 91.4%)

突触模型模拟双向（两个开关都闭合）或单向（仅一个开关闭合）连接或根本没有连接（两个开关都打开），如图 8 所示。这是因为开关决定电流是否可以流过磁感应器 $W'_kappa \, W''_kappa$。这里，使用了\[25\]中开发的具有 RRAM 单元物理意义参数的波数字模型。该设备以其快速切换行为而著称，这里利用它来尽快实现迷宫的最终状态。因此，突触电流 $bold(j)$ 和电压 $bold(v)$ 通过 $bold(j) = bold(W) \( bold(z) \, bold(v) \) thin bold(v)$ 相关，与突触电压和神经元电流相结合，参见(17) 和 (18) 产生 i 和 u 之间的非线性关系

#eqblock("19", $i = bold(e)_nu^T bold(N W) \( bold(z) \, bold(N)^T bold(phi) \( u \) \) thin bold(N)^T bold(phi) \( u \) \,$)

通过使用定点迭代来求解 u、i 和 $bold(z)$ \[23\] 之间的隐式关系，可以在波数字域中进行数值求解。根据蔡氏闭包定理，忆阻网络可以概括为单个忆阻器，参见\[26\]。仿真参数如表4所示，下面研究两种仿真场景。

#tab("4", [迷宫忆阻器仿真参数], table(
  columns: 2,
  stroke: 0.45pt + luma(165),
  inset: (x: 5pt, y: 4pt),
  align: (col, row) => if col == 0 { left + top } else { center + top },
  table.hline(stroke: 0.85pt + accent),
  table.header([#strong[$i_0$ = 38.74 $mu$ $upright("A")$]], [#strong[$R_0$ = 10 $upright(k Omega)$]]),
  table.hline(stroke: 0.55pt + accent),
  [$u_0$ = 0.5 $upright("V")$], [$S_(upright("p"))$ = $- 50$ $upright(H z \/ V)$],
  [N = 1.5], [$S_(upright("n"))$ = $- 0.4$ $upright(H z \/ V)$],
  [$beta$ = 0.1], [$U_(upright("tp"))$ = 1 $upright("V")$],
  [$gamma$ = 3.8], [$U_(upright("tn"))$ = $- 0.5$ $upright("V")$],
  table.hline(stroke: 0.85pt + accent),
))

场景 1 涉及一个大小为 $20 times 20$ 的迷宫，如图 9（左上）所示。源神经元（入口）将信息传输到目标神经元（出口）的通信路径只有三种可能。作为对输入电压斜坡 e 的响应的电流过程显示在右侧。每个凹口代表所有 RRAM 单元沿着特定路径的切换，这可以用作检测机制。由于此处电流在总忆阻最小的路径中最高，因此按照路径长度升序分别在 $t = 13 thin upright("ms")$、$t = 32 thin upright("ms")$ 和 $t = 39 thin upright("ms")$ 处找到可能的通信路径。在场景 2 中，尺寸更大的迷宫 $50 times 50$，参见。对图（左下）进行了研究，其右侧再次显示了电流的过程。单个凹口表示仅存在单个可能的通信路径。请注意，设置发现通信路径的时间点也是 $t = 13 thin upright("ms")$。这与第一个场景中所需的时间相同，迷宫要小得多，才能找到最短的通信路径。请记住，第一种情况需要 361 个连接元件，因此需要 722 个 RRAM 单元，而第二种情况需要六倍多（2401 个连接元件，4802 个 RRAM 单元）。

#figimg("9", [具有从入口到出口的三种可能路径的 $20 times 20$ 迷宫（以橙色、绿色和蓝色突出显示）（左上）与只有一条路径的 $50 times 50$ 迷宫（左下）的比较。 $20 times 20$ 和 $50 times 50$ 迷宫的水流路线分别显示在右上角和右下角], "/figures/ch08_fig09.png", width: 95.3%)

这导致了一个违反直觉的结论：迷宫的大小对收敛时间的影响可以忽略不计。这是由于固有的大规模模拟并行性，也是本文研究的计算复杂问题可以通过忆阻电路有效解决的原因。虽然在第一种情况下使用了输入电压 $e = 180 thin upright("V")$，但与使用输入电压 $e = 500 thin upright("V")$ 的第二种情况相比，需要大约三倍的电压来补偿时间要求，但值得注意的是，与迷宫大小无关，所提出的设置需要相同的收敛时间来找到最短通信路径。此外，由于设置中存在大量忆阻器件，因此在\[23\]中研究了此处提出的波形数字仿真和电路仿真软件 LTspice 之间的运行时比较。尽管场景不同，但在相同的计算设备上发现了波数字仿真的运行时间优势为 300 倍。

在这里，一个感兴趣的神经元旨在找到最优的，例如与神经网络一部分的所有其他神经元的最短通信路径。基本概念在\[27\]中提出，在\[24\]中扩展以解决最长路径问题，在\[28\]中扩展以模拟神经可塑性。图 10 显示了多个神经元最佳通信路径的基本场景。

#figimg("10", [适应和优化意味着的基本场景：设置自组织地确定延迟最少的路径，并让所有其他路径消失以提高能源效率], "/figures/ch08_fig10.png", width: 95.3%)

其中，三个互连的神经元被描绘为具有不同的时间延迟，例如可以与其轴突长度相关联。例如，动作电位可以从神经元 $cal(N)_(cal(A))$ 传播到神经元 $cal(N)_(cal(B))$，延迟时间为 $tau$。对于神经元 $cal(N)_(cal(B))$ 和 $cal(N)_(cal(C))$ 之间的通信也是如此。然而，神经元 $cal(N)_(upright("A"))$ 和 $cal(N)_(cal(C))$ 之间的通信需要三倍的时间，即 $3 tau$。从 $cal(N)_(cal(A))$ 的角度来看，向 $cal(N)_(upright("C"))$ 传输信息有两种可能性：第一，直接路径，需要 $3 tau$ 的时间延迟。其次，$cal(N)_(cal(B))$ 上的路径，总共需要 $2 tau$。就时间延迟而言，第二个选择显然比第一个选择更好，因此应该使用。这将使 $cal(N)_(cal(A))$ 和 $cal(N)_(cal(C))$ 之间的突触连接过时。由于保持这条路径（轴突、轴突末端、突触）存活需要能量，因此从能量角度来看，让这条路径关闭是有意义的，如图 11（右）所示。

#figimg("11", [左：具有密集突触连接的初始神经元网络。右图：只有神经元 $cal(A)$ 和网络中所有其他神经元之间能够实现最小延迟通信的突触连接仍然存在，所有其他神经元都消失了。神经元 $cal(E)$ 和 $cal(F)$ 之间的突触是在神经元 $cal(C)$ 和 $cal(F)$ 之间的突触受损后形成的], "/figures/ch08_fig11.png", width: 95.3%)

以下步骤的目标是合成一个本质上包含上述机制的电路。首先，问题被抽象地表示为图，其中神经元由节点模拟，突触连接由有向边模拟。然后，边权重代表路径的相应时间延迟。这通过示例的方式可视化为图 11（左）中的九个神经元设置 $cal(N)_(cal(A)) \, dots.h \, cal(N)_(cal(I))$。这样，找到从神经元 $cal(N)_(cal(A))$ 到所有其他神经元 $cal(N)_(cal(B)) \, dots.h \, cal(N)_(cal(I))$ 的最小通信路径的问题就变成了寻找最小生成树的问题，其中 $cal(N)_(cal(A))$ 是根。此前，存在解决此问题的非电路方法，例如 Dijkstra、A\*、Bellman-Ford 或 Floyd-Warshall 算法 \[29\]。除其他功能外，这些算法的不同之处在于对图中拓扑和成本信息的访问。除了固有的有利收敛时间\[30\]之外，在无监督学习的背景下，最小生成树问题的自组织电路解决方案也是可取的，因为电路本身会发现信息传输的最佳通信结构。无监督学习在其他领域也很有趣，例如应用基于电路的解决方案的模式识别\[31\]。如图 12 所示，通过综合神经元（节点）和突触（边缘）来设计本质上找到最小生成树的电路。

#figimg("12", [模拟图 11 神经元网络中神经可塑性的电路概念], "/figures/ch08_fig12.png", width: 95.3%)

在那里，使用两种不同类型的磁感应器。神经元由 $mu$ 索引 memductor 表示，由方程描述

#eqblock("20a", $i_mu & = W_mu \( z_mu \) u_mu \,$)

#eqblock("20b", $W_mu \( z_mu \) & = frac(W_0^(upright("N")) thin W_1^(upright("N")), W_1^(upright("N")) + z_mu [W_0^(upright("N")) - W_1^(upright("N"))])$)

其中 $W_mu \( z_mu \)$ 是磁导，$z_mu$ 是内部状态。这里，$z_mu = 0$表示神经元导磁体处于高电导状态$W_0^(upright("N"))$，而$z_mu = 1$表示神经元导磁体处于低电导状态$W_1^(upright("N"))$。状态方程描述为

#eqblock("21", $dot(z)_mu & = g \( u_mu \) [sigma \( u_mu \) sigma \( z_mu \) + sigma \( - u_mu \) sigma \( 1 - z_mu \)] \,\
g \( u_mu \) & = S_(upright("N")) [u_mu - u_p] sigma \( u_mu - u_p \) + S_(upright("N")) [- u_mu + u_n] sigma \( - u_mu + u_n \) \,$)

其中 $sigma \( dot.op \)$ 是 Heaviside 函数，$S_(upright("N"))$ 是从 $W_0^(upright("N"))$ 到 $W_1^(upright("N"))$ 变化的陡度，反之亦然，$u_(upright("p"))$ 是设定电压，$u_(upright("n"))$ 是复位电压。神经元 $mu$ 和神经元 $nu$ 之间的突触由双索引 memductor 模型描述

#eqblock("22a", $j_(mu nu) & = W_(mu nu) \( z_(mu nu) \) v_(mu nu) \,$)

#eqblock("22b", $W_(mu nu) \( z_(mu nu) \) & = frac(W_0^(upright("S")) thin W_1^(upright("S")), W_1^(upright("S")) + z_(mu nu) [W_0^(upright("S")) - W_1^(upright("S"))])$)

及其状态方程

#eqblock("23", $dot(z)_(mu nu) & = g \( v_(mu nu) \) [sigma \( v_(mu nu) \) sigma \( z_(mu nu) \) + sigma \( - v_(mu nu) \) sigma \( 1 - z_(mu nu) \)] + S_(upright("R")) sigma \( z_(mu nu) - 0.1 \) \,\
g \( v_(mu nu) \) & = S_(upright("S")) [v_(mu nu) - v_(upright("p"))] sigma \( v_(mu nu) - v_(upright("p")) \) + S_(upright("S")) [- v_(mu nu) + v_(upright("n"))] sigma \( - v_(mu nu) + v_(upright("n")) \) \,$)

其中，$S_(upright("R"))$ 是保持特性的幅度，$S_(upright("S"))$ 是从 $W_0^(upright("S"))$ 到 $W_1^(upright("S"))$ 变化的陡度，反之亦然，$v_(upright("p"))$ 是设定电压，$v_(upright("n"))$ 是复位电压。另外，为了使电路正常工作，\[27\]中详细解释了

#eqblock("24", $W_0^(upright("S")) gt.double W_0^(upright("N")) gt.double W_1^(upright("S")) gt.double W_1^(upright("N")) .$)

必须持有。牢记上述细节，图 11（左）的设置由图 12 所示的电路综合而成。

该机制的工作原理如下。假设所有神经元磁导器最初处于高电导状态，所有突触磁导器处于低电导状态，根神经元 $cal(N)_(upright("A"))$ 连接到理想电压源 e 模仿其膜电位活动。当直接连接到根磁感应器的突触磁感应器经历足够的磁通量时，它们转变为高电导状态。此时，根memductor和新到达的神经元memductor大致处于相同的电压电位。因此，该神经元磁感应器几乎承受来自 e 的所有电压。由于神经元磁感应器的定向方式使得它们在经历负电压时（即在超极化阶段）转变为低电导状态，因此它被用作一种机制来发出信号，表明已找到通往该神经元的最小延迟路径。为了进一步说明这个过程，图 11（左）的初始神经元群被认为处于尚未适应环境的状态。为此目的，对图 12 中相应的忆阻电路进行了仿真，其参数如表 5 所示。突触和神经元忆阻器的初始状态分别选择为 $z_0^(upright("S")) = 0.7$ 和 $z_0^(upright("N")) = 0$，输入信号由一系列动作电位给出，$U_1 = - 0.75 thin upright("V")$、$U_2 = 4 thin upright("V")$ 和周期 $T_(upright("e")) = 1 thin upright("s")$。

#tab("5", [仿真参数], table(
  columns: 3,
  stroke: 0.45pt + luma(165),
  inset: (x: 5pt, y: 4pt),
  align: (col, row) => if col == 0 { left + top } else { center + top },
  table.hline(stroke: 0.85pt + accent),
  table.header([#strong[$W_0^(upright("S"))$ = 1 $upright("S")$]], [#strong[$v_(upright("p"))$ = 0 $upright("V")$]], [#strong[$u_(upright("p"))$ = 6 $upright("V")$]]),
  table.hline(stroke: 0.55pt + accent),
  [$W_0^(upright("N"))$ = 1 $upright("mS")$], [$v_(upright("n"))$ = $- 1$ $upright("V")$], [$u_(upright("n"))$ = $- 0.74$ $upright("V")$],
  [$W_1^(upright("S"))$ = 1 $mu upright("S")$], [$S_(upright("S"))$ = $- 1.2$ $upright(H z \/ V)$], [$S_(upright("N"))$ = $- 100$ $upright(k H z \/ V)$],
  [$W_1^(upright("N"))$ = 1 $upright("nS")$], [$S_(upright("R"))$ = 0.1 $upright(H z \/ V)$], [],
  table.hline(stroke: 0.85pt + accent),
))

所有突触磁导状态的行为如图 13 所示，其中作为最佳突触结构形成一部分的所有突触状态在顶部可视化，所有其他状态在底部可视化。

#figimg("13", [属于最优通信结构（上）和不属于最优通信结构（下）的所有突触忆阻器的仿真结果], "/figures/ch08_fig13.png", width: 95.3%)

特别是，首先在 $cal(N)_(cal(A))$ 找到路径 $cal(N)_(cal(B))$ 到 $t_1 = 0.45 thin upright("s")$，然后是路径 $cal(N)_(cal(B))$ 到 $cal(N)_(cal(C))$ 在 $t_2 = 1.35 thin upright("s")$，路径 $cal(N)_(cal(B))$ 到 $cal(N)_(cal(E))$ 在 $t_3 = 1.55 thin upright("s")$，路径 $cal(N)_(cal(C))$ 到 $cal(N)_(cal(F))$ 处的 $t_4 = 2.45 thin upright("s")$，路径 $cal(N)_(cal(E))$ 到 $cal(N)_(upright("D"))$ 处的 $t_5 = 4.25 thin upright("s")$，路径 $cal(N)_(cal(E))$ 到 $cal(N)_(cal(H))$ 以及路径 $cal(N)_(cal(F))$ 到 $cal(N)_(cal(I))$ 在 $t_6 = 5.45 thin upright("s")$，最后路径$cal(N)_(cal(D))$ 到 $cal(N)_(cal(G))$ 在 $t_7 = 6.35 thin upright("s")$。此时，设置中的所有神经元 $cal(N)_(upright("B")) \, dots.h \, cal(N)_(cal(I))$ 都可以从根神经元 $cal(N)_(cal(A))$ 到达。有三件事值得强调。首先，请注意，同时找到了到 H 的路径 E 和到 I 的路径 F，这表明不需要覆盖以前的状态。其次，请注意，从 $cal(N)_(cal(A))$ 的角度来看，通信路径是按照总延迟时间升序找到的。最后，与图 13（底部）所示的磁感状态相关的所有突触都不是最佳通信结构的一部分，因此从能量效率的角度来看必须消失。该电路通过状态不处于高电导状态的所有磁感来识别那些突触。图 11（右）中的蓝色通信路径可视化了正确的解释。

然而，在 $t_8 = 9.76 thin upright("s")$ 时，memductor $W_(cal(C)) cal(F)$ 从电路中移除，以解决可能由事故或疾病引起的神经网络损坏。由于从 $cal(N)_(upright("C"))$ 到 $cal(N)_(cal(F))$ 的路径是先前最优通信结构的一部分，因此 $cal(N)_(cal(A))$ 无法再与神经网络的所有神经元进行通信。具体来说，神经元 $cal(N)_(cal(F))$ 和 $cal(N)_(cal(I))$ 受到影响。然而，电路能够自我修复这种损坏。在 $t_9 = 12.21 thin upright("s")$ 处短时间后，memductor $W_(cal(E)) cal(F)$ 转变为高电导状态，表明之前在 $cal(N)_(upright("E"))$ 和 $cal(N)_(cal(F))$ 现在已重新创建。现在，根神经元 $cal(N)_(cal(A))$ 可以再次与神经元 $cal(N)_(cal(F))$ 和 $cal(N)_(cal(I))$ 进行通信，如图 11 中的绿色箭头（右）所示。请注意，与已经建立但不完整的结构相比，电路总是会本质上找到一种方法来自我修复通信结构，并以最小的变化量进行修复。通过该电路综合和随后的仿真结果表明，该结构可以同时实现节能和容错。两者都是经常与人脑相关的功能，通常需要相互权衡，需要投入更多的能量才能实现冗余，从而保证容错能力。

#h2([5　视错觉的基本决策问题])

视错觉与联想学习密切相关。它们还表明，我们永远会做出无意识的决定，例如，当我们遇到视错觉时，我们就会意识到它，因为有些事情似乎不对劲。这就是我们决策的局限性暴露出来的地方。联想学习或赫布学习是由 Hebb 开发的，通常被概括为“一起发射、连接在一起的细胞”\[32\]。它描述了相互活跃的突触前和突触后神经元之间突触耦合强度变化的规则。总的来说，它试图解释联想学习，但这是一个非常简单的解释，缺乏细节。例如，不考虑轴突引起的时间延迟。联想学习的一个著名例子是巴甫洛夫的狗\[33\]。在那里，人们观察到，每当给狗喂食时，它都会产生唾液。过了一段时间，巴甫洛夫发现，当实验室助理带着食物进入房间时，唾液已经产生了。他提出了这样的理论：狗学会了将助手的脚步与食物联系起来，因此脚步导致了唾液的产生。然后，他在给狗喂食前不久按响了铃，测试了这一理论。果然，重复几次这个过程后，即使铃声响起后没有给狗喂食，铃声一响，狗的嘴里就会产生唾液。他发现，两种刺激（铃声和食物）都必须在短时间内呈现，以便狗将这两个事件相互关联。从那时起，联想学习就被尝试在电路中复制，作为仿生行为的一个分支。在这种情况下，一种简单形式的联想学习是由带有神经元振荡器的简单忆阻网络合成的\[34\]。这种振荡器通常是非线性模型，参见。教派。 3. 一个众所周知的、经过充分研究的非线性振荡器模型是 Kuramoto 模型，它描述了一组多个互连系统 \[35\]。这里用它来模拟这样的神经元振荡器。整个集合 $Sigma_(upright("K"))$ 描述为

#eqblock("25", $Sigma_(upright("K")) : cases(delim: "{", dot(phi)_mu &  = omega + 1 / m sum_(nu = 1)^m kappa_(mu nu) sin \( phi_nu - phi_mu \), z_mu &  = phi_mu, y_mu &  = sin \( phi_mu \)) \,$)

其中 $mu = 1 \, dots.h \, m$，$phi_mu$ 是第 $mu$ 个振荡器的角度，$omega$ 是固有弧度频率，$kappa_(mu nu)$ 是非线性耦合因子，$z_mu$ 是向邻近子系统提供以下信息的输出： $phi_mu$ 和 $y_mu$ 是可以观察到振荡的输出。请注意，相位 $dot(phi)_mu$ 本身仅被积分，并且系统的振荡仅归因于非线性输出函数 $y_mu$。为了结合赫布学习规则，振荡器 $kappa_(mu nu)$ 和 $mu$ 之间的耦合强度 $nu$ 具有记忆功能

#eqblock("26", $dot(kappa)_(mu nu) = epsilon \[ alpha cos \( phi_nu - phi_mu \) - kappa_(mu nu) \] \,$)

其中 $epsilon.alt$ 是学习率，$alpha$ 决定新信息的权重。这里，余弦函数试图对关联学习规则进行建模，因为当相位 $phi_nu$ 和 $phi_mu$ 相似时它最大化，而当相移为 $pi$ \[36\] 时它最小化。对于电路综合过程，详细信息在\[37\]中详细阐述。图 14 的两个电路综合了如（25）中的 Kuramoto 模型。左侧电路的基本方程是

#eqblock("27", $dot(u)_mu = frac(T_0 I_0, C_0) omega - i_mu \,$)

其中$T_0 \, I_0 \, C_0$分别为归一化常数，单位为时间、电流和电容。 \[38\] 中提供了对具有自适应耦合的 Kuramoto 模型的详细分析。已经可以看出，（27）在以下条件下综合了（25）的第一个方程：

#eqblock("28", $i_mu = 1 / m sum_(nu = 1)^m kappa_(mu nu) sin (frac(u_mu - u_nu, U_0)) \,$)

其中 $U_0$ 是一个以电压为单位的归一化常数，而 $u_mu$ 与 $phi_mu$ 相关联。请注意，负号已包含在正弦函数的参数中。

#figimg("14", [代表 Kuramoto 模型的积分器电路（左）和用于描述来自积分器 $mu$（右）的积分器 $nu$ 输入信号的忆阻耦合元件], "/figures/ch08_fig14.png", width: 95.3%)

图 14 右侧电路具有以下方程

#eqblock("29", $j_(mu nu) = W_(mu nu) \( z_(mu nu) \, v_(mu nu) \) v_(mu nu) \, #h(2em) v_(mu nu) = u_mu - u_nu \,$)

与 $W_(mu nu) = 1 \/ M_(mu nu)$。忆阻互连的目标是对 (25) 中和的第 $nu$ 个元素进行建模。当耦合强度与磁感应器的状态以及相位差与磁感应器上的电压相关联时，可以实现这一点，例如 $kappa_(mu nu) = z_(mu nu)$ 和 $phi_mu - phi_nu = v_(mu nu)$。对于磁导，可以得出以下结论：

#eqblock("30", $W_(mu nu) = j_(mu nu) / v_(mu nu) = 1 / m z_(mu nu) thin upright("si") (v_(mu nu) / U_0) G_0 \,$)

其中 $G_0$ 是归一化常数，单位为电导。但必须指出的是，(30) 允许 $W_(mu nu) lt.eq 0$，因此通常不是被动的。这种忆阻器称为有源忆阻器\[26\]。然后通过对磁感应器状态方程进行适当建模来合成赫布学习规则 (26)

#eqblock("31", $dot(z)_(mu nu) = epsilon [alpha cos (v_(mu nu) / U_0) - z_(mu nu)] .$)

图 15 显示了使用全耦合互连网络合成四个 Kuramoto 振荡器的设置 \[37\]。

#figimg("15", [设置四个合成且完全耦合的 Kuramoto 振荡器，其导磁系数结合了 Hebbian 学习规则], "/figures/ch08_fig15.png", width: 95.3%)

下面，在建立波动数字模型之前，将对忆阻互连网络进行简要描述。为了获得任意数量的连接的仓本振荡器 m 的一般描述，电压和电流分别由向量 $bold(u) = \[ u_1 \, dots.h \, u_m \]^T$ 和 $bold(i) = \[ i_1 \, dots.h \, i_m \]^T$ 总结。请注意，在图 15 中，电流的方向 $j_(mu nu)$ 被选择为使得它们起源于较低级别的子系统并被引导至较高级别的子系统。这允许通过关联矩阵 $bold(N)$ 来表示互连结构。基尔霍夫节点和电流定律由下式给出

#eqblock("32", $bold(i) = bold(N j) \, #h(2em) bold(u) = bold(N)^T bold(v) \,$)

其中 j 是所有电流 $j_(mu nu)$ 的矢量，v 是与 $v_(mu nu)$、$mu \, nu = 1 \, dots.h \, m$ 互连的所有电压 $mu < nu$ 的矢量。利用这个符号，(29) 被重写为

借助式（32），振荡器电压和电流 $bold(u)$、$bold(i)$ 与互连网络的磁感应器之间的关系由下式描述：

#eqblock("34", $bold(i) = hat(bold(W)) bold(u) \, quad upright("with ") quad hat(bold(W)) = bold(N W) \( bold(z) \, bold(v) \) bold(N)^T \,$)

其中 $hat(bold(W)) = hat(bold(W)) \( bold(z) \, bold(v) \)$ 包含有关磁感和拓扑的信息。有了这些见解，不仅可以形成合成 Kuramoto 模型的基于向量的表示，而且还可以获得相应的波数字模型，参见。 \[37\]。在那里， $bold(R)_C = T \/ 2 C_0 bold(1) \, bold(R)_W = R_W bold(1)$，因此 $bold(R)_S = [bold(R)_C^(- 1) + bold(R)_W^(- 1)]^(- 1)$。 $R_W$的值本质上可以任意选择，只要$R_W > 0$即可，但它应该具有接近$W_(mu nu)$范围中间的值。这样做通常会产生良好的散射矩阵 $bold(S)_W$ 数值条件，其中

#eqblock("35", $bold(i) = hat(bold(W)) bold(u) quad arrow.l.r.double quad bold(a)_W = bold(S)_W bold(b)_W \, quad upright("with") quad bold(S)_W = \[ bold(R)_W^(- 1) + hat(bold(W)) \]^(- 1) \[ bold(R)_W^(- 1) - hat(bold(W)) \] .$)

#figimg("16", [通过图 15 的设置建模的视错觉], "/figures/ch08_fig16.png", width: 95.3%)

下面介绍了合成 Kuramoto 模型在视错觉背景下的应用示例。为此，考虑图16中描绘的视错觉。这里，图 15 的设置模拟了视错觉的四个相关方面，其中 $cal(N)_1 \, cal(N)_3$ 分别解释了水和云（背景）。 $cal(N)_2$ 负责对象中柱的底部，而 $cal(N)_4$ 负责中柱的顶部和云背景。显然，$cal(N)_4$ 的状态以及它是否与云或中间柱相关联是整个设置是视错觉的关键因素。由于中柱的底部和海洋在空间上很接近，因此初始化相应的仓本振荡器的相位也很接近。牌楼和云也是同样的道理。由于海洋和云层在空间上距离较远，最初它们的相位差较大。因此，选择了 $phi_1 = 0$、$phi_2 = - 0.1 pi$、$phi_3 = pi$ 和 $phi_4 = 0.9 pi$。此外，选择学习率 $epsilon.alt = 0.1$、新信息的权重 $alpha = 0.1$ 和固有弧度频率 $omega = 1 upright("s")^(- 1)$。相应的仿真结果如图 17 所示。可以看出，由于初始条件的影响，代表海洋背景的振荡器 $cal(N)_1$ 和 $cal(N)_2$ 和中柱下部一起发射。正如预期的那样，由于“细胞一起激发，连接在一起”\[32\]，这两个振荡器同步。这被解释为中柱底部与海洋的联系。同样的关联也发生在柱子的顶部和云上，由振荡器 $cal(N)_3$ 和 $cal(N)_4$ 表示。这个例子可能表明视错觉的产生是由于物体和背景之间矛盾关联的空间相关性。这种矛盾由图17中两个同步子组之间的大相移来表示。当然，人类能够在短时间内检测到这种矛盾并确定视错觉的起源。

#figimg("17", [四个振荡器形成两个同步组，后者处于反相配置，解释了视错觉的矛盾], "/figures/ch08_fig17.png", width: 95.3%)

#h2([6　结论])

由于其在信号处理意义上固有的大规模并行性，电路通常是复制生物系统的计算能力以及能量和空间效率的候选者。为了做到这一点，必须理解底层的生物系统，然后抽象地转移到硬件电路，使仿生计算成为一个高度跨学科的领域。在制造电路之前，必须设计理论电路来抽象地模拟生物行为并作为概念证明。这一目的已在本章介绍的各种应用中实现。波形数字概念已被用作仿真技术来数字复制这些理论电路。由于忆阻器是所有这些电路概念的核心，并且目前很难以当前的技术水平制造。因此，基于软件的预调查对于缩短开发周期非常有用，特别是因为波浪数字概念具有实时能力并提供操作中参数操作。例如，它已被用来优化著名的 Morris-Lecar 模型的参数，以显示更具生物学意义的行为。进一步的应用包括步态模式生成器，为此开发了单向突触。此外，两个和多个神经元通信已在抽象水平上进行了研究，其中后者的电路概念也表现出自我修复功能以修复突触损伤，因此在神经可塑性背景下表现出丰富的行为。最后，研究了视错觉来模拟基本决策问题。

总之，仿生计算领域有潜力解决对于当前计算概念来说过于复杂的问题。忆阻器是一种新颖的电路元件，可以在内存中进行计算，并且可能是实现仿生电路的关键组件。制造模仿生物行为的高性能电路需要克服的瓶颈有两个：首先，必须增加对生物系统功能方式的理解，以确定其一般和抽象的机制，然后需要在电路中进行建模。其次，忆阻器的制造工艺必须变得更加可靠和精确。

#h2([参考文献])

#reflist(([Biolek, D., Biolková, V., Kolka, Z, Biolek, Z.: Passive fully floating emulator of memristive device for laboratory experiments. Adv. Electr. Comput. Eng., 112–116 (2015)],
  [Sánchez-López, C., Aguila-Cuapio, L.: A 860kHz grounded memristor emulator circuit. AEÜ Int. J. Electron. C. 73, 23–33 (2017)],
  [Ochs, K., Michaelis, D., Jenderny S.: An Optimized Morris-Lecar Neuron Model Using Wave Digital Principles. In: 2018 IEEE 61st MWSCAS, Windsor, ON, Canada, pp. 61–64 (2018)],
  [Solan, E., Ochs, K.: Wave digital emulation of general memristors. In: Int. J. Circuit Theory Appl. 46–11, 2011–2027 (2018)],
  [Fettweis, A.: Wave digital filters: theory and practice. Proc. IEEE. 74–2, 270–327 (1986)],
  [Ochs, K.: Passive Integrationsmethoden. Universität Paderborn, Paderborn, Germany, At (2001)],
  [Meerkötter, K.: On the passivity of wave digital networks. IEEE Circuits Syst. Mag. 18–4, 40–57 (2018)],
  [Fettweis, A., Nitsche, G.: Numerical integration of partial differential equations using principles of multidimensional wave digital filters. In: Nossek, J.A. (ed.) Parallel Processing on VLSI Arrays. Springer, Boston, MA (1991)],
  [Hetmanczyk, G.: Exploiting the parallelism of multidimensional wave digital algorithms on multicore computers. Multidim Syst Sign Process. 21–45 (2010)],
  [Morris, C., Lecar, H.: Voltage oscillations in the barnacle giant muscle fiber. Biophys. J. 35–1, 193–213 (1981)],
  [Sah, M.P., Kim, H., Eroglu, A., Chua, L.: Memristive model of the barnacle giant muscle fibers. Int. J. Bifurc. Chaos Appl. Sci. Eng. 26–01 (2016)],
  [Sheng, M., Sabatini, B., Sudhof, T.: The Synapse, vol. 1. Cold Spring Harbor Laboratory Press (2012)],
  [Schwerdtfeger, T., Kummert, A.: Nonlinear circuit simulation by means of Alfred Fettweis’ wave digital principles. IEEE Circuits Syst. Mag. 19–1, 55–65 (2019)],
  [Ochs, K., Michaelis, D.: Neural Network Topology Formation Using Memristive Jaumann Structures. In: 2018 IEEE 61st MWSCAS, Windsor, ON, Canada, pp. 660–663 (2018)],
  [Levitan, I.B., Kaczmarek, L.K.: The Neuron: Cell and Molecular Biology, vol. 4. Oxford University Press, New York (2015)],
  [Ochs, K., Michaelis, D., Jenderny, S.: Mimicking Gait Pattern Generators. In: 2018 IEEE 61st MWSCAS, Windsor, ON, Canada, pp. 73–76 (2018)],
  [Ochs, K., Michaelis, D., Solan, E., Feketa, P., Schaum A., Meurer, T.: Synthesis, design, and synchronization analysis of coupled linear electrical networks. IEEE Trans. Circuits Syst. I Regul. Pap. 67–12, 4521–4532 (2019)],
  [Feketa, P., Schaum, A., Meurer, T., Michaelis, D., Ochs, K.: Synchronization of nonlinearly coupled networks of Chua oscillators. In: 2019 IFAC 11th NOLCOS, Vienna, Austria, pp. 1–4 (2019)],
  [Ochs, K., Al Beattie, B., Jenderny, S.: An Ising Machine Solving Max-Cut Problems based on the Circuit Synthesis of the Phase Dynamics of a Modified Kuramoto Model. In: 2021 IEEE 64th MWSCAS, Lansing, MI, USA (2021)],
  [Michaelis, D., Jenderny, S., Ochs, K.: Self-Organizing Gait Pattern Generator Exploiting an Electrical Circuit for Axon Growth. In: 2021 IEEE 64th MWSCAS, Lansing, MI, USA (2021)],
  [Michaelis, D., Ochs, K., Jenderny, S.: A Memristive Circuit for Gait Pattern Classification Based on Self-Organized Axon Growth. In: 2021 IEEE 64th MWSCAS, Lansing, MI, USA (2021)],
  [Pershin, Y.V., Di Ventra, M.: Self-organization and solution of shortest-path optimization problems with memristive networks. Phys. Rev. E. 88–1, 013305 (2013)],
  [Ochs, K., Solan, E., Michaelis, D., Hilgers, L.: Emulation of a Navigation Processor with Physical Memristors Models. In: 2019 30th ISSC, Maynooth, Ireland, pp. 1–4 (2019)],
  [Ochs, K., Michaelis, D., Solan E.: Solving the Longest Path Problem using a HfO$""_2$-based Wave Digital Memristor Model. In: 2019 IEEE 62nd MWSCAS, Dallas, TX, USA, pp. 355–358 (2019)],
  [Solan, E., Pérez, E., Michaelis, D., Wenger, C., Ochs, K.: Wave digital model of a TiN/Ti/HfO$""_2$/TiN memristor. Int. J. Numer. Model. El. e2588 32–5, 1–12 (2019)],
  [Chua, L.: Everything you wish to know about memristors but are afraid to ask. Radioengineering 24–2, 319–368 (2015)],
  [Ochs, K., Michaelis, D., Solan, E.: Wave Digital Emulation of a Memristive Circuit to Find the Minimum Spanning Tree. In: 2019 IEEE 62nd MWSCAS, Dallas, TX, USA, pp. 351–354 (2019)],
  [Ochs, K., Michaelis, D., Jenderny, S., Kohlstedt, H.: Mimicking Neuroplasticity by Memristive Circuits. In: 2020 IEEE 63rd MWSCAS, Springfield, MA, USA, pp. 448–451 (2020)],
  [Cormen, T.H., Leiserson, C.E., Rivest, R.L., Stein, C.: Introduction to Algorithms, vol. 3. The MIT Press, Cambridge, Mass (2009)],
  [Pershin, Y.V., Di Ventra, M.: Self-organization and solution of shortest-path optimization problems with memristive networks. Phys. Review. E. 88–1, 013305 (2013)],
  [Hansen, M., Zahari, F., Ziegler, M., Kohlstedt, H.: Double-barrier memristive devices for unsupervised learning and pattern recognition. Front. Neurosci. 11 (2017)],
  [Shatz, C.J.: The developing brain. Sci. Am. 267–3, 60–67 (1992)],
  [Pavlov, I.P.: Conditioned Reflexes: An Investigation of the Physiological Activity of the Cerebral Cortex. Oxford University Press, Oxford, England (1927)],
  [Ochs, K., Michaelis, D., Jenderny, S., Szymendera, M.: Kuramoto Model with Hebbian Learning Mimics Spatial Correlations Causing an Optical Illusion. In: 2021 IEEE 64th MWSCAS, Lansing, MI, USA (2021)],
  [Kuramoto, Y.: International Symposium on Mathematical Problems in Theoretical Physics. In: Lecture Notes in Physics. Springer (1975)],
  [Timms, L., English, L.Q.: Synchronization in phase-coupled Kuramoto oscillator networks with axonal delay and synaptic plasticity. Phys. Rev. E. 89–3, 032906 (2014)],
  [Ochs, K., Michaelis, D., Roggendorf, J.: Circuit Synthesis and Electrical Interpretation of Synchronization in the Kuramoto Model. In: 2019 30th ISSC, Maynooth, Ireland, pp. 1–5 (2019)],
  [Feketa, P., Schaum, A., Meurer, T.: Synchronization and multicluster capabilities of oscillatory networks with adaptive coupling. IEEE Trans. Automat. Contr. 66–7, 3084–3096 (2021)],))
