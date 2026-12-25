#import "../style.typ": *
#chapter(16)[依赖实例的下界]

在上一章中，我们证明了适用于次优间隙位于 $[0, 1]$ 的次高斯赌博机的极小极大遗憾下界。这类界是衡量策略稳健性的有用度量，但往往过于保守。本章致力于理解依赖实例的下界，这类下界试图刻画策略在特定赌博机实例上的最优性能。

由于遗憾是一个多目标准则，算法设计者可能会尝试设计在某一类实例上表现良好的算法。一个极端的例子是：对所有 $t$ 都选择 $A_t = 1$ 的策略，当第一个臂最优时其遗憾为零，否则其遗憾呈线性增长。这是一种苛刻的权衡：仅在少数实例上将遗憾从对数级降至零，其代价是在其余实例上产生线性遗憾。令人惊讶的是，这正是赌博机游戏的本质。可以为每个实例赋予一个难度度量，使得在某些实例上相对于该度量表现过好的策略，在其他实例上必须付出沉重代价。这一情形在图 16.1 中得到说明。

#fig("16.1", [横轴上，实例按难度度量排序；纵轴显示遗憾（在某个尺度下）。在上一章中，我们证明了没有任何策略的遗憾可以完全位于水平的“极小极大最优”线以下。本章的定理 16.4 表明，如果某个策略在任一点处的遗憾位于“实例最优”线以下，那么它在其他实例上必须具有高于阴影区域的遗憾。例如，“过度专精”策略。], [#figph("16.1")])

#heading(level: 2)[渐近界]

有限时间内，情况略显复杂，但如果将这些思想推向极限，那么对于许多赌博机类别，都能定义出精确的依赖实例的最优性概念。

#defn("16.1")[设 π 为策略，若对类 E 中的所有 ν ∈ E 以及所有 p > 0，均有]

$ lim_(n→∞) R_n(π, ν) / (n p) = 0. $
#eqn("(16.1)", $ lim_(n→∞) R_n(π, ν) / (n p) = 0. $)

更准确地重述：策略 π 称为在类 E 的赌博机上是一致的，如果对所有 ν ∈ E 与 p > 0，均有式 (16.1) 成立；类 E 上一致策略的类记作 $Π_("cons")(E)$。

定理 7.1 表明，UCB 在 $E_(S G)^(k)$（1）上是一致的。始终选择第一臂的策略在任何类 E 上都不是一致的，除非第一臂在每个 ν ∈ E 中都是最优的。

一致性是一个渐近概念。一个策略可以是一致的，但仍然可能对所有 $t ≤ 10^(100)$ 使 $A_t = 1$。基于此，仅假设一致性不足以推导出非渐近下界。在第 16.2 节中，我们引入一致性的有限时间版本，以便证明有限时间的依赖实例下界。

回想一下，随机赌博机的类 E 是无结构的，如果 $E = M_1 × ⋯ × M_k$，其中 $M_1, …, M_k$ 是分布集。本章的主定理是一个适用于任何无结构随机赌博机类的通用下界。证明之后，我们将看到它在特定类上的若干应用。令 M 为具有有限均值的分布集，令 $µ : M → RR$ 为将 $P ∈ M$ 映射为其均值的函数。设 $µ^ ast  ∈ RR$，并设 $P ∈ M$ 满足 $µ(P) < µ^ ast $，定义

$ d_"inf"(P, µ^ ast , M) = inf_(P' ∈ M : µ(P') > µ^ ast ) D(P, P'). $

#thm("16.2")[设 $E = M_1 × ⋯ × M_k$，且 π ∈ $Π_("cons")(E)$ 为关于 E 一致的策略。则对所有 $ν = (P_i)_(i=1)^(k) ∈ E$，均有]

$ liminf_(n→∞) R_n / log(n) ≥ c^ ast (ν, E) = sum_(i: ∆_i > 0) ∆_i / d_"inf"(P_i, µ^ ast , M_i), $
#eqn("(16.2)", $ liminf_(n→∞) R_n / log(n) ≥ c^ ast (ν, E) = sum_(i: ∆_i > 0) ∆_i / d_"inf"(P_i, µ^ ast , M_i), $)

其中 $∆_i$ 是 ν 中第 i 臂的次优间隙，而 $µ^ ast $ 是最优臂的均值。

#proof[
设 $µ_i$ 是 ν 中第 i 臂的均值，且 $d_i = d_"inf"(P_i, µ^ ast , M_i)$。
]

结果将由引理 4.5 推出，并通过证明对任意次优臂 $i$ 都有

#ceq($ lim inf_(n -> infinity) E_(nu pi)[T_i(n)])/log(n) >= 1/d_i $)

固定次优臂 $i$，并任取 $epsilon > 0$ 与 $nu_0 = (P_(j_0))_(j=1)^k in E$，其中 $P_(j_0) = P_j$（$j != i$），且 $P_(i_0) in M_i$ 满足 $D(P_i, P_(i_0)) <= d_i + epsilon$ 与 $mu(P_(i_0)) > mu^*$，这是由 $d_i$ 的定义保证存在的。令 $mu_0 in RR^k$ 为 $nu_0$ 的分布之均值向量。由引理 15.1，我们有 $D(P_(nu pi), P_(nu_0 pi)) <= E_(nu pi)[T_i(n)](d_i + epsilon)$，并且由定理 14.2，对任意事件 $A$，

#ceq($ P_(nu pi)(A) + P_(nu_0 pi)(A^c) >= 1/2 exp(- D(P_(nu pi), P_(nu_0 pi))) >= 1/2 exp(-E_(nu pi)[T_i(n)])(d_i + epsilon)) $)

现在取 $A = \{T_i(n) > n/2\}$，并令 $R_n = R_n(pi, nu)$ 与 $R_(n_0) = R_n(pi, nu_0)$。于是，

#ceq($ R_n + R_(n_0) &>= (P_(nu pi)(A) Delta_i + P_(nu_0 pi)(A^c)(mu_(0i) - mu^*))/2 \
  &>= min\{Delta_i, mu_(0i) - mu^*\} (P_(nu pi)(A) + P_(nu_0 pi)(A^c))/2 \
  &>= min\{Delta_i, mu_(0i) - mu^*\}/4 exp(-E_(nu pi)[T_i(n)])(d_i + epsilon)) $)

整理并取下极限可得

#ceq($ lim inf_(n -> infinity) E_(nu pi)[T_i(n)])/log(n) &>= 1/(d_i + epsilon) lim inf_(n -> infinity) log( n min\{Delta_i, mu_(0i) - mu^*\}/(4 (R_n + R_(n_0))) )/log(n) \
  &= 1/(d_i + epsilon) (1 - lim sup_(n -> infinity) log(R_n + R_(n_0))/log(n)) \
  &= 1/(d_i + epsilon) $)

其中最后一个等号来自一致性的定义，该定义表明对任意 $p > 0$，存在常数 $C_p$，使得对充分大的 $n$ 有

#ceq($ R_n + R_(n_0) <= C_p n^p $)

即

#ceq($ lim sup_(n -> infinity) log(R_n + R_(n_0))/log(n) <= lim sup_(n -> infinity) (p log(n) + log(C_p))/log(n) = p $)

由于 $p > 0$ 是任意的，并对 $epsilon$ 取极限趋于零，即得所求结果。

表 16.1 给出了 $d_"inf"(P, mu^*, M)$（$d_(inf)$，P、$mu^*$、$M$）的显式公式；这些量的计算都是直接的（习⁠题 16.1）。下界及 $c^*(nu, E)$ 的定义具有相当根本的意义，因为对大多数类 $E$，存在某个策略 $pi$，使得

#eqn("(16.3)", $ lim_(n -> infinity) R_n(pi, nu)/log(n) = c^*(nu, E)  "for all"  nu in E $)

这正是将策略称为在类 $E$ 上渐近最优的理由，当式 (16.3) 成立时即称为渐近最优。例如，第 8 章中的 UCB 和第 10 章中的 KL-UCB，分别对 $cal(E)_k^N (1)$ 与 $cal(E)_k^B$ 是渐近最优的。

#tab("16.1", [当 $P$ 的均值小于 $mu^*$ 时，不同参数族中 $d_"inf"$ 的表达式], table(columns: 3, align: (left, left, center), [$M$], [$P$], [$d_"inf"(P, mu^*, M)$], [$\{cal(N)(mu, sigma^2) : mu in RR\}$], [$cal(N)(mu, sigma^2)$], [$(mu - mu^*)^2/(2 sigma^2)$], [$\{cal(N)(mu, sigma^2) : mu in RR, sigma^2 in (0, infinity)\}$], [$cal(N)(mu, sigma^2)$], [$1/2 log (1 + (mu - mu^*)^2/sigma^2)$], [$\{B(mu) : mu in [0, 1]\}$], [$B(mu)$], [$mu log (mu/mu^*) + (1 - mu) log ((1 - mu)/(1 - mu^*))$], [$\{U(a, b) : a, b in RR\}$], [$U(a, b)$], [$log (1 + frac(2(((a + b)/2 - mu^*))^2, (b - a)^2))$]))

#heading(level: 2)[有限时间界]

通过对一致性构造有限时间类似物，可以证明一个有限时间的依赖实例下界。首先是一条引理，概括了通过将 Bretagnolle–Huber 不等式（定理 14.2）与散度分解引理（引理 15.1）串联所能得到的结果。

#lem("16.3")[令 $nu = (P_i)$ 与 $nu^0 = (P_i^0)$ 为两个仅在动作 $i in [k]$ 的奖励分布上不同的 $k$ 臂随机赌博机。假设 $i$ 在 $nu$ 中次优，而在 $nu^0$ 中唯一最优。令 $lambda = mu_i(nu^0) - mu_i(nu)$。则对任意策略 $pi$，
#eqn("(16.4)", $ E_(nu pi)[T_i(n)]) >= frac(log min(lambda^(-Delta_i(nu)/4), Delta_i(nu)) + log(n) - log(R_n(nu) + R_n(nu^0)), D(P_i, P_i^0)) $) ]

该引理对有限 $n$ 和任意 $nu$ 成立，并可用于推导任何足够丰富的环境类 $cal(E)$ 的有限时间依赖实例下界。下面的结果为高斯赌博机给出有限时间的依赖实例界；其中渐近意义下的一致性被“极小极大遗憾不太大”的假设取代。仅凭这一假设，便足以表明没有任何距离极小极大最优很近的策略，在任何实例上都能远优于 UCB。

#thm("16.4")[令 $nu in cal(E)_(N^k)$ 为一个平均向量 $mu in RR^k$、次优间隙 $Delta in [0, infinity)^k$ 的 $k$ 臂高斯赌博机。令 $N$ 为自然数集合的非空子集，
#ceq($ E(nu) = \{nu^0 in cal(E)_(N^k) : mu_i(nu^0) in [mu_i, mu_i + 2 Delta_i]), 1 <= i <= k\} $)
设 $C > 0$ 与 $p in (0, 1)$ 为常数，且 $pi$ 为策略，使得
$ R_n(pi, nu^0) <= C n^p $
对所有 $n in NN$ 与 $nu^0 in E(nu)$ 成立。则对任意 $epsilon in (0, 1]$ 及]

$n in NN$，

#eqn("(16.5)", $R_n(pi, nu) >= (2/((1 + epsilon)^2)) sum_(i: Delta_i > 0) ((1 - p) log(n) + log(epsilon Delta_i/(8 C)))/Delta_i$)

#proof[固定 $n in NN$。设 $i$ 在 $nu$ 中次优，并选取 $nu^0 in cal(E)(nu)$ 使得当 $j != i$ 时 $mu_j(nu^0) = mu_j(nu)$，且 $mu_i(nu^0) = mu_i + Delta_i (1 + epsilon)$。则由引理 16.3，取 $lambda = Delta_i (1 + epsilon)$，

#ceq($ E_(nu pi) [T_i (n)] &>= 2/(Delta_i (1 + epsilon)^2) [ log(n/(2 C n p)) + log(min \{lambda - Delta_i, Delta_i\}/4) ] \
  &= 2/(Delta_i (1 + epsilon)^2) [ (1 - p) log (n) + log(epsilon Delta_i/(8 C)) ] $)

将其代入基本遗憾分解恒等式（引理 4.5）即得结果。]

当 $p = 1/2$ 时，这个下界中的首项大约是渐近界的一半。这种效应可能是真实的。所考虑的策略类比渐近下界中的类更大，因此对于给定环境调优最佳的策略也可能获得更小的遗憾。

#heading(level: 2)[注记]

#noteitem("1", [我们提到过，对于大多数类 $cal(E)$，都存在满足式 (16.3) 的策略。其形式由该下界推导而来，并通过对底层分布作一些额外假设。有关细节，请参见 Burnetas 与 Katehakis [1996] 的文章，这也是定理 16.2 的原始出处。])

#noteitem("2", [本章的分析仅适用于无结构类。没有这一假设，策略可能通过玩其他臂来了解某一臂的奖励，从而使遗憾大幅降低。结构化赌博机的下界更为微妙，将在后续章节逐个案例讨论。])

#noteitem("3", [表 16.1 中分析的类别全是参数学的，这使得解析计算成为可能。非参数学情下的分析相对较少，但我们知道有三个例外，读者可参见相应的来源。第一个是支撑集有界的分布类：$cal(M) = \{P : "Supp"(P) subset.eq [0, 1]\}$，已被 [Honda and Takemura, 2010] 精确分析。第二个是半有界支撑的分布类：$cal(M) = \{P : "Supp"(P) subset.eq (-infinity, 1])\}$ [Honda and Takemura, 2015]。第三个是有界峰度的分布类：$cal(M) = \{P : "Kurt"_(X ~ P) [X] <= kappa\}$ [Lattimore, 2017]。])

#heading(level: 2)[文献注记]

渐近最优性的一致性假设表述最早出现在 Lai 和 Robbins [1985] 的开创性论文中，随后被 Burnetas 和 Katehakis [1996] 推广。在上界方面，目前已存在对单参数指数族渐近最优的策略 [Cappé et al., 2013]。直到最近，关于奖励分布多参数类的渐近最优性尚无结果。近期，高斯分布（未知均值与方差）[Cowan et al., 2018] 以及均匀分布 [Cowan and Katehakis, 2015] 方面已有一些进展。与非参数奖励分布类的渐近最优策略相关的开放问题仍然很多。当奖励分布离散且有限支撑时，渐近最优策略由 Burnetas 和 Katehakis [1996] 给出，尽管精确常数难以解释。对于有界支撑类，已有一个相对完整的解法 [Honda and Takemura, 2010]。即使在半有界情形下，事情也开始变得模糊 [Honda and Takemura, 2015]。其中一位作者认为具有有界峰度的类别相当有趣，但这里的情况只能被理解到常数因子的层面 [Lattimore, 2017]。定理 16.4 的渐近变体由 Salomon et al. [2013] 给出。有限时域的依赖实例下界已被多位作者提出，包括两臂情形的 Kulkarni 和 Lugosi [2000]，以及一般情形的 Garivier et al. [2019] 和 Lattimore [2018]。如前所述，ETC 策略以及基于消除的算法都无法实现渐近最优性：Garivier et al. [2016b] 表明，无论这些算法如何调优，它们都必须相对于最优渐近遗憾在标准高斯赌博机问题上产生额外的因子 2 的乘性惩罚。

#heading(level: 2)[习⁠题]

#exer("16.1", [相对熵计算。验证表 16.1 中的计算。])

#exer("16.2", [Rademacher 噪声。设 $R(mu)$ 为平移 Rademacher 分布，其中对 $mu in RR$ 和 $X tilde.op R(mu)$，由 $P(X = mu + 1) = P(X = mu - 1) = 1/2$ 刻画。(a) 证明对任意 $mu < mu^*$，$D_("inf")(R(mu), mu^*, M) = infinity$。(b) 为具有平移 Rademacher 奖励的赌博机设计一个策略 $pi$，使得对所有 $n$ 和 $v in M^k$，遗憾满足 #ceq($R_n(pi, v) <= 3 sum_(i=1)^k Delta_i$)。(c) 第 (a) 部分和第 (b) 部分的结果似乎与第 15 章末尾注记 1 中的启发式分析相矛盾。请解释。])

#exer("16.3", [渐近下界：指数族。设 $cal(M) = \{P_theta : theta in Theta\}$ 为一个指数族，其充分统计量等于恒等映射，$cal(E) = cal(M)^k$，$pi$ 为 $cal(E)$ 上的一致策略。证明在习⁠题 10.4 中所证的遗憾渐近上界是紧的。])

#exer("16.4", [未知次高斯常数。设 $cal(M) = \{P : "存在" sigma^2 >= 0 "使得" P "是" sigma^2"-次高斯的"\}$。(a) 找一分布 $P$，使得 $P in.not cal(M)$。(b) 设 $P in cal(M)$ 的均值为 $mu in RR$。证明对所有 $mu^* > mu$，都有 $d_(inf)(P, mu^*, cal(M)) = 0$。(c) 设 $cal(E) = \{(P_i) : P_i in cal(M), forall  1 <= i <= k\}$。证明当 $k > 1$ 时，对所有一致策略 $pi$，对所有 $nu in cal(E)$，有 $liminf_(n -> infinity) frac(R_n(pi, nu), log(n)) = infinity$。(d) 设 $f : NN -> [0, infinity)$ 为任一单调递增的函数，且 $lim_(n->infinity) f(n)/log(n) = infinity$。证明存在一策略 $pi$，使得对所有 $nu in cal(E)$（$cal(E)$ 与上一部分相同），有 $limsup_(n -> infinity) frac(R_n(pi, nu), f(n)) = 0$。(e) 推出 $cal(E)$ 上存在一致策略。])

#exer("16.5", [极小极大下界。利用引理 16.3 证明定理 15.2，可能需采用不同的常数。])

#exer("16.6", [细化低阶项。设 $k = 2$，对 $nu in cal(E)_(N)^(2)$，令 $Delta(nu) = max\{Delta_1(nu), Delta_2(nu)\}$。设定 $pi$ 为一策略，使得对所有满足 $Delta(nu) <= 1$ 的 $nu in cal(E)_N^(2)$，都有 #eqn("(16.6)", $R_n(pi,nu) <= frac(C log(n), Delta(nu))$) 。(a) 给出满足式 (16.6) 的一策略的例子。(b) 设 $i = 2$ 对 $nu$ 次优，且 $alpha in (0, 1)$ 为使得 $E_(nu pi)[T_2(n)] = 2^(2log(alpha)/Delta(nu))$ 的数。令 $nu^0$ 为替代环境，其中 $mu_1(nu^0) = mu_1(nu)$ 且 $mu_2(nu^0) = mu_1(nu) + 2Delta(nu)$。证明 $exp(-D(P_(nu pi), P_(nu^0pi))) = frac(1, alpha)$。(c) 令 $A$ 为事件 $T_2(n) >= n/2$。证明 $P_(nu pi)(A) <= frac(2C log(n), n Delta(nu)^2)$ 且 $P_(nu^0pi)(A) >= frac(1, 2alpha) - frac(2C log(n), n Delta(nu)^2)$。(d) 证明 $R_n(pi,nu^0) >= frac(n Delta(nu), 2)(frac(1, 2alpha) - frac(2C log(n), n Delta(nu)^2))$。])

(e) 证明 $alpha >= 8C log(n)$，并据此得出
#ceq($ R_n (pi, nu) >= 1/(2 Delta(nu)) log( n Delta(nu)^2 / (8C log(n)) ) $)
(f) 将该论证推广到任意个臂。

在习⁠题 7.6 中，你证明了存在一个赌博机策略 $pi$，使得对某个普适常数 $C > 0$ 以及任意 $nu in E^k[0, b]$——即取值于 $[0, b]$ 的 $k$ 臂赌博机，$pi$ 在 $nu$ 上的遗憾 $R_n (pi, nu)$（经过 $n$ 轮后）满足
#ceq($ R_n (pi, nu) <= C sum_(i: Delta_i > 0) ( Delta_i + b + (sigma_i^2 / Delta_i) log(n) ) $)
其中 $Delta_i = Delta_i (nu)$ 是动作 $i$ 的动作间隙，$sigma_i^2 = sigma_i^2 (nu)$ 是臂 $i$ 的奖励方差。特别地，这就是式 (7.14) 中的不等式。下一个习⁠题要求你证明，此界中同时出现 $b$ 与 $Delta_i^2$ 两项是必要的。

#exer("16.7", [尖锐性（式 (7.14) 的尖锐性）])[
设 $k > 1$，$b > 0$ 且 $c > 0$ 任意。证明不存在一个策略 $pi$，使得以下两式中任意一式成立：
#ceq($ lim sup_(n -> infinity) (R_n (pi, nu) / log(n)) <= c b, quad forall nu in E^k[0, b]) $)
或
#ceq($ lim sup_(n -> infinity) (R_n (pi, nu) / log(n)) <= c sum_(i: Delta_i > 0) (sigma_i^2 (nu) / Delta_i (nu)), quad forall nu in E^k[0, b]) $)
即原书式 (16.7) 与式 (16.8)。

这个结果背后的直觉如下：式 (16.7) 不可能成立，因为这意味着对于某个策略，遗憾是对数级别且常数与间隙无关；但直观上，若方差是常数的，则对数遗憾的系数必须随间隙变得更小时而增大。同理，式 (16.8) 也不可能成立，因为即使方差趋于零，我们依然预期遗憾为对数级别，且系数与间隙的倒数成正比，这正如伯努利赌博机的情形所示。此习⁠题见 Audibert 等人 [2007]。
]

#exer("16.8", [遗憾方差的下界])[
设 $k > 1$，且 $E subset.eq R^k$ 为 $k$ 臂高斯赌博机的集合，其中所有臂的均值奖励均落在 $[0, 1]$ 中。设 $pi$ 是一个策略，使得对所有 $nu in E$，
#ceq($ lim sup_(n -> infinity) (R_n (pi, nu) / log(n)) <= sum_(i: Delta_i > 0) (2 (1 + p) / Delta_i) $)
证明
#ceq($ lim sup_(n -> infinity) sup_(nu in E) (log(V[hat(R)_n (pi, nu)]) / ((1 - p) log(n))) >= 1 $)
其中 $hat(R)_n (pi, nu) = n mu_* (nu) - sum_(t=1)^n mu_(A_t) (nu)$。
]
