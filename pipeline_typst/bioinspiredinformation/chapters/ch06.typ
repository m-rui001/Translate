#import "../template.typ": *

#h1([第 6 章　银基细丝忆阻器件的建模与仿真])

#align(center)[#text(size: 9.7pt, fill: luma(68))[Sven Dirkmann、Jan Trieschmann、Thomas Mussenbrock]]

#block(width: 100%, above: 0.55em, below: 1.05em)[
  #set par(first-line-indent: (amount: 2em, all: true), leading: 0.76em, spacing: 0.65em)
  #set text(size: 9.55pt, fill: luma(42))
  #text(weight: "bold", fill: accent)[摘要]　通过 3D 动力学蒙特卡罗模拟研究基于丝状开关的忆阻器件。所考虑的电化学金属化装置由 Ag/TiO$""_x$/Pt 薄层堆叠组成。通过对由电场和热扩散驱动的固态电解质内的银离子传输进行建模，研究了电阻切换和传导细丝生长/溶解的动力学。该模型可以解析连续生长和溶解循环的宏观时间尺度。它提供了实验观察到的真实电流-电压关系。同时，它还详细描述了电场和热量对局部电阻开关动态的影响。它最终提供了对切换过程中设置和重置动力学所涉及的微观物理机制的见解。结论是，在器件复位过程中，闭合灯丝中的银上的电迁移所产生的力不可忽略。
  #v(0.18em)
  #set text(size: 9.1pt, fill: luma(58))
  #text(weight: "bold", fill: accent)[关键词]　忆阻器件 · 电化学金属化单元 · 细丝型阻变 · 动力学蒙特卡洛 · 建模与仿真
]

#blist(([纳米级器件],
  [材料科学],
  [纳米技术],
  [半导体],
  [电子材料],
  [设备材料],
  [神经形态计算中的忆阻器件],))

#h2([1　简介])

当今主流的存储技术基于电荷存储。在这些器件中，需要相对较高的能垒来防止电子隧道电流导致其存储状态丢失。由于原子质量比电子大大约 1000 倍，原子到邻近态的隧道效应可以忽略不计。相比之下，忆阻器件基于电阻开关原理，从而将信息存储在器件电阻中。这些存储设备基于原子排列的变化。因此，它们不需要高能量壁垒，并且可以取代当前使用的内存概念，特别是在可扩展性和能源效率方面。

第一个忆阻器件早在 20 世纪 60 年代就已推出 \[1, 2, 3\]。 1976 年，人们认识到银丝的出现可以作为电阻开关的可能性 \[4\]。 20世纪70年代，Leon O. Chua进一步提出了忆阻系统理论\[5, 6\]。然而，特别是由于硅基集成电路技术的快速进步，人们对忆阻器件的兴趣从 20 世纪 70 年代末开始下降，直到 20 世纪 90 年代考虑新的计算机架构。 2008 年，斯特鲁科夫等人。在 Chua 提出的忆阻系统理论的背景下证明了电阻开关\[7\]。由于其多功能可用性，例如作为冯·诺依曼计算机架构之外的新型神经网络中的人工突触或作为未来的非易失性存储元件，忆阻器件的研究至今仍在稳步增长\[8, 9, 10\]。

忆阻器件通常用于脉冲模式操作。然而，直流操作及其相关的电流-电压 (IV) 特性为了解单个设备的物理行为提供了重要的见解。例如，根据 IV 特性，通常可以区分单极和双极器件。对于双极开关器件，置位和复位过程中的电压极性不同，而对于单极器件则相同。除了这种非常笼统的分类之外，忆阻器件还可以根据其物理行为进行区分。例如，存在基于磁效应（例如磁隧道器件\[11\]）和静电效应（例如电子捕获效应\[12\]）的忆阻器件。这项工作中特别考虑的忆阻器件是基于原子配置的变化。即使在这种类型的忆阻系统中，电阻开关的确切物理机制也可能非常不同，范围从离子\[13\]通过化学反应的扩散和迁移到焦耳热\[15\]引起的热效应\[14\]。确切的开关行为通常不被理解，因此阻碍了这些器件在电子电路中的可靠集成。作为一种理论方法，本章今后将致力于对表现出丝状开关行为的电化学金属化（ECM）电池进行建模和仿真。

#h2([2　电化学金属化电池])

通常，ECM 电池由导电性较差的固体电解质组成，嵌入化学活性电极和惰性电极之间。活性电极通常由银、铜或镍组成。此外，电阻开关已经通过由含有 Ag、Au、Cu 或 Ni 的合金（如 Au/Ag 合金）制成的有源电极得到证实 \[16\]。除了化学惰性之外，对惰性电极的另一个要求是与活性电极的原子的混溶性差。 Pt、Ir 和 W 等材料可以满足这些要求。多种材料已被证明可以作为电解质材料，例如 TiO$""_2$、SiO$""_2$、Ge$""_x$S$""_y$ \[17\]。

#figimg("1", [ECM 电池的示意图以及初始细丝生长以及模拟中实施的过程的说明：(I) 氧化，(II) Pt 电极上的表面扩散，(III) TiO$""_x$ 中的扩散，(IV) Ag 上的还原，(V) 台阶上的还原，(VI) 成核。], "/figures/ch06_fig01.png", width: 95.3%)

在这项工作中，借助模拟研究了基于Ag/TiO$""_x$/Pt材料系统的ECM器件\[18\]。其一般功能如图 1 所示。假设 ECM 单元最初处于高阻状态 (HRS)。在设定过程中，化学活性银电极受到正电压（相对于相对的接地电极）。这导致反应后银电极氧化，

#eqblock("1", $upright("Ag") arrow.r upright("Ag")^(+) + upright("e")^(-)$)

与一价 Ag$""^(+)$ 离子发生反应\[见图 1 (I)\]，导致活性 Ag 电极部分溶解。随着通过电极的相关电荷转移，Ag$""^(+)$ 离子受到固体电解质中的电场的影响。

由于该电场，Ag$""^(+)$ 离子穿过 TiO$""_x$ 移向 Pt 电极 \[见图 1 (III)\]。当 Ag$""^(+)$ 离子到达 Pt/TiO$""_x$ 界面时，它们会经历不同的过程。由于Ag和Pt在室温下几乎不混溶（参见Ag-Pt相图），因此Ag$""^(+)$离子的表面扩散发生在Pt/TiO$""_x$界面处\[参见图1（II）\]。此外，Ag$""^(+)$离子还原后可以在Pt电极上形成稳定的核\[19\]。在这些原子核上，额外的 Ag$""^(+)$ 离子可能会根据以下反应被还原 \[见图 1 (IV)–(V)\]：

#eqblock("2", $upright("Ag")^(+) + upright("e")^(-) arrow.r upright("Ag")$)

该反应导致银丝从 Pt 电极通过 TiO$""_x$ 电解质向 Ag 电极生长。 1999 年，实验证明了 (i) 小银团簇的形成和 (ii) 通过电子转移还原这些团簇上的 Ag$""^(+)$ 离子的两步过程 \[20\]。

如果灯丝和银电极之间的距离减小，欧姆电阻也会减小（增加电子隧道的可能性）。这导致通过设备的电流增加，该电流通常被有意限制为最大值。最大电流值表示灯丝和电极之间是否存在间隙，或者灯丝已形成直至Ag电极并开始形成电流接触。在此状态下，器件处于低阻状态（LRS）。要将设备重置为 HRS，必须反转电压极性。根据通过灯丝的电流，它会因电场而部分溶解，并通过焦耳热和电迁移提高温度。离子源和离子汇之间的距离由固体电解质的厚度决定，因此可能非常小。这可能会带来所需的特性，例如快速开关时间和非常好的缩放潜力（\<10 nm）。此外，由于电解质厚度较小且相应的电场强度非常大，因此器件运行仅需要较小的电压。结果能耗非常小 (\< pJ)。尽管这些设备具有这些优点和技术可行性，但固有物理过程的随机性仍然是一个问题。

为了可靠地了解 ECM 单元的电阻开关，原子尺度的模拟是必不可少的。迄今为止提出的多种不同的模拟模型范围从集中模型到分子动力学模型。这还包括一维和二维的连续模型和动力学蒙特卡罗（kMC）模型\[21, 22, 23, 24, 25, 26\]。这些模型旨在描述不同时间尺度上的电阻开关。然而，由于细丝生长是一种三维现象，因此提出了 3D kMC 模拟模型作为这项工作的一部分。应解决以下核心问题：(i) ECM 细胞中的细丝生长如何进行，(ii) 导致 ECM 细胞重置的主要影响是什么，以及 (iii) 原子分布如何影响 ECM 细胞的电阻？

#h2([3　仿真场景和仿真方法])

为了模拟真实 ECM 单元的特性，模型中仅考虑设备的代表性部分。模拟盒由面积为 40 nm $times$ 40 nm 的方形底座、10 nm 厚的 TiO$""_x$ 固体电解质和 3 nm 厚的活性 Ag 电极部分组成。 Ag 电极由 38,400 个单独的原子组成，而相反的惰性 Pt 电极被建模为 Ag$""^(+)$ 离子运动的边界，以补偿 Ag 和 Pt 的较差混溶性。在所有其他界面（即侧面），离子运动使用周期性边界条件。可占据的稳定离子位置由晶格常数为 5 Å 的立方原始晶格表示。周期性晶格是由相应的短程有序引起的，这种短程有序也存在于非晶材料中。

在氧化钛中，银优选作为一价离子存在于间隙位置处。在电场的影响下，它可以通过块体 TiO$""_x$ 扩散\[27, 28\]。模拟中也考虑了图 1 中所示的过程，因为这些过程被确定为最重要的过程。 Ag$""^(+)$ 离子通过 TiO$""_x$ 的扩散速率由下式给出

#eqblock("3", $k_(upright("diff")) = nu_0 exp (frac(E_(upright("a,diff")) + 0.5 z_i e \( phi.alt_j - phi.alt_i \), k_(upright("b")) T \( bold("r") \, t \))) .$)

这里，$nu_0$是声子频率，$E_(upright("a,diff"))$是Ag$""^(+)$离子通过TiO$""_x$扩散的活化能，$phi.alt_i$和$phi.alt_j$是i和j指示的位置处的电势，$z_i$是电荷数，e是基本电荷，T 是局部温度，$k_(upright("b"))$ 是玻尔兹曼常数。由于材料界面处的扩散通常以比体积中更高的速度进行，因此与体积扩散相比，表面扩散使用更小的激活能 $E_(upright("a,surf"))$。表 1 总结了所有相关的仿真参数。

#tab("1", [ECM 细胞模拟参数], table(
  columns: 4,
  stroke: 0.45pt + luma(165),
  inset: (x: 5pt, y: 4pt),
  align: (col, row) => if col == 0 { left + top } else { center + top },
  table.hline(stroke: 0.85pt + accent),
  table.header([#strong[符号]], [#strong[数量]], [#strong[价值]], [#strong[参考文献]]),
  table.hline(stroke: 0.55pt + accent),
  [$sigma_(upright("Ag"))$], [银的电导率], [$6.3 times 10^7$ Sm$""^(- 1)$], [],
  [$sigma_(upright("TiO")_x)$], [TiO$""_x$ 的电导率], [$1.0 times 10^2$ Sm$""^(- 1)$], [],
  [$E_(upright("a,ox"))$], [氧化活化能], [0.65电子伏特], [],
  [$E_(upright("a,red"))$], [还原活化能（表面/台阶）], [0.62/0.58电子伏特], [],
  [$E_(upright("a,nuc"))$], [成核活化能], [0.81电子伏特], [\[29\]],
  [$E_(upright("a,diff"))$], [Ag 扩散的活化能$""^(+)$], [0.61电子伏特], [],
  [$E_(upright("a,surf"))$], [Ag$""^(+)$ 表面扩散的活化能], [0.59电子伏特], [],
  [$rho_(upright("Ag"))$], [Ag的质量密度], [10,490 公斤米$""^(- 3)$], [\[30\]],
  [$rho_(upright("TiO")_x)$], [TiO$""_2$ 的质量密度], [4,230 公斤米$""^(- 3)$], [\[31\]],
  [$c_(upright("Ag"))$], [Ag的热容], [235 Jkg$""^(- 1)$K$""^(- 1)$], [\[32\]],
  [$c_(upright("TiO")_x)$], [TiO$""_2$ 的热容], [700焦耳$""^(- 1)$K$""^(- 1)$], [\[33\]],
  [$lambda_(upright("Ag"))$], [银的热导率], [429 Wm$""^(- 1)$K$""^(- 1)$], [\[34\]],
  [$lambda_(upright("TiO")_x)$], [TiO$""_2$ 的导热系数], [7 Wm$""^(- 1)$K$""^(- 1)$], [\[35\]],
  table.hline(stroke: 0.85pt + accent),
))

还原和氧化的速率可以从 Butler-Volmer 方程 \[24\] 得出。一发现

#eqblock("4", $k_(upright("red")) & = nu_0 exp (- frac(E_(upright("a,red")) - alpha_0 z_i e Delta phi.alt, k_(upright("b")) T \( bold("r") \, t \)))$)

#eqblock("5", $k_(upright("ox")) & = nu_0 exp (- frac(E_(upright("a,ox")) - \( 1 - alpha_0 \) z_i e Delta phi.alt, k_(upright("b")) T \( bold("r") \, t \)))$)

电荷转移系数 $alpha_0 = 0.5$ 以及还原和氧化的活化能 $E_(upright("a,red"))$ 和 $E_(upright("a,ox"))$。

电极/TiO$Delta phi.alt$ 和灯丝/TiO$""_x$ 界面处的电势差 $""_x$ 给出为 $Delta phi.alt = phi.alt_(upright("TiO")_x) - phi.alt_(upright("electrode"))$ 和 $Delta phi.alt = phi.alt_(upright("TiO")_x) - phi.alt_(upright("filament"))$，分别。异相成核过程取决于其环境。因此，成核时间常数可以作为 Ag 浓度的函数给出。此处，Ag$""^(+)$ 离子的成核类似于 \[26\] 建模为单粒子过程，其中成核过程与材料浓度无关。这可确保减少非常耗时的 3D 模拟的模拟时间。事实上，必须首先达到临界银浓度，以便成核变得可能，并且由此导致的过程减慢在此通过增加的活化能来表示。在这些模拟中，使用以下成核速率：

#eqblock("6", $k_(upright("nuc")) = nu_0 exp (- frac(E_(upright("a,nuc")) - alpha_0 z_i e Delta phi.alt, k_(upright("b")) T \( bold("r") \, t \)))$)

成核的活化能 $E_(upright("a,nuc"))$。这种建模方法的正确性可以在事后通过成核活化能通过实验得到证实。对于高电压，设置灯丝所需的时间 ($t_(upright("set"))$) 随着所施加的电压呈指数下降。这反映在阿累尼乌斯形式的过程速率方程中。对于小电压 \[36\]，$t_(upright("set"))$ 变得无限大。因此，对于每个氧化步骤，额外的电压依赖条件

#eqblock("7", $zeta < - log [cos \( xi V_(upright("appl")) \)]$)

必须满足均匀分布随机数 $zeta in \[ 0 \, 1 \]$、拟合参数 $xi$ 和施加电压 $V_(upright("appl"))$。

顺便说一句，众所周知，TiO$""_x$ 中的空位在电场中移动并可以形成导电丝。根据银离子迁移和空位迁移的动力学，后者可能对电场分布产生影响，从而影响银丝的形成。然而，这项工作忽略了这种机制。

所有提到的过程都取决于电场。可以根据连续性方程$nabla dot.op bold("j") = 0$计算。这里，位移电流被忽略。借助简单的尺度分析，可以证明这一假设是合理的。事实证明，位移电流与 $mu epsilon.alt L^2 \/ c^2 T^2$ 成比例。其中，L和T分别是系统的典型长度和时间尺度。当 $L prop$ 1 nm 和 $T prop$ 1 s 时，可以发现 $mu epsilon.alt L^2 \/ c^2 T^2 lt.double 1$。

通过器件的电子传输主要是欧姆传导。在文献中，灯丝和电极之间的隧道电流通常被报道为主要的传输机制\[19\]。为了表明电子传输不是由隧道电子主导，我们将欧姆电流与 0.5 nm 模拟中解析的最小可能距离处的隧道电流进行了比较。选择这个距离是因为隧道电流随隧道势垒的厚度呈指数变化，但欧姆电流仅呈线性变化。因此，对于最小可能距离，预计隧道电流和欧姆电流之间的最大比率$I_(upright("tun")) \/ I_(upright("ohm"))$。隧道电流密度可以使用西蒙斯方程\[37\]计算。隧道势垒的高度选择为 $Phi_(upright("TB")) = Phi_(upright("TiO")_x \/ upright("Ag")) = 0.36$ eV \[38\]。电子的有效质量选择为 $m_e^(*) = 9 m_e$ \[39\]。

欧姆电流密度由 $j = sigma E$ 和 $sigma = sigma_(upright("TiO")_x) = 100$ S/m 计算。由于 TiO$""_x$ 基体的高电导率，即使在灯丝和电极之间的距离尽可能最小的情况下，欧姆电流密度也明显大于隧道电流密度（见图 2）。

#figimg("2", [电极与灯丝距离为 0.5 nm 时隧道电流与欧姆电流密度的比较 \[40\]], "/figures/ch06_fig02.png", width: 95.3%)

因此，广义欧姆定律，

#eqblock("8", $bold("j") = sigma \( bold("r") \) bold("E") \( bold("r") \) \,$)

相应材料的局部电导率 $sigma \( bold("r") \)$ 和局部电场 $bold("E") \( bold("r") \)$ 用于描述电子电流密度。由于系统的动力学是准稳态的，因此电场可以写为 $bold("E") = - nabla Phi$。因此，静电势的微分方程由下式给出

#eqblock("9", $nabla dot.op (sigma \( bold("r") \) nabla Phi) = 0$)

为了求解该微分方程，将狄利克雷边界条件应用于上界面和下界面。周期性边界条件应用于所有其他接口。在结构化网格上使用逐次过松弛方法对微分方程进行数值求解。通过设备的电流 I 使用积分计算

#eqblock("10", $I = integral_A sigma \( bold("r") \) bold("E") \( bold("r") \) dot.op bold("n") d A .$)

这可以在任何垂直位置进行评估，因为连续性方程在任何地方都隐式满足。

ECM 单元中化学和物理过程的所有速率均以指数方式取决于当地温度。因此，温度是 ECM 细胞忆阻行为的决定性参数。由于 LRS 中的金属丝穿过高电阻电解质基质并连接顶部和底部电极，因此流经 ECM 单元的电流集中到金属丝。这会导致通过灯丝的电流密度很大，因此可能会因焦耳热而产生很高的温度。因此，恒定温度的假设可能不合理，因此需要计算设备中的温度。表 1 还列出了热传导方程的材料相关参数。为了研究温度对忆阻行为的影响，计算了两种不同材料 Ag 和 TiO$""_x$ 中的温度。这些材料中温度演变的时间常数可以基于对 $tau_(upright("Ag")) prop 5.7 times 10^(- 15)$ s 和 $tau_(upright("Ag")) prop 4.2 times 10^(- 13)$ s 的尺度分析来估计，系统的典型长度尺度为 1 nm。因此，离子运动的典型时间尺度由相应迭代的离子的最大跳跃率 $k_(i j)$ 得出，

#eqblock("11", $tau_(upright("hop")) = frac(ln zeta, k_(i j)) = ln zeta thin nu_0^(- 1) exp (frac(E_(upright("a")), k_(upright("b")) T)) approx 10^(- 2) upright("s") \,$)

具有均匀分布的随机数 $zeta in \] 0 \, 1 \]$。因此，忆阻行为的时间尺度明显大于温度发展的时间常数。因此，稳态热方程，

#eqblock("12", $- nabla dot.op \( lambda nabla T \) = bold("j") dot.op bold("E") \,$)

求解即可计算温度。 $lambda \( bold("r") \)$ 是与材料相关的热导率，而右侧表示焦耳热源项。在整个模拟过程中，上下边界表面均设置为室温。所有其他接口再次使用周期性边界条件。该微分方程在网格上进行数值求解，该网格也用于计算势。为了考虑温度对离子运动的影响，将计算出的温度插入化学和物理过程速率的速率方程中。

#h2([4　结果与讨论])

该仿真模型用于计算 Ag/TiO$""_x$/Pt ECM 电池的 IV 特性以及原子态和转换动力学。将理想电压源施加到 Ag 电极，而惰性 Pt 电极设置为 0 V 的恒定电势。源电压和施加到器件的电压以及计算的 IV 特性如图 3 所示。计算的 IV 特性与 Yang 报道的实验测量结果非常一致\[41\]。所施加电压的时间特性的五个实例由数字(1)-(5)表示，并且复位过程的时间特性的六个不同实例由字母(a)-(f)表示。

#figimg("3", [ECM 单元的输入/输出行为。顶部：斜坡源电压（红色）和施加到模拟区域的电压（蓝色）作为时间的函数。底部：绘制的 IV 特性与源电压的关系。标记了电压斜坡期间的五个重要时间实例（绿点）和复位过程期间的六个重要时间实例（红点）。], "/figures/ch06_fig03.png", width: 92.4%)

电压斜坡的应用如下：电压源最初向器件应用斜率 0.5 V/s 的电压斜坡。为了防止电气击穿，电流被限制在最大值 $I_(upright("CC")) = 50 thin mu$A。如果通过器件的电流超过该值，则电压源将被替换为理想电流源，该电流源精确提供$I_(upright("CC"))$。这里，可以利用通过设备的电流和电压之间的线性关系。使用测试电压和相应的测试电流，可以获得器件的电阻$R_(upright("ECM"))$。根据该电阻和电流 $I_(upright("CC"))$，可以计算出 $V_(upright("CC")) = R_(upright("ECM")) I_(upright("CC"))$，即施加到器件的实际电压。该施加的电压不同于源电压。

当（原始）源电压达到 0.5V（选择该值是为了确保电阻开关）时，电压斜坡的斜率反转为 -0.5V/s。如果电流因此下降到 $I_(upright("CC"))$ 以下，则电流源再次被电压源取代。当电压达到-0.25 V时，电压斜坡的斜率反转为0.5 V/s，直到电压返回到0 V。

#figimg("4", [显示图 3 中五个标记时间实例的 ECM 细胞状态。左：细丝生长状态。右：相应的温度分布。], "/figures/ch06_fig04.png", width: 74.0%)

图 3 中选定的五个时间 (1)-(5) 实例的计算温度分布（右）和相应的原子状态（左）如图 4 所示。在原始状态下，施加的电压为 0 V，没有电流流过器件。所有 Ag 原子都在电极内 \[时间 (1)\]。由于没有电流流过器件，器件内的温度到处都是室温。当向 Ag 电极施加正电压时，由于外部施加电压感应的电场，氧化过程在电极处开始。氧化的正 Ag$""^(+)$ 离子穿过固态电解质，在 Pt 电极上形成稳定的核。它们在该核处还原并通过固态电解质形成导电丝。一旦导电丝连接两个电极，就会观察到流经丝的显着电流\[时间（2）\]。

在这一点上，值得一提的是，电阻开关不一定需要两个相对电极之间的连接。除了连接之外，灯丝和银电极之间也可以保留间隙。如果固体电解质的电阻相应较高，则隧道电流流过该间隙，或者欧姆电流流过该间隙，如此处所示。在这两种情况下，通过器件的电流明显小于通过灯丝连接的电流，这导致在相同的施加电压下器件内部的温度较低\[42\]。因此，间隙的保持只能通过相应小的电流限制来保证。

#figimg("5", [在导电丝电铸后立即计算图 3 中时间 (2) 处模拟区域的电流密度分布。], "/figures/ch06_fig05.png", width: 95.3%)

图 5 显示了灯丝连接上电极和下电极后不久的电流密度 \[时间 (2)\]。该电流密度用作温度计算的源项。正如预期的那样，电流主要流经导电丝并导致器件局部加热。由于焦耳热，器件的温度最高升至 320.9 K。当电流达到限制电流$I_(upright("CC"))$时，由于电阻减小，施加到器件上的电压降低（图3右侧的蓝线）。由于电流限制期间电压降低，灯丝的进一步生长显着减慢。

如果电压极性反转，电流再次增加\[时间(3)\]。因此，器件中的温度也再次升高并达到 305 K 左右。一旦灯丝断裂并因此两个相对电极之间的连接溶解\[时间 (4)\]，温度就会再次降至室温。由于固态电解质内的电场，灯丝被降解\[时间(5)\]。

#figimg("6", [计算导电丝电铸之前时间点 $t = 0.66$ s 模拟区域中的电场强度。], "/figures/ch06_fig06.png", width: 95.3%)

由于在此模拟中未设置成核种子，因此成核发生在 Pt 电极的随机位置。在这些成核位点，优先发生还原并形成稳定的簇。图 6 显示了时间 $t = 0.66$ s 时的电场强度。在簇的位置，由于锋利的边缘以及簇与银电极之间的距离减小，电场增加。因此，在这些位置处，细丝的生长被强烈加速。由于固体电解质内不均匀电场的影响，大团簇比小团簇生长得更快，最终形成导电丝。

由于周期性边界条件，可以想象将模拟盒的副本附着在 x 和 y 方向的模拟盒上，用于电场计算。模拟盒的这些副本中的电场影响模拟盒中的电场。到目前为止这是正确的，因为真实设备在 x 和 y 方向上比模拟盒延伸得更远。由于模拟箱中银的不均匀分布引起的表面粗糙度是随机分布的，因此周期性边界条件是一个很好的假设。然而，它限制了区分单丝或多丝行为的可解释性，因为可能会发生耦合。

由于细丝的生长强烈依赖于电场，因此凝固时间随施加的电压而变化。为了研究 ECM 单元的开关动力学，对设备施加了不同的恒定电压，并计算了灯丝电铸之前的时间。图 7 显示了这些计算的结果。根据所施加的电压，设定时间在 0.1 ms 至 10 s 范围内，计算出的器件开关动力学与 ECM 电池的相应实验测量结果相当\[43\]。

在所提出的模拟中特别令人感兴趣的另一个方面是重置过程的动力学。在最大负电流时，最高温度为 304.6 K。尽管器件内的功率密度越高，预计温度越高，但该模拟结果意味着临界温升对于集成电路中 ECM 单元的典型使用来说不是问题\[44\]。因此，很明显，溶解和灯丝重置过程主要是由电场引起的。

#figimg("7", [ECM 单元的切换动力学。计算出不同施加电压下不同细丝形成导电细丝的时间。], "/figures/ch06_fig07.png", width: 95.3%)

与相对突然的设置过程不同，重置过程通常是渐进的。此外，重置过程是随机的，并且每个周期都不同\[45\]。图 8 显示了图 3 中选择的复位过程 (a)-(f) 的六个时间实例中导电丝的原子状态。该图对于详细解释复位过程具有指导意义。在时间 (a)，灯丝完全建立，复位过程尚未开始。由于电场的作用，灯丝的银原子根据灯丝和固体电解质之间的电位降在随机位置氧化并远离灯丝。

#figimg("8", [图 3 中标记的六个时间处导电丝的原子配置。标记了重置过程的时间实例。], "/figures/ch06_fig08.png", width: 95.3%)

#figimg("9", [导电丝电铸之前时间 $t = 2.2$ s 的电势分布，位于穿过模拟区域的导电丝所在位置的截面中。], "/figures/ch06_fig09.png", width: 95.3%)

图 9 显示了在导电丝断裂前不久的时间 $t = 2.2$ s 时 ECM 单元横截面上静电势的分布。由于通过导电丝连接，从顶部电极到底部电极的电势几乎是线性的。随着灯丝收缩处电场强度的增加，观察到轻微的变化。灯丝在位置上大致均匀地受到电场的作用，并提供氧化过程。由此产生的灯丝变细导致上电极和下电极之间的几个弱连接\[时间(b)\]，如图8中的红色圆圈所示。因此，器件的电阻不断增长，受到随机溶解和离子运动的影响。这导致重置过程的随机行为。在这些薄弱的连接点处，由于电流密度和电阻增加，温度和电场都会增加。导电丝的断裂优先发生在这些窄点处\[时间(c)\]。灯丝分裂后。尽管如此，它仍然可以重新连接\[时间（d）\]，这再次导致电阻下降，从而导致电流增加。导电丝的最终断裂显示在时间 (e) 处。随着细丝后退，形成孤立的岛屿。此外，可以观察到灯丝的生长也是从活性银电极开始的。这种增长模式也可以在其他模拟 \[21\] 以及实验 \[46\] 中显示。

至此，还有两点值得讨论。首先，需要注意的是，只有当电解质基质的电导率使得欧姆电流超过隧道电流和离子电流传导时，所提出的模拟模型才有效。如果情况并非如此，则必须在连续性方程中考虑这些传导机制。

其次，需要指出的是，该模型特别关注温度和电场对复位过程的影响。该模型仅通过再氧化过程间接考虑了另一种电迁移机制。在文献中，几乎没有在 ECM 细胞重置过程的背景下讨论这种机制 \[47, 48\]。考虑到良好电导体中的电场，离子上的力可以表示为有效电荷数的函数。对于银，有效电荷数为−26 \[49\]。因此，电子流的力支配着灯丝中银上的电场力。它在灯丝的窄点处变得特别大（但在量子点接触中消失）。因此，电迁移可以促进银从灯丝中移出。一旦它们从灯丝中溶解，它们就具有单价电荷，并且不再受到电迁移的影响，而是受到电场的影响，因为根据图 5，电子电流被限制在灯丝内。因此，电迁移可能是灯丝初始断裂的关键机制。特别是由于灯丝中银所受力的大小，在该模型的未来扩展中应考虑这种机制。

#h2([5　结论和评论])

本章以典型的 Ag/TiO$""_x$/Pt ECM 电池为例，研究了 ECM 电池的忆阻行为。重点是电阻开关现象、灯丝生长的物理过程以及复位过程的驱动力。开发了一个仿真模型来解决这些问题。使用 kMC 方法描述离子运动。求解假设纯欧姆行为的连续性方程来计算电流密度和电场。此外，还求解了稳态热方程，以计算设备内受焦耳热影响的温度。首先，结果表明，与器件中的欧姆电流相比，隧道电流始终可以忽略不计。导电银丝的形成和溶解可以被认为是电阻开关的主要原因。此外，还可以描述导致细丝生长的主要化学和物理过程，例如氧化、扩散、还原和成核。结果表明，细丝生长的主要驱动力是电场。当灯丝和电极之间的距离变得非常小时，就会产生很大的电场。因此，生长主要发生在预成型（不完整）细丝的尖端。此外，有人认为计算出的器件 IV 特性与测量结果非常吻合。

为了研究导致重置过程的不同物理机制，计算了器件中电流密度的分布以及由此产生的温度升高。因此，最大电流密度约为 $8 times 10^13$ A/m^2，并且如预期的那样，主要流经导电丝。计算得出的复位过程中温度的最大增加约为5 K。因此，可以得出结论，复位过程的主要驱动力是电场，而不是温度。此外，还讨论了闭合灯丝中银的电迁移产生的力可能不可忽略。到目前为止，这个过程只是通过灯丝的再氧化过程间接包含在模拟中。最后详细描述了原子尺度的重置过程。

#h2([参考文献])

#reflist(([Dearnaley, G., Stoneham, A.M., Morgan, D.V.: Electrical phenomena in amorphous oxide films. Rep. Prog. Phys. 33(3), 1129 (1970)],
  [Gibbons, J.F., Beadle, W.E.: Switching properties of thin NiO films. Solid-State Electron. 7(11), 785–790 (1964)],
  [Hickmott, T.W.: Low-frequency negative resistance in thin anodic oxide films. J. Appl. Phys. 33(9), 2669–2682 (1962)],
  [Hirose, Y., Hirose, H.: Polarity-dependent memory switching and behavior of Ag dendrite in Ag-photodoped amorphous As2S3 films. J. Appl. Phys. 47(6), 2767–2772 (1976)],
  [Chua, L.O.: Memristor-the missing circuit element. IEEE Trans. Circuit Theory 18(5), 507–519 (1971)],
  [Chua, L.O., Kang, S.M.: Memristive devices and systems. Proc. IEEE 64(2), 209–223 (1976)],
  [Strukov, D., Snider, G.S., Stewart, D.R., Williams, R.S.: The missing memristor found. Nature 453(80), 80–83 (2008)],
  [Thomas, A.: Memristor-based neural networks. J. Phys. D: Appl. Phys. 46(9), 093001 (2013)],
  [Yang, J.J., Strukov, D.B., Stewart, D.R.: Memristive devices for computing. Nat. Nanotechnol. 8, 13–24 (2013)],
  [Yang, J.J., Strukov, D.B., Stewart, D.R.: Pattern recognition with TiOx-based memristive devices. AIMS Mater. Sci. 2, 203–216 (2015)],
  [Krzysteczko, P., Münchenberger, J., Schäfers, M., Reiss, G., Thomas, A.: The memristive magnetic tunnel junction as a nanoscopic synapse-neuron system. Adv. Mater. 24(6), 762–766 (2012)],
  [Shao, X.L., Zhou, L.W., Yoon, K.J., Jiang, H., Zhao, J.S., Zhang, K.L., Yoo, S., Hwang, C.S.: Electronic resistance switching in the Al/TiOx/Al structure for forming-free and area-scalable memory. Nanoscale 7, 11063–11074 (2015)],
  [Dirkmann, S., Hansen, M., Ziegler, M., Kohlstedt, H., Mussenbrock, T.: The role of ion transport phenomena in memristive double barrier devices. Sci. Rep. 6, 35686 (2016)],
  [Dirkmann, S., Mussenbrock, T.: Resistive switching in memristive electrochemical metallization devices. AIP Adv. 7(6), 065006 (2017)],
  [Dirkmann, S., Kaiser, J., Wenger, C., Mussenbrock, T.: Filament growth and resistive switching in hafnium oxide memristive devices. ACS Appl. Mater. Interfaces 10, 14857 (2018)],
  [Kuo, C.C., Chen, I.C., Shih, C.C., Chang, K.C., Huang, C.H., Chen, P.H., Chang, T.C., Tsai, T.M., Chang, J.S., Huang, J.C.: Galvanic effect of Au-Ag electrodes for conductive bridging resistive switching memory. IEEE Electron Device Lett. 36(12), 1321–1324 (2015)],
  [Pan, F., Gao, S., Chen, C., Song, C., Zeng, F.: Recent progress in resistive random access memories: materials, switching mechanisms, and performance. Mater. Sci. Eng. R: Rep. 83, 1–59 (2014)],
  [Tsunoda, K., Fukuzumi, Y., Jameson, J.R., Wang, Z., Griffin, P.B., Nishi, Y.: Bipolar resistive switching in polycrystalline TiO2 films. Appl. Phys. Lett. 90(11), 113501 (2007)],
  [Menzel, S., Tappertzhofen, S., Waser, R., Valov, I.: Switching kinetics of electrochemical metallization memory cells. Phys. Chem. Chem. Phys. 15, 6945–6952 (2013)],
  [Henglein, A., Giersig, M.: Formation of colloidal silver nanoparticles: capping action of citrate. J. Phys. Chem. B 103(44), 9533–9539 (1999)],
  [Dirkmann, S., Ziegler, M., Hansen, M., Kohlstedt, H., Trieschmann, J., Mussenbrock, T.: Kinetic simulation of filament growth dynamics in memristive electrochemical metallization devices. J. Appl. Phys. 118(21), 214501 (2015)],
  [Gergs, T., Dirkmann, S., Mussenbrock, T.: Integration of external electric fields in molecular dynamics simulation models for resistive switching devices. J. Appl. Phys. 123, 245301 (2018)],
  [Jameson, J.R., Gilbert, N., Koushan, F., Saenz, J., Wang, J., Hollmer, S., Kozicki, M.: Effects of cooperative ionic motion on programming kinetics of conductive-bridge memory cells. Appl. Phys. Lett. 100(2), 023505 (2012)],
  [Menzel, S., Kaupmann, P., Waser, R.: Understanding filamentary growth in electrochemical metallization memory cells using kinetic Monte Carlo simulations. Nanoscale 7, 12673–12681 (2015)],
  [Onofrio, N., Guzman, D., Strachan, A.: Atomic origin of ultrafast resistance switching in nanoscale electrometallization cells. Nat. Mater. 14, 440–446 (2015)],
  [Qin, S., Liu, Z., Zhang, G., Zhang, J., Sun, Y., Wu, H., Qian, H., Yu, Z.: Atomistic study of dynamics for metallic filament growth in conductive-bridge random access memory. Phys. Chem. Chem. Phys. 17, 8627–8632 (2015)],
  [Kulczyk-Malecka, J., Kelly, P., West, G., Clarke, G., Ridealgh, J., Almtoft, K., Greer, A., Barber, Z.: Investigation of silver diffusion in TiO2/Ag/TiO2 coatings. Acta Materialia 66, 396–404 (2014)],
  [Prada, S., Rosa, M., Giordano, L., Di Valentin, C., Pacchioni, G.: Density functional theory study of TiO2 /Ag interfaces and their role in memristor devices. Phys. Rev. B 83, 245314 (2011)],
  [Yoo, J., Park, J., Song, J., Lim, S., Hwang, H.: Field-induced nucleation in threshold switching characteristics of electrochemical metallization devices. Appl. Phys. Lett. 111(6), 063109 (2017)],
  [Enghag, P.: Encyclopedia of the Elements: Technical Data - History - Processing - Applications. Wiley (2004)],
  [Kharisov, B.I., Kharissova, O.V., Ortiz-Mendez, U.: CRC Concise Encyclopedia of Nanotechnology. CRC Press (2016)],
  [Abu-Eishah, S.I., Haddad, Y., Solieman, A., Bajbouj, A.: A new correlation for the specific heat of metals, metal oxides and metal fluorides as a function of temperature. Lat. Am. Appl. Res. 113(4), 257–264 (2004)],
  [Saeedian, M., Mahjour-Shafiei, M., Shojaee, E., Mohammadizadeh, M.R.: Specific Heat Capacity of TiO2 Nanoparticles. J. Comput. Theor. Nanosci. 9(4), 616–620 (2012). https:\/\/doi.org/10.1166/jctn.2012.2070],
  [Ho, C.Y., Powell, R.W., Liley, P.E.: Thermal conductivity of the elements. J. Phys. Chem. Ref. Data 1(2), 279–421 (1972)],
  [Lu, Y.M., Noman, M., Picard, Y.N., Bain, J.A., Salvador, P.A., Skowronski, M.: Impact of joule heating on the microstructure of nanoscale TiO2 resistive switching devices. J. Appl. Phys. 113(16), 163703 (2013)],
  [Russo, U., Kamalanathan, D., Ielmini, D., Lacaita, A.L., Kozicki, M.N.: Study of multilevel programming in programmable metallization cell (PMC) memory. IEEE Trans. Electron Devices 56(5), 1040–1047 (2009)],
  [Simmons, J.G.: Generalized formula for the electric tunnel effect between similar electrodes separated by a thin insulating film. J. Appl. Phys. 34(6), 1793–1803 (1963)],
  [Haus, J.W., Li, L., Katte, N., Deng, C., Scalora, M., de Ceglia, D., Vincenti, M.A., Buranasiri, P.: Nanowire metal-insulator-metal plasmonic devices. Proc. SPIE 8883 (2013)],
  [Enright, B., Fitzmaurice, D.: Spectroscopic determination of electron and hole effective masses in a nanocrystalline semiconductor film. J. Phys. Chem. 100(3), 1027–1035 (1996)],
  [Dirkmann, S.: Ph.D. Thesis, Ruhr University Bochum (2018)],
  [Yang, L.: Resistive Switching in TiO2 Thin Films. Forschungszentrum Jülich (2011)],
  [Di Martino, G., Tappertzhofen, S., Hofmann, S., Baumberg, J.: Nanoscale plasmon-enhanced spectroscopy in memristive switches. Small 12(10), 1334–1341 (2016)],
  [Lübben, M., Menzel, S., Park, S.G., Yang, M., Waser, R., Valov, I.: SET kinetics of electrochemical metallization cells: influence of counter-electrodes in SiO2 /Ag based systems. Nanotechnology 28(13), 135205 (2017)],
  [Menzel, S., Valov, I., Waser, R., Adler, N., van den Hurk, J., Tappertzhofen, S.: Simulation of polarity independent RESET in electrochemical metallization memory cells. In: 5th IEEE International Memory Workshop, pp. 92–95 (2013). https:\/\/doi.org/10.1109/IMW.2013.6582106],
  [Valov, I., Linn, E., Tappertzhofen, S., Schmelzer, S., van den Hurk, J., Lentz, F., Waser, R.: Nanobatteries in redox-based resistive switches require extension of memristor theory. Nat. Commun. 4, 1771 (2013)],
  [Celano, U., Goux, L., Belmonte, A., Opsomer, K., Franquet, A., Schulze, A., Detavernier, C., Richard, O., Bender, H., Jurczak, M., Vandervorst, W.: Three-dimensional observation of the conductive filament in nanoscaled resistive memory devices. Nano Lett. 14(5), 2401–2406 (2014)],
  [Celano, U.: Metrology and Physical Mechanisms in New Generation Ionic Devices. Ph.D. thesis, Catholic University of Leuven (2016)],
  [Ielmini, D., Waser, R.: Resistive Switching: From Fundamentals of Nanoionic Redox Processes to Memristive Device Applications. Wiley (2016)],
  [D’Heurle F., Rosenberg, R.: Physics of Thin Films in: Advances in Research and Development. Academic Press (1974)],))
