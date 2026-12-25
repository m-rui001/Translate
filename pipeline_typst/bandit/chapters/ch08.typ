#import "../style.typ": *
#chapter(8)[置信上界算法：渐近最优性]

#heading(level: 2)[置信上界算法：渐近最优性]

前一章分析的算法不是随时可用算法。这个不足通过一个微小的修改和对分析的改进得到解决。改进后的分析使主导对数项中的常数因子与第 16 章后面给出的下界相匹配。

#heading(level: 2)[渐近最优 UCB]

所研究的算法如算法 6 所示。它与前一节（算法 3）分析的算法仅在置信水平的选择上不同，而该选择由其遗憾分析决定。

#algo("6", [渐近最优 UCB], [
  #algoline("1:")[输入 $k$]
  #algoline("2:")[选择每个臂一次]
  #algoline("3:")[随后选择 $A_t = op("argmax")_i hat(mu)_i(t-1) + sqrt(2 log f(t)/T_i(t-1))$，其中 $f(t)=1+t log^2(t)$]
])

算法 6 的遗憾界比算法 3 的界（见定理 7.1）更复杂。两个结果的主导项量级相同，但这里的增益在于：这个结果中的首项常数，即控制遗憾渐近增长速率的常数，更小。

#thm("8.1")[对任意 1-亚高斯赌博机，算法 6 的遗憾满足]

#eqn("(8.1)", $R_n <= sum_(i:Delta_i > 0) op("inf")_(epsilon in (0, Delta_i)) Delta_i (1 + 2/epsilon + ((5/2) log f(n) + sqrt(pi log f(n)) + 1)/(Delta_i - epsilon)^2)$)

此外，
#eqn("(8.2)", $ lim sup_(n -> infinity) R_n/log(n) <= sum_(i:Delta_i > 0) 2/Delta_i $)

将 $epsilon = Delta_i/2$ 代入和式，得到
#eqn("(8.3)", $ R_n <= sum_(i:Delta_i > 0)(Delta_i + 1/Delta_i (8 log f(n) + 8 pi log f(n) + 28 sqrt(log f(n)))) $)

更具体地说，存在某个通用常数 $C > 0$，使得
#ceq($ R_n <= C sum_(i:Delta_i > 0)(Delta_i + log(n)/Delta_i) $)
由与定理 7.2 证明相同的论证，这给出最坏情形界 $R_n <= C sum_(i=1)^K Delta_i + 2 C n k log(n)$。

取 (8.3) 中的界与 $log(n)$ 之比的极限，得不到定理中的同一常数，这正是引入更复杂的遗憾界的主要理由。你将在第 15 章看到，(8.2) 中给出的遗憾渐近界在强意义下不可改进。

我们从一个有用的引理开始，用来界定次优臂的指数超过其均值之上某个阈值的次数。

#lem("8.2")[设 $X_1, ..., X_n$ 是一列相互独立的 1-次高斯随机变量，$hat(mu)_t = 1/t sum_(s=1)^t X_s$，$epsilon > 0$，$a > 0$，并令 $kappa = sum_(t=1)^n I(hat(mu)_t + sqrt(2a/t) >= epsilon)$，$kappa_0 = u + sum_(t=d_epsilon)^n I(hat(mu)_t + sqrt(2a/t) >= epsilon)$，其中 $u = 2a/epsilon^2$。则 $EE[kappa] <= EE[kappa_0] <= 1 + (2/epsilon) sqrt(a + pi a + 1)$。]

这一结果的直观解释如下。由于 $X_i$ 相互独立且 $EE[hat(mu)_t] = 0$，在 $t$ 至少达到 $2a/epsilon^2$ 之前，我们不能期望 $hat(mu)_t + sqrt(2a/t)$ 小于 $epsilon$。引理确认了这正是 $EE[kappa]$ 的估计的正确阶数。
#proof[由推论 5.5 可得
#ceq($ E[kappa] <= E[kappa_0] = u + sum_(t=d_epsilon)^n P(mu hat_t + sqrt(2a/t) >= epsilon) <= u + sum_(t=d_epsilon)^n exp(-(sqrt(t) epsilon - sqrt(2a))^2/2) $)
#ceq($ <= 1 + u + integral_u^(infinity) exp(-(sqrt(t) epsilon - sqrt(2a))^2/2) d t = 1 + (2/epsilon) sqrt(a + pi a + 1) $)。]

其中最后一个等号是通过代入替换 $s = ε t − 2a$ 并代入引理陈述中 $u$ 的值而得到的。

定理 8.1 的证明。照例，出发点是基本遗憾分解（引理 4.5），

#ceq($R_n = sum_(i: ∆i > 0) ∆_i E[T_i (n)]$)

其余部分的证明围绕着对 $E[T_i (n)]$ 的界展开。令 $i$ 为一个次优臂。主要思想是将 $T_i (n)$ 分解为两个项。第一个项衡量的是最优臂的指标小于 $mu_1 − ε$ 的次数；第二个项衡量的是 $A_t = i$ 且其指标大于 $mu_1 − ε$ 的次数。

#eqn("(8.4)", $T_i (n) = sum_(t=1)^n I \{A_t = i\} &<= sum_(t=1)^n I \{hat(mu)_1 (t − 1) + sqrt(2 log f (t)/T_1 (t − 1)) <= mu_1 − ε\} \
  &+ sum_(t=1)^n I \{hat(mu)_i (t − 1) + sqrt(2 log f (t)/T_i (t − 1)) >= mu_1 − ε and A_t = i\}$)

定理的第一部分的证明通过对这两个求和式各自的期望进行界来完成。从第一个开始，我们再次使用推论 5.5：

#ceq($ E[ sum_(t=1)^n I \{hat(mu)_1 (t − 1) + sqrt(2 log f (t)/T_1 (t − 1)) <= mu_1 − ε\} ] &= sum_(t=1)^n sum_(s=1)^n P \{hat(mu)_(1s) + sqrt(2 log f (t)/s) <= mu_1 − ε\} \
  &= sum_(t=1)^n sum_(s=1)^n exp(− s/2 (sqrt(2 log f (t)/s) + ε)^2) \
  &= sum_(t=1)^n 1/f (t) sum_(s=1)^n exp(− s ε^2 / 2) <= 2. $)

第一条不等式是由关于 $T_1 (t − 1)$ 所有可能值的并集界得到的。最后一条不等式是一个代数练习（习⁠题 8.1）。函数 $f (t)$ 的选择正是为了保证此界成立。对于 (8.4) 中的第二项，

利用引理 8.2 我们得到

#ceq($ E [sum_(t=1)^n I(hat(μ)_i(t−1) + sqrt(2 log f(t)/T_i(t−1)) ≥ μ_1 − ε and A_t = i)]) $)
#ceq($ E [sum_(t=1)^n I(hat(μ)_i(t−1) + sqrt(2 log f(n)/T_i(t−1)) ≥ μ_1 − ε and A_t = i)]) $)
#ceq($ E [sum_(s=1)^n I(hat(μ)_i s + sqrt(2 log f(n)/s) ≥ μ_1 − ε)]) $)
#ceq($ E [sum_(s=1)^n I(hat(μ)_i s − μ_i + sqrt(2 log f(n)/s) ≥ Δ_i − ε)]) $)
#ceq($ ≤ 1 + (2/(Δ_i − ε)^2) (sqrt(2 log f(n)) + π log f(n) + 1) $)

定理的第一部分由将前两个显示的结果代入式 (8.4) 得到。定理的第二部分由取 $ε = log^(−1/4)(n)$ 并令 $n$ 趋于无穷得到。

#heading(level: 2)[注记]

#noteitem("1", [常数的改进来自于将置信区间略微缩小，这是通过更仔细的分析所可能的。主要技巧在于观察到我们无需证明以高概率 $hat(μ)_1s ≥ μ_1$ 对所有 $s$ 成立，而只需证明对小的 $ε$，以高概率 $hat(μ)_1s ≥ μ_1 − ε$。])

#noteitem("2", [$f(t) = 1 + t log^2(t)$ 的选择看起来相当奇怪。如果付出稍多一些的计算量，我们可以选择 $f(t) = t log_α(t)$，其中 $α > 0$ 任意。如果实际奖励是高斯的，那么更仔细的集中性分析允许选择 $f(t) = t$，甚至某些增长略慢的函数 [Katehakis 与 Robbins, 1995, Lattimore, 2016a, Garivier 等, 2016b]。])

#noteitem("3", [渐近遗憾通常是有限时间性能的标志。然而，读者应当谨慎。被渐近分析掩盖的低阶项在所有实际情形下都可能起主导作用。])

#heading(level: 2)[文献注记]

Lai 与 Robbins [1985] 设计了使式 (8.2) 成立的策略。他们还证明了一个下界，表明对于任何问题，没有任何‘合理’的策略能够改进该界，这里‘合理’的含义是：它们在所有问题上都遭受次多项式遗憾（参见第 IV 部分）。Lai 与 Robbins [1985] 提出的策略基于置信上界，但并不是 UCB 的变体。这里所呈现策略的变体的渐近行为首先由 Lai [1987] 给出，

Katehakis 和 Robbins [1995] 与 Agrawal [1995]。这些文章都没有给出与此处呈现的结果同样风格的有限时间界。当奖励分布属于指数族时，Cappé 等 [2013] 给出了具有与此处相同风格的渐近界与有限时间界。如今存在大量渐近最优策略，适用于广泛的设定。Burnetas 和 Katehakis [1996] 研究了一般情形，并给出了 UCB 某一版本渐近最优的条件。Honda 和 Takemura [2010, 2011] 分析了一种称为 DMED 的算法，证明了在支撑集有界或半有界的噪声模型下其渐近最优性。Kaufmann 等 [2012b] 证明了在奖励为 伯努利 时汤普森采样的渐近最优性（见第 36 章），该结果由 Korda 等 [2013] 推广到单参数指数族。Kaufmann [2018] 证明了单参数指数族下 BayesUCB 算法类的渐近最优性。Ménard 和 Garivier [2017] 证明了指数族的渐近最优性与极小极大最优性（详见第 9 章）。

#heading(level: 2)[习⁠题]

#exer("8.1", [在证明定理 8.1 的结尾处完成所需的代数运算。具体而言，证明如下：
#ceq($ sum_(t=1)^n (1/f(t)) (sum_(s=1)^n exp(-s epsilon^2/2))^5 <= 2 epsilon^(-10) $)
其中 $f(t) = 1 + t log_2 (t)$。

提示 首先用几何级数界定 $F = sum_(s=1)^n exp(-s epsilon^2/2)$。然后证明对任意 $a > 0$ 有 $exp(-a)/(1 - exp(-a)) <= 1/a$，并推出 $F <= 2/epsilon^2$。最后，利用 $1/f(t) <= 1/(t log(t)^2)$ 界定 $sum_(t=1)^n 1/f(t)$，并用积分界定一个级数。])

#exer("8.2", [（一臂赌博机）考虑一臂赌博机问题：$E = \{N(mu_1, 1) : mu_1 in RR\} x x \{N(0, 1)\}$。设 $nu = (P_1, P_2) in E$ 且 $P_1$ 的均值为 $mu_1 = 1$。求 $lim sup _(n -> infinity) (R_n (pi, nu))/(log(n))$，其中 $pi$ 是算法 6 的策略。])

#exer("8.3", [（一臂赌博机（ii））考虑习⁠题 8.2 的设定，并通过下式定义一个策略：
#eqn("(8.5)", $ A_t = cases(1 & "if" quad hat(mu)_1(t-1) + sqrt((2 log f(t))/(T_1(t-1))) >= 0, 2 & "otherwise.") $)
])

设 $nu = (P_1, P_2)$，其中 $P_1 = N(mu_1, 1)$ 且 $P_2 = N(0, 1)$。证明对于修改后的策略，
#ceq($ lim sup_(n -> infinity) R n(nu)/log(n) <= cases(0 & "若" mu_1 >= 0, -2/mu_1 & "若" mu_1 < 0) $)
提示：遵循 UCB 的分析，但务必使用第二臂的指标始终为零这一事实，仔细改编证明。

#remark[以上习⁠题中提出的策略基于如下思想：乐观被用来克服对臂的质量估计的不确定性，但对于单臂赌博机，第二臂的均值事先就已知。]

#exer("8.4", [单臂赌博机（iii)）
(a) 实现单臂赌博机问题的模拟器以及两个算法：UCB 和习⁠题 8.3 中分析的修改版。
(b) 用你的模拟器为 $n = 1000$ 且 $mu_1 in [-1, 1]$ 的时域估计每个算法的期望遗憾。
(c) 用 $mu_1$ 作为 x 轴，估计的期望遗憾作为 y 轴绘制结果。别忘了给坐标轴标注，并包含误差棒和图例。
(d) 解释结果。曲线之所以呈现现在这种形状，是为什么？
(e) 在你的图中，对于每个算法，在 $mu_1$ 的哪些取值处最坏情况期望遗憾发生？每个算法的最坏情况期望遗憾是多少？])

#exer("8.5", [不同的次高斯常数]) [已知 $sigma^2 in [0, infinity)^k$，且奖励为 $X_t ~ N(mu_(A_t), sigma_(A_t)^2)$。设计一个（依赖于 $sigma^2$ 的）算法，使其渐近遗憾为
  #ceq($ lim sup_(n -> infinity) R n/log(n) = sum_(i: delta_i > 0) (2 sigma_i^2)/(delta_i) $)
]
