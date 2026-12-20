#import "template.typ": *
#import "figures/cetz_figs.typ": *
= 第6章 统一维数的严格反馈系统

高阶全驱系统的一个优点是，存在一个控制器，使得可以获得具有任意可配置特征结构的线性时不变（LTI）闭环系统。本章首先提出传统一阶严格反馈系统（SFS）的一种广义形式，并提出一种递推解，将广义严格反馈系统等价地转换为全驱系统模型。然后定义二阶及高阶严格反馈系统，并推导其等价的全驱系统模型。进一步表明，在某些常见条件下，将广义严格反馈系统转换为全驱系统模型的递推解可以重新整理为直接解析显式解。这种高阶系统方法比一阶系统方法更直接、更简单，因为它避免了先将这些二阶及高阶严格反馈系统转换为一阶系统以进行控制的过程。同时，与一阶系统方法不同，高阶系统方法最终可以产生线性时不变闭环系统。特别是，它比著名的反步法更有效，因为对于具有更多子系统的广义复杂严格反馈系统，由于更严重的“微分爆炸”问题，反步法可能根本不适用。给出了三个例子以展示该方法的效果。

== 6.1 严格反馈系统与反步法

=== 6.1.1 简要概述

复杂动态系统的镇定一直是控制系统理论中长期存在的难题（Krstic & Deng, 1998; Karafyllis & Jiang, 2011; Chen & Huang, 2015; Terrell, 2009; Lin & Antsaklis, 2009; Jiang & Astolfi, 2020）。著名的李雅普诺夫第二方法为镇定一个

© 作者 2026 G.-R. Duan, Fully Actuated System Approach, https://doi.org/10.1007/978-981-96-8395-6_6

#tabcap([表 6.1　Web of Science 中的检索结果])
#table(columns: 3, align: left+top, inset: 4pt, stroke: 0.45pt + rgb("#777777"), table.header([], [按标题], [按主题]),
  [严格反馈系统], [953], [3,025],
  [严格反馈系统], [971], [5,418],
  [反步法], [343], [15,774],
  [反步法], [35], [804],
  [反步设计], [914], [15,485],
  [反步设计], [54], [1,048],
  [总计], [3,270], [41,554]
)
#block(above: 0.25em)[#text(size: 8.8pt)[— 2024年10月]]

一般动力系统，但在复杂系统的控制应用中通常很难找到李雅普诺夫函数（Kalman & Bertram, 1960; LaSalle, 1960; Daafouz et al., 2002; Pukdeboon, 2011）。事实上，非线性控制领域的大多数研究者只关注某些特殊类型的系统。也许第一类可完美求解的系统是反馈可线性化系统，因为在反馈线性化设计中，闭环系统可以被化为线性且稳定的。也许被考虑的最大一类系统是严格反馈系统（SFS），这催生了显著的反步设计（见表 6.1）。此外，时变非线性系统和时滞系统也受到了广泛关注（Gao & Chen, 2007; Lakshmanan & Senthilkumar, 2011; Mazenc & Bliman, 2006; Zhang et al., 2019; Chen et al., 2022; Guo & Han, 2018; Hadj Taieb, 2022）。相对而言，具有状态和/或控制约束的非线性系统尚未获得如此多的关注，尽管它们也吸引了相当多的研究者（Gilbert & Tan, 1991; Mhaskar et al., 2006; Min et al., 2020）。在2021年之前，关于复杂非线性系统镇定的几乎所有结果都是在状态空间框架内获得的。

=== 6.1.2 严格反馈系统与全驱系统

用于控制系统分析和设计的状态空间方法在半个多世纪里一直绝对占据主导地位，然而人们发现，状态空间模型可能不是处理动力系统控制的最佳选择，尽管它们可能是状态解（响应分析）和观测（估计）的最佳选择[见 Duan (2020a, 2020b, 2020c, 2021a)]。相比之下，一类高阶全驱系统模型在许多非线性系统的控制中表现出更强的能力（Duan, 2020a, 2021a）。本章关注三类广义严格反馈系统的全驱系统模型的推导。

首先，更一般的非线性系统可以等价地转换为全驱系统的形式。事实上，已有研究表明，一般非线性系统在

如下仿射形式：

#eq0($ dot(x) = f \( x \) + g \( x \) u \, $)

其中 $x in bb(R)^n$ 和 $u in bb(R)^r$ 分别为状态向量和控制向量，在一定条件下可以转换为全驱系统的形式（Duan, 2020a, 2020b, 2020c）。最近，Duan (2021a) 研究了如下形式的更一般系统：

#eq0($ x^(\( m \)) = f \( x \, dot(x) \, dots.h.c \, x^(\( m - 1 \)) \) + G \( x \, dot(x) \, dots.h.c \, x^(\( m - 1 \)) \) u \, $)

其中 $m gt.eq 1$ 为某个整数，$x in bb(R)^n$ 和 $u in bb(R)^r$ 分别为状态向量和控制向量。研究表明，当 $n$ 是 $r \,$ 的倍数时，该系统在特定条件下也可以转化为一个类似的 $m$ 阶严格反馈形式（Duan, 2021a），并在 $m = 1$ 的情形下退化为通常的全驱系统形式。这些事实从理论层面表明，全驱系统是一类非常常见的非线性系统。

其次，严格反馈系统描述了许多实际非线性系统。这一事实已被大量应用所验证，包括但不限于电路系统（Khalil, 2002a）、摆系统（Khalil, 2002a; Jiang & Nijmeijer, 1997; Yang et al., 2004）、机器人系统（Khalil, 2002a; Marino & Tomei, 1995; Dawson et al., 1994; Ferrara & Giacomini, 2000; Yang et al., 2004）、导弹与卫星控制系统（Farrell et al., 2005; Kim et al., 2004; Sun et al., 2017）以及船舶鳍横摇稳定系统（Yang et al., 2004）。

第三，严格反馈系统可能构成了能够系统化设计镇定控制器的最大一类非线性系统。针对这类系统的一种非常典型的递归设计方法是卓越的反步法，该方法由一组研究者开创 [例如，Tsinias (1989), Tsinias (1991), Byrnes and Isidori (1989), Sontag and Sussmann (1988), Kokotovic and Sussmann (1989), Saberi et al. (1990)]。自 1990 年以来，使用改进反步法对严格反馈系统进行控制的研究急剧增加（Kokotovic & Arcak, 2001; Farrell et al., 2009; Tee & Ge, 2011; Huang et al., 2005; Hong & Jiang, 2006）。

== 6.2 一阶严格反馈系统

让我们考虑以下具有统一维数和参数向量 $zeta in bb(R)^m$ 的时变严格反馈系统：

#eqn("6.1", $ {dot(x)_1 = f_1 \( x_1 \, zeta \, t \) + G_1 \( x_1 \, zeta \, t \) x_2\
dot(x)_2 = f_2 \( x_(1 tilde.op 2) \, zeta \, t \) + G_2 \( x_(1 tilde.op 2) \, zeta \, t \) x_3\
quad #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) dots.v\
dot(x)_(n - 1) = f_(n - 1) \( x_(1 tilde.op n - 1) \, zeta \, t \) + G_(n - 1) \( x_(1 tilde.op n - 1) \, zeta \, t \) x_n\
dot(x)_n = f_n \( x_(1 tilde.op n) \, zeta \, t \) + G_n \( x_(1 tilde.op n) \, zeta \, t \) u \, $)

其中 $x_i in bb(R)^r$, $i = 1 \, 2 \, dots.h \, n \,$ 为状态向量，$u in bb(R)^r$ 为控制输入，$f_i \( x_(1 tilde.op i) \, zeta \, t \) in bb(R)^r$ 和 $G_i \( x_(1 tilde.op i) \, zeta \, t \) in bb(R)^(r times r)$，$i = 1 \, 2 \, dots.h \, n \,$ 分别为充分光滑的向量函数和矩阵函数。

作为对严格反馈系统的通常要求，我们作如下假设：

*假设 6.1* 对任意 $x_i in bb(R)^r \, #h(0em) i = 1 \, 2 \, dots.h \, n$，以及 $zeta in bb(R)^m$，有

#eqn("6.2", $ det G_i \( x_(1 tilde.op i) \, zeta \, t \) eq.not 0 \, thin forall t gt.eq 0 . $)

在某些高维情形下，上述假设 6.1 可能难以验证。建议在此类情形下考虑使用符号计算技术来提供帮助。

更具体地说，FASs(2.39) 或 (2.57) 中的 $f$ 和 $B$ 项最终通过使用 $f_i \( x_(1 tilde.op i) \)$ 和 $G_i \( x_(1 tilde.op i) \)$,$i = 1 \, 2 \, dots.h \, n .$ 的迭代公式得到。此外，类似结果的离散时间版本可在 Duan (2022f) 中找到，而结果向具有时变时滞的 SFSs 的推广可在 Duan (2023b, 2023c) 中找到。

*注 6.1* 已在 Duan (2021b) 中表明，SFS (6.1) 可以等价地转换为形式为 (2.39) 的单阶全局 FAS。这里我们给出这一结果。同时，我们指出，当 $x_i in bb(R)^r \, #h(0em) i = 1 \, 2 \, dots.h \, n$ 的维数不相等但递增时，Xu and Duan (2024)（离散时间情形另见 Xu (2023)）已表明，SFS (6.1) 可以等价地转换为形式为 (2.57) 的多阶全局 FAS。这样的结果将在下一章给出。

=== 6.2.1 递推解

对于这一广义形式 (6.1)，当 $r$ 和 $n$ 较大时，由于“微分爆炸”问题，一些现有控制方法（例如反步法）可能变得极其困难甚至无法应用。然而，如果我们能将其转换为 FAS 模型，则其控制问题就可以轻松方便地求解（Duan, 2020a）。

*定理 6.1* 设假设 6.1 满足，则在如下变换下

#eqn("6.3", $ {x_1 = z\
x_2 = G_1^(- 1) \( z \, zeta \, t \) \[ dot(z) - f_1 \( z \, zeta \, t \) \]\
x_(k + 1) = L_k^(- 1) \( z^(\( 0 tilde.op k - 1 \)) \, zeta \, t \) \[ z^(\( k \)) - h_k \( z^(\( 0 tilde.op k - 1 \)) \, zeta \, t \) \] \,\
quad quad quad quad quad quad quad quad k = 2 \, 3 \, dots.h \, n - 1 \, $)

广义 SFS (6.1) 可以转换为如下 FAS：

#eqn("6.4", $ z^(\( n \)) = h_n \( z^(\( 0 tilde.op n - 1 \)) \, zeta \, t \) + L_n \( z^(\( 0 tilde.op n - 1 \)) \, zeta \, t \) u \, $)

其中矩阵函数 $L_k \( z^(\( 0 tilde.op k - 1 \)) \, zeta \, t \)$ 和向量函数 $h_k \( z^(\( 0 tilde.op k - 1 \)) \, zeta \, t \)$ 由下式递推给出

#eqn("6.5", $ L_k \( z^(\( 0 tilde.op k - 1 \)) \, zeta \, t \) = L_(k - 1) \( z^(\( 0 tilde.op k - 2 \)) \, zeta \, t \) G_k \( x_(1 tilde.op k) \, zeta \, t \) \, $)

以及

#eqn("6.6", $ h_k \( z^(\( 0 tilde.op k - 1 \)) \, zeta \, t \) & = dot(h)_(k - 1) \( z^(\( 0 tilde.op k - 2 \)) \, zeta \, t \) + dot(L)_(k - 1) \( z^(\( 0 tilde.op k - 2 \)) \, zeta \, t \) x_k\
 &  & + L_(k - 1) \( z^(\( 0 tilde.op k - 2 \)) \, zeta \, t \) f_k \( x_(1 tilde.op k) \, zeta \, t \) \,\
 &  & #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) k = 1 \, 2 \, dots.h \, n \, $)

初始值为

#eqn("6.7", $ L_0 \( zeta \, t \) = I_r \, thin h_0 \( zeta \, t \) = 0 \, $)

其中在 (6.5)–(6.6) 中，$x_i \, #h(0em) i = 2 \, 3 \, dots.h \, n \,$ 及其导数均由变换 (6.3) 给出或确定。

关于该定理的证明，请参见附录 B。请注意，上述迭代 (6.5)–(6.7) 给出

#eq0($ h_1 (x_1 \, zeta \, t) = f_1 (x_1 \, zeta \, t) \, upright(" ") L_1 (x_1 \, zeta \, t) = G_1 (x_1 \, zeta \, t) . $)

*注 6.2* 假设 6.1 是一个全局假设；它要求 (6.2) 对 $x_i in bb(R)^r \, #h(0em) i = 1 \, 2 \, dots.h \, n$ 成立。可以考虑将该假设放宽为局部假设。如果该假设仅在某一集合 $Omega subset bb(R)^(n r)$ 上成立，则所推导的高阶系统 (6.4) 是在由变换 (6.3) 从 $Omega'$ 确定的某一集合 $Omega$ 上的 FAS 模型。

*注 6.3* 一旦获得 FAS 模型 (6.4)，系统的控制器便可简单地设计为 (Duan, 2020a, 2021a)

#eqn("6.8", $ {u = - L_n^(- 1) (A_(0 tilde.op n - 1) z^(\( 0 tilde.op n - 1 \)) + u^(*))\
u^(*) = h_n \( z^(\( 0 tilde.op n - 1 \)) \, zeta \, t \) - v \, $)

这给出如下 LTI 闭环系统：

#eq0($ z^(\( n \)) + A_(0 tilde.op n - 1) z^(\( 0 tilde.op n - 1 \)) = v \, $)

其中 $v$ 是某个外部信号，而 $A_(0 tilde.op n - 1)$ 是使 $Phi \( A_(0 tilde.op n - 1) \)$ 稳定的任意矩阵。求解矩阵 $A_(0 tilde.op n - 1)$ 的完整参数化方法在 Duan (2020a) 中给出 [另见 Duan (2021a) 中的命题 2]。

变换 (6.3) 的示意图见图 6.1。通过上述定理的证明（该证明在附录 B 中给出），我们可以观察到，变换 (6.3) 实际上是以下变换的逆变换 $(x_(1 tilde.op n) mapsto z^(\( 0 tilde.op n - 1 \)))$：

#figcetz(fig61(), [图 6.1　变换 (6.3) 的示意图])

#eqn("6.9", $ z^(\( 0 tilde.op n - 1 \)) = mat(delim: "[", x_1; h_1 (x_1 \, zeta \, t) + L_1 (x_1 \, zeta \, t) x_2; h_2 \( x_(1 tilde.op 2) \, zeta \, t \) + L_2 \( x_(1 tilde.op 2) \, zeta \, t \) x_3; dots.v; h_(n - 1) \( x_(1 tilde.op n - 1) \, zeta \, t \) + L_(n - 1) \( x_(1 tilde.op n - 1) \, zeta \, t \) x_n) \, $)

可紧凑地写为

#eq0($ z^(\( 0 tilde.op n - 1 \)) = f_(upright(e)) \( x_(1 tilde.op n - 1) \, zeta \, t \) + B_(upright(e)) \( x_(1 tilde.op n - 1) \, zeta \, t \) x_(1 tilde.op n) \, $)

其中

#eq0($ f_(upright(e)) \( x_(1 tilde.op n - 1) \, zeta \, t \) & = mat(delim: "[", 0; h_1 (x_1 \, zeta \, t); h_2 \( x_(1 tilde.op 2) \, zeta \, t \); dots.v; h_(n - 1) \( x_(1 tilde.op n - 1) \, zeta \, t \)) \,\
B_(upright(e)) \( x_(1 tilde.op n - 1) \, zeta \, t \) & = upright("diag") (I_r \, L_1 (x_1 \, zeta \, t) \, L_2 \( x_(1 tilde.op 2) \, zeta \, t \) \, dots.h.c \, L_(n - 1) \( x_(1 tilde.op n - 1) \, zeta \, t \)) . $)

显然，变换 (6.3) 或 (6.9) 是全局一一对应的。此外，从 (6.9) 可以清楚地看出，$x_(1 tilde.op n) = 0$ 蕴含 $z^(\( 0 tilde.op n - 1 \)) = 0 .$ 因此，变换 (6.3) 或 (6.9) 也保持原点不变。

=== 6.2.2 显式解

让我们再次考虑广义 SFS (6.1)，但施加如下条件：

条件 6.1 系数矩阵 $G_i \( x_(1 tilde.op i) \, zeta \, t \) = G_i in bb(R)^(r times r)$，$i = 1 \, 2 \, dots.h \, n - 1 \,$ 被限制为常值非奇异矩阵，且

#eqn("6.10", $ det G_n \( x_(1 tilde.op n) \, zeta \, t \) eq.not 0 \, thin forall t gt.eq 0 $)

对任意 $x_k in bb(R)^r \, #h(0em) k = 1 \, 2 \, dots.h \, n$ 和 $zeta in bb(R)^m$ 成立。

利用上述条件和定理 6.1，我们可以导出以下结果，它为将 SFS (6.1) 转换为 FAS 模型的问题提供了直接的解析显式解。

*定理 6.2* 设条件 6.1 满足，则在如下变换下

#eqn("6.11", $ {x_1 = z\
x_2 = G_1^(- 1) \[ dot(z) - f_1 \( z \, zeta \, t \) \]\
x_(k + 1) = L_k^(- 1) \[ z^(\( k \)) - h_k \( z^(\( 0 tilde.op k - 1 \)) \, zeta \, t \) \] \,\
quad quad quad quad quad k = 2 \, 3 \, dots.h \, n - 1 \, $)

广义 SFS (6.1) 可以等价地变换为以下 FAS：

#eqn("6.12", $ z^(\( n \)) = h_n \( z^(\( 0 tilde.op n - 1 \)) \, zeta \, t \) + L_n \( z^(\( 0 tilde.op n - 1 \)) \, zeta \, t \) u \, $)

其中

#eqn("6.13", $ {L_k = G_1 G_2 dots.h.c G_k \, thin k = 1 \, 2 \, dots.h \, n - 1\
L_n \( z^(\( 0 tilde.op n - 1 \)) \, zeta \, t \) = L_(n - 1) G_n \( x_(1 tilde.op n) \, zeta \, t \) \, $)

且

#eqn("6.14", $ h_n \( z^(\( 0 tilde.op n - 1 \)) \, zeta \, t \) = L_(0 tilde.op n - 1) mat(delim: "[", f_1^(\( n - 1 \)) \( z \, zeta \, t \); f_2^(\( n - 2 \)) \( z \, x_2 \, zeta \, t \); dots.v; dot(f)_(n - 1) \( x_(1 tilde.op n - 1) \, zeta \, t \); f_n \( x_(1 tilde.op n) \, zeta \, t \)) \, $)

其中 $L_0 = I_r \,$，并且在 (6.13)–(6.14) 中，$x_k \, #h(0em) k = 2 \, 3 \, dots.h \, n \,$ 及其导数均由变换 (6.11) 给出或确定。

*证明* 根据 (6.5)，我们有

#eq0($ L_0 & = I_r \,\
L_1 & = L_0 G_1 = G_1 \,\
L_2 & = L_1 G_2 = G_1 G_2 \,\
 &  & dots.v\
L_k & = L_(k - 1) G_k = G_1 G_2 dots.h.c G_k . $)

因此，矩阵 $L_k \( z^(\( 0 tilde.op k - 1 \)) \, zeta \, t \)$ 可以通过以下递推给出

#eqn("6.15", $ L_k \( z^(\( 0 tilde.op k - 1 \)) \, zeta \, t \) & = L_(k - 1) \( z^(\( 0 tilde.op k - 2 \)) \, zeta \, t \) G_k \( x_(1 tilde.op k) \, zeta \, t \) \,\
 &  & #h(0em) #h(0em) med med med #h(0em) k = 1 \, 2 \, dots.h \, n \, $)

初始值为 $L_0 = I_r$。这显然等价于 (6.13)。

同时，利用 (6.6)，并考虑 $dot(L)_k = 0 \, k = 1 \, 2$$\, dots.h \,$$n - 1 \,$，我们可以写出 $h_k \( z^(\( 0 tilde.op k - 1 \)) \, zeta \, t \)$ 的递推公式为

#eqn("6.16", $ h_k \( z^(\( 0 tilde.op k - 1 \)) \, zeta \, t \) & = dot(h)_(k - 1) \( z^(\( 0 tilde.op k - 2 \)) \, zeta \, t \) + L_(k - 1) f_k \( x_(1 tilde.op k) \, zeta \, t \) \,\
 &  & #h(0em) med med med med #h(0em) #h(0em) k = 1 \, 2 \, dots.h \, n \, $)

初始值为 $h_0 \( zeta \, t \) = 0 .$ 因此，由上述公式，我们进一步有，

#eqn("6.17", $ h_1 \( z \, zeta \, t \) = f_1 \( z \, zeta \, t \) \, $)

#eq0($ h_2 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) & = dot(h)_1 \( z \, zeta \, t \) + L_1 f_2 \( x_(1 tilde.op 2) \, zeta \, t \)\
 & = [I_r quad quad L_1] mat(delim: "[", dot(f)_1 \( z \, zeta \, t \); f_2 \( x_(1 tilde.op 2) \, zeta \, t \)) \, $)

#eq0($ &  & h_3 \( z^(\( 0 tilde.op 2 \)) \, zeta \, t \)\
 & = dot(h)_2 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) + L_2 f_3 \( x_(1 tilde.op 3) \, zeta \, t \)\
 & = [I_r quad quad L_1] mat(delim: "[", dot.double(f)_1 \( z \, zeta \, t \); dot(f)_2 \( x_(1 tilde.op 2) \, zeta \, t \)) + L_2 f_3 \( x_(1 tilde.op 3) \, zeta \, t \)\
 & = L_(0 tilde.op 2) mat(delim: "[", dot.double(f)_1 \( z \, zeta \, t \); dot(f)_2 \( x_(1 tilde.op 2) \, zeta \, t \); f_3 \( x_(1 tilde.op 3) \, zeta \, t \)) . $)

继续这一过程，我们最终可以得到公式 (6.14)。注意到 (6.11) 可以很容易地得到，于是我们完成证明。

== 6.3 二阶严格反馈系统

拉格朗日方程和动量定理（矩）常用于物理系统的建模。因此，在此类应用中，所得到的子系统的模型是二阶的。为此，我们引入以下二阶严格反馈系统：

#eqn("6.18", $ {dot.double(x)_1 = f_1 \( x_1^(\( 0 tilde.op 1 \)) \, zeta \, t \) + G_1 \( x_1^(\( 0 tilde.op 1 \)) \, zeta \, t \) x_2\
dot.double(x)_2 = f_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \, zeta \, t \) + G_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \, zeta \, t \) x_3\
quad #h(0em) quad #h(0em) quad #h(0em) dots.v\
dot.double(x)_(n - 1) = f_(n - 1) \( x_(1 tilde.op n - 1)^(\( 0 tilde.op 1 \)) \, zeta \, t \) + G_(n - 1) \( x_(1 tilde.op n - 1)^(\( 0 tilde.op 1 \)) \, zeta \, t \) x_n\
dot.double(x)_n = f_n \( x_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \, zeta \, t \) + G_n \( x_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \, zeta \, t \) u \, $)

其中 $x_i in bb(R)^r$，$i = 1 \, 2 \, dots.h \, n \,$ 是状态向量，$u in bb(R)^r$ 是控制输入向量，$zeta in bb(R)^m$ 是参数向量；$f_i \( x_(1 tilde.op i)^(\( 0 tilde.op 1 \)) \, zeta \, t \) in bb(R)^r$，$i = 1 \, 2 \, dots.h \, n \,$ 是一组充分光滑的向量函数，$G_i \( x_(1 tilde.op i)^(\( 0 tilde.op 1 \)) \, zeta \, t \) in bb(R)^(r times r)$，$i = 1 \, 2 \, dots.h \, n \,$ 是一组充分光滑的矩阵函数，并且满足以下假设：

*假设 6.2* 对于任意 $x_i in bb(R)^r \, #h(0em) i = 1 \, 2 \, dots.h \, n$ 和 $zeta in bb(R)^m$，有

#eq0($ det G_i \( x_(1 tilde.op i)^(\( 0 tilde.op 1 \)) \, zeta \, t \) eq.not 0 \, forall t gt.eq 0 . $)

=== 6.3.1 递推解

与一阶情形类似，我们有以下结论。

*定理 6.3* 设假设 6.2 成立，则在以下变换下

#eqn("6.19", $ {x_1 = z\
x_2 = G_1^(- 1) \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) \[ dot.double(z) - f_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) \]\
x_(k + 1) = L_k^(- 1) \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta \, t \) \[ z^(\( 2 k \)) - h_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta \, t \) \] \,\
quad quad quad quad quad quad quad k = 2 \, 3 \, dots.h \, n - 1 \, $)

严格反馈系统 (6.18) 可以等价地转换为以下全驱系统：

#eqn("6.20", $ z^(\( 2 n \)) = h_n \( z^(\( 0 tilde.op 2 n - 1 \)) \, zeta \, t \) + L_n \( z^(\( 0 tilde.op 2 n - 1 \)) \, zeta \, t \) u \, $)

其中函数 $L_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta \, t \)$ 和 $h_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta \, t \)$ 由下式递推给出

#eqn("6.21", $ L_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta \, t \) & = L_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, zeta \, t \) G_k \( x_(1 tilde.op k)^(\( 0 tilde.op 1 \)) \, zeta \, t \) \,\
h_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta \, t \) & = dot.double(h)_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, zeta \, t \) + dot.double(L)_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, zeta \, t \) x_k\
 &  & + 2 dot(L)_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, zeta \, t \) dot(x)_k\
 &  & + L_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, zeta \, t \) f_k \( x_(1 tilde.op k)^(\( 0 tilde.op 1 \)) \, zeta \, t \) \,\
 &  & quad #h(0em) quad #h(0em) quad #h(0em) #h(0em) quad k = 1 \, 2 \, dots.h \, n \, $)

#eqn("6.22", $ L_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta \, t \) & = L_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, zeta \, t \) G_k \( x_(1 tilde.op k)^(\( 0 tilde.op 1 \)) \, zeta \, t \) \,\
h_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta \, t \) & = dot.double(h)_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, zeta \, t \) + dot.double(L)_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, zeta \, t \) x_k\
 &  & + 2 dot(L)_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, zeta \, t \) dot(x)_k\
 &  & + L_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, zeta \, t \) f_k \( x_(1 tilde.op k)^(\( 0 tilde.op 1 \)) \, zeta \, t \) \,\
 &  & quad #h(0em) quad #h(0em) quad #h(0em) #h(0em) quad k = 1 \, 2 \, dots.h \, n \, $)

初始值为

#eqn("6.23", $ L_0 \( zeta \, t \) = I_r \, thin h_0 \( zeta \, t \) = 0 \, $)

其中在 (6.21)–(6.22) 中，$x_i \, i = 2 \, 3 \, dots.h \, n \,$ 及其导数由变换 (6.19) 给出或确定。

该定理的证明请参见附录 B。

注意到，与注 6.2 和注 6.3 中所提及的类似事实在二阶情形下也成立。

严格反馈系统 (6.18) 显然具有以下伴随形式：

#eqn("6.24", $ {dot.double(x)_1 = f_1 \( x_1^(\( 0 tilde.op 1 \)) \, zeta \, t \) + G_1 \( x_1^(\( 0 tilde.op 1 \)) \, zeta \, t \) dot(x)_2\
dot.double(x)_2 = f_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \, zeta \, t \) + G_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \, zeta \, t \) dot(x)_3\
quad #h(0em) quad #h(0em) quad #h(0em) dots.v\
dot.double(x)_(n - 1) = f_(n - 1) \( x_(1 tilde.op n - 1)^(\( 0 tilde.op 1 \)) \, zeta \, t \) + G_(n - 1) \( x_(1 tilde.op n - 1)^(\( 0 tilde.op 1 \)) \, zeta \, t \) dot(x)_n\
dot.double(x)_n = f_n \( x_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \, zeta \, t \) + G_n \( x_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \, zeta \, t \) u . $)

按照相同步骤，上述 SFS (6.24) 也可以转换为 FAS 模型。我们指出，由于对于该伴随形式，每次更新仅需要每个子系统的一阶微分，因此推导过程甚至更简单。

=== 6.3.2 显式解

让我们再次考虑广义 SFS (6.18)，但施加以下条件：

条件 6.2 系数矩阵 $G_i \( x_(1 tilde.op i)^(\( 0 tilde.op 1 \)) \, zeta \, t \) = G_i in bb(R)^(r times r)$，$i = 1 \, 2 \, dots.h \, n - 1 \,$ 被限制为常数非奇异矩阵，且

#eqn("6.25", $ det G_n \( x_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \, zeta \, t \) eq.not 0 \, t gt.eq 0 $)

对任意 $x_k in bb(R)^r \, #h(0em) k = 1 \, 2 \, dots.h \, n$ 和 $zeta in bb(R)^m$ 成立。

类似地，利用上述条件和定理 6.3，我们可以得到以下结果，它为将二阶 SFS (6.18) 转换为 FAS 模型的问题提供了直接解析显式解（证明略）。

*定理 6.4* 设条件 6.2 满足，则在以下变换下

#eqn("6.26", $ {x_1 = z\
x_2 = G_1^(- 1) \[ dot.double(z) - f_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) \]\
x_(k + 1) = L_k^(- 1) \[ z^(\( 2 k \)) - h_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta \, t \) \] \,\
quad quad quad quad quad quad quad k = 2 \, 3 \, dots.h \, n - 1 \, $)

SFS (6.18) 可以等价变换为以下 FAS：

#eqn("6.27", $ z^(\( 2 n \)) = h_n \( z^(\( 0 tilde.op 2 n - 1 \)) \, zeta \, t \) + L_n \( z^(\( 0 tilde.op 2 n - 1 \)) \, zeta \, t \) u \, $)

其中

#eqn("6.28", $ {L_k = G_1 G_2 dots.h.c G_k \, thin k = 1 \, 2 \, dots.h \, n - 1\
L_n \( z^(\( 0 tilde.op 2 n - 1 \)) \, zeta \, t \) = L_(n - 1) G_n \( x_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \, zeta \, t \) \, $)

以及

#eqn("6.29", $ h_n \( z^(\( 0 tilde.op 2 n - 1 \)) \, zeta \, t \) = L_(0 tilde.op n - 1) mat(delim: "[", f_1^(\( 2 (n - 1) \)) \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \); f_2^(\( 2 \( n - 2 \) \)) \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \, zeta \, t \); dots.v; dot.double(f)_(n - 1) \( x_(1 tilde.op n - 1)^(\( 0 tilde.op 1 \)) \, zeta \, t \); f_n \( x_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \, zeta \, t \)) \, $)

其中 $L_0 = I_r \,$，且在 (6.28)–(6.29) 中，$x_k \,$$k = 2 \, 3 \, dots.h \, n \,$ 及其导数由变换 (6.26) 给出或确定。

对于最常遇到的 $n = 2 \,$ 情形，上述结果变为以下形式。

*推论 6.1* 若 $det G_1 eq.not 0 \,$，且对于 $x_1 \, x_2 in bb(R)^r$ 和 $zeta in bb(R)^m \,$，有

#eq0($ det G_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \, zeta \, t \) eq.not 0 \, $)

则在 $n = 2$ 的情形下，SFS (6.18) 可以变换为以下 FAS：

#eqn("6.30", $ z^(\( 4 \)) = h \( z^(\( 0 tilde.op 3 \)) \, zeta \, t \) + L \( z^(\( 0 tilde.op 3 \)) \, zeta \, t \) u \, $)

其中

#eqn("6.31", $ L \( z^(\( 0 tilde.op 3 \)) \, zeta \, t \) & = G_1 G_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \, zeta \, t \) \,\
h \( z^(\( 0 tilde.op 3 \)) \, zeta \, t \) & = [I_r thin thin thin G_1] mat(delim: "[", dot.double(f)_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \); f_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \, zeta \, t \)) \, $)

#eqn("6.32", $ L \( z^(\( 0 tilde.op 3 \)) \, zeta \, t \) & = G_1 G_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \, zeta \, t \) \,\
h \( z^(\( 0 tilde.op 3 \)) \, zeta \, t \) & = [I_r thin thin thin G_1] mat(delim: "[", dot.double(f)_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \); f_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \, zeta \, t \)) \, $)

其中 $L_0 = I_r \,$，且在 (6.31)–(6.32) 中，$x_2$ 及其导数由下式给出并确定

#eq0($ x_2 = G_1^(- 1) \[ dot.double(z) - f_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) \] . $)

== 6.4 混合阶严格反馈系统

在对复杂物理系统建模时，存在受牛顿定律、拉格朗日方程或动量定理等支配的系统。同时，也可能存在受其他物理或化学定律支配的子系统，这些定律产生一阶或高阶微分方程。因此，可能存在一阶、二阶和高阶子系统。此外，通过 FAS 方法，

其中一些子系统也可以等价地转化为高阶子系统。基于这些观察，我们还在 Duan (2021b) 中引入了所谓的高阶（混合阶）SFS。

=== 6.4.1 递推解

Duan (2021b) 中引入的高阶（混合阶）SFS 具有以下形式：

#eqn("6.33", $ {x_1^(\( m_1 \)) = f_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) + G_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) x_2\
x_2^(\( m_2 \)) = f_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 2) \, zeta \, t \) + G_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 2) \, zeta \, t \) x_3\
quad #h(0em) quad #h(0em) quad #h(0em) dots.v\
x_n^(\( m_n \)) = f_n \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op n) \, zeta \, t \) + G_n \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op n) \, zeta \, t \) u \, $)

其中 $x_k in bb(R)^r$，$k = 1 \, 2 \, dots.h \, n \,$ 是状态向量，$u in bb(R)^r$ 是控制输入向量，$zeta in bb(R)^m$ 是参数向量；$m_k \,$$k = 1 \, 2 \, dots.h \, n \,$ 是一组正整数，在实际应用中通常取值为 1 和 2，且 $f_k \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op k) \, zeta \, t \) in bb(R)^r$，$k = 1 \, 2 \, dots.h \, n \,$ 是一组充分光滑的向量函数；$G_k \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op k) \, zeta \, t \) in bb(R)^(r times r) \,$$k = 1 \, 2 \, dots.h \, n \,$ 是一组满足以下假设的充分光滑的矩阵函数：

*假设 6.3* 对所有 $x_k in bb(R)^r \, #h(0em) k = 1 \, 2 \, dots.h \, n \,$ 和 $zeta in bb(R)^m$，有

#eq0($ det G_k \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op k) \, zeta \, t \) eq.not 0 \, #h(0em) forall t gt.eq 0 . $)

为方便起见，我们进一步引入以下记号：

#eqn("6.34", $ {p_i = m_1 + m_2 + dots.h.c + m_i \, #h(0em) i = 1 \, 2 \, dots.h \, n\
p = p_n . $)

然后，与一阶和二阶情形类似，我们有以下结论。

*定理 6.5* 假设 6.3 成立，则在以下变换下

#eqn("6.35", $ {x_1 = z\
x_2 = G_1^(- 1) \( z^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) \[ z^(\( m_1 \)) - f_1 \( z^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) \]\
x_(i + 1) = L_i^(- 1) \( z^(\( 0 tilde.op p_i - 1 \)) \, zeta \, t \) \[ z^(\( p_i \)) - h_i \( z^(\( 0 tilde.op p_i - 1 \)) \, zeta \, t \) \] \, #h(0em)\
quad quad quad quad quad quad quad quad quad quad quad quad quad i = 2 \, 3 \, dots.h \, n - 1 \, $)

SFS (6.33) 可以等价地转化为以下 FAS：

#eqn("6.36", $ z^(\( p \)) = h_n \( z^(\( 0 tilde.op p - 1 \)) \, zeta \, t \) + L_n \( z^(\( 0 tilde.op p - 1 \)) \, zeta \, t \) u \, $)

其中函数 $L_k \( z^(\( 0 tilde.op p_k - 1 \)) \, zeta \, t \)$ 和 $h_k \( z^(\( 0 tilde.op p_k - 1 \)) \, zeta \, t \)$ 由下式递推给出

#eqn("6.37", $ &  & L_k \( z^(\( 0 tilde.op p_k - 1 \)) \, zeta \, t \)\
 & = L_(k - 1) \( z^(\( 0 tilde.op p_(k - 1) - 1 \)) \, zeta \, t \) G_k \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op k) \, zeta \, t \) \,\
 &  & h_k \( z^(\( 0 tilde.op p_k - 1 \)) \, zeta \, t \)\
 & = h_(k - 1)^(\( m_k \)) \( z^(\( 0 tilde.op p_(k - 1) - 1 \)) \, zeta \, t \)\
 &  & + sum_(j = 0)^(m_k - 1) C \( j \, m_k \) L_(k - 1)^(\( m_k - j \)) \( z^(\( 0 tilde.op p_(k - 1) - 1 \)) \, zeta \, t \) x_k^(\( j \))\
 &  & + L_(k - 1) \( z^(\( 0 tilde.op p_(k - 1) - 1 \)) \, zeta \, t \) f_k \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op k) \, zeta \, t \) \,\
 &  & thin thin thin thin thin thin thin thin thin thin thin thin thin thin thin thin thin thin thin thin thin thin thin k = 1 \, 2 \, dots.h \, n \, $)

#eqn("6.38", $ &  & L_k \( z^(\( 0 tilde.op p_k - 1 \)) \, zeta \, t \)\
 & = L_(k - 1) \( z^(\( 0 tilde.op p_(k - 1) - 1 \)) \, zeta \, t \) G_k \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op k) \, zeta \, t \) \,\
 &  & h_k \( z^(\( 0 tilde.op p_k - 1 \)) \, zeta \, t \)\
 & = h_(k - 1)^(\( m_k \)) \( z^(\( 0 tilde.op p_(k - 1) - 1 \)) \, zeta \, t \)\
 &  & + sum_(j = 0)^(m_k - 1) C \( j \, m_k \) L_(k - 1)^(\( m_k - j \)) \( z^(\( 0 tilde.op p_(k - 1) - 1 \)) \, zeta \, t \) x_k^(\( j \))\
 &  & + L_(k - 1) \( z^(\( 0 tilde.op p_(k - 1) - 1 \)) \, zeta \, t \) f_k \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op k) \, zeta \, t \) \,\
 &  & thin thin thin thin thin thin thin thin thin thin thin thin thin thin thin thin thin thin thin thin thin thin thin k = 1 \, 2 \, dots.h \, n \, $)

初始值为

#eqn("6.39", $ L_0 \( zeta \, t \) = I_r \, thin h_0 \( zeta \, t \) = 0 \, $)

其中在 (6.37)–(6.38) 中，$x_k \, #h(0em) k = 2 \, 3 \, dots.h \, n \,$ 及其导数由变换 (6.35) 给出或确定。

上述结果的证明请参见附录 B。

与二阶 SFS (6.24) 类似，混合阶 SFS (6.33) 也具有以下广义形式：

#eqn("6.40", $ {x_1^(\( m_1 \)) = f_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) + G_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) x_2^(\( m_1^compose \))\
x_2^(\( m_2 \)) = f_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 2) \, zeta \, t \) + G_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 2) \, zeta \, t \) x_3^(\( m_2^compose \))\
quad #h(0em) quad #h(0em) quad #h(0em) dots.v\
x_(n - 1)^(\( m_(n - 1) \)) = f_(n - 1) \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op n - 1) \, zeta \, t \) + G_(n - 1) \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op n - 1) \, zeta \, t \) x_n^(\( m_(n - 1)^compose \))\
x_n^(\( m_n \)) = f_n \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op n) \, zeta \, t \) + G_n \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op n) \, zeta \, t \) u \, $)

其中 $m_i^compose < m_i \,$$i = 1 \, 2$$\, dots.h \,$$n - 1 \,$ 是另一组整数。按照定理 6.5 证明中所示的相同步骤，上述混合阶 SFS 也可以转换为 FAS 模型。

*注 6.4* 所提出的 FAS 方法通常比反步法更有效，原因有以下两点：

#li([•], [#set par(first-line-indent: 0pt); FAS 方法总能产生一个 LTI 闭环系统，而反步法则不能；])
#v(0.2em)
#li([•], [#set par(first-line-indent: 0pt); 由于众所周知的“微分爆炸”问题，反步法通常不适用于具有超过3或4个子系统的SFS，而FAS方法则适用，注意到所提出的递推解易于实现。])
#v(0.2em)

*注 6.5* 尽管显然一阶和二阶SFS (6.1) 和 (6.18) 是高阶情形 (6.33) 的特殊情况，但很难在这些系统的转换后高阶系统的结果之间指出类似的关系。

=== 6.4.2 显式解

对于高阶SFS (6.33)，我们还施加以下条件：

条件 6.3 系数矩阵 $G_k \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op k) \, zeta \, t \) = G_k in bb(R)^(r times r)$, $k = 1 \, 2 \, dots.h \, n - 1 \,$ 被限制为常数非奇异矩阵，且

#eqn("6.41", $ det G_n \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op n) \, zeta \, t \) eq.not 0 \, #h(0em) forall t gt.eq 0 $)

对所有 $x_k in bb(R)^r \, #h(0em) k = 1 \, 2 \, dots.h \, n \,$ 和 $zeta in bb(R)^m .$ 成立

为方便起见，我们还引入以下记号：

#eqn("6.42", $ p_(i tilde.op j) & = m_i + m_(i + 1) + dots.h.c + m_j \,\
i \, j & = 1 \, 2 \, dots.h \, n \, quad j > i . $)

显然，对于 $i = 1 \, 2 \, dots.h \, n \,$ 我们有

#eqn("6.43", $ p_i = p_(1 tilde.op i) = m_1 + m_2 + dots.h.c + m_i \, #h(0em) $)

#eqn("6.44", $ p = p_n = p_(1 tilde.op n) . $)

与一阶和二阶情形平行，我们有以下结论，它可由定理 6.6 导出（证明略）。

*定理 6.6* 设条件 6.3 满足，则在以下变换下

#eqn("6.45", $ {x_1 = z\
x_2 = G_1^(- 1) \[ z^(\( m_1 \)) - f_1 \( z^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) \]\
x_(k + 1) = L_k^(- 1) \[ z^(\( p_k \)) - h_k \( z^(\( 0 tilde.op p_k - 1 \)) \, zeta \, t \) \] \, #h(0em)\
quad quad quad quad quad quad quad quad quad quad quad k = 2 \, 3 \, dots.h \, n - 1 \, $)

SFS (6.33) 可以等价地转化为以下FAS：

#eqn("6.46", $ z^(\( p \)) = h_n \( z^(\( 0 tilde.op p - 1 \)) \, zeta \, t \) + L_n \( z^(\( 0 tilde.op p - 1 \)) \, zeta \, t \) u \, $)

其中

#eqn("6.47", $ {L_k = G_1 G_2 dots.h.c G_k \, thin k = 1 \, 2 \, dots.h \, n - 1\
L_n \( z^(\( 0 tilde.op p - 1 \)) \, zeta \, t \) = L_(n - 1) G_n \( x_i^(\( 0 tilde.op m_i \)) upright(|)_(i = 1 tilde.op n - 1) \, x_n^(\( 0 tilde.op m_n - 1 \)) \, zeta \, t \) \, $)

以及

#eqn("6.48", $ h_n \( z^(\( 0 tilde.op p_n - 1 \)) \, zeta \, t \) = L_(0 tilde.op n - 1) mat(delim: "[", f_1^(\( p_(2 tilde.op n) \)) \( z^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \); f_2^(\( p_(3 tilde.op n) \)) \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2^(\( 0 tilde.op m_2 - 1 \)) \, zeta \, t \); dots.v; f_(n - 1)^(\( m_n \)) \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op n - 1) \, zeta \, t \); f_n \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op n) \, zeta \, t \)) \, $)

其中 $L_0 = I_r \,$ 且在 (6.47)–(6.48) 中 $x_k \, #h(0em) k = 2 \, 3 \, dots.h \, n \,$ 及其导数由变换 (6.45) 给出或确定。

对于经常遇到的 $n = 3$ 情形，上述结果退化为以下内容。

*推论 6.2* 若 $det G_1 G_2 eq.not 0 \,$ 且对所有 $x_k in bb(R)^r \, #h(0em) k = 1 \, 2 \, 3 \,$ 和 $zeta in bb(R)^m \,$ 有

#eq0($ det G_3 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 3) \, zeta \, t \) eq.not 0 \, #h(0em) forall t gt.eq 0 \, $)

则对于 $n = 3 \,$ 的情形，SFS (6.33) 可以等价地转化为以下FAS：

#eqn("6.49", $ z^(\( p \)) = h \( z^(\( 0 tilde.op p - 1 \)) \, zeta \, t \) + L \( z^(\( 0 tilde.op p - 1 \)) \, zeta \, t \) u \, $)

其中 $p = m_1 + m_2 + m_3 \,$ 且

#eqn("6.50", $ L \( z^(\( 0 tilde.op p - 1 \)) \, zeta \, t \) = G_1 G_2 G_3 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 3) \, zeta \, t \) \, $)

并且

#eqn("6.51", $ &  & h \( z^(\( 0 tilde.op p - 1 \)) \, zeta \, t \)\
 & = mat(delim: "[", I_r, quad G_1, quad G_1 G_2) mat(delim: "[", f_1^(\( m_2 + m_3 \)) \( z^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \); f_2^(\( m_3 \)) \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2^(\( 0 tilde.op m_2 - 1 \)) \, zeta \, t \); f_3 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 3) \, zeta \, t \)) \, $)

其中在 (6.50)–(6.51) 中，$x_2 \, x_3$ 及其导数由下式给出并确定：

#eqn("6.52", $ {x_2 = G_1^(- 1) \[ z^(\( m_1 \)) - f_1 \( z^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) \]\
x_3 = G_2^(- 1) G_1^(- 1) \[ z^(\( p_2 \)) - h_2 \( z^(\( 0 tilde.op p_2 - 1 \)) \, zeta \, t \) \] \, #h(0em) $)

其中

#eqn("6.53", $ h_2 \( z^(\( 0 tilde.op p_2 - 1 \)) \, zeta \, t \) = mat(delim: "[", I_r, thin G_1) mat(delim: "[", f_1^(\( m_2 \)) \( z^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \); f_2 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2^(\( 0 tilde.op m_2 - 1 \)) \, zeta \, t \)) . $)

== 6.5 示例

=== 6.5.1 例 1：级联系统

考虑一个具有两个子系统的系统。第一个子系统的模型为

#eqn("6.54", $ dot.double(x) = f (x \, dot(x)) + G_1 tau + d \, $)

其中 $x \, tau \, d in bb(R)^r$ 分别为状态向量、控制向量和常值干扰向量；$G_1 in bb(R)^(r times r)$ 是非奇异常值矩阵，$f (dot.op \, dot.op)$ 是关于 $x$ 和 $dot(x)$ 具有二阶导数的向量函数。

假设第二个子系统是纯刚性的，则其模型仅包含导数项，即

#eqn("6.55", $ dot.double(tau) = Phi (dot(tau)) + G_2 u \, $)

其中 $u in bb(R)^r$ 是第二个子系统的控制向量，$Phi \( dot.op \) in bb(R)^r$ 是连续向量函数，且 $G_2 in bb(R)^(r times r)$ 是非奇异的。

记 $x_1 = x \,$ 和 $x_2 = tau \,$，则该示例系统可以写成以下二阶 SFS 形式：

#eqn("6.56", $ {dot.double(x)_1 = f (x_1 \, dot(x)_1) + G_1 x_2 + d\
dot.double(x)_2 = Phi (dot(x)_2) + G_2 u . $)

根据我们对二阶 SFS (6.18) 的记号，有

#eq0($ f_1 = f (x_1 \, dot(x)_1) + d \, quad f_2 = Phi (dot(x)_2) . $)

因此由公式 (6.28) 可得

#eq0($ L_1 = G_1 \, quad L_2 = G_1 G_2 . $)

回顾 (6.26)，我们有变换

#eqn("6.57", $ {x_1 = z\
x_2 = G_1^(- 1) \[ dot.double(z) - f \( z \, dot(z) \) - d \] \, $)

由此可得

#eqn("6.58", $ dot(x)_2 = G_1^(- 1) \[ accent(z, ⃛) - dot(f) \( z \, dot(z) \) \] . $)

这进一步意味着

#eq0($ Phi (dot(x)_2) = Phi (z^(\( 0 tilde.op 3 \))) . $)

因此由公式 (6.29) 进一步可得

#eq0($ h_1 = f_1 = f (z \, dot(z)) + d \, $)

并且

#eq0($ h_2 & = [I quad L_1] mat(delim: "[", dot.double(f)_1; f_2)\
 & = [I quad G_1] mat(delim: "[", dot.double(f) (z \, dot(z)); Phi (dot(x)_2))\
 & = dot.double(f) (z \, dot(z)) + G_1 Phi (z^(\( 0 tilde.op 3 \))) . $)

因此，由定理 6.4，我们得到等价的四阶 FAS：

#eqn("6.59", $ z^((4)) = dot.double(f) (z \, dot(z)) + G_1 Phi (z^(\( 0 tilde.op 3 \))) + G_1 G_2 u . $)

显然可以看出，高阶全驱系统 (6.59) 不再受常值干扰信号 $d$ 的影响。

关于高阶全驱系统 (6.59) 的控制，可以采用 Duan (2020a)［另见 Duan (2021a) 和注 6.3］中的参数化设计方法，得到一个具有期望特征结构的线性时不变闭环系统。此外，该方法还提供了系统设计中的所有自由度，适用于对控制系统进行进一步的多目标综合优化设计。

=== 6.5.2 例 2：弹性关节机器人

考虑如图 6.2 所示的弹性关节机器人系统。其动力学模型为

#eqn("6.60", $ {J_1 dot.double(q)_1 + D_1 \( dot(q)_1 \) dot(q)_1 + k q_1 - k q_2 = d_1\
J_2 dot.double(q)_2 + D_2 dot(q)_2 + k q_2 - k q_1 = tau + d_2\
dot(tau) = phi \( tau \) + u + d_3 \, $)

其中各变量的定义如下：

#eq0($ q_i \, #h(0em) i = 1 \, 2 & upright("angles of two joints;")\
J_i \, #h(0em) i = 1 \, 2 & upright("moments of inertia of joints;")\
D_i \, #h(0em) i = 1 \, 2 & upright("generalized joint damping;")\
k & upright("spring stiffness;")\
tau & upright("output torque of the motor;")\
u & upright("voltage input of the motor;")\
d_i \, #h(0em) i = 1 \, 2 \, 3 & upright("disturbance signals; and")\
phi (tau) & upright("piecewise") upright(" continuous function.") $)

#eq0($ q_i \, #h(0em) i = 1 \, 2 & upright("angles of two joints;")\
J_i \, #h(0em) i = 1 \, 2 & upright("moments of inertia of joints;")\
D_i \, #h(0em) i = 1 \, 2 & upright("generalized joint damping;")\
k & upright("spring stiffness;")\
tau & upright("output torque of the motor;")\
u & upright("voltage input of the motor;")\
d_i \, #h(0em) i = 1 \, 2 \, 3 & upright("disturbance signals; and")\
phi (tau) & upright("piecewise") upright(" continuous function.") $)

记

#eqn("6.61", $ mat(delim: "[", x_1; x_2; x_3) = mat(delim: "[", q_1; q_2; tau) \, $)

#eq0($ {f_1 = - 1 / J_1 \[ D_1 \( dot(x)_1 \) dot(x)_1 + k x_1 \] + 1 / J_1 d_1\
f_2 = - 1 / J_2 \[ D_2 \( dot(x)_2 \) dot(x)_2 + k x_2 - k x_1 \] + 1 / J_2 d_2\
f_3 = phi \( x_3 \) + d_3 \, $)

以及

#eq0($ G_1 = k / J_1 \, #h(0em) G_2 = 1 / J_2 \, #h(0em) G_3 = 1 . $)

则系统 (6.60) 可以很容易地整理成形如 (6.33) 的混合阶严格反馈系统，其对应于

#eq0($ n = 3 \, #h(0em) upright("and ") m_1 = m_2 = 2 \, #h(0em) m_3 = 1 . $)

因此我们有

#eq0($ p_1 = 2 \, #h(0em) p_2 = 4 \, #h(0em) upright("and ") p = p_3 = 5 . $)

因此，定理 6.5 或 6.6 可以直接用于解决该问题。然而，为了支持许多系统确实可以在物理上建模为全驱系统模型而非状态空间模型这一观点，下面我们基于定理 6.5 证明中所展示的思想直接对系统 (6.60) 进行操作，而不是直接应用公式。

对 (6.60) 中第一个方程两边求导得到

#eq0($ J_1 accent(q, ⃛)_1 + D_1 (dot(q)_1) dot.double(q)_1 + dot(D)_1 (dot(q)_1) dot(q)_1 + k dot(q)_1 - k dot(q)_2 = dot(d)_1 \, $)

由此我们进一步有

#eqn("6.62", $ J_1 q_1^(\( 4 \)) + D_1 \( dot(q)_1 \) accent(q, ⃛) ""_1 + \[ 2 dot(D)_1 \( dot(q)_1 \) + k \] dot.double(q)_1 + dot.double(D)_1 \( dot(q)_1 \) dot(q)_1 - k dot.double(q)_2 = dot.double(d)_1 . $)

由 (6.60) 中的第一个方程可得

#eqn("6.63", $ q_2 = 1 / k \[ J_1 dot.double(q)_1 + D_1 \( dot(q)_1 \) dot(q)_1 - d_1 \] + q_1 \, $)

这进一步给出

#eqn("6.64", $ dot(q)_2 = 1 / k [J_1 accent(q, ⃛)_1 + D_1 \( dot(q)_1 \) dot.double(q)_1 + dot(D)_1 \( dot(q)_1 \) dot(q)_1 - dot(d)_1] + dot(q)_1 . $)

由 (6.60) 中的第二个方程可得

#eqn("6.65", $ dot.double(q)_2 = - 1 / J_2 \[ D_2 dot(q)_2 + k q_2 - k q_1 - tau - d_2 \] . $)

将 (6.63) 和 (6.64) 代入上述方程 (6.65)，得到仅由 $dot.double(q)_2$ 及其导数表示的 $q_1$ 的如下形式：

#eqn("6.66", $ dot.double(q)_2 & = - frac(1, k J_2) D_2 [J_1 accent(q, ⃛)_1 + D_1 \( dot(q)_1 \) dot.double(q)_1 + dot(D)_1 \( dot(q)_1 \) dot(q)_1 - dot(d)_1]\
 &  & - 1 / J_2 [D_2 dot(q)_1 + J_1 dot.double(q)_1 + D_1 \( dot(q)_1 \) dot(q)_1 - tau - d_1 - d_2] . $)

进一步，将上述方程代入 (6.62)，得到如下四阶全驱系统：

#eqn("6.67", $ J_2 J_1 q_1^(\( 4 \)) + sum_(i = 1)^3 c_i (q_1^(\( 1 tilde.op 3 \))) q_1^(\( i \)) = k tau + hat(d) \, $)

其中

#eqn("6.68", $ {c_1 (q_1^(\( 1 tilde.op 3 \))) = J_2 dot.double(D)_1 \( dot(q)_1 \) + D_2 (dot(D)_1 \( dot(q)_1 \) + k) + k D_1 \( dot(q)_1 \)\
c_2 (q_1^(\( 1 tilde.op 3 \))) = 2 J_2 dot(D)_1 \( dot(q)_1 \) + D_2 D_1 \( dot(q)_1 \) + \( J_1 + J_2 \) k\
c_3 (dot(q)_1) = J_2 D_1 \( dot(q)_1 \) + J_1 D_2 \, $)

以及

#eqn("6.69", $ hat(d) = k \( d_1 + d_2 \) + D_2 dot(d)_1 + J_2 dot.double(d)_1 . $)

最后，对 (6.67) 两边求导，并将 (6.60) 中的最后一个方程代入所得结果，得到如下五阶全驱系统：

#eqn("6.70", $ J_2 J_1 q_1^(\( 5 \)) + sum_(i = 0)^4 a_i (q_1^(\( 1 tilde.op 4 \))) q_1^(\( i \)) - k phi (tau) = k u + k d \, $)

其中

#eqn("6.71", $ {a_0 = 0\
a_1 (q_1^(\( 1 tilde.op 4 \))) = dot(c)_1 (q_1^(\( 1 tilde.op 3 \)))\
a_2 (q_1^(\( 1 tilde.op 4 \))) = dot(c)_2 (q_1^(\( 1 tilde.op 3 \))) + c_1 (q_1^(\( 1 tilde.op 3 \)))\
a_3 (q_1^(\( 1 tilde.op 4 \))) = dot(c)_3 (dot(q)_1) + c_2 (q_1^(\( 1 tilde.op 3 \)))\
a_4 (dot(q)_1) = c_3 (dot(q)_1) \, $)

以及

#eqn("6.72", $ d = k \( dot(d)_1 + dot(d)_2 + d_3 \) + D_2 dot.double(d)_1 + J_2 accent(d, ⃛)_1 \, $)

其中 $c_i (q_1^(\( 1 tilde.op 3 \))) \, #h(0em) i = 1 \, 2 \, 3 \,$ 由 (6.68) 给出。

#figcetz(fig62(), [图 6.2　带弹性关节的机器人])

当原系统 (6.60) 的所有子系统的状态变量 $q_1 \, q_2 \, dot(q)_1 \, dot(q)_2 \,$ 和 $tau$ 均可测量时，容易得到系统 (6.70) 的状态 $q_1^((0 tilde.op 4))$。因此，我们可以为系统 (6.70) 设计如下状态反馈控制律：

#eqn("6.73", $ u = 1 / k sum_(i = 0)^4 [a_i (q_1^(\( 1 tilde.op 4 \))) - J_1 J_2 alpha_i] q_1^(\( i \)) + 1 / k J_1 J_2 v - phi (tau) \, $)

其中 $alpha_i \, #h(0em) i = 0 tilde.op 4 \,$ 是一组参数，$v$ 是参考输入。在上述控制律下，可以得到如下线性闭环系统：

#eqn("6.74", $ q_1^(\( 5 \)) + sum_(i = 0)^4 alpha_i q_1^(\( i \)) = v + frac(k, J_1 J_2) d . $)

由于上述系统是单变量系统，设计参数 $alpha_i \, #h(0em) i = 0 tilde.op 4 \,$ 由系统的闭环极点唯一确定。因此，可以通过适当选择闭环极点来设计设计参数 $alpha_i \, #h(0em) i = 0 tilde.op 4 \,$。

当扰动信号 $d_i \, #h(0em) i = 1 \, 2 \,$ 为常值信号时，由 (6.72) 可知，通过 FAS 模型 (6.74) 进行的上述设计同时实现了扰动信号 $d_1$ 和 $d_2$ 的解耦。当扰动 $d_1$ 为斜坡信号时，只有其斜率对 FAS (6.74) 有影响。即使扰动均为一般信号的情形，问题仍然得到简化，因为在高阶系统中所有各个扰动信号被组合成一个综合信号，于是问题转化为线性时不变系统 (6.74) 中的干扰抑制问题。

*注 6.6* 从上述两个例子可以清楚地看出，FAS 方法的求解过程非常简单。如果将第一个示例系统转换为具有 4 个多变量子系统的一阶系统，并将第二个示例系统转换为具有 5 个子系统的一阶系统，经验告诉我们，将反步法应用于转换后的一阶系统应当会复杂得多。

=== 6.5.3 例 3：多弹簧-质量系统

情形 A 考虑图 6.3 中的系统 (a)。利用众所周知的牛顿定律，可以建立该系统的基本方程组如下：

#eqn("6.75", $ {m_1 dot.double(x)_1 + c_1 (dot(x)_1) + k_1 x_1 = k_2 (x_2 - x_1)\
m_2 dot.double(x)_2 + c_2 (dot(x)_2) + k_2 (x_2 - x_1) = k_3 (x_3 - x_2)\
med med med med med med dots.v\
m_(r - 1) dot.double(x)_(r - 1) + c_(r - 1) (dot(x)_(r - 1)) + k_(r - 1) (x_(r - 1) - x_(r - 2)) = k_r (x_r - x_(r - 1))\
m_r dot.double(x)_r + c_r (dot(x)_r) + k_r (x_r - x_(r - 1)) = u \, $)

其中 $m_i > 0$ 和 $x_i$ 分别是第 $i$ 个运动物体的质量和位置，$med i = 1 \, 2 \, dots.h \, r \;$$c_i (dot(x)_i) \,$$i = 1 \, 2 \, dots.h \, r \,$ 是一组表示摩擦力的可微函数，而 $k_i > 0 \,$$i = 1 \, 2 \, dots.h \, r \,$ 是弹簧系数。

显然，(6.75) 中的基本方程组构成了 Duan (2021b) 提出的一类典型二阶 SFS。根据 Duan (2021b) 中的定理 3.2，上述系统 (6.75) 可以等价地转换为如下形式的 FAS：

#eqn("6.76", $ x_1^((2 r)) = alpha_a (x_1^((0 tilde.op 2 r - 1))) + beta_a u \, $)

其中 $alpha_a (x_1^((0 tilde.op 2 r - 1)))$ 是连续函数，而 $beta_a$ 是非零标量。根据 Duan (2021b) 中的定理 3.2，其他变量 $x_i^((0 tilde.op 1)) \,$$i = 2 \, 3 \, dots.h \, r$，由 $x_1^((0 tilde.op 2 r - 1))$ 与 $x_i^((0 tilde.op 1)) \,$$i = 1 \, 2 \, dots.h \, r .$ 之间的微分同胚确定。

上述 (6.76) 显然是一个 FAS 模型。

#figcetz(fig63(), [图 6.3　多弹簧-质量系统])

情形 B 基于上述事实，图 6.3 中的弹簧-质量系统 (b)，在个子系统的所有质量和弹簧系数均大于零的条件下，可以等价地转换为如下形式的 FAS 模型：

#eqn("6.77", $ {x_11^((2 r_1)) = alpha_1 (x_11^((0 tilde.op 2 r_1 - 1)) \, x_21) + beta_1 u_1\
x_21^((2 r_2)) = alpha_2 (x_11^((0 tilde.op 2 r_1 - 1)) \, x_21^((0 tilde.op 2 r_2 - 1)) \, x_31) + beta_2 u_2\
med med med med med med dots.v\
x_(eta 1)^((2 r_eta)) = alpha_eta (x_(k \, 1)^((0 tilde.op 2 r_k - 1))|_(k = 1 tilde.op eta)) + beta_eta u_eta \, $)

其中 $alpha_i (dot.op)$ 和 $beta_i$ 分别是一个非线性连续函数和一个非零标量，$i = 1 \, 2 \, dots.h \, eta .$

上述 FAS (6.77) 显然是在 $beta_i eq.not 0$，$i = 1 \, 2 \, dots.h \, eta$ 条件下的混合阶全局 FAS。

情形 C 现在，让我们进一步考虑图 6.3 中的系统 (c)。同样，利用牛顿定律可以容易地建立基本方程为

#eqn("6.78", $ {m_11 dot.double(x)_11 + c_11 (dot(x)_11) + k_11 x_11 = k_12 (x_12 - x_11)\
m_12 dot.double(x)_12 + c_12 (dot(x)_12) + k_12 (x_12 - x_11) = k_13 (x_13 - x_12)\
med med med med med med med med med med med med dots.v\
m_(1 r_1) dot.double(x)_(1 r_1) + c_(1 r_1) (dot(x)_(1 r_1)) + k_(1 r_1) (x_(1 r_1) - x_(1 \, r_1 - 1)) = k_21 (x_21 - x_(1 r_1)) \, $)

以及

#eqn("6.79", $ {m_21 dot.double(x)_21 + c_21 (dot(x)_21) + k_21 (x_21 - x_(1 r_1)) = k_22 (x_22 - x_21) + u\
m_22 dot.double(x)_22 + c_22 (dot(x)_22) + k_22 (x_22 - x_21) = k_23 (x_23 - x_22)\
med med med med med med med med med med med med dots.v\
m_(2 r_2) dot.double(x)_(2 r_2) + c_(2 r_2) (dot(x)_(2 r_2)) + k_(2 r_2) (x_(2 r_2) - x_(2 \, r_2 - 1)) = 0 \, $)

其中 $m_(i j) > 0$ 和 $x_(i j)$ 分别是第 $(i \, j)$ 个物体的质量和位置，$med j = 1 \, 2 \, dots.h \, r_i \,$$i = 1 \, 2 \;$$c_(i j) (dot(x)_(i j)) \,$$j = 1 \, 2 \, dots.h \, r_i \,$$i = 1 \, 2 \,$ 是一组表示摩擦力的微分函数，而 $k_(i j) > 0 \,$$j = 1 \, 2 \, dots.h \, r_i \,$$i = 1 \, 2$ 是弹簧系数。

通过颠倒方程的顺序重写 (6.79) 中的方程，我们得到

#eqn("6.80", $ {m_(2 r_2) dot.double(x)_(2 r_2) + c_(2 r_2) (dot(x)_(2 r_2)) + k_(2 r_2) x_(2 r_2) = k_(2 r_2) x_(2 \, r_2 - 1)\
m_(2 \, r_2 - 1) dot.double(x)_(2 \, r_2 - 1) + c_(2 \, r_2 - 1) (dot(x)_(2 \, r_2 - 1))\
med med med med med med med + k_(2 \, r_2 - 1) (x_(2 \, r_2 - 1) - x_(2 \, r_2 - 2)) = k_(2 r_2) (x_(2 r_2) - x_(2 \, r_2 - 1))\
med med med med med med med med med med med med dots.v\
m_21 dot.double(x)_21 + c_21 (dot(x)_21) + k_21 (x_21 - x_(1 r_1)) = k_22 (x_22 - x_21) + u \, $)

这也构成了 Duan (2021b) 提出的一类典型二阶 SFS。再次根据 Duan (2021b) 中的定理 3.2，上述系统 (6.80) 可以等价地转换为如下形式的 FAS：

#eqn("6.81", $ x_(2 \, r_2)^((2 r_2)) = alpha_0 (x_(2 \, r_2)^((0 tilde.op 2 r_2 - 1))) + beta_0 (u + k_21 x_(1 \, r_1)) \, $)

其中 $alpha_0 (x_(2 \, r_2)^((0 tilde.op 2 r_2 - 1)))$ 是连续函数，而 $beta_0$ 是非零标量。现在，将 (6.78) 与上述 (6.81) 结合，得到以下描述图 6.3 中系统 (c) 的方程组：

#eqn("6.82", $ {m_11 dot.double(x)_11 + c_11 (dot(x)_11) + k_11 x_11 = k_12 (x_12 - x_11)\
m_12 dot.double(x)_12 + c_12 (dot(x)_12) + k_12 (x_12 - x_11) = k_13 (x_13 - x_12)\
med med med med med med dots.v\
m_(1 r_1) dot.double(x)_(1 r_1) + c_(1 r_1) (dot(x)_(1 r_1)) + k_(1 r_1) (x_(1 r_1) - x_(1 \, r_1 - 1)) = k_21 (x_21 - x_(1 r_1))\
x_(2 \, r_2)^((2 r_2)) = alpha_0 (x_(2 \, r_2)^((0 tilde.op 2 r_2 - 1))) + beta_0 (u + k_21 x_(1 \, r_1)) . $)

容易看出，上述系统 (6.82) 是 Duan (2021b) 提出的混合阶严格反馈系统。根据 Duan (2021b) 中的定理 3.3，上述系统 (6.82) 可以等价地转化为如下形式的全驱系统：

#eq0($ x_11^((2 (r_1 + r_2))) = alpha_b (x_11^((0 tilde.op 2 (r_1 + r_2) - 1))) + beta_b u \, $)

其中 $alpha_b (x_11^((0 tilde.op 2 (r_1 + r_2) - 1)))$ 是连续函数，且 $beta_b$ 是非零标量。因此，图 6.3 中的系统 (c) 也可以转化为一阶全局全驱系统。

基于上述结论，我们可以进一步推出以下结论：图 6.3 中的系统 (b)，在每个子系统的质量和弹簧系数均大于零的情况下，可以转化为全局全驱系统，当且仅当力 $u_i \,$$i = 1 \, 2 \, dots.h \, eta \,$ 中至少有一个不恒为零。

== 6.6 附加原理

=== 6.6.1 一般表述

在本小节中，我们仅关注一般的混合阶严格反馈系统 (6.33)。现在进一步假设

#eqn("6.83", $ f_k \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op k) \, zeta \, t \) & = sum_(l = 1)^omega f_(k l) \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op k) \, zeta \, t \) \,\
 &  & #h(2em) #h(2em) #h(2em) k = 1 \, 2 \, dots.h \, n \, $)

其中 $omega gt.eq 1$ 是整数，$f_(k l) \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op k) \, zeta \, t \) in bb(R)^r \, med k = 1 \, 2$$\, dots.h \,$$n \, med l = 1 \, 2$$\, dots.h \,$$omega \,$ 是一组充分光滑的向量函数。

由上述定理 6.6，我们可以容易地得到以下结果。

*定理 6.7* 设条件 6.3 满足，则存在可逆变换

#eqn("6.84", $ x_(1 tilde.op n) = T \( z^(\( 0 tilde.op p - 1 \)) \, zeta \, t \) \, $)

使得混合阶严格反馈系统 (6.33)，其中 $f_k$,$k = 1 \, 2 \, dots.h \, n \,$ 由 (6.83) 给出，可以等价变换为以下全驱系统：

#eqn("6.85", $ z^(\( p \)) = sum_(l = 1)^omega h_l \( z^(\( 0 tilde.op p - 1 \)) \, zeta \, t \) + L \( z^(\( 0 tilde.op p - 1 \)) \, zeta \, t \) u \, $)

其中

#eqn("6.86", $ L \( z^(\( 0 tilde.op p - 1 \)) \, zeta \, t \) = G_1 G_2 dots.h.c G_(n - 1) G_n \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op n) \, zeta \, t \) \, $)

且

#eqn("6.87", $ h_l \( z^(\( 0 tilde.op p - 1 \)) \, zeta \, t \) = L_(0 tilde.op n - 1) mat(delim: "[", f_(1 l)^(\( p_(2 tilde.op n) \)) \( z^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \); f_(2 l)^(\( p_(3 tilde.op n) \)) \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2^(\( 0 tilde.op m_2 - 1 \)) \, zeta \, t \); dots.v; f_(n - 1 \, l)^(\( m_n \)) \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op n - 1) \, zeta \, t \); f_(n \, l) \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op n) \, zeta \, t \)) \, $)

其中 $L_0 = I \,$，且

#eqn("6.88", $ L_k = G_1 G_2 dots.h.c G_k \, thin k = 1 \, 2 \, dots.h \, n - 1 \, $)

并且在 (6.86)–(6.87) 中，$x_k \, #h(0em) k = 2 \, 3 \, dots.h \, n \,$ 及其导数由变换 (6.84) 给出。

*证明* 通过应用定理 6.5，该结果容易得证。利用关系 (6.83)，公式 (6.48) 变为

#eq0($ h_k \( z^(\( 0 tilde.op p_k - 1 \)) \, zeta \, t \) & = L_(0 tilde.op k - 1) mat(delim: "[", f_1^(\( p_(2 tilde.op k) \)) \( z^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \); f_2^(\( p_(3 tilde.op k) \)) \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2^(\( 0 tilde.op m_2 - 1 \)) \, zeta \, t \); dots.v; f_(k - 1)^(\( m_k \)) \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op k - 1) \, zeta \, t \); f_k \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op k) \, zeta \, t \))\
 & = L_(0 tilde.op k - 1) mat(delim: "[", sum_(l = 1)^omega f_(1 l)^(\( p_(2 tilde.op k) \)) \( z^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \); sum_(l = 1)^omega f_(2 l)^(\( p_(3 tilde.op k) \)) \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2^(\( 0 tilde.op m_2 - 1 \)) \, zeta \, t \); dots.v; sum_(l = 1)^omega f_(k - 1 \, l)^(\( m_k \)) \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op k - 1) \, zeta \, t \); sum_(l = 1)^omega f_(k \, l) \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op k) \, zeta \, t \))\
 & = sum_(l = 1)^omega (L_(0 tilde.op k - 1) mat(delim: "[", f_(1 l)^(\( p_(2 tilde.op k) \)) \( z^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \); f_(2 l)^(\( p_(3 tilde.op k) \)) \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2^(\( 0 tilde.op m_2 - 1 \)) \, zeta \, t \); dots.v; f_(k - 1 \, l)^(\( m_k \)) \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op k - 1) \, zeta \, t \); f_(k \, l) \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op k) \, zeta \, t \)))\
 & = sum_(l = 1)^omega h_(k \, l) \( z^(\( 0 tilde.op p_k - 1 \)) \, zeta \, t \) \, $)

由此得到 (6.87)，而其他关系显然成立。

需要提醒的是，记号 $p_(i tilde.op j)$ 由 (6.42) 给出。

上述结果表明一个重要事实：如果严格反馈系统 (6.33) 的每个子系统中的非线性项是若干独立非线性项之和，那么所得等价全驱系统模型中的非线性项也相应地是相同数量的独立非线性项之和。

=== 6.6.2 一阶严格反馈系统的情况

对于一阶严格反馈系统的情况，相应地，我们假设

#eqn("6.89", $ f_k (x_(1 tilde.op k) \, zeta \, t) = sum_(l = 1)^omega f_(k l) (x_(1 tilde.op k) \, zeta \, t) \, thin k = 1 \, 2 \, dots.h \, n \, $)

其中 $omega gt.eq 1$ 是整数，$f_(k l) (x_(1 tilde.op i) \, zeta \, t) in bb(R)^r \, med i = 1 \, 2$$\, dots.h \,$$n \, med l = 1 \, 2$$\, dots.h \,$$omega \,$ 是一组充分光滑的向量函数。应用定理 6.7，立即得到以下推论。

*推论 6.3* 设条件 6.1 满足，则存在一个可逆变换

#eqn("6.90", $ x_(1 tilde.op n) = T \( z^(\( 0 tilde.op n - 1 \)) \, zeta \, t \) \, $)

使得一阶严格反馈系统 (6.1)，其中 $f_k$,$k = 1 \, 2 \, dots.h \, n \,$ 由 (6.89) 给出，可以等价地变换为以下全驱系统：

#eqn("6.91", $ z^(\( n \)) = sum_(l = 1)^omega h_l \( z^(\( 0 tilde.op n - 1 \)) \, zeta \, t \) + L \( z^(\( 0 tilde.op n - 1 \)) \, zeta \, t \) u \, $)

其中

#eqn("6.92", $ L \( z^(\( 0 tilde.op n - 1 \)) \, zeta \, t \) = G_1 G_2 dots.h.c G_(n - 1) G_n \( x_(1 tilde.op n) \, zeta \, t \) \, $)

以及

#eqn("6.93", $ h_l \( z^(\( 0 tilde.op n - 1 \)) \, zeta \, t \) = L_(0 tilde.op n - 1) mat(delim: "[", f_(1 l)^(\( n - 1 \)) \( z \, zeta \, t \); f_(2 l)^(\( n - 2 \)) \( z \, x_2 \, zeta \, t \); dots.v; dot(f)_(n - 1 \, l) \( x_(1 tilde.op n - 1) \, zeta \, t \); f_(n l) \( x_(1 tilde.op n) \, zeta \, t \)) \, thin $)

其中 $L_0 = I \,$ 和 $L_k \,$$k = 1 \, 2 \, dots.h \, n - 1 \,$ 由 (6.88) 给出，并且在 (6.92)–(6.93) 中，$x_k \, #h(0em) k = 2 \, 3 \, dots.h \, n \,$ 及其导数由变换 (6.90) 给出。

现在让我们考虑以下带有不确定性的严格反馈系统：

#eqn("6.94", $ {dot(x)_1 = f_1 \( x_1 \, zeta \, t \) + Delta f_1 \( x_1 \, zeta \, t \) + G_1 x_2\
dot(x)_2 = f_2 \( x_(1 tilde.op 2) \, zeta \, t \) + Delta f_2 \( x_(1 tilde.op 2) \, zeta \, t \) + G_2 x_3\
quad #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) dots.v\
dot(x)_(n - 1) = f_(n - 1) \( x_(1 tilde.op n - 1) \, zeta \, t \) + Delta f_(n - 1) \( x_(1 tilde.op n - 1) \, zeta \, t \) + G_(n - 1) x_n\
dot(x)_n = f_n \( x_(1 tilde.op n) \, zeta \, t \) + Delta f_n \( x_(1 tilde.op n) \, zeta \, t \) + G_n \( x_(1 tilde.op n) \, zeta \, t \) u \, $)

其中 $Delta f_i \( x_(1 tilde.op i) \, zeta \, t \) in bb(R)^r \,$$i = 1 \, 2 \, dots.h \, n \,$ 表示不确定性，其他变量如前所述。

现在，让我们取 $omega = 2 \,$ 和

#eq0($ f_(k 1) \( x_(1 tilde.op k) \, zeta \, t \) & = f_k \( x_(1 tilde.op k) \, zeta \, t \) \,\
f_(k 2) \( x_(1 tilde.op k) \, zeta \, t \) & = Delta f_k \( x_(1 tilde.op k) \, zeta \, t \) \, thin k = 1 \, 2 \, dots.h \, n - 1 . $)

应用推论 6.3 得到以下结果。

*命题 6.1* 设条件 6.1 满足，则广义严格反馈系统 (6.94) 可以变换为以下全驱系统模型

#eqn("6.95", $ z^(\( n \)) = h \( z^(\( 0 tilde.op n - 1 \)) \, zeta \, t \) + Delta h \( z^(\( 0 tilde.op n - 1 \)) \, zeta \, t \) + L_n \( z^(\( 0 tilde.op n - 1 \)) \, zeta \, t \) u \, $)

其中

#eqn("6.96", $ L_n \( z^(\( 0 tilde.op n - 1 \)) \, zeta \, t \) = G_1 G_2 dots.h.c G_(n - 1) G_n \( x_(1 tilde.op n) \, zeta \, t \) \, $)

以及

#eqn("6.97", $ h \( z^(\( 0 tilde.op n - 1 \)) \, zeta \, t \) & = L_(0 tilde.op n - 1) mat(delim: "[", f_1^(\( n - 1 \)) \( z \, zeta \, t \); f_2^(\( n - 2 \)) \( z \, x_2 \, zeta \, t \); dots.v; dot(f)_(n - 1) \( x_(1 tilde.op n - 1) \, zeta \, t \); f_n \( x_(1 tilde.op n) \, zeta \, t \)) \,\
Delta h \( z^(\( 0 tilde.op n - 1 \)) \, zeta \, t \) & = L_(0 tilde.op n - 1) mat(delim: "[", Delta f_1^(\( n - 1 \)) \( z \, zeta \, t \); Delta f_2^(\( n - 2 \)) \( z \, x_2 \, zeta \, t \); dots.v; Delta dot(f)_(n - 1) \( x_(1 tilde.op n - 1) \, zeta \, t \); Delta f_n \( x_(1 tilde.op n) \, zeta \, t \)) \, $)

#eqn("6.98", $ h \( z^(\( 0 tilde.op n - 1 \)) \, zeta \, t \) & = L_(0 tilde.op n - 1) mat(delim: "[", f_1^(\( n - 1 \)) \( z \, zeta \, t \); f_2^(\( n - 2 \)) \( z \, x_2 \, zeta \, t \); dots.v; dot(f)_(n - 1) \( x_(1 tilde.op n - 1) \, zeta \, t \); f_n \( x_(1 tilde.op n) \, zeta \, t \)) \,\
Delta h \( z^(\( 0 tilde.op n - 1 \)) \, zeta \, t \) & = L_(0 tilde.op n - 1) mat(delim: "[", Delta f_1^(\( n - 1 \)) \( z \, zeta \, t \); Delta f_2^(\( n - 2 \)) \( z \, x_2 \, zeta \, t \); dots.v; Delta dot(f)_(n - 1) \( x_(1 tilde.op n - 1) \, zeta \, t \); Delta f_n \( x_(1 tilde.op n) \, zeta \, t \)) \, $)

其中 $L_0 = I \,$ 和 $L_k \,$$k = 1 \, 2 \, dots.h \, n - 1 \,$ 由 (6.88) 给出。

上述命题为进一步研究基于全驱系统方法的不确定严格反馈系统的鲁棒控制提供了基础结果。

=== 6.6.3 抗干扰特性

为方便起见，让我们考虑以下具有多项式扰动的一阶 SFS：

#eqn("6.99", $ {dot(x)_1 = f_1 \( x_1 \, zeta \, t \) + G_1 x_2 + p^(n - 2) (t)\
dot(x)_2 = f_2 \( x_(1 tilde.op 2) \, zeta \, t \) + G_2 x_3 + p^(n - 3) (t)\
quad #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) dots.v\
dot(x)_(n - 1) = f_(n - 1) \( x_(1 tilde.op n - 1) \, zeta \, t \) + G_(n - 1) x_n + p^0 (t)\
dot(x)_n = f_n \( x_(1 tilde.op n) \, zeta \, t \) + G_n \( x_(1 tilde.op n) \, zeta \, t \) u \, $)

其中 $x_i in bb(R)^r$, $i = 1 \, 2 \, dots.h \, n \,$ 是状态向量，$u in bb(R)^r$ 是控制输入，$G_i in bb(R)^(r times r)$, $i = 1 \, 2 \, dots.h \, n - 1 \,$ 是常数非奇异矩阵，$f_i \( x_(1 tilde.op i) \, zeta \, t \) in bb(R)^r$ 和 $G_n \( x_(1 tilde.op n) \, zeta \, t \) in bb(R)^(r times r)$ 是充分光滑函数，且

#eq0($ p^k (t) = d_(k 0) + d_(k 1) t + dots.h.c + d_(k k) t^k \, thin k = 0 \, 1 \, dots.h \, n - 2 \, $)

其系数未知，是一系列表示系统中扰动的未知多项式。

现在，让我们取 $omega = 2 \,$ 并

#eq0($ f_(k 1) \( x_(1 tilde.op k) \, zeta \, t \) & = f_k \( x_(1 tilde.op k) \, zeta \, t \) \,\
f_(k 2) \( x_(1 tilde.op k) \, zeta \, t \) & = p^(n - k - 1) (t) \, thin k = 1 \, 2 \, dots.h \, n - 1 . $)

然后，注意到

#eqn("6.100", $ h_2 \( z^(\( 0 tilde.op n - 1 \)) \, zeta \, t \) & = L_(0 tilde.op n - 1) mat(delim: "[", f_12^(\( n - 1 \)) \( z \, zeta \, t \); f_22^(\( n - 2 \)) \( z \, x_2 \, zeta \, t \); dots.v; dot(f)_(n - 1 \, 2) \( x_(1 tilde.op n - 1) \, zeta \, t \); f_(n 2) \( x_(1 tilde.op n) \, zeta \, t \))\
 & = L_(0 tilde.op n - 1) mat(delim: "[", frac(upright(d)^(n - 1), upright(d) t^(n - 1)) p^(n - 2) (t); frac(upright(d)^(n - 2), upright(d) t^(n - 2)) p^(n - 3) (t); dots.v; frac(upright(d), upright(d) t) p^0 (t); 0)\
 & = 0 \, $)

#eqn("6.101", $ h_2 \( z^(\( 0 tilde.op n - 1 \)) \, zeta \, t \) & = L_(0 tilde.op n - 1) mat(delim: "[", f_12^(\( n - 1 \)) \( z \, zeta \, t \); f_22^(\( n - 2 \)) \( z \, x_2 \, zeta \, t \); dots.v; dot(f)_(n - 1 \, 2) \( x_(1 tilde.op n - 1) \, zeta \, t \); f_(n 2) \( x_(1 tilde.op n) \, zeta \, t \))\
 & = L_(0 tilde.op n - 1) mat(delim: "[", frac(upright(d)^(n - 1), upright(d) t^(n - 1)) p^(n - 2) (t); frac(upright(d)^(n - 2), upright(d) t^(n - 2)) p^(n - 3) (t); dots.v; frac(upright(d), upright(d) t) p^0 (t); 0)\
 & = 0 \, $)

#eqn("6.102", $ h_2 \( z^(\( 0 tilde.op n - 1 \)) \, zeta \, t \) & = L_(0 tilde.op n - 1) mat(delim: "[", f_12^(\( n - 1 \)) \( z \, zeta \, t \); f_22^(\( n - 2 \)) \( z \, x_2 \, zeta \, t \); dots.v; dot(f)_(n - 1 \, 2) \( x_(1 tilde.op n - 1) \, zeta \, t \); f_(n 2) \( x_(1 tilde.op n) \, zeta \, t \))\
 & = L_(0 tilde.op n - 1) mat(delim: "[", frac(upright(d)^(n - 1), upright(d) t^(n - 1)) p^(n - 2) (t); frac(upright(d)^(n - 2), upright(d) t^(n - 2)) p^(n - 3) (t); dots.v; frac(upright(d), upright(d) t) p^0 (t); 0)\
 & = 0 \, $)

并应用推论 6.3 得到以下结果。

*命题 6.2* 设条件 6.1 满足，则广义 SFS (6.99) 可以转化为以下 FAS 模型

#eqn("6.103", $ z^(\( n \)) = h_n \( z^(\( 0 tilde.op n - 1 \)) \, zeta \, t \) + L_n \( z^(\( 0 tilde.op n - 1 \)) \, zeta \, t \) u \, $)

其中

#eqn("6.104", $ L_n \( z^(\( 0 tilde.op n - 1 \)) \, zeta \, t \) = G_1 G_2 dots.h.c G_(n - 1) G_n \( x_(1 tilde.op n) \, zeta \, t \) \, $)

且

#eqn("6.105", $ h_n \( z^(\( 0 tilde.op n - 1 \)) \, zeta \, t \) = L_(0 tilde.op n - 1) mat(delim: "[", f_1^(\( n - 1 \)) \( z \, zeta \, t \); f_2^(\( n - 2 \)) \( z \, x_2 \, zeta \, t \); dots.v; dot(f)_(n - 1) \( x_(1 tilde.op n - 1) \, zeta \, t \); f_n \( x_(1 tilde.op n) \, zeta \, t \)) \, thin $)

其中 $L_0 = I \,$ 和 $L_k \,$$k = 1 \, 2 \, dots.h \, n - 1 \,$ 由 (6.88) 给出。

上述结果蕴含一个非常重要的事实，即，尽管状态空间模型 (6.99) 受到多项式扰动的影响，所导出的 FAS 不含扰动。当我们只对 $z = x_1$ 感兴趣时，这一点变得至关重要。在工程中，常遇到常值扰动，它对应于某些值的“漂移”，有时称为阶跃扰动。一阶扰动 $d (t) = d_1 t + d_0$ 也很常见，称为斜率扰动或斜坡扰动。根据泰勒级数展开理论，任何函数都可以用多项式逼近，因此一般扰动也可以用多项式 $p^k (t)$ 逼近。由于这些事实，上述 FAS 方法的抗扰动特性确实至关重要。

== 6.7 注与参考文献

FAS 方法在处理非线性系统控制方面非常强大，因为全驱特性允许消除非线性，从而可以获得 LTI 闭环系统。为了应用 FAS 方法，关键步骤是为非线性系统获得一个 FAS 模型。为此，本章展示了以下内容：

#li([1.], [#set par(first-line-indent: 0pt); 传统 SFS 可以进一步推广以包含参数向量和状态向量的导数，并且存在一种递归解，可将 SFS 的广义版本等价地转化为 FAS 模型；])
#v(0.2em)
#li([2.], [#set par(first-line-indent: 0pt); 由于使用牛顿定律、拉格朗日方程、线动量与角动量定理、基尔霍夫电流与电压定律等物理定律建模时，首先得到的是二阶及高阶子系统，因此所提出的二阶严格反馈系统以及具有混合阶子系统的严格反馈系统，比一阶严格反馈系统更为常见；])
#v(0.2em)
#li([3.], [#set par(first-line-indent: 0pt); 与一阶情形类似，也存在有效的递推解，可将所提出的二阶或混合阶严格反馈系统等价地转换为全驱系统模型；并且])
#v(0.2em)
#li([4.], [#set par(first-line-indent: 0pt); 在某些常见条件下，将所提出的广义严格反馈系统等价转换为全驱系统模型的递推解可以表示为直接解析显式形式。])
#v(0.2em)

上述事实非常重要，因为它们部分地为控制广义复杂严格反馈系统的有效全驱系统方法提供了基础，而这些系统可能不再

能够用著名的一阶反步法有效求解，因为所提出的广义严格反馈系统复杂性增加导致了更严重的“微分爆炸”问题。

本章内容限于具有统一维数的全局严格反馈系统，并与 Duan (2021b) 密切相关。具有非统一维数的全局严格反馈系统的全驱系统处理将在下一章考察。此外，第8章考虑全局非仿射严格反馈系统的情况。子严格反馈系统的全驱系统方法在 Duan (2026b) 一书的第二卷中讨论。

开放获取 本章根据知识共享署名4.0国际许可协议（http://creativecommons.org/licenses/by/4.0/）的条款授权，该许可允许以任何媒介或格式使用、共享、改编、分发和复制，只要您给予原作者适当署名、提供知识共享许可协议的链接，并说明是否进行了修改。

本章中的图片或其他第三方材料均包含在本章的知识共享许可协议中，除非在材料的署名说明中另有注明。如果材料未包含在本章的知识共享许可协议中，且您的预期使用未获法定法规许可或超出允许的使用范围，您将需要直接向版权持有人获得许可。
