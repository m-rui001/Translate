#import "../style.typ": *
#chapter(15)[极小极大下界]

在短暂的讯息论之旅之后，让我们回到 k 臂随机赌博机的世界。下文中，我们固定时域 $n > 0$ 以及动作数 $k > 1$。本章有两个部分。第一个部分是对固定策略以及不同赌博机的典范赌博机模型中测度之间的相对熵进行精确计算。在第二部分中，我们证明一个极小极大下界，以形式化第 13 章中给出的直观论证。

#heading(level: 2)[赌博机间的相对熵]

下面的结果将被反复使用。一些推广见习⁠题。

#lem("15.1", title: [散度分解])[设 $nu = (P_1, ..., P_k)$ 是与某一 $k$ 臂赌博机相关联的奖励分布，而 $nu^0 = (P_1^0, ..., P_k^0)$ 是与另一 $k$ 臂赌博机相关联的奖励分布。固定某策略 $pi$，并令 $P_nu = P_(nu pi)$ 与 $P_(nu^0) = P_(nu^0 pi)$ 为由 $pi$ 与 $nu$（分别为 $pi$ 与 $nu^0$）的 $n$ 轮互联所诱导的典范赌博机模型（第 4.6 节）上的概率测度。则
#eqn("(15.1)", $D(P_nu, P_(nu^0)) = sum_(i=1)^k EE_nu[T_i(n)]) D(P_i, P_i^0)$)]

#proof[假设 $D(P_i, P_i^0) < infinity$ 对所有 $i in [k]$ 成立。于是 $P_i << P_i^0$。定义
$lambda = sum_(i=1)^k (P_i + P_i^0)$，它是由下式定义的测度：$lambda(A) = sum_(i=1)^k (P_i(A) + P_i^0(A))$，对任意可测集 $A$ 成立。定理 14.1 表明，只要 $d P_nu / d P_(nu^0) < +infinity$，
#ceq($D(P_nu, P_(nu^0)) = EE_nu[log (d P_nu / d P_(nu^0))])$)
回想到 $rho$ 是 $[k]$ 上的计数测度，我们发现关于乘积测度 $(rho times lambda)^n$ 的 $P_nu$ 的 Radon–Nikodym 导数由式 (4.7) 给出为
#ceq($p_(nu pi)(a_1, x_1, ..., a_n, x_n) = product_(t=1)^n pi_t(a_t | a_1, x_1, ..., a_(t-1), x_(t-1)) p_(a_t)(x_t)$)]

$P_nu^0$ 的密度除了将 $p_(a_t)$ 替换为 $p_(a_t)^0$ 以外完全相同。于是

#eqn("(15.2)", $ log frac(d P_nu, d P_nu^0)(a_1, x_1, ..., a_n, x_n) = sum_(t=1)^n log frac(p_(a_t)^0(x_t), p_(a_t)(x_t)) $)

其中我们用到了 Radon–Nikodym 导数的链式法则，以及涉及策略的项相互抵消这一事实。对两边取期望，

#ceq($ E_nu log frac(d P_nu, d P_nu^0)(A_1, X_1, ..., A_n, X_n) = sum_(t=1)^n E_nu log frac(p_(A_t)^0(X_t), p_(A_t)(X_t)) $)

并且

#ceq($ E_nu log frac(p_(A_t)^0(X_t), p_(A_t)(X_t)) = E_nu E_nu [ log frac(p_(A_t)^0(X_t), p_(A_t)(X_t)) | A_t ] = E_nu D(P_(A_t), P_(A_t)^0) $)

其中，在第二个等号中我们用到在 $P_nu( dot  | A_t)$ 下，$X_t$ 的分布为 $d P_(A_t) = p_(A_t) d lambda$。代回前一个显示，

#ceq($
  E_nu log frac(d P_nu, d P_nu^0)(A_1, X_1, ..., A_n, X_n) &= sum_(t=1)^n E_nu log frac(p_(A_t)^0(X_t), p_(A_t)(X_t)) \
  &= sum_(t=1)^n E_nu D(P_(A_t), P_(A_t)^0) \
  &= sum_(i=1)^k sum_(t=1)^n E_nu [ 1_(A_t = i) D(P_i, P_i^0) ] \
  &= sum_(i=1)^k E_nu [ T_i(n) ] D(P_i, P_i^0)
$)

当式 (15.1) 的右端为无穷时，由我们前面的计算可以不难看出，左端也同样为无穷。

顺带指出，该散度分解无论动作集是离散还是连续都成立。在更一般的形式中，必须将对动作求和替换为关于某个适当非负测度的积分，而后者推广了臂被拉的期望次数。详情见习⁠题 15.8。

#heading(level: 2)[极小极大下界]

回忆 $cal(E)_k(1)$ 是单位方差的高斯赌博机类，它可以由其均值向量 $mu in RR^k$ 参数化。给定 $mu in RR^k$，令 $nu_mu$ 为高斯赌博机，其中第 $i$ 臂的奖励分布为 $N(mu_i, 1)$。

#thm("15.2")[
设 $k > 1$ 且 $n >= k - 1$。则对任意策略 $pi$，存在均值向量 $mu in [0, 1]^k$，使得
$ R_n(pi, nu_mu) >= 1/sqrt(27) quad sqrt((k - 1)n) $
]

#fig("15.1", [极小极大下界的思想。给定一个策略和一个环境，邪恶的对手选择另一个环境，使该策略至少在其中一个环境中遭受很大的遗憾。], [#figph("15.1")])

由于 $nu_mu in cal(E)_N^k(1)$，因此当 $n >= k - 1$ 时，$cal(E)_N^k(1)$ 的极小极大遗憾被上述显示式右端所下界：

#ceq($ R_n^* (cal(E) N_k^((1))) >= 1/27 sqrt((k - 1) n) $)

证明的思想如图 15.1 所示。

#proof[
固定一个策略 π。令 ∆ ∈ [0, 1/2] 为稍后选择的某个常数。如第 13 章建议的，我们从单位方差、均值向量 µ = (∆, 0, 0, ..., 0) 的高斯赌博机开始。该环境与 π 给出典范赌博机模型 (H#sub[n], F#sub[n]) 上的分布 P#sub[νµ, π]。为简洁起见，我们用 P#sub[µ] 代替 P#sub[νµ, π]，并用 E#sub[µ] 表示 P#sub[µ] 下的期望。为了选择第二个环境，令

#ceq($ i = op("argmin")_(j > 1) E_µ [T_j (n)]) $)

由于 sum#sub[j = 1]#super[k] E#sub[µ] [T#sub[j] (n)] = n，因此 E#sub[µ] [T#sub[i] (n)] ≤ n/(k − 1)。第二个赌博机也是高斯赌博机，单位方差，均值为

#ceq($ µ_0 = (∆, 0, 0, ..., 0, 2∆, 0, ..., 0) $)

其中具体地 µ#sub[0i] = 2∆。因此，除非在指标 i 处，µ#sub[j] = µ#sub[0j]，且在 νµ 中最优臂是第一个臂，而在 νµ#sub[0] 中臂 i 是最优的。我们将 P#sub[µ#sub[0]] 记为 P#sub[νµ#sub[0], π]。

根据引理 4.5 和一个简单的计算，得到

#ceq($ R_n (π, ν_µ) >= P_µ (T_1 (n) ≤ n/2) frac(n∆, 2) quad "且" quad R_n (π, ν_(µ_0)) > P_(µ_0) (T_1 (n) > n/2) frac(n∆, 2) $)

然后，应用上一章（定理 14.2）的 Bretagnolle–Huber 不等式，得到

#eqn("(15.3)", $ R_n (π, ν_µ) + R_n (π, ν_(µ_0)) &> frac(n∆, 2) (P_µ (T_1 (n) ≤ n/2) + P_(µ_0) (T_1 (n) > n/2)) \
  &>= frac(n∆, 4) exp(- D(P_µ, P_(µ_0))) $)

剩下的工作是上界 D(P#sub[µ], P#sub[µ#sub[0]])。为此，我们使用引理 15.1 和 µ 与 µ#sub[0] 的定义，得到

#ceq($ D(P_µ, P_(µ_0)) = E_µ [T_i (n)]) D(N(0, 1), N(2∆, 1)) = E_µ [T_i (n)] frac((2∆)^2, 2) ≤ frac(2 n ∆^2, k - 1) $)

将其代入前一个显示式，我们发现

#ceq($ R_n (π, ν_µ) + R_n (π, ν_(µ_0)) >= frac(n∆, 4) exp( - frac(2 n ∆^2, k - 1) ) $)

最后通过选择 $Delta = sqrt((k - 1)/(4n)) <= 1/2$ 完成结果，该不等式由定理陈述中的假设给出。最后的步骤是下界 exp(−1/2)，并使用 2 max(a, b) ≥ a + b。
]

我们鼓励读者阅读习⁠题 15.2 中概述的替代证明，它走了一条略有不同的路径。

#heading(level: 2)[注记]

#noteitem("1", [我们使用高斯噪声模型，是因为在这种情况下 KL 散度计算非常容易，但我们实际上只用到了：当均值之间的差距 ∆ = µ#sub[i] − µ#sub[i#sub[0]] 很小时，D(P#sub[i], P#sub[i#sub[0]]) = O((µ#sub[i] − µ#sub[i#sub[0]])#super[2])。虽然显然并非对所有分布都成立，但它经常成立。为什么？设 {P#sub[µ] : µ ∈ $RR$} 为 Ω 上某个参数族的分布，并假设分布 P#sub[µ] 的均值为 µ。假设密度具有二阶可微性，并且一切足够好，以至于积分和导数可以交换（这几乎总是如此），我们可以对关于展开泰勒级数……])

µ 用来证明
#ceq($
D(P_mu, P_(mu+Delta)) & ≈ ( ∂/∂Delta D(P_mu, P_(mu+Delta)) )_(Delta=0) Delta + 1/2 ( ∂^2/∂Delta^2 D(P_mu, P_(mu+Delta)) )_(Delta=0) Delta^2 \
&= ∫_Omega ( ∂/∂Delta log(d P_mu/d P_(mu+Delta)) )_(Delta=0) d P_mu Delta + I(mu) Delta^2/2 \
&= -∫_Omega ( ∂/∂Delta log(d P_(mu+Delta)/d P_mu) )_(Delta=0) d P_mu Delta + I(mu) Delta^2/2 \
&= -∫_Omega ( ∂/∂Delta ( d P_(mu+Delta)/d P_mu ) )_(Delta=0) d P_mu Delta + I(mu) Delta^2/2 \
&= -( ∂/∂Delta ∫_Omega d P_(mu+Delta)/d P_mu d P_mu )_(Delta=0) Delta + I(mu) Delta^2/2 \
&= -( ∂/∂Delta ∫_Omega d P_(mu+Delta) )_(Delta=0) Delta + I(mu) Delta^2/2 \
&= I(mu) Delta^2/2.
$)

其中 $I(mu)$ 在第二行中引入，称为族 $(P_mu)_mu$ 在 $mu$ 处的 Fisher 信息（Fisher information）。注意，若 $lambda$ 是 $(P_(mu+Delta))$ 对小 $Delta$ 的公共支配测度，则 $d P_(mu+Delta) = p_(mu+Delta) d lambda$，并且可写为
#ceq($
I(mu) = -∫_Omega ( ∂^2/∂Delta^2 log p_(mu+Delta) )_(Delta=0) p_mu d lambda .
$)

这正是初等教材中通常给出的形式。所有这些的要点是：当 $Delta$ 小时，$D(P_mu, P_(mu+Delta))$ 确实关于 $Delta$ 是二次的，其尺度由 $I(mu)$ 提供；因此最坏情况遗憾总是 $O(sqrt(n k))$，只要所考虑的分布类足够丰富且不过于怪异。

#noteitem("2", [我们现在证明了一个下界 $Omega(sqrt(n k))$，而许多上界是 $O(log(n))$。并不矛盾，因为对数界依赖于次优间隙的倒数，而后者可能非常大。])

#noteitem("3", [我们的下界只对 $n ≥ k - 1$ 证明了。在习⁠题 15.3 中，我们要求你证明：当 $n < k - 1$ 时，存在一个赌博机使得 $R_n ≥ (n(2k - n - 1))/(2k) > n/2$。])

#noteitem("4", [证明定理 15.2 所用的方法可看作统计学中 Le Cam 方法的一个推广与加强。回忆起来，式 (15.3) 建立了：对任意 $mu$ 和 $mu_0$，
#ceq($ inf_(pi) sup_(nu) R_n(pi, nu) ≥ (n Delta)/8 exp(-D(P_mu, P_(mu_0))) . $)
要解释 Le Cam 的方法，我们需要一点记号。设 $X$ 是结果空间，$P$ 是 $X$ 上的测度集合，$theta : P → Theta$，其中 $(Theta, d)$ 是一个度量空间。估计量是函数 $hat(theta) : X^n → Theta$。Le Cam 的方法用于证明])

关于从 $P$ 中独立同分布抽取的数据估计 $theta(P)$ 时，当估计误差用 $d$ 度量时，极小极大期望误差 $rho_n^*$ 的极小极大下界为：

#eqn("(15.4)", $ rho_n^* = inf_(hat(theta)) sup_(P in cal(P)) EE_(X_1, ..., X_n ~ P^n)[d(hat(theta)(X_1, ..., X_n), theta(P))]) $)

其思想是选择 $P_0, P_1 in cal(P)$ 使 $d(theta(P_0), theta(P_1)) exp(-n D(P_0, P_1))$ 最大化，其依据是对任意 $P_0, P_1 in cal(P)$，

#eqn("(15.5)", $ rho_n^* >= Delta/8 exp(-n D(P_0, P_1)) $)

其中 $Delta = d(theta(P_0), theta(P_1))$。与赌博机下界相比，这里有两点不同：在赌博机下界中，(i) 我们处理的是序贯情形，以及 (ii) 在选择了 $P_0$ 之后，我们以依赖于算法的方式选择 $P_1$。这提供了一个极其需要的额外加成，否则该方法将无法捕捉 $P$ 的特征是如何体现在极小极大风险（在我们的情形下，即遗憾）中的。

#heading(level: 2)[文献注记]

我们所知的关于下界的第一个工作，是 Vogel [1960] 对两臂伯努利赌博机所做的非凡精确的极小极大分析。Bretagnolle–Huber 不等式（定理 14.2）首先被 Bubeck 等 [2013b] 用于赌博机。正如注记中所述，将该不等式用于下界证明，在统计学中被称为 Le Cam 方法［Le Cam, 1973］。定理 15.2 的证明使用了 Gerchinovitz 和 Lattimore [2016] 的相同思想，而习⁠题 15.2 中的另一种证明基本上归功于 Auer 等 [1995]，他们分析了更困难的伯努利奖励情形（见习⁠题 15.4）。Yu [1997] 描述了 Le Cam 方法在被动、统计情形下的一些替代方法。这些替代方法可以（且经常被）改造用于序贯情形。

#heading(level: 2)[习⁠题]

#exer("15.1", [（Le Cam 方法）证明式 (15.5) 中的断言。])

#exer("15.2", [（定理 15.2 的另一种证明）在此，你将用一种不同的方法证明定理 15.2。令 $c > 0$，$Delta = 2c sqrt(k/n)$，并对每个 $i in \{0, 1, ..., k\}$，令 $mu^(i) in RR^k$ 满足 $mu_j^(i) = 1_(i = j) Delta$。（注意 $mu^(0) = 0$。）进一步将定理 15.2 证明中的记号缩写为 $E_i [dots.c] = EE_(mu^(i)) [dots.c]$。])

#exer("15.2", [(a) 利用 Pinsker 不等式（式 (14.12)）、引理 15.1 以及习⁠题 14.4 的结论，证明 $E_i[T_i(n)] <= E_0[T_i(n)] + (n/4)Δ E_0[T_i(n)] = E_0[T_i(n)] + c sqrt(n k E_0[T_i(n)])$。
(b) 利用上一问、Jensen 不等式以及恒等式 $sum_(i=1)^k E_0[T_i(n)] = n$，证明
$sum_(i=1)^k E_i[T_i(n)] <= n + c sum_(i=1)^k sqrt(n k E_0[T_i(n)]) <= n + c k n$。
(c) 令 $R_i = R_n(π, G_µ(i))$。选取某个 $c > 0$，使 $sum_(i=1)^k R_i = Δ sum_(i=1)^k (n − E_i[T_i(n)]) >= Δ (n k − n − c k n) = 2c sqrt(k/n)(n k − n − c k n) >= (n k/8) sqrt(k/n) = (k/8)sqrt(k n)$。
(d) 由此可得存在某个 $i ∈ [k]$，使得 $R_i >= (1/8)sqrt(k n)$。])

本习⁠题使用的方法借鉴自 Auer et al. [2002b]，并与统计学中称为 Assouad 方法的下界技术密切相关 [Yu, 1997]。

#exer("15.3", [对小的时域的下界])[设 $k > 1$ 且 $n < k$。证明对任意策略 $π$，存在一个单位方差的高斯赌博机，其均值 $µ ∈ [0, 1]^k$，使得 $R_n(π, ν_µ) >= n(2k − n − 1)/(2k) > n/2$。]

#exer("15.4", [伯努利赌博机的下界])[回忆表 4.1：$E_(B)^(k)$ 是 $k$ 臂伯努利赌博机的集合。证明存在一个通用常数 $c > 0$，使得对任意 $2 <= k <= n$，都有 $R_n^*(E_(B)^(k)) = inf sup_(π) R_n(π, ν) >= c sqrt(n k)$。]

提示：利用 KL 散度被 χ 平方距离上界控制（式 (14.16)）。

#exer("15.5", [第 9 章中我们证明了：若 $π$ 是 MOSS 策略且 $ν ∈ E S G_k(1)$，则])[$R_n(π, ν) <= C sqrt(k n + sum_(i : Δ_i > 0) Δ_i)$。]

其中 $C > 0$ 是一个普适常数。证明对求和的依赖不能被消除。

提示：你将必须用到对所有 $t$，$T_i(t)$ 都是整数这一事实。

#exer("15.6", [explore-then-commit 的下界])[设 $"ETC"_(n m)$ 为以 $n$ 和 $m$ 分别为输入的 explore-then-commit 策略（算法 1）。证明对所有 $m$，存在 $mu in [0,1]^k$ 使得
#ceq($R_n("ETC"_(n m), nu_mu) >= c min(n, n^(2/3) k^(1/3))$)
其中 $c > 0$ 是一个普适常数。]

#exer("15.7", [散度分解的停时版本])[考虑引理 15.1 中的设定，令 $F_t = sigma(A_1, X_1, ..., A_t, X_t)$，并令 $tau$ 是一个 $(F_t)$-可测停时。那么，对任意 $F_tau$-可测的随机元 $X$，
$D(P_nu^X, P_(nu^0)^X) <= sum_(i=1)^k E_nu[T_i(tau)] D(P_i, P_i^0)$，
其中 $P_nu^X$ 和 $P_(nu^0)^X$ 分别是 $X$ 在 $nu$ 和 $nu^0$ 下的分布。

提示：使用习⁠题 14.10 和习⁠题 14.9。]

#exer("15.8", [更一般动作空间下的散度分解])[本习⁠题的目的是证明散度分解引理（引理 15.1）在更一般的动作空间 $(A, G)$ 下仍然成立。从第 4.7 节的设定出发，令 $P_nu = P_nu^pi$ 和 $P_(nu^0) = P_(nu^0)^pi$ 分别是由 $pi$ 与 $nu$（以及 $pi$ 与 $nu^0$）之间的互连诱导的典范赌博机模型上的测度。

(a) 证明
#eqn("(15.6)", $D(P_nu, P_(nu^0)) = ∫_(a in A) D(P_a, P_a^0) d G_nu(a)$)
其中 $G_nu$ 是定义在 $(A, G)$ 上的测度，由
$G_nu(B) = E_nu[ sum_(t=1)^n 1_(A_t in B)]$
给出。

(b) 证明
#ceq($D(P_nu, P_(nu^0)) = E[ sum_(t=1)^n D(P_(A_t), P_(A_t)^0)]$)

提示：使用习⁠题 14.12 中相对熵链式法则的适当调整形式。]
