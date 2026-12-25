#import "../template.typ": *

#h1([第 4 章　MemFlash——作为忆阻器的浮栅晶体管])

#align(center)[#text(size: 9.7pt, fill: luma(68))[Henning Winterfeld、Hermann Kohlstedt、Martin Ziegler]]

#block(width: 100%, above: 0.55em, below: 1.05em)[
  #set par(first-line-indent: (amount: 2em, all: true), leading: 0.76em, spacing: 0.65em)
  #set text(size: 9.55pt, fill: luma(42))
  #text(weight: "bold", fill: accent)[摘要]　电阻开关器件的想法最初基于这样的事实：施加电场会局部改变原子结构，从而改变材料的电子结构。这总体上导致材料层的电阻发生持续变化，这通常被称为电阻切换。在电阻开关器件中，这些原子重新配置是可逆的，并且允许长时间维持状态，这就是该器件被称为忆阻器件（也称为忆阻器）的原因。忆阻器件可以实现为金属-绝缘体-金属结构中的两个终端器件。在 MemFlash 单元中，器件中没有原子重排，因此是纯电子开关器件。 MemFlash 单元的基本组件是浮栅晶体管，通过类似二极管的布线方案将其从三端器件简化为两端器件，从而表现出忆阻开关行为。本书章节介绍了 MemFlash 单元。
  #v(0.18em)
  #set text(size: 9.1pt, fill: luma(58))
  #text(weight: "bold", fill: accent)[关键词]　神经形态计算 · 忆阻器件 · 浮栅晶体管 · 突触可塑性
]

#blist(([磁性器件],
  [微等离子体],
  [纳米级器件],
  [逻辑门],
  [设备材料],
  [纳米孔],
  [神经形态计算中的忆阻器件],))

#h2([1　简介])

忆阻器件（也称为忆阻器）主要基于电阻开关效应。在电阻切换中，施加电场会导致忆阻层晶体原子的原子键合结构发生局部变化。电阻开关是由不同的机制引起的，从磁效应到静电效应再到原子配置。 \[1\] 中给出了很好的概述。基于这些效应，已经开发了多种忆阻器件的器件结构\[2\]，而电阻开关器件的研究可以追溯到\[3, 4\]。

尽管对电阻开关材料的研究可以追溯到几十年前 \[3, 4\]，但近年来人们对这一主题的兴趣又重新燃起。在这种背景下，用于非易失性存储器架构\[5\]，特别是神经形态系统\[6\]的忆阻开关材料被认为是有前途的候选材料。然而，这两种应用都需要大规模制造忆阻器件的技术，以及与流行的硅技术的集成或互连\[7\]。后者将 CMOS 兼容忆阻材料及其 CMOS 集成的研究作为研究兴趣的中心。这与 CMOS 集成忆阻器件的发展齐头并进 \[7, 8\]。

在这种情况下，MemFlash 单元为传统忆阻器件提供了一种有趣的替代方案 \[9, 10\]，因为它是浮栅晶体管 (FGT) 的修改版本，而浮栅晶体管 (FGT) 是 CMOS 可集成器件并且已商用。在 MemFlash 单元中，电阻切换完全由纯电子效应引起，而不是基于原子重建。

本章我们将介绍 MemFlash 单元。首先，将解释 MemFlash 单元的概念，并展示如何从 FGT 创建忆阻器件。随后，在“基于氧化还原的双层金属氧化物忆阻器件”一章中，将讨论 MemFlash 单元的技术重要方面，包括基本概念的不同实现和扩展的概述。此后，本章讨论神经形态计算的应用范围，并介绍单元设计的重要属性和条件。

#h2([2　MemFlash 概念])

忆阻器件是两端器件，其最简单的结构可以实现为金属-绝缘体-金属夹层结构。在忆阻器件中，电阻取决于过去流过的电荷\[11\]。结论是，这是将忆阻器件与电阻器、电感器和电容器一起归类为电子学基本器件的基本属性 \[11\]。在这种情况下，可以参考 Leo Chua 在 1971 年提出的忆阻器假设 \[12\]。即使这一结论受到严重质疑 \[13, 14\]，忆阻器件或忆阻器也显示出无法用其他三种电路元件之一重现的基本特性：电容器和电感器的共同点是信息存储的可能性（记忆效应）。然而，与电阻器一样，忆阻器是无源器件，不进行能量存储。因此，顾名思义，忆阻器是一个记忆电阻器。

从数学上讲，忆阻器件可以用以下方程组形式表示：

#eqblock("1", $I = G \( x \, V \, T \) dot.op V thin thin w i t h thin thin frac(d x, d t) = f \( x \, V \, t \) \,$)

这里 x 被称为状态变量，例如，它是电阻开关材料内原子构型变化的度量。函数 f(x, V, t) 描述了原子结构 \[11, 15\] 中电压驱动的变化，并且取决于特定的忆阻系统。器件的电导 G(x, V, t) 被称为磁感，G 和状态变量 x 之间可以通过关系 \[11\] 建立简单的关系：

#eqblock("2", $G = x dot.op G_(o n) + \( 1 - x \) dot.op G_(o f f) \,$)

其中 $G_(o n)$ 和 $G_(o f f)$ 分别是器件的最大和最小电导。请注意，状态变量 x 在 0 和 1 之间变化。但是，MemFlash 单元并非基于原子重新配置，而是依赖于 FGT。 FGT 纯粹负责电子电荷转移。在这种情况下，下面将展示如何将该设备转换为忆阻器件。

图 1a 显示了一个简单存储晶体管的示意图。基本上，它由一个 MOS 场效应晶体管 (MOSFET) 组成，其栅极堆叠中具有 MOS 结构（金属氧化物半导体）。该 MOS 堆栈提供存储电容作为控制 MOSFET 沟道的栅极，称为浮动栅极 (FG) \[16\]。根据 FG 上的电荷，通过晶体管从源极到漏极的垂直电荷流会受到影响。例如，如果我们考虑如图 1a 所示的 n-MOS 晶体管，则漏极和源极端子均是重度 n 掺杂，而沟道区域是 p 掺杂（die Bulk 区域 könnte in der Abbildung mit p-Si versehen werden）。根据栅极电极和体结之间的电压差，电子在栅极氧化物的界面处积累，从而在漏极和源极结之间形成导电连接（沟道）。如果浮置栅极与其环境充分隔离并且外部可访问控制栅极上的电势保持恒定，则浮置栅极的电荷状态定义晶体管的存储状态。然而，浮栅晶体管乍一看并不是忆阻器，因为忆阻器是两端器件，而晶体管本质上具有三个端子——源极、漏极和外部可寻址控制栅极（参见图1a）。在这方面，MemFlash单元的核心思想是外部电路，使设备在外部成为两端设备。图 1a 中还显示了实现此目的的电路。这里，控制栅极（CG）和源极组合在一起并连接到公共电位，即地电位。施加双极性电压信号 $V_(D S)$（见图 1），FG 通过厚度为 $d_t$ 的隧道窗口根据偏置方向进行充电或放电，并导致 $I_(D S)$ 与 $V_(D S)$ 的收缩磁滞 \[9\]。换句话说，FG的充电或放电立即改变沟道电流$I_(D S)$。

#figimg("1", [MemFlash 单元的概念：接线方案和 I-V 曲线。 MemFlash 单元和将 FGT 转变为 MemFlash 单元的类似二极管电路的示意图（请参见源极和栅极之间的粗体黑色连接）。 b MemFlash 单元通过 (a) 所示电路的典型电流-电压曲线。收缩磁滞是忆阻器的指纹], "/figures/ch04_fig01.svg", width: 95.3%)

如图 1b 所示，通过这种连接可以实现收缩磁滞回线作为忆阻器的指纹。图 1b 所示的电流-电压特性反映了参考文献 1 中测量的曲线。 \[9\] 并描述了当双极电压扫描施加到漏极触点 ($I_(D S)$) 时沟道电流 ($V_(D S)$) 的依赖性。在此之前，电压从零线性增加，然后线性减少到负电压，然后返回原点（见图1b中的箭头）。结果是出现滞后现象。为了更准确地理解这种忆阻行为，在下一节中开发并描述了电容模型。

用于描述 MemFlash 单元的模型如图 2a 所示，取自参考文献。 \[9, 10\]。在此电容模型中，浮置栅极的电势通过以下方式表示

#eqblock("3", $V_(F G) = Q_(F G) / c_T + k_C V_C + k_D V_D + k_B V_B$)

#figimg("2", [MemFlash 设备的物理模型。 FGT 的等效电路模型。 b 浮栅的不同充电和放电机制。 MemFlash 单元的电流-电压特性], "/figures/ch04_fig02.svg", width: 95.3%)

这里，$Q_(F G)$是存储在浮置栅极上的电荷，$V_C$、$V_D$、$V_S$和$V_B$分别是控制栅极、漏极、源极和体端子的电势。此外，$k_C$、$k_D$、$k_S$和$k_B$分别是到浮置栅极的耦合常数，其由$k_i = C_i \/ C_T thin \( i = C \, D \, S \, B \)$定义。这里，$C_C$、$C_D$、$C_S$ 和 $C_B$ 是各自的电容，而 $C_T$ 是由 $C_T = C_C + C_D + C_S + C_B$ 给出的总电容。在忆阻模式中，如前所述，三端浮动栅极晶体管被重新配置为两端单元。因此，控制栅极和源极电位接地。如果我们还忽略与体的耦合，则浮置栅极电势方程可简化为以下形式：

#eqblock("4", $V_(F G) = Q_(F G) / c_T + k_D V_D$)

因此，浮置栅极电位由漏极电压 $V_D$ 和浮置栅极上的电荷 $Q_(F G)$ 确定，而浮置栅极电位又由 $V_D$ 确定，并且可以通过下式计算：

#eqblock("5", $Q_(F G) = Q_(F G) \( t_0 \) + integral_(t_0)^(t_1) I_t \( V_D \, V_(F G) \) d t$)

这里，$I_t \( V_D \, V_(F G) \)$是通过隧道窗对$F_G$充电或放电的电流（隧道窗在图2a的电路模型中用电容Ct标记）。一般来说，对该电流有不同的贡献，但主要的电流贡献来自福勒-诺德海姆隧道效应和热载流子的注入\[10\]。图 2b 概述了这两种效应。在福勒-诺德海姆隧道效应中，高电场的应用有效地减薄了隧道氧化物的厚度，从而导致电子的隧道效应。而热载流子注入是一种热产生的电荷传输机制，其中载流子可以在高电压下克服漏极和浮栅之间的势垒。这两种机制都可以在解析方程中描述，并在图 2 所示的两个电流源模型中表示\[10\]。这里，福勒-诺德海姆电流由下式给出

#eqblock("6", $I_(F N) = plus.minus A_(t o x) dot.op A_(F N) dot.op \( E_(t o x) \)^2 med e x p \( - B_(F N) \/ E_(t o x) \)$)

其中 $A_(t o x)$ 是隧道氧化物面积，$A_(F N)$ 和 $B_(F N)$ 是 Fowler–Nordheim 隧道常数。 $E_(t o x)$是编程和擦除期间的电场，$E_(t o x) = \( V_D - V_(F G) \) \/ d_(t o x)$，取决于隧道栅极氧化物$d_t$的厚度。根据参考文献。 \[10\]热载流子注入电流的方程可以近似为

#eqblock("7", $I_(i n j) = plus.minus A_(t o x) dot.op A_(i n j) med e x p #scale(x: 180%, y: 180%)[\(] - frac(B_(i n j), \( c_(i n j) + V_(F G) \)^2) + D_(i n j) dot.op V_D #scale(x: 180%, y: 180%)[\)]$)

其中 $A_(i n j)$、$B_(i n j)$、$C_(i n j)$ 和 $D_(i n j)$ 是正拟合常数，必须根据实验数据进行估计。为了用方程描述电流-电压特性，仍然缺少 MOSFET 的理论描述。这可以通过以下方程组来最好地描述：

#eqblock("8", $I_D = {1 / 2 beta [\( V_G - V_(t h) \) V_D - V_D^2 / 2] dot.op \( 1 + lambda V_D \) &  f o r &  V_G > V_(t h) &  a n d &  V_D < V_G - V_(t h)\
1 / 2 beta \( V_G - V_(t h) \)^2 dot.op \( 1 + lambda V_D \) &  f o r &  V_G > V_(t h) &  a n d &  V_D > V_G - V_(t h)\
0 &  f o r &  V_G < V_(t h) &  &$)

其中$V_(t h)$、$beta$和$lambda$分别是MOS晶体管的阈值电压、跨导和沟道长度调制参数。 $V_G$ 是栅极电位，对于 $V_D - V_(F G)$ 等于 $V_D < 0$，对于 $V_G = V_(F G)$ 等于 $V_D > 0$。图 2c 显示了使用线性三角电压扫描和以下参数集通过模型计算出的电流-电压特性：$lambda$ = 0.0625 $upright("V")^(- 1)$、$beta$ = 28.3 $mu$S$upright("V")^(- 1)$ 和 $V_(t h) = 1.052$} V。此外，图2c将该模型与典型的实验I-V曲线进行了比较。

由于建模和测量的 I-V 特性之间具有良好的一致性，因此可以通过模型很好地描述物理功能机制：对于正漏极电压，浮动栅极电荷减少，而对于负电压，QFG 充电。对于正漏极电压，这会将沟道电阻从高电阻状态 (HRS) 更改为低电阻状态 (LRS)，反之亦然，对于负电压，沟道电阻从 LRS 更改为 HRS。浮栅电势的相关变化如图 2d 所示，并表明通过改变漏极端子的电压，可以改变浮栅电势。这形成了 MemFlash 单元忆阻行为的核心，因此浮置栅极上的电荷可以被识别为忆阻状态变量 x，其中以下关系成立：

#eqblock("9", $frac(d x, d t) = f \( x \, V \, t \) arrow.r frac(d Q_(F G), d t) = I_t \( G_(F G) \, V_D \, V_(F G) \)$)

此外，MemFlash单元的动态函数f可以由浮置栅极的充电电流来表示。这允许通过浮栅的电荷传输机制直接调整忆阻行为，从而根据其应用定制单元。下面将更详细地描述后者。

#h2([3　MemFlash 的技术和扩展问题])

与大多数传统忆阻器相比，MemFlash 单元的一个主要优势是它们与 CMOS 技术的兼容性。前面章节中描述的浮栅晶体管是采用 NMOS 技术制造的，因此已经存在于成熟的技术中 \[17\]。这使得能够生产大量具有低变异性和高产量的忆阻细胞。这对于忆阻器在神经拟态计算中的应用至关重要，并且仍然是传统忆阻器技术的主要挑战之一。然而，如上一段所示，在 MemFlash 单元中，忆阻行为主要由用于对浮栅充电和放电的隧道电流来描述。这特别强调隧道氧化物的技术以及存储持续时间和运输机制方面的相关要求。这定义了 MemFlash 单元电流-电压特性的技术参数，并将在下一节中讨论。此外，还将表明MemFlash单元的概念并不限于FGT，而是可以普遍应用于不同类型的薄膜无结存储晶体管。这为针对特定应用定制 MemFlash 单元的行为提供了广泛的技术可能性。

上一节中的存储晶体管，以 EEPROM（电可擦除可编程只读存储器）单元的形式，构成了当今非易失性存储介质（例如闪存）的基础。这些存储晶体管采用浮栅隧道氧化物 (FLOTOX) 技术制造，如图 3a \[16\] 所示。在该技术中，漏极连接处的栅极氧化物被减薄，以便电子可以通过上一节中描述的传输过程穿过隧道氧化物。这会改变浮置栅极上的电荷，但取决于多种因素，包括编程时间（时间越长，变化越大）、温度（温度越高，可注入的热电子越少）、隧道氧化物质量，并对所需的编程电压施加严格的条件。特别是，与忆阻器相比，需要更高的电压幅度和更长的编程时间，忆阻器的电阻器切换机制基于原子重构。因此，这里起主导作用的技术因素是隧道氧化物厚度，其选择方式使得存储单元允许信息存储超过10年\[10, 17\]。然而，在许多应用中，例如神经形态计算，短存储时间是可以接受的甚至是可取的，并且可以通过减小层厚度来相应地降低MemFlash单元所需的电压\[10\]。

参考文献中对不同薄膜厚度的漏极电压进行了估计。 \[10\]，主要结果如图3所示。显然，通过减小薄膜厚度，所需电压可以显着降低至10 V以下（见图3b中的黑色数据点），同时仍然保持相对较强的电阻变化，如图3b中的$R_(o f f) \/ R_(o n)$所示（见图3b中的红色数据点）。此外，最大电流也显着降低（见图3b中的插图），这导致电池功耗显着降低\[10\]。

#figimg("3", [隧道氧化层的缩放：栅氧化层的厚度$d_t$对所需电压以及功耗有显着影响。 b $V_D$ 和最大电阻变化 $R_(o f f) \/ R_(o n)$ 对隧道氧化物厚度的依赖性。 c 通过 Fowler-Nordheim 隧道过程的有效隧道机制的简化示意图。对于小于 $10^(- 19)$ A 的隧道电流，假设没有充电或放电。击穿条件使用 12 MV cm$""^(- 1)$ 的电场强度。 d 记忆单元的保留。此处通过浮动栅极电势的变化显示为层厚度的函数。], "/figures/ch04_fig03.png", width: 95.3%)

此外，漏极和 FG 之间电荷传输的有效间隔在参考文献中进行了估计。 \[10\]。在这种情况下，电压间隔受到$upright("SiO")_2$击穿场强的限制，在大电压下，而使用太低的电压会导致浮置栅极无法实现任何变化。如图 3c 所示，对于非常薄的氧化物厚度，该间隔变得更小。研究发现，4–5 nm 范围内的氧化物厚度会导致 FGT 所需的漏极电压在 4 到 5 V 之间 \[10\]。然而，这些值导致存储时间相当短，如图3d所示，因此排除了这种形式的MemFlash单元的广泛应用。尽管如此，MemFlash 单元的概念可以应用于不同类型的存储晶体管。在下一节中，将更详细地讨论这个问题。

图 4 概述了不同的 MemFlash 单元设计。除了基于浮栅晶体管（图 4 中标记为 FLOTOX）的 MemFlash 单元之外，SONOS（氮氧化硅、氮氧化物、多晶硅）晶体管 \[18\]、量子点器件 \[19\] 以及具有分裂成 y 几何形状的栅极的存储晶体管 \[20\] 迄今为止都已实现。在下一节中，将简要讨论这些其他类型的 MemFlash 单元。

#figimg("4", [用作 MemFlash 器件的不同存储晶体管：包括浮栅氧化物 (FLOTOX) 晶体管 \[9\]、氮氧化硅多晶硅 (SONOS) 场效应晶体管 \[18\]、具有 Y 栅极的晶体管 \[19\] 和量子点 (QD) 浮栅晶体管 \[20\]], "/figures/ch04_fig04.svg", width: 95.3%)

在参考文献中。 \[18\]，MemFlash 概念被应用于工业制造的 SONOS 场效应晶体管。为了考虑耗尽型 SONOS 晶体管的特殊特性，MemFlash 单元的两端接线进行了扩展，添加了电阻桥式 pn 二极管。常见的 SONOS 器件具有非常薄的 ONO 栅极堆叠层，隧道氧化物 (O) 的厚度约为 2 nm，氮化物层 (N) 的厚度约为 5-10 nm，朝向栅电极的阻挡氧化物 (O) 的厚度约为 5 nm。因此，这种类型的 MemFlash 单元具有可靠的运行、低参数分布和高集成密度 \[18\]。

参考文献中采用了完全不同的方法。 \[19\]。这里，通过短接量子线 (QW) 和横向栅极的源极触点，使用量子点 (QD) 浮栅晶体管实现了 MemFlash 单元。在这里，忆阻行为是由局部量子点电荷与附近量子阱的库仑相互作用产生的。这会导致电导发生变化，具体取决于电压极性。

最后，参考文献 1 中提出了一种节能忆阻浮栅器件。 \[20\]。该器件采用标准 180 nm CMOS 工艺制造，并连接到读出晶体管。这一概念被称为 Y 闪存单元，允许设备在节能的亚阈值忆阻模式下运行。这使得小信号变化可以线性化，从而可以实现两个数量级的动态电阻范围。这允许 65 个离散电阻级别保持长时间的数据保留、高耐用性和低噪声容限。

参考文献 1 中提出了用另一个晶体管来扩展存储晶体管。 \[21\]。这种方法的想法是结合基于互补 n-MOS 晶体管/p-MOS 晶体管排列的 MemFlash，类似于传统的 CMOS 反相器（图 4 中未显示）。这个概念称为 C-MemFlash，允许通过适当的接线方案来调整电压极性和电阻器开关方向。

#h2([4　用于神经形态计算的 MemFlash 单元])

忆阻器日益重要的应用领域之一是神经形态计算 \[22\]。在这里，忆阻器用于模拟突触可塑性，即神经元之间耦合强度的变化。在神经元网络中，突触起着特殊的作用，因为这些可变的变化使得本地和分散的信息处理成为可能。因此，突触可塑性是神经元网络中学习和记忆过程的基本构建块，需要详细的建模来实现功能性神经元网络\[23\]。已知有大量模仿神经元学习的不同模型，赫布学习模型的理论允许对这些模型进行相当广泛的描述\[24\]。接下来，将在此模型的背景下介绍 MemFlash 单元在神经形态计算领域的可能应用。

Hebbian 学习模型可以追溯到 Donald Hebb 在 1949 年提出的一条规则 \[25\]，该规则指出“一起放电的神经元连接在一起”。这意味着同时活跃的神经元会改变它们的连接强度，也称为突触权重。该学习规则可以很容易地转化为数学框架，表示耦合强度的变化由描述相邻神经元（即突触前和后突触神经元）的活动 $A_j$ 或 $A_i$ 的函数以及突触的实际权重 $omega_(i j)$ \[26\] 定义：

#eqblock("10", $frac(d omega_(i j), d t) = F \( omega_(i j) \, A_j \, A_i \)$)

在最简单的情况下，函数 $F \( omega_(i j) \, A_j \, A_i \)$ 可以写为：

#eqblock("11", $F \( omega_(i j) \, A_j \, A_i \) = alpha A_j dot.op A_i$)

这里，系数 $alpha$ 称为学习率，通常为正值：$alpha > 0$。具有 $alpha < 0$ 的学习规则通常称为反赫布\[26\]。然而，令人兴奋的问题是如何将这种学习理论应用于 MemFlash 单元。这里，可以直接识别突触权重变化方程 $omega_(i j)$ 与忆阻状态 x 变化之间的结构相似性，这使我们能够推导出以下关系\[27\]：

#eqblock("12", $frac(d omega, d t) arrow.r frac(d x, d t) arrow.r frac(d Q_(F G), d t) = I_t \( Q_(F G) \, V_D \, V_(F G) \)$)

因此，突触耦合强度的变化可以通过浮栅电荷的变化直接建模\[24, 27\]。

此外，学习函数 $F \( omega_(i j) \, A_j \, A_i \)$ 通过隧道电流进行模拟，突触前和突触后活动可以被识别为漏极和浮栅处的电位。为此，可以使用漏极端子的电压脉冲序列，如图 5a 所示，必须调整其电压电平、脉冲长度和频率，以模拟所需的学习行为。图 5b 显示了一个通过 MemFlash 单元的电导模拟突触权重变化的示例。这里，使用175个10V置位脉冲（也称为增强脉冲）和175个-7.5V复位脉冲（也称为抑制脉冲）的恒定频率脉冲串，其脉冲宽度是变化的。在每个增强/抑制脉冲之后连续施加+2.5V的读取脉冲，以非破坏性地读出通道电导。图 5c 显示了不同脉冲宽度的归一化突触权重变化 $omega \( t \)$（浮栅电荷）。这里，可以观察到相应的第一增强和抑制脉冲中权重变化的强非线性。 5 毫秒曲线是一个例外，它没有表现出遗忘行为。从图5d所示的曲线也可以看出这一结果。参考文献中讨论了与各种生物可塑性过程的良好一致性。 \[24\]。细胞学习范式在联想学习领域的应用也在\[24\]中得到了证明。此外，参考文献 1 中介绍了 Y 门 MemFlash 细胞在神经形态架构中的广泛应用。 \[20\]。

#figimg("5", [MemFlash 单元在神经形态计算中的应用：突触可塑性作为 FG 电荷变化的复制。为此，可以通过漏极电势处的合适脉冲序列来调整浮动栅极电荷，从而调整MemFlash单元的电导。 b 参考文献中的模拟塑性曲线示例。 \[24\]。这表明电导变化 (c) 具有很强的非线性行为。 d 因此，学习率最初非常高，并且随着脉冲数量的增加而降低。], "/figures/ch04_fig05.png", width: 95.3%)

#h2([5　结论])

总之，可以说，通过定义浮置栅极的电荷变化，可以在硬件中实现受控学习模型。此外，MemFlash单元的现有技术集成以及大量单元的良好再现性和高生产能力为硬件中实现神经形态计算架构提供了良好的可能性。

#h2([参考文献])

#reflist(([Ielmini, D., Waser, R. (eds.): Resistive Switching: From Fundamentals of Nanoionic Redox Processes to Memristive Device Applications. Wiley, New York (2015)],
  [Waser, R., Dittmann, R., Menzel, S., Noll, T.: Introduction to new memory paradigms: memristive phenomena and neuromorphic applications. Faraday Discuss. 213, 11–27 (2019)],
  [Hickmott, T.W.: Low-frequency negative resistance in thin anodic oxide films. J. Appl. Phys. 33(9), 2669–2682 (1962)],
  [Dearnaley, G., Stoneham, A.M., Morgan, D.V.: Electrical phenomena in amorphous oxide films. Rep. Prog. Phys. 33(3), 1129 (1970)],
  [Wang, Z., Wu, H., Burr, G.W., Hwang, C.S., Wang, K.L., Xia, Q., Yang, J.J.: Resistive switching materials for information processing. Nat. Rev. Mater. 5(3), 173–195 (2020)],
  [Jeong, D.S., Hwang, C.S.: Nonvolatile memory materials for neuromorphic intelligent machines. Adv. Mater. 30(42), 1704729 (2018)],
  [Chen, W.H., Dou, C., Li, K.X., Lin, W.Y., Li, P.Y., Huang, J.H., Chang, M.F.: CMOS-integrated memristive non-volatile computing-in-memory for AI edge processors. Nat. Electr. 2(9), 420–428 (2019)],
  [Mahadevaiah, M.K., Pérez, E., Wenger, C., Grossi, A., Zambelli, C., Olivo, P.,..., Ziegler, M.: Reliability of cmos integrated memristive hfo2 arrays with respect to neuromorphic computing. In: 2019 IEEE International Reliability Physics Symposium (IRPS), pp. 1–4. IEEE (2019)],
  [Ziegler, M., Oberländer, M., Schroeder, D., Krautschneider, W.H., Kohlstedt, H.: Memristive operation mode of floating gate transistors: a two-terminal MemFlash-cell. Appl. Phys. Lett. 101(26), 263504 (2012)],
  [Riggert, C., Ziegler, M., Schroeder, D., Krautschneider, W.H., Kohlstedt, H.: MemFlash device: floating gate transistors as memristive devices for neuromorphic computing. Semicond. Sci. Technol. 29(10), 104011 (2014)],
  [Strukov, D.B., Snider, G.S., Stewart, D.R., Williams, R.S.: The missing memristor found. Nature 453(7191), 80–83 (2008)],
  [Chua, L.: Memristor-the missing circuit element. IEEE Trans. Circuit Theory 18(5), 507–519 (1971)],
  [Vongehr, S., Meng, X.: The missing memristor has not been found. Sci. Rep. 5(1), 1–7 (2015)],
  [Meuffels, P., Soni, R.: Fundamental issues and problems in the realization of memristors (2012). arXiv:1207.7319],
  [Chua, L.O., Kang, S.M.: Memristive devices and systems. Proc. IEEE 64(2), 209–223 (1976)],
  [Sze, S.M., Li, Y., Ng, K.K.: Physics of Semiconductor Devices. Wiley, New York (2021)],
  [Winterfeld, H., Ziegler, M., Hanssen, H., Friedrich, D., Benecke, W., Kohlstedt, H.: Technology and electrical characterization of MemFlash cells for neuromorphic applications. J. Phys. D Appl. Phys. 51(32), 324003 (2018)],
  [Himmel, N., Ziegler, M., Mähne, H., Thiem, S., Winterfeld, H., Kohlstedt, H.: Memristive device based on a depletion-type SONOS field effect transistor. Semicond. Sci. Technol. 32(6), 06LT01 (2017)],
  [Maier, P., Hartmann, F., Mauder, T., Emmerling, M., Schneider, C., Kamp, M., Worschech, L.: Memristive operation mode of a site-controlled quantum dot floating gate transistor. Appl. Phys. Lett. 106(20), 203501 (2015)],
  [Danial, L., Pikhay, E., Herbelin, E., Wainstein, N., Gupta, V., Wald, N., Kvatinsky, S.: Two-terminal floating-gate transistors with a low-power memristive operation mode for analogue neuromorphic computing. Nat. Electron. 2(12), 596–605 (2019)],
  [Ziegler, M., Günther, R., Kohlstedt, H.: Complementary floating gate transistors with memristive operation mode. IEEE Electron Device Lett. 37(2), 186–189 (2016)],
  [Burr, G.W., Shelby, R.M., Sebastian, A., Kim, S., Kim, S., Sidler, S., Virwani, K. et al.: Neuromorphic computing using non-volatile memory. Adv. Phys.: X 2(1), 89–124 (2017). https:\/\/doi.org/10.1080/23746149.2016.1259585],
  [Ziegler, M., Wenger, C., Chicca, E., Kohlstedt, H.: Tutorial: concepts for closely mimicking biological learning with memristive devices: principles to emulate cellular forms of learning. J. Appl. Phys. 124(15), 152003 (2018)],
  [Ziegler, M., Riggert, C., Hansen, M., Bartsch, T., Kohlstedt, H.: Memristive Hebbian plasticity model: device requirements for the emulation of Hebbian plasticity based on memristive devices. IEEE Trans. Biomed. Circuits Syst. 9(2), 197–206 (2015)],
  [Hebb, D.O.: The Organization of Behavior: A Neuropsychological Theory, 11. \[print\]. Wiley, New York (1974)],
  [Gerstner, W., Kistler, W.M., Naud, R., Paninski, L.: Neuronal Dynamics: From Single Neurons to Networks and Models of Cognition. Cambridge University Press, Cambridge (2014)],
  [Ziegler, M., Kohlstedt, H.: Mimic synaptic behavior with a single floating gate transistor: a MemFlash synapse. J. Appl. Phys. 114(19), 194506 (2013)],))
