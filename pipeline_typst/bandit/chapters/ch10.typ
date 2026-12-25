#import "../style.typ": *
#chapter(10)[置信上界算法：伯努利噪声]

在前几章中，我们假设奖励的噪声是某个已知 σ > 0 的 σ-次高斯。这种假设的优点是简洁且相对一般，但有时需要更强的假设，并且经常能带来更强的结果。在本章中，我们假设奖励是伯努利的，这意味着 $X_t in \{0, 1\}$。这是一个出现在许多应用中的基本设定。例如，在点击率预测中，用户要么点击链接，要么不点击。伯努利赌博机由平均收益向量 $mu in [0, 1]^k$ 刻画，并且在第 $t$ 轮中观察到的奖励为 $X_t tilde.op B(mu_(A_t))$。

伯努利分布无论其均值如何都是 1/2-次高斯的（习⁠题 5.12）。因此前几章的结果是适用的，并且调参得当的 UCB 享有对数遗憾。然而，奖励是伯努利的额外信息并没有被这些算法充分利用。原因本质上是：伯努利随机变量的方差依赖于其均值，当方差小时，经验均值收敛得更快，这一事实应当被用来使置信区间更窄。

#heading(level: 2)[求和的伯努利随机变量的集中不等式]

为设计新的乐观算法，第一步是为未知参数构造置信集。对于伯努利赌博机，这对应于分析伯努利随机变量之和的经验均值的集中不等式。为此，以下定义将证明有用：

#defn("10.1", title: [伯努利分布之间的相对熵])[
伯努利分布的参数为 $p, q in [0, 1]$ 时，它们之间的相对熵为

#ceq($d(p, q) = p log(p/q) + (1 - p) log((1 - p)/(1 - q))$)

其中奇异点通过取极限来定义：$d(0, q) = log(1/(1 - q))$ 且 $d(1, q) = log(1/q)$，对任意 $q in [0, 1]$；且 $d(p, 0) = 0$ 当 $p = 0$ 时，否则为 $∞$；$d(p, 1) = 0$ 当 $p = 1$ 时，否则为 $∞$。
]

#remark[更一般地，相对熵或 Kullback–Leibler 散度是分布之间相似性的度量。一般定义、解释与讨论见第 14 章。]

#lem("10.2")[
设 $p, q, ε in [0, 1]$。下列各式成立：
(a) 函数 $d( dot , q)$ 与 $d(p,  dot )$ 是凸的，且在 $q$ 与 $p$ 处有唯一极小点。
(b) $d(p, q) ≥ 2(p - q)^2$（Pinsker 不等式）。
(c) 若 $p ≤ q - ε ≤ q$，则 $d(p, q - ε) ≤ d(p, q) - d(q - ε, q) ≤ d(p, q) - 2ε^2$。
]

#proof[
我们假设 $p, q in (0, 1)$。角点情形可分别容易地检验。(a)：$d( dot , q)$ 是负二进制熵函数 $h(p) = p log p + (1 - p) log(1 - p)$ 与一个线性函数之和。$h$ 的二阶导数为 $h''(p) = 1/p + 1/(1 - p)$，它是正的，从而 $h$ 是凸的。对固定的 $p$，函数 $d(p,  dot )$ 是 $h(p)$ 与凸函数 $p log(1/q)$ 和 $(1 - p) log(1/(1 - q))$ 之和。因此 $d(p,  dot )$ 是凸的。极小性来自 $d(p, q) > 0$（除非 $p = q$，此时 $d(p, p) = d(q, q) = 0$）。(b) 的更一般版本在第 15 章给出。这里的简单版本可由考虑函数 $g(x) = d(p, p + x) - 2x^2$ 证明，它显然满足 $g(0) = 0$。证明完成之需表明该函数在区间 $[-p, 1 - p]$ 上的唯一极小点就是它。细节留给习⁠题 10.1。对于 (c)，注意到

#ceq($h(p) = d(p, q - ε) - d(p, q) = p log(q/(q - ε)) + (1 - p) log((1 - q)/(1 - q + ε))$)

容易看出此时 $h$ 关于其自变量是线性且递增的。因此，由于 $p ≤ q - ε$，

#ceq($h(p) ≤ h(q - ε) = -d(q - ε, q)$)

这正是 (c) 中第一个不等式所需的结论。第二个不等式由 (b) 中的结果得出。
]

下面的引理控制着独立且同分布的伯努利随机变量序列的样本均值的集中不等式。

#lem("10.3", title: [切尔诺夫界])[
设 $X_1, X_2, ..., X_n$ 是均值为 $μ$ 的独立伯努利分布随机变量序列，且记 $hat(μ) = 1/n sum_(t=1)^n X_t$ 为样本均值。则对 $ε in [0, 1 - μ]$，有

#eqn("(10.1)", $P(hat(μ) ≥ μ + ε) ≤ exp(-n d(μ + ε, μ))$)

且对 $ε in [0, μ]$，

#eqn("(10.2)", $P(hat(μ) ≤ μ - ε) ≤ exp(-n d(μ - ε, μ))$)
]

证明 在这里我们再次使用 Cramér–Chernoff 方法。取常数 $lambda > 0$（稍后再选取）。于是，

#ceq($ P (hat(mu) >= mu + epsilon) &= P ( exp ( lambda sum_(t=1)^n (X_t - mu) ) >= exp ( lambda n epsilon ) ) \
  &<= ( E [ exp ( lambda sum_(t=1)^n (X_t - mu) ) ] ) / exp ( lambda n epsilon ) \
  &= ( mu exp ( lambda (1 - mu - epsilon) ) + (1 - mu) exp ( - lambda (mu + epsilon) ) )^n $)

该式的最小值由 $lambda = log ( frac((mu+epsilon)(1-mu), mu(1-mu-epsilon)) )$ 取得。因此，

#ceq($ P (hat(mu) >= mu + epsilon) &<= ( mu ( frac((mu+epsilon)(1-mu), mu(1-mu-epsilon)) )^(1-mu-epsilon) + (1-mu) ( frac((mu+epsilon)(1-mu), mu(1-mu-epsilon)) )^(-mu-epsilon) )^n \
  &= exp ( -n d ( mu + epsilon, mu ) ) $)

左尾的界限可同样证明。使用 Pinsker 不等式，可得

#ceq($ P (hat(mu) >= mu + epsilon), P (hat(mu) <= mu - epsilon) <= exp ( -2 n epsilon^2 ) $)

这与由 Hoeffding 引理（见式 (5.8)）所能得到的结果相同。令 $exp(-2n epsilon^2) = delta$，我们便恢复了通常的 $1 - delta$ 置信上界。事实上，当 $mu$ 接近 $1/2$ 时该界不可再改进，但当 $mu$ 接近零或一时，Chernoff 界要强得多。我们能否反演 Chernoff 尾界，得到当 $mu$（或 $hat(mu)$）趋近于零或一时自动更紧的置信区间？下面的推论给出了做法。

#cor("10.4")[设 $mu$、$hat(mu)$、$n$ 如上所述。则对任意 $a >= 0$，

#eqn("(10.3)", $ P (d (hat(mu), mu) >= a, hat(mu) <= mu) <= exp ( -n a ) $)

且

#eqn("(10.4)", $ P (d (hat(mu), mu) >= a, hat(mu) >= mu) <= exp ( -n a ) $)

此外，定义

#ceq($ U (a) = max \{ u in [0, 1]) : d(hat(mu), u) <= a \}, $)
#ceq($ L (a) = min \{ u in [0, 1]) : d(hat(mu), u) <= a \}. $)

则 $P (mu >= U (a)) <= exp ( -n a )$，且 $P (mu <= L (a)) <= exp ( -n a )$。]

证明 首先证明式 (10.3)。注意 $d(dot, mu)$ 在 $[0, mu]$ 上单调递减，因此，对 $0 <= a <= d (0, mu)$，

$\{ d (hat(mu), mu) >= a, hat(mu) <= mu \} = \{ hat(mu) <= mu - x, hat(mu) <= mu \} = \{ hat(mu) <= mu - x \},$

其中 $x$ 是 $[0, mu]$ 上满足 $d (mu - x, mu) = a$ 的唯一解。据引理 10.3 的式 (10.2)，$P (d (hat(mu), mu) >= a, hat(mu) <= mu) <= exp ( -n a )$。当 $a >= d (0, mu)$ 时，该不等式显然成立。式 (10.4) 的证明完全类似，故从略。对于推论的第二部分，固定 $a$，令 $U = U (a)$。

首先注意到 $U >= hat(mu)$，并且 $d(hat(mu),  dot )$ 在 $[hat(mu), 1]$ 上严格递增。因此，

#ceq($ \{mu >= U\} = \{mu >= U, mu >= hat(mu)\} = \{d(hat(mu), mu) >= d(hat(mu), U), mu >= hat(mu)\} = \{d(hat(mu), mu) >= a, mu >= hat(mu)\} $)

最后一个等号由 $d(hat(mu), U) = a$ 得到，而这是 $U$ 的定义保证的。取概率并使用推论的第一部分可得

#ceq($ PP(mu >= U) <= exp(-n a) $)

对于 $L = L(a)$ 的陈述可以用类似的推理得到。

请注意，对于 $delta in (0, 1)$，$U = U(log(1/delta)/n)$ 和 $L = L(log(1/delta)/n)$ 是关于 $mu$ 的上、下置信界。尽管相对熵没有闭式逆，但定义 $U$ 和 $L$ 的优化问题可以用牛顿法以高精度求解（相对熵 $d$ 关于其第二个自变量是凸的）。与由霍夫丁界得到的置信区间相比，这一置信区间的优势现在清晰可见。当 $hat(mu)$ 趋近于 1 时，区间 $U(a) - hat(mu)$ 的宽度趋近于 0，而由霍夫丁界给出的区间宽度保持在 $log(1/delta)/(2n)$。同样地，当 $hat(mu) -> 0$ 时，$hat(mu) - L(a)$ 也如此。

#exmp("10.5")[图 10.1 展示了 $d(3/4, x)$ 以及由 Pinsker 不等式给出的下界的图形。当 $abs(x - 3/4)$ 增大时，近似退化，尤其是对 $x > 3/4$。如推论 10.4 中所解释的，$d(hat(mu),  dot )$ 的图形可用来通过求解 $d(hat(mu), x) = a = log(1/delta)/n$ 来推导置信界。假设观测到 $hat(mu) = 3/4$，置信水平为 90% 且 $n = 10$，则 $a ≈ 0.23$。置信区间可以从图形中读出：找到使水平虚线黑线与实线蓝线相交的那些值。所得置信区间将高度不对称。请注意，在这种情形下，由霍夫丁不等式和切尔诺夫界产生的下置信界彼此相似，而由霍夫丁界给出的上界是空洞的。]

#fig("10.1", [相对熵与 Pinsker 不等式], [#figph("10.1")])

#heading(level: 2)[KL-UCB 算法]

KL-UCB 与 UCB 的区别在于使用切尔诺夫界（Chernoff’s bound）来定义置信上界，而不是引理 5.5。

#algo("8", [KL-UCB], [
#algoline("1:")[输入 $k$]
#algoline("2:")[各臂各选择一次]
#algoline("3:")[随后选择]
  #ceq($ A_t = op("argmax")_i max_(tilde(mu) in [0, 1]) : d(hat(mu)_i (t - 1), tilde(mu)) <= log(f(t)) / T_i (t - 1) $)
  其中 $f(t) = 1 + t log^2 (t)$。
])

#thm("10.6")[设回合 $t$ 的奖励为 $X_t tilde.op B(mu_(A_t))$，则算法 8 的遗憾满足]

#ceq($ R_n <= sum_(i: Delta_i > 0) inf_(epsilon_1, epsilon_2 > 0, epsilon_1 + epsilon_2 in (0, Delta_i)) Delta_i ( log(f(n)) / d(mu_i + epsilon_1, mu^* - epsilon_2) + 1 / (2 epsilon_1^2) + 2 / epsilon_2^2 ) $)

#ceq($ lim sup_(n -> infinity) R_n / log(n) <= sum_(i: Delta_i > 0) Delta_i / d(mu_i, mu^*) $)

进一步，参见第 8 章中的 UCB，其次高斯常数为 $sigma = 1/2$ 时满足

#ceq($ lim sup_(n -> infinity) R_n / log(n) <= sum_(i: Delta_i > 0) 1 / (2 Delta_i) $)

通过 Pinsker 不等式（引理 10.2 的 (b) 部分）可知 $d(mu_i, mu^*) >= 2 (mu^* - mu_i)^2 = 2 Delta_i^2$，这意味着 KL-UCB 的渐近遗憾不会比 UCB 更差。另一方面，Taylor 展开表明，当 $mu_i$ 与 $mu^*$ 接近时（渐近意义下的困难情形），

#ceq($ d(mu_i, mu^*) = Delta_i^2 / (2 mu_i (1 - mu_i)) + o(Delta_i^2) $)

这表明 KL-UCB 的遗憾约为

#eqn("(10.5)", $ lim sup_(n -> infinity) R_n / log(n) approx sum_(i: Delta_i > 0) 2 mu_i (1 - mu_i) / Delta_i $)

注意 $mu_i (1 - mu_i)$ 是均值为 $mu_i$ 的伯努利分布的方差。该近似表明，当 $mu_i$ 接近零或一时，KL-UCB 将优于 UCB。

定理 10.6 的证明依赖于两个引理。第一个用于证明最优臂的指标从未（太）低于其真实值，而

第二部分表明，任何其他臂的指标并不常常远大于同一值。这些结果与 UCB 给出的结果相镜像，但由于散度函数不对称且难以求逆，情况变得复杂。对后续结果，我们定义 $d(p, q) = d(p, q) 1_(p <= q)$。

#lem("10.7")[令 $X_1, X_2, dots, X_n$ 为独立的伯努利随机变量，均值为 $mu in [0, 1]$，$epsilon > 0$，并定义
#ceq($ tau = min t : max_(1 <= s <= n) d(hat(mu)_s, mu - epsilon) - (log f(t))/s <= 0 $)
则
#ceq($ E[tau] <= 2/epsilon^2 $)。]
#proof[我们先给出一个高概率界，然后对其积分以控制期望。
#ceq($ P(tau > t) <= P(exists 1 <= s <= n : d(hat(mu)_s, mu - epsilon) > (log f(t))/s) $)
#ceq($ <= sum_(s=1)^n P(d(hat(mu)_s, mu - epsilon) > (log f(t))/s) $)
#ceq($ = sum_(s=1)^n P(d(hat(mu)_s, mu - epsilon) > (log f(t))/s, hat(mu)_s < mu - epsilon) $)
#ceq($ <= sum_(s=1)^n P(d(hat(mu)_s, mu) > (log f(t))/s + 2 epsilon^2, hat(mu)_s < mu) quad （L e m m a 10.2 "的" (c)） $)
#ceq($ <= sum_(s=1)^n exp(-s (2 epsilon^2 + (log f(t))/s)) quad （C o r o l l a r y 10.4 "的" E q. (10.3)） $)
#ceq($ <= 1/f(t) sum_(s=1)^n exp(-2 s epsilon^2) $)
#ceq($ <= 1/(2 f(t) epsilon^2) $)。
最后，我们对尾部分积分，
#ceq($ E[tau] = integral_0^infinity P(tau >= t) d t <= integral_0^infinity 1/(2 f(t) epsilon^2) d t <= 2/epsilon^2 $)。]

#lem("10.8")[令 $X_1, X_2, dots, X_n$ 为独立的伯努利随机变量，均值为 $mu$。进一步，令 $Delta > 0$，$a > 0$，并定义
#ceq($ kappa = sum_(s=1)^n 1\{ d(hat(mu)_s, mu + Delta) <= a/s \} $)
则
#ceq($ E[kappa] <= inf_(epsilon in (0, Delta)) (a/d(mu + epsilon, mu + Delta) + 1/(2 epsilon^2)) $)。]

#proof[令 $ε ∈ (0, Δ)$ 且 $u = a/d(μ + ε, μ + Δ)$。于是，
#ceq($ E[κ] &= sum_(s=1)^n PP( d(hat(mu)_s, mu + Δ) ≤ s/a ) \
  &= sum_(s=1)^n PP( hat(mu)_s ≥ mu + ε "或" d(mu + ε, mu + Δ) ≤ s/a ) \
  &= u + sum_(s ≥ a dot d(mu + ε, mu + Δ))^n PP( hat(mu)_s ≥ mu + ε ) quad "（d(·, mu + Δ) 在 [0, mu + Δ] 上递减）" \
  &= u + sum_(s=1)^(∞) exp( −s d(mu + ε, mu) ) quad "（引理 10.3）" \
  &= a/d(mu + ε, mu + Δ) + 1/d(mu + ε, mu) \
  &= a/d(mu + ε, mu + Δ) + 1/(2ε) quad "（Pinsker 不等式/引理 10.2(b)）" $)
如所需。]

#proof[定理 10.6 的证明与其他证明类似，我们不失一般性地假设 $μ_1 = μ^*$，并对次优臂 $i$ 界定 $E[T_i(n)]$。为此，固定次优臂 $i$，并令 $ε_1 + ε_2 ∈ (0, Δ_i)$，且 $ε_1$ 与 $ε_2$ 均为正数。定义
#ceq($ τ = min\{ t : max_(1 ≤ s ≤ n) ( d(hat(μ)_(1 s), μ_1 − ε_2) − (log f(t))/s ) ≤ 0 \} $)
#ceq($ κ = sum_(s=1)^n I\{ d(hat(μ)_(i s), μ_i + Δ_i − ε_2) ≤ (log f(n))/s \} $)
与定理 8.1 的证明类似，
#ceq($ E[T_i(n)] &= E[ sum_(t=1)^n I\{ A_t = i \} ] \
  &≤ E[τ] + E[ sum_(t=τ + 1)^n I\{ A_t = i \} ] \
  &≤ E[τ] + E[ sum_(t=1)^n I\{ A_t = i "且" d(hat(μ)_(i, T_i(t − 1)), μ_1 − ε_2) ≤ (log f(t))/T_i(t − 1) \} ] \
  &≤ E[τ] + E[κ] \
  &≤ 2/ε_2^2 + f(n)/d(μ_i + ε_1, μ^* − ε_2) + 1/(2ε_1) $)
其中第二个不等式成立，因为由 $τ$ 的定义可知，若 $t > τ$，则最优臂的指标至少为 $μ_1 − ε_2$。第三个不等式由 $κ$ 的定义与定理 8.1 的证明得出。最终不等式]

由引理 10.7 和引理 10.8 可得。定理的第一个断言是通过将上式代入标准遗憾分解
#ceq($ R_n = sum_(i=1)^k Delta_i E[T_i(n)] $)
完成的。渐近断言留给你在习⁠题 10.2 中处理。

#heading(level: 2)[注记]

#noteitem("1", [新的集中不等式（引理 10.3）对任何独立同分布随机变量序列 $X_1, X_2, ..., X_n$ 成立，其中几乎必然有 $X_t in [0, 1]$。因此，本节中的所有结论也成立，只要伯努利噪声的假设被放宽为仅支撑在 $[0, 1]$（或其他有界集，通过平移/缩放）上。])

#noteitem("2", [在前一注记的基础上，所需做的只是给出随机变量 $X$ 的矩母函数的上界，其中几乎必然有 $X in [0, 1]$。Garivier 和 Cappé [2011, 引理 9] 注意到 $f(x) = exp(lambda x) - x(exp(lambda) - 1) - 1$ 在 $[0, 1]$ 上为负，因此
#ceq($ E [exp(lambda X)] <= E [X(exp(lambda) - 1) + 1] = mu exp(lambda) + 1 - mu $)
这正是均值为 $mu$ 的伯努利分布的矩母函数。于是引理 10.3 的证明其余部分保持不变。这表明，对于任意赌博机 $nu = (P_i)_i$，其中对所有 $i$ 有 $"Supp"(P_i) subset [0, 1]$，算法 8 中策略的遗憾满足
#ceq($ lim sup_(n -> infinity) R n/log(n) <= sum_(i:Delta_i > 0) Delta_i/d(mu_i, mu^*) $).])

#noteitem("3", [用前一注记中的论证得到的界并不是完全紧的。具体地说，可以证明存在一种算法，使得对所有赌博机 $nu = (P_i)_i$，当 $P_i$ 是第 $i$ 个臂的奖励分布且支撑在 $[0, 1]$ 上时，有
#ceq($ lim sup_(n -> infinity) R n/log(n) = sum_(i:Delta_i > 0) Delta_i/d_i $)
其中
#ceq($ d_i = inf\{D(P_i, P) : mu(P) > mu^* and "Supp"(P) subset [0, 1]\} $)
且 $D(P, Q)$ 是测度 $P_i$ 与 $P$ 之间的相对熵，我们在第 14 章中定义它。$d_i$ 永远不小于 $d(mu_i, mu^*)$。关于此事的细节，请参见 Honda 和 Takemura [2010] 的论文。])

#noteitem("4", [式 (10.5) 中使用的近似，是用来表明 KL-UCB 的遗憾与伯努利分布的方差密切相关。自然会问，这个结果能否至少在渐近意义上由])

求助于中心极限定理的办法。答案是否定的。首先，式 (10.5) 中逼近的质量不依赖于 $n$，因此渐近地说，伯努利赌博机并不像方差调节为匹配的高斯赌博机。原因在于，当 $n$ 趋于无穷时，置信水平应当被选取为使失败风险也趋于零。但中心极限定理对于概率质量小于 $O(n^(-1/2))$ 的尾部并不提供信息。见第 5 章的注记 1。

#noteitem("5", [本章的分析可以很容易地推广到广泛的替代噪声模型。你将在习⁠题 10.4、10.5 和 34.5 中完成对单参数指数族的这一推广。])
#noteitem("6", [切尔诺夫将引理 10.3 归功于他的朋友 Herman Rubin [Chernoff, 2014]，但这个名字似乎已经沿用下来。])

#heading(level: 2)[文献注记]

多位作者都曾研究过伯努利赌博机，而从 Lai 与 Robbins [1985] 的论文起，渐近行为已经被很好地理解。本章所介绍算法的最早版本出自 Lai [1987]，他给出了渐近分析。KL-UCB 的有限时域分析是由两个团队同时（且在同一次会议上发表）给出的：Garivier 与 Cappé [2011] 以及 Maillard et al. [2011]（另见合并期刊论文：Cappé et al. 2013）。两种替代算法是 DMED [Honda and Takemura, 2010] 与 IMED [Honda and Takemura, 2015]。这些工作针对的是更一般情形——奖励位于有界区间内——理解渐近遗憾的问题（见注记 3）。后者的工作还覆盖了半有界情形，即奖励几乎必然上有界。两个算法都渐近最优。Ménard 与 Garivier [2017] 将 MOSS 与 KL-UCB 结合，推导出一个对单参数指数族既极小极大最优又渐近最优的算法。虽然次高斯与伯努利例子十分基础，人们也对更一般的设定做过工作，其中每个臂的未知奖励分布被已知位于某个类 $cal(F)$ 中。Burnetas 与 Katehakis [1996] 的文章给出了最一般（但也是渐近的）结果。这些一般设定仍然留待进一步研究。

#heading(level: 2)[习⁠题]

#exer("10.1", [(Pinsker 不等式) 证明引理 10.2(b)。 提示：考虑在区间 $[-p, 1 - p]$ 上的函数 $g(x) = d(p, p + x) - 2x^2$。通过求导，证明 $g >= 0$。])

#exer("10.2", [(渐近最优性) 证明定理 10.6 中的渐近断言。])

提示：令 $ε_1, ε_2$ 随 $n$ 缓慢下降，并使用定理的第一部分。

#exer("10.3", [集中性……])[……]? 
#exer("10.3", [设 $F = (F_t)_t$ 为滤波，$(X_t)_t$ 为取值于 $[0, 1]$、$F$-适应的序列，使得对于某些 $μ_1, …, μ_n ∈ [0, 1]$ 的非随机数，$E[X_t | F_(t−1)] = μ_t$。定义 $μ = frac(1, n) ∑_(t=1)^n μ_t$，$hat(μ) = frac(1, n) ∑_(t=1)^n X_t$。证明引理 10.3 的结论仍然成立。]) 
#remark[提示：阅读本章末 注记 的 注记 2。令 $g( dot , μ)$ 为以 $μ$ 为参数的 伯努利 分布的累积量生成函数。对 $X ~ B(μ)$ 与 $λ ∈ ℝ$，有 $g(λ, μ) = log E[exp(λ X)]$。证明 $g(λ,  dot )$ 为凹函数。然后，利用此性质及塔性质证明 $E[exp(λ n(hat(μ) − μ))] ≤ g(λ, μ)^n$。]
#remark[前一习⁠题的界在所有 $μ_t$ 都接近 0 或都接近 1 时最有用。当一半的 $μ_t$ 接近 0、另一半接近 1 时，该界退化为霍夫丁界。]
#exer("10.4", [指数族的 KL-UCB])[设 $M = \{P_θ : θ ∈ Θ\}$ 为正则的非奇异指数族，其充分统计量为 $S(x) = x$，且 $E = \{(P_(θ_i))_(i=1)^k : θ ∈ Θ^k\}$ 为奖励分布属于 $M$ 的 赌博机s 的集合。设计策略 $π$，使得对所有 $ν ∈ E$ 有]
#ceq($ lim_(n → infinity) R_n(π, ν)/log(n) ≤ sum_(i: Delta_i > 0) Delta_i / d_(i,inf) $)
#remark[其中 $μ(θ) = ∫ x d P_θ(x)$ 是 $P_θ$ 的均值，且 $d_(i,inf) = inf \{ d(θ, φ) : μ(φ) > μ^*, φ ∈ Θ \}$，其中 $d(θ, φ)$ 是 $P_θ$ 与 $P_φ$ 之间的相对熵。]
#remark[提示：不熟悉指数族的读者应先跳至第 34.3.1 节再做习⁠题 34.5。就该习⁠题而言，重复定理 10.6 的证明，必要时作相应调整。也可参见 Cappe et al. [2013] 的论文。]

#exer("10.5", [非典范指数族的 KL-UCB])[重复前一习⁠题，但放宽 $S(x) = x$ 的假设。]
#remark[提示：这是一个微妙的问题。你应当调整算法，使得在置信上界相等时，选择已播放次数最多的臂。可用的解已有。Korda 等人 [2013] 分析了该情形下的 汤普森采样。他们的结果仅在 $θ ↦ ∫ x p_θ(x) d h(x)$ 可逆时成立，这并不总是成立。]
#remark[在典范指数族的 KL-UCB 分析中，渐近速率是有限时间遗憾的良好指标，因为渐近线隐藏的 $o(log(n))$ 项，其前导常数大约与主项相同。与此不同，这里的分析表明
$E[T_i(n)] ≈ log(n)/d_(i,inf) + 1/d_(i,min)$，
其中 $d_(i,min) = d_(i,min)(0)$。虽然后一项渐近可忽略，但对所有合理的 $n$ 而言，它可能是主项。]

#exer("10.6", [与 UCB 的比较])[在本习⁠题中，你比较 KL-UCB 与 UCB 的经验表现。]
#remark[(a) 实现算法 8 和算法 6；其中后者应调谐为 $1/2$-subgaussian 赌博机s，使得]
#ceq($ A_t = op("argmax")_(i in [k]) hat(mu)_i(t - 1) + sqrt(log(f(t))/(2 T_i(t - 1))) $)
#remark[(b) 令 $n = 10000$，$k = 2$。把每个算法的期望遗憾作为 $Delta$ 的函数绘图，其中 $μ_1 = 1/2$ 且 $μ_2 = 1/2 + Delta$。]
#remark[(c) 重复上述实验，取 $μ_1 = 1/10$ 且 $μ_2 = 9/10$。]
#remark[(d) 讨论你的结果。]
