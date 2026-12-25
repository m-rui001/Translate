#import "../style.typ": *
#chapter(5)[测度集中]

#heading(level: 2)[测度集中]

在开始设计和分析算法之前，我们还需要概率论中另一项工具，称为测度集中。回忆一下，最优动作是平均回报最大的那个。由于平均回报最初未知，它们必须从数据中学习。学习某一动作的平均奖励需要多长时间？在本节中，在引入尾概率的概念之后，我们考察获得上界的方法。要点是引入次高斯随机变量和 Cramér–Chernoff 指数尾不等式，它们将在各种 Bandit 算法的设计和分析中起核心作用。

#heading(level: 2)[尾概率]

设 $X$, $X_1$, $X_2$, . . ., $X_n$ 是相互独立且同分布的随机变量序列，并假设均值 $mu = E[X]$ 和方差 $sigma^2 = V[X]$ 存在。在观测到 $X_1$, $X_2$, . . ., $X_n$ 之后，我们希望估计公共均值 $mu$。最自然的估计量是
#ceq($hat(mu) = 1/n sum_(i=1)^n X_i$)
称为样本均值或经验均值。期望的线性性（命题 2.6）表明 $E[hat(mu)] = mu$，这意味着 $hat(mu)$ 是 $mu$ 的无偏估计量。我们期望 $hat(mu)$ 偏离 $mu$ 多远？随机变量 $Z$ 分布的散布的一个简单度量是它的方差，
$V[Z] = E(Z - E[Z]^2$。利用独立性的一个快速计算表明

#eqn("(5.1)", $V[hat(mu)] = E(hat(mu) - mu)^2 = sigma^2/n$)

这意味着我们期望 $mu$ 与 $hat(mu)$ 之间的平方距离随 $n$ 增大以速率 $1/n$ 收缩，并随 $X$ 的方差线性缩放。虽然期望平方误差很重要，但它并未告诉我们关于误差分布太多信息。为了做到这一点，我们通常分析 $hat(mu)$ 超过或低于 $mu$ 超过某个值 $epsilon > 0$ 的概率。准确地说，

#fig("5.1", [图中显示一个概率密度，阴影尾部表示 $X$ 偏离均值 $mu$ 至少 $epsilon$ 的区域。], [#figph("5.1")])

以下各量如何依赖于 $epsilon$？

$P(hat(mu) >= mu + epsilon)quad $ 和 $quad P(hat(mu) <= mu - epsilon)$。

上述表达式（作为 $epsilon$ 的函数）称为 $hat(mu) - mu$ 的尾概率（图 5.1）。具体地，前者称为上尾概率，后者称为下尾概率。类似地，$P(|hat(mu) - mu| >= epsilon)$ 称为双边尾概率。

#heading(level: 2)[Markov 与 Chebyshev 不等式]

界定尾概率最直接的方法是使用 Chebyshev 不等式，它本身就是 Markov 不等式的推论。后者是概率论的黄金锤之一，因此为了完整性，我们将它包含进来。

#lem("5.1")[对任意随机变量 $X$ 和 $epsilon > 0$，以下成立：
(a) （Markov）：$P(|X| >= epsilon) <= E[|X|]/epsilon$。
(b) （Chebyshev）：$P(|X - E[X]| >= epsilon) <= V[X]/epsilon^2$。]

我们将 引理 5.1 的证明留给读者作为练习。将 (5.1) 与 Chebyshev 不等式相结合，我们可以直接用方差界定双边尾概率为

#eqn("(5.2)", $P(|hat(mu) - mu| >= epsilon) <= sigma^2/(n epsilon^2)$)

这个结果很好，因为它轻易而来，且仅依赖于均值和方差存在的假设。缺点是当 $X$ 行为良好时，该不等式相当松。通过假设 $X$ 的更高阶矩存在，Chebyshev 不等式可以通过将 Markov 不等式应用于 $|hat(mu) - mu|^k$ 来改进，其中正整数 $k$ 被选取为使得所得上界

优化。这有些繁琐，因此我们改为给出该方法的连续类比，即所谓的克拉默–切尔诺夫方法。

为估算与切比雪夫不等式相比我们应当期待多大的改进，让我们先回顾一下中心极限定理（CLT）。令 $S_n = sum_(t=1)^n (X_t - mu)$。CLT 指出：在除方差存在性之外不做任何额外假设时，当 $n -> infinity$ 时，$S_n / (sqrt(n) sigma)$ 的极限分布是均值为零、方差为 1 的高斯分布。若 $Z ~ N(0, 1)$，则

$ P(Z >= u) = integral_u^infinity frac(1, sqrt(2 pi)) exp(-x^2/2) d x $

这个积分没有闭式解，但易于上界：

#eqn("(5.3)", $ integral_u^infinity frac(1, sqrt(2 pi)) exp(-x^2/2) d x <= integral_u^infinity frac(x, sqrt(2 pi) u^2) exp(-x^2/2) d x = frac(1, sqrt(2 pi) u^2) exp(-u^2/2) $)

这给出

#eqn("(5.4)", $ P(hat(mu) >= mu + epsilon) &= P(S_n/(sigma sqrt(n)) >= epsilon sqrt(n)/sigma)  &≈ P(Z >= epsilon sqrt(n)/sigma) <= frac(sigma^2, sqrt(2 pi) n epsilon^2) exp(-n epsilon^2/(2 sigma^2)) $)

这始终优于我们由切比雪夫不等式得到的结果，通常是以巨大的幅度改进（习⁠题 5.3）。特别地，式 (5.4) 右侧的界衰减得略快于 $n epsilon^2/(2 sigma^2)$ 的负指数，这意味着 $hat(mu)$ 迅速集中在其均值附近。

一个常被教授的经验法则是：CLT 在 $n >= 30$ 时给出合理的近似。我们建议谨慎。假设 $X_1, ..., X_n$ 是相互独立的伯努利变量，偏差为 $p = 1/n$。当 $n$ 趋于无穷时，$sum_(t=1)^n X_t$ 的分布收敛到参数为 1 的泊松分布，它根本不像高斯分布。

CLT 的渐近性质使其不适合用于设计赌博机算法。在下一节中，我们将推导有限时间类比，这只能通过作额外假设来实现。

#heading(level: 2)[克拉默-切尔诺夫方法与次高斯随机变量]

为了快速推进到赌博机，我们从对 X 分布的一个直接且相对基本的假设出发，即所谓的次高斯假设。

#defn("5.2", title: [次高斯性])[若对所有 $lambda in RR$，都有 $E [exp (lambda X)] <= exp (lambda^2 sigma^2 / 2)$，则称随机变量 X 是 $sigma$-次高斯的。]

以另一种方式表达次高斯性条件，需要用到 X 的矩母函数，它是函数 $M_X : RR -> RR$，由 $M_X (lambda) = E [exp (lambda X)]$ 定义。定义中的条件可写成

#ceq($psi_X (lambda) = log M_X (lambda) <= 1/2 lambda^2 sigma^2$)

对所有 $lambda in RR$ 成立。函数 $psi_X$ 称为累积量生成函数。不难看出，$M_X$（或 $psi_X$）不必对所有作用于整个实数范围的随机变量都存在。例如，若 X 服从指数分布且 $lambda >= 1$，则

#ceq($E [exp (lambda X)]) = integral_0^infinity underbrace(exp(-x), "指数分布的密度") times exp(lambda x) d x = infinity$)

X 服从 $N (0, sigma^2)$ 时，其矩母函数满足 $M_X (lambda) = exp (lambda^2 sigma^2 / 2)$，因此 X 是 $sigma$-次高斯的。

若 $M_X (lambda) = infinity$ 对所有 $lambda > 0$ 成立，则称随机变量 X 是重尾的；否则，它是轻尾的。

下面的定理说明了术语“次高斯”的来源：$sigma$-次高斯随机变量的尾部衰减速度大致与具有相同方差且均值为零的高斯分布一样快。

#thm("5.3")[若 X 是 $sigma$-次高斯的，则对任意 $epsilon >= 0$，

#eqn("(5.5)", $P (X >= epsilon) <= exp(- frac(epsilon^2, 2 sigma^2))$)]

#proof[
我们采用一种通用方法，称为克拉默-切尔诺夫方法。令 $lambda > 0$ 是待稍后调整的某个常数。则
#ceq($P (X >= epsilon) &= P (exp (lambda X) >= exp (lambda epsilon))  & <= E [exp (lambda X)]) exp (- lambda epsilon) & text("（马尔可夫不等式）")  & <= exp (lambda^2 sigma^2 / 2 - lambda epsilon) & text("（次高斯性定义）")$)
取 $lambda = epsilon / sigma^2$ 即完成证明。
]

对于左尾也有类似的不等式。利用并界
$P(A union B) <= P(A) + P(B)$，我们还可得到 $P(|X| >= epsilon) <= 2 exp(-epsilon^2/(2sigma^2))$。
这些界的等价形式为
#ceq($ P(X >= sigma sqrt(2 log(1/delta))) <= delta wide quad P(|X| >= sigma sqrt(2 log(2/delta))) <= delta $)
这种形式通常更方便，特别是后者，它对小的 $delta$ 表明，以压倒性概率 $X$ 取值于区间
#ceq($ (-sigma sqrt(2 log(2/delta)), sigma sqrt(2 log(2/delta))) $)
为了研究 $hat(mu) - mu$ 的尾部行为，我们需要再多一个引理。

#lem("5.4")[假设 $X$ 是 $sigma$-次高斯的，且 $X_1$ 与 $X_2$ 相互独立，分别是 $sigma_1$-与 $sigma_2$-次高斯的，则：
(a) $EE[X] = 0$ 且 $upright(V)[X] <= sigma^2$。
(b) 对任意 $c in RR$，$c X$ 是 $|c|sigma$-次高斯的。
(c) $X_1 + X_2$ 是 $sqrt(sigma_1^2 + sigma_2^2)$-次高斯的。]

引理的证明留给读者（习⁠题 5.7）。将引理 5.4 与定理 5.3 结合，可得到 $hat(mu) - mu$ 尾部的一个直接界。

#cor("5.5")[假设 $X_i - mu$ 独立且为 $sigma$-次高斯随机变量。则对任意 $epsilon >= 0$，
#ceq($ P(hat(mu) >= mu + epsilon) <= exp(-frac(epsilon^2, 2sigma^2)) quad "且" quad P(hat(mu) <= mu - epsilon) <= exp(-frac(epsilon^2, 2sigma^2)) $)
其中 $hat(mu) = frac(1, n) sum_(t=1)^n X_t$。
#proof[由引理 5.4，$hat(mu) - mu = frac(1, n) sum_(i=1)^n (X_i - mu)$ 是 $sigma/sqrt(n)$-次高斯的。然后应用定理 5.3。]]

对 $x > 0$，有 $exp(-x) <= 1/(e x)$，这表明上述不等式比我们通过切比雪夫不等式得到的结果更强，除了当 $epsilon$ 非常小时。当 $epsilon^2$ 相对于 $sigma^2$ 很大时，它指数级地更小。上述结果的偏差形式为：在该结果的条件下，对任意 $delta in [0,1]$，以至少 $1-delta$ 的概率，
#eqn("(5.6)", $ mu <= hat(mu) + sqrt(frac(2sigma^2 log(1/delta), n)) $)
对称地，也有以至少 $1-delta$ 的概率，
#eqn("(5.7)", $ mu >= hat(mu) - sqrt(frac(2sigma^2 log(1/delta), n)) $)
再次，可以用并界推导出双侧不等式。

#exmp("5.6")[以下随机变量是次高斯的：

(a) 若 $X$ 为均值为零、方差为 $sigma^2$ 的高斯随机变量，则 $X$ 是 $sigma$-次高斯的。

(b) 若 $X$ 均值为零且几乎必然有 $|X| <= B$（对某个 $B >= 0$），则 $X$ 是 $B$-次高斯的。

(c) 若 $X$ 均值为零且几乎必然有 $X in [a,b]$，则 $X$ 是 $(b-a)/2$-次高斯的。

若 $X$ 是以 $lambda > 0$ 为速率的指数分布，则对任意 $sigma in RR$，$X$ 都不是 $sigma$-次高斯的。]

对于非中心化随机变量（$EE[X] != 0$），我们沿用记号，将 $X$ 称为 $sigma$-次高斯的，若扰动项 $X - EE[X]$ 是 $sigma$-次高斯的。如果从某一分布中抽取的随机变量是 $sigma$-次高斯的，则称该分布为 $sigma$-次高斯的。次高斯性实际上是随机变量和其定义域上测度的共同性质，因此这一术语被双重滥用。

#heading(level: 2)[注记]

#noteitem("1", [Berry–Esseen 定理（由 Berry [1941] 与 Esseen [1942] 独立发现）量化了 CLT 中收敛的速度。它本质上说明：在一些温和的假设下，高斯分布与实际分布之间的距离以 $1/sqrt(n)$ 的速率衰减（见习⁠题 5.5）。这已被证明对 Berry–Esseen 结果中出现的概率分布类是紧的。然而，当尾概率本身远小于 $1/sqrt(n)$ 时，这是一个空洞的结果。因此需要具体的有限时间结果。])

#noteitem("2", [定理 5.3 表明次高斯随机变量的尾部衰减得几乎和高斯一样快。逆命题的版本也是可能的。也就是说，如果一个中心化随机变量的尾部按类似高斯的方式行为，则它是次高斯的。特别地，以下成立：令 $X$ 为一个中心化随机变量（$EE[X] = 0$），满足 $P(|X| >= epsilon) <= 2exp(-epsilon^2/2)$，则 $X$ 是])

#remark[5-次高斯：$E[exp(lambda X)] = E sum_(i=0)^(infinity) (lambda^i X^i)/(i!) <= 1 + sum_(i=2)^(infinity) (lambda^i)/(i!) E[|X|^i]$]

#ceq($ <= 1 + integral_0^(infinity) sum_(i=2)^(infinity) P(|X| >= (i!)^(1/i) x^(1/i)/lambda) quad d x $)

#ceq($ <= 1 + 2 integral_0^(infinity) sum_(i=2)^(infinity) exp(- (i!)^(2/i) x^(2/i)/(2 lambda^2)) quad d x $)

#ceq($ = 1 + 2 pi lambda exp(lambda^2/2) (1 + erf(sqrt(lambda/2)) - 1) $)

#ceq($ <= exp(5 lambda/2) $)

这个界显然太松。与此同时，改进的空间其实很小：若 $X$ 的密度为 $p(x) = |x| exp(-x^2/2)/2$，则 $PP(|X| >= epsilon) = exp(-epsilon^2/2)$。然而 $X$ 至多是 2-次高斯的，因此必然需要一定松弛（见习⁠题 5.4）。

#noteitem("3", [我们在式 (5.4) 中看到，若 $X_1, X_2, ..., X_n$ 是相互独立的标准高斯随机变量，且 $hat(mu) = 1/n sum_(t=1)^n X_t$，则

$ PP(hat(mu) >= epsilon) <= sqrt(sigma^2/(2 pi n epsilon^2)) exp(- n epsilon^2/(2 sigma^2)) $

若 $n epsilon^2/sigma^2$ 相对较大，则该界略强于次高斯分析给出的 $exp(-n epsilon^2/(2 sigma^2))$。人们或许会问：类似的改进是否可以更一般地成立？Talagrand [1995] 会告诉你：可以！至少对有界随机变量如此（细节见该论文）。])

#noteitem("4", [Hoeffding 引理表明，对一个零均值随机变量 $X$，若对某些实数 $a < b$，$X in [a, b]$ 几乎必然成立，则 $M_X(lambda) <= exp(lambda^2 (b-a)^2/8)$。应用 Cramér–Chernoff 方法可知，若 $X_1, X_2, ..., X_n$ 相互独立，且对所有 $t$ 有 $X_t in [a_t, b_t]$ 几乎必然成立，其中 $a_t < b_t$，则

#eqn("(5.8)", $ PP( 1/n sum_(t=1)^n (X_t - EE[X_t]) >= epsilon ) <= exp( - 2 n^2 epsilon^2/(sum_(t=1)^n (b_t - a_t)^2) ) $)

上述为 Hoeffding 不等式。细节见习⁠题 5.11。此结果有许多变体，当 $X$ 满足某些额外的分布性质（如小方差）时可给出更紧的界（见习⁠题 5.14）。])

#noteitem("5", [Cramér–Chernoff 方法不仅适用于次高斯情形，甚至在矩母函数未定义的全局区域上也适用。一个出现这种情况的例子是：$X_1, X_2, ..., X_n$ 是相互独立的标准高斯随机变量，且 $Y = sum_(i=1)^n X_i^2$。则 $Y$ 服从自由度为 $n$ 的 $chi^2$ 分布。])

#ceq($ M_Y(lambda) = (1 - 2 lambda)^(-n/2) quad "for" lambda in [0, 1/2) $)
#ceq($P(Y >= n + epsilon) <= inf_(lambda in [0, 1/2)) M_Y(lambda) exp(-lambda (n + epsilon)) <= inf_(lambda in [0, 1/2)) (1/(1 - 2 lambda))^(n/2) exp(-lambda (n + epsilon))$)
选择 $lambda = epsilon/(2(n + epsilon))$（使右端达到最小），可得
#ceq($P(Y >= n + epsilon) <= exp((n/2) log(1 + epsilon/n) - epsilon/2)$)
由此得到的上界实际上大约是最好的 [引理 1 of Laurent and Massart, 2000]。

6 次高斯概念提供了一大类能够被轻松分析集中性的分布。不过，如前所述，许多分布并不是次高斯的，例如指数分布和 $chi^2$ 分布。还有其他基于矩生成函数上界的一般性概念，可推广这类分布。有关这些思想的更多信息，你应当查找关键词 subexponential 和 subgamma。

#heading(level: 2)[文献注记]
我们再次讨论测度集中，但也注意到它是一项有趣（且仍在活跃的）研究主题。我们所见只是冰山一角。希望了解这个激动人心领域更多内容的读者可能会喜欢 Boucheron 等人 [2013] 的书。对于许多标准结果的矩阵版本，有 Tropp [2015] 的一本新书。McDiarmid [1998] 的综述包含许多经典结果。还有一种有用的集中度界，其形式为“自归一化”，即由方差自我归一化。de la Peña 等人 [2008] 的一本书讨论了这类界。另一个偶尔用于推导更多异常设定中集中度界的工具称为经验过程理论。相关文献有多篇，包括 van de Geer [2000] 和 Dudley [2014]。

#heading(level: 2)[习⁠题]
候选习⁠题太多，不宜一一列出。我们热烈推荐 Boucheron 等人 [2013] 书的第 2 章中所有习⁠题。

5.1（平均值的方差）设 $X_1, X_2, ..., X_n$ 为一列独立且同分布的随机变量，均值为 $mu$，方差为 $sigma^2 < infinity$。令 $hat(mu) = 1/n sum_(t=1)^n X_t$，并证明
#ceq($V[hat(mu)] = E[(hat(mu) - mu)^2] = sigma^2/n$)。

5.2（马尔可夫不等式）证明马尔可夫不等式（引理 5.1）。

5.3 证明 式 (5.4) 右端的高斯尾概率界小于用切比雪夫不等式得到的界

式 (5.2)。哪个区域改进最显著，哪个区域两者上界都无意义？

#exer("5.4", [设 $X$ 为实数线上的随机变量，其关于 Lebesgue 测度的密度为 $p(x) = |x| exp(-x^2/2)/2$。证明以下结论：(a) $P(|X| ≥ ε) = exp(-ε^2/2)$；(b) 对任意 $ε > 0$，$X$ 都不是 $(2 − ε)$-次高斯的。])

#exer("5.5", [（Berry–Esseen 不等式）设 $X_1, X_2, ..., X_n$ 为独立同分布随机变量，均值 $μ$，方差 $σ^2$，且具有有界三阶绝对矩：$ρ = EE[|X_1 − μ|^3] < ∞$。令 $S_n = sum_(t=1)^n (X_t − μ)/σ$。Berry–Esseen 定理表明
$sup_x |P(S_n/sqrt(n) ≤ x) − Φ(x)| ≤ C ρ/sqrt(n)$，
其中 $Φ(x) = 1/sqrt(2π) ∫_(−∞)^x exp(−y^2/2) d y$，且 $C < 1/2$ 为普适常数。
(a) 令 $hat(μ)_n = 1/n sum_(t=1)^n X_t$，并由 Berry–Esseen 定理推导一个尾界。也就是对正的 $ε$，给出形如 $P(hat(μ)_n ≥ μ + ε)$ 的界。
(b) 将你的界与可由 Cramér–Chernoff 方法得到的界进行比较。针对两者各有胜过对方的论据，正反两方面论述。])

#exer("5.6", [（中心极限定理）我们提到，用高斯分布去逼近独立 伯努利 随机变量之和的分布可能是坏主意。设 $X_1, ..., X_n ∼ B(p)$ 为独立 伯努利 随机变量，公均值 $p = p_n = λ/n$，其中 $λ ∈ (0, 1)$。对自然数 $x ∈ NN$，令 $P_n(x) = PP(X_1 + ... + X_n = x)$。
(a) 证明 $lim_(n→∞) P_n(x) = e^(−λ) λ^x/(x!)$，这是一个参数为 $λ$ 的 Poisson 分布。
(b) 解释这为何不与中心极限定理矛盾，并讨论 Berry–Esseen 的含义。
(c) 从哪个方面来看，这表明中心极限定理在某些情况下确实是一个糟糕的近似？
(d) 基于 Monte Carlo 模拟，画出 $X_1 + ... + X_n$ 的分布，取 $n = 30$ 和一些合适的 $λ$ 值。将该分布与由中心极限定理所得结果进行比较。你能得出什么结论？])

#exer("5.7", [（次高斯随机变量的性质（i））证明引理 5.4。*提示* 使用 Taylor 级数。])

#exer("5.8", [设 $X_i$ 为 $i in \{1, 2\}$ 上的 $σ_i$-次高斯随机变量，其中 $σ_i >= 0$。证明 $X_1 + X_2$ 是 $(σ_1 + σ_2)$-次高斯随机变量。不要假设 $X_1$ 与 $X_2$ 相互独立。])

#exer("5.9", [设 $X$ 为实值随机变量，并设其矩母函数 $M_X(λ) = E[exp(λ X)]$ 定义在 $dom(M_X) ⊆ RR$ 上，其中期望取有限值。证明下列性质成立：

(a) $M_X$ 是凸的，且特别地 $dom(M_X)$ 是一个包含零的区间。

(b) 对所有 $λ in dom(M_X)$，$M_X(λ) >= e^(λ E[X]$。

(c) 对 $dom(M_X)$ 内部任意 $λ$，$M_X$ 是无穷多次可微的。

(d) 令 $M_X^((k))(λ) = d^k/d λ^k M_X(λ)$。则对 $dom(M_X)$ 内部的 $λ$，$M_X^((k))(λ) = E[X^k exp(λ X)]$。

(e) 假设 $0$ 位于 $dom(M_X)$ 的内部，则 $M_X^((k))(0) = E[X^k]$（故得名 $M_X$）。

(f) $ψ_X$ 是凸的（即 $M_X$ 是对数凸的）。

*提示*　对于第 (a) 部分，使用 $x ↦ e^x$ 的凸性。])

#exer("5.10", [设 $X, X_1, X_2, ..., X_n$ 是一列零均值、独立且同分布的随机变量，其矩母函数为 $M_X$，且 $dom(M_X) = RR$。令 $hat(μ)_n = 1/n sum_(t=1)^n X_t$。

(a) 证明对任意 $ε > 0$，

#eqn("(5.9)", $ 1/n log P(hat(μ)_n >= ε) <= - ψ_X^(*) (ε) = - sup_(λ) (λ ε - log M_X(λ)) $)

(b) 证明当 $X$ 为拉德马赫变量（即 $P(X = -1) = P(X = 1) = 1/2$）时，
$ψ_X^(*)(ε) = (1+ε)/2 log(1+ε) + (1-ε)/2 log(1-ε)$ 当 $|ε| < 1$，否则 $ψ_X^(*)(ε) = +infinity$。

(c) 证明当 $X$ 为参数为 $p$ 的中心化伯努利随机变量（即 $P(X = -p) = 1 - p$ 且 $P(X = 1 - p) = p$）时，则当 $ε$ 满足 $p + ε > 1$ 时 $ψ_X^(*)(ε) = ∞$，否则 $ψ_X^(*)(ε) = d(p + ε, p)$，其中 $d(p, q) = p log(p/q) + (1 - p) log((1 - p)/(1 - q))$ 是分布 $B(p)$ 与 $B(q)$ 之间的相对熵。

(d) 证明当 $X ~ N(0, σ^2)$ 时，$ψ_X^(*)(ε) = ε^2/(2σ^2)$。

(e) 令 $σ^2 = V[X]$。强形式的中心极限定理表明

#ceq($ lim sup_(n→∞) sup_(x∈RR) |P( sqrt(n)/σ hat(μ)_n >= x ) - (1 - Φ(x))| = 0 $)

其中 $Φ(x) = ∫_(-∞)^(x) 1/sqrt(2π) exp(-y^2/2) d y$ 是标准正态分布的累积分布函数。])

标准高斯。令 $Z$ 为服从标准高斯分布的随机变量。若不慎应用该结果，或许会得出以下推断：

#ceq($ lim_(n -> infinity) 1/n log P(hat(mu)_n >= epsilon) = lim_(n -> infinity) 1/n log P(Z >= (epsilon sqrt(n))/sigma) $)

请计算右端。结合前面的各部分，你能得出关于问号等号的有效性什么结论？中心极限定理的不慎应用在哪里出了问题？你对该定理的准确性得出什么结论？

#remark[提示（第 (e) 部分）：考虑使用式 (13.4)。]

事实上，式 (5.9) 中的不等式可以在 $n -> infinity$ 时替换为等式。矩母函数处处存在的假设可以大大放宽。有兴趣的读者可参见 Dembo 与 Zeitouni 的经典著作 [2009]。函数 $psi_X^*$ 被称为凸函数 $psi_X$ 的勒让德变换（Legendre transform）、凸共轭（convex conjugate）或 Fenchel 对偶（Fenchel dual）。在概率论中，$psi_X^*$ 也被称为克拉默变换（Cramér transform），也被称为速率函数（rate function）。凸性和 Fenchel 对偶将在后续章节中起到作用，并将在第 26 章及之后更详细地讨论。

“大偏差”（large deviation）这一名称源于将尾概率改写为部分和 $S_n = X_1 + ... + X_n$ 的形式；可以看到，式 (5.9) 中的不等式在 $Theta(n)$ 的尺度上界定了 $S_n$ 偏离其均值（由假设为零）的概率：$P(hat(mu)_n >= epsilon) = P(S_n >= n epsilon)$。相比之下，中心极限定理（CLT）给出了 $S_n$ 偏离其均值在 $Theta(sqrt(n))$ 尺度上的（极限）概率：$P(sqrt(n) hat(mu)_n >= epsilon) = P(S_n >= sqrt(n) epsilon)$。与 $n epsilon$ 相比，$sqrt(n) epsilon$ 被视为一次“大”偏差。此尺度上的偏差概率可以衰减得比中心极限定理所预测的更快，正如上一习⁠题最后一部分所展示的那样。但在中间尺度上会发生什么呢？也就是说，当偏差是 $n^(alpha) epsilon$ 型、$1/2 < alpha < 1$ 时？这依公式化的名字被称为中等偏差（moderate deviations）。实际上，在这种情况下，对大偏差公式不加克制的应用给出了正确的答案。想要进一步了解大偏差理论的读者可以参阅 Swart [2017] 的讲义。

#exer("5.11", [（Hoeffding 引理）设 $X$ 为零均值随机变量，且对某些常数 $a < b$，以概率一 $X in [a, b]$。（a）证明 $X$ 是 $(b - a)/2$-次高斯的。（b）证明霍夫丁不等式 (5.8)。])

#remark[提示：第 (a) 部分只需证明 $psi_X(lambda) <= lambda^2 (b-a)^2/4$。由 Taylor 定理，对某个位于 $0$ 与 $lambda$ 之间的 $lambda_0$，$psi_X(lambda) = psi_X(0) + psi_X'(0) lambda + psi_X''(lambda_0) lambda^2/2$。为了控制最后一项，引入对任意 $lambda in RR$ 的分布 $P_lambda$：$P_lambda(d z) = e^(-psi_X(lambda)) e^(lambda z) P(d z)$。证明 $psi_X''(lambda) = V[Z]$，其中 $Z ~ P_lambda$。现在，由于 $Z in [a,b]$ 的概率为一，（而不依赖 $E[Z]$）论证 $V[Z] <= (b-a)^2/4$。]

#exer("5.12", [伯努利 分布的次高斯性])[(a) 证明对所有 $p$，$X$ 是 $1/2$-次高斯的。

(b) 设 $Q : [0,1] -> [0,1/2]$ 为由 $Q(p) = sqrt((1-2p)/(2 ln((1-p)/p)))$ 给出的函数，其中无定义点按其极限定义。证明 $X$ 是 $Q(p)$-次高斯的。

(c) 随机变量 $X$ 的次高斯常数是满足 $X$ 为 $sigma$-次高斯的最小值 $sigma$。证明 $X ~ B(p)$ 的次高斯常数为 $Q(p)$。

(d) 作出 $Q(p)$ 作为 $p$ 的函数的图形。它与 $V[X] = p(1-p)$ 相比如何？

(e) 证明对 $lambda >= 0$ 且 $p >= 1/2$，$E[exp(lambda X)] <= exp(p(1-p) lambda^2/2)$。想想这些不等式如何用于界定尾部。你得出什么结论？]

#remark[正在寻找上一练习第 (b)、(c) 和 (e) 部分提示的读者，也许会喜欢 Berend 和 Kontorovich [2013] 以及 Ostrovsky 和 Sirota [2014] 的论文。“$X ~ B(p)$ 的次高斯常数以 $Q(p)$ 为上界”的结果称为 Kearn-Saul 不等式，归于 Kearns 和 Saul [1998]。]

#exer("5.13", [伯努利 随机变量之和的中心极限定理])[在本题中，我们试图理解 伯努利 随机变量的经验均值的集中现象。设 $X_1, X_2, ..., X_n$ 为独立的 伯努利 随机变量，均值 $p in [0,1]$，且 $hat(p)_n = sum_(t=1)^n X_t/n$。设 $Z_n$ 为服从正态分布的随机变量，均值为 $p$，方差为 $p(1-p)/n$。

(a) 写出 $E[hat(p)_n]$ 和 $V[hat(p)_n]$ 的表达式。

(b) 当 $n$ 变大时，中心极限定理对 $hat(p)_n$ 和 $Z_n$ 之间的关系说了什么？

(c) 对每个 $p in \{1/10, 1/2\}$，以及 $delta = 1/100$ 和 $Delta = 1/10$，求满足 $P(hat(p)_n >= p + Delta) <= delta$ 的最小 $n$。

(d) 设 $p = 1/10$ 且 $Delta = 1/10$，并令

$n_B e r(delta,p,Delta) = op("min") \{ n : P(hat(p)_n >= p + Delta) <= delta \}$,

$n_G a u s s(delta,p,Delta) = op("min") \{ n : P(Z_n >= p + Delta) <= delta \}$.]

(i) 解析地求出

$lim_(delta -> 0) frac(n B e r(delta, 1/10, 1/10), n G a u s s(delta, 1/10, 1/10))$

的值。

(ii) 结合中心极限定理，解释为什么 (i) 中得到的答案不是 1。

提示：第 (d.i) 部分使用大偏差理论（习⁠题 5.10）。

#exer("5.14", [伯恩斯坦不等式], [
设 $X_1, ..., X_n$ 为独立随机变量，且 $X_t - E[X_t] <= b$ 几乎必然成立，其中
$S = sum_(t=1)^n (X_t - E[X_t]$ 且 $v = sum_(t=1)^n V[X_t]$。

(a) 证明 $g(x) = 1/2 + x/3! + x^2/4! + ... = (exp(x) - 1 - x)/x^2$ 是递增的。

(b) 设 $X$ 为随机变量，$E[X] = 0$ 且 $X <= b$ 几乎必然成立。证明 $E[exp(X)] <= 1 + g(b) V[X]$。

(c) 证明对所有 $alpha >= 0$，
$(1 + alpha) log(1 + alpha) - alpha >= frac(3 alpha^2, 6 + 2 alpha)$。
证明这是一个最优逼近，即分母中的 2 不能被增大。

(d) 设 $epsilon > 0$，$alpha = b epsilon / v$，证明

#eqn("(5.10)", $P(S >= epsilon) <= exp( - (v/(2b)) ( (1 + alpha) log(1 + alpha) - alpha ) )$)
#eqn("(5.11)", $<= exp( - frac(epsilon^2, 2v (1 + b epsilon/(3v))) )$)

(e) 利用前面的结果证明
$P( S >= sqrt( 2v log(1/delta) + (2b/3) log(1/delta) ) ) <= delta$。

(f) 设 $X_1, X_2, ..., X_n$ 为适应于滤链 $F = (F_t)_t$ 的随机变量序列。记 $E_t[.] = E[. | F_t]$，$mu_t = E_(t-1)[X_t]$。定义 $S = sum_(t=1)^n (X_t - mu_t)$，并令
$V = sum_(t=1)^n E_(t-1)[(X_t - mu_t)^2]$
为 $( sum_(t=1)^p (X_t - mu_t) )_p$ 的可预测变差。证明：若对所有 $t in [n]$，$X_t - mu_t <= b$ 几乎必然成立，则取 $alpha = b epsilon / v$，

$P(S >= epsilon, V <= v) <= exp( - (v/(2b)) ( (1 + alpha) log(1 + alpha) - alpha ) )$。

注意这个不等式右端与 式 (5.10) 所示相同。
])

#remark[式 (5.10) 中的界称为贝内特不等式（Bennett 不等式），式 (5.11) 中的界称为伯恩斯坦不等式（Bernstein 不等式）。还有若干推广，其中最著名的是略微放松独立性假设的鞅版本，该版本在第 (f) 部分已经给出。鞅技术出现在第 20 章。另有一个有用的变体（在略有不同的条件下）用经验方差取代实际方差，这在方差未知时很有用。更多细节，参见 Audibert 等人 [2007]、Mnih 等人 [2008]、Maurer 与 Pontil [2009] 的论文。]

#exer("5.15", [另一类伯恩斯坦型不等式], [设 $X_1, X_2, dots, X_n$ 为适应于滤子 $cal(F) = (cal(F)_t)_t$ 的随机变量序列。简记 $E_t[dot] = E[dot | cal(F)_t]$ 以及 $mu_t = E_(t-1)[X_t]$。证明以下结论：
(a) 若 $eta > 0$ 且 $eta(X_t - mu_t) <= 1$ 几乎必然成立，则
$P r(sum_(t=1)^(n) (X_t - mu_t) >= eta [ frac(1, eta) sum_(t=1)^(n) E_(t-1)[(X_t - mu_t)^2] + log frac(1, delta) ] ) <= delta.$
(b) 若 $eta > 0$ 且 $eta X_t <= 1$ 几乎必然成立，则
$P r(sum_(t=1)^(n) (X_t - mu_t) >= eta [ frac(1, eta) sum_(t=1)^(n) E_(t-1)[X_t^2] + log frac(1, delta) ] ) <= delta.$

提示 使用克拉默–切尔诺夫方法，以及 $exp(x) <= 1 + x + x^2$（对所有 $x <= 1$）和 $exp(x) >= 1 + x$（对所有 $x$）的事实。])

#remark[令 $(M_t)$ 为由 $M_t = sum_(s=1)^(t) (X_s - mu_s)$ 定义的鞅。习⁠题 5.15 中的不等式可以视为伯恩斯坦不等式的一种形式，因为它们把鞅 $(M_t)$ 的尾概率用 $(M_t)$ 的可预测变差来表示，而该可预测变差为 $V = sum_(t=1)^(n) E_(t-1)[(X_t - mu_t)^2]$。与众所周知的结果相比，主要差别在于分析过早停止。下一步通常是选择 $eta$ 以某种方式最小化界。方法包括假设对可预测变差的界、并界，或者使用混合方法 [de la Peña 等人，2008]。这些技术在第 20 章中有介绍。注意，直接优化 $eta$ 是不可能的，因为界对任意固定的 $eta$ 都成立，但如果在概率内对右端关于 $eta$ 求最小，会得到一个随机 $eta$。更多这类鞅结果，参见 McDiarmid [1998] 的注记。]

5.16 设 $X_1, dots, X_n$ 为独立随机变量，满足 $P r(X_t <= x) <= x$，

每个 $x in [0,1]$ 和 $t in [n]$。证明对任意 $epsilon > 0$，

#ceq($P(sum_(t=1)^n log(1/X_t) >= epsilon) <= (epsilon/n)^n exp(n - epsilon)$)

#exer("5.17", [类别分布的样本均值集中])[
设 $X_1, dots, X_n$ 为取值于 $[m]$ 的独立同分布序列。对 $i in [m]$，令 $p(i) = P(X_1 = i)$，且 $hat(p)(i) = 1/n sum_(t=1)^n I\{X_t = i\}$。证明对任意 $delta in (0,1)$，
#eqn("(5.12)", $P(||p - hat(p)||_1 >= sqrt((2 log(1/delta) + m log(2))/n)) <= delta$)

提示：利用 $||p - hat(p)||_1 = max_(lambda in \{-1,1\}^m) <lambda, p - hat(p)>$ 这一事实。
]

$n hat(p)$ 的分布称为多项式分布。不等式 (5.12) 出现在 van der Vaart 与 Wellner [1996b] 所著书籍的附录中，那里将其称为 Bretagnolle-Huber-Carol 不等式。该附录还包含了该不等式的另外两项改进。

#exer("5.18", [极大值的期望])[
设 $X_1, dots, X_n$ 为一列 $sigma$-次高斯随机变量（可能相依），且 $Z = max_(t in [n]) X_t$。证明
(a) $E[Z] <= sqrt(2 sigma^2 log(n))$；

(b) 对任意 $delta in (0,1)$，$P(Z >= 2 sigma sqrt(2 log(n/delta))) <= delta$。

提示：用 Jensen 不等式证明 $exp(lambda E[Z]) <= E[exp(lambda Z)]$，然后对 $Z$ 的矩母函数给出朴素上界。
]

#exer("5.19", [几乎必然有界的和])[
设 $X_1, X_2, dots, X_n$ 为一列适应于滤子 $(F_t)_(t=0)^n$ 的非负随机变量，且 $sum_(t=1)^n X_t <= 1$ 几乎必然成立。证明对所有 $x > 1$，
#ceq($P(sum_(t=1)^n E[X_t | F_(t-1)] >= x) <= f_n(x) = cases((n - x)/(n - 1) & "if" x < n, 0 & "if" x >= n)$)

其中等号用作对 $f_n(x)$ 的定义。

提示：本题不使用该章中介绍的技术。证明 伯努利 随机变量为最坏情形，并用后向归纳法。尽管据我们所知这一结果是新的，但 Kirschner 和 Krause [2018] 曾为信息导向采样的分析推导出了其较弱版本。该界是紧的，因为存在一个随机变量与滤子的序列，使得等号成立。
]
