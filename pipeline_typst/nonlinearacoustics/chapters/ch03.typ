#import "../template.typ": *

= 第 3 章　模型方程

#align(center)[#text(size: 9.5pt, fill: luma(90))[Mark F. Hamilton、David T. Blackstock] ]

== 3.1 引言

为了明确非线性声学模型方程的局限性与适用范围，理解这些方程所依据的假设和量级排序步骤十分重要。在本章中，我们从 3.2 节给出的流体力学基本方程出发，直接推导均质流体中较常用的模型方程。3.3 节建立无耗散流体的精确关系，包括特征线方程和平面波的隐式解，以及理想气体的非平面波方程。3.4 节描述 3.5—3.9 节中用于推导热黏性流体（边界层区域之外）声场模型方程的量级排序步骤与近似。在 3.5 节中，我们得到适用于任意三维波的完整二阶方程。其后各节建立的模型方程均针对行波：3.6 节讨论准平面波；3.7 节讨论纯平面波；3.8 节讨论一般一维波（平面波、球面波、柱面波以及变截面管道中的波）；3.9 节讨论指向性声束。

在本书的其他章节中，读者还会遇到若干补充性讨论，它们对本章内容加以扩展和深化。第 1 章回顾了导出 Burgers 方程的理论发展历史。Rankine–Hugoniot 关系和弱激波关系在第 4 章中推导。第 5 章评述色散与非线性对波传播的联合效应，例如在弛豫流体和含气泡液体中的情形。辐射压在第 6 章讨论，声流在第 7 章讨论。固体中非线性弹性波的模型方程在第 9 章给出。非均匀介质中的非线性射线理论在第 12 章发展。

== 3.2 基本方程

描述黏性、导热流体的一般运动需要四个方程：（1）质量守恒，（2）动量守恒，（3）熵平衡，（4）热力学状态。我们假设流体在成分上是均质的，其未扰动的密度和压强是均匀的，并且黏度和热导率系数因声波扰动而产生的变化可以忽略。最后这一假设预示了 3.4 节中引入的微扰排序方案，其中耗散项仅保留到最低阶；现在就采用这一假设，可以避免给基本方程引入不必要的复杂性。关于下述方程的详细推导和讨论，读者可参阅 Landau 和 Lifshitz（1987）的著作。

质量守恒方程，即连续性方程为

#eqn("3.1")[$ (D rho)/(D t) + rho nabla dot bold(u) = 0 $]

其中 $rho$ 是质量密度，$bold(u)$ 是流体速度矢量，$D/D t = partial/partial t + bold(u) dot nabla$ 是全导数，即物质时间导数。动量方程可写为

#eqn("3.2")[$ rho (D bold(u))/(D t) + nabla P = mu nabla^2 bold(u) + (mu_B + 1/3 mu) nabla (nabla dot bold(u)) $]

其中 $P$ 是式（3.4）中出现的热力学压强，$mu$ 是剪切黏度，$mu_B$ 是体积黏度。剪切黏度描述的是具有不同速度的相邻流体元之间的动量扩散。体积黏度在低频下近似地描述实际局部压强与热力学压强之间的非平衡偏离；后者由流体状态方程 $P = P(rho, T)$ 给出，其中 $T$ 是绝对温度。

更一般的描述若要覆盖较宽的频率范围，就需要认识到非平衡偏离涉及弛豫过程。例子有双原子分子（如空气中的）的振动弛豫和海水中的化学弛豫。前者发生在与分子振动相联系的能量跟不上气体中与温度涨落相联系的分子平动能量之时。在空气中，振动弛豫是可听频段的主导衰减机制；而在海水中，低于 500 kHz 时化学弛豫是声衰减的主要原因。一般性讨论见 Landau 和 Lifshitz（1987）著作的第 81 节；只要扰动的时间尺度远长于所涉及的弛豫时间，本章中用 $mu_B$ 来描述实际压强对热力学压强的非平衡偏离就是有效的（Pierce, 1989）。弛豫对较高频率下有限振幅声传播的影响在 5.2.1 节中讨论。

在本章中，为简单起见，我们假设所有弛豫时间都远短于声扰动的时间尺度。此时式（3.2）是动量守恒的有效近似表述，而熵方程的相应形式为

#eqn("3.3")[$ rho T (D s)/(D t) = kappa nabla^2 T + mu_B (nabla dot bold(u))^2 + 1/2 mu (partial u_i/partial x_j + partial u_j/partial x_i - 2/3 delta_(i j) (partial u_k)/(partial x_k))^2 $]

其中 $s$ 是比熵（单位质量），$kappa$ 是热导率。式（3.3）的最后一项是用笛卡尔张量记号写出的：$u_i$ 表示 $bold(u)$ 在方向 $x_i$ 上的分量，$delta_(i j)$ 是 Kronecker 符号，当 $i = j$ 时等于 1，否则为零。

最后，为便于后续分析，我们选择用 $(P, rho, s)$ 变量而非 $(P, rho, T)$ 来写状态方程：

#eqn("3.4")[$ P = P(rho, s) $]

式（3.4）的一个常用显式形式是理想气体的形式，即 $P/rho T$ 和比热比均为常数的气体：

#eqn("3.5")[$ P/P_0 = (rho/rho_0)^gamma exp[(s - s_0)/c_v] $]

这里 $P_0$、$rho_0$ 和 $s_0$ 分别是压强、密度和比熵的参考值（以下取为环境值），$gamma = c_p/c_v$ 是定压比热（$c_p$）与定容比热（$c_v$）之比。然而，

完全气体假设的限制其实是不必要的，为了得到适用于任意流体的模型方程，在后面的章节中我们将把式（3.4）在 $(rho_0, s_0)$ 附近作泰勒级数展开。

== 3.3 无损耗理论

本节考虑无损耗流体，因此令 $mu'$、$mu_B'$ 和 $kappa'$ 为零。式（3.3）导致平凡的结论 $s = s_0$（因为流体初始处处均匀，$s = s_0$），而式（3.4）则化为 $P = P(rho)$。

=== 3.3.1 平面波

对于均匀无损耗流体中的平面波，3.2 节中的方程存在精确解（Riemann, 1860；另见 Landau and Lifshitz, 1987 第 104 节；Blackstock, 1962；以及 Thompson, 1984 第 8.2–8.4 节）。从状态方程出发，我们定义

#eqn("3.6")[$ c^2 = (partial P)/(partial rho)|_s, quad lambda = integral_(rho_0)^rho (c rho)/rho dif rho = integral_(P_0)^P (d P)/(rho c) $]

其中 $c$ 是声速。虽然积分下限可以任取，但把它们取为均匀未扰动状态（密度 $rho_0$、压强 $P_0$）较为方便。利用式（3.6）可以写出 $rho_t = (rho/c) lambda_t$、$rho_x = (rho/c) lambda_x$ 以及 $P_x = rho c lambda_x$，其中下标表示偏导数，并假设波沿 $x$ 轴传播。式（3.1）和（3.2）的一维形式分别化为式（1.11）和（1.12）：

#eqn("3.7")[$ (partial lambda)/(partial t) + u (partial lambda)/(partial x) + c (partial u)/(partial x) = 0, quad (partial u)/(partial t) + u (partial u)/(partial x) + c (partial lambda)/(partial x) = 0. $]

将式（3.7）相加和相减，得

#eqn("3.8")[$ (partial J^+)/( partial  t) + (u + c) (partial J^+)/( partial  x) = 0, quad (partial J^-)/( partial  t) + (u - c) (partial J^-)/( partial  x) = 0. $]

量

#eqn("3.9")[$ J^+ = 1/2 (lambda + u), quad J^- = 1/2 (lambda - u) $]

称为黎曼不变量（Riemann invariants，Riemann, 1860）。这两个类波量分别以速度 $u + c$ 和 $u - c$ 沿 $x$ 方向不变地传播[式（1.32）]。前向不变量 $J^+$ 沿 $x t$ 平面中的前向特征线 $dif x / dif t = u + c$ 不变地传播，后向不变量 $J^-$ 沿后向特征线 $dif x / dif t = u - c$ 传播。然而，由于 $u$、$c$ 和 $P$ 等量一般同时依赖于 $J^+$ 和 $J^-$，在一般情况下类波性质仅限于黎曼不变量本身。

例外是重要的行波传播情形，此时其中一个黎曼不变量为常数。例如，若在 $x > x_0$ 区域内流体在所有时刻 $t < t_0$ 都不受扰动，则由式（3.8）可知不可能有入射波，即 $J^- = 0$ 处处成立。于是 $J^+ = lambda = u$，因此由式（3.6）得

#eqn("3.10")[$ u = integral_(rho_0)^rho (c rho)/rho dif rho $]

这意味着流体速度扰动与密度（或压强）扰动之间存在一一对应关系。可压缩流体中的这种行波称为简单波（simple waves），以区别于同时涉及 $J^+$ 和 $J^-$ 的一般复合波情形。

对于前向传播的简单波，式（3.8）化为

#eqn("3.11")[$ (partial q)/( partial  t) + (c + u) (partial q)/( partial  x) = 0, quad "即" quad (dif x)/(dif t)|_q = c + u. $]

这里 $q$ 代表 $u$、$P - P_0$、$rho - rho_0$ 中的任何一个量；由于这些量彼此一一对应，$q$ 也可以是它们的任意组合。与式（3.8）一样，该结果在所设条件下是精确的，即进入均匀无损耗流体区域的行进平面波。历史上，式（3.11）最初是对等温气体导出的，这是 $c$ 为与 $u$ 或 $rho - rho_0$ 无关的常数的一个特例[见式（1.18）和（1.19）]。

为明确起见，在式（3.11）中取 $q = u$。考虑到 $c$ 实际上并非常数，而是通过式（3.10）与 $u$ 相联系，一般的隐式解是 Poisson（1808）针对等温气体的解即式（1.17）的推广：

#eqn("3.12")[$ u = g[x - (c + u) t]. $]

式（3.12）是初值问题在 $t = 0$ 时 $u = g(x)$ 的解。另一种适用于边值问题的形式（例如在 $x = 0$ 处给定源波形 $u = f(t)$，求 $x > 0$ 处的解），可通过把式（3.11）改写为

#eqn("3.13")[$ (partial q)/( partial  x) + 1/(c + u) (partial q)/( partial  t) = 0, quad "即" quad (dif t)/(dif x)|_q = 1/(c + u) $]

得到。这里 $t$ 和 $x$ 的角色互换，一般的隐式解（同样为明确起见取 $q = u$）为

#eqn("3.14")[$ u = f(t - x/(c + u)). $]

关于这些解的更详细讨论和历史，见第 1 章。

式（3.11）–（3.14）形式简洁优美，特别是在应用于完全气体时。此时在式（3.5）中令 $s = s_0$，并与式（3.6）的第一式联立，得

#eqn("3.15")[$ P/P_0 = (rho/rho_0)^gamma = (c/c_0)^(2 gamma/(gamma - 1)), quad c^2 = gamma P/rho, $]

其中 $c_0$ 是小信号声速（在平衡态取值的 $c$）。代入由式（3.10）得到的微分关系 $dif u = (c/rho) dif rho = c dif(ln rho)$，得 $dif u = 2 c dif(ln c)/(gamma - 1)$，从而 $dif c = 1/2 (gamma - 1) dif u$，积分后不作任何近似即得

#eqn("3.16")[$ c = c_0 + 1/2 (gamma - 1) u, quad c + u = c_0 + beta u, quad beta = 1/2 (gamma + 1), $]

其中 $beta$ 是非线性系数。进一步的推论是 $u = lambda = 2 (c - c_0)/(gamma - 1)$。于是式（1.27）–（1.29）可由式（3.11）、（3.12）和（3.16）得出。对于任意流体，式（3.16）的第二式可写成泰勒级数展开

#eqn("3.17")[$ c + u = c_0 + tilde(beta)^(0) u + 1/2 tilde(beta)'^(0) u^2 + dots.c, $]

其中 $tilde(beta)(u)$ 表示前向传播简单波的 $dif(c + u)/dif u$。由于这种波满足 $u = lambda$，$tilde(beta)$ 实际上是一个热力学量，对完全气体而言恰为常数。我们不需要展开式（3.17）的第三项及更高次项。平衡态常数值 $tilde(beta)_0 equiv tilde(beta)(0)$ 被认定为非线性系数 $beta$，即使讨论的是任意流体也是如此。量 $tilde(beta)(lambda)$ 对应于气体动力学中遇到的一个基本热力学性质（Landau and Lifshitz, 1987; Thompson, 1984）：

#eqn("3.18")[$ tilde(beta) = c^4/(2 v^3) (partial^2 v)/(partial P^2)|_s = 1 + rho/(2 c^2) (partial^2 P)/(partial rho^2)|_s, $]

其中 $v = 1/rho$ 是比体积。式（3.18）的第二式给出 $tilde(beta)_0 = 1 + B/2A equiv beta$，其中 $B/A = (rho_0/c_0^2)(partial^2 P/partial rho^2)_(s, 0)$，从而恢复了式（2.16）中的定义。由式（3.18）的第一式可见，若 $s = s_0$ 的等熵线 $v(P)$ 是一条直线——等熵线即 $P v$ 平面中 $s$ 的等值线——则平面波传播对所有振幅都是线性的，因为此时 $tilde(beta)$ 为零，不发生累积的波形畸变（在无损耗的情况下）。#footnote[Rayleigh 称之为 Earnshaw 定律；见第 11 页第 4 条。如 Thompson（1984）所讨论的，$tilde(beta)$ 在临界点附近可能为负。] 对于完全气体，

气体，在此基础上依据式（3.15）求 $tilde(beta)$ 并代入式（3.17），便恰好得到式（3.16）。虽然结果 $tilde(beta) = beta$ 是对理想气体得到的，但这只是特例，一般情况下 $tilde(beta)$ 并不是常数。

最后，在二次非线性足以描述主要有限振幅效应的情形下，我们可以把一阶近似代入非线性项（这种代入方法在 3.5 节中被大量使用）。特别地，在式（3.13）中令 $q = u$，并写出 $c + u arrow c_0 + beta u$。将系数 $(c_0 + beta u)^(-1)$ 按 $u$ 展开到一阶，便得到 $u$ 的如下微分方程，这里连同其对应的解一起写出（Blackstock, 1962）：

#eqn("3.19")[$ (partial u)/(partial x) + 1/c_0 (partial u)/(partial t) = beta/c_0^2 u (partial u)/(partial t), quad u = f(t - x/c_0 + beta x u/c_0^2). $]

为估计这些近似引入的误差，把式（3.19）的第二式写成 $hat(u) = f(hat(t))$ 的形式，注意 $hat(t) = t - x/c_0 + beta x u/c_0^2$ 是式（3.14）中精确宗量的近似。对精确解（3.14）的宗量先作二项式展开，再作泰勒级数展开，对理想气体得到 $u = f(hat(t)) - (beta^2 x/c_0^3) f'(hat(t)) f(hat(t)) + dots.c$，其中 $f' = dif f / dif hat(t)$。对于空气中的平面波（$beta = 1.2$），源条件为 $f(t) = u_0 sin omega t$，在激波形成点处的相对误差 $frac(|hat(u) - u|, u_0)$ 正比于 $u_0$，当 $u_0/c_0 = 10^(-2)$（相对 20 $mu$ Pa 为 154 dB）时小于 0.5%。在这一阶近似下——即略去相对量级为 $(u_0/c_0)^2$ 的项——对任意流体，用 $tilde(beta)$ 的未扰动值 $beta = 1 + B/2A$ 来代替它是自洽的。

=== 3.3.2 非平面波

我们以考虑流动保持无旋的三维扰动来结束对无耗流体中非线性波的讨论。这最后一个限制不仅要求流体无粘，还要求压强与密度之间一一对应。这两个条件在未扰动状态均匀的无耗流体中都能满足，因为当 $kappa$、$mu$ 和 $mu_B$ 全为零时，式（3.3）给出 $D s / D t = 0$。这样一个限制性模型的实际应用，取决于认识到：虽然所有流体都具有有限粘性，因而固体边界处产生的涡量会扩散进入流体内部，但在声频下扩散长度尺度可以非常小。因此，只要把紧邻任何固体边界的区域排除在外，在流场的大部分区域令涡量为零并忽略粘性应力可能是合适的。同样的论证也适用于热扩散，在令 $s$ 的物质导数为零时它同样被忽略。关于边界层效应的进一步讨论见 3.4 节。

考虑一个延伸至无穷远的无耗、等熵、无旋流动，其中 $bold(u) = nabla phi$ 且 $D s / D t = 0$。这里 $phi$ 是速度势。用 $phi$ 表示的式（3.1）和式（3.2）为

#eqn("3.20")[$ (partial rho)/(partial t) + nabla rho dot nabla phi + rho nabla^2 phi = 0, $]

#eqn("3.21")[$ nabla (partial phi)/(partial t) + 1/2 |nabla phi|^2 + (nabla P)/(rho) = bold(0), $]

其中 $|nabla phi|^2 = nabla phi dot nabla phi$。现在引入函数

#eqn("3.22")[$ q = integral_(P_0)^P (dif P)/(rho) = integral_(rho_0)^rho (c^2)/(rho) dif rho, $]

其中积分沿 $s = s_0$ 计算。于是 $nabla P = rho nabla q$，式（3.21）可对空间坐标积分得到

#eqn("3.23")[$ (partial phi)/(partial t) + 1/2 |nabla phi|^2 + q = 0. $]

积分常数（实际上是一个时间的函数）为零，因为流场延伸至无穷远，而所有声扰动在此极限下消失。由于 $q$ 由式（3.22）和状态方程定义，式（3.20）和式（3.23）可以作为关于两个未知量 $phi$ 和 $rho$ 的二元方程组求解。

对于理想气体，可以基于式（3.15）导出仅含 $phi$ 的波动方程，过程如下。式（3.22）给出 $q = (c^2 - c_0^2)/(gamma - 1)$，将其代入式（3.23）得

#eqn("3.24")[$ c^2 = c_0^2 - (gamma - 1) ((partial phi)/(partial t) + 1/2 |nabla phi|^2). $]

微分关系 $dif c^2 / dif rho = (gamma - 1) c^2 / rho$ 也可由式（3.15）得到，它使式（3.20）可改写为

#eqn("3.25")[$ (partial c^2)/(partial t) + nabla c^2 dot nabla phi + (gamma - 1) c^2 nabla^2 phi = 0. $]

将式（3.24）代入式（3.25），得到如下关于 $phi$ 的波动方程：

#eqn("3.26")[$ c_0^2 nabla^2 phi - (partial^2 phi)/(partial t^2) = (2 nabla (partial phi)/(partial t) + nabla |nabla phi|^2) dot nabla phi + (gamma - 1) ((partial phi)/(partial t) + 1/2 |nabla phi|^2) nabla^2 phi. $]

式（3.26）对无耗理想气体是精确的，但除 3.3.1 节中平面波的结果外，非定常流动没有其他解析解。式（3.26）常用于气动弹性力学，并且经常作为非线性声学中摄动分析的出发点（见 10.1 节）。当必须考虑耗散时，通常要引入近似以得到更便于分析的简化波动方程。这些近似以及由此得到的模型方程将在下面介绍。

== 3.4 热粘性流体的近似

为了描述耗散流体中的非线性声传播，我们放弃寻求精确解，转而采用基于原始完整方程组（3.1）—（3.4）的近似方案。我们有限的目标是得到一组模型方程，用以描述声学马赫数 $epsilon = u_0/c_0$（其中 $u_0$ 是典型的声速幅值）二阶量级的三维有限振幅声场。$epsilon$ 作为小排序参数的适用性由其数值表明：在空气中 154 dB（相对 20 $mu$ Pa）以及在水中 264 dB（相对 1 $mu$ Pa）时 $epsilon = 10^(-2)$。然而，即使这个有限的目标，如果保留所有 $O(epsilon^2)$ 项，结果也会变得难以处理。相反，我们将利用在大多数有实际意义的情形中都存在的第二个小参数 $eta = mu omega / rho_0 c_0^2$，其中 $omega$ 是特征角频率。物理上，$eta$ 度量的是平面行波中粘性应力相对于涨落压强的重要性。在标准条件下，无论空气中的 1 kHz 还是水中的 1 MHz，都有 $eta tilde 10^(-6)$。与热传导相应的另一个小参数是 $kappa omega / rho_0 c_0^2 c_p = eta / P r$，其中普朗特数 $P r = mu c_p / kappa$ 以 $epsilon$ 和 $eta$ 表示为 $O(1)$。将式（3.1）—（3.4）的展开限制到 $eta$ 的一阶，且只保留 $eta$ 的零阶 $O(epsilon^2)$ 项，将在 3.5 节中导出一个自洽的非线性波动方程。

=== 3.4.1 小信号模态与排序方案

下面的讨论基于 Pierce 专著（1989）的 10-3 节和 10-4 节，读者可参阅该书以获得支持性细节。在粘性导热流体中，变量 $p = P - P_0$、$rho' = rho - rho_0$、$T' = T - T_0$、$s' = s - s_0$ 和 $bold(u)$ 描述相对于均匀静止状态的小扰动。基于式（3.1）—（3.4）的线性化形式，可以为无界流体中小信号扰动的三个独立“模态”得到色散关系，这三个模态称为声模态、涡量模态和热（或熵）模态。一般而言，每个场变量都包含来自这三个模态中每一个的贡献；例如，

$ bold(u) = bold(u)_("ac") + bold(u)_("vor") + bold(u)_("ent") $ #eqn("3.27")[$ bold(u) = bold(u)_("ac") + bold(u)_("vor") + bold(u)_("ent") $]

各模式之间的耦合通过边界条件的施加来实现。例如，在固定的固体边界上 $bold(u)_("ac") + bold(u)_("vor") + bold(u)_("ent") = bold(0)$，某一模式（如声学模式）中的入射扰动被边界散射，从而在所有三种模式中产生反射场。

这些线性化模式在当前讨论中的意义在于：在弱热黏性极限 $eta l t.l t 1$（假定 $P r$ 为一阶量级）下，非声学模式由扩散方程支配，其长度尺度为 $eta^(1/2)$ 乘以声波波长的量级。具体而言，可以证明，在声波入射的边界附近，式（3.27）右端各项的大小之间的关系为

#eqn("3.28")[$ cases( frac(|bold(u)_("vor")|, |bold(u)_("ac")|) tilde.op e^(-x/l_("vor")), frac(|bold(u)_("ent")|, |bold(u)_("ac")|) tilde.op [(gamma - 1)/P r^(1/2)] eta^(1/2) e^(-x/l_("ent")) ) $]

其中 $x$ 表示到边界的距离，边界层厚度 $l_("vor")$ 和 $l_("ent")$ 定义为

#eqn("3.29")[$ k l_("vor") = (2 eta)^(1/2), quad k l_("ent") = (2 eta/P r)^(1/2), $]

而 $k = omega/c_0$ 是声波波数。对于小的 $eta$，边界层厚度因此只占声波波长很小的比例。在热黏性边界层之外，由于式（3.28）中的指数衰减因子，涡量模式和熵模式实际上不存在，变量 $p$、$rho$、$T$ 和 $bold(u)$ 可以等同于其声学模式的值 $p_("ac")$ 等。

遵循 Lighthill (1956)，我们选择把 $epsilon$ 和 $eta$ 视为具有可比性的小量，并且在式（3.1）–（3.4）的展开式中，将 $O(eta^2 epsilon)$ 和 $O(eta epsilon^2)$ 项与 $O(epsilon^3)$ 项一并舍弃。所得模型保留了 $epsilon$、$eta epsilon$ 和 $epsilon^2$ 量级的项，它在 $eta$ 的首阶精度下描述小信号声波，更重要的是，预期它能同时考虑非线性和耗散对弱非线性三维声波的联合效应。为便于实施和讨论这一量级方案，我们引入一个表征 $epsilon$ 和 $eta$ 两者微小性的通用小参数 $tilde(epsilon)$。本章余下部分的主要目标是推导在热黏性边界层之外、精确到 $tilde(epsilon)^2$ 阶的模型方程。

=== 3.4.2 二阶近似

首先将 $rho = rho_0 + rho'$ 代入式（3.1），把 $O(tilde(epsilon))$ 项收集到左端，$O(tilde(epsilon)^2)$ 项收集到右端：

#eqn("3.30")[$ (partial rho')/(partial t) + rho_0 nabla dot bold(u) = -rho' nabla dot bold(u) - bold(u) dot nabla rho' $]

式（3.30）仍是精确的。在式（3.2）中，引入矢量恒等式

$ nabla(nabla dot bold(u)) = nabla^2 bold(u) + nabla times nabla times bold(u) $

以及在 $D bold(u)/D t$ 中引入

$ (bold(u) dot nabla) bold(u) = 1/2 nabla u^2 - bold(u) times nabla times bold(u), $

其中 $u^2 = bold(u) dot bold(u)$。令 $P = P_0 + p$，舍弃 $O(tilde(epsilon)^3)$ 项，再次把 $O(tilde(epsilon))$ 和 $O(tilde(epsilon)^2)$ 项分别收集到左端和右端，得到

#eqn("3.31")[$ rho_0 (partial bold(u))/(partial t) + nabla p = (mu_B + 4/3 mu) nabla^2 bold(u) - 1/2 rho_0 nabla u^2 - rho' (partial bold(u))/(partial t) + (mu_B + 1/3 mu) nabla times nabla times bold(u) + rho_0 bold(u) times nabla times bold(u) $]

现在考虑右端的第四项和第五项。用线性理论近似这两项中的涡量场#footnote[对于声流计算，这样做并不成立——见式（3.32）之后的评注。]，由式（3.27）可得 $nabla times bold(u) arrow nabla times bold(u)_("vor")$。于是式（3.28）的第一式表明，式（3.31）右端的第四项和第五项随离开边界呈指数衰减，最终与相应的第一项和第二项相比变得很小，而后两者由声学模式的贡献主导。为确定这发生在何处，令 $l_("vor")$ 和 $k^(-1)$ 分别表征涡量模式和声学模式的长度尺度，且 $k l_("vor") l t.l t 1$，并定义 $E = e^(-x/l_("vor"))$。考虑到式（3.28）和（3.29），可以发现第四项相对于第一项的大小为 $frac(|nabla times nabla times bold(u)_("vor")|, |nabla^2 bold(u)_("ac")|) tilde E/eta$，第五项相对于第二项的大小为 $frac(|bold(u)_("ac") times nabla times bold(u)_("vor")|, |nabla u_("ac")^2|) tilde E/eta^(1/2)$。因此，当 $E/eta l t.l t 1$ 时，第四项和第五项均可舍弃——例如，当 $eta tilde 10^(-6)$ 时，$x/l_("vor") g t 20$ 即满足条件。以下我们假定 $E/eta l t.l t 1$，这使我们能把式（3.31）写成

#eqn("3.32")[$ rho_0 (partial bold(u))/(partial t) + nabla p = (mu_B + 4/3 mu) nabla^2 bold(u) - 1/2 rho_0 nabla u^2 - rho' (partial bold(u))/(partial t) $]

然而要注意，为得到这一形式的动量方程而被舍弃的涡量项，对于分析声流是必不可少的，声流是一种此处不予考虑的二阶现象。更多细节见第 7 章以及 Naze Tjøtta 和 Tjøtta (1990) 的讨论。

接下来考虑熵方程即式（3.3）的近似。式（3.3）右端出现的系数 $kappa$、$mu_B$ 和 $mu$ 表明，作为声场副产物而产生的熵扰动 $s'$ 是 $O(tilde(epsilon)^2)$ 的。更仔细的考察表明，这只有在远离固体边界处才成立，因为在这类边界处，线性理论给出 $|T_("ent")|  tilde.op  |T_("ac")|$（Pierce, 1989），因而 $s'$ 是 $O(epsilon)$ 的。按照与导出式（3.32）类似的步骤，可以证明，当 $E/eta l t.l t 1$（此时 $E = e^(-x/l)$，且 $l tilde l_("vor") tilde l_("ent")$ 表征热黏性边界层厚度）时，式（3.3）的右端由线性声学模式项 $kappa nabla^2 T_("ac")$ 主导。因此，对于远离固体边界的声场，我们得到（精确到 $tilde(epsilon)$ 的二阶项）

#eqn("3.33")[$ rho_0 T_0 (partial s')/(partial t) = kappa nabla^2 T' $]

作为合适的熵方程。最后，将状态方程即式（3.4）在平衡态 $(rho_0, s_0)$ 附近作泰勒展开，并忽略 $O(tilde(epsilon)^3)$ 项，得到

#eqn("3.34")[$ p = c_0^2 rho' + (c_0^2)/(rho_0) B/(2A) rho'^2 + ((partial P)/(partial s))_(rho,0) s' , $]

其中 $B/A = (rho_0/c_0^2)(partial^2 P/partial rho^2)_(s,0)$ 是非线性参数［式（2.6）］。式（3.30）和（3.32）–（3.34）是本节的主要结果。它们表示完整运动方程和状态方程即式（3.1）–（3.4）的相容的 $O(tilde(epsilon)^2)$ 近似。更具体地说，它们使我们能够为非反应性、弱热黏性流体（$eta l t.l t 1$）建立线性声波方程的相容二阶修正。其适用范围 $E/eta l t.l t 1$ 排除了固体表面附近的热黏性边界层。

== 3.5 二阶波动方程

为了把式（3.30）和（3.32）–（3.34）合并成单个波动方程而对其作进一步处理，需要反复应用我们量级方案的如下推论：$O(tilde(epsilon))$ 的声学模式关系式可以代入任何 $O(tilde(epsilon)^2)$ 的项中，因为由此产生的误差是 $O(tilde(epsilon)^3)$ 的。例如，式（3.30）右端的第一项可以改写如下：

#eqn("3.35")[$ -rho' nabla dot bold(u) = - p/(c_0^2) (-1/(rho_0) (partial rho')/(partial t)) = p/(rho_0 c_0^4) (partial p)/(partial t) , $]

其中等号表示在 $O(tilde(epsilon)^2)$ 精度下相等。对式（3.30）和（3.32）分别应用这一步骤，得到（Aanonsen et al., 1984）

#eqn("3.36")[$ (partial rho')/(partial t) + rho_0 nabla dot bold(u) = 1/(rho_0 c_0^4) (partial p^2)/(partial t) + 1/(c_0^2) (partial L)/(partial t) , $]

#eqn("3.37")[$ rho_0 (partial bold(u))/(partial t) + nabla p = - 1/(rho_0 c_0^2) (mu_B + 4/3 mu) nabla (partial p)/(partial t) - nabla cal(L), $]

其中

#eqn("3.38")[$ cal(L) = 1/2 rho_0 u^2 - p^2/(2 rho_0 c_0^2) $]

是二阶拉格朗日密度。有趣的是，对于平面行波（由于在一阶近似下 $p = rho_0 c_0 u$），有 $cal(L) = 0$，此时动量方程即式（3.37）是线性的，因此在这类声场中对有限振幅效应在 $O(tilde(epsilon)^2)$ 阶上没有贡献（Hamilton and Blackstock, 1990）。

现在按如下方式联立式（3.33）和式（3.34）：利用 $O(tilde(epsilon))$ 阶关系 $nabla^2 T = c_0^(-2) (partial^2 T)/(partial t^2)$（即无损耗线性波动方程），以便对式（3.33）作时间积分，从而在式（3.34）中用 $T$ 消去 $s$。为消去温度，写出 $T = T(rho, s)$，并利用 $O(tilde(epsilon))$ 阶展开 $T = (partial T / partial rho)_(s,0) rho$，再经过进一步的 $O(tilde(epsilon))$ 阶代换后得到

#eqn("3.39")[$ rho = p/c_0^2 - 1/(rho_0 c_0^4) B/(2A) p^2 - kappa/(rho_0 c_0^6 T_0) (partial T)/(partial rho)_(s,0) (partial P)/(partial s)_(rho,0) (partial p)/(partial t). $]

利用热力学关系 $(partial P / partial s)_rho = rho^2 (partial T / partial rho)_s$ 和 $(partial T / partial rho)_s^2 = R T c^2 / (c_v c_p rho^2)$，其中 $R = c_p - c_v$，可将式（3.39）中的第三项改写（参见例如 Fetter and Walecka, 1980），得到

#eqn("3.40")[$ rho = p/c_0^2 - 1/(rho_0 c_0^4) B/(2A) p^2 - kappa/(rho_0 c_0^4) (1/c_v - 1/c_p) (partial p)/(partial t). $]

对于理想气体，可利用式（3.5）以及 $P = R rho T$ 证明 $(partial T / partial rho)_(s,0) = R T_0 / (c_v rho_0)$ 和 $(partial P / partial s)_(rho,0) = rho_0 c_0^2 / c_p$，将其代入式（3.39）同样得到式（3.40）。

为得到所需的二阶波动方程，用式（3.37）的散度减去式（3.36）的时间导数，用式（3.40）消去 $rho$，并将 $O(tilde(epsilon))$ 阶关系 $nabla^2 p = c_0^(-2) (partial^2 p)/(partial t^2)$ 代入黏性项，得到（Aanonsen et al., 1984）

#eqn("3.41")[$ square p + delta/c_0^4 (partial^3 p)/(partial t^3) = - beta/(rho_0 c_0^4) (partial^2 p^2)/(partial t^2) - (nabla^2 + 1/c_0^2 (partial^2)/(partial t^2)) cal(L), $]

其中 $square = nabla^2 - c_0^(-2) (partial^2 / partial t^2)$ 是达朗贝尔算子，$beta = 1 + B/2A$ 是非线性系数，$delta$ 是声扩散率（Lighthill, 1978）：

#eqn("3.42")[$ delta = 1/rho_0 (4/3 mu + mu_B) + kappa/rho_0 (1/c_v - 1/c_p) = nu (4/3 + mu_B/mu + (gamma-1)/P r), $]

其中 $nu = mu / rho_0$ 是运动黏度。$mu_B / mu$ 的典型值为：环境温度下空气为 0.6（反映转动弛豫），0–60 °C 的水为 3.0–2.7（Pierce, 1989）。热传导项 $(gamma-1)/P r$ 对气体通常比对液体更为显著。#footnote[对于不同流体的混合物，$delta$ 还包含由组元分子扩散引起的贡献，该贡献可并入式（3.42）中的 $mu_B$。在空气中，扩散约占总 $delta$ 值的 0.5%。]

式（3.41）是弱热黏性流体（$eta tilde(epsilon) 1$）中声压的一致的 $O(tilde(epsilon)^2)$ 阶波动方程，在可能存在的薄热黏性边界层之外均有效。它描述了非线性过程与耗散过程在三维声传播中的相互作用。波场不必是行波。式（3.41）的其他形式（但为无损耗形式）由 Eckart (1948) 和 Westervelt (1957) 导出。注意，若假设形如 $exp[j(omega t - chi x)]$ 的平面波解，则由式（3.41）可得小信号衰减系数 $alpha(omega) = -Im chi$。特征波数求得为 $k(1 - j delta omega / c_0^2)^(1/2)$，其中 $k = omega / c_0$，二项式展开给出当 $alpha tilde(epsilon) k$ 时 $alpha approx delta omega^2 / 2 c_0^3$。

== 3.6 Westervelt 方程

Westervelt (1963) 方程由式（3.41）舍去含 $cal(L)$ 的项得到。前面已指出，对于行进平面波，在 $O(tilde(epsilon)^2)$ 阶上有 $cal(L) = 0$。然而一般而言，省略拉格朗日密度的合理性基于累积非线性效应与局部非线性效应之间的区别（Aanonsen et al., 1984）。首先注意，在 $O(tilde(epsilon)^2)$ 阶上，式（3.38）可用速度势改写为 $cal(L) = 1/4 rho_0 square phi^2$，其中利用了式（3.21）的一阶关系 $p = -rho_0 (partial phi)/(partial t)$。因此式（3.41）可改写为

#eqn("3.43")[$ square p + rho_0/4 (nabla^2 + 1/c_0^2 (partial^2)/(partial t^2)) phi^2 + delta/c_0^4 (partial^3 p)/(partial t^3) = - beta/(rho_0 c_0^4) (partial^2 p^2)/(partial t^2). $]

现在引入辅助变量 $tilde(p)$，定义为

#eqn("3.44")[$ tilde(p) = p + rho_0/4 (nabla^2 + 1/c_0^2 (partial^2)/(partial t^2)) phi^2, $]

并从式（3.43）中消去 $p$，忽略 $O(tilde(epsilon)^3)$ 阶项，得到

#eqn("3.45")[$ square tilde(p) + delta/c_0^4 (partial^3 tilde(p))/(partial t^3) = - beta/(rho_0 c_0^4) (partial^2 tilde(p)^2)/(partial t^2). $]

由式（3.44）和式（3.45）定义的方程组在 $O(tilde(epsilon)^2)$ 阶上与式（3.41）一致。Westervelt 方程因此相当于假设 $tilde(p) approx p$：

#eqn("3.46")[$ square p + delta/c_0^4 (partial^3 p)/(partial t^3) = - beta/(rho_0 c_0^4) (partial^2 p^2)/(partial t^2). $]

Westervelt 方程即式（3.46）的有效性取决于近似 $tilde(p) approx p$ 成立的程度。#footnote[Westervelt (1963) 得到的方程实际上是式（3.46）的无损耗形式。我们还注意到，Morse 和 Ingard (1968) 独立地得到了式（3.44）和式（3.45）的无损耗形式，他们使用了等价的 $O(epsilon^2)$ 阶关系 $tilde(p) = p + 1/2 rho_0 u^2 + p^2 / 2 rho_0 c_0^2 + (rho_0 c_0^2)^(-1) integral ((partial p)/(partial t))_p dif t$ 来代替式（3.44）。]

为评估这一近似，注意在 $O(tilde(epsilon)^2)$ 阶上，式（3.41）关于压强 $p$ 的解可以这样求得：先解式（3.45）得到 $tilde(p)$，再由式（3.44）恢复 $p$ 的解（Naze Tjøtta and Tjøtta, 1987）。所求的解 $p$ 与辅助解 $tilde(p)$（即 Westervelt 方程的解）之差是 $phi^2$ 的一个函数，该函数只依赖于所关注点处声场的局部性质。因此，所有累积非线性效应必然与式（3.45）右端的项相关联。右端项可视为一个源函数，对应于由声波自身产生的虚拟源的空间分布。这些虚拟源对声波的累积效应沿传播方向随距离不断积累。累积非线性效应产生图 4.1 所示的波形陡化，以及 4.2.4 节所述的谐频共振相互作用。

因此，当累积非线性效应主导局部非线性效应时，Westervelt 方程是完整二阶波动方程即式（3.41）的合适近似。困难在于知道何时可以忽略局部效应。由于忽略拉格朗日坐标与欧拉坐标之间的区别（例如，通过在静止表面上规定速度来线性化振动源条件）而产生的误差，或由于使用线性理论将解或模型方程从一个声场变量变换到另一个声场变量（例如，对行进平面波使用阻抗关系 $p = rho_0 c_0 u$）而产生的误差，都是非累积性的（Blackstock, 1962；另见 4.2.3 节）。一旦传播距离远大于一个波长，与波形畸变的累积效应相比，这些误差就变得微不足道。同样的道理也适用于忽略 $p$ 与 $tilde(p)$ 边界条件之间的区别。一般而言，除距源一个波长以内的区域外，对于涉及行进准平面波的问题（如指向性声束），局部效应可以忽略。局部效应可能重要的情形是复合波场，例如驻波、非平面波导中的导波等。

模式（5.3.1 节），以及相交声束中声与声的散射（Naze Tjøtta and Tjøtta, 1988）。辐射压强是第 6 章的主题，它是局域效应的另一个例子。

== 3.7 Burgers 方程

Burgers 方程是描述非线性和损耗对平面行波传播联合效应的最简单模型。我们的推导从 Westervelt 方程（式（3.46））的一维形式开始：

#eqn("3.47")[$ (partial^2)/(partial x^2) - 1/c_0^2 (partial^2)/(partial t^2) p + delta/c_0^4 (partial^3 p)/(partial t^3) = -beta/(rho_0 c_0^4) (partial^2 p^2)/(partial t^2) . $]

通过考察两种极限情形下平面行波的近似解，可以得出简化式（3.47）的方法：第一种情形无耗散，第二种情形无非线性。对于第一种情形，我们使用 3.3.1 节中给出的 $u$ 的边值解。将 $u = p/rho_0 c_0$ 代入式（3.19）的第二式，即得以声压表示的表达式：

#eqn("3.48")[$ p = f [tau + (beta p / rho_0 c_0^3) x] , $]

其中引入了延迟时间 $tau = t - x/c_0$。对于第二种情形，我们在此重复 3.5 节末尾得到的线性解：

#eqn("3.49")[$ p = p_0 exp[j omega tau - (delta omega^2 / 2 c_0^3) x] . $]

在式（3.48）和式（3.49）中，$x$ 的系数均为 $O(tilde(epsilon))$ 量级。因此每个解都表现出如下函数形式：

#eqn("3.50")[$ p = p(x_1, tau), quad x_1 = tilde(epsilon) x, quad tau = t - x/c_0 . $]

式（3.50）的含义是：在延迟时间参考系中（即对于以速度 $c_0$ 运动的参考系中的观察者而言），非线性和吸收各自只产生随距离的缓慢变化。此外，每种效应引起的变化的相对量级相同，即均为 $O(tilde(epsilon))$。因此我们预期，非线性与吸收的联合效应将引入同一量级的变化。坐标 $x_1$ 称为对应于延迟时间参考系 $tau$ 的慢尺度。

为了推导一个同时计及吸收和非线性的简化行波方程，我们首先把式（3.47）改写到新坐标系 $(x_1, tau)$ 中。偏导数的变换为

#eqn("3.51")[$ (partial/(partial x))_t = tilde(epsilon) (partial/(partial x_1))_tau - 1/c_0 (partial/(partial tau))_(x_1), quad (partial/(partial t))_x = (partial/(partial tau))_(x_1) , $]

将其代入式（3.47）得

#eqn("3.52")[$ tilde(epsilon)^2 (partial^2 p)/(partial x_1^2) - tilde(epsilon) 2/c_0 (partial^2 p)/(partial x_1 partial tau) + delta/c_0^4 (partial^3 p)/(partial tau^3) = -beta/(rho_0 c_0^4) (partial^2 p^2)/(partial tau^2) . $]

式（3.52）中的第一项为 $O(tilde(epsilon)^3)$ 量级，因此被舍弃。对其余各项关于 $tau$ 积分（认识到积分所得的位置函数在无声时必须消失，因而必处处为零），并将所得方程乘以 $-1/2 c_0$，得

#eqn("3.53")[$ tilde(epsilon) (partial p)/(partial x_1) - delta/(2 c_0^3) (partial^2 p)/(partial tau^2) = beta/(2 rho_0 c_0^3) (partial p^2)/(partial tau) . $]

式（3.53）中的三项——损耗项、非线性项以及随距离的变化率——均属同一量级。式（3.53）就是在坐标系 $(x_1, tau)$ 中所要求的 $O(tilde(epsilon)^2)$ 方程。

注意 $tilde(epsilon)$ 只是一个排序参数，现在我们用物理坐标 $x$ 代替 $x_1$，从而将其从式（3.53）中消去。这通过把 $tilde(epsilon)(partial/partial x_1)$ 替换为 $partial/partial x$（但保留 $tau$）来实现：

#eqn("3.54")[$ (partial p)/(partial x) - delta/(2 c_0^3) (partial^2 p)/(partial tau^2) = (beta p)/(rho_0 c_0^3) (partial p)/(partial tau) . $]

式（3.54）就是 Burgers 方程，#footnote[Burgers（1948）得到的方程为 $v_t + 2 v v_y = nu v_(y y)$（下标表示偏导数），其中 $nu$ 是黏性系数，$v$ 是与横截面坐标为 $y$ 的管道中湍流相关联的速度。]它是研究耗散与非线性对平面行波联合效应的最广泛使用的模型方程。注意，式（3.48）是式（3.54）在 $delta = 0$ 时的解，而式（3.49）是 $beta = 0$ 时的解。Burgers 方程在声学领域的历史将在 4.5.1 节中评述。这里我们只提请注意两项里程碑式的推导：Mendousse（1953）对黏性流体的推导和 Lighthill（1956）对热黏性气体的推导。

== 3.8 广义 Burgers 方程

广义 Burgers 方程是式（3.54）的推广，它计及行进球面波或柱面波的发散（或会聚），并且在平面波情形下退化为式（3.54）。我们这样开始推导：把 Westervelt 方程（式（3.46））写成如下形式：

#eqn("3.55")[$ (partial^2)/(partial r^2) + 2m/r (partial)/(partial r) - 1/c_0^2 (partial^2)/(partial t^2) p + delta/c_0^4 (partial^3 p)/(partial t^3) = -beta/(rho_0 c_0^4) (partial^2 p^2)/(partial t^2) , $]

其中拉普拉斯算子用波场的径向坐标 $r$ 表示，$m = 0$、$1/2$ 或 $1$ 分别对应平面波、柱面波或球面波。假定场只依赖于 $r$ 和 $t$。对于平面波，把 $r$ 换成 $x$，即恢复式（3.47）。

回顾一下，由式（3.41）中的 $L$ 所计及的局域非线性效应并未包含在式（3.55）中。我们再次指出，在 $O(tilde(epsilon)^2)$ 量级上，对于行进平面波有 $L = 0$，此时在 $O(tilde(epsilon))$ 量级上 $p = plus.minus rho_0 c_0 u$（$plus.minus$ 号同时计及出射波和入射波）。由线性理论可知，在相同量级下，时间谐和的球面波和柱面波中的声压与质点速度在 $k r >> 1$ 时也满足 $p = plus.minus rho_0 c_0 u$。因此，对于衰减较弱（$alpha << k$）、且满足 $k r_0 >> 1$ 的球面波和柱面波中的最低阶非线性效应，式（3.55）是合适的模型，其中 $r_0$ 是源（或起始）半径，$k$ 是波中最低的有效频率分量所对应的波数。注意，式（3.55）上的限制 $k r_0 >> 1$ 可以换成 $r_0 > lambda$，即源半径必须大于辐射声的最大波长。对于发散波，这一限制在实践中通常很弱，因为小于一个波长的源效率较低，因而不太可能辐射有限振幅声。反之，在会聚波场中，式（3.55）不能用于距焦点约一个波长以内的区域。

基于上述讨论，寻求具有与平面波情形式（3.50）相类似的函数形式的解是合理的：

#eqn("3.56")[$ p = p(r_1, tau), quad r_1 = tilde(epsilon) r, quad tau = t minus.plus (r - r_0)/c_0 . $]

当存在符号选择时（如延迟时间中），我们的符号约定是：发散（出射）波取上面的符号，会聚（入射）波取下面的符号。引入常数 $r_0/c_0$ 是为了方便，使得在源处 $r = r_0$ 时 $tau = t$。从 $(r, t)$ 到 $(r_1, tau)$ 的坐标变换与平面波情形类似，在舍弃 $O(tilde(epsilon)^3)$ 项、只保留 $O(tilde(epsilon)^2)$ 项之后，式（3.55）变为

$ tilde(epsilon)/2 c_0 (partial^2 p)/(partial r_1 partial tau) minus.plus tilde(epsilon)/2 m/(c_0 r_1) (partial p)/(partial tau) + delta/c_0^4 (partial^3 p)/(partial tau^3) = - beta/(rho_0 c_0^4) (partial^2 p^2)/(partial tau^2). $ #eqn("3.57")[$ tilde(epsilon)/2 c_0 (partial^2 p)/(partial r_1 partial tau) minus.plus tilde(epsilon)/2 m/(c_0 r_1) (partial p)/(partial tau) + delta/c_0^4 (partial^3 p)/(partial tau^3) = - beta/(rho_0 c_0^4) (partial^2 p^2)/(partial tau^2). $]

对 $ tau $ 积分，乘以 $plus.minus 1/(2 c_0)$，并将坐标从 $(r_1, tau)$ 变换到 $(r, tau)$，得到

#eqn("3.58")[$ (partial p)/(partial r) + m/r p minus.plus delta/(2 c_0^3) (partial^2 p)/(partial tau^2) = plus.minus beta p/(rho_0 c_0^3) (partial p)/(partial tau). $]

式（3.58）是广义 Burgers 方程，当 $m = 0$ 时它退化为式（3.54）（此时取 $r = x$ 且 $r_0 = 0$）。式（3.58）最初由 Khokhlov 及其合作者导出（Naugol'nykh et al., 1963; Khokhlov et al., 1964），而无损流体情形下式（3.58）的一般形式由 Blackstock（1964）发展。利用关系式 $p = plus.minus rho_0 c_0 u$ 可将式（3.58）改写为用质点速度表示的形式，因为在 $(r_1, tau)$ 坐标系中，由式（3.37）可得 $p = plus.minus rho_0 c_0 u + O(tilde(epsilon)^2)$，而更高阶的项将在式（3.57）中以三阶形式出现。

最后我们指出，式（3.58）还可以进一步推广，以描述横截面积 $A(x)$ 变化的窄管道中行波的传播，其中 $x$ 是沿管道的距离。假设管道直径 $D$ 足够小（$k D < 1$），且面积在波长尺度上变化足够缓慢（$k^(-1) |A' / A| < 1$，其中 $A' = d A / d x$），从而可以采用一维传播模型。我们还忽略耗散。此时连续性方程变为（Landau and Lifshitz, 1987）

#eqn("3.59")[$ (partial rho)/(partial t) + (partial (rho u))/(partial x) + (A')/A rho u = 0, $]

而动量方程和状态方程保持不变。无损传播的假设要求 $l / D$ 为比 $epsilon$ 更低阶的小量，其中 $l$ 表示式（3.29）中定义的热黏性边界层厚度。现在取 $k^(-1) A' / A = O(epsilon)$，并像前面那样引入慢尺度，取 $tau = t minus.plus (x - x_0) / c_0$，即可得到如下行波方程：

#eqn("3.60")[$ (partial p)/(partial x) + (A')/(2 A) p = plus.minus beta p/(rho_0 c_0^3) (partial p)/(partial tau). $]

这里 $A' / 2 A$ 推广了式（3.58）中的因子 $m / r$，其中 $x$ 取代了径向坐标 $r$（当 $A prop x^(2 m)$ 时，$A' / 2 A = m / x$）。式（3.60）与描述沿射线非线性传播的式（12.58）有相似之处。此外，它还可以改写为（Blackstock, 1972）

#eqn("3.61")[$ (partial q)/(partial z) = beta q/(rho_0 c_0^3) (partial q)/(partial tau), quad q = (A / A_0)^(1/2) p, quad z = plus.minus integral_(x_0)^x (A_0 / A)^(1/2) d x, $]

且 $A_0 = A(x_0)$。将式（3.61）的第一式与原始 Burgers 方程即式（3.54）比较，可以看到后者的无损平面波解可以经过变换后应用于变截面管道（见 4.6.1 节）。

== 3.9 KZK 方程

KZK（Khokhlov–Zabolotskaya–Kuznetsov）方程是 Burgers 方程的扩展，它同时考虑了指向性声束中衍射、吸收和非线性的联合效应。式（3.58）的推导为我们提供了如何选取合适慢尺度的启示。设 $z$ 表示沿传播方向的波束名义轴，$(x, y)$ 为垂直于该轴的坐标。对声源作如下假设：声源定义在平面 $z = 0$ 内，其特征半径为 $a$，且其辐射频率满足关系 $k a > 1$。最后这一假设保证波束具有较好的指向性。由于假设波束具有指向性，声场局域在 $z$ 轴附近，波前是准平面的。

指向性声束的线性理论揭示了近场区和远场区的存在，远场大致从 Rayleigh 距离 $1/2 k a^2$ 处开始，该距离从声源沿波束轴量取（见 8.3 节）。近场的特征是波前近似为平面，而远场的特征是波前为球面［注意在远场中关系式 $k z > 1$ 得到满足，因为那里 $z > 1/2 k a^2$，从而 $k z > 1/2 (k a)^2 > 1$］。与式（3.58）的推导一致，沿传播方向的慢尺度的合理选择是 $(z_1, tau)$，其中 $z_1 = tilde(epsilon) z$ 且 $tau = t - z / c_0$。垂直于 $z$ 轴的坐标的合适尺度则不那么明显。我们施加如下规定：与吸收和非线性的效应一样，衍射的效应也必须出现在 $O(tilde(epsilon)^2)$ 阶，使得这三种效应在同一阶上都有贡献。我们将通过代入来证明，下列关系定义了满足这一规定的慢尺度：

#eqn("3.62")[$ p = p(x_1, y_1, z_1, tau), quad (x_1, y_1, z_1) = (tilde(epsilon)^(1/2) x, tilde(epsilon)^(1/2) y, tilde(epsilon) z), quad tau = t - z / c_0. $]

所设定的慢尺度表明，对于以速度 $c_0$ 沿 $z$ 方向运动的观察者（$tau = "const"$）而言，沿波束轴的空间变化被感知为比横跨波束的变化慢 $O(tilde(epsilon)^(1/2))$ 倍。事实上，在近场中，由衍射引起的沿波束轴变化的长度尺度是 Rayleigh 距离 $1/2 k a^2 = 1/2 (k a) a$，它大于横跨波束的长度尺度 $a$（因为 $k a > 1$）。这一推理的另一个推论是 $k a$ 为 $O(tilde(epsilon)^(-1/2))$。

现在我们在式（3.62）定义的慢尺度上写出 $O(tilde(epsilon)^2)$ 阶的式（3.46）。Laplacian 的变换给出

#eqn("3.63")[$ nabla^2 = epsilon tilde (partial^2)/(partial x_1^2) + (partial^2)/(partial y_1^2) + epsilon tilde^2 (partial^2)/(partial z_1^2) - epsilon tilde 2/c_0 (partial^2)/(partial z_1 partial tau) + 1/c_0^2 (partial^2)/(partial tau^2) $]

在舍去 $O(epsilon tilde^3)$ 项之后，式（3.46）变为

#eqn("3.64")[$ epsilon tilde (partial^2)/(partial x_1^2) + (partial^2)/(partial y_1^2) p - epsilon tilde 2/c_0 (partial^2 p)/(partial z_1 partial tau) + delta/(c_0^4) (partial^3 p)/(partial tau^3) = -beta/(rho_0 c_0^4) (partial^2 p^2)/(partial tau^2) $]

因此，式（3.64）证实了式（3.62）中引入的慢尺度所描述的衍射效应与耗散及非线性处于同一量级，即 $O(epsilon tilde^2)$ 量级。将式（3.64）从慢尺度 $(x_1, y_1, z_1)$ 变换回 $(x, y, z)$，得到

#eqn("3.65")[$ (partial^2 p)/(partial z partial tau) - c_0/2 nabla_p e r p^2 p - delta/(2 c_0^3) (partial^3 p)/(partial tau^3) = beta/(2 rho_0 c_0^3) (partial^2 p^2)/(partial tau^2) $]

其中 $nabla_p e r p^2 = (partial^2)/(partial x^2) + (partial^2)/(partial y^2)$ 是作用于垂直于声束轴线平面内的拉普拉斯算子。式（3.65）即 KZK 方程，它是描述定向声束中衍射、非线性与吸收联合效应的最广泛使用的模型方程（见第 8 章）。式（3.65）最初由 Zabolotskaya 和 Khokhlov（1969）针对 $delta = 0$ 的情形导出，随后 Kuznetsov（1971）在其中加入了损耗项。基于多尺度方法的后续推导由 Naze Tjøtta 和 Tjøtta（1981）给出。在无衍射（$nabla_p e r p^2 p = 0$）的情形下，式（3.65）退化为 Burgers 方程，即式（3.54）。

与 KZK 方程的使用相一致的阻抗关系可由式（3.37）得到。首先把质点速度矢量写成分量形式：$bold(u) = (bold(u)_p e r p, u_z)$，其中 $bold(u)_p e r p = (u_x, u_y)$。在式（3.62）的慢尺度下，式（3.37）的 $z$ 分量给出关系 $p = rho_0 c_0 u_z + O(epsilon tilde^2)$。因此，在基于 KZK 方程的分析中，用线性平面行波阻抗关系 $p = rho_0 c_0 u_z$ 在声压与质点速度的 $z$ 分量之间换算是自洽的。式（3.37）还表明，在慢尺度上 $bold(u)_p e r p$ 为 $O(epsilon tilde^(3/2))$，这说明质点运动主要沿 $z$ 方向，因为 $u_z$ 为 $O(epsilon tilde)$。这些结论与由准平面波构成的定向声束的概念是一致的。

最后我们指出，忽略式（3.63）右端第二项通常被称为抛物线近似，其原因在于：双曲型波动方程（在传播方向 $z$ 上有两个导数）被一个抛物型方程（在 $z$ 上只有一个导数）所近似。抛物线近似是一种高频极限，这可以通过考察 $O(epsilon)$ 方程 $nabla^2 p = 0$ 来说明。设辐射以角频率 $omega$ 进行且主要沿 $z$ 方向，并令 $p = q(x, y, z) e^(j omega tau)$，其中 $omega tau = omega t - k z$。抛物线近似对应于假设 $|(partial^2 q)/(partial z^2)| << 2k |(partial q)/(partial z)|$，即在高频下 $q$ 是 $z$ 的缓变函数。于是得到 $nabla^2 p = [j 2k (partial q / partial z) + nabla_p e r p^2 q] e^(j omega tau)$，在乘以 $-1/(2 c_0)$ 之后，即为式（3.65）中前两项的频域形式。

== 参考文献
- Aanonsen, S. I., Barkve, T., Naze Tjøtta, J., and Tjøtta, S. (1984). Distortion and harmonic generation in the nearfield of a finite amplitude sound beam. J. Acoust. Soc. Am. 75, 749–768.
- Blackstock, D. T. (1962). Propagation of plane sound waves of finite amplitude in nondissipative fluids. J. Acoust. Soc. Am. 34, 9–30.
- Blackstock, D. T. (1964). On plane, spherical, and cylindrical sound waves of finite amplitude in lossless fluids. J. Acoust. Soc. Am. 36, 217–219.
- Blackstock, D. T. (1972). Nonlinear acoustics (theoretical). In American Institute of Physics Handbook, 3rd ed. (McGraw-Hill, New York), Chapter 3n.
- Burgers, J. M. (1948). A mathematical model illustrating the theory of turbulence. In Advances in Applied Mechanics, Vol. 1, R. von Mises and T. von Kármán, eds. (Academic Press, New York), pp. 171–199.
- Eckart, C. (1948). Vortices and streams caused by sound waves. Phys. Rev. 73, 68–76.
- Fetter, A. L., and Walecka, J. D. (1980). Theoretical Mechanics of Particles and Continua (McGraw-Hill, New York), Sec. 62.
- Hamilton, M. F., and Blackstock, D. T. (1990). On the linearity of the momentum equation for progressive plane waves of finite amplitude. J. Acoust. Soc. Am. 88, 2025–2026.
- Khokhlov, R. V., Naugol'nykh, K. A., and Soluyan, S. I. (1964). Waves of moderate amplitudes in absorbing media. Acustica 14, 248–253.
- Kuznetsov, V. P. (1971). Equations of nonlinear acoustics. Sov. Phys. Acoust. 16, 467–470.
- Landau, L. D., and Lifshitz, E. M. (1987). Fluid Mechanics, 2nd ed. (Pergamon Press, New York).
- Lighthill, M. J. (1956). Viscosity effects in sound waves of finite amplitude. In Surveys in Mechanics, G. K. Batchelor and R. M. Davies, eds. (Cambridge University Press, Cambridge, England), pp. 250–351.
- Lighthill, M. J. (1978). Waves in Fluids (Cambridge University Press, Cambridge, England).
- Mendousse, J. S. (1953). Nonlinear dissipative distortion of progressive sound waves at moderate amplitudes. J. Acoust. Soc. Am. 25, 51–54.
- Morse, P. M., and Ingard, K. U. (1968). Theoretical Acoustics (McGraw-Hill, New York), Eqs. (14.4.16) and (14.4.17).
- Naugol'nykh, K. A., Soluyan, S. I., and Khokhlov, R. V. (1963). Spherical waves of finite amplitude in a viscous thermally conducting medium. Sov. Phys. Acoust. 9, 42–46.
- Naze Tjøtta, J., and Tjøtta, S. (1981). Nonlinear equations of acoustics, with application to parametric acoustic arrays. J. Acoust. Soc. Am. 69, 1644–1652.
- Naze Tjøtta, J., and Tjøtta, S. (1987). Interaction of sound waves. Part I: Basic equations and plane waves. J. Acoust. Soc. Am. 82, 1425–1428.
- Naze Tjøtta, J., and Tjøtta, S. (1988). Interaction of sound waves. Part III: Two real beams. J. Acoust. Soc. Am. 83, 487–495.
- Naze Tjøtta, J., and Tjøtta, S. (1990). Nonlinear equations of acoustics. In Frontiers of Nonlinear Acoustics: 12th ISNA, M. F. Hamilton and D. T. Blackstock, eds. (Elsevier, London), pp. 80–97.
- Pierce, A. D. (1989). Acoustics (Acoustical Society of America, New York).
- Poisson, S. D. (1808). Memoir on the theory of sound. J. l'école polytech. (Paris) 7, 319–392. See Secs. 24–25, pp. 364–370. English translation of Sections 23–25: Beyer, R. T. (1984). Nonlinear Acoustics in Fluids, Benchmark Papers in Acoustics, Vol. 18 (Van Nostrand Reinhold, New York), pp. 23–28.
- Riemann, B. (1860). The propagation of sound waves of finite amplitude. Abhandl. Ges. Wiss. Göttingen, Math.-physik. 8, 43–65 (1858–1859), reprinted in The Collected Works of Bernard

- Thompson, P. A. (1984). Compressible-Fluid Dynamics. Maple Press, New York.
- Westervelt, P. J. (1957). Scattering of sound by sound. J. Acoust. Soc. Am. 29, 199–203.
- Westervelt, P. J. (1963). Parametric acoustic array. J. Acoust. Soc. Am. 35, 535–537.
- Zabolotskaya, E. A., and Khokhlov, R. V. (1969). Quasi-plane waves in the nonlinear acoustics of confined beams. Sov. Phys. Acoust. 15, 35–40.

本章根据知识共享署名 4.0 国际许可协议（http://creativecommons.org/licenses/by/4.0/）的条款开放获取。该协议允许以任何媒介或格式使用、共享、改编、分发和复制本章，只要对原作者和来源给予适当的署名，提供知识共享许可协议的链接，并注明是否作了修改。

本章中的图像或其他第三方材料均包含在本章的知识共享许可协议中，除非在材料的署名说明中另有说明。如果材料未包含在本章的知识共享许可协议中，且您的预期用途不被法律法规允许或超出了允许的使用范围，您需要直接从版权持有者处获得许可。
