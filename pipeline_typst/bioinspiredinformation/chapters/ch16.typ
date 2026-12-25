#import "../template.typ": *

#h1([第 16 章　振荡器网络中的同步现象：从 Kuramoto 与 Chua 到化学振荡器])

#align(center)[#text(size: 9.7pt, fill: luma(68))[Petro Feketa、Alexander Schaum、Thomas Meurer]]

#block(width: 100%, above: 0.55em, below: 1.05em)[
  #set par(first-line-indent: (amount: 2em, all: true), leading: 0.76em, spacing: 0.65em)
  #set text(size: 9.55pt, fill: luma(42))
  #text(weight: "bold", fill: accent)[摘要]　本章讨论各种类型振荡器网络中的同步分析问题。特别是，我们推导了动态耦合 Kuramoto 网络中出现多簇形成的充分条件，证明了具有非线性静态耦合的 Chua 振荡器网络中混沌行为的输出反馈同步，并研究了化学振荡器耦合无限维反应扩散模型中复杂时空模式的同步。所获得的结果有助于更深入地了解振荡器网络的内部组织，解释同步模式出现的先决条件，并根据振荡器的动态特性、耦合参数和网络互连拓扑证明其稳定性特性。这三个要素的相互作用是复杂且动态丰富的网络行为所必需的。本章的理论结果得到了数值案例研究的补充。
  #v(0.18em)
  #set text(size: 9.1pt, fill: luma(58))
  #text(weight: "bold", fill: accent)[关键词]　振荡器网络 · 同步 · 多聚类 · 自适应耦合 · 时空模式
]

#blist(([应用动力系统],
  [非线性动力学和混沌理论],
  [复杂网络],
  [动力系统],
  [复杂系统],
  [振荡器],
  [复杂网络系统中的同步动态],))

#h2([1　简介])

振荡器网络被证明是从生物学和社会科学到物理学和现代技术等各个领域的各种复杂过程的自然数学模型\[36\]。由于应用领域广泛，振荡器网络作为数学对象构成了广泛的动力系统：从范式相位振荡器到多维神经启发模型、混沌系统和无限维化学振荡器。再加上振荡器和复杂互连拓扑之间复杂动态相互作用的可能性，使得对此类系统的正确分析具有挑战性，并使对其中集体行为的出现的理解变得复杂。振荡器网络行为的基本类型之一是同步，众所周知，同步对于许多目的都是必不可少的。例如，不同大脑区域之间振荡信号的同步支持工作记忆和长期记忆之间的相互作用\[16\]。部分同步和多集群现象对于神经生理系统\[35\]和分布式发电\[3, 6\]具有实际重要性。

在上述讨论的推动下，本章重点关注三种本质上不同类型的振荡器网络，并提供它们的同步分析。因此，第 2 节提供了具有动态耦合的 Kuramoto 网络中出现多簇形成的充分条件。 2.这是通过根据相应误差系统的不变流形的存在性提出多簇行为的替代表征来实现的\[14\]。这些流形具有特殊的拓扑结构，其维数与网络中簇的数量一致。不变流形的存在和稳定性的条件与振子的固有频率、塑性特性和网络的互连拓扑相互关联。证明基于动力系统不变环面的微扰理论\[37, 38\]。

第 3 节解决了由 Chua 振荡器集合产生的混沌行为的输出反馈同步问题以及两个 Gray-Scott 反应扩散模型的主从配置中时空模式的同步问题。后者是复杂等温自催化反应的原型模型，由一对耦合偏微分方程控制。该无限维模型的同步分析是采用后期集总观测器设计技术\[12\]进行的，从而将同步特性与观测器误差动态的收敛性联系起来。值得注意的是，每个考虑的设置都需要一种不同的方法来进行形式分析。所提出定理的用法在数值案例研究中得到了证明。 Sect. 中的一个简短结论。 4 完成本章。

符号

本章将使用以下符号。设 $bb(N)$、$bb(R)$、$bb(R)_(> 0)$、$bb(R)_(gt.eq 0)$ 和 $bb(C)$ 分别表示自然数、实数、正实数、非负实数和复数的集合。对于给定的 $n \, m in bb(N)$ 令 $bb(R)^n$ 和 $cal(T)_m$ 分别表示 n 维欧几里得空间和 m 维环面。一维环面 $cal(T)_1$ 是一球体（圆 $cal(S)_1$）。令 $f : cal(T)_m arrow.r bb(R)^n$ 为变量 $phi = \( phi_1 \, dots.h \, phi_m \)^top in cal(T)_m$ 的函数，该变量对于每个 $phi_s$ 是连续且 $2 pi$-周期性的， $s = overline(1 \, m)$。最后， $C \( cal(T)_m \)$ 表示所有此类函数 f 配备范数 $\| f \|_0 = max_(phi in cal(T)_m) ∥f \( phi \)∥$ 其中 $∥dot.op∥$ 表示 $bb(R)^n$ 中的欧几里得范数，即 $∥f \( phi \)∥^2 = sum_(i = 1)^n \| f_i \( phi \) \|^2$, $\| f_i \( phi \) \|$ 代表在 $phi$ 处计算的 f 第 i 个分量的绝对值。通过 $C^1 \( cal(T)^m \)$ 我们表示 $C \( cal(T)_m \)$ 的子空间；其中每个 $f in C^1 \( cal(T)_m \)$ 对每个 $phi_s$（$s = overline(1 \, m)$）都有连续偏导数，并定义 $\| f \|_1 = max { \| f \|_0 \, \| frac(partial f, partial phi_1) \|_0 \, dots.h \, \| frac(partial f, partial phi_m) \|_0 } .$ 对于给定的集合 $cal(V)$，$\| cal(V) \|$ 表示 $cal(V)$ 中的元素数量。 $upright("Re") thin lambda \( A \)$ 表示方阵 A 的所有特征值的实部构成的集合；对任意集合 $B < 0$，当且仅当对任意 $b in B$ 都有 $b < 0$。

#h2([2　动态耦合相位振荡器网络中的多集群])

本节研究动态耦合相位振荡器网络中的多簇现象。为此，引入了通用非线性模型，然后根据相应不变环形流形的存在性和稳定性来表征网络的多簇行为。这些流形具有特定的拓扑结构，其维数与网络中簇的数量一致。最后，将所提出的方法应用于具有自适应耦合的 Kuramoto 网络，并导出了多集群行为出现的充分条件。这些条件与振荡器的动态特性、自适应耦合的塑性参数以及网络的互连拓扑相互关联。一个数值示例结束了本节。

令 $cal(G) = \( cal(V) \, cal(E) \)$ 为表示非线性振荡器网络的有向图，其中 $cal(V) = { 1 \, dots.h \, N }$ 和 $cal(E) subset.eq cal(V) times cal(V)$ 分别表示振荡器及其互连边。令 $A = \[ a_(i j) \]_(\( i \, j \) in cal(V) times cal(V))$ 为 $cal(G)$ 的邻接矩阵，其中 $a_(i j) = 1$ 如果边 $\( i \, j \) in cal(E)$，则 $a_(i j) = 0$ $\( i \, j \) in.not cal(E)$。与许多现有结果相反，我们没有对互连图强加任何连接性假设。网络的动态由下式给出

#eqblock("1a", $dot(theta)_i & = f_i \( theta_i \) + sum_(j in cal(V)) a_(i j) k_(i j) g_(i j) \( theta_i \, theta_j \) \,  &  i in cal(V) \,$)

#eqblock("1b", $dot(k)_(i j) & = Gamma_(i j) \( k_(i j) \, theta_i \, theta_j \) \,  &  \( i \, j \) in cal(E) \,$)

其中 $theta_i \( t \) in cal(S)_1$ 和 $k_(i j) \( t \) in bb(R)$ 表示振荡器 $i in cal(V)$ 的相位和链路 $\( i \, j \) in cal(E)$ 在时间 $t in bb(R)_(gt.eq 0)$ 的耦合强度，分别。函数 $f_i in C \( cal(T)_1 \)$ 定义了第 i 个振荡器的内在动力学，$i in cal(V)$ 和 $g_(i j) in C \( cal(T)_2 \)$、$\( i \, j \) in cal(E)$ 定义了振荡器 j 对振荡器 i 的影响（取决于它们的相位）。耦合强度的动态 $k_(i j)$, $\( i \, j \) in cal(E)$ 由函数 $Gamma_(i j) : bb(R) times cal(T)_2 arrow.r bb(R)$ 定义，使得 $Gamma_(i j) \( k \, dot.op \) in C \( cal(T)_2 \)$ 对于每个修正了 $k in bb(R)$。例如，如果 $f_i \( s \) equiv w_i$、$g_(i j) \( s_1 \, s_2 \) = sin \( s_2 - s_1 \)$ 和 $Gamma_(i j) \( k \, s_1 \, s_2 \) = - k + cos \( s_2 - s_1 \)$，则 (4) 是具有动态特性的 Kuramoto 振荡器网络赫布型耦合\[5, 14, 18\]。如果对于所有 $Gamma_(i j) equiv 0$ 而言 $\( i \, j \) in cal(E)$，则 (1) 简化为 (1a)，并且具有恒定的耦合强度 $k_(i j) in bb(R)$、$\( i \, j \) in cal(E)$，并且它定义了具有静态耦合的相位振荡器网络（例如，参见， \[25\]和\[26\]，分别用于自适应和非自适应Kuramoto模型的电路合成）。

令 $cal(P) = { cal(P)_1 \, dots.h \, cal(P)_m }$ 与 $m in bb(N)$、$1 < m lt.eq \| cal(V) \|$ 为 $cal(V)$ 的划分，其中 $union_(i = 1)^m cal(P)_i = cal(V)$ 和 $cal(P)_i inter cal(P)_j = emptyset$ 如果 $i eq.not j$ 对于所有 $i \, j in cal(V)$。当振荡器可以被划分以便每个簇中的振荡器的相位相同地演化时，网络表现出簇同步。

与定义 1 中给出的多集群概念相反，术语多集群也可以指网络的行为，其特征在于将节点划分为子集，以便每个子集中的振荡器频率一致，例如参见 \[4, 5\]。这种类型的行为还允许根据存在合适的不变低维流形来进行替代表征（详细信息请参见备注 1）。

接下来，定义 1 中给出的多聚类的替代表征将根据相应误差系统的同步不变流形的存在性来提供。为此，对于每个簇 $cal(P)_s$，$s = overline(1 \, m)$，我们在簇内选择一个任意振荡器 $i_s in cal(P)_s$，用 $phi_s := theta_(i_s)$ 表示其相位，并收集所有 $phi_s$， $s = overline(1 \, m)$ 转换为参考相位向量 $phi = \( phi_1 \, dots.h \, phi_m \)^top in cal(T)_m$。对于每个振荡器 $i in cal(P)_s \\ { i_s }$，令 $e_i = theta_i - phi_s$ 表示簇 $cal(P)_s$、$s = overline(1 \, m)$ 内的相对相位差。所有相对相位差 $e_i$、$i in cal(V) \\ union.big_(s = 1)^m { i_s }$ 和所有耦合强度 $k_(i j)$、$\( i \, j \) in cal(E)$ 被收集到维度 $\| cal(V) \| - m$ 的向量 e 和 k 中，并且分别为 $\| cal(E) \|$。

在许多情况下，按照引入的符号，系统（1）可以重写为以下形式

#eqblock("2a", $dot(phi) & = F_1 \( phi \, e \, k \) \,$)

#eqblock("2b", $dot(e) & = F_2 \( phi \, e \, k \) \,$)

#eqblock("2c", $dot(k) & = F_3 \( phi \, e \, k \) \,$)

具有适当定义的函数 $F_1 \, F_2 \, F_3$ 使得 $F_i \( dot.op \, e \, k \) in C \( cal(T)_m \)$, $i in { 1 \, 2 \, 3 }$ 对于每个固定 (e, k)。例如，当节点之间的相互作用是扩散类型时，即 $g_(i j) \( theta_1 \, theta_2 \) equiv tilde(g)_(i j) \( theta_j - theta_i \)$、$Gamma_(i j) \( k_(i j) \, theta_i \, theta_j \) equiv tilde(Gamma)_(i j) \( k_(i j) \, theta_j - theta_i \)$。系统（2）具有与（1）相同数量的方程： (2a) 控制每个集合中单个选定节点的动态 $cal(P)_s$, $s = overline(1 \, m)$，方程 1 (2b) 控制着每组 $cal(P)_s$、$s = overline(1 \, m)$ 和 Eq. 内相对相位差的动态。 (2c) 控制耦合强度的动态。

我们现在可以根据特殊拓扑结构的（2）的不变流形的存在性来引入多聚类的替代表征。

我们说系统（1）承认由分区 $cal(P)$ 定义的多聚类，如果（1）可以重写为（2）的形式，并且对于（2）存在一个 m 维不变环形流形，由下式给出

#eqblock("3", $cal(M) = #scale(x: 120%, y: 120%)[{] \( e \, k \, phi \) in bb(R)^(\| cal(V) \| - m) times bb(R)^(\| cal(E) \|) times cal(T)_m : e = 0 \, thin k = u \( phi \) \, thin phi in cal(T)_m #scale(x: 120%, y: 120%)[}]$)

对于某些 $u = \( u_1 \, dots.h \, u_(\| cal(E) \|) \) in C \( cal(T)_m \)$。

不变流形 $cal(M)$ 对应于耦合强度 k 的振荡行为，保持簇内的零相位 $e = 0$ 差异。尽管函数 u 对于每个 $phi_i$, $i = overline(1 \, m)$ 都是周期性的，但耦合强度的振荡不一定是周期性的，因为它们是由 m 维环面 $cal(T)_m$ 上的轨迹生成的，例如，其在时间上可以是准周期性的。

不变流形（3）的存在并不自动意味着（1）中多簇行为的出现。它仅表明如果误差系统（2）的轨迹达到流形，则这种行为的可能性。不变性保证了从（2）的轨迹到达流形那一刻起，多聚类将一直保持。多簇行为的出现可以与流形的渐近稳定性相关（3）：如果流形是渐近稳定的，那么流形附近的任何点最终都会向它收敛。昆虫。 2.3，对于网络（1）的特定子类，即具有自适应耦合的Kuramoto网络，将导出类型（3）的不变环形流形的存在和局部渐近稳定性的充分条件。这些条件将在振荡器的固有频率、自适应耦合的塑性参数和网络的互连拓扑之间提供权衡。

根据定义 2 的精神，频率多聚类也可以用不变环形流形的存在来表征

#eqblock("7", $cal(M)_(upright("freq")) = #scale(x: 120%, y: 120%)[{] \( e \, k \, phi \) in bb(R)^(\| cal(V) \| - m) times bb(R)^(\| cal(E) \|) times cal(T)_m : e = d \, thin k = u \( phi \) \, thin phi in cal(T)_m #scale(x: 120%, y: 120%)[}]$)

对于一些 $u = \( u_1 \, dots.h \, u_(\| cal(E) \|) \) in C \( cal(T)_m \)$ 和常数 $d in bb(R)^(\| cal(V) \| - m)$。集群内任意两个振荡器之间的恒定相位差将保证属于同一集群的所有振荡器具有相同的频率。流形 $cal(M)$ 和 $cal(M)_(upright("freq"))$ 的进一步扩展和概括可以涵盖许多其他类型的集体行为，例如广义多聚类或实际同步。然而，这些超出了本章的范围。

设 $cal(G) = \( cal(V) \, cal(E) \)$ 为第 1 节中定义的有向图。 2.1 表示具有邻接矩阵 $A = \[ a_(i j) \]_(i \, j = overline(1 \, N))$ 的振荡器网络。此外，假设该图不具有自环，即对于所有 $a_(i i) = 0$，$i = overline(1 \, N)$。网络的动态由\[14\]给出

#eqblock("4", $dot(theta)_i &  = &  w_i + sum_(j = 1)^N a_(i j) k_(i j) sin \( theta_j - theta_i \) \, &  i = overline(1 \, N) \,\
dot(k)_(i j) &  = &  - gamma k_(i j) + mu_(i j) Gamma \( theta_j - theta_i \) \, &  i \, j = overline(1 \, N) \,$)

其中 $w_i in bb(R)$ 和 $theta_i \( t \) in cal(T)_1$ 表示第 i 个振荡器的固有频率和相位。耦合强度 $k_(i j) \( t \) in bb(R)$ 的动态由参数 $mu_(i j) \, gamma in bb(R)_(> 0)$ 和 $Gamma in C^1 \( cal(T)_1 \)$ 和 $\| Gamma \|_1 = delta in bb(R)_(> 0)$ 定义。

我们感兴趣的是建立 (4) 中多簇行为的出现（在定义 1 的意义上）与振荡器的动态特性、自适应耦合和互连拓扑之间的关系。为此，对于给定的分区 $cal(P)$，令 $cal(E)_(i n)$ 和 $cal(E)_(o u t)$ 分别为 $cal(E)$ 的子集，分别对应于簇内链接和簇间链接。这些集合 $c_(i n) = \| cal(E)_(i n) \|$ 和 $c_(o u t) = \| cal(E)_(o u t) \|$ 的基数表征了 $cal(G)$ 相对于分区 $cal(P)$ 的互连结构。另外，令 $w_(m i n) = min_(i = overline(1 \, N)) \| w_i \|$ 和 $w_(m a x) = max_(i = overline(1 \, N)) \| w_i \|$ 表示固有频率的最小和最大绝对值。

对于相同塑性参数 $mu_(i j) equiv mu in bb(R)_(> 0)$ 的情况，\[14\] 中提出了对应于网络 (4) 的 m 簇行为的不变环形流形的存在和构造过程的充分条件。然而，上述结果并没有回答所构造的不变流形是否（渐近）稳定的问题。后来，这个问题在\[13\]中得到了回答，提出了当簇内和簇间链接的塑性参数 $mu_(i j)$ 不同的情况下不变流形渐近稳定性的充分条件。也就是说，如果链路 (i, j) 连接某个簇内的节点 $mu_(i j) equiv tilde(mu) in bb(R)_(> 0)$、$cal(P)_s$ 和 $s = overline(1 \, m)$，则令 $mu_(i j) equiv mu in bb(R)_(> 0)$否则。为了方便起见，具有所选可塑性参数集的系统(4)从现在开始将被表示为$Sigma \( tilde(mu) \, mu \)$，其中第一个参数代表连接同一簇内节点的自适应链路的可塑性参数$mu_(i j)$，第二个参数代表连接属于不同簇的节点的自适应链路的可塑性参数$mu_(i j)$。

误差系统的推导遵循第 4 节中介绍的步骤。 2.2.给定分区 $cal(P)$。对于每个簇 $cal(P)_s$，$s = overline(1 \, m)$ 选择一个任意振荡器 $i_s in cal(P)_s$ 并分别用 $phi_s := theta_(i_s)$ 和 $macron(w)_s := w_(i_s)$ 表示其相位和固有频率。对于每个振荡器 $i in cal(P)_s$，让 $e_i = theta_i - phi_s$ 定义给定簇 $cal(P)_s$、$s = overline(1 \, m)$ 内的相对相位误差。那么， $Sigma \( tilde(mu) \, mu \)$ 可以重写为以下形式：

#eqblock("5a", $dot(phi)_s & = macron(w)_s + sum_(j in cal(P)_s) a_(i_s j) k_(i_s j) sin e_j + sum_(r eq.not s) sum_(j in cal(P)_r) a_(i_s j) k_(i_s j) sin \( e_j + phi_r - phi_s \) \, s = overline(1 \, m) \,$)

#eqblock("5b", $dot(e)_i & = w_i - macron(w)_s + sum_(j in cal(P)_s) [a_(i j) k_(i j) sin \( e_j - e_i \) - a_(i_s j) k_(i_s j) sin e_j] & med\
 & quad + sum_(r eq.not s) sum_(j in cal(P)_r) [a_(i j) k_(i j) sin \( e_j - e_i + phi_r - phi_s \) - a_(i_s j) k_(i_s j) sin \( e_j + phi_r - phi_s \)]\
 & #h(2em) #h(2em) #h(2em) #h(2em) #h(2em) #h(2em) #h(2em) #h(2em) #h(2em) #h(2em) thin thin forall i in cal(P)_s \\ { i_s } \, thin s = overline(1 \, m) \,$)

#eqblock("5c", $dot(k)_(i j) & = - gamma k_(i j) + mu Gamma \( e_j - e_i + phi_r - phi_s \) quad forall i in cal(P)_s \, thin forall j in cal(P)_r \, thin s eq.not r \, s \, r = overline(1 \, m) \,$)

#eqblock("5d", $dot(k)_(i j) & = - gamma k_(i j) + tilde(mu) Gamma \( e_j - e_i \) thin #h(2em) #h(2em) #h(2em) #h(2em) #h(2em) quad quad forall i \, j in cal(P)_s \, thin i eq.not j \, thin s = overline(1 \, m) .$)

对于具有自适应耦合的 Kuramoto 网络，系统（5）是系统（2）的对应部分，并且它具有与系统（4）相同数量的方程。方程 (5a) 描述了 m 个任意选择的振荡器（每个簇中一个）的动力学。方程（5b）描述了每个簇内的误差动态。方程（5c）描述了不同集群的节点之间的耦合强度的动态。最后，（5d）描述了簇内耦合强度的动态。设 $phi = \( phi_1 \, dots.h \, phi_m \)^top in cal(T)_m$ 和 $e = \( e_(i_1^1) \, dots.h \, e_(i_(n_m)^m) \)^top in bb(R)^(N - m)$ 为收集所有簇相位的向量 $phi_i$、$i = overline(1 \, m)$ 和所有簇内相对相位误差 $e_i$、$i in cal(P)_s \\ { i_s }$、$s = overline(1 \, m)$。类似地，所有簇间和簇内耦合强度分别收集到向量 $k^(i n t e r) in bb(R)^(c_(o u t))$ 和 $k^(i n t r a) in bb(R)^(c_(i n))$ 和 $k = \( k^(i n t e r)^top \, k^(i n t r a)^top \)^top$。根据定义 2，如果系统 (5) 具有不变的环形流形，则网络 $Sigma \( tilde(mu) \, mu \)$ 中的多簇行为是可能的

#eqblock("6", $cal(M) = { \( e \, k \, phi \) in bb(R)^(N - m) times bb(R)^(c_(i n) + c_(o u t)) times cal(T)_m : e = 0 \, thin k = u \( phi \) \, thin phi in cal(T)_m }$)

对于某些 $u in C \( cal(T)_m \)$。该不变流形对应于耦合强度 k 的振荡行为，在簇内保持零相位误差 e。在\[14\]中，已经表明簇间耦合强度不能收敛到某个恒定值（例如d），同时保证相位误差收敛到零，即${ \( e \, k \, phi \) in bb(R)^(N - m) times bb(R)^(c_(i n) + c_(o u t)) times cal(T)_m : e = 0$, $k = d$, $phi in cal(T)_m }$ 对于任何常数 $d in bb(R)^(c_(i n) + c_(o u t))$ 不是 (5) 的不变集。因此，簇间耦合强度的振荡行为对于（4）中多簇形成的出现是必要的。

按照\[14\]中定理3的证明步骤，可以得到以下结果。

（改编自 \[14\]，定理 3）令以下条件对于系统 $Sigma \( tilde(mu) \, mu \)$ 和给定分区 $cal(P)$ 成立：

#nlist(([(A1) 对于任何 $s = overline(1 \, m)$ 和对于任何 $i \, j in cal(P)_s$，它认为 $w_i = w_j$，],
  [(A2) 对于任何 $s \, r = overline(1 \, m)$, $s eq.not r$ 存在常量 $c_(s r) in bb(N)$，使得对于任何 $i in cal(P)_s$$sum_(j in cal(P)_r) a_(i j) = c_(s r) \,$],
  [(A3) 给定 $c_(m a x) := max_(s = overline(1 \, m)) sum_(r eq.not s) c_(s r)$ 则认为 $w_(m i n) - mu gamma^(- 1) delta c_(m a x) > 0$ (7) 和$4 mu / gamma^2 delta sqrt(c_(o u t)) sum_(s \, r = overline(1 \, m)\
s eq.not r) c_(s r) frac(w_(m a x) + mu gamma^(- 1) delta c_(m a x), w_(m i n) - mu gamma^(- 1) delta c_(m a x)) < 1 .$ (8)],))

#eqblock("14", $sum_(j in cal(P)_r) a_(i j) = c_(s r) \,$)

#eqblock("7", $w_(m i n) - mu gamma^(- 1) delta c_(m a x) > 0$)

#eqblock("8", $4 mu / gamma^2 delta sqrt(c_(o u t)) sum_(s \, r = overline(1 \, m)\
s eq.not r) c_(s r) frac(w_(m a x) + mu gamma^(- 1) delta c_(m a x), w_(m i n) - mu gamma^(- 1) delta c_(m a x)) < 1 .$)

然后，系统（5）有一个不变的环形流形 $cal(M)$，它对应于由分区 $Sigma \( tilde(mu) \, mu \)$ 定义的 $cal(P)$ 的 m 簇行为。

证明基于环面动力系统非线性扩展的不变环面微扰理论。我们建议感兴趣的读者参考专着 \[22, 38\]，它们提供了多频振荡数学理论的基础知识，以及论文 \[11, 33, 37\]，它们解决了相应常微分方程右侧扰动下不变环面问题的 Green-Samoilenko 函数的持久性。这些概念与振荡器网络同步分析的关系在\[14\]中讨论。 $square.stroked.tiny$

条件（A1）-（A3）允许以下解释：

#blist(([(A1) 要求每个簇内的固有频率相等。],
  [(A2) 要求来自不同集群 $cal(P)_s$、$cal(P)_r$ 的给定集群 $r eq.not s$ 内每个节点的传入链接数量相同。条件(A2)仅限制链接的数量，并且不要求相应的邻接矩阵具有任何对称性。值得强调的是，网络中多簇行为的出现通常不需要簇内耦合，因为（A2）仅限制簇间连接的结构。],
  [(A3)建立了振荡器的固有频率、塑性参数$mu \, gamma \, delta$和簇间互连拓扑之间的关系。验证此条件的程序将在示例 1 中进行演示。],))

为了导出流形 $cal(M)$ 渐进稳定性的充分条件，引入以下辅助符号： 对于给定簇 $cal(P)_s$，$s = overline(1 \, m)$，令

#blist(([$n_s$ 是集合 $cal(P)_s$ 中元素的数量；],
  [$cal(G)_s subset cal(G)$ 是对应于 $cal(P)_s$ 的节点和簇内连接的子图，即 $cal(G)_s = { \( cal(P)_s \, cal(E)_s \) : cal(E)_s = cal(P)_s times cal(P)_s inter cal(E) } \;$],
  [$A_s$ 是 $cal(G)_s$ 的邻接矩阵。],))

#eqblock("17", $cal(G)_s = { \( cal(P)_s \, cal(E)_s \) : cal(E)_s = cal(P)_s times cal(P)_s inter cal(E) } \;$)

为了定义 $cal(G)_s$ 相对于节点 $i_s$ 的剩余连通性，根据规则 $cal(P)_s = { i_1^s \, dots.h \, i_(k_s)^s \, dots.h \, i_(n_s)^s }$ 枚举每个簇内的节点，其中$i_(k_s)^s = i_s$，即所选节点$i_s$在集群$k_s$中具有序号$cal(P)_s$。然后，让

#blist(([$A_s^(-)$ 是一个 $\( n_s - 1 \) times \( n_s - 1 \)$ 维矩阵，由 $A_s$ 移除其第 $k_s$ 行和列而构造；],
  [$tilde(A)_s$ 是残差邻接矩阵。节点 $i_s$，即],))

#eqblock("9", $tilde(A)_s = A_s^(-) - mat(delim: "(", a_(i_s i_1^s),  dots.h,  a_(i_s i_(k_s - 1)^s),  a_(i_s i_(k_s + 1)^s),  dots.h,  a_(i_s i_(n_s)^s); a_(i_s i_1^s),  dots.h,  a_(i_s i_(k_s - 1)^s),  a_(i_s i_(k_s + 1)^s),  dots.h,  a_(i_s i_(n_s)^s); dots.v,  med,  dots.v,  dots.v,  med,  dots.v; a_(i_s i_1^s),  dots.h,  a_(i_s i_(k_s - 1)^s),  a_(i_s i_(k_s + 1)^s),  dots.h,  a_(i_s i_(n_s)^s))$)

#blist(([$D_s$ 为 $A_s$ 的度矩阵，即对角线元素等于 $A_s$ 对应行中所有元素之和的对角矩阵，而 $D_s^(-)$ 为 $\( n_s - 1 \) times \( n_s - 1 \)$ 维矩阵，从 $D_s$ 删除其第 $k_s$ 行和列。],))

（改编自\[13\]，定理2）让网络$Sigma \( tilde(mu) \, mu \)$满足定理1的条件(A1)、(A2)和(A3)，即存在与分区给出的网络的多簇行为相对应的同步不变环形流形$cal(M)$ $cal(P)$。如果

#nlist(([(A4) 对于每个 $s = overline(1 \, m)$$upright("sign") thin Gamma \( 0 \) upright("Re") thin lambda (tilde(A)_s - D_s^(-)) < 0 \,$ (10)],))

#eqblock("10", $upright("sign") thin Gamma \( 0 \) upright("Re") thin lambda (tilde(A)_s - D_s^(-)) < 0 \,$)

则存在 $mu_0 lt.eq mu$ 使得对于所有 $nu < mu_0$ 对应于 $Sigma \( tilde(mu) \, nu \)$ 多聚类的不变环形流形是局部渐近稳定的。

“稳定性条件”(A4) 取决于评估为零的可塑性函数 $Gamma$ 的值（有时称为学习规则）以及由邻接矩阵 A 的那些元素构成的矩阵的特征值，这些元素对应于簇内连接。这与限制互连图 $cal(G)$ 的簇间连通性的“存在条件”(A2) 形成了至关重要的对比。

以下示例演示了定理 1 和 2 的用法：

考虑具有邻接矩阵的 $N = 7$ Kuramoto 振荡器 (4) 网络

#eqblock("20", $A = mat(delim: "(", 0,  1,  0,  0,  1,  0,  0; 0,  0,  1,  0,  0,  0,  1; 1,  0,  0,  1,  0,  0,  0; 0,  1,  0,  0,  1,  0,  0; 0,  1,  0,  0,  0,  1,  0; 0,  0,  1,  0,  0,  0,  1; 0,  0,  1,  1,  0,  0,  0; #none) \,$)

自然频率 $w = \( 0.5 \, 0.5 \, 0.5 \, sqrt(0.8) \, sqrt(0.8) \, sqrt(0.8) \, sqrt(0.8) \)^top$，塑性参数 $gamma = 0.2$，$tilde(mu) = mu = 0.001$，赫布学习规则 $Gamma \( s \) = cos \( s \)$，以及所需的二簇划分 $cal(P) = { 1 \, 2 \, 3 } union { 4 \, 5 \, 6 \, 7 }$。

由于w的选择，条件(A1)得到满足。集群 $cal(P)_1$ 中的每个节点都恰好有一个来自集群 $cal(P)_2$ 节点的传入链接，反之亦然。因此，最终的互连拓扑满足条件（A2），并且网络满足（A3），具有特征$c_(o u t) = 7$、$c_(m a x) = c_12 = c_21 = 1$、$delta = 1$。确实，

#eqblock("21", $w_(m i n) - mu gamma^(- 1) delta c_(m a x) = 1 / 2 - 0.001 / 0.2 = 0.495 > 0$)

和

#eqblock("22", $4 mu / gamma^2 delta sqrt(c_(o u t)) sum_(s \, r = overline(1 \, m)\
s eq.not r) c_(s r) frac(w_(m a x) + mu gamma^(- 1) delta c_(m a x), w_(m i n) - mu gamma^(- 1) delta c_(m a x)) approx 0.9615 < 1 .$)

定理1的所有条件都满足。从定理 2 的条件 (A4) 可以得出二簇形成的渐近稳定性。为此，簇 $k_1$ 和 $k_2$ 的节点 3 和 7 分别被选择为 $cal(P)_1$ 和 $cal(P)_2$。由于 $upright("sign") thin Gamma \( 0 \) = upright("sign") thin cos \( 0 \) = 1 > 0$，簇 $cal(P)_1$ 的 (A4) 为

这样

#eqblock("23", $upright("Re") thin lambda \( tilde(A)_1 - D_1^(-) \) = upright("Re") thin lambda mat(delim: "(", - 2,  1; - 1,  - 1) = upright("Re") thin #scale(x: 120%, y: 120%)[\(] - 3 / 2 plus.minus sqrt(3) / 2 i #scale(x: 120%, y: 120%)[\)] < 0 .$)

对于簇 $cal(P)_2$，条件 (A4) 为

因此

#eqblock("24", $upright("Re") thin lambda \( tilde(A)_2 - D_2^(-) \) = upright("Re") thin lambda mat(delim: "(", - 2,  1,  0; - 1,  - 1,  1; - 1,  0,  - 1) = \[upright("Re") thin \( - 1 plus.minus i \)\
upright("Re") thin \( - 2 \) < 0 .$)

定理1和定理2的所有条件(A1)-(A4)都满足。仿真结果如图 1 和 2 所示。如图 1 和图 2 所示。特别是，图 1 中的数值模拟证明了定理 2 的结论，并表明从不变环形流形附近（对应于所需的振荡器多簇行为）开始，所考虑的 Kuramoto 网络的耦合强度和相位误差收敛到该流形。图 2 描绘了图 $cal(G)$ 在模拟开始 ($t = 0$) 和结束 ($t = 500$) 时的两个快照。

#figimg("1", [左图：簇内相位误差 $e_i$, $i = overline(1 \, N)$ 绝对值的演变。所有 $e_i \( t \) arrow.r_()^(t arrow.r oo) 0$、$i = overline(1 \, N)$ 对应于不变环形流形 $cal(M)$ 的渐近稳定性以及由分区 $cal(P)$ 给出的二簇形成的出现。右图：耦合强度$k_(i j)$的演变。簇内耦合强度收敛到恒定值，簇间耦合表现出准周期振荡。由于选择了合理独立的固有频率，这些振荡在时间上不是周期性的], "/figures/ch16_fig01.png", width: 95.3%)

#figimg("2", [模拟开始时（左图）和结束时（右图）的图表 $cal(G)$ 的快照。节点的颜色代表它们的阶段。右图中，蓝色连接表示簇内链路，其耦合强度收敛于恒定值。浅灰色链接对应于振荡的簇间耦合（另请参见图 1）。右图中的红色和橙色节点形成两个不同的簇], "/figures/ch16_fig02.svg", width: 95.3%)

#h2([3　复杂动力学的同步])

本节致力于复杂动力学的同步分析。特别是，我们解决了蔡氏振子集合产生的混沌行为的同步问题，以及格雷-斯科特反应扩散偏微分方程模型产生的时空模式的主从同步问题。除了同步的理论结果之外，这两个问题都在数值模拟中得到了说明。

混沌系统的同步由于其广泛的应用，在过去几十年中得到了深入研究\[2, 27, 31, 32\]，例如在安全通信\[1, 41, 48\]、激光物理\[28\]和生物医学工程\[40\]中。在这种背景下，蔡氏环路似乎是最有趣的探索对象之一，因为尽管其结构简单，但它却表现出极其丰富的动力学行为和各种分叉现象。正如\[46\]中所指出的，对耦合蔡氏振荡器的同步性的研究可能有助于理解更一般类型的混沌系统网络中出现的复杂动力学现象。

\[7, 8, 9, 44, 46, 51\] 研究了两个线性耦合 Chua 振荡器的同步。在\[47\]中提出了一种用于电阻耦合非线性振荡器网络同步的图谱方法，并且其中获得了同步所需的耦合电导的上限。在本章中，我们提出了仅通过第一状态坐标与静态非线性耦合互连的 $N in bb(N)$ Chua 振荡器网络同步的充分条件。我们的条件提供了网络互连拓扑、非线性耦合函数特性和 Chua 电路参数之间的权衡，以实现同步。昆虫。 3.1.1，定义了所考虑的网络并阐述了同步的主要问题。然后，我们提出了满足所谓扇区条件（见方程（15））的具有静态非线性耦合的$N in bb(N)$耦合蔡氏振荡器的同步充分条件（见方程（15）），并提供了一个数值例子来说明导出条件的用法。

我们考虑扩展 Chua 电路

#eqblock("11a", $dot(xi)_1 & = alpha \[ - xi_1 + xi_2 - phi.alt \( xi_1 \) \] + u \, & xi_1 \( 0 \) = xi_10$)

#eqblock("11b", $dot(xi)_2 & = xi_1 - xi_2 + xi_3 \, & xi_2 \( 0 \) = xi_20$)

#eqblock("11c", $dot(xi)_3 & = - beta xi_2 - gamma xi_3 \, & xi_3 \( 0 \) = xi_30$)

#eqblock("11d", $y & = xi_1$)

具有标量分段线性函数

#eqblock("29", $phi.alt \( s \) = a s + 1 / 2 \[ b - a \] \[ \| s + 1 \| - \| s - 1 \| \] quad forall s in bb(R)$)

和参数 $alpha \, beta > 0 \, gamma gt.eq 0$, $a < b < 0$，或矩阵形式为

#eqblock("12a", $dot(x) & = P x + b u + f \( x \) \, & x \( 0 \) = x_0$)

#eqblock("12b", $y & = c^T x$)

状态为 $x \( t \) = mat(delim: "[", xi_1 \( t \), xi_2 \( t \), xi_3 \( t \))^T in bb(R)^3$， $x_0 = mat(delim: "[", xi_10, xi_20, xi_30)^T in bb(R)^3$，外部输入 $u \( t \) in bb(R)$，稍后将用于互连 Chua 振荡器，以及矩阵 $P$ 和向量 $f \, b \, c$ 给出

#eqblock("32", $P = mat(delim: "[", - alpha,  alpha,  0; 1,  - 1,  1; 0,  - beta,  - gamma) \, quad f \( x \) = mat(delim: "[", - alpha phi.alt \( xi_1 \); 0; 0) \, quad b = c = mat(delim: "[", 1; 0; 0) .$)

现在，考虑由图 $N in bb(N)$ 描述的 $cal(G) = \( cal(V) \, cal(E) \)$ 节点网络，其中节点集 $cal(V)$ 和边集 $cal(E)$，因此 $\| cal(V) \| = N$。令关联的邻接矩阵由 $A = { a_(i j) }_(i \, j = 1 \, dots.h \, N)$ 给出，主对角线为零。然后，应用输出反馈

#eqblock("33", $u_i = - sum_(j = 1)^N a_(i j) k \( y_i - y_j \) \, quad i = overline(1 \, N)$)

具有任意非线性局部 Lipschitz 连续耦合函数 $k : bb(R) arrow.r bb(R)$，$N in bb(N)$ 耦合 Chua 振荡器的动力学可写为

#eqblock("13", $dot(x)_i & = A x_i - b sum_(j = 1)^N a_(i j) k \( y_i - y_j \) + f \( x_i \) \, quad x_i \( 0 \) = x_(i 0)\
y_i & = c^T x_i \,$)

$i = 1 \, dots.h \, N$。对于任何给定的 $eta in bb(R)^(3 N)$ 令 $x = \( x_1 \, dots.h \, x_N \) : bb(R) arrow.r bb(R)^(3 N)$ 表示满足初始条件 $x \( 0 \) = eta$ 的 (13) 的解。 (3) 右边的 Lipschitz 连续性保证了任意初始值 $eta in bb(R)^(3 N)$ 解的存在性和唯一性。

与该网络相关，考虑相对于节点 1 的相对同步误差

#eqblock("14", $e_i = x_i - x_1 \, quad i = overline(1 \, N) .$)

任意节点 i 和 j 之间的相对误差 $e_(i j)$ 可以使用相对误差 $e_i$ 和 $e_j$ 来表示

#eqblock("36", $e_(i j) = x_i - x_j = x_i - x_1 - \( x_j - x_1 \) = e_i - e_j .$)

因此，不必分析连接节点之间的 $frac(N \( N - 1 \), 2)$ 相对误差 $e_(i j)$，而是考虑 $N - 1$ 误差 $e_i \, thin i = overline(2 \, N)$ 的行为就足够了。

接下来要解决的问题在于为系统参数、非线性耦合函数 k 和网络拓扑提供充分的条件，以确保 $N in bb(N)$ 耦合 Chua 振荡器的同步，即误差范数 $e_i$ 全局收敛到零：

#eqblock("37", $lim_(t arrow.r oo) bar.v.double e_i \( t \) bar.v.double = 0 \, quad i = overline(2 \, N) .$)

我们考虑 Lipschitz 连续奇偶耦合 $k : bb(R) arrow.r bb(R)$ 满足扇形条件的特殊情况：设存在两个常数 $k_1 \, k_2 gt.eq 0$ 和 $k_2 gt.eq k_1 gt.eq 0$，使得对于所有 $s in bb(R)$：

#eqblock("15", $k \( s \) s gt.eq 0 \, quad k \( - s \) = - k \( s \) \, quad k_1 \| s \| lt.eq \| k \( s \) \| lt.eq k_2 \| s \| .$)

另外，定义以下辅助矩阵

#eqblock("39", $cal(A)_1 = mat(delim: "[", 0,  \| a_23 \|,  dots.h.c,  \| a_(2 N) \|; \| a_32 \|,  0,  dots.down,  \| a_(3 N) \|; dots.v,  dots.down,  dots.down,  dots.v; \| a_(N 2) \|,  \| a_(N 3) \|,  dots.h.c,  0) \, thin cal(A)_2 = mat(delim: "[", 0,  \| a_23 - a_13 \|,  dots.h.c,  \| a_(2 N) - a_(1 N) \|; \| a_32 - a_12 \|,  0,  dots.down,  \| a_(3 N) - a_(1 N) \|; dots.v,  dots.down,  dots.down,  dots.v; \| a_(N 2) - a_12 \|,  \| a_(N 3) - a_13 \|,  dots.h.c,  0)$)

主对角线为零，$\( N - 1 \) times \( N - 1 \)$–维单位矩阵 I，以及 $K = upright("diag") { kappa_2 \, dots.h \, kappa_N }$，其中 $kappa_i = sum_(j = 1)^N a_(i j)$ 表示节点的度数$i = overline(1 \, N)$。整个网络同步的充分条件可以用下面定义的矩阵 M 的特征值来表示，该矩阵 M 与振荡器的参数、耦合函数和互连拓扑相互关联。

（改编自 \[15\]，定理 3）令矩阵

#eqblock("40", $M = mat(delim: "[", - \( alpha - alpha \| a \| \) I - k_1 K + \( k_2 - k_1 \) cal(A)_1 + k_2 cal(A)_2,  alpha I; I,  - mu_0 I)$)

是赫尔维茨，其中

#eqblock("41", $mu_0 = frac(1 + gamma, 2) - upright("Re") thin #scale(x: 180%, y: 180%)[\(] sqrt(frac(\( 1 + gamma \)^2, 4) - \( gamma + beta \)) #scale(x: 180%, y: 180%)[\)] .$)

然后，具有满足(15)的非线性耦合k的Chua振荡器(13)的状态之间的同步误差(14)以指数方式收敛到零。

考虑一个在其节点中托管 $N = 20$ 相同 Chua 振荡器 (13) 的完整图。振荡器通过非线性耦合连接

#eqblock("16", $k \( s \) = 3 s + arctan s quad upright("for all") quad s in bb(R) \,$)

振荡器的参数为 $alpha = 15.61 \, thin beta = 25.581 \, thin gamma = 0 \, thin a = - 1.142 \, b = - 0.715 .$ 这些参数对应于具有双滚动吸引子 \[34\] 的每个振荡器的混沌行为（见图 3（左））。所考虑的非线性耦合强度（16）满足扇形条件（15），其中常数为$k_1 = 3$和$k_2 = 4$。对于所选的网络参数，定理 3 中的矩阵 M 为

其中 表示零 $\( N - 1 \) times \( N - 1 \)$ 矩阵，表示 $\( N - 1 \)$ 维向量 $mat(delim: "(", 1, 1, dots.h.c, 1)^top$。 M 的特征值位于复平面 $bb(C)$ 的开左半平面中，因此 $upright("Re") thin \( lambda \( M \) \) in \[ - 56.0643 \, - 0.0748 \]$。因此，根据定理 3，我们得出结论，振荡器实现了同步。振荡器的状态演化如图 3（右）所示。

#figimg("3", [左图：混沌蔡氏振荡器的双滚动吸引子。右图：示例 2 中的 $N = 20$ 耦合 Chua 振荡器的时间演化], "/figures/ch16_fig03.svg", width: 95.3%)

Gray-Scott 模型 \[17, 21\] 是复杂等温自催化反应模型的简单原型，由一对耦合反应扩散方程控制

#eqblock("17a", $partial_t a & = D_a partial_z^2 a - a b^2 + alpha \( 1 - a \)$)

#eqblock("17b", $partial_t b & = D_b partial_z^2 b + a b^2 - \( alpha + beta \) b$)

具有齐次诺伊曼（非通量）边界条件

#eqblock("17c", $partial_z a \( t \, 0 \) & = partial_z a \( t \, L \) = 0 \, quad t gt.eq 0$)

#eqblock("17d", $partial_z b \( t \, 0 \) & = partial_z b \( t \, L \) = 0 \, quad t gt.eq 0$)

和初始条件由

#eqblock("17e", $a \( 0 \, z \) & = a_0 \( z \) \, quad z in Omega$)

#eqblock("17f", $b \( 0 \, z \) & = b_0 \( z \) \, quad z in Omega \,$)

其中 $a \( t \, z \) in bb(R)_(gt.eq 0)$ 和 $b \( t \, z \) in bb(R)_(gt.eq 0)$ 表示两种化学物质在时间 $t in \[ 0 \, oo \)$ 和位置 $z in Omega := \( 0 \, L \)$ 处的浓度，$L > 0$，参数$D_a \, D_b \, alpha$ 和 $beta$ 为正标量，初始条件为 $a_0 \, b_0 in L^2 \( Omega \)$。平方可积函数空间 $f : Omega arrow.r bb(R)^n$, $n in bb(N)$ 表示为 $L^2 \( Omega \)$ 并配备范数 $∥f∥ = \( integral_Omega \| f \( z \) \|^2 d z \)^(1 / 2)$，其中 $\| dot.op \|$ 表示绝对值或 $bb(R)^n$ 距离，具体取决于其参数是标量还是向量。

系统（17）可以响应稳态的有限振幅扰动而表现出各种不规则时空模式$\( a \, b \) = \( 1 \, 0 \)$\[10, 21\]（另参见图4）。其中包括各种复杂的动态机制，从稳态和固定周期解到行波、脉冲分裂和时空混沌行为。通过数学分析方法\[23, 24, 45\]、计算机模拟\[29, 30, 42, 43\]和实验\[19, 20\]报道和分析了格雷-斯科特模型在一维和二维空间域中的模式形成能力和潜在机制。

#figimg("4", [由方程式生成的典型模式。 (17) 在区间 (0, 2.5) 中，扩散系数为 $D_a = 2 dot.op 10^(- 4)$ 和 $D_b = 10^(- 4)$。模式 a 和 b 都来自相同的初始条件，但对于不同的参数 $alpha$, $beta$], "/figures/ch16_fig04.svg", width: 95.3%)

Gray-Scott模型产生的时空混沌行为的同步问题已在\[49, 50\]中通过脉冲控制技术得到解决。特别是，设计了一类钉扎脉冲控制器来稳定和同步时空混沌行为。本章讨论主从配置中时空模式的同步问题，其中主系统由格雷-斯科特模型（17）给出，从格雷-斯科特系统通过有限数量的空间位置耦合到原始系统。这种耦合作为主系统状态变量在相应位置的域内注入而进入从系统动态（详细信息请参见方程（19））。遵循直接依赖于原始偏微分方程描述的后期集总方法，我们检查了足以主从配置同步的最小耦合连接数，并另外分析了数值模拟的结果。在所考虑的设置中，从系统可以被视为主格雷-斯科特模型的一种特殊的逐点创新（PWI）观察者\[39\]。主系统和从系统之间的同步将对应于 PWI 估计器的观测误差收敛到零，并且可以使用\[12\]中的分析技术得出这种收敛的充分条件。

让主系统由(17)给出，并通过位置$m + 1$、$z = zeta_i in macron(Omega) := \[ 0 \, L \]$、$i = overline(0 \, m)$处的$m in bb(N)$空间位置耦合到从系统，使得$zeta_0 = 0$， $zeta_m = L$ 和 $z_i - z_(i - 1) = : d_i > 0$ 对于所有 $i = 1 \, dots.h \, m$。然后系统 (17) 配备输出

#eqblock("18", $y_i^a \( t \) = a \( t \, zeta_i \) \, quad y_i^b \( t \) = b \( t \, zeta_i \) \, quad t gt.eq 0 \, thin i = 0 \, dots.h \, m .$)

$m = 1$ 和 $d_1 = L$ 的特殊情况对应于仅边界耦合的可用性，即没有域内耦合点。从系统被定义为（17）的副本，在相应位置 $y_i^a \, y_i^b$、$zeta_i$ 处注入浓度 $i = 1 \, dots.h \, m$：

#eqblock("19a", $partial_t hat(a) & = D_a partial_z^2 hat(a) - hat(a) hat(b)^2 + alpha \( 1 - hat(a) \)$)

#eqblock("19b", $partial_t hat(b) & = D_b partial_z^2 hat(b) + hat(a) hat(b)^2 - \( alpha + beta \) hat(b)$)

#eqblock("19c", $hat(a) \( t \, zeta_i \) & = y_i^a \( t \) \, quad t gt.eq 0 \, quad i = overline(0 \, m)$)

#eqblock("19d", $hat(b) \( t \, zeta_i \) & = y_i^b \( t \) \, quad t gt.eq 0 \, quad i = overline(0 \, m)$)

#eqblock("19e", $hat(a) \( 0 \, z \) & = hat(a)_0 \( z \) \, quad z in Omega$)

#eqblock("19f", $hat(b) \( 0 \, z \) & = hat(b)_0 \( z \) \, quad z in Omega .$)

主要结果由以下定理给出。

（改编自\[12\]，定理1）令主从系统的初始条件$a_0 \, b_0 in L^2 \( Omega \)$和$hat(a)_0 \, hat(b)_0 in L^2 \( Omega \)$满足$0 lt.eq a_0 \( z \) \, b_0 \( z \) \, hat(a)_0 \( z \) \, hat(b)_0 \( z \) lt.eq 1$ 对于所有 $z in Omega$。那么，存在常数 $sigma_i > 0$, $i = overline(1 \, m)$ 使得主从系统的状态在 $L_2$ 意义上渐近同步，即

#eqblock("56", $lim_(t arrow.r oo) ∥a \( t \, dot.op \) - hat(a) \( t \, dot.op \)∥ = lim_(t arrow.r oo) ∥b \( t \, dot.op \) - hat(b) \( t \, dot.op \)∥ = 0 \,$)

前提是 $d_i lt.eq sigma_i$, $i = overline(1 \, m)$。

建设性证明基于\[12\]中提出的观察者设计技术。由此产生的常数 $sigma_i$ 提供了空间耦合位置之间的最大距离，从而实现两个 Gray-Scott 模型的全局同步，即满足定理 4 的任何初始条件的同步。 $square.stroked.tiny$

主系统 (17) 在域 $Omega = \( 0 \, 2.5 \)$ 中考虑，参数为 $D_a = 2 dot.op 10^(- 4) \, D_b = 1 dot.op 10^(- 4) \, alpha = 0.02 \, beta = 0.047$ 和初始条件 $\( a_0 \, b_0 \) = \( 1 \, 0 \)$扰动位置 $\( a_0 \( z \) \, b_0 \( z \) \) = \( 0.5 \, 0.25 \)$ 和 $z in \( 0.925 \, 1.05 \)$ 处的 $z in \( 1.925 \, 2.05 \)$ 以及 $\( a_0 \( z \) \, b_0 \( z \) \) = \( 0.25 \, 0.75 \)$在位置 $z in \( 0.25 \, 0.375 \)$。从系统 (19) 是 (17) 的副本，具有 6 个均匀分布的耦合位置。从系统的初始条件选择为稳定状态 $\( hat(a)_0 \, hat(b)_0 \) = \( 1 \, 0 \)$。图 5 给出了主系统和从系统行为的比较，图 6 给出了相应的同步误差。这些误差的范数收敛到零，如 $t arrow.r oo$。此外，图7描绘了3、6、11、51和126个均匀分布的耦合位置情况下的同步误差。这些数值模拟表明，耦合位置之间的间隙$d_i$越小，观测误差就越小，并且更快地收敛到0。

#figimg("5", [浓度 b 和 $hat(b)$ 演变的比较。六个等距耦合点用红叉标记（右图）], "/figures/ch16_fig05.svg", width: 95.3%)

#figimg("6", [6 个等距耦合点时的同步误差], "/figures/ch16_fig06.svg", width: 95.3%)

#figimg("7", [同步误差的 $L^2$ 范数之和的演变取决于 $t in \[ 0 \, 5000 \]$（左图）和 $t in \[ 0 \, 150 \]$（右图）等距耦合点的数量。由3个耦合点驱动的从系统不会收敛到主系统，而所有其他设置都会导致同步误差收敛到0，并且收敛速度随着耦合点数量的增加而增加], "/figures/ch16_fig07.png", width: 95.3%)

#h2([4　结论])

本章提供了三种本质上不同类型的振荡器网络的同步分析，即（i）具有自适应耦合的Kuramoto网络，（ii）通过非线性静态输出反馈项连接的Chua振荡器网络，以及（iii）两个格雷-斯科特反应扩散模型的主从配置。在振荡器的动态特性、耦合特性以及网络的互连拓扑方面，已经为这些网络中出现同步现象提供了充分的条件。理论结果得到数值案例研究的补充。

#h2([参考文献])

#reflist(([Argyris, A., Syvridis, D., Larger, L., Annovazzi-Lodi, V., Colet, P., Fischer, I., Garcia-Ojalvo, J., Mirasso, C.R., Pesquera, L., Shore, K.A.: Chaos-based communications at high bit rates using commercial fibre-optic links. Nature 438(7066), 343 (2005)],
  [Azar, A.T., Vaidyanathan, S., Ouannas, A.: Fractional Order Control and Synchronization of Chaotic Systems, vol. 688. Springer (2017)],
  [Balaguer, I.J., Lei, Q., Yang, S., Supatti, U., Peng, F.Z.: Control for grid-connected and intentional islanding operations of distributed power generation. IEEE Trans. Industr. Electron. 58(1), 147–157 (2010)],
  [Berner, R.: Patterns of Synchrony in Complex Networks of Adaptively Coupled Oscillators. Springer Nature (2021)],
  [Berner, R., Scholl, E., Yanchuk, S.: Multiclusters in networks of adaptively coupled phase oscillators. SIAM J. Appl. Dyn. Syst. 18(4), 2227–2266 (2019)],
  [Berner, R., Yanchuk, S., Schöll, E.: What adaptive neuronal networks teach us about power grids. Phys. Rev. E 103(4), 042315 (2021)],
  [Bowong, S., Tewa, J.J.: Practical adaptive synchronization of a class of uncertain chaotic systems. Nonlinear Dyn. 56(1–2), 57 (2009)],
  [Chen, F., Ji, G., Zhai, S., Wang, S., Zhou, S., Zhang, T.: Uncertain Chua system chaos synchronization using single variable feedback based on adaptive technique. In: Proceedings of the 2012 IEEE International Conference on Information and Automation (ICIA-2012), pp. 196–199 (2012)],
  [Chen, F., Zhang, C., Ji, G., Zhai, S., Zhou, S.: Chua system chaos synchronization using single variable feedback based on LaSalle invariance principal. In: Proceedings of the 2010 IEEE International Conference on Information and Automation (ICIA-2010), pp. 301–304 (2010)],
  [Doelman, A., Kaper, T.J., Zegeling, P.A.: Pattern formation in the one-dimensional Gray-Scott model. Nonlinearity 10(2), 523 (1997)],
  [Feketa, P., Perestyuk, Y.: Perturbation theorems for a multifrequency system with pulses. J. Math. Sci. 217(4) (2016). https:\/\/doi.org/10.1007/s10958-016-2988-6],
  [Feketa, P., Schaum, A., Meurer, T.: Distributed parameter state estimation for the Gray-Scott reaction-diffusion model. Systems 9(4) (2021). https:\/\/doi.org/10.3390/systems9040071],
  [Feketa, P., Schaum, A., Meurer, T.: Stability of cluster formations in adaptive Kuramoto networks. IFAC-PapersOnLine 54(9), 14–19 (2021)],
  [Feketa, P., Schaum, A., Meurer, T.: Synchronization and multicluster capabilities of oscillatory networks with adaptive coupling. IEEE Trans. Autom. Control 66(7), 3084–3096 (2021). https:\/\/doi.org/10.1109/TAC.2020.3012528],
  [Feketa, P., Schaum, A., Meurer, T., Michaelis, D., Ochs, K.: Synchronization of nonlinearly coupled networks of Chua oscillators. IFAC-PapersOnLine 52(16), 628–633 (2019). https:\/\/doi.org/10.1016/j.ifacol.2019.12.032],
  [Fell, J., Axmacher, N.: The role of phase synchronization in memory processes. Nat. Rev. Neurosci. 12(2), 105 (2011)],
  [Gray, P., Scott, S.: Autocatalytic reactions in the isothermal, continuous stirred tank reactor: Oscillations and instabilities in the system A$+$ 2B$arrow.r$3B; B$arrow.r$C. Chem. Eng. Sci. 39(6), 1087–1097 (1984)],
  [Ha, S.Y., Noh, S.E., Park, J.: Synchronization of Kuramoto oscillators with adaptive couplings. SIAM J. Appl. Dyn. Syst. 15(1), 162–194 (2016)],
  [Lee, K.J., McCormick, W., Ouyang, Q., Swinney, H.L.: Pattern formation by interacting chemical fronts. Science 261(5118), 192–194 (1993)],
  [Lee, K.J., McCormick, W.D., Pearson, J.E., Swinney, H.L.: Experimental observation of self-replicating spots in a reaction-diffusion system. Nature 369(6477), 215–218 (1994)],
  [McGough, J.S., Riley, K.: Pattern formation in the Gray-Scott model. Nonlinear Anal. Real World Appl. 5(1), 105–121 (2004)],
  [Mitropolsky, Y.A., Samoilenko, A.M., Kulik, V.L.: Dichotomies and Stability in Nonautonomous Linear Systems, Stability and Control: Theory, Methods and Applications, vol. 14. Taylor & Francis, London (2003)],
  [Morgan, D.S., Kaper, T.J.: Axisymmetric ring solutions of the 2D Gray-Scott model and their destabilization into spots. Phys. D 192(1–2), 33–62 (2004)],
  [Muratov, C., Osipov, V.V.: Static spike autosolitons in the Gray-Scott model. J. Phys. A 33(48), 8893 (2000)],
  [Ochs, K., Michaelis, D., Jenderny, S., Szymendera, M.K.: Kuramoto model with Hebbian learning mimics spatial correlations causing an optical illusion. In: 2021 IEEE International Midwest Symposium on Circuits and Systems (MWSCAS), pp. 36–39. IEEE (2021)],
  [Ochs, K., Michaelis, D., Roggendorf, J.: Circuit synthesis and electrical interpretation of synchronization in the Kuramoto model. In: 2019 30th Irish Signals and Systems Conference (ISSC), pp. 1–5. IEEE (2019)],
  [Ochs, K., Michaelis, D., Solan, E., Feketa, P., Schaum, A., Meurer, T.: Synthesis, design, and synchronization analysis of coupled linear electrical networks. IEEE Trans. Circuits Syst. I Regul. Pap. 67(12), 4521–4532 (2020)],
  [Ohtsubo, J.: Chaos synchronization and chaotic signal masking in semiconductor lasers with optical feedback. IEEE J. Quantum Electron. 38(9), 1141–1154 (2002)],
  [Ouyang, Q., Swinney, H.L.: Transition from a uniform state to hexagonal and striped Turing patterns. Nature 352(6336), 610–612 (1991)],
  [Pearson, J.E.: Complex patterns in a simple system. Science 261(5118), 189–192 (1993)],
  [Pecora, L.M., Carroll, T.L.: Synchronization of chaotic systems. Chaos: Interdiscip. J. Nonlinear Sci. 25(9), 097611 (2015)],
  [Pecora, L.M., Carroll, T.L., Johnson, G.A., Mar, D.J., Heagy, J.F.: Fundamentals of synchronization in chaotic systems, concepts, and applications. Chaos: Interdiscip. J. Nonlinear Sci. 7(4), 520–543 (1997)],
  [Perestyuk, M., Feketa, P.: On preservation of the invariant torus for multifrequency systems. Ukr. Math. J. 65(11), 1661–1669 (2014). https:\/\/doi.org/10.1007/s11253-014-0887-x],
  [Pivka, L., Wu, C.W., Huang, A.: Chua’s oscillator: a compendium of chaotic phenomena. J. Frankl. Inst. 331(6), 705–741 (1994)],
  [Rattenborg, N.C., Amlaner, C., Lima, S.: Behavioral, neurophysiological and evolutionary perspectives on unihemispheric sleep. Neurosci. & Biobehav. Rev. 24(8), 817–842 (2000)],
  [Rodrigues, F.A., Peron, T.K.D., Ji, P., Kurths, J.: The Kuramoto model in complex networks. Phys. Rep. 610, 1–98 (2016)],
  [Samoilenko, A.: Perturbation theory of smooth invariant tori of dynamical systems. Nonlinear Anal. Theory Methods Appl. 30(5), 3121–3133 (1997)],
  [Samoilenko, A.M.: Elements of the Mathematical Theory of Multi-frequency Oscillations, Mathematics and Its Applications (Soviet Series), vol. 71. Kluwer Academic Publishers Group, Dordrecht (1991)],
  [Schaum, A., Alvarez, J., Meurer, T., Moreno, J.: State-estimation for a class of tubular reactors using a pointwise innovation scheme. J. Process Control 60, 104–114 (2017)],
  [Strogatz, S.H.: Nonlinear Dynamics and Chaos: With Applications to Physics, Biology, Chemistry, and Engineering. CRC Press (2018)],
  [Tse, C., Lau, F.: Chaos-Based Digital Communication Systems. Operating Principles, Analysis Methods and Performance Evaluation (Springer, Berlin, 2004) (2003)],
  [Vigelius, M., Meyer, B.: Stochastic simulations of pattern formation in excitable media. PLoS ONE 7(8), e42508 (2012)],
  [Wang, W., Lin, Y., Yang, F., Zhang, L., Tan, Y.: Numerical study of pattern formation in an extended Gray-Scott model. Commun. Nonlinear Sci. Numer. Simul. 16(4), 2016–2026 (2011)],
  [Wang, X.F., Wang, Z.Q., Chen, G.: A new criterion for synchronization of coupled chaotic oscillators with application to Chua’s circuits. Int. J. Bifurc. Chaos 9(06), 1169–1174 (1999)],
  [Wei, J., Winter, M.: Asymmetric spotty patterns for the Gray-Scott model in $bb(R)^2$. Stud. Appl. Math. 110(1), 63–102 (2003)],
  [Wu, C.W., Chua, L.O.: A unified framework for synchronization and control of dynamical systems. Int. J. Bifur. Chaos 4(04), 979–998 (1994)],
  [Wu, C.W., Chua, L.O.: Application of graph theory to the synchronization in an array of coupled nonlinear oscillators. IEEE Trans. Circuits Syst. I: Fund. Theory Appl. 42(8), 494–497 (1995)],
  [Yang, T., Chua, L.O.: Impulsive stabilization for control and synchronization of chaotic systems: theory and application to secure communication. IEEE Trans. Circuits Syst. I: Fund. Theory Appl. 44(10), 976–988 (1997)],
  [Zhang, K.: Impulsive control of dynamical networks. Ph.D. thesis, University of Waterloo (2017)],
  [Zhang, K., Liu, X., Xie, W.C.: Impulsive control and synchronization of spatiotemporal chaos in the Gray–Scott model. In: Interdisciplinary Topics in Applied Mathematics, Modeling and Computational Science, pp. 549–555. Springer (2015)],
  [Zheng, Y., Liu, Z., Zhou, J.: A new synchronization principle and application to Chua’s circuits. Int. J. Bifurc. Chaos 12(4), 815 (2002)],))
