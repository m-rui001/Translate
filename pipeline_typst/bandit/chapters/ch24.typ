#import "../style.typ": *
#chapter(24)[随机线性赌博机的极小极大下界]

下界对于线性赌博机而言比对于经典的有限臂赌博机更为微妙。差异在于，对于线性赌博机而言，动作集的形状以遗憾的形式参与其中，而不只是噪声的分布。这并不应令人感到意外，因为随机有限臂赌博机问题可以建模为一个线性赌博机，其中的动作为标准基向量，$A = \{e_1, ..., e_k\}$。在这种情况下，动作彼此正交，这意味着对某个动作的样本不会给出关于其他动作回报的任何信息。诸如单位球等其他动作集（$A = B_2^d = \{x ∈ RR^d : ||x||_2 <= 1\}$）并不具备这一性质。例如，如果 $d = 2$ 且 $A = B_2^d$，并且某个算法多次选择动作 $e_1 = (1, 0)$ 和 $e_2 = (0, 1)$，那么它就能推断出选择任意其他动作所能获得的回报。

本章的所有结果都带有最坏情况性质，展示了在一般情况下、在稀疏性约束下，或若可实现性假设不满足时，哪些是（不是）可达的。分析使用了第 IV 部分中引入的信息论工具，并与对动作集的仔细选择相结合。困难的部分在于猜测最坏情况是什么，之后仅需在通常的机制上“转动曲柄”即可。

在所有下界中，我们使用一种带高斯噪声的简单模型。对于动作 $A_t ∈ A ⊆ RR^d$，回报为 $X_t = mu(A_t) + eta_t$，其中 $eta_t ~ N(0, 1)$ 是一个独立标准高斯噪声序列，而 $mu : A → RR$ 是均值回报。我们通常假设存在某个 $theta ∈ RR^d$，使得 $mu(a) = ⟨a, theta⟩$。我们用 $P_mu$ 表示由固定策略与参数为 $mu$ 的高斯赌博机之间交互所诱导的结果测度。由于我们现在正在证明下界，必须明确说明遗憾对 $A$ 与 $mu$ 或 $theta$ 的依赖关系。策略的遗憾为：

#ceq($ R_n (A, mu) = n max_(a in A) mu(a) - EE_mu [ sum_(t=1)^n X_t ]) $)

其中期望是相对于 $P_mu$ 取的。除第 24.4 节外，我们假设回报函数是线性的，这意味着存在某个 $theta ∈ RR^d$，使得 $mu(a) = ⟨a, theta⟩$。在这些情况下，我们写出 $R_n (A, theta)$、$EE_theta$ 与 $P_theta$。通过定义 $T_x (t) = sum_(s=1)^t 1_(A_s = x)$，回顾有限臂赌博机中使用的记号。

#heading(level: 2)[超立方体]

首先考虑超立方体动作集的情形，它表明第 19 章中的上界一般无法再被改进。

#thm("24.1")[设 $A = [-1, 1]^d$ 且 $Theta = \{-n^(-1/2), n^(-1/2)\}^d$。那么对任意策略，存在一个向量 $theta in Theta$，使得
$R_n(A, theta) >= (exp(-2)/8) sqrt(d n).$]

#proof[由习⁠题 15.8(b) 与习⁠题 14.7 中的相对熵恒等式，对 $theta, theta_0 in Theta$，有
#eqn("(24.1)", $ D(P_theta, P_theta_0) = EE_theta sum_(t=1)^n D(cal(N)(⟨A_t, theta⟩, 1), cal(N)(⟨A_t, theta_0⟩, 1))  = 1/2 sum_(t=1)^n EE_theta ⟨A_t, theta - theta_0⟩^2 . $)

对 $i in [d]$ 以及 $theta in Theta$，定义
$p_(theta i) = PP_theta ( sum_(t=1)^n 1\{sign(A_(t i)) != sign(theta_i)\} >= n/2 ) .$

现在固定 $i in [d]$ 与 $theta in Theta$，并令 $theta_j^(0) = theta_j$（对 $j != i$）且 $theta_i^(0) = -theta_i$。那么由 Bretagnolle–Huber 不等式（定理 14.2）以及式 (24.1)，
#eqn("(24.2)", $ 1/2 (p_(theta i) + p_(theta_0 i)) >= exp ( -1/2 sum_(t=1)^n EE_theta [⟨A_t, theta - theta_0⟩^2] ) >= 1/2 exp(-2) . $)

对所有满足 $|Theta| = 2^d$ 的 $theta in Theta$ 施加“平均锤”，得
#ceq($ 1/|Theta| sum_(theta in Theta) sum_(i=1)^d p_(theta i) = sum_(i=1)^d 1/|Theta| sum_(theta in Theta) p_(theta i) >= d/4 exp(-2) . $)
这表明存在 $theta in Theta$，使得 $sum_(i=1)^d p_(theta i) >= d 1/4 exp(-2)$。由 $p_(theta i)$ 的定义，此时的遗憾至少为
#ceq($ R_n(A, theta) &= EE_theta sum_(t=1)^n sum_(i=1)^d (sign(theta_i) - A_(t i)) theta_i \
  &>= 1/sqrt(n) sum_(i=1)^d sum_(t=1)^n EE_theta 1\{sign(A_(t i)) != sign(theta_i)\} \
  &>= sqrt(n)/2 sum_(i=1)^d PP_theta ( sum_(t=1)^n 1\{sign(A_(t i)) != sign(theta_i)\} >= n/2 ) \
  &= sqrt(n)/2 sum_(i=1)^d p_(theta i) >= exp(-2) sqrt(d n)/8 . $)
]

其中第一行由最优动作满足 $a_i^* = sign(θ_i)$（对 $i ∈ [d]$ 均成立）得到，第一处不等式由一个简单的基于情形分析的论证得到，即证明了 $(sign(θ_i) − A_(t i)) θ_i ≥ |θ_i| I\{sign(A_(t i)) ≠ sign(θ_i)\}$，第二处不等式是马尔可夫不等式（见引理 5.1），最后一个不等式由 $θ$ 的选择得到。

除了对数因子之外，这表明第 19 章中的算法对于这一动作集接近最优。当 $cal(A) = \{-1, 1\}^d$ 被限制在超立方体的角点处时，同一证明依然有效，此时它是一个有限臂的线性赌博机。在第 22 章中，我们给出了遗憾为 $R_n = O(sqrt(n d log(n k)))$ 的策略，其中 $k = |cal(A)|$。这里并没有矛盾，因为上述证明中的动作集包含 $k = |cal(A)| = 2^d$ 个元素。

#heading(level: 2)[单位球]

当动作集为单位球时，下界化极小极大遗憾比超立方体情况带来额外的挑战。超立方体的乘积结构意味着学习者在一个坐标中的动作不会约束其在其他坐标中的选择；对于单位球而言，这并不成立，这也使分析更加复杂。尽管如此，对该技术做一个小的修改，就能证明一个类似的界。

#thm("24.2")[假设 $d ≤ 2n$ 且 $cal(A) = \{x ∈ R^d : norm(x, 2) ≤ 1\}$。则存在参数向量 $θ ∈ R^d$，满足 $norm(θ, 2)^2 = d^2/(48n)$，使得
  $R_n(cal(A), θ) ≥ sqrt(d n/(16 sqrt(3)))$。]

#proof[令 $Δ = 1/(4 sqrt(3)) sqrt(d/n)$ 且 $θ ∈ \{±Δ\}^d$，并对 $i ∈ [d]$ 定义 $tau_i = n ∧ min\{t : sum_(s=1)^t A_(s i)^2 ≥ n/d\}$。则
#ceq($ R_n(cal(A), θ) = Δ EE_θ [ sum_(t=1)^n sum_(i=1)^d (1/sqrt(d) - A_(t i) sign(θ_i)) ] $)
#ceq($ ≥ (Δ d/2) EE_θ [ sum_(t=1)^n sum_(i=1)^d (1/sqrt(d) - A_(t i) sign(θ_i))^2 ] $)
#ceq($ ≥ (Δ d/2) sum_(i=1)^d EE_θ [ sum_(t=1)^(tau_i) (1/sqrt(d) - A_(t i) sign(θ_i))^2 ] $)。

其中第一处不等式使用了 $norm(A_t, 2) ≤ 1$。固定 $i ∈ [d]$。对 $x ∈ \{±1\}$，定义 $U_i(x) = sum_(t=1)^(tau_i) (1/sqrt(d) - A_(t i) x)^2$，并令 $θ_0 ∈ \{±Δ\}^d$ 为另一个参数向量，满足当 $j ≠ i$ 时 $θ_j = θ_(j_0)$，且 $θ_(i_0) = -θ_i$。不妨设 $θ_i > 0$。记 $P$ 与 $P_0$ 为 $U_i(1)$ 关于赌博机/学习者的分布……]

由 θ 与 θ0 分别诱导的相互作用测度。然后，
#eqn("(24.3)", $ E_θ [U_i (1)]) &≥ E_(θ_0) [U_i (1)] − sqrt((4n)/d) + 2 D(P,P_0) \
  &≥ E_(θ_0) [U_i (1)] − (∆/2 + (4n/d) E_(θ_0)[sum_(t=1)^(τ_i) 2 A_(t i)]) $)
#eqn("(24.4)", $ E_θ [U_i (1)]) ≥ E_(θ_0) [U_i (1)] − (∆/2 + (4n/d)(n/d + 1)) $)
#eqn("(24.5)", $ E_(θ_0) [U_i (1)]) ≥ E_(θ_0) [U_i (1)] − sqrt((4  dot  3∆ n n)/(d d)) $)
在第一项不等式中，我们使用了 Pinsker 不等式（式 (14.12)），习⁠题 14.4 的结果，以及界
$ U_i (1) = sqrt(sum_(t=1)^(τ_i) (1/d − A_(t i))) ≤ 2(sum_(t=1)^(τ_i) 1/d + 2 sum_(t=1)^(τ_i) A_(t i)^2)^(1/2) ≤ sqrt(4n/d + 2) $
和假设 d ≤ 2n。式 (24.3) 中的不等式由相对熵在停时处的链式法则得到（习⁠题 15.7）。式 (24.4) 由 τi 的定义成立，式 (24.5) 由假设 d ≤ 2n 成立。然后，
#ceq($ E_θ [U_i (1)]) + E_(θ_0) [U_i (−1)] ≥ E_(θ_0) [U_i (1) + U_i (−1)] − sqrt((4 · 3n∆ n)/(d d)) $)

#heading(level: 2)[稀疏参数向量]

在第 23 章中，我们给出了一个算法，其 $R_n = tilde(O)(sqrt(d p n))$，其中 $p >= norm(theta, 0)$ 是未知参数稀疏度的已知上界。除去对数因子之外，该界不可再改进。极端情形是 $p = 1$，这本质上归结为有限臂赌博机问题，此时极小极大遗憾的阶为 $sqrt(d n)$（见第 15 章）。正因如此，我们不应对稀疏性寄予过高期望，特别地，最坏情况界将随环境维数 $d$ 多项式增长。

为 $p > 1$ 构造下界相对简单。为简化，我们假设 $d = p k$，其中 $k > 1$ 为某个整数。稀疏线性赌博机可以模拟学习者同时进行 $p$ 个有限臂赌博机、每个有 $k$ 个臂的情形。然而，学习者并不会观测每个赌博机的奖励，而只观测奖励之和，且噪声是在最后才被加入的。这有时被称为多任务赌博机问题。

#thm("24.3")[假设 $p d <= n$，且 $d = p k$，其中 $k >= 2$ 为某个整数。令 $A = \{e_i in RR^k : i in [k]\}^p subset RR^d$。则，对任意策略，存在参数向量 $theta in RR^d$，使得 $norm(theta, 0) = p$ 且 $norm(theta, infinity) <= d/(p n)$，并且 $R_n(A, theta) >= (1/8) sqrt(p d n)$。]

#proof[
设 $∆ > 0$，$Θ = \{∆ e_i : i in [k]\} subset RR^k$。给定 $theta in Θ^p subset RR^d$ 与 $i in [p]$，令 $theta^(i) in RR^k$ 由 $theta^(i)_k = theta_(p(i-1)+k)$ 定义，即

#ceq($ theta^(⊤) = [theta^(1)^(⊤), theta^(2)^(⊤), dots.h, theta^(p)^(⊤)]) $)

接下来定义矩阵 $V in RR^(p times d)$ 为一个分块对角矩阵，其块为 $1 times k$，每个块内含行向量 $(1, 2, dots.h, k)$。例如，当 $p = 3$ 时，我们有

#ceq($ V = mat((1, dots.h, k, 0, dots.h, 0, 0, dots.h, 0), (0, dots.h, 0, 1, dots.h, k, 0, dots.h, 0), (0, dots.h, 0, 0, dots.h, 0, 1, dots.h, k)) $)

令 $B_t = V A_t in [k]^p$ 表示学习者在第 $t$ 轮中在各 $p$ 个赌博机上选择的‘基础’动作向量。第 $i$ 个赌博机中的最优动作为

#ceq($ b_i^*(theta) = op("argmax")_(b in [k]) theta_b^(i) $)

遗憾可以分解为 $p$ 个‘基础赌博机’问题的遗憾之和（再次体现出一种可分性）：

#ceq($ R_n(theta) = sum_(i=1)^p underbrace(∆ EE_(theta) ( sum_(t=1)^n 1\{B_(t,i) != b_i^*\} ), R_(n,i)(theta)) $)
]

对于 $i in [p]$，我们将 $θ(-i) = (θ(1), ..., θ(i-1), θ(i+1), ..., θ(p))$ 简记为 $θ^((-i))$。于是，
#eqn("(24.6)", $ 1/|Θ|^p sum_(θ in Θ) R^n(θ) &= 1/|Θ|^p sum_(i=1)^p sum_(θ in Θ) R_(n i)(θ) \
  &= sum_(i=1)^p 1/|Θ|^(p-1) sum_(θ^(-i) in Θ^(p-1)) 1/|Θ| \
  &quad sum_(θ^(i) in Θ) R_(n i)(θ) \
  &>= 1/8 sum_(i=1)^p 1/|Θ|^(p-1) \
  &quad sum_(θ^(-i) in Θ^(p-1)) sqrt(k n) \
  &= 1/8 p sqrt(k n) = 1/8 sqrt(p d n) $)
在第二个等号中，我们采用约定：$θ$ 表示由在第 $i$ 个‘块’中将 $θ^((i))$ ‘插入’ $θ^((-i))$ 得到的向量。除此之外，唯一棘手的一步是不等式，它由选择 $Δ ≈ k/n$ 并重复习⁠题 15.2 中概述的论证得到。细节留给读者检查（习⁠题 24.1）。

#heading(level: 2)[错误设定模型]

线性模型的一个重要推广是错误设定情形，其中不假设均值奖励精确服从线性模型。设 $A ⊂ RR^d$ 为有限集且 $|A| = k$，且 $X_t = η_t + μ(A_t)$，其中 $μ : A → ℝ$ 为未知函数。令 $θ ∈ RR^d$ 为使 $sup_(a in A) |⟨θ, a⟩ − μ(a)|$ 尽可能小的参数向量：
#ceq($ θ = op("argmin")_(α in RR^d) sup_(a in A) |⟨α, a⟩ − μ(a)| $)
然后令 $ε = sup_(a in A) |⟨θ, a⟩ − μ(a)|$ 为最大误差。若有算法满足
#eqn("(24.7)", $ R_n(A, μ) = n max_(a in A) μ(a) − EE[sum_(t=1)^n μ(A_t)] = tilde(O)(min\{d sqrt(n) + ε n, sqrt(k n)\}) $)
将会非常令人愉快。不幸的是，这类结果并不可达。为证明这一点，我们将针对经典有限臂赌博机问题证明一个通用界，然后说明这如何蕴含不可能存在像上述那样自适应的界。

#thm("24.4")[设 $A = [k]$，对 $μ ∈ [0, 1]^k$，奖励为 $X_t = μ(A_t) + η_t$，遗憾为
#ceq($ R_n(μ) = n max_(i in A) μ_i − EE_μ[sum_(t=1)^n μ(A_t)]) $)
]

定义 $Theta$、$Theta_0 subset RR^k$ 为
#ceq($Theta = \{mu in [0,1])^k : mu_i = 0 "对" i > 1\}, quad Theta_0 = \{mu in [0,1]^k\}$)
若 $V in RR$ 满足 $2(k-1) <= V <= n(k-1)exp(-2)/8$ 且 $sup_(mu in Theta) R_n(mu) <= V$，则
#ceq($sup_(mu_0 in Theta_0) R_n(mu_0) >= frac(n(k-1), 8V) exp(-2)$)
证明 请回忆 $T_i(n) = sum_(t=1)^n bb(1)\{A_t = i\}$ 为所有 $n$ 轮结束后第 $i$ 个臂被拉的次数。给定 $mu in Theta$，由 $mu_1 = Delta = (k-1)/V <= 1/2$ 定义。遗憾可分解为：
#ceq($R_n(mu) = Delta sum_(i=2)^k EE_mu[T_i(n)]) <= V$)
整理得 $sum_(i=2)^k EE_mu[T_i(n)] <= V/Delta$，因此由鸽巢原理，存在 $i > 1$ 使得
#ceq($EE_mu[T_i(n)]) <= frac(V, (k-1)Delta) = frac(2, Delta)$)
然后，用 $mu_0 in Theta_0$ 定义：
#ceq($mu_(0j) = cases(Delta & "if" j = 1, 2Delta & "if" j = i, 0 & "otherwise")$)
接下来，由定理 14.2 与引理 15.1，对任意事件 $A$，有
#ceq($frac(1, 2)P_mu(A) + frac(1, 2)P_(mu_0)(A^c) >= exp(-frac(1, 2)D(P_mu, P_(mu_0))) = exp(-2Delta^2 EE[T_i(n)]) >= exp(-2)$)
取 $A = \{T_1(n) <= n/2\}$，则有
#ceq($R_n(mu) + R_n(mu_0) >= frac(n Delta, 4)exp(-2) = frac(n(k-1), 4V)exp(-2)$)
因此，由假设 $R_n(mu) <= V <= n(k-1)exp(-2)/8$，我们有
#ceq($R_n(mu_0) >= frac(n(k-1), 8V)exp(-2)$)
按承诺，我们现在将此与误设的线性赌博机联系起来。假设 $d = 1$（一个荒谬的情形）且有 $k$ 个臂 $A = \{a_1, a_2, dots, a_k\} subset RR^1$，其中 $a_1 = (1)$ 且对 $i > 1$ 有 $a_i = (0)$。显然，若 $theta > 0$ 且 $mu(a_i) = ⟨ a_i, theta ⟩$，则该问题可建模为均值 $mu in Theta subset.eq [0,1]^k$ 的有限臂赌博机。在一般情形下，我们只是有均值 $mu in Theta_0$ 的有限臂赌博机。若在第一个情形中我们有 $R_n(A, mu) = O(sqrt(n))$，则该定理表明对于充分大的 $n$，有
#ceq($sup_(mu in Theta_0) R_n(A, mu) = Omega(k s q r t(n))$)

它表明式 (24.7) 只是空想。据我们所知，这一方向上仍是开放性问题。我们推测，当 $k >= d^2$ 时，存在一个策略使得
#ceq($ R_n(A, θ) = tilde(O) min \{ d sqrt(n) + ε sqrt(n d), sqrt(k n / d) \} $)

#heading(level: 2)[注记]

#noteitem("1", [最坏情况界证明了 OFUL 算法在特定动作集上的近优性。刻画广泛动作集上的最优遗憾仍是开放性问题。我们将在本书的下一部分中重新讨论这些问题，那里涉及对抗性线性赌博机。])

#noteitem("2", [我们在第 29 章的注记和习⁠题中重新考虑误设赌博机，那里将在特殊情形下对这一问题应用对抗性线性赌博机框架的算法。在许多应用中，动作数如此之大，以至于 $R_n = tilde(O)(d sqrt(n) + ε sqrt(n d))$ 应被视为可接受的。存在能达到这一界的算法，对大 $k$ 在最坏情况下基本上不可改进 [Lattimore and Szepesvári, 2019b]。对于小 $k$，Foster 与 Rakhlin [2020] 的近期工作表明，可以达到 $R_n = tilde(O)(sqrt(d k n) + ε sqrt(n k))$。])

#heading(level: 2)[文献评注]

随机赌博机的最坏情况下界出现在多个地方，这些下界大致相同，但对应不同的动作集。我们针对超立方体的极其简单的证明是新的，但受到 Shamir [2015] 论文的启发。Rusmevichientong 和 Tsitsiklis [2010] 证明了当 $A$ 为单位球面时 $R_n = Ω(sqrt(d n))$。我们对单位球的证明在极小意义下加强了他们的结果，并且简单得多。据我们所知，首个 $Ω(sqrt(d n))$ 下界由 Dani 等 [2008] 对等于两个二维圆盘之积的动作集给出。误设情形的结果受到其中一位作者关于赌博机 Pareto 遗憾前沿的工作启发，该工作刻画了当遗憾相对某些特定臂异常小是期望的情况下可用的权衡 [Lattimore, 2015a]。

#heading(level: 2)[习⁠题]

#exer("24.1", [完成证明式 (24.6) 所缺失的步骤。])
