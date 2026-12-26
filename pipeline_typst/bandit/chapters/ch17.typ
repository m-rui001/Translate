#import "../style.typ": *
#chapter(17)[高概率下界]

#heading(level: 2)[高概率下界]

前两章证明的下界都是针对随机赌博机的。在本章中，我们证明针对随机赌博机和对抗赌博机的高概率下界。回忆一下，对于对抗赌博机 $x in [0, 1]^(n times k)$，随机遗憾为
#ceq($hat(R)_n = max_(i in [k]) sum_(t=1)^n x_(t i) - x_(t A_t)$)

且（期望）遗憾为 $R_n = E[hat(R)_n]$。为了明确这一期望，请记住：在第 12 章中，我们证明了 Exp3-IX 的遗憾的两个高概率上界。在第一个中，我们证明了存在一个策略 $pi$，使得对所有对抗赌博机 $x in [0, 1]^(n times k)$ 和 $delta in (0, 1)$，以至少 $1 - delta$ 的概率成立：
#eqn("(17.1)", $hat(R)_n = O(sqrt(k n log(k) + (k n)/log(k) log(1/delta)))$)

我们还给出了一个依赖于 $delta in (0, 1)$ 的算法版本，使得以至少 $1 - delta$ 的概率，
#eqn("(17.2)", $hat(R)_n = O(sqrt(k n log(k/delta)))$)

重要的区别在于量词的顺序。在第一个中，我们有一个单一算法，以及一个高概率保证，它对任意置信水平同时成立。第二个算法需要提前指定置信水平。使用通用算法的代价似乎是 $sqrt(log(1/delta)/log(k))$，通常很小，但并非完全微不足道。我们将看到，两种界在差常数因子内都是紧的，这表明提前知道所需的置信水平确实有帮助。提前选择置信水平并不理想的一个原因是，由此产生的高概率界不能被积分来证明期望中的界。对满足 (17.1) 的算法，期望遗憾可由
#eqn("(17.3)", $R_n <= integral_0^infinity PP(hat(R)_n >= u) d u = O(sqrt(k n log(k)))$)

另一方面，如果高概率界仅对单个 $delta$ 成立，如式 (17.2)，那么似乎很难做得比

$R_n <= n delta + O(sqrt(k n log frac(k, delta)))$

好太多，而取最优的 $delta$ 可得到 $O(sqrt(k n log(n)))$ 的界。

#heading(level: 2)[随机赌博机]

为简便起见，我们先在随机设定下开始，然后再解释如何将论证转化为对抗模型。期望遗憾中没有随机性，因此为了推导高概率界，我们定义随机伪遗憾为

$overline(R)_n = sum_(i=1)^(k) T_i(n)\ Delta_i,$

它是通过拉动计数 $T_i(n)$ 而成的随机变量。

对于本节所有结果，我们令 $cal(E)^k subset cal(E)^(N)$ 表示次优间隙有界的 $k$ 臂高斯赌博机的集合。对 $mu in [0,1]^d$，我们令 $nu_(mu) in cal(E)^k$ 为均值为 $mu$ 的高斯赌博机。

#thm("17.1")[设 $n >= 1$、$k >= 2$、$B > 0$，且 $pi$ 为一策略，使得对任意 $nu in cal(E)^k$，
#eqn("(17.4)", $R_n(pi, nu) <= B sqrt((k-1)n)$)
令 $delta in (0,1)$。则存在 $cal(E)^k$ 中的赌博机 $nu$，使得
#ceq($ bb(P)(overline(R)_n(pi, nu) >= min{frac(n, 4), frac(1, B) sqrt((k-1)n log frac(1, 4 delta))}) \
  &>= delta. $)
]

#proof[
令 $Delta in (0, 1/2]$ 为待随后调整的常数，且 $nu = nu_(mu)$，其中均值向量 $mu in bb(R)^d$ 由 $mu_1 = Delta$ 及 $mu_i = 0$（$i > 1$）定义。将 $R_n = R_n(pi, nu)$、$bb(P) = bb(P)_(nu pi)$ 与 $bb(E) = bb(E)_(nu pi)$ 缩写。令 $i = argmin_(i>1) bb(E)[T_i(n)]$。则由引理 4.5 及式 (17.4) 中的假设，
#eqn("(17.5)", $bb(E)[T_i(n)]) <= frac(R_n, Delta(k-1)) <= frac(B, Delta) sqrt(frac(n, k-1)).$)
定义备选赌博机 $nu^0 = nu_(mu^0)$，其中 $mu^0 in bb(R)^d$ 与 $mu$ 相同，除了 $mu_i^0 = mu_i + 2Delta$。将 $bb(P)_0 = bb(P)_(nu^0pi)$、$overline(R)_n = overline(R)_n(pi, nu)$ 与 $overline(R)_n^(0) = overline(R)_n(pi, nu^(0))$ 缩写。由引理 4.5，…
]

Bretagnolle–Huber 不等式（定理 14.2）与散度分解（引理 15.1）给出

#ceq($ P(overline(R)_n >= Δ_n/2) &>= P{ T_i(n) >= n/2 } + P_0{ T_i(n) < n/2 } \
  &>= 1/2 exp(-D(P, P_0)) >= exp(-2B Δ_n^(n/(k-1))) >= 2δ $)

最后一行成立是通过选择

#ceq($ Δ = min(1/(2B), (1/n) log(1/(4δ))^(1/(k-1))) $)

得到的。结果随即得证，因为 max{a, b} ≥ (a + b)/2。

#cor("17.2", title: [])[设 n ≥ 1 且 k ≥ 2。则对任意策略 π 及 δ ∈ (0, 1)，只要

#ceq($ n δ <= n(k-1) log(1/(4δ))/2,                    (17.6) $)

就存在某个赌博机问题 ν ∈ E#super[k]，使得

#eqn("(17.7)", $ P( overline(R)_n (π, ν) >= min(n, (n(k-1)/2) log(1/(4δ))) ) \
  &>= δ $)

#proof[
我们用反证法证明该结果。假设结论不成立于 π，并令 δ ∈ (0, 1) 满足 (17.6)。那么对任意赌博机问题 ν ∈ E#super[k]，π 的期望遗憾被下式约束
#ceq($ R_n(π, ν) <= n δ + (n(k-1)/2) log(1/(4δ)) <= 2n(k-1) log(1/(4δ)). $)
因此 π 满足定理 17.1 的条件，其中 $B = sqrt(2 log(1/(4 delta)))$，这意味着存在某个赌博机问题 ν ∈ E#super[k]，使得 (17.7) 成立，与我们的假设矛盾。
]]

#cor("17.3", title: [])[设 k ≥ 2，p ∈ (0, 1) 且 B > 0。则不存在这样的策略 π，使得对所有 n ≥ 1、δ ∈ (0, 1) 和 ν ∈ E#super[k]，都有
#ceq($ P( overline(R)_n (π, ν) >= B (k-1) n log^p(1/δ) ) < δ. $)

#proof[
我们仍用反证法。设这样的策略存在。通过充分取小 δ 且充分取大 n，可以确保
#ceq($ (1/B) log(1/(4δ)) >= B log^p(1/δ) "且" (1/B) n(k-1) log^(1/p)(1/(4δ)) <= n. $)
]

由假设，对任意 $nu in E^k$，有
#ceq($ R_n (pi, nu) <= integral_0^infinity PP(R hat(n) (pi, nu) >= x) d x <= B sqrt(n(k-1)) integral_0^infinity exp(-x^(1/p)) d x <= B sqrt(n(k-1)) $)

因此，由定理 17.1，存在赌博机 $nu in E^k$，使得
#ceq($ PP(R hat(n) (pi, nu) >= B sqrt(n(k-1) log(1/delta))) \
  &>= PP(R hat(n) (pi, nu) >= min(n, (1/4) sqrt(n(k-1)/B * log(1/(4delta))))) \
  &>= delta, $)
这与我们的假设矛盾，从而完成了证明。

我们怀疑存在一个策略 $pi$ 和一个通用常数 $B > 0$，使得对所有 $nu in E^k$，
#ceq($ PP(R hat(n) (pi, nu) >= B sqrt(k n) log(1/delta)) <= delta. $)

]

#heading(level: 2)[对抗赌博机]

我们现在说明如何将上一节中的思想翻译到对抗模型中。设 $pi = (pi_t)_(t=1)^n$ 为一个固定策略，并回忆一下，对 $x in [0, 1]^(n times k)$，随机遗憾为
#ceq($ hat(R)_n = max_(i in [k]) sum_(t=1)^n (x_(t,i) - x_(t,A_t)). $)

设 $F_x$ 为当策略 $pi$ 与对抗赌博机 $x in [0, 1]^(n times k)$ 交互时，随机元 $hat(R)_n$ 的分布律的累积分布函数。

#thm("17.4")[设 $c, C > 0$ 为充分小/充分大的通用常数，$k >= 2$，$n >= 1$，$delta in (0, 1)$ 满足 $n >= C k log(1/(2delta))$。则存在一个奖励序列 $x in [0, 1]^(n times k)$，使得
#ceq($ 1 - F_x (c sqrt(n k log(1/(2delta)))) >= delta. $)]

证明有些繁琐，但并非完全没有趣味。为了简洁，我们仅解释高层思想，关于“血腥”细节请参见其他文献。将前一节的论证翻译到对抗模型中存在两处困难。首先，在对抗模型中，我们需要

奖励被限制在 $[0, 1]$ 中。第二个难点是，我们现在分析的是对抗性遗憾，而不是随机伪遗憾。给定一个测度 $Q$，令 $X in [0,1]^(n times k)$ 且 $(A_t)_(t=1)^n$ 是概率空间 $(Omega, cal(F), P_Q)$ 上的一族随机变量，满足
(a) 对所有 $B in cal(B)([0,1]^(n times k))$，$P_Q(X in B) = Q(B)$；以及
(b) 对几乎所有的情况，
$P_Q(A_t | A_1, X_1, dots, A_(t-1), X_(t-1)) = pi_t(A_t | A_1, X_1, dots, A_(t-1), X_(t-1))$，其中 $X_s = X_(t,A_s)$。

则遗憾 $hat(R)_n : Omega -> RR$ 是一个随机变量，由
#ceq($hat(R)_n = max_(i in [k]) sum_(t=1)^n (X_(t,i) - X_(t,A_t))$)
定义。

假设我们从 $([0,1]^(n times k), cal(B)([0,1]^(k)))$ 上的分布 $Q$ 中抽样 $X in [0,1]^(n times k)$。

#thm("17.5")[假设 $X tilde.op Q$，其中 $Q$ 是 $[0,1]^(n times k)$ 上具有 Borel σ-代数的测度，且 $E_Q[1 - F_X(u)] >= delta$。那么存在 $x in [0,1]^(n times k)$，使得 $1 - F_x(u) >= delta$。]

下一步是选择 $Q$，并论证对充分大的 $u$ 有 $E_Q[1 - F_X(u)] >= delta$。为此，我们需要截断正态分布。定义剪切函数
#ceq($"clip"[0,1])(x) = cases(x > 1 & 1, x < 0 & 0, "otherwise" & x)$)
。

令 $sigma$ 和 $Delta$ 为稍后选择的正常数，且 $(eta_t)_(t=1)^n$ 为一列独立随机变量，$eta_t tilde.op cal(N)(1/2, sigma^2)$。对每个 $i in [k]$，令 $Q_i$ 为 $X in [0,1]^(n times k)$ 的分布，其中
#ceq($X_(t,j) = cases(j = 1 & "clip"[0,1])(eta_t + Delta), j = i "且" i != 1 & "clip"[0,1](eta_t + 2Delta), "otherwise" & "clip"[0,1](eta_t))$)
。

注意，在任意 $Q_i$ 下且对固定的 $t$ 来说，随机变量 $X_(t,1), dots, X_(t,k)$ 并不相互独立，但对固定的 $j$，随机变量 $X_(1,j), dots, X_(n,j)$ 是相互独立且同分布的。令 $P_(Q_i)$ 为政策 $pi$ 与来自 $X tilde.op Q_i$ 的对抗性赌博机交互时的 $X_1, A_1, dots, A_n, X_n$ 的分布。

#thm("17.6")[如果 $sigma > 0$ 且 $Delta = sigma sqrt((k-1)/(2 n log(8delta)))$，则存在一个臂 $i$，使得
$P_(Q_i)(T_i(n) < n/2) >= 2delta$。]

该断言的证明沿用前一节定理的同一思路。唯一改变的是相对熵的计算。最后一步是把 $T_i(n)$ 与随机遗憾联系起来。在随机模型中，这是

较为直接，但对于对抗赌博机，还有一个额外的步骤。注意，在 $Q_i$ 下有 $X_(t i) - X_(t A_t) >= 0$；并且若 $X_(t i), X_(t A_t) in (0,1)$ 且 $A_t != i$，则 $X_(t i) - X_(t A_t) >= Delta$。由此我们得出

#eqn("(17.8)", $ hat(R)_n ≥ Δ ( n - T_i(n) ) - sum_(t=1)^n I { exists j ∈ [k]) : X_(t j) ∈ {0, 1} } $)

下面的断言上界界定了发生截断的回合数（以高概率成立）。

#prop("17.7")[若 $σ = 1/10$、$Δ < 1/8$ 且 $n ≥ 32 log(1/δ)$，则 $P_(Q_i) ( sum_(t=1)^n I { exists j ∈ [k] : X_(t j) ∈ {0, 1} } ≥ n/4 ) ≤ δ$。]

将断言 17.6 与断言 17.7 结合 式 (17.8)，可知存在一个臂 $i$，使得

#ceq($ P_(Q_i) hat(R)_n ≥ ( n Δ / 4 ) ≥ δ $)

由 $Δ$ 的定义以及断言 17.5，这蕴含定理 17.4。

17.3 注记

#noteitem("1", [在本章第 17.2 节使用的对抗赌博机具有有趣的性质：在每个回合中，同一个臂都是奖励最高的臂（不仅仅是均值最好的臂）。然而，一个算法无法利用这一点，因为它在每个回合中只获得一次观测。])
#noteitem("2", [在定理 17.4 中，我们对算法没有做任何假设。如果我们假设该算法具有期望遗憾界 $R_n ≤ B sqrt(k n)$，那么对每个足够小的 $δ ∈ (0, 1)$，我们可以得出存在一个对抗赌博机，使得 $P hat(R)_n ≥ ( c sqrt(k n log(1 / (2δ))) / B ) ≥ δ$，这表明 Exp3-IX 的高概率上界几乎是紧的。])

17.4 文献注记

本章的结果由 Gerchinovitz 与 Lattimore [2016] 得出，他们还给出了在损失矩阵呈现低方差或臂之间损失相似性等良好结构时可达到界的下界。

17.5 习⁠题

#exer("17.1", [证明第 17.2 节中各断言的正确性。])
