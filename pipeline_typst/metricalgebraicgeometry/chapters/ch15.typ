// 第 15 章 采样
#import "../style.typ": *
#import "../figures.typ": *

#[
#set par(spacing: 0.25em)

= 采样

本书从应用与计算视角研究代数簇的度量几何。现在把概率论加入其中。本章讨论从实簇 $X$ 采样。Asmussen 与 Glynn [10] 强调采样的重要性如下：“基于采样的计算方法是横跨数量庞大的不同应用领域的数值工具集中的基础部分”。

15.1 节把我们与拓扑数据分析联系起来。那里解释如何用采样计算 $X$ 的拓扑信息。15.2 节讨论具有密度保证的采样算法。其主力是快速求解与 $X$ 关联的多项式方程，即与线性子空间相交以及求 ED 临界点。15.3 节引入簇 $X$ 上的 Markov 核，它们指定在簇 $X$ 上行走的 Markov 链。离散状态空间上的 Markov 链在组合学与代数中很熟悉，现在状态空间 $X$ 是连续的，这需要一些读者可能不熟悉的分析。15.4 节用 Metropolis–Hastings 算法（算法 6）修改 $X$ 上的 Markov 链，以达到所需平稳分布。例如，若 $X$ 紧，我们可能关心从均匀分布采样。15.4 节解释如何做到这一点。节标题中的 Chow 暗指 Chow 形式。它们通过线性截面编码簇 $X$。在我们的概率设置中，$X$ 上的分布由 Grassmann 簇上的分布表示。这可视为 Chow 形式在随机代数几何中的解释。对所得采样算法类，我们提出缩写 *CMCMC*，即 Chow Markov Chain Monte Carlo（Chow 马尔可夫链蒙特卡洛）。

== 由有限样本计算同调

设 $X$ 是 $RR^n$ 中的实代数簇。目标是计算有限子集 $S subset X$，称为*样本*。曲线上的样本如图 15.1 所示。样本 $S$ 给出 $X$ 的离散逼近，可用于探索簇的性质。

#fig("15.1", [曲线 $X = {x^4 + y^4 - 2x^2 - 2 x y^2 - y + 1 = 0}$ 上的样本点。], image("../figures/fig-15-1.png", width: 88%))

例如，若 $g : X -> RR$ 是函数，可通过计算 $max_(s in S) g(s)$ 得到优化问题 $max_(x in X) g(x)$ 的下界。或者，假设 $X$ 具有有限体积，可用有限平均 $1\/abs(S) sum_(s in S) g(s)$ 估计平均值 $1/(op("vol")(X)) integral_(x in X) g(x) d x$。

下文使用环境空间 $RR^n$ 上的欧几里得距离 $d(x, y) = norm(x - y)$。这意味着我们用外蕴度量考虑簇 $X$。下一定义指簇 $X$ 上的此外蕴度量。

#defn("15.1")[
  若对所有 $x in X$，存在 $s in S$ 使 $d(x, s) < epsilon$，则称 $X$ 的有限子集 $S$ 在 $X$ 中 *$epsilon$-稠密*。若成立，也称 $S$ 为 $X$ 的 *$epsilon$-样本*。
]

本节计算代数簇 $X$ 上的随机样本。计算中可以把 $X$ 替换为其光滑轨迹 $op("Reg")(X)$，并从流形 $op("Reg")(X)$ 采样。为保持记号简单，本章始终假设簇 $X$ 光滑。它是嵌入欧几里得空间 $RR^n$ 的流形。

首先回顾 Niyogi、Smale 与 Weinberger [138] 的定理。它给出从有限样本 $S$ 计算 $X$ 同调的条件。思想是计算 $epsilon$-样本 $S$ 的 $epsilon$-球并 $U = union_(s in S) B_epsilon (s)$ 的同调。球并 $U$ 的同调群可由关联的 Čech 复形计算。该定理解释为使此方法有效，$epsilon$ 必须多小。

#thm("15.2")[
  设 $epsilon > 0$，$S$ 是 $X$ 的 $epsilon$-样本，记 $U = union_(s in S) B_epsilon (s)$ 为所有 $epsilon$-球之并。若 $epsilon < sqrt(3)/sqrt(20) tau (X)$，其中 $tau (X)$ 是可达性，则 $X$ 是 $U$ 的形变收缩。此时 $X$ 的同调等于 $U$ 的同调。
]

#proof[ 见 [138, 命题 3.1]。  ]

Di Rocco、Eklund 与 Gäfvert [56] 证明，在定理 15.2 中可达性 $tau (X)$ 可替换为*局部可达性* $tau (x)$。对 $x in X$，局部可达性定义为量

#eqn("15.1")[$ tau (x) := sup { r >= 0 divides "每个" u in B_r (x) "在" X "上有唯一最近点" }. $]

因此局部可达性 $tau (x)$ 是从点 $x in X$ 到中轴 $op("Med")(X)$ 的距离；参见第 7 章。全局可达性 $tau (X)$ 以每点的局部可达性为上界；事实上 $tau (X) = inf_(x in X) tau (x)$。因此，用局部可达性代替全局可达性来给出 $epsilon$ 的上界可以产生显著差别。[56] 的结果是：若对 $epsilon$-样本 $S subset X$ 中的所有点 $s$ 有 $epsilon < 5/4 tau (s)$，则 $X$ 是 $U = union_(s in S) B_epsilon (s)$ 的形变收缩。

若只求低维同调，则可以放宽对 $epsilon$ 的条件。首先需要 *$k$-瓶颈*概念。对有限子集 $B subset X$，令 $Gamma(B)$ 表示 $RR^n$ 中到 $B$ 中所有点等距的点的子集。它是仿射线性空间。

#defn("15.3")[
  设 $B = {x_1, ..., x_k} subset X$，$k >= 2$。令 $L_i := x_i + N_(x_i) X$ 表示 $X$ 在 $x_i$ 处的仿射法空间。若 $L_1 inter ··· inter L_k inter Gamma(B) inter op("conv")(B) != emptyset$，则称 $B$ 是 $X$ 的 *$k$-瓶颈*。$B$ 的宽度为

  #dmath[$ ell (B) := inf_(u in Gamma(B)) d(x_1, u). $]
]

直观上，$k$-瓶颈识别在 $X$ 上恰有 $k$ 个最近点的数据点 $u in RR^n$。凸性条件蕴涵 $u$ 位于各 $x_i$ 的“中间”而非外部。例如，$X$ 的 2-瓶颈正是 7.1 节研究的瓶颈。

簇 $X$ 的*弱特征尺寸* $op("wfs")(X)$ 是 $k$-瓶颈的最小宽度：

#dmath[$ op("wfs")(X) := min_(2 <= k <= op("EDdegree")(X)) inf { ell (B) divides B "是" X "的" k "-瓶颈" }. $]

弱特征尺寸总大于等于可达性。原因是对 $k$-瓶颈 $B = {x_1, ..., x_k}$，当 $epsilon > ell (B)$ 时指数映射 $phi_epsilon$（见 (6.12)）不能单射。事实上，若成立，则满足 $ell (B) = d(x_1, u)$ 的点 $u in Gamma(B)$ 在 $phi_epsilon$ 下的纤维中有 $k$ 个点 $(x_1, v_1), ..., (x_k, v_k)$。

对下一定理，固定 $epsilon > 0$ 与有限集 $S subset RR^n$。如下定义顶点集为 $S$ 的二维单纯复形 $C$。对 $x, y in S$，对 ${x, y}$ 是 $C$ 的边，当且仅当以下两个度量条件中至少一个成立：

#numlist((
  [$d(x, y) <= 2 epsilon$，或],
  [$d(x, y) <= sqrt(8) epsilon$，且存在 $z in S$ 使 $d(x, z) <= 2 epsilon$ 且 $d(y, z) <= 2 epsilon$。],
))

把顶点为 $x, y, z in S$ 的三角形加入 $C$，当且仅当 $x$ 与 $y$、$x$ 与 $z$、$y$ 与 $z$ 之间都有边。所得结果称为（尺度 $epsilon$ 的）*Vietoris–Rips 复形*。下述在 [56] 中证明。

#thm("15.4")[
  设 $S subset X$ 是 $epsilon$-样本，其中 $epsilon < op("wfs")(X)$。设 $C$ 为上述 Vietoris–Rips 复形。则 $H_0 (X) tilde.eq H_0 (C)$ 且 $H_1 (X) tilde.eq H_1 (C)$。
]

#rem("15.5")[
  定理 15.4 基于 [46, 定理 1]。这里 Chazal 与 Lieutier 证明，对 $epsilon < op("wfs")(X)$，管状邻域 $union_(x in X) B_epsilon (x)$ 与 $X$ 同伦等价。
]

拓扑数据分析关心数据空间 $X$ 的同调。可以尝试从 $epsilon$-样本计算它。困难在于事先确定 $epsilon$。输入是 $X$ 的某种表示，例如定义 $X$ 的多项式方程组。困难在于，为可靠选择 $epsilon$，需要计算 $X$ 的一些不变量，例如可达性 $tau (X)$、各点 $s in X$ 处的局部可达性 $tau (s)$、$k$-瓶颈及其宽度，或弱特征尺寸 $op("wfs")(X)$。所有这些都是度量代数几何中的计算，基于前几章解释的内容。

== 带密度保证的采样

本节介绍两种保证在盒子中计算 $epsilon$-样本的采样算法。输入是 $RR^n$ 中的簇 $X$。两种算法都计算 $X inter R$ 的样本，其中

#dmath[$ R = [a_1, b_1] times ··· times [a_n, b_n] subset RR^n. $]

若 $X$ 紧，则希望使用包含簇 $X$ 的盒子 $R$。为计算这样的 $R$，先随机采样一点 $u in RR^n$。然后计算 $X$ 上关于 $u$ 的 ED 临界点，即欧几里得距离函数 $X -> RR$、$x |-> d(x, u)$ 的临界点。由此推断 $r := max_(x in X) d(x, u)$，并令 $R$ 为以 $u$ 为中心、边长为 $2r$ 的盒子。或者，可以在 $X$ 上极大化与极小化 $n$ 个坐标函数，给出带有最优值 $a_1, b_1, ..., a_n, b_n$ 的盒子。

介绍的第一个采样算法归功于 Dufresne、Edwards、Harrington 与 Hauenstein [65]。固定盒子 $R$。从 $X inter R$ 采样的基本思想是采样点 $u in RR^n$，然后收集关于 $u$ 的 ED 临界点。因此该方法的复杂性取决于簇 $X$ 的欧几里得距离度。

[65] 中的算法递归地把盒子 $R$ 的边二等分，从而把 $R$ 分成 $2^n$ 个子盒。此外，实现一个数据库 $cal(D)$，包含关于 $R$ 中已被至少一个样本点覆盖的所有区域的信息。算法 4 给出完整描述，其正确性在 [65] 中证明。

#thm("15.6", title: [[65, 定理 4.4]])[
  算法 4 终止时给出 $X inter R$ 的 $epsilon$-样本。
]

#block(width: 100%, above: 9pt, below: 9pt, inset: 8pt, stroke: 0.6pt + luma(160), radius: 2pt, breakable: true, par(first-line-indent: 0pt, leading: 0.8em)[#set text(size: 9.1pt)
  *算法 4：通过细分盒子中的 ED 优化寻找 $epsilon$-样本 [65]。* \
  *输入：* 实代数簇 $X subset RR^n$，$epsilon > 0$，盒子 $R = [a_1, b_1] times ··· times [a_n, b_n]$。 \
  *输出：* $epsilon$-样本 $S subset X inter R$。 \
  1　初始化 $S = emptyset$、$cal(D) = emptyset$。$S$ 将包含样本点；$cal(D)$ 作为数据库包含算法过程中已覆盖的 $RR^n$ 中的球。 \
  2　对 $R$ 中尚未覆盖的每个子盒 $R'$ 执行： \
  3　　计算 $R'$ 的中点 $u$。 \
  4　　计算 $X$ 上关于 $u$ 的实 ED 临界点 $E$，并计算 $r := min_(x in X) norm(x - u)$。 \
  5　　把 $E$ 中的点加入 $S$。 \
  6　　把 $B_r (u)$ 加入 $cal(D)$（该开球不含 $X$ 中任何点，因此无需再考虑此区域，可标记为已覆盖）。 \
  7　　对 $y in E$，把 $B_epsilon (y)$ 加入 $cal(D)$。 \
  8　　若 $cal(D)$ 中球的并覆盖 $R'$，则 \
  9　　　把 $R'$ 及其所有子盒标记为已覆盖。 \
  10　 否则 \
  11　　　把 $R'$ 分成 $2^n$ 个更小子盒。 \
  12　 结束条件 \
  13　结束循环 \
  14　若 $R$ 的所有子盒都标记为已覆盖，则 \
  15　　返回 $S$。
])

介绍的第二个算法归功于 Di Rocco、Eklund 与 Gäfvert [56]。他们的算法也基于计算 $X$ 上的 ED 临界点，但此外还向采样中加入线性切片。需要一些定义。令 $d := dim X$。对每个 $1 <= k <= d$，用 $cal(T)_k$ 表示 ${1, ..., n}$ 的 $k$ 元子集集合。给定 $T = {t_1, ..., t_k} in cal(T)_k$，令 $V_T subset.eq RR^n$ 为由 $e_(t_1), ..., e_(t_k)$ 张成的 $k$ 维坐标平面。对 $delta > 0$，考虑网格

#dmath[$ G_T (delta) := { delta · (a_1 · e_(t_1) + ··· + a_k · e_(t_k)) divides a_1, ..., a_k in ZZ } tilde.eq ZZ^k. $]

令 $pi_T : RR^n -> V_T$ 为投影。仿射线性空间 $pi_T^(-1)(g)$（$g in G_T (delta)$）指定边长为 $delta$ 的立方体镶嵌的面。

令 $B(X)$ 为 $X$ 的最小瓶颈宽度。[56] 中的方法见算法 5。它以数 $0 < delta < 1/sqrt(n) min {epsilon, 2 B(X)}$ 作为网格大小输入。则样本由

#eqn("15.2")[$ S_delta := union_(T in cal(T)_d) union_(g in G_T (delta)) X inter pi_T^(-1)(g) $]

给出。

#block(width: 100%, above: 9pt, below: 9pt, inset: 8pt, stroke: 0.6pt + luma(160), radius: 2pt, breakable: true, par(first-line-indent: 0pt, leading: 0.8em)[#set text(size: 9.1pt)
  *算法 5：利用瓶颈、网格与 ED 方法寻找 $epsilon$-稠密样本 [56]。* \
  *输入：* 实代数簇 $X subset RR^n$，实数 $delta > 0$ 满足 $delta < 1/sqrt(n) min {epsilon, 2 B(X)}$，以及盒子 $R$。 \
  *输出：* $epsilon$-稠密样本 $S subset X inter R$。 \
  1　初始化 $S_delta = emptyset$、$S'_delta = emptyset$。 \
  2　令 $d := dim X$。 \
  3　对 $T in cal(T)_d$ 与 $g in G_T (delta)$ 执行： \
  4　　计算 $X inter pi_T^(-1)(g)$。 \
  5　　把 $X inter pi_T^(-1)(g)$ 中的点加入 $S_delta$。 \
  6　结束循环 \
  7　若 $d > 1$，则 \
  8　　对 $1 <= k < d$ 执行： \
  9　　　对 $T in cal(T)_k$ 与 $g in G_T (delta)$ 执行： \
  10　　　 采样随机点 $u in RR^n$。 \
  11　　　 计算 $E(T, g, u)$，即 $X inter pi_T^(-1)(g)$ 上关于 $u$ 的 ED 临界点。 \
  12　　　 把 $E(T, g, u)$ 中的点加入 $S'_delta$。 \
  13　　 结束循环 \
  14　 结束循环 \
  15　令 $S := S_delta union S'_delta$。 \
  16　返回 $S$。
])

换言之，样本 $S_delta$ 由把簇 $X$ 与由 $T in cal(T)_d$、$g in G_T (delta)$ 索引的仿射线性空间集合 $pi_T^(-1)(g)$ 相交所得的点组成。$pi_T^(-1)(g)$ 的维数等于 $X$ 的余维。为确保横截相交，总可以通过随机平移修改 $G_T (delta)$。若 $d = dim X > 1$，则计算额外样本。首先选取随机点 $u in RR^n$。记 $E(T, g, u)$ 为 $X inter pi_T^(-1)(g)$ 上关于 $u$ 的 ED 临界点。额外样本是集合

#eqn("15.3")[$ S'_delta = union_(k=1)^(d-1) union_(T in cal(T)_k) union_(g in G_T (delta)) E(T, g, u). $]

这一额外样本的动机是：$E(T, g, u)$ 包含簇 $X inter pi_T^(-1)(g)$ 每个连通分支上的一个点。算法总结在算法 5 中。它要求计算 $X$ 的瓶颈以指定输入。算法本身必须多次求 ED 临界点，这里第 2 章变得相关。

#thm("15.7", title: [[56, 定理 4.6]])[
  算法 5 输出 $X inter R$ 的 $epsilon$-样本。
]

本节以第三种获得 $epsilon$-样本的替代方法作结。它来自 Niyogi、Smale 与 Weinberger 的工作 [138]，我们已在定理 15.2 中看到。假设簇 $X$ 紧，并进一步假设能够从 $X$ 上的均匀分布采样。算法只是从 $X$ 上均匀分布采样 $k$ 个独立同分布点 $S = {x_1, ..., x_k}$。只要 $k$ 足够大，[138] 的结果蕴涵 $S$ 以高概率是 $epsilon$-样本。更精确地，对给定 $0 < delta < 1$，他们指定所需样本容量 $k$，使得 $S$ 是 $X$ 的 $epsilon$-样本的概率至少为 $1 - delta$。该样本容量 $k$ 依赖于簇 $X$ 的可达性与体积。研究和计算这些度量量正是本书的主旨。邀请读者以随机点、采样及其在机器学习中作用的视角（参见第 10 章）通读前几章。这需要考察实代数簇上的概率分布。下面几节解释这一点，并介绍从这种概率分布采样的算法。

== 簇上的 Markov 链

我们将回顾一类流行的概率分布采样方法，即 Markov Chain Monte Carlo（MCMC）方法。当状态空间有限时，这相当于有限图上的随机游走。代数统计 [167] 的专家熟悉基于 Markov 基的 MCMC 方法。它们用于对条件分布执行 Fischer 精确检验；见 [167, 第 9 章]。

本节情形不同，因为状态空间 $X$ 是连续的。和之前一样，假设 $X$ 是 $RR^n$ 中的实代数簇。现在，Markov 链的描述需要一些分析。下面 $cal(A)$ 表示 $X$ 上的一个 $sigma$-代数，可把 $cal(A)$ 想成可赋予测度的 $X$ 子集汇集。$cal(A)$ 中的元素称为*可测集*。若 $mu : cal(A) -> RR$ 是测度，$f : X -> RR$ 是可测函数，则可以关于 $mu$ 积分 $f$。该积分写作

#dmath[$ integral_A f(x) mu(d x) quad "对" A in cal(A). $]

$X$ 上从环境 $RR^n$ 诱导的 Lebesgue 测度简记为 $d x$。若 $mu$ 是具有概率密度 $phi$ 的概率测度，则 $mu(d x) = phi(x) d x$。对可测集 $A in cal(A)$，令 $op("vol")(A) = integral_A d x$ 为 $A$ 的体积。假设 $X$ 紧。则 $op("vol")(A) < infinity$，概率测度 $mu(A) := op("vol")(A)\/op("vol")(X)$ 称为 $X$ 上的*均匀分布*。

#ex("15.8", title: [$n = 2$])[
  从平面曲线 $X = {x^4 + y^4 - 2x^2 - 2x y^2 - y + 1 = 0}$ 上均匀分布的独立同分布点样本如图 15.1 所示。重要的是每个连通分支都被覆盖。 ⋄
]

下面讨论用 MCMC 方法从 $X$ 采样。这些方法在 $X$ 上建立 Markov 过程。回顾 Markov 链理论的一些基本定义；例如见 [131, 第 3 章]。在此语境中，$X$ 也称为*状态空间*。*Markov 核*是映射 $p : X times cal(A) -> [0, 1]$，使得

#numlist((
  [对所有 $x in X$，$p(x, dot)$ 是概率测度；],
  [对所有 $A in cal(A)$，$p(dot, A)$ 是可测函数。],
))

$X$ 上的随机过程 $x_0, x_1, x_2, x_3, ...$ 是 $X$ 上随机点的序列。

Markov 过程是特殊类型的随机过程。固定点 $x in X$。起点为 $x_0 = x$ 的（时间齐次）Markov 过程是如下随机过程：接下来 $k$ 个点落在某些可测集 $A_1, ..., A_k$ 中的概率是下述关于 Markov 核的迭代积分：

#dmath[$ op("Prob")(x_k in A_k, ..., x_1 in A_1 divides x_0 = x) := integral_(y_1 in A_1) ··· integral_(y_(k-1) in A_(k-1)) p(x, d y_1) p(y_1, d y_2) ··· p(y_(k-1), A_k). $]

Markov 过程满足 *Markov 性质*：第 $k$ 个状态的概率分布只依赖第 $(k-1)$ 个状态的位置，而不依赖更早的状态 $x_0, ..., x_(k-2)$。

在离散设置 [167, 第 1.1 节] 中，Markov 性质表述为条件概率，其中以 $x_i = z_i$ 为条件，$z_i$ 是固定点。在连续设置中这不可能，因为涉及以概率为零的事件为条件。取而代之，有更技术性的描述。令

#eqn("15.4")[$ mu_k (x, dot) : A |-> op("Prob")(x_k in A divides x_0 = x) $]

表示第 $k$ 个状态的概率分布。则 Markov 性质为

#dmath[$ op("Prob")(x_k in A divides x_(k-1), ..., x_1, x_0 = x) = op("Prob")(x_1 in A divides x_0 = z) = p(z, A), quad "其中" z tilde mu_k. $]

这可在 Meyn 与 Tweedie 的教材 [131, 命题 3.4.3] 中找到。左端是以随机变量 $x_i$ 生成的 $sigma$-代数为条件的概率。

我们不讨论 Markov 性质的技术细节，而解释其含义。若第 $(k-1)$ 个状态 $x_(k-1)$ 位于位置 $z$，则从 $z$ 转移到第 $k$ 个状态 $x_k in A$ 的概率由 Markov 核 $p(z, A)$ 给出。和离散设置一样，$x_k$ 状态的概率分布只依赖 $x_(k-1)$ 的位置，而不依赖更早的状态。由于它在从一个状态到下一个状态的转移中的作用，Markov 核 $p$ 也称为*转移概率*。现在看一些例子。

#ex("15.9", title: [$RR^2$ 中的 Markov 链])[
  取状态空间 $X = RR^2$。下面给出从原点出发的 $RR^2$ 中 Markov 链的两个例子。第一个取核 $p_1 (x, d y) = (2 pi)^(-1) · exp(-1/2 norm(y)^2) d y$。由此产生的随机过程从状态 $x in RR^2$ 转移到下一状态：在 $RR^2$ 中采样协方差矩阵为单位阵、均值为 0 的正态向量 $y$，下一状态就是 $y$。特别地，转移概率完全独立于当前状态 $x$。

  第二个例子的核为 $p_2 (x, d y) = (2 pi)^(-1) exp(-1/2 norm(x - y)^2) d y$。这比前一个过程更有趣。在该 Markov 链中，从状态 $x in RR^2$ 转移到下一状态 $y$ 的方法是：在 $RR^2$ 中采样协方差矩阵为单位阵、均值为 0 的正态向量 $u$。向量 $u$ 是步长，所以下一状态是 $y = x + u$。

  可以在 Julia [20] 中如下模拟该 Markov 链的前 $n = 10$ 步：

  #raw(block: true, lang: "julia", "x0 = [0; 0]
states = [];
push!(states, x0);
n = 10
for k in 1:n
    x = states[k];
    y = x + randn(2);
    push!(states, y);
end")

  图 15.2 显示该链的一个实现。 ⋄
]

#fig("15.2", [状态 $x$ 处转移概率为在 $RR^2$ 中采样协方差矩阵为单位阵、均值为 $x$ 的正态向量的 Markov 链前 10 步样本。见例 15.9。], image("../figures/fig-15-2.png", width: 64%))

我们的目标是得到任意实簇 $X subset RR^n$ 上的 Markov 链。假设 $X$ 维数为 $d$，次数至少为二。可以用下述简单几何思想在 $X$ 上创建 Markov 链。假设链处于状态 $x in X$。通过 $x$ 采样随机余维为 $n-d$ 的线性空间 $L$。然后从 $X inter L$ 中均匀随机采样一点作为链的下一状态。

#ex("15.10", title: [曲面上的 Markov 链])[
  固定 $n = 3$，$X$ 是由 $z - x y = 0$ 定义的曲面。给定该曲面上一点 $x$，通过采样具有高斯元素的 $A$ 并令 $b = A x$，采样直线 $L = {A x = b}$。此外，只接受盒子 $R = [-8, 8] times [-8, 8] times [-64, 64]$ 中的状态。从 $x_0 = (0, 0, 0)$ 出发的该链前几步在 Julia [20] 中如下实现：

  #raw(block: true, lang: "julia", "using HomotopyContinuation
@var x y z
f = System([z - x * y], variables = [x; y; z]);
is_in_R(p) = abs(p[1])<8 && abs(p[2])<8 && abs(p[3])<64;
n = 10;
x0 = [0.0; 0.0; 0.0];
states = [x0];
for k in 1:n
    p = last(states);
    A = randn(2,3); b = A*p;
    L = LinearSubspace(A, b);
    S = solve(f, target_subspace = L);
    points = real_solutions(S);
    filter!(is_in_R, points);
    push!(states, rand(points));
end")

  图 15.3 显示一个实现。我们把步骤想成在曲面上本身行走。箭头画成曲线以突出该 Markov 链的非线性状态空间。 ⋄
]

#fig("15.3", [例 15.10 中方程为 $z - x y = 0$ 的曲面上 Markov 链的若干步。], image("../figures/fig-15-3.png", width: 64%))

现在朝采样努力。回顾 Roberts 与 Rosenthal 综述 [153] 中的结果。若概率分布 $pi$ 在 $X$ 上满足下述线性方程，则称它关于 Markov 核 $p$ 是*平稳的*：

#eqn("15.5")[$ integral_(x in X) p(x, A) pi(d x) = pi(A) quad "对所有" A in cal(A). $]

从概率分布 $pi$ 采样的 MCMC 方法思想是在 $X$ 上建立平稳分布为 $pi$ 的 Markov 过程。Markov 链从 $x in X$ 开始。我们希望 (15.4) 定义的 $k$ 状态概率测度 $mu_k (x, dot)$ 当 $k -> infinity$ 时收敛到 $pi$。收敛用总变差距离度量。两个测度 $mu$ 与 $nu$ 之间的总变差距离为

#dmath[$ d_"TV" (mu, nu) := sup_(A in cal(A)) abs(mu(A) - nu(A)). $]

因此，我们旨在定义从初始点 $x in X$ 出发的 Markov 过程，使得第 $k$ 个状态的分布当 $k -> infinity$ 时收敛到 $pi$；即 $lim_(k -> infinity) d_"TV" (pi, mu_k (x, dot)) = 0$。实现这一点的关键性质是*不可约性*与*非周期性*。

#defn("15.11")[
  核为 $p$ 的 Markov 链称为*不可约的*，如果对所有状态 $x in X$ 及所有满足 $op("vol")(A) > 0$ 的可测集 $A in cal(A)$，存在 $k in NN$ 使得 $mu_k (x, A) > 0$。
]

不可约性的解释是：所有具有正体积的集合最终都会被 Markov 链到达，且链可以从任意点 $x in X$ 开始。

#rem("15.12")[
  定义 15.11 中的 $op("vol")(A)$ 指 Lebesgue 测度。可以把 Lebesgue 测度替换为任意其他测度 $nu$。此时称为 *$nu$-不可约* Markov 链。
]

#defn("15.13")[
  考虑核为 $p$ 且具有平稳分布 $pi$ 的 Markov 链。设 $r >= 2$。若存在两两不相交的子集 $A_1, ..., A_r in cal(A)$，对所有指标 $i$ 满足：

  (a) $pi(A_i) > 0$；

  (b) 对所有 $x in A_i$ 有 $p(x, A_(i+1 mod r)) = 1$，

  则称该链以周期 $r$ *周期*。否则称链是*非周期的*。
]

非周期性意味着 Markov 过程不在集合 $A_1, ..., A_r$ 之间周期地移动。下一定理涵盖大部分来自代数几何构造的 Markov 链。任何由密度为正的连续概率密度给出的核 $p(x, A) = integral_A phi(x, y) d y$（$phi > 0$）定义的 Markov 链都满足引理假设。

#lem("15.14")[
  考虑核为 $p$、平稳分布为 $pi$ 且 $pi$ 关于 Lebesgue 测度绝对连续的 Markov 链。假设核是正的，即对所有 $x in X$ 及满足 $op("vol")(A) > 0$ 的 $A in cal(A)$ 有 $p(x, A) > 0$。则对应于 $p$ 的簇 $X$ 上的 Markov 链不可约且非周期。
]

#proof[
  对不可约性，固定 $x in X$ 及满足 $op("vol")(A) > 0$ 的可测集 $A in cal(A)$。则

  #dmath[$ mu_1 (x, A) = op("Prob")(x_1 in A divides x_0 = x) = p(x, A) > 0. $]

  对非周期性，假设存在两两不相交的 $A_1, ..., A_r in cal(A)$，满足 $pi(A_i) > 0$，使 Markov 链在 $A_i$ 之间周期移动。由于 $pi$ 关于 Lebesgue 测度绝对连续，也有对所有 $i$ 有 $op("vol")(A_i) > 0$。固定 $i$，令 $x in A_i$。则 $p(x, A_i) > 0$，所以 $p(x, A_(i+1 mod r)) < 1$，矛盾。 
]

对具有平稳分布的不可约非周期 Markov 链，有下述收敛结果 [153, 定理 4]。这是线性代数中关于有限状态空间分布的 Perron–Frobenius 定理的连续类似物。

#thm("15.15")[
  考虑核为 $p$、平稳分布为 $pi$ 的不可约非周期 Markov 链。对几乎所有 $x in X$，它按总变差距离收敛到 $pi$：

  #dmath[$ lim_(k -> infinity) d_"TV" (pi, mu_k (x, dot)) = 0. $]
]

定理 15.15 说不可约非周期 Markov 链收敛到平稳分布。离散情形见 Sullivant 的著作 [167, 定理 9.2.3]。收敛速度在文献中称为*混合时间*。例如，具有连续状态空间的 Markov 链混合时间的基本结果见 [153, 定理 8]。Roberts 与 Rosenthal [153] 把它归功于 Doeblin、Doob 以及 Markov。

对在代数簇语境中出现的 Markov 链，例如例 15.10 中由线性截面定义的链，研究和描述其平稳分布很有趣。然而甚至不清楚它们是否存在。下一节把视角反过来。我们的出发点将是平稳分布 $pi$，并建立平稳分布为 $pi$ 的 Markov 链。

== Chow 走向 Monte Carlo

代数几何学家 Wei-Liang Chow 于 1936 年在莱比锡大学获得博士学位。他因对代数簇相交论的基础贡献而闻名。Chow 形式通过与其相交的余维为 $d+1$ 的线性子空间来编码 $d$ 维簇。可从 Gel'fand、Kapranov 与 Zelevinsky 的著作 [71] 了解 Chow 簇与 Chow 多胞形。度量代数几何提示我们通过概率视角看待以 Chow 命名的对象。

本节研究使用 Markov Chain Monte Carlo（MCMC）范式从簇 $X$ 采样的问题。这涉及把 $X$ 与随机线性空间相交，因此我们提到 Chow。这产生一类算法，我们称之为 *Chow–Markov Chain Monte Carlo*（CMCMC）。

出发点是定理 15.15。该结果有如下算法推论。为从分布 $pi$ 采样，建立平稳分布为 $pi$ 的不可约非周期 Markov 链。然后，若让 Markov 链运行足够久，过程中点的概率分布将接近 $pi$。这是 MCMC 的基本思想。因此关键任务是找到并实现这样的链。我们将解释如何找到平稳分布为 $pi$ 的 Markov 链。验证 $pi$ 是平稳分布的一种方法是证明链是*可逆的*。

#defn("15.16")[
  若对所有 $A, B in cal(A)$ 有

  #dmath[$ integral_(x in B) p(x, A) pi(d x) = integral_(x in A) p(x, B) pi(d x), $]

  则称核为 $p$ 的 Markov 链关于 $pi$ 是*可逆的*。
]

#lem("15.17")[
  若核为 $p$ 的 Markov 链关于概率分布 $pi$ 可逆，则 $pi$ 是该 Markov 链的平稳分布。
]

#proof[
  需要验证 (15.5) 中的方程。固定 $A in cal(A)$。则

  #dmath[$ integral_(x in X) p(x, A) pi(d x) = integral_(x in A) p(x, X) pi(d x) = pi(A), $]

  因为 $p(x, dot)$ 是概率测度，所以对所有 $x in X$ 有 $p(x, X) = 1$。 
]

引理 15.17 蕴涵 Metropolis–Hastings 算法（见下面算法 6）创建平稳分布为 $pi$ 的 Markov 链。参考 [153, 命题 2]；离散情形见 [167, 命题 9.2.2]。

Metropolis–Hastings 算法适用于具有密度 $phi$ 的目标分布 $pi$。基本思想是取另一个核 $p(x, A)$ 具有密度 $q(x, y)$ 的 Markov 链，即 $p(x, d y) = q(x, y) d y$。密度 $q$ 称为*提议密度*。从提议密度采样产生随机提议点 $y$，根据 $y$ 来自 $pi$ 的可能性接受或拒绝。注意算法中只需在缩放意义下计算 $phi(y)$ 与 $q(x, y)$。

#block(width: 100%, above: 9pt, below: 9pt, inset: 8pt, stroke: 0.6pt + luma(160), radius: 2pt, breakable: true, par(first-line-indent: 0pt, leading: 0.8em)[#set text(size: 9.1pt)
  *算法 6：Metropolis–Hastings 算法。* \
  *输入：* $X$ 上具有密度 $phi(y)$ 的概率测度 $pi$；$X$ 上具有密度 $q(x, y)$ 的 Markov 核 $p(x, A)$；固定起点 $x in X$。 \
  *输出：* $X$ 上平稳分布为 $pi$ 的 Markov 链。 \
  1　令 $x_0 = x$。 \
  2　对 $k = 0, 1, 2, ...$ 执行： \
  3　　采样 $y tilde p(x_k, dot)$。 \
  4　　若 $phi(x_k) = 0$ 或 $q(x_k, y) = 0$，则 \
  5　　　令 $w(x_k, y) = 0$。 \
  6　　否则 \
  7　　　计算 $w(x_k, y) = min(1, (phi(y) · q(y, x_k))/(phi(x_k) · q(x_k, y)))$。 \
  8　　结束条件 \
  9　　采样 Bernoulli 随机变量 $beta in {0, 1}$，$op("Prob"){beta = 1} = w(x_k, y)$。 \
  10　 若 $beta = 1$，则 \
  11　　　令 $x_(k+1) := y$。 \
  12　 否则 \
  13　　　返回第 3 行。 \
  14　 结束条件 \
  15　结束循环
])

#ex("15.18", title: [对称 Metropolis 算法])[
  对对称提议密度 $q(x, y) = q(y, x)$，Metropolis–Hastings 算法（算法 6）称为对称 Metropolis 算法。例如，例 15.9 中密度为 $q(x, y) ∝ exp(-1/2 norm(x - y)^2)$ 的 Markov 核是对称的。 ⋄
]

#ex("15.19", title: [随机游走])[
  若提议密度 $q(x, y)$ 是差 $x - y$ 的函数，则称*随机游走 Metropolis–Hastings 算法*。例 15.9 中的密度就是一个例子。 ⋄
]

#ex("15.20", title: [独立性采样器])[
  若 $q(x, y)$ 不依赖于 $x$，则称算法 6 为*独立性采样器*。此时算法 6 的样本是独立的。 ⋄
]

Metropolis–Hastings 算法及上例中的变体可用于任意样本空间。现在转向代数几何设置，那里我们的对象是代数簇。

#ex("15.21", title: [采样接近簇的点])[
  这遵循 Hauenstein 与 Kahle 在 [81] 中的工作。我们将看到如何用算法 6 采样簇 $X subset RR^n$ 附近的点。为此，选择盒子 $R subset RR^n$ 并固定 $sigma^2 > 0$。用 $d(dot, dot)$ 表示欧几里得距离，考虑 $R$ 上由

  #dmath[$ phi(u) ∝ exp(-1/(2 sigma^2) d(u, X)^2) $]

  给出的概率测度 $pi$。从 $pi$ 采样产生可能接近 $X$ 的点。令 $X$ 为 (2.7) 中的 Trott 曲线，盒子为 $R = [-2, 2] times [-2, 2]$。在 Julia [20] 中实现 Metropolis–Hastings 算法，提议密度为标准高斯 $q(x, y) ∝ exp(-1/2 norm(y)^2)$。这是独立性采样器（参见例 15.20）。首先，建立计算 $d(u, X)$ 的多项式系统。我们一般复点 $u$ 求解它，以便后文运行参数同伦：

  #raw(block: true, lang: "julia", "using HomotopyContinuation, LinearAlgebra
@var x[1:2] u[1:2] l
f = 144(x[1]^4+x[2]^4) - 225(x[1]^2+x[2]^2) + 350x[1]^2*x[2]^2 + 81;
df = differentiate(f, x);
F = System([f; df - l .* (x-u)], variables = [x; l], parameters = u);
uC = randn(ComplexF64, 2);
SC = solve(F, target_parameters = uC)")

  接下来实现密度 $q$ 与 $phi$。方差选为 $sigma^2 = 1/100$。从盒子 $R$ 的成员测试函数开始：

  #raw(block: true, lang: "julia", "is_in_R(p) = abs(p[1])<2 && abs(p[2])<2;
q(u, v) = exp(-1/2 * norm(v)^2);
sigma_sq = 1/100;
function phi(u)
    S = solve(F, solutions(SC),
                 start_parameters = uC,
                 target_parameters = u,
                 show_progress = false);
    R = map(s -> s[1:2], real_solutions(S));
    d = minimum([norm(r - u) for r in R]);
    exp(-d^2 / (2*sigma_sq));
end")

  最后运行 Metropolis–Hastings 算法 10,000 步：

  #raw(block: true, lang: "julia", "n = 10000;
u0 = randn(2);
states = [u0];
for k in 1:n
    uk = last(states);
    v = randn(2);
    if is_in_R(v)
        a = min(1, phi(v) * q(v, uk) / (phi(uk) * q(uk, v)));
        b = rand();
        if a > b; push!(states, v); end
    end
end")

  结果如图 15.4 所示。 ⋄
]

#fig("15.4", [用 Metropolis–Hastings 算法生成的 Trott 曲线附近点的两个样本，如例 15.21 解释。方差参数为 $sigma^2 = 1/100$（左）与 $sigma^2 = 1/400$（右）。], image("../figures/fig-15-4.png", width: 78%))

从簇 $X$ 采样时，算法 6 的一个困难是识别具有密度的提议分布。例如，取例 15.10 中的 Markov 链，下一状态 $x_(k+1) in X$ 由当前状态 $x_k$ 计算：取经过 $x_k$ 的随机线性空间 $L$，从 $X inter L$ 的点中均匀采样。描述该随机变量的生成很容易，但如何计算其密度（或密度是否存在）并不清楚。这种情形下，必须证明链关于 $pi$ 可逆。当 $X$ 不连通时还会出现进一步复杂性。此时必须选择提议，使 $X$ 的任何连通分支都不被遗漏。

我们介绍两种不需要知道提议密度的 Metropolis–Hastings 方法。第一种是 Breiding 与 Marigliano [28] 的算法，使用独立性采样器。第二种是 Lelièvre、Stoltz 与 Zhang [123] 的算法，基于随机游走。给两种算法都贴上 CMCMC 标签，因为它们基于簇 $X$ 的线性切片。

[28] 中的 CMCMC 算法建立在仿射 Grassmann 簇

#dmath[$ op("Gr")_a (c, RR^n) = { L subset RR^n divides L "是" c "维仿射线性空间" }, $]

上的 Markov 链，其中 $c = codim X$。下一定理描述我们采样线性空间 $L in op("Gr")_a (c, RR^n)$ 所依的密度（例如用算法 6）。和之前一样，假设目标分布 $pi$ 具有密度 $phi(y)$。对 $(A, b) in RR^(d times n) times RR^d$，定义

#dmath[$ tilde(phi)(A, b) := sum_(x in X : A x = b) (phi(x))/(alpha(x)), quad "其中" alpha(x) := (sqrt(1 + ⟨x, P_x x⟩))/((1 + norm(x)^2)^((d+1)\/2)) (Gamma((d+1)/2))/pi^((d+1)/2). $]

这里 $d = dim X$，$P_x$ 是到法空间 $N_x X$ 的正交投影。附加因子 $alpha$ 与把 $RR^n$ 嵌入 $n$ 维实射影空间时的变量替换有关。

#thm("15.22")[
  设 $phi.alt(A, b)$ 是使对 $(A, b) in RR^(d times n) times RR^d$ 的元素为独立同分布标准正态的概率密度。下述公式定义仿射 Grassmann 簇 $op("Gr")_a (c, RR^n)$ 上的概率密度：

  #dmath[$ psi(A, b) := (phi.alt(A, b) · tilde(phi)(A, b))/(EE_((A, b) tilde phi.alt) tilde(phi)(A, b)). $]

  随机线性空间 $L := {x in RR^n divides A x = b} in op("Gr")_a (c, RR^n)$（其中 $(A, b) tilde psi$）满足：

  (a) $X inter L$ 以概率一有限。

  (b) 若以概率 $phi(x)\/(alpha(x) · tilde(phi)(A, b))$ 从有限集 $X inter L$ 中选择 $x$，则随机点 $x$ 按簇 $X$ 上的目标密度 $phi$ 分布。
]

#proof[ 见 [28, 定理 1.1]。  ]

[123] 中的算法类似 Metropolis–Hastings 算法。基本思想如下。假设想从目标密度 $phi(y) = exp(-V(y))$ 采样。这里 $V(y)$ 是光滑函数，称为*势函数*。给定点 $x in X$，我们创建提议分布：先在随机切方向 $v in T_x X$ 中采样，然后计算 $X$ 与随机线性空间

#dmath[$ L = x + v + N_x X in op("Gr")_a (c, RR^n) $]

的交。这在 $X$ 上创建 Markov 链。然而，如何计算该随机提议的密度并不清楚。[123] 的作者直接证明其 Markov 链的可逆性，因此可以应用引理 15.17。算法 7 展示他们方法的一个版本。

#rem("15.23")[
  实践中，算法 7 第 3 行的随机切向量 $v$ 可如下采样。设 $U in RR^(n times d)$ 是列构成 $T_x X$ 标准正交基的矩阵。这样的矩阵可用 Gram–Schmidt 算法计算。若采样具有独立同分布 $NN(0, sigma^2)$ 元素的 $u in RR^d$，则可取 $v = U u$。
]

下一定理断言算法 7 正确工作。证明见 [123, 定理 1]。第二个陈述由引理 15.17 推出。

#thm("15.24")[
  算法 7 产生 $X$ 上关于所需分布 $pi$ 可逆的 Markov 链。特别地，该 Markov 链以 $pi$ 为平稳分布。
]

#block(width: 100%, above: 9pt, below: 9pt, inset: 8pt, stroke: 0.6pt + luma(160), radius: 2pt, breakable: true, par(first-line-indent: 0pt, leading: 0.8em)[#set text(size: 9.1pt)
  *算法 7：Lelièvre、Stoltz 与 Zhang 的 CMCMC 算法。* \
  *输入：* $X$ 上具有密度 $exp(-V(y))$ 的概率测度 $pi$，其中 $V$ 是 $X$ 上光滑函数；方差参数 $sigma^2 > 0$；固定起点 $x in X$。 \
  *输出：* $X$ 上平稳分布为 $pi$ 的 Markov 链。 \
  1　令 $x_0 = x$。 \
  2　对 $k = 0, 1, 2, ...$ 执行： \
  3　　通过从 $T_(x_k) X$ 上均值为 0、协方差矩阵为 $sigma^2 · I$ 的多变量正态分布采样 $v$，得到随机切向量 $v in T_(x_k) X$。 \
  4　　令 $L = x_k + v + N_(x_k) X$。 \
  5　　均匀采样一点 $y in X inter L$。 \
  6　　计算 $w in T_y X$ 使得 $x_k in K := y + w + N_y X$。 \
  7　　计算 $w(x_k, y) = min(1, (abs(X inter L))/(abs(X inter K)) · exp(-1/2 (V(y) - V(x))) · exp(-1/(2 sigma^2)(norm(w)^2 - norm(v)^2)))$。 \
  8　　采样 Bernoulli 随机变量 $beta in {0, 1}$，$op("Prob"){beta = 1} = w(x_k, y)$。 \
  9　　若 $beta = 1$，则 \
  10　　　令 $x_(k+1) := y$。 \
  11　 否则 \
  12　　　返回第 3 行。 \
  13　 结束条件 \
  14　结束循环
])

现在到达本书结尾。我们的叙述展示了计算代数几何中涉及簇度量方面的大量工具与结果。在处理应用问题时，我们自然与微分几何交叉，并在最后这一章中与概率论交叉。我们学到，为可靠地从簇 $X$ 采样，必须对 ED 度、曲率、可达性、中轴、瓶颈等工具有扎实的代数理解。
]
