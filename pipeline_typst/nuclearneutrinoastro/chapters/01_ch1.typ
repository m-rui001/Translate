#import "../template.typ": *
#import "../tables.typ": *
#import "../cetz_figs.typ": *

= 第 1 章 太阳型恒星核能产生的理论

== 1.1 经典热力学：对流平衡中的多方气态球

在 Mayer (1942) 和 Helmholtz (1847) 发现能量守恒定律后不久，正是 J. R. Mayer 提出了太阳发射的辐射能起源问题。J. R. Mayer 的能量守恒定律（热力学第一定律）考虑了热能。如果 $upright(d) Q$ 是所讨论的系统从周围环境吸收的热量，那么该能量守恒定律为：

#eqn("1.1")[$ upright(d) Q = upright(d) U + upright(d) W, $]

其中 $upright(d) U$ 是系统从一个平衡态转变到另一个平衡态时内能的变化，$upright(d) W$ 是系统对周围环境所做的功。1848 年，J. R. Mayer 指出太阳辐射能的来源应该是坠落陨石的动能。最后，在 Helmholtz (1847) 和 Lord Kelvin (1861) 的假设中，我们看到了 J. R. Mayer 思想的改进，他们证明了太阳自身的引力收缩可能是辐射能的重要来源。然而，早在 Lane (1870) 考虑处于对流平衡且计入内部引力的恒星构型，以及 Ritter (1878) 关于气态构型均匀膨胀和收缩的研究结果的基础上，就已经表明引力收缩无法维持太阳的光辉（HELMHOLTZ-KELVIN 收缩时间尺度）。这个对于太阳内部结构理论非常重要的结论，与 Clausius (1870) 的维里定理（也称为 POINCARE 定理）所描述的处于稳态平衡的气态球的宏观结构密切相关：

#eqn("1.2")[$ 2 T + Omega = 0 $]

其中 $T$ 是粒子的总动能，$Omega$ 是系统的总引力势能。对于处于引力平衡的气态球中的绝热过程，由式（1.1）可得球体内能的变化 $upright(d) U$ 为

#eqn("1.3")[$ upright(d) U = - P upright(d) V, $]

其中 $P$ 是气体压强，$upright(d) V$ 是体积的变化。考虑到理想气体满足 $P V = R T$，有

#eqn("1.4")[$ (upright(d) T)/(T) = - (gamma - 1) (upright(d) V)/(V), $]

其中 $R$ 是气体常数，$gamma$ 是绝热指数。利用式（1.3）和（1.4），对于理想气体有

#eqn("1.5")[$ U = (2 T)/(3 (gamma - 1)), $]

根据 POINCARE 定理式（1.2），这可以写成

#eqn("1.6")[$ U = - (Omega)/(3 (gamma - 1)). $]

式（1.6）的结果可追溯到 Ritter (1880a)。总能量 $E$ 则由下式给出

#eqn("1.7")[$ E = U + Omega = (3 gamma - 4)/(3 (gamma - 1)) Omega. $]

从式（1.7）可以明显看出，当 $gamma < 4/3$ 时，气态球对于绝热脉动是不稳定的。Ritter (1880a) 在其卓越的论文中还得到了气态球的振荡周期与其平均密度的平方根成反比的结果。

作为备注，我们应当在此提到 Maxwell (1860) 在 1860 年得到了速度在 $v$ 与 $v + upright(d) v$ 之间的气体粒子的概率分布：

#eqn("1.8")[$ f(v) upright(d) v = (2/pi)^(1/2) (m/(k T))^(3/2) v^2 exp(- (m v^2)/(2 k T)) upright(d) v, $]

其中 $m$ 是所讨论粒子的质量。早在 Ritter (1879) 的论文中，式（1.8）的推论就在自身引力作用下气态球对流平衡的发展中起到了重要作用。式（1.8）也直接遵循 L. Boltzmann (1872) 在 1872 年发现的 MAXWELL-BOLTZMANN 方程解。

Ritter (1880) 和 Lane (1870) 首次给出了支配气态球结构的基本微分方程：

#eqn("1.9")[$ 1/r^2 upright(d)/(upright(d) r) (r^2/rho (upright(d) P)/(upright(d) r)) = - 4 pi G rho, $]

该方程可以通过考虑引力平衡的两个基本方程推导出来：

#eqn("1.10")[$ (upright(d) M(r))/(upright(d) r) = 4 pi r^2 rho, quad "质量守恒" $]

#eqn("1.11")[$ (upright(d) P)/(upright(d) r) = - (G M(r) rho)/r^2, quad "流体静力平衡" $]

A. Ritter 研究了处于对流平衡的气态球的性质，其中压强 $P$ 和物质密度 $rho$ 遵循以下规律：

#eqn("1.12")[$ P = K rho^(1 + 1/n), $]

这被称为指数为 $n$ 的多方球。结合式（1.12）和（1.9），我们得到了著名的 莱恩-埃姆登方程：

#eqn("1.13")[$ 1/xi^2 upright(d)/(upright(d) xi) (xi^2 (upright(d) theta)/(upright(d) xi)) + theta^n = 0, $]

其解满足初始条件 $theta(0) = 1$ 和 $theta'(0) = 0$。通过代入 $rho = lambda theta^n$，$r = alpha xi$，以及 $alpha = [( (n + 1) K ) / (4 pi G) lambda^(1/n - 1)]^(1/2)$，可以从式（1.9）和（1.12）得到 莱恩-埃姆登方程 式（1.13）。式（1.13）的特殊情况，即当 $n = 0, 1, 5$ 时，具有显式解析解。Fowler (1914a, b, 1930, 1931) 在 1914–1931 年间的一系列四篇论文中，为 莱恩-埃姆登方程 式（1.13）及更一般方程的研究奠定了数学基础。

然而，由二阶非线性微分方程 式（1.13）支配的多方恒星理论在 Emden (1907) 的著作中达到了顶峰。当时采用的基本观点是恒星内部的能量传输是通过对流运动进行的。但是，早在 1894 年，Sampson (1894) 就引入了通过辐射过程而非对流过程进行能量传输的概念。这一概念不得不等待热力学的进一步发展。1905 年，E. Rutherford 在曼彻斯特的前任 Schuster (1905) 将辐射能量传输的思想应用于大气层，这也促成了 Schwarzschild (1906) 关于太阳大气物理状态的著名论文。该论文包含了局部热力学平衡的概念。

文献中普遍认为，包含完整多方恒星理论的 Emden (1907) 著作的出版，标志着恒星构型内部结构研究第一个时代的结束。在随后的几十年里，人们主要认识到了恒星内部辐射能量传输的重要性，并对辐射传输理论进行了详细的发展。
== 1.2 原子结构量子理论：不透明度

尽管 E. Hertzsprung (1905) 在 1905 年就已经认识到巨星和矮星之间的区别，但赫罗图（HERTZSPRUNG-RUSSELL diagram）的完整发现直到 1913 年才实现。在 1911–1914 年间，Hertzsprung (1911, 1912) 和 Russell (1914) 确信他们的图表对于研究恒星演化具有重要意义。事实上，基于观测的恒星演化理论之所以成为可能，首先是与前文讨论的由 LANE、RITTER 和 EMDEN 所做的恒星内部结构研究联系在一起的。

Bohr (1913) 在其关于原子和分子结构的系列论文中，通过建立原子结构与普朗克（PLANCK）作用量子之间的联系，奠定了原子结构量子理论的基础。非常有趣的是，大约在此时产生了一个想法，即直到那时为止所考虑的机械能或放射性能源远不足以维持太阳的辐射。考虑到自大约 $10^9$ 年前地球形成以来，太阳的光度并没有发生显著变化，Perrin (1920) 和 Eddington (1920) 在 1920 年推测，在太阳内部一定是通过氢转化为氦产生了亚原子能。正如我们将在下文看到的，恒星核能产生理论的发展与天体物理等离子体理论的基础密切相关。例如，在 1923 年，Debye (1923) 和 E. HÜCKEL 已经证明，等离子体中的电子以这样一种方式运动，即在大于德拜-休克尔（DEBYE-HÜCKEL）长度的距离上屏蔽掉测试电荷的库仑（COULOMB）场。

辐射平衡理论、玻尔（BOHR）原子结构理论与 LANE、RITTER 及 EMDEN 的结果之结合由 Eddignton (1916a, b, 1918) (1916–1918) 实现，并提出了一套更完善的恒星内部结构理论。他是第一个将辐射平衡概念应用于恒星内部的人，并假设热量在恒星内部通过辐射传输，其流动控制着内部温度分布。处于辐射平衡状态的恒星平衡方程现在由式（1.11）组成，其中考虑了气压 $P_g = k N_A rho T / mu$ 和辐射压 $p_r = a T^4 / 3$，以及辐射能量传输方程：

#eqn("1.14")[$ upright(d)/(upright(d) r) (1/3 a T^4) = - (chi rho)/c (L(r))/(4 pi r^2), $]

和能量守恒方程：

#eqn("1.15")[$ (upright(d) L(r))/(upright(d) r) = 4 pi r^2 rho epsilon, $]

其中 $chi$ 是气体吸收辐射能力的度量（不透明度），而 $epsilon$ 是单位质量在单位时间内释放的热能总量（能量产生率）。虽然不透明度 $chi$ 可以通过辐射传输的物理理论来确定，但作为核能产生率的量 $epsilon$ 在当时仍然是不确定的。Eddington (1926) 的著作在 20 世纪 20 年代末对这一情况进行了综述。在接下来的十年里，人们在推导详细的恒星模型方面做了大量工作。

== 1.3 原子核结构量子理论：核能产生率

Eddington (1926) 著作出版后的几十年，其特点是量子力学在恒星内部物理学中的突破。Fowler (1926) 做出了一项基本发现，即白矮星中的电子集合必须在费米-狄拉克（FERMI-DIRAC）统计意义上是简并的，正如不久后 W. Pauli 和 A. Sommefeld 证明金属中的电子情况一样。他推导了简并物质的状态方程 $P = k rho^(5/3)$，其中 $k$ 是一个常数。大约在此时，Wentzel (1926)、Kramers (1926) 和 Brillouin (1926) 研究了库仑场中带电粒子薛定谔（SCHRÖDINGER）方程的近似解，这些解后来被称为库仑波函数。正如 Gamow (1928)、Gurney 和 Condon (1928, 1929) 首先详细讨论的那样，恒星内部预期的低能带电粒子相互作用受库仑势垒穿透因子的支配。至此，恒星核能产生的理论基础已经建立。Atkinson (1929) 和 F.G. Houtermans 借助简单的物理考虑，研究了由质子俘获引起的元素嬗变。Fowler (1929) 和 Wilson (1929) 发展了带电粒子的共振穿透理论，从而在核反应中区分了非共振和共振粒子相互作用。

一个重要的事实是，Eddington (1926) 在其书中成功地从恒星稳态的考虑中推导出了质量 $M$、光度 $L$ 和不透明度 $chi$ 之间的关系，而当时并不知道能量产生率 $epsilon$ 对密度 $rho$ 和温度 $T$ 的依赖关系。然而，与爱丁顿的观点相反，Milne (1930) 建议，在考虑恒星模型的稳态时，必须将质量、光度和不透明度作为独立参数，并且观测到的质光关系应取决于能量产生过程的内在物理，而不仅仅来自稳态考虑的推论。在 1926–1939 年间，通过对恒星内部结构微分方程（1.10）、（1.11）以及作为气体动压力 $p_g$ 和辐射压 $p_r$ 之和的总压力的分析，建立了一些重要的积分定理。这些积分定理允许估算恒星内部所有相关物理变量（密度、压力、温度）的平均值和中心值。最重要的两个定理可能归功于 Vogt (1926) 和 Russell (1927) 以及 Strömgren (1937)。

沃格特-罗素（VOGT-RUSSELL）定理适用于处于辐射平衡及对流平衡的气态恒星，该定理指出，在关于三个本构关系 $P, chi, epsilon$ 的一般假设下，如果额外考虑到边界条件：在 $r=0$ 处 $M(r)=0$；在 $r=R$ 处 $M(r)=M, L(r)=L$ 且 $P(r)=0$，则四个一阶常微分方程（1.10）、（1.11）、（1.14）、（1.15）构成了恒星结构问题的一个自洽系统。该定理阐明，如果压力 $P$、不透明度 $chi$ 和能量产生率 $epsilon$ 仅是局部密度 $rho$、温度 $T$ 和化学成分 $X_i$ 的函数，那么恒星的结构就由其质量和化学成分唯一确定。沃格特-罗素定理在观测上的主要推论是，赫罗图中恒星分布中的不同恒星具有不同的化学成分。斯特伦格伦（STRÖMGREN）定理指出，对于辐射压可忽略且处于辐射平衡的恒星，如果能量产生率 $epsilon$ 和不透明度 $chi$ 遵循一般幂律：

#eqn("1.16")[$ L = "constant" dot 1/chi_0 M^(5+s)/R^s mu^(7+s), $]

#eqn("1.17")[$ epsilon = epsilon_0 rho^alpha T^nu, quad chi = chi_0 rho T^(-3-s), $]

#eqn("1.18")[$ epsilon = epsilon_0 rho^alpha T^nu, quad chi = chi_0 rho T^(-3-s), $]

其中 $alpha, nu, s, epsilon_0$ 和 $chi_0$ 是任意常数。式（1.16）中的常数仅分别取决于指数 $alpha, nu$ 和 $s$。同样，斯特伦格伦定理（1.16）的价值在于得到了光度 $L$ 对 $M$ 和 $R$ 的依赖关系，从而允许理论与观测进行比较。斯特伦格伦定理的特殊之处在于，$L$ 对所引入的关于能量产生率（通过 $alpha$ 和 $nu$）和不透明度（通过 $s$）的物理假设具有更真实的依赖性。

除了普通恒星（主序星）的内部结构理论外，Chandrasekhar (1931) 在 1931 年认识到，随着相对论简并度的增加，白矮星的半径在有限的极限质量 $1.4 M_"⊙"$ 处趋于极限值零，且对化学成分有微弱的依赖。主要结果是白矮星是稳定的，或者只能以 $M <= 1.4 M_"⊙"$ 的质量存在（钱德拉塞卡极限质量）。随后，Chandrasekhar (1935) 推导了完全简并气体的精确状态方程。关于简并物质物理和白矮星的大部分材料，以及用解析方法构建恒星模型的内容，都总结在 Chandrasekhar (1939) 的专著中。

== 1.4 具有核燃烧的恒星模型：核反应率

Chandrasekhar (1939) 专著出版后的几十年里，人们在实验室测量的基础上进一步阐明了核反应的细节并确定了反应率。作为详细阐述的例子...
== 1.5 太阳中微子实验：太阳中微子发射率

关于核反应理论，我们参考 Breit (1936) 给出的核截面解析处理方法以及 Wigner (1936) 的单共振公式。20 世纪 30 年代核物理学的飞速发展使 Weizsäcker (1937)、Bethe (1938) 和 Critchfield (1938) 能够计算出在太阳深处（CNO 循环）约 $10^6$ 至 $10^8$ K 温度下可能发生的核反应。至此，恒星能量产生的问题得到了解决。Bethe (1939) 在 1939 年研究的反应链（质子-质子链）提供了氢转化为氦的第二种可能性。详尽的实验研究，特别是 Fowler (1984a) 对低能核反应截面的研究，为我们了解恒星核能产生做出了重大贡献。考虑到氢燃烧的恒星演化理论的首批结果之一是，恒星在相当一部分（$approx 10%$）氢被烧掉之前，一直保持在主序带的紧邻区域。如果已燃物质和未燃物质之间不发生混合，那么有效温度-光度图中的演化轨迹就会向右上方进入红巨星区域，这是 Schönberg (1942) 和 S. Chandrasekhar 早在 1942 年就得到的结果。结合 Salpeter (1952) 提出的更详尽的天体物理截面因子概念，核燃烧恒星理论取得了重要进展。在恒星深处，假设一部分氢已被耗尽，由于引力收缩，温度会升高到 $10^8$ K 以上。Öpik (1951) 和 Salpeter (1952b) 在 1951/1952 年指出，氦燃烧开始按照三 $alpha$ 过程生成碳。从 Hoyle (1955) 和 Schwarzschild (1955) 的重要论文开始，恒星演化理论研究的增长也标志着 LANE-RITTER-EMDEN-EDDINGTON 恒星内部结构理论的根本性扩展。面对理论和观测结果，此前关于恒星内部物质在其演化过程中不断混合的假设不得不被放弃。恒星演化理论的新概念诞生了，它将恒星的演化视为核燃烧阶段的连续过程。这些进展在 Schwarzschild (1958) 和 Hayashi (1962) 的专著中有所描述。

== 1.5 太阳中微子实验：太阳中微子发射率

20 世纪 60 年代初大型快速计算机的发展对恒星结构的研究产生了深远影响。不再需要使用 Schwarzschild (1959) 书中讨论的手动积分技术。对恒星内部结构和演化进行详尽数值研究的第一块基石是 Henyey (1959) 引入的方法，即把恒星结构划分为许多同心区域，然后在这些区域的边界上以差分形式求解恒星结构的微分方程。

这项研究的第二块基石是 Fowler (FowlerEtAl 1967; HarrisEtAl 1983) 的核反应率系统学，发表在《核天体物理手册》（1967, 1975, 1983）系列中。作为指南，Fowler 的核反应率引导计算机模拟恒星从主序阶段经过红巨星阶段，直到被称为白矮星和超新星的恒星演化最终阶段。就目前恒星内部结构和演化理论的范围而言，出现了一系列广泛的天体物理问题，这些问题的处理或多或少独立于上述简要描述的 LANE-RITTER-EMDEN-EDDINGTON-CHANDRASEKHAR 经典理论。仅举几例：黑洞和中子星理论、恒星发射中微子和引力波、脉动和振荡星、密近双星、第三星族星等等。关于恒星内部结构和演化理论近期历史的说明性介绍，请参见 Kippenhahn (1984) 和 Iben Jr. (1985)。

在下文中，我们将再次回到 30 年代建立的太阳内部结构经典理论。诚然，自从 Weizsäcker (1937)、Bethe (1938)、Chrichfield (1938) 和 Bethe (1939) 发现太阳能产生的核反应以来，人们就已经知道，除了光子之外，太阳在核反应过程中还会发射出第二种稳定的、不带电且静止质量约为零的粒子，它带走了能量：中微子。此外，中微子的两个主要特征是众所周知的，即与物质的弱相互作用，以及中微子仅产生于恒星的能量产生区域，因此与光子不同，它们携带了恒星核心条件的直接证据。探测太阳发射中微子的第一次认真尝试可以追溯到 Davis Jr. (1955)，他使用了一种基于反应 $""^37 "Cl"(nu, e^-1) ""^37 "Ar"$ 的放射化学中微子探测器。这种放射化学方法是 Pontecorvo (1946) 在 1946 年提出的。注意，当时人们普遍认为中微子和反中微子是等效的。在 R. DAVIS Jr. 及其同事对 Cl-Ar 实验进行了长期的改进之后，适用于当今太阳中微子通量实验和理论计算的计数实验由 Davis Jr. (1968)、D.S. HARMER 和 K.C. HOFFMAN 于 1968 年开始。15 年多来太阳中微子实验的最终结果是理论与观测之间存在约 4 倍的差异。Bahcall (1982) 表明，考虑到太阳的标准模型，并在合理的变动范围内改变所有参数，如果不在其他方面与观测结果出现矛盾，这种差异仍然存在。

正如普遍预期的那样，各种核反应产生的中微子通量强烈依赖于模型参数。但是，乍一看，人们可以预测每秒每 $"cm"^2$ 到达地球表面的太阳中微子数量。这个总数大约是：

#eqn("1.19")[$ N_(nu) = (2 L_("⊙"))/(E) approx 2 times 10^38 s^(-1), $]

其中 $L_("⊙")$ 是太阳的光度，$E$ 是太阳核能产生的总净核反应（质子-质子链）释放的能量，不包括两个发射中微子的能量。因此，地球上的太阳中微子通量为：

#eqn("1.20")[$ phi_(nu) = (N_(nu))/(4 pi (A U)^2) approx 6.5 times 10^10 nu "cm"^(-2) s^(-1). $]

正如将在随后的第一章和第二章中展示的那样，关系式（1.19）可以通过构建一个简单的太阳模型来推导，该模型求解相应的微分方程（1.10）、（1.11）、（1.15），并考虑上述讨论的边界条件，并假设理想气体的状态方程。为此，我们不采用（1.17）中给出的核能产生率的唯象形式，而是考虑由量子统计论证得出的关系：

#eqn("1.21")[$ epsilon_(12) = 1/rho E_(12) r_(12)(rho, T), $]

其中 $r_(12)$ 表示核素 1 和 2 之间的热核反应率，$E_(12)$ 是所讨论的核反应中释放的能量。（1.21）中的热核反应率 $r_(12)$ 可以从第一性原理推导出来，包括共振与非共振以及麦克斯韦-玻尔兹曼与非麦克斯韦-玻尔兹曼反应率之间的区别。最后，$r_(12)$ 不仅将是密度 $rho$、温度 $T$ 和化学成分 $X_i$ 的函数，还将是亚原子量的函数：

#eqn("1.22")[$ r_(12) = f(rho, T, X_i, Z_1, Z_2, A_1, A_2, S_(12)) $]

其中 $Z_i$ 表示原子序数，$A_i$ 是质量数，$S_(12)$ 是核截面因子。那么，根据（1.15）和（1.21），归因于所讨论核反应的太阳核输出为：

#eqn("1.23")[$ L_(12)(R_("⊙")) &= integral_0^(R_("⊙")) upright(d)r 4 pi r^2 rho(r) epsilon_(12)(r) \ &= integral_0^(R_("⊙")) upright(d)r 4 pi r^2 E_(12) r_(12)(rho(r), T(r)). $]

太阳中由于核素 1 和 2 之间的核反应产生的中微子总数可以写为：

#eqn("1.24")[$ N_(12) = (L_(12)(R_("⊙")))/(E_(12)) = 4 pi integral_0^(R_("⊙")) upright(d)r r^2 r_(12)(rho(r), T(r)). $]

如（1.22）所示，由于核素 1 和 2 之间的反应产生的太阳数量输出是恒星模型参数和亚原子量的函数：

#eqn("1.25")[$ L_(12) = f(R, rho, T, X_i, Z_1, Z_2, A_1, A_2, S_(12)). $]
关于太阳中微子问题的关键在于，关系式 (1.22) 和 (1.25) 等价于关系式 (1.17) 和 (1.16)，但在 (1.22) 和 (1.25) 中考虑了亚原子物理。热核反应率 (1.22) 的所有情形均在第 1 章中推导，而 (1.25) 的详细评估则在第 2 章中给出。

== 参考文献

#reflist[
  #refitem(1)[Bahcall, J.N., Huebner, W.F., Lubow, S.H., Parker, P.D., Ulrich, R.K.: Standard solar models and the uncertainties in predicted capture rates of solar neutrinos. Rev. Mod. Phys. 54(767–799), 65 (1982)]
  #refitem(2)[Barnes, C.A., Clayton, D.D., Schramm, D.N. (eds.): Essays in Nuclear Astrophysics. Cambridge University Press, Cambridge-London-New York-New Rochelle-Melbourne-Sydney (1982)]
  #refitem(3)[Bethe, H.A.: Energy generation in stars. In Les Prix Nobel 1967, Almqvist and Wiksells, Stockholm 1967 (for a German translation cp. also Die Naturwissenschaften 55, 405–413 (1968)]
  #refitem(4)[Bethe, H.A.: Energy production in stars. Phys. Rev. 55(103), 434–456 (1939)]
  #refitem(5)[Bethe, H.A., Critchfield, C.L.: The formation of deuterons by proton combination. Phys. Rev. 54, 248–254 (1938)]
  #refitem(6)[Bohr, N.: On the constitution of atoms and molecules. The London, Edinburgh, and Dublin Philosophical Magazine and Journal of Science, vol. XXVI.-Sixth Series, Art. I. pp. 1–25, Art. XXXVII, pp. 476–502, Art. LXXIII., pp. 857–875 (1913)]
  #refitem(7)[Boltzmann, L.: Weitere Studien über das Wärmegleichgewicht unter Gasmolekülen. Sitzungsberichte der Kaiserlichen Akademie der Wissenschaften Wien, Mathematisch-Naturwissenschaftliche Classe, zweite Abtheilung 66, 275–370 (1872)]
  #refitem(8)[Breit, G., Wigner, E.: Capture of slow neurons. Phys. Rev. 49, 519–531 (1936)]
  #refitem(9)[Brillouin, M.L.: Remarques sur la mécanique ondulatoire. J. de: hysique et la Radium 7, 353–368 (1926)]
  #refitem(10)[Candrasekhar, S.: An Introduction to the Study of Stellar Structure. The University of Chicago Press, Chicago (1939), and Dover Publications, Inc., New York (1967)]
  #refitem(11)[Chandrasekhar, S.: The highly collapsed configurations of a stellar mass. Mon. Not. R. Astron. Soc. (Lond.) 91, 456–466 (1931)]
  #refitem(12)[Chandrasekhar, S.: The highly collapsed configurations of a stellar mass (second paper). Mon. Not. R. Astron. Soc. (Lond.) 95, 207–225 (1935)]
  #refitem(13)[Chandrasekhar, S.: On stars, their evolution and their stability. Rev. Mod. Phys. 56, 137–147 (1984)]
  #refitem(14)[Clausius, R.: Über einen auf die Wärme anwendbaren mechanischen Satz. Verhandlungen des naturhistorischen Vereins der preussischen Rheinlande und Westfalens, Bonn, Dritte Folge: 7. Jahrgang 27, 114–119 (1870)]
  #refitem(15)[Davis, R., Jr.: Attempt to detect the antineutrinos from a nuclear reactor by the $""^37 "Cl"(overline(nu), e^-) ""^37 "Ar"$ reaction. Phys. Rev. 97, 766–769 (1955)]
  #refitem(16)[Davis, R., Jr., Harmer, D.S., Hoffman, K.C.: Search for neutrinos from the sun. Phys. Rev. Lett. 20, 1205–1209 (1968)]
  #refitem(17)[de Broglie, M.L.: Les principles de la nouvelle mécanique ondulatoire. Le J. de Physique et le Radium 7, 321–337 (1926)]
  #refitem(18)[Debye, P., Hückel, E.: Zur Theorie der Elekrolyte: I. Gefrierpunktserniedrigung und verwandte Erscheinungen; II. Das Grundgesetz für die elektrische Leitfähigkeit. Physikalische Zeitschrift 24, 185–206, 305–325, 428 (1923)]
  #refitem(19)[Eddington, A.S.: Further notes on the radiative equilibrium of the stars. Mon. Not. R. Astron. Soc. (Lond.) 77, 596–612 (1916b)]
  #refitem(20)[Eddington, A.S.: On the radiative equilibrium of the stars. Mon. Not. R. Astron. Soc. (Lond.) 77, 16–35 (1916a)]
  #refitem(21)[Eddington, A.S.: Reports of the Meetings of the British Association for the Advancement of Science, 45 (1920)]
  #refitem(22)[Eddington, A.S.: The internal Constitution of the Stars. Cambridge University Press, Cambridge (1926) (for a German translation see A.S. Eddington: Der innere Aufbau der Sterne, Verlag von Julius Springer, Berlin 1928)]
  #refitem(23)[Eddington, A.S.: On the radiative equilibrium of the stars. Mon. Not. R. Astron. Soc. (Lond.) 79, 22–23 (1918)]
  #refitem(24)[Emden, R.: Gaskugeln - Anwendungen der mechanischen Wärmetheorie auf kosmologische und meterorologische Probleme. Verlag von B.G. Teubner, Leipzig und Berlin (1907)]
  #refitem(25)[Fowler, W.A., Caughlan, G.R., Zimmerman, B.A.: Thermonuclear reaction rates. I. Annu. Rev. Astron. Astrophys. 5, 525–570 (1967). II. Annu. Rev. Astron. Astrophys. 13, 69–112 (1975)]
  #refitem(26)[Fowler, R.H., Wilson, A.H.: A detailed Study of the “Radioactive decay” of, and the penetration of $alpha$-particles into, a simplified one-dimensional nucleus. Proc. R. Soc., Ser. A 124, 493–501 (1929)]
  #refitem(27)[Fowler, W.A.: Experimental and theoretical nuclear astrophysics: the quest for the origin of the elements. Rev. Mod. Phys. 56, 149–179 (1984a)]
  #refitem(28)[Fowler, W.A.: Experimental and theoretical nuclear astrophysics: the quest for the origin of the elements. Rev. Mod. Phys. 56, 149–179 (1984b)]
  #refitem(29)[Fowler, R.H.: The form near infinity of real, continuous solutions of a certain differential equation of the second order. Q. J. Math. 45, 289–350 (1914a)]
  #refitem(30)[Fowler, R.H.: Some results on the form near infinity of real continuous solutions of a certain type of second order differential equations. Proc. Lond. Math. Soc. 13, 341–371 (1914b)]
  #refitem(31)[Fowler, R.H.: On dense matter. Mon. Not. R. Astron. Soc. (Lond.) 87, 114–122 (1926)]
  #refitem(32)[Fowler, R.H.: The solution of Emden’s and similar differential equations. Mon. Not. R. Astron. Soc. (Lond.) 91, 63–91 (1930)]
  #refitem(33)[Fowler, R.H.: Further studies of Emden’s and similar differential equations. Q. J. Math. (Oxf.) 2, 259–288 (1931)]
  #refitem(34)[Frank-Kameneckij, D.A.: Physikalische Prozesse im Inneren der Sterne, (im russisch). Fizmatgiz, Moskau (1959)]
  #refitem(35)[Gamow, G.: Thirty Years that Shook Physics. Doubleday and Co., Inc., New York (1966), and Dover Publications, Inc., New York (1985)]
  #refitem(36)[Gamow, G.: Zur Quantentheorie des Atomkerns. Z. Phys. 51, 204–212 (1928)]
  #refitem(37)[Gurney, R.W., Condon, E.U.: Wave mechanics and radioactive disintegration. Nature (London) 122, 439 (1928)]
  #refitem(38)[Gurney, R.W., Condon, E.U.: Quantum mechanics and radioactive disintegration. Phys. Rev. 33, 127–140 (1929)]
  #refitem(39)[Harris, M.J., Fowler, W.A., Caughlan, G.R., Zimmerman, B.A.: Thermonuclear reaction rates III. Ann. Rev. Astron. Astrophys. 21, 165–176 (1983)]
  #refitem(40)[Haubold, H.J., John, R.W.: Der gegenwärtige Stand der Theorie und der analytischen Auswertung von nichtresonanten thermonuklearen Reaktionsraten. Astron. Nachr. 303, 161–187 (1982)]
  #refitem(41)[Hayashi, C., Hōshi, R., Sugimoto, D.: Evolution of the stars: supplement of the progress of theoretical physics 22, 1–183 (1962)]
  #refitem(42)[Helmholtz, G.: Ueber die Erhaltung der Kraft. Eine physikalische Abhandlung. Erschien zu Berlin bei G. Reimer 1847. Wiederabgedruckt im H. HELMHOLTZ: Wissenschaftliche Abhandlungen. Erster Band. Johann Ambrosius Berth, Leipzig 1882. Nr. II, S. 12–75.]
  #refitem(43)[Henyey, L.G., Le Levier, R., Lenée, R.D.: Evolution of main-sequence stars. Astrophys. J. 129, 2–19 (1959)]
  #refitem(44)[Hertzsprung, E.: Zur Strahlung der Sonne. Zeitschrift für Wissensechaftliche Photographie, Photophysik und Photochemie III, 429–442 (1905)]
  #refitem(45)[Hertzsprung, E.: Über die Verwendung photographischer effektiver Wellenlängen zur Bestimmung von Farbenäquivalenten. Publikationen des Astrophysikalischen Observatoriums zu Potsdam 22(63), 1–36 (1911)]
  #refitem(46)[Hoyle, F., Schwarzschild, M.: On the evolution of Type II stars. Astrophys. J. 2, 1–40 (1955)]
  #refitem(47)[Iben, I., Jr.: The life and times of an intermediate mass star - in isolation/in a close binary. Q. J. R. Astron. Soc. 26, 1–39 (1985)]
  #refitem(48)[Kippenhahn, R.: Vom Lebenslauf der Sterne. Nova Acta Leopoldina. Im Auftrage des Präsidiums herausgegeben von J. H. SCHARF. Neue Folge. Nummer 260, Band 57, 1–32 (1984)]
  #refitem(49)[Kramers, H.A.: Wellenmechanik und halbzahlige Quantisierung. Z. Phys. 39, 828–840 (1926)]
  #refitem(50)[Lane, J.H.: On the theoretical temperature of the sun, under the hypothesis of a gaseous mass maintaining its volume by its internal heat, and depending on the laws of gases as known to terrestrial experiments. Am. J. Sci. Arts. Second Series, L. (Whole Number, C.). Number CXLVIII. Art. IX. pp. 57–74 (1870)]
  #refitem(51)[Lang, K.R.: Astrophysical formulae - a compendium for the physicists and astrophysicist. Second Corrected and Enlarged Edition. Springer, Berlin-Heidelberg-New York (1980)]
  #refitem(52)[Lord Kelvin (Thomson, W.).: Physical considerations regarding the possible Age of the Sun’s Heat. Reports of the Meeting of the British Association for the Advancement of Science, Notices and Abstracts of Miscellaneous Communications to the Sections, pp. 27–28 (1861)]
  #refitem(53)[Maxwell, J.C.: Illustrations of the dynamical theory of gases - Part. I. On the motions and collisions of perfectly elastic spheres. The London, Edinburgh, and Dublin Philosophical Magazine and Journal of Science, vol. XIX. Fourth Series. 1860, Art. V, pp. 19–32]
  #refitem(54)[Mayer’s, R.J., work see Mittasch, A.: Kraft. Leben. Geist - Eine Lese aus Robert Mayers Schriften. Herausgegeben im Namen der Kaiserlichen Leopoldinisch-Carolinisch Deutschen Akademie der Naturforscher von E. Abderhalden. Halle (Saale) S. 1–51 (1942)]
  #refitem(55)[Menzel, D.H., Bhatnagar, P.L., Sen, H.K.: Stellar Interiors. The International Astrophysics Series Volume Six. Chapman and Hall Ltd., London (1963)]
  #refitem(56)[Milne, E.A.: The analysis of stellar structure. Mon. Not. R. Astron. Soc. (Lond.) 91, 4–55 (1930)]
  #refitem(57)[Öpik, E.J.: Stellar models with variable composition: II. Sequences of models with energy generation proportional to the fifteenth power of temperature. In: Proceedings of the Royal Irish Academy, Dublin, Section A. - Mathematical, Astronomical, and Physical Science, vol. 54, pp. 49–77 (1951)]
  #refitem(58)[Pais, A.: Inward bound of matter and forces in the physical world. Oxford, and Oxford University Press, New York, Clarendon Press (1986)]
  #refitem(59)[Perrin, J.: Revue du mais 21, 113 (1920)]
  #refitem(60)[Pontecorvo, B.: Inverse $beta$ decay. National Research Council Canada. Report PD-205 of the Chalk River Laboratory, pp. 1–7 (1946). Reprinted in Proceedings of the Solar Neutrino Conference, Reines, F., Trimble, V. (eds.), University of California, Irvine (1972), Appendices]
  #refitem(61)[Ritter, A.: Untersuchungen Über die Höhe der Atmosphäre und die Constitution der gasförmigen Weltkörper. Wiedemanns Annalen der Physik und Chemie. Neue Folge 7, 304–317 (1879)]
  #refitem(62)[Ritter, A.: Untersuchungen über die Höhe der Atmosphäre und die Constitution der gsförmigen Weltkörper. Wiedemanns Annalen der Physic und Chemie. Neue Folge 11, 332–344 (1880)]
  #refitem(63)[Ritter, A.: Untersuchungen über die Höhe der Atmosphäre und die Constitution gasförmiger Weltkörper. Wiedemanns Annalen der Physik und Chemie. Neue Folge 5, 543–558 (1878)]
  #refitem(64)[Ritter, A.: Untersuchungen über die Höhe der Atmosphäre und die Constitution gasförmiger Weltkörper. Wiedemanns Annalen der Physik und Chemie. Neue Folge 8, 157–183 (1880a)]
  #refitem(65)[Russell, H.N.: Relation between the spectra and other characteristics of stars. Proc. Am. Philos. Soc. 51, 569–579 (1912)]
  #refitem(66)[Russell, H.N.: Relations between the spectra and other characteristics of the stars. Popul. Astron. XXI I(275–294), 331–351 (1914)]
  #refitem(67)[Russell, H.N.: Astronomy - A Revision of Young’s Manual of Astronomy, pp. 902–932. Part II. Astrophysics and Stellar Astronomy. Ginn and Company, Boston (1927)]
  #refitem(68)[Salpeter, E.E.: Nuclear reactions in the stars I. Proton-Proton-Chain. Phys. Rev. 88, 547–553 (1952a)]
  #refitem(69)[Salpeter, E.E.: Nuclear reactions in stars without hydrogen. Astrophys. J. 115, 326–328 (1952b)]
  #refitem(70)[Sampson, R.A.: On the rotation and mechanical state of the sun. Mem. R. Astron. Soc. 51, 123–183 (1894)]
  #refitem(71)[Schönberg, M., Chandrasekhar, S.: On the Evolution of mainsequence stars. Astrophys. J. 96, 161–172 (1942)]
  #refitem(72)[Schuster, A.: Radiation through a foggy atmosphere. Astrophys. J. 21, 1–22 (1905)]
  #refitem(73)[Schwarzschild, M.: Structure and evolution of the Stars. Princeton University Press, Princeton (1958), and Dover Publications, Inc., New York (1965)]
  #refitem(74)[Schwarzschild, K.: Über das Gleichgewicht der Sonnenatmosphäre. Nachrichten von der Königlichen Gesellschaft der Wissenschaften zu Götingen. Mathematisch-Physikalische Klasse 41–53 (1906)]
  #refitem(75)[Strömgren, B.: Die Theorie des Sterninnern und die Entwicklung der Sterne. Ergebnisse der Exakten Naturwissenschaften 16, 465–534 (1937)]
  #refitem(76)[Stuewer, R., (ed.): Nuclear Physics in Retrospect - Proceedings of a Symposium on the 1930s. University of Minnesota Press, Minneapolis (1979)]
  #refitem(77)[Vogt, H.: Die Beziehung zwischen den Massen und den absoluten Leuchtkräften der Sterne. Asronomische Nachrichten 226, 304–310 (1926)]
  #refitem(78)[Weizsäcker, C.F.: Über Elementumwandlungen im Inneren der Sterne. I. Physikalische Zeitschrift 38, 176–191 (1937). II. 39, 633–646 (1938)]
  #refitem(79)[Wentzel, G.: Eine Verallgemeinerung der Quantenbedingungen für die Zwecke der Wellenmechanik. Z. Phys. 38, 518–529 (1926)]
  #refitem(80)[Zur Frage der Aufbaumöglichkeit der Elemente im Sternen: D’e. Atkinson, R., Houtermans, F.G. Z. Phys. 54, 656–665 (1929)]
]
