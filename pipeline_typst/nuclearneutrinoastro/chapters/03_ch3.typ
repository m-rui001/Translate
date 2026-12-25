#import "../template.typ": *
#import "../tables.typ": *
#import "../cetz_figs.typ": *

= 第 3 章 太阳中微子问题

== 3.1 引言：太阳中微子问题

“……有人说太阳中微子问题依然存在，也有人说这个问题从未存在过。我的目的是向你们呈现这种模糊的局面，让你们能够自行判断。”（Fowler 1977）。本章的目的并不是在解决所谓太阳中微子问题的众多尝试中再提出一种新方案（最新方案列表参见 Haxton 1984）。

R. Davis Jr. 及其同事的贡献在于，他们发展了一种放射化学方法，通过反应 $nu_e + ""^37 "Cl" arrow.r ""^37 "Ar" + e^(-)$ 探测太阳中微子，并将这项工作持续了约 30 年（Bahcall and Davis 1982）。这种探测方法主要对来自 $""^8 B arrow.r ""^8 "Be"^ast + e^+ + nu_e$ 衰变的高能中微子敏感；其中 $""^8 B$ 由质子-质子链产生，该链的总净反应为：$4p + e^(-) arrow.r alpha + e^+ + 2 nu_e + 26.73 "MeV"$。质子-质子链各分支的比例对太阳温度非常敏感，因此需要对太阳的演化和内部结构建立详细模型（Haubold and Gerth 1983）。观测结果取 1970 至 1983 年各次观测的平均值，得到反应率 $sum_i (phi_i sigma_i)_"obs" = (2.1 plus.minus 0.3) "SNU"$（$1 "SNU" = 10^(-36)$ 次捕获每秒每个 $""^37 "Cl"$ 原子）（Davis et al. 1984）。标准太阳模型预测的反应率为 $sum_i (phi_i sigma_i)_"theor" = (7.6 plus.minus 3.3) "SNU" (3 sigma)$（Bahcall et al. 1982）。标准理论与观测结果之间相差四倍，这便构成了太阳中微子问题；正如上文所引 Fowler 所质疑的，这个问题是否真的存在，仍有争议。在 15 年多的时间里，人们提出了大量或多或少具有根本性的解决方案，分别修改中微子物理、核物理或太阳模型的构建。本章旨在建立一个简单的解析模型，研究太阳现阶段演化中的内部结构和中微子发射。

在 3.2 节中，我们将考察质子-质子链中的核反应及其分支，并在假设各反应之间接近统计平衡的条件下，推导质子-质子链的总核能产生率。在 3.3 节中，

我们将构建太阳中心核燃烧区的解析模型，并考虑质量守恒、流体静力平衡和能量守恒等假设。计算假定太阳模型具有非线性密度分布，并采用理想气体状态方程。至于太阳模型的构建方法，在某种意义上，我们回到了 Chandrasekhar（1939）以及 Hayashi et al.（1962）所采用的方法。在 3.4 节中，我们将考虑非共振热核反应率的闭式表示（Haubold and Mathai 1984），推导太阳核能产生和太阳中微子发射的基本积分。这个积分是对太阳中微子通量进行粗略估算 $N_nu approx 2 L_"sun"/E$ 的解析对应形式，其中 $L_"sun"$ 是太阳光度，$E$ 是上述总净反应释放的能量，不包括两个中微子的能量（$N_nu approx 2 times 10^38 s^(-1)$）。在 3.5 节中，我们将借助广义超几何函数积分理论的现代成果，对核能产生和太阳中微子发射的积分进行解析求值，得到闭式表达（参见 Mathai and Saxena 1973, 1978）。综合 3.3、3.4 和 3.5 节所述的解析求值结果后，我们将在 3.10 节给出太阳中微子发射率的解析结果。

== 3.2 质子-质子链

质子-质子链的能量产生率和中微子产生率并不像 CNO 循环那样容易计算，这是因为该链有三种可能的终止方式（分别参见表 3.1 的第 (i) 和第 (ii) 列）。由于中微子能量损失不同，局部释放的热量 $Q_"ppIII"$ 从 19.1 MeV 到 $Q_"ppI"$ 的 26.2 MeV 不等。表 3.1 第 (i) 列所示的各个放能反应能量包括正电子湮灭能，但不包括中微子能量。能量产生率并不简单地正比于质子-质子链中第一个反应（1）——$""^1 H(p, e^+ nu_e) ""^2 H$ 反应——的速率，它还取决于密度、温度以及参与各反应的各种原子核的丰度。太阳深部内部的温度足够高，因此每种终止方式中的所有反应都能在远短于太阳年龄的时间尺度内发生。唯一的例外是质子-质子反应本身（参见表 3.1）。因此可以假设，各种终止方式的中间产物之间将建立近似统计平衡，在这种平衡下，每种原子核的生成速率与消耗速率大致相等。在这些条件下，计算表 3.1 所示完整链的能量产生和中微子产生会大大简化（Fowler 1977；Kavanagh 1982；Bahcall et al. 1982）。质子-质子链中各种反应的分支情况分别见表 3.1 第 (ii) 和第 (iii) 列。对于以反应（3）终止的主要分支（PPI），单位质量的能量产生率为，

#tab31()

#eqn("3.1")[$ S_("PPI") = (1)/(rho) Q_("PPI") (1)/(2) n_3 n_3 < sigma v >_(33), $]

其中，$n_3$ 是 $""^3 "He"$ 核的数密度，$< sigma v >_(33)$ 是反应截面 $sigma$ 与相互作用粒子相对速度 $v$ 的热平均乘积。PPI 模式伴随反应 (1) 和 (0) 产生中微子，分别为 $""^1 "H"(p, e^+ nu_e) ""^2 "H"$ 和 $""^1 "H"(e^- p, nu_e) ""^2 "H"$。在近统计平衡假设下，PPII 模式中 $""^4 "He"$ 核的净生成率等于 PPII 模式中任一反应的反应率（PPIII 模式也同样如此）。选取 PPII 和 PPIII 模式中的首个反应，可得单位质量能量产生率

#eqn("3.2")[$ epsilon_("PPII") = (1)/(rho) Q_("PPII") n_7 p_(7 e^-), $]

以及

#eqn("3.3")[$ epsilon_("PPIII") = (1)/(rho) Q_("PPIII") n_7 n_1 < sigma v >_(71), $]

其中，$n_7$ 和 $n_1$ 分别是 $""^7 "Be"$ 和 $""^1 "H"$ 的数密度，$p_(7 e^-)$ 是每个核发生电子俘获的单位时间概率，$< sigma v >_(71)$ 是反应 (7) 的截面 $sigma$ 与相互作用粒子相对速度 $v$ 的热平均乘积。PPII 和 PPIII 模式中产生中微子的反应分别是反应 (5) 和 (8)。

对于 PPI，近统计平衡条件意味着

#eqn("3.4")[$ (1)/(2) n_1 n_1 < sigma v >_(11) - 2 (1)/(2) n_3 n_3 < sigma v >_(33) - n_3 n_4 < sigma v >_(34) = 0, $]

其中 $n_4$ 是 $""^4 "He"$ 核的数密度；因两个相同粒子之间的反应总是涉及两个这样的粒子，故引入因子 $(1)/(2)$。式（3.57）中的因子 $2$ 考虑了每次反应 (3) 会消耗两个 $""^3 "He"$ 核。如果反应 $""^3 "He"(alpha, gamma) ""^7 "Be"$ 可以忽略，则可写为
$(1)/(2) n_3 n_3 < sigma v >_(33) = (1)/(2) (1)/(2) n_1 n_1 < sigma v >_(11)$；当只有 PPI 模式发生时，这一关系是正确的。类似地，对于 $""^7 "Be"$ 形成之后的反应，有

#eqn("3.5")[$ n_3 n_4 < sigma v >_(34) - n_7 p_(7 e^-) - n_7 n_1 < sigma v >_(71) = 0. $]

由 PPI、PPII 和 PPIII 三种模式产生的单位质量总能量产生率为

#eqn("3.6")[$ epsilon_(P P) = epsilon_("PPI") + epsilon_("PPII") + epsilon_("PPIII"), $]

结合式（3.1）、（3.2）、（3.3）和（3.5），可将其写成

#eqn("3.7")[$ epsilon_(P P) &= (1)/(rho) [Q_("PPI") (1)/(2) n_3 n_3 < sigma v >_(33) \ &+ Q_("PPII") n_3 n_4 < sigma v >_(34) \ &+ (Q_("PPIII") - Q_("PPII")) n_7 n_1 < sigma v >_(71)]. $]

式（3.7）给出了质子-质子链的总核能产生率，并以表 3.1 所示反应 (3)、(4) 和 (7) 的热核反应率表示。考虑式（3.57），也可以将式（3.7）中的 $epsilon_(P P)$ 用反应 (1)、$""^1 "H"(p, e^+ nu_e) ""^2 "H"$ 表示；该反应决定了质子-质子链的整体热核能量产生。还可以用反应 (4)、$""^3 "He"(alpha, gamma) ""^7 "Be"$ 表示，该反应是质子-质子链中 PPI 与 PPII/PPIII 模式之间的分支反应；也可以用反应 (7)、$""^7 "Be"(p, gamma) ""^8 "B"$ 表示，它是 PPIII 模式的首个反应，而该模式包含产生高能中微子的衰变 $""^8 "B" arrow.r ""^8 "Be"^ast + e^+ + nu_e$。正如我们所知，$""^8 "B"$ 衰变产生的中微子主导了戴维斯及其同事开展的太阳中微子实验中的俘获率（Fowler 1977；Bahcall 等，1982；Bahcall 和 Davis 1982）。

关于质子-质子链中的中微子产生反应，需要注意的是，表 3.1 中的 β 衰变反应 (1) 和 (8) 会产生具有允许费米分布的中微子，其最大能量 $E_(nu_"max")$ 如表 3.1 第 (vii) 列所示。然而，$""^8 "B"$ 中微子通量偏离允许费米分布，因为该衰变所布居的末态 $""^8 "Be"$ 是一个宽共振态；计算 $E_(nu_"max")$ 时取的是该共振的中心位置（Fowler 1977；Bahcall 等，1982）。电子俘获反应 (0) 和 (5) 产生线状中微子源，其最大能量 $E_(nu_"max")$ 也列于表 3.1 第 (vii) 列。$""^7 "Be"$ 的电子俘获部分通向 $""^7 "Li"$ 基态（90%），部分通向 $""^7 "Li"$ 激发态（10%）（Fowler 1977；Bahcall 等，1982）。

太阳核能产生和太阳中微子产生理论中最严峻的问题之一，是二者都取决于相关核反应的截面。有趣的是，质子-质子链的首个反应 $""^1 "H"(p, e^+ nu_e) ""^2 "H"$，由于截面极小，从未在核实验室中被直接观测到。只有当两个质子经由核碰撞靠近时，这一反应才可能发生。在质子相遇的极短时间内，其中一个或两个必须有机会发生 β 衰变，变成中子、正电子和电子中微子。随后，中子可以被另一个质子俘获而形成氘核，但这是极为罕见的事件。也许这一反应永远无法在实验室中观测到。不过，当前的 β 衰变理论已经能够以很高的精度估算其截面，从而估算截面因子。表 3.1 所示的反应 (0) 实际上也同样如此（参见 Bahcall 等，1982）。对于表 3.1 所示的所有其他核反应，核截面都可以在核实验室中测量；不过，至少要测量到远高于太阳中心温度所对应的能量范围（$T_c approx 15.5 times 10^6 "K"$，$k T_c approx 1.34 "keV"$；参见表 3.1）。人们普遍认为，将实验测得的截面从最高能量 $E_(1a b_"max")$（如表 3.1 第 (vi) 列所示）外推到太阳能区所需的理论外推是可靠的（Fowler 1977；Kavanagh 1982；Bahcall 等，1982；Haxton
1984）。如果去除由于库仑势垒导致的核截面强烈的能量依赖性，并将实验数据以天体物理核截面因子 $S(E)$ 的形式展示（其中 $E$ 是质心系能量），则可以得到如表 3.1 第 (iv) 列所示的零能量外推 $S$ 因子（Bahcall 等，1982）。

== 3.3 太阳中心区域的一个解析模型

太阳内部结构的方程——质量守恒、流体静力平衡、能量守恒和能量传输——构成了一个非线性微分方程组，其中包括三个专门刻画太阳内部行为的关系式以及特定的边界条件。该边值问题的完整解只能通过数值积分技术获得。然而，本节的目的是通过将流体静力平衡条件与太阳物质内部能量传输的考虑分离，来构建一个解析太阳模型（参见 Haubold 和 Mathai 1984；Haubold 和 Mathai 1986）。正如从详细的标准太阳模型计算中所熟知的，太阳的温度向中心递增，但直到约 $r = 0.2 R_"⊙"$（$M = 0.35 M_"⊙", L = 0.95 L_"⊙"$；参见表 3.2；Bahcall 等，1982）才达到热核能量产生所需的数值。因此，在从 $r = R_"⊙"$ 到 $r = 0.2 R_"⊙"$ 的整个区域内，我们可以采用光度 $L$ 为常数的假设。为了处理太阳深层内部核反应产生的能量，我们考虑决定太阳中心状态变化的流体静力平衡和能量守恒。我们将恒星模型的密度分布 $rho(r)$ 视为距离参数 $r$ 的一个任意但指定的函数：

#eqn("3.8")[$ rho(r) = rho_0 [1 - (r / R_"⊙")^delta], delta > 0 $]

通过选择自由参数 $delta$，该函数能够重现太阳中心区域的密度分布；$rho(r = 0) = rho_c$ 表示中心恒星物质密度，$rho(R_"⊙") = 0$。出于太阳模型对称性的考虑，我们取 $delta = 2$。

根据质量守恒方程：

#eqn("3.9")[$ upright(d) / (upright(d) r) M(r) = 4 pi r^2 rho(r), $]

结合式（3.8）我们得到质量分布：

#eqn("3.10")[$ M(r) = 4 pi rho_c integral_0^r upright(d) t t^2 [1 - (t / R_"⊙")^delta] = (4 pi) / 3 rho_c r^3 [1 - 3 / (delta + 3) (r / R_"⊙")^delta]. $]

注意，从式（3.10）可以得到中心密度，即 $rho(r = 0) = rho_c = 3 / (4 pi) (delta + 3) / delta M_"⊙" / R_"⊙"^3$。令 $delta = 2$，我们得到式（7.3）对应的太阳情况：

#eqn("3.11")[$ M(r) = 5 / 2 M_"⊙" (r / R_"⊙")^3 [1 - 3 / 5 (r / R_"⊙")^2], rho_(c "⊙") = 15 / (8 pi) M_"⊙" / R_"⊙"^3, $]

该解析太阳模型相应的中心密度 $rho_(c "⊙")$ 给出在表 3.2 中。

单位体积总压力与单位体积重力之间的流体静力平衡方程为：

#eqn("3.12")[$ upright(d) / (upright(d) r) P(r) = - (G M(r) rho(r)) / r^2, $]

结合式（3.8）和（3.10），其解如下：

#tab32()

表 3.2 太阳模型的基本参数（改编自 Bahcall 等 (1982)）

#eqn("3.13")[$ P(r) &= P(0) - integral_0^r upright(d) t (G M(t) rho(t)) / t^2 \ &= (4 pi G) / 3 rho_c^2 R_"⊙"^2 {xi - 1 / 2 (r / R_"⊙")^2 + (delta + 6) / ((delta + 2)(delta + 3)) (r / R_"⊙")^(delta + 2) \ &- 3 / (2(delta + 1)(delta + 3)) (r / R_"⊙")^(2 delta + 2)}, $]

其中我们考虑了边界条件：$P(r = R_"⊙") = 0$；$P(r = 0) = P_c = (3 G) / (4 pi) xi (delta + 3)^2 / delta^2 M_"⊙"^2 / R_"⊙"^4$；$G$ 是引力常数，且

#eqn("3.14")[$ xi = 1 / 2 - (delta + 6) / ((delta + 2)(delta + 3)) + 3 / (2(delta + 1)(delta + 3)). $]

对于我们的解析太阳模型，取 $delta = 2$，由式（3.13）可得：

#eqn("3.15")[$ P(r) &= 5 P_c {1 / 5 - 1 / 2 (r / R_"⊙")^2 + 2 / 5 (r / R_"⊙")^4 - 1 / 10 (r / R_"⊙")^6}, \ P_(c "⊙") &= 15 / (16 pi) G M_"⊙"^2 / R_"⊙"^4, $]

相应的中心压力值给出在表 3.2 中。

因此，式（3.9）、（3.12）以及上述边界条件确定了对应于给定密度分布（3.8）的压力分布（3.13），从而实现流体静力平衡。在太阳内部的温度范围内，由于我们仅限于研究太阳质量的恒星，我们可以做出太阳物质内部辐射压可忽略不计的限制（Chandrasekhar 1939）。根据气体动力论所建议的最简单形式的理想气体定律，压力为：

#eqn("3.16")[$ P(r) = (k N_A) / mu rho(r) T(r). $]

在式（3.16）中，$mu$ 是平均分子量，$N_A$ 是阿伏伽德罗常数，$k$ 是玻尔兹曼常数。通过式（3.16），对应于流体静力平衡的温度分布 $T(r)$ 由式（3.8）和（3.13）确定：
#eqn("3.17")[$ T(r) &= (mu)/(k N_A) (P(r))/(rho(r)) \
&= (4 pi G)/(3 k N_A) mu rho_c R_"⊙"^2 [1 - (r/R_"⊙")^delta]^(-1) \
&quad times {xi - 1/2 (r/R_"⊙")^2 + (delta+6)/((delta+2)(delta+3)) (r/R_"⊙")^(delta+2) - 3/(2(delta+1)(delta+3)) (r/R_"⊙")^(2 delta+2)} $]


中心温度由下式给出：
$ T(r=0) = T_c = G/(k N_A) xi (delta+3)/delta mu M_"⊙"/R_"⊙", $
其中 $xi$ 由式（3.14）给出。
在我们解析太阳模型的 $delta=2$ 情况下，对于式（3.17）我们有：

#eqn("3.18")[$ T(r) = 5 T_c [1 - (r/R_"⊙")^2]^(-1) {1/5 - 1/2 (r/R_"⊙")^2 + 2/5 (r/R_"⊙")^4 - 1/10 (r/R_"⊙")^6}, \ T_(c "⊙") = 1/2 G/(k N_A) mu M_"⊙"/R_"⊙", $]

相应的中心温度 $T_(c "⊙")$ 列于表 3.2 中。

== 3.4 太阳热核能量产生：能量守恒与太阳光度

3.7 节中构建的解析太阳模型指定了给定密度分布下的质量和压力分布，并要求温度分布满足流体静力平衡。这种温度分布通常不会导致热平衡。然而，撇开能量传输问题不谈，只有当能量守恒方程得到满足时，太阳模型才会处于完全的热平衡状态：

#eqn("3.19")[$ upright(d)/upright(d)r L(r) = 4 pi r^2 rho(r) epsilon(r). $]

式（3.19）表明，从太阳球壳内部到外部的能量流率的净增量等于该球壳内的能量产生率。在式（3.19）中，$L(r)$ 代表通过半径为 $r$ 的球面的能量通量，$epsilon(r)$ 是单位质量的热核能量产生率，并包括了通过太阳中微子损失的极小能量。在太阳物质中发生辐射转移的情况下，每秒通过半径为 $r$ 的球面的能量净流出量 $L(r)$ 由不透明度和温度梯度的局部值决定。然而，在我们假设的密度分布（3.8）下，能量传输方程只能在太阳的一个点上得到满足。这一严重的假设之所以合理，是因为本章的目的是研究产生中微子的太阳中心核燃烧区域的物理条件。注意，光度

#eqn("3.20")[$ L(R_"⊙") = integral_0^R_"⊙" upright(d)r 4 pi r^2 rho(r) epsilon(r), $]

对能量产生率并非完全不敏感，但基本上是由恒星的质量决定的（Chandrasekhar 1939）。只要处于核能量产生发生的中心区域之外，量 $L(r)$ 就保持不变，并等于其在太阳表面的值 $L(R_"⊙")$。如果我们只关注一个特定的反应 $1+2 arrow.r 3+4$，那么我们就有了追溯到该特定核反应的“内部光度”：

#eqn("3.21")[$ L_(12)(R_"⊙") = integral_0^R_"⊙" upright(d)r 4 pi r^2 rho(r) epsilon_(12)(r). $]

单位质量的能量产生率 $epsilon_(12)(r)$ 是我们太阳模型的三个物质方程之一，此外还有状态方程（3.16）（在我们的太阳模型中，根据假设未指定不透明度）。令 $E_(12)$ 表示以标准符号 $1+2 arrow.r 3+4$ 编写的质子-质子链单次反应中释放的能量，其中 $1$ 和 $2$ 表示入射粒子，$3$ 和 $4$ 表示出射粒子。

在或多或少成熟的太阳内部结构解析理论中，通常采用以下形式的热核能量产生率定义：

#eqn("3.22")[$ epsilon(r) = epsilon_0(rho_0, T_0) (rho(r)/rho_0)^alpha (T(r)/T_0)^beta, alpha, beta "实数". $]

在式（8.4）中，热核能量产生率用密度和温度的幂次表示，其中下标 $0$ 指定中心条件，$alpha$ 和 $beta$ 是常数，而 $epsilon_0$ 包含化学成分（Chandrasekhar 1939; Hayashi, Hoshi, and Sugimoto 1962; Haubold and Mathai 1984, 1986）。通常，式（3.22）对 $epsilon(r)$ 的表示并不描述特定反应的能量产生率，而是描述诸如质子-质子链等一系列核反应的总核能产生率。

在下文中，我们不参考式（3.22）的表示，而是考虑核能产生率的定义：

#eqn("3.23")[$ epsilon_(12)(r) = 1/(rho(r)) E_(12) r_(12)(rho(r), T(r)), $]

其中包含热核反应率 $r_(12)(rho(r), T(r))$，其理论可以在物理原理的基础上阐述（参见例如 Parker et al. 1964; Haubold and Mathai 1984; Haubold and John 1981）。

== 3.5 热核反应率

质子-质子链中涉及的所有反应都是非共振的。在 3.2 节描述的通过质子-质子链计算能量产生和中微子发射时，我们将采用以下非共振核截面的定义（Salpeter 1952; Parker et al. 1964; Haubold and Mathai 1984）：

#eqn("3.24")[$ sigma(E) = (S(E))/E exp(-2 pi eta(E)), $]

其中 $eta(E)$ 是索末菲参数，由下式给出：

#eqn("3.25")[$ eta(E) = (mu^ast/2)^(1/2) (Z_1 Z_2 e^2)/(h E^(1/2)), $]

其中 $Z_1$ 和 $Z_2$ 是相互作用粒子的电荷，$E$ 是质心系能量，$e$ 是电荷量子，$h$ 是普朗克作用量子，$mu^ast = m_1 m_2 / (m_1 + m_2) = A_1 A_2 / (A_1 + A_2) N_A$ 是约化质量，$A_1$ 和 $A_2$ 是粒子的原子质量数。正如 3.2 节中所提到的，质子-质子链中发生的核反应截面通常无法在太阳条件所关注的能量下进行测量（参见表 3.1 第 (vi) 列）。因此，对于式（3.24）中的截面因子 $S(E)$，必须使用高能测量值的推断来获得零能截距 $S(0)$，以及低能下的一阶和二阶导数的平均值 $S'(0)$ 和 $S''(0)$。因此，鉴于 $S(E)$ 对粒子相对动能的依赖性较弱，使用麦克劳林级数展开 $S(E)$（Bahcall 1966; Critchfield 1972; Haubold and Mathai 1984）：

#eqn("3.26")[$ S(E) = S(0) + S'(0) E + S''(0) E^2. $]

表 1 第 (iv) 列显示了在零能处评估的所有质子-质子链相关截面因子 $S(0)$（采用自 Bahcall et al. 1982）。

式（3.23）中非共振核反应 $r_(12)$ 的麦克斯韦-玻尔兹曼平均热核反应率现在可以写为（HAUBOLD and MATHAI 1984）：

#eqn("3.27")[$ r_(12) = (1 - 1/2 delta_(12)) n_1 n_2 (8/(pi mu^ast))^(1/2) 1/((k T)^(3/2)) sum_(nu=0)^2 (S^(nu)(0))/(nu!) \ quad times integral_0^infinity upright(d)E E^nu exp(-(E/(k T) + 2 pi eta(E))), $]

其中 $delta_(12)$ 是克罗内克符号，$n_1$ 和 $n_2$ 是粒子数密度。数密度更具体地写为
#eqn("3.28")[$ n_i(r) = N_A (X_i)/(A_i) rho(r), $]

其中，$X_i$ 是 $i$ 类原子核按质量计的丰度。结合式（3.27）中热核反应率的显式形式，引入便于计算的量 $< sigma v >_(12)$，其定义关系为

#eqn("3.29")[$ r_(12) = (1 - 1/2 delta_(12)) n_1 n_2 < sigma v >_(12), $]

其中，$< sigma v >_(12)$ 是反应截面 $sigma$ 与相互作用粒子的相对速度 $v$ 乘积的热平均值。核 $1$ 与核 $2$ 相互作用时的平均寿命，记为 $tau_(2(1))$，如下所示：

#eqn("3.30")[$ lambda_(2(1)) = 1/(tau_(2(1))) = n_2 < sigma v >_(12) = rho N_A (X_2)/(A_2) < sigma v >_(12), $]

其中，$lambda_(2(1))$ 是核 $1$ 与核 $2$ 相互作用时核 $1$ 的衰变率。标准太阳模型中心物理条件下，质子-质子链反应的平均寿命 $tau_(2(1))$（定义见式（3.30））列于表 3.1 第（v）栏（参见 Kavanagh 1982）。

定义了用于描述太阳深处核反应动力学的基本运算式（3.23）、（3.29）和（3.30）后，将式（3.28）代入式（3.27），并令 $y = E/(k T)$，即可得到热核反应率的最终表示式：

#eqn("3.31")[$ r_(12)(r) &= (1 - 1/2 delta_(12)) N_A^(5/2) (X_1 X_2 (A_1 + A_2)^(1/2))/((A_1 A_2)^(3/2)) (8^(1/2))/pi rho^2(r) \ & quad times sum_(nu=0)^2 (k T(r))^(nu - 1/2) (S^nu(0))/(nu!) N_(i_nu)(z(r)), $]

其中

#eqn("3.32")[$ N_(i_nu)(z(r)) &= integral_0^infinity upright(d)y y^nu exp(-y - z(r)y^(-1/2)) = 1/(pi^(1/2)) G^(3,0)_(0,3) (z^2(r)/4 |_(1+nu, 1/2, 0)), \ z(r) &= 2pi (mu^ast/(2k T(r)))^(1/2) (Z_1 Z_2 e^2)/h. $]

#eqn("3.33")[$ N_(i_nu)(z(r)) &= integral_0^infinity upright(d)y y^nu exp(-y - z(r)y^(-1/2)) = 1/(pi^(1/2)) G^(3,0)_(0,3) (z^2(r)/4 |_(1+nu, 1/2, 0)), \ z(r) &= 2pi (mu^ast/(2k T(r)))^(1/2) (Z_1 Z_2 e^2)/h. $]

式（3.32）借助梅耶尔 G 函数给出了非共振热核反应率积分的基本闭式表示（参见 Mathai and Saxena 1973；Haubold and Mathai 1984）。这种闭式表示适于进行解析运算；由式（3.32）可方便地得到特征参数 $z(r)$ 较小或较大时的近似表达式。该参数出现在 G 函数的自变量中，表示库仑势垒能与热能之比（Haubold and John 1981；Haubold and Mathai 1984）。

当 $z(r)$ 较大时，式（3.32）中的 G 函数具有如下渐近表示（参见 Mathai and Saxena 1973）：

#eqn("3.34")[$ G^(3,0)_(0,3) (z^2(r)/4 |_(1+nu, 1/2, 0)) arrow.r 2 (pi/3)^(1/2) (z(r)/2)^((2nu+1)/3) exp(-3(z(r)/2)^(2/3)). $]

这一关系再现了 Salpeter（1952，$nu = 0$）和 Bahcall（1966，$nu = 0, 1, 2$）的著名论文中的结果。将式（3.34）代入式（3.31）中的 $N_(i_nu)(z(r))$，得到

#eqn("3.35")[$ r_(12)(r) &= (1 - 1/2 delta_(12)) N_A^(5/2) (X_1 X_2 (A_1 + A_2)^(1/2))/((A_1 A_2)^(3/2)) (2^(5/2))/(3^(1/2) pi) rho^2(r) \ &= exp(-3(z(r)/2)^(2/3)) sum_(nu=0)^2 (k T(r))^(nu - 1/2) (S^((nu))(0))/(nu!) (z(r)/2)^((2nu+1)/2). $]

再次可以看出，若式（3.26）中的 $S(E)$ 几乎为常数，则式（3.35）的大部分贡献来自 $E$ 接近零的取值。对于性质良好的截面因子，第一步近似是将 $S(E)$ 视为常数 $S(0)$，其值定义为 $E = 0$ 时的取值。因此，取 $nu = 0$，得到

#eqn("3.36")[$ r_(12)(r) &= (1 - 1/2 delta_(12)) N_A^(5/2) (X_1 X_2 (A_1 + A_2)^(1/2))/((A_1 A_2)^(3/2)) (2^(5/2))/(3^(1/2) pi) rho^2(r) \ & quad times (S(0))/((k T(r))^(1/2)) (z(r)/2)^(1/2) exp(-3(z(r)/2)^(2/3)). $]

这再现了 Fowler 的奠基性论文所依据的热核反应率渐近表示（1984；另参见 Parker et al. 1964；Critchfield 1972；Haubold and Mathai 1984）。

== 3.6 中微子发射率

在以下计算中，我们不采用热核反应率的渐近形式（3.36），而是采用 $nu = 0$ 时的闭式表示（3.31）和（3.32），并将式（3.21）写成 $r_(12)(rho(r), T(r))$ 的形式：

#eqn("3.37")[$ L_(12)(R_("⊙")) = integral_0^(R_("⊙")) upright(d)r 4pi r^2 E_(12) r_(12)(rho(r), T(r)). $]

若将“内部光度”$L_(12)(R_("⊙"))$ 除以能量 $E_(12)$，便得到反应 $1 + 2 arrow.r 3 + 4$ 每秒释放的粒子总数 $N_(12)$，即

#eqn("3.38")[$ (L_(12)(R_("⊙")))/(E_(12)) &= N_(12) = 4pi integral_0^(R_("⊙")) upright(d)r r^2 r_(12)(rho(r), T(r)) \ &= 4pi (1 - 1/2 delta_(12)) N_A^(5/2) (X_1 X_2 (A_1 A_2)^(1/2))/((A_1 + A_2)^(3/2)) (8^(1/2))/pi S_(12) R_("⊙")^3 \ & quad times integral_0^1 upright(d)x x^2 rho^2(R_("⊙")x) (k T(R_("⊙")x))^(-1/2) integral_0^infinity upright(d)y exp(-y - z y^(-1/2)(k T(R_("⊙")x))^(-1/2)), $]

其中 $x = r/R_("⊙")$，并且

$z = 2pi (mu^ast/2)^(1/2) (Z_1 Z_2 e^2)/h = E_G^(1/2),$

$E_G$ 是伽莫夫能量。由太阳中反应 $1 + 2 arrow.r 3 + 4$ 产生的地球处太阳中微子通量，因而可写为

#eqn("3.39")[$ phi_(12) = (N_(12))/(4pi ("AU")^2) = (L_(12)(R_("⊙")))/(4pi ("AU")^2 E_(12)), $]

其中，$"AU"$ 是地球与太阳平均距离的缩写，即天文单位（$1.496 times 10^13$ cm）；$N_(12)$ 也称为中微子发射率。

== 3.7 太阳核能产生与太阳中微子通量的积分：基本积分的一般情形

考虑如下积分：

#eqn("3.40")[$ Q_delta = integral_0^R upright(d)r r^p [rho(r)]^q [k T(r)]^(-t) integral_0^infinity upright(d)y exp(-a y - z[k T(r)]^(-b)y^(-n/m)), $]

其中密度分布取式（3.8），温度分布取式（3.17）；$delta > 0$、$p > 0$、$t > 0$、$a > 0$、$q > 0$、$z > 0$。为便于处理，下面将利用 Haubold and Mathai（1984）的一个结果，把式（3.40）中的内层积分改写为梅林-巴恩斯型积分，并将该结果表述为一个引理（另参见 Haubold and Mathai 1987）。
*引理 3.1* 对于 $alpha > 0$、$beta > 0$、$u > 0$、$Re(1 - gamma + s) > 0$，

#eqn("3.41")[$ integral_0^infinity upright(d)t t^(-gamma) exp(-alpha t - u t^(-beta)) = (alpha^(gamma - 1))/(beta) 1/(2 pi i) integral_(c - i infinity)^(c + i infinity) upright(d)s Gamma(s/beta) Gamma(1 - gamma + s) (alpha u^(1/beta))^(-s), $]

其中 $i^2 = -1$、$c > Re(gamma - 1)$，而 $Re(dot.c)$ 表示 $dot.c$ 的实部。

当 $beta = n/m$，其中 $n,m = 1,2,dots$ 时，有 $Gamma(s/beta) = Gamma(m s/n)$。若将 $s/n$ 替换为 $s$，并利用伽马函数的乘法公式展开 $Gamma(m s)$ 和 $Gamma(1 - gamma + n s)$，再将所得结果右端写成梅耶尔 G 函数，则式（3.41）的结果与 Saxena（1960）借助变换演算得到的结果一致。Haubold 和 Mathai（1984）给出了使用统计方法证明式（3.41）的过程，因此这里不再重复证明。

由式（3.41）可知，其右端是一个 H 函数，参见 Mathai 和 Saxena（1978）。该函数对所有 $alpha u^(1/beta) > 0$ 的取值均存在；而在情形（3.8）下，式（3.40）的内层积分由一个贝塔型积分控制。因此，将式（3.41）代入式（3.40）并改写式（3.40），得到：

#eqn("3.42")[$ Q_delta = a^(-1)(m/n) 1/(2 pi i) integral_(c - i infinity)^(c + i infinity) upright(d)s Gamma(m s/n) Gamma(1 + s) (alpha z^(1/beta))^(-s) times integral_0^infinity upright(d)r r^p [rho(r)]^q [k T(r)]^(b s/beta - t), $]

其中 $beta = n/m$。

对于密度分布（3.8）和温度分布（3.17），式（3.42）的内层积分化简如下，记该积分为 $I_1$：

#eqn("3.43")[$ I_1 &= integral_0^R upright(d)r r^p [rho(r)]^q [k T(r)]^(b s/beta - t) = R^(p + 1) integral_0^1 upright(d)x x^p [rho(R x)]^q [k T(R x)]^(b s/beta - t) \ &= R^(p + 1) rho_c^q [(4 pi mu G)/(3 N_A k) rho_c R^2]^(b s/beta - t) integral_0^1 upright(d)x x^p (1 - x^delta)^(q + t - b s/beta) \ &quad times (xi - 1/2 x^2 + ((delta + 6)/((delta + 2)(delta + 3))) x^(delta + 2) - (3/(2(delta + 1)(delta + 3))) x^(2 delta + 2))^(b s/beta - t), $]

其中 $xi$ 由式（3.14）给出。作变换 $y = x^delta$ 并提出 $xi$，得到：

#eqn("3.44")[$ I_1 = (R^(p + 1) rho_c^q)/delta [(4 pi mu G)/(3 N_A k) xi rho_c R^2]^(b s/beta - t) integral_0^1 upright(d)y y^((p + 1)/delta) (1 - y)^(q + t - b s/beta) [1 - u(y)]^(b s/beta - t), $]

其中

#eqn("3.45")[$ u(y) = xi^(-1) y^(2/delta) (1/2 - ((delta + 6)/((delta + 2)(delta + 3))) y + (3/(2(delta + 1)(delta + 3))) y^2), $]

其中 $xi$ 由式（3.14）给出。

== 3.8 太阳情形下的基本积分

当 $delta = 2$ 时，式（3.44）中的 $[1 - u(y)]$ 化简为：

#align(center)[$ 1 - u(y) &= 1 - xi^(-1) y (1/2 - 2/5 y + 1/10 y^2), quad xi = 1/5, \
&= 1 - 5/2 y + 2y^2 - 1/2 y^3 \
&= (1 - y)^2 (1 - 1/2 y). $]

因此，式（3.44）化简为下式，记作 $I_2$：

#eqn("3.46")[$ I_2 &= integral_0^(R_"⊙") upright(d)r r^p [rho(r)]^q [k T(r)]^(b s/beta - t) \ &= 1/2 rho_c^q R_"⊙"^(p + 1) [(4 pi mu G)/(15 N_A k) rho_c R_"⊙"^2]^(b s/beta - t) \ &quad times integral_0^1 upright(d)y y^((p + 1)/2 - 1) (1 - y)^(q + b s/beta - t) (1 - 1/2 y)^(b s/beta - t). $]

但是，

#align(center)[$ (1 - 1/2 y)^(-(t - b s/beta)) = sum_(m_1 = 0)^infinity ((t - b s/beta)_(m_1))/(m_1!) (1/2)^(m_1) y^(m_1). $]

利用贝塔积分可得：

#align(center)[$ integral_0^1 upright(d)y y^((p + 1)/2 - 1) (1 - y)^(q + b s/beta - t) (1 - 1/2 y)^(b s/beta - t) \
= sum_(m_1 = 0)^infinity ((t - b s/beta)_(m_1))/(m_1!) (1/2)^(m_1) Gamma(m_1 + (p + 1)/2) Gamma(1 + q - t + b s/beta)/(Gamma(1 + q - t + m_1 + (p + 1)/2 + b s/beta)). $]

因此，当 $delta = 2$ 时，注意到

#align(center)[$ (t - b s/beta)_(m_1) = Gamma(t + m_1 - b s/beta)/Gamma(t - b s/beta), $]

有：

#eqn("3.47")[$ I_2 &= 1/2 rho_c^q R_"⊙"^(p + 1) [(4 pi mu G)/(15 N_A k) rho_c R_"⊙"^2]^(b s/beta - t) Gamma((p + 1)/2) \ &quad times sum_(m_1 = 0)^infinity (((p + 1)/2)_(m_1))/(m_1!) (1/2)^(m_1) \ &quad times (Gamma(t + m_1 - b s/beta) Gamma(q - t + 1 + b s/beta))/(Gamma(t - b s/beta) Gamma(1 + q - t + m_1 + (p + 1)/2 + b s/beta)). $]

将式（3.47）代入式（3.42），对于 $delta = 2$、$beta = n/m$，得到：

#eqn("3.48")[$ Q_2 &= a^(-1)(m/n) 1/2 R_"⊙"^(p + 1) rho_c^q [(4 pi mu G)/(15 N_A k) rho_c R_"⊙"^2]^(-t) \ &quad times Gamma((p + 1)/2) sum_(m_1 = 0)^infinity ([(p + 1)/2]_(m_1) (1/2)_(m_1))/(m_1!) \ &quad times 1/(2 pi i) integral_(L_1) upright(d)s (Gamma(m s/n) Gamma(1 + s) Gamma(1 + q - t + b s m/n) Gamma(t + m_1 - b s m/n))/(Gamma(t - b s m/n) Gamma(1 + q - t + m_1 + (p + 1)/2 + b s m/n)) d^(-s), $]

其中 $L_1$ 是一条适当的积分路径，并且

#eqn("3.49")[$ d = a z^(m/n) (15 N_A k/(4 pi mu rho_c R_"⊙"^2 G))^(m b/n). $]

注意，式（3.48）中的积分就是一个 H 函数，参见 Mathai 和 Saxena（1978）。因此，对于 $delta = 2$，有：

#eqn("3.50")[$ Q_2 &= a^(-1)(m/n) 1/2 R_"⊙"^(p + 1) rho_c^q [(4 pi mu G)/(15 N_A k) rho_c R_"⊙"^2]^(-t) \ &quad times Gamma((p + 1)/2) sum_(m_1 = 0)^infinity (((p + 1)/2)_(m_1) (1/2)^(m_1))/(m_1!) \ &quad times H_(2,4)^(3,1)(d |_( (0,m/n),(1,1),(q - t + 1,b m/n),(1 - t,m b/n) )^( (1 - t - m_1,1),(1 + q - t + m_1 + (p + 1)/2,m b/n) ), $]

容易看出，对所有 $d > 0$，H 函数均存在，并且其渐近行为如下，参见 Mathai 和 Saxena（1973）。当 $d$ 较小时，其行为为 $|d|^alpha$，其中

#align(center)[$ alpha = min(0, 1, (n/(b m))(q - t + 1)) = 0 quad "当" q >= t. $]

当 $d$ 较大时，其行为为 $|d|^beta$，其中

#align(center)[$ beta = max((n/(m b))(-t - m_1)) = -n t/(m b). $]

因此，利用这一事实，并注意到

#align(center)[$ sum_(m_1 = 0)^infinity ([(p + 1)/2]_(m_1) (1/2)_(m_1))/(m_1!) = (1 - 1/2)^(-(p + 1)/2) = 2^((p + 1)/2), $]

可得以下结果。
== 3.9 福克斯 H 函数

*定义*  


$ H_p^q(m,n)(z) &= H_p^q(m,n) [z | ((b_q,B_q)) / ((a_p,A_p)) ] = H_p^q(m,n) [z | ((b_1,B_1), dots, (b_q,B_q)) / ((a_1,A_1), dots, (a_p,A_p)) ] \
&= 1/(2 pi i) integral_L upright(d)s z^s psi(s), $

$ psi(s) = (product_(j=1)^m Gamma(b_j - B_j s) product_(j=1)^n Gamma(1 - a_j + A_j s)) / (product_(j=m+1)^q Gamma(1 - b_j + B_j s) product_(j=n+1)^p Gamma(a_j - A_j s)) $

其中 $0 <= n <= p$，$1 <= m <= q$；$A_j$（$j=1, dots, p$）和 $B_j$（$j=1, dots, q$）为正实数，$a_j$（$j=1, dots, p$）和 $b_j$（$j=1, dots, q$）为复数，并满足
$A_j(b_h + nu) != B_h(b_j - lambda - 1)$其中 $nu, lambda = 0, 1, 2, dots$；$h=1, dots, m$；$j=1, dots, n$。

轮廓 $L$ 将点
$s=(b_j+nu)/B_j$，$j=1, dots, m$；$nu=0,1,dots$，
即 $Gamma(b_j-B_j s)$（$j=1,dots,m$）的极点，与点
$s=(a_j-nu-1)/A_j$，$j=1,dots,n$；$nu=0,1,dots$，
即 $Gamma(1-a_j+A_j s)$（$j=1,dots,n$）的极点分隔开来。

H 函数是 $z$ 的解析函数；当满足下列存在条件时，该函数有意义：(i) 对所有 $z != 0$，有 $mu > 0$；(ii) 当 $0 < |z| < beta^(-1)$ 时，有 $mu > 0$：


$ mu = sum_(j=1)^q B_j - sum_(j=1)^p A_j, quad beta = (product_(j=1)^p A_j^(A_j))/(product_(j=1)^q B_j^(B_j)). $


*渐近展开：小值和大值时的阶数：*

当 $z$ 取小值时，对于 $mu >= 0$，


$ H_p^q(m,n)(z) -> O(|z|^c), quad c = min { Re(b_j/B_j), j=1, dots, m }. $


当 $z$ 取大值时，对于 $mu >= 0$ 且 $|arg z| < alpha pi/2$，


$ H_p^q(m,n)(z) -> O(|z|^d), quad d = max { Re((a_j-1)/A_j), j=1, dots, n }. $


其中


$ alpha = sum_(j=1)^n A_j - sum_(j=n+1)^p A_j + sum_(j=1)^m B_j - sum_(j=m+1)^q B_j, \ beta = (product_(j=1)^p A_j^(A_j))/(product_(j=1)^q B_j^(B_j)), \ gamma = sum_(j=1)^q b_j - sum_(j=1)^p a_j + p/2 - q/2, \ lambda = sum_(j=1)^m B_j - sum_(j=m+1)^q B_j - sum_(j=1)^p A_j, \ mu = sum_(j=1)^q B_j - sum_(j=1)^p A_j. $


== 3.10 梅耶尔 G 函数

该 G 函数是 H 函数的一个特殊情形。当 $A_j=1$（$j=1,dots,p$）且 $B_j=1$（$j=1,dots,q$）时，有


$ H_p^q(m,n) [z | ((b_j,1), j=1,dots,q) / ((a_j,1), j=1,dots,p) ] = G_p^q(m,n) [z | (b_j, j=1,dots,q) / (a_j, j=1,dots,p) ]. $

G 函数的定义及其渐近展开均可由 H 函数的相应结果得到。

*定理 3.1* 当 $delta=2$ 时，$Q_2$ 可近似写为：

$ Q_2 approx a^(-1) (m/n) 1/2 R_"⊙"^(p+1) rho_c^q [(4 pi mu G)/(15 N_A k) rho_c R_"⊙"^2]^(-t) Gamma((p+1)/2) 2^((p+1)/2) $

当 $d$ 取小值时，以及

$ Q_2 approx a^(-1) (m/n) 1/2 R_"⊙"^(p+1) rho_c^q [(4 pi mu G)/(15 N_A k) rho_c R_"⊙"^2]^(-t) Gamma((p+1)/2) 2^((p+1)/2) d^(-n t/(m b)) $

当 $d$ 取大值时，其中 $d$ 在式（3.49）中定义（另见 Haubold 和 Mathai，1987）。

== 3.11 连接太阳结构参数与太阳中微子发射率的解析结果

忽略太阳通过 CNO 循环产生的核能，因为它对太阳总能量输出的贡献可以忽略不计。由式（3.6）、（3.7）和（3.20）可得

#eqn("3.51")[$ L(R_"⊙") = 4 pi integral_0^(R_"⊙") upright(d)r r^2 rho(r) (epsilon_"PPI" + epsilon_"PPII" + epsilon_"PPIII") \ + 4 pi Q_"PPII" integral_0^(R_"⊙") upright(d)r r^2 n_3 n_4 < sigma v >_34 \ + 4 pi (Q_"PPIII" - Q_"PPII") integral_0^(R_"⊙") upright(d)r r^2 n_7 n_1 < sigma v >_71. $]

或者，利用式（3.1），可以写成

#eqn("3.52")[$ L(R_"⊙") = 4 pi (Q_"PPI"/4) integral_0^(R_"⊙") upright(d)r r^2 n_1 n_1 < sigma v >_11 \ + 4 pi (Q_"PPII" - Q_"PPI"/2) integral_0^(R_"⊙") upright(d)r r^2 n_3 n_4 < sigma v >_34 \ + 4 pi (Q_"PPIII" - Q_"PPII") integral_0^(R_"⊙") upright(d)r r^2 n_7 n_1 < sigma v >_71. $]

根据式（3.38）和（3.6），还可以利用式（3.52）中所包含的同样的量 $< sigma v >$，得到质子-质子链核反应的中微子通量。

#eqn("3.53")[$ phi_11 = phi("pp") = (N_11)/(4 pi ("AU")^2) = (1)/(2 ("AU")^2) integral_0^(R_"⊙") upright(d)r r^2 n_1 n_1 < sigma v >_11 $]

#eqn("3.54")[$ phi_71 = phi(""^7 "Be") = (N_34 - N_71)/(4 pi ("AU")^2) = (1)/(("AU")^2) [integral_0^(R_"⊙") upright(d)r r^2 n_3 n_4 < sigma v >_34 - integral_0^(R_"⊙") upright(d)r r^2 n_7 n_1 < sigma v >_71] $]

#eqn("3.55")[$ phi_8 = phi(""^8 B) = (N_71)/(4 pi ("AU")^2) = (1)/(("AU")^2) integral_0^(R_"⊙") upright(d)r r^2 n_7 n_1 < sigma v >_71 $]


通过式（3.52）给出的太阳核输出表示，以及式（3.53）、（3.54）和（3.55）给出的相应中微子通量表示，我们将这些量的计算追溯到式（3.38）中基本积分的求值。对于第 3.3 节讨论的太阳模型，以及第 3.4 节得到的非共振热核反应率的闭式表示，在 $a=1$、$b=1/2$、$n=1$、$m=2$、$p=2$、$q=2$ 且 $t=1/2$ 时，由式（3.38）和（3.50）得到式（3.38）中的中微子发射率。

#eqn("3.56")[$ N_12 = 4 pi (1 - delta_12/2) N_A^(5/2) (X_1 X_2 (A_1 + A_2)^(1/2))/(A_1 A_2)^(3/2) (8^(1/2)/pi) S_12(0) Q_2. $]

其中

#eqn("3.57")[$ Q_2 = (pi/4)^(1/2) (R_"⊙"^3 rho_(c "⊙")^2)/(T_(c "⊙")^(1/2)) sum_(m_1=0)^infinity [((3.2))_(m_1) (1/2)^(m_1)]/(m_1!) H_(2,4)^(3,1) [ z^2/T_c | ((0,2),(1,1),(5/2,1),(1/2,1)) / ((1/2-m_1,1),(4+m_1,1)) ]. $]

其中 $z$ 在式（3.9）中给出。太阳模型的中心物质密度值见式（3.8），中心温度值见式（3.18）。根据定理 3.1，式（3.57）中 $Q_2$ 的近似值现在可以写为

#eqn("3.58")[$ Q_2 approx (2 pi)^(1/2) (R_"⊙"^3 rho_(c "⊙")^2)/(T_c^(1/2)). $]

对于式（9.10）中给出的较小 $d=z^2/T_(c d)=z^2/T_c$ 值，有

#eqn("3.59")[$ Q_2 approx (2 pi)^(1/2) R_"⊙"^3 rho_(c "⊙")^2 1/z $]

而对于较大的 $d=z^2/T_(c d)=z^2/T_c$ 值，有上式，其中 $z$ 由式（3.6）给出。将式（3.58）代入式（3.56），最终得到式（3.57）中小特征参数 $d=z^2/T_(c d)=z^2/T_c$ 值下，太阳结构参数与太阳中微子发射率关系的解析表示：

#eqn("3.60")[$ N_(12) approx (1 - 1/2 delta_(12)) 16 pi^(1/2) N_A^(5/2) ((A_1 + A_2)^(1/2))/((A_1 A_2)^(3/2)) S_(12)(0) X_1 X_2 (R_"⊙"^3 rho_(c "⊙")^2)/(T_(c "⊙")^(1/2)). $]

将式（3.59）代入式（3.56），最终得到式（3.57）中较大特征参数 $d=z^2/T_(c d)=z^2/T_c$ 值下的中微子发射率（图 3.1）：

#eqn("3.61")[$ N_(12) approx (1 - 1/2 delta_(12)) ((2^7)/pi)^(1/2) (N_A^3 h)/(e^2) ((A_1 + A_2))/((A_1 A_2)^2 Z_1 Z_2) S_(12)(0) X_1 X_2 R_"⊙"^3 rho_(c "⊙")^2. $]

#figimg("3.1", [德国波茨坦天体物理观测台（AOP）。本书的准备工作考虑到该台于 1874 年 7 月 1 日建台 150 周年这一事实。], "figures/fig3.1.png", width: 62%)

== 参考文献

#reflist[
  #refitem(1)[Bahcall, J.N.: Astrophys. J. 143, 259–261 (1966)]
  #refitem(2)[Bahcall, J.N., Davis, Jr., R.: Essays in Nuclear Astrophysics. In: Barnes, C.A., Clayton, D.D., Schramm, D.N. (eds.) W.A. Fowler on the Occasion of his Seventieth Birthday, pp. 243–285. Cambridge University Press, Cambridge-London-New York-New Rochelle-Melbourne-Sydney (1982)]
  #refitem(3)[Bahcall, J.N., Huebner, W.F., Lubow, S.H., Parker, P.D., Ulrich, R.K.: Rev. Mod. Phys. 54, 767–799 (1982)]
  #refitem(4)[Chandrasekhar, S.: An Introduction to the Study of Stellar Structure. Dover Publications, Inc., New York (1967). Unabridged, corrected republication of the 1st edn., University of Chicago Press, Chicago (1939)]
  #refitem(5)[Critchfield, C.L.: Cosmology, Fusion and Other Matters: George Gamow Memorial Volume. In: Reines, F. (ed.), pp. 186–191. Colorado Associated University Press, Colorado (1972)]
  #refitem(6)[Davis, Jr., R., Cleveland, B., Rowley, J.K.: Report on the solar neutrino experiments, presented at the conference on the intersections between particle and nuclear physics. Steamboat Springs, CO, May 23–30 (1984)]
  #refitem(7)[Fowler, W.A.: Unification of elementary forces and gauge theories. In: Cline, D.B., MIles, F.E. (eds.) Ben Lee Memorial International Conference On Parity Nonconservation, Weak Neutral Currents and Gauge Theories. Fermi National Accelerator Laboratory, Batavia, Illinois, U.S.A., Oct 20–22 (1977). Harwood Academic Publishers Ltd., London-Chur, pp. 509–527 (1977)]
  #refitem(8)[Fowler, W.A.: Rev. Mod. Phys. 56, 149–179 (1984)]
  #refitem(9)[Haubold, H.J., Gerth, E.: Astron. Nachr. 304, 299–304 (1983)]
  #refitem(10)[Haubold, H.J., John, R.W.: Fundamental problems in the theory of stellar evolution. In: Sugimoto, D., Lamb, D.Q., Schramm, D.N. (eds.) IAU Symposium No. 93, Proceedings, p. 317. D. Reidel Publishing Company, Dordrecht (1981)]
  #refitem(11)[Haubold, H.J., Mathai, A.M.: Ann. Phys. (Leipzig) 41, 372–379 (1984)]
  #refitem(12)[Haubold, H.J., Mathai, A.M.: Ann. Phys. (Leipzig) 41, 380–396 (1984)]
  #refitem(13)[Haubold, H.J., Mathai, A.M.: Astron. Nachr. 307, 9–12 (1986)]
  #refitem(14)[Haubold, H.J., Mathai, A.M.: Ann. Phys. (Leipzig) 44, 103–116 (1987)]
  #refitem(15)[Haxton, W.C.: Neutrino ’84. 11th International Conference on Neutrino Physics and Astrophysics, Kleinknecht, K., Paschos, E.A. (eds.) Nordkirchen near Dortmund, F.R.G., June 11–16 (1984); World Scientific Publishing Co Pvt. Ltd., Singapore, pp. 217–228 (1984)]
  #refitem(16)[Hayashi, C., Hoshi, Sugimoto, D.: Evolution of the stars. Progr. Theor. Phys. (Japan) Suppl. 22, 1 (1962)]
  #refitem(17)[Kavanagh, R.W.: Essays in Nuclear Astrophysics. In: Barnes, C.A., Clayton, D.D., Schramm, D.N. (eds.) W.A. Fowler on the Occasion of his Seventieth Birthday, pp. 159–170. Cambridge University Press, Cambridge-London-New York-New Rochelle-Melbourne-Sydney (1982)]
  #refitem(18)[Mathai, A.M., Saxena, R.K.: Generalized Hypergeometric Functions with Applications in Statistics and Physical Sciences. Lecture Notes in Mathematics, vol. 348. Springer, Berlin-Heidelberg-New York (1973)]
  #refitem(19)[Mathai, A.M., Saxena, R.K.: The H-function with Applications in Statistics and Other Disciplines. Wiley, New Delhi (1978)]
  #refitem(20)[Parker, P.D., Bahcall, J.N., Fowler, W.A.: Astrophys. J. 139, 602–621 (1964)]
  #refitem(21)[Salpeter, E.E.: Phys. Rev. 88, 547–553 (1952)]
  #refitem(22)[Saxena, R. K.: Proc. Nat. Acad. Sci. India A26, 400–413 (1960)]
]
