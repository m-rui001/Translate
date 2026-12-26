#import "../style.typ": *
#chapter(25)[随机线性赌博机的渐近下界]

#heading(level: 2)[固定动作集的渐近下界]

上一章的下界是通过分析特定动作集和/或未知参数上的约束的最坏情形得到的。在本章中，我们关注渐近行为，并旨在理解动作集对遗憾的影响。我们首先给出一个下界，并论证该下界可以被达到。最后，我们论证乐观算法（以及 汤普森采样）的表现可以比非乐观算法所能达到的要差任意多。

我们假设 $A subset.eq RR^d$ 是有限集，且 $|A| = k$，奖励为 $X_t = ⟨A_t, theta⟩ + η_t$，其中 $theta ∈ RR^d$，$(η_t)_(t=1)^(∞)$ 是一列独立的标准高斯随机变量。当然，该设定下策略的遗憾为

#ceq($ R_n(A, theta) = EE_theta[sum_(t=1)^n Delta_(A_t)]), quad Delta_a = max_(a^0 ∈ A) ⟨a^0 - a, theta⟩ $)

其中为可读性省略了对策略的依赖，而 $EE_theta[dot]$ 是相对于由策略与由 $theta$ 确定的线性赌博机相互作用所诱导的结果测度的期望。与经典有限臂情形下的渐近下界（第 16 章）类似，本章的结果仅对一致策略加以证明。回忆一下：一致策略是指在某个赌博机类 $cal(E)$ 中，对该类中的任意赌博机都具有次多项式遗憾的策略。这里这意味着

#eqn("(25.1)", $ R_n(A, theta) = o(n^p) quad " for all " p > 0 " and " theta ∈ RR^d $)

本章的主要目标是证明关于任意一致策略行为的如下定理，并讨论其含义。

#thm("25.1")[假设 $A subset.eq RR^d$ 是有限集且张成 $RR^d$，并且某个策略是一致的（满足式 (25.1)）。对任意这样的参数 $theta ∈ RR^d$，使得存在唯一的最优动作，并令 $overline(G)_n = EE_theta sum_(t=1)^n A_t A_t^⊺$，则 $overline(G)_n ≻ 0$。]

$liminf_(n -> infinity) frac(lambda_(min)(overline(G)_n), log(n)) > 0$。此外，对任意 $a in A$，都成立

#ceq($ limsup_(n -> infinity) log(n)  ||a||_(overline(G)_n^(-1))^(2) <= frac(Delta_a^(2), 2) $)

该读者应当认识到 $||a||_(overline(G)_n^(-1))^(2)$ 是最小二乘估计量置信区间宽度中的关键项（第 20 章）。这相当直观。定理在说，任何一致性算法必须通过统计上证明所有次优臂确实都是次优的，即使置信区间的大小小于次优间隙。在对本结果给出证明之前，我们先给出一个刻画任何一致性策略所必须承受的渐近遗憾的推论。

#cor("25.2")[设 $A subset RR^(d)$ 为有限集且张成 $RR^(d)$，$theta in RR^(d)$ 满足存在唯一最优动作，则对任何一致性策略，

#ceq($ liminf_(n -> infinity) frac(R_n(A, theta), log(n)) >= c(A, theta) $)

其中 $c(A, theta)$ 定义为

#ceq($ c(A, theta) = inf_(alpha in [0, infinity)^(A)) sum_(a in A) alpha(a) Delta_a, $)

满足：对所有满足 $Delta_a > 0$ 的 $a in A$，

#ceq($ ||a||_(H_(alpha)^(-1))^(2) <= frac(Delta_a^(2), 2), $)

且

#ceq($ H_(alpha) = sum_(a in A) alpha(a)  a a^(top), $)]

该下界由一个不加证明的匹配上界所补充。

#thm("25.3")[设 $A subset RR^(d)$ 为有限集且张成 $RR^(d)$。则存在一个策略，使得

#ceq($ limsup_(n -> infinity) frac(R_n(A, theta), log(n)) <= c(A, theta), $)

其中 $c(A, theta)$ 与推论 25.2 中定义的一致。]

证明定理 25.1。第一部分的证明从略（细节见下方参考文献）。它沿着与后文类似的思路，本质上是：如果 $G_n$ 在每一个方向上都不够大，则某个替代参数无法得到充分识别。令 $a^(*) = op("argmax")_(a in A) ⟨ a, theta ⟩$ 为最优动作，它被假设为唯一的。令 $theta_0 in RR^(d)$ 为稍后再选择的替代参数，令 $P$ 与 $P_0$ 分别为由该策略与由 $theta$ 和 $theta_0$ 确定的赌博机之间的交互所诱导的、关于结果序列 $A_1, X_1, dots, A_n, X_n$ 的测度。令 $E[dot]$ 与 $E_0[dot]$ 分别为 $P$ 与 $P_0$ 的期望算子。由定理 14.2 与引理 15.1，

对任意事件 $E$，

#eqn("(25.2)", $ P(E) + P_0(E^c) &>= 1/2 exp(-D(P, P_0)) \
  &= 1/2 exp(-EE[1/2 sum_(t=1)^n ⟨A_t, theta - theta_0⟩^2]) \
  &= 1/2 exp(-1/2 norm(theta - theta_0, overline(G)_n)^2) $)

一个简单的重排给出

#ceq($ 1/2 norm(theta - theta_0, overline(G)_n)^2 >= log (1 / (2 P(E) + 2 P_0(E^c))) $)

现在我们遵循通常的计划，选择 $theta_0$ 接近 $theta$，但使 $theta_0$ 所确定的赌博机中的最优动作不是 $a^*$。令 $Delta_(min) = min \{Delta_a : a in A, Delta_a > 0\}$，$epsilon in (0, Delta_(min))$，并令 $H$ 为待定的正定矩阵，满足 $norm(a - a^*, H)^2 > 0$。然后定义

#ceq($ theta_0 = theta + ((Delta_a + epsilon) / norm(a - a^*, H)^2) H (a - a^*), $)

其选择使得

#ceq($ ⟨a - a^*, theta_0⟩ = ⟨a - a^*, theta⟩ + Delta_a + epsilon = epsilon. $)

这表明 $a^*$ 在赌博机 $theta_0$ 中是 $epsilon$-次优的。我们缩写 $R_n = R_n(A, theta)$ 与 $R_(n_0) = R_n(A, theta_0)$。于是

#ceq($ R_n = EE[sum_(a in A) T_a(n) Delta_a] >= (n Delta_(min))/2 P(T_(a^*)(n) < n/2) >= (n epsilon)/2 P(T_(a^*)(n) < n/2), $)

其中 $T_a(n) = sum_(t=1)^n 1\{A_t = a\}$。同理，$a$ 在赌博机 $theta_0$ 中是 $epsilon$-次优的，因此

#ceq($ R_(n_0) >= (n epsilon)/2 P_0(T_(a^*)(n) >= n/2). $)

因此，

#eqn("(25.3)", $ P(T_(a^*)(n) < n/2) + P_0(T_(a^*)(n) >= n/2) <= 2 (R_n + R_(n_0)) / (n epsilon). $)

注意这对任意满足 $norm(a - a^*, H) > 0$ 的 $H$ 的选择都成立。逻辑上的下一步是选择 $H$（这决定了 $theta_0$），使式 (25.2) 尽可能大。主要困难在于这依赖于 $n$，因此我们改为选择 $H$，使得该量在无穷多个 $n$ 上足够大。我们先只做一些重排：

#ceq($ 1/2 norm(theta - theta_0, overline(G)_n)^2 = ((Delta_a + epsilon)^2 / 2) dot (norm(a - a^*, H)^2 overline(G)_n H) / norm(a - a^*, H)^4 = ((Delta_a + epsilon)^2) / (2 norm(a - a^*, overline(G)_n^(-1))^2) rho_n(H), $)

其中我们引入了

#ceq($ rho_n(H) = (norm(a - a^*, overline(G)_n^(-1))^2 norm(a - a^*, H overline(G)_n H)^2) / norm(a - a^*, H)^4. $)

因此，令 $E$ 为事件 $T_(a^*)(n) < n/2$，并使用 (25.3) 与 (25.2)，我们得到

#ceq($ ( (Delta_a + epsilon)^2 / (2 k a - a* k^2_(overline(G)_n^(-1)) ) ) rho_n (H) >= log ( n epsilon / (4 R_n + 4 R_n^0 ) ) $)

经过重新排列，得到

#ceq($ ( (Delta_a + epsilon)^2 rho_n (H) ) / ( 2 log(n) k a - a* k^2_(overline(G)_n^(-1)) ) >= 1 - log((4 R_n + 4 R_n^0) / epsilon) / log(n) $)

一致性的定义意味着 $R_n$ 与 $R_n^0$ 都是次多项式的，这推出前式中的第二项对于大的 $n$ 趋于零，因此令 $epsilon$ 趋于零，

#eqn("(25.4)", $ lim inf_(n -> infinity) ( rho_n (H) dot 2 Delta_a^2 ) / ( log(n) k a - a* k^2_(overline(G)_n^(-1)) ) >= 2 $)

我们用反证法完成该结果。假设

#eqn("(25.5)", $ lim sup_(n -> infinity) log(n) k a - a* k^2_(overline(G)_n^(-1)) > Delta_a^2 / 2 $)

则存在一个 $epsilon > 0$ 与无穷集合 $S subset.eq NN$，使得

#ceq($ log(n) k a - a* k^2_(overline(G)_n^(-1)) >= (Delta_a + epsilon)^2 / 2 quad "for" "all" quad n in S. $)

因此，由 (25.4)，$lim inf_(n in S) rho_n (H) > 1$。我们现在令 $H$ 为序列 $(overline(G)_n^(-1) / k overline(G)_n k)_(n in S)$ 的一个聚点，其中 $k overline(G)_n k$ 是矩阵 $overline(G)_n$ 的谱范数。这样的点必然存在，因为该序列中的矩阵由定义满足单位谱范数，且此类矩阵的集合是紧的。我们令 $S' subset.eq S$ 为一个子集，使得 $overline(G)_n^(-1) / k overline(G)_n k$ 在 $n in S'$ 时收敛到 $H$。我们现在检查 $k a - a* k_H > 0$：

#ceq($ k a - a* k^2_H = lim_(n in S') ( k a - a* k^2_(overline(G)_n^(-1)) ) / k overline(G)_n^(-1) k > 0 $)

其中最后一个不等式由 (25.5) 中的假设和定理的第一部分得出。因此，

#ceq($ 1 < lim inf_(n in S') rho_n (H) <= lim inf_(n in S') ( k a - a* k^2_(overline(G)_n^(-1)) k a - a* k^2_H overline(G)_n H ) / ( k a - a* k^4_H ) = 1 $)

这是矛盾的，故 (25.5) 不成立。于是，

#ceq($ lim sup_(n -> infinity) log(n) k a - a* k^2_(overline(G)_n^(-1)) <= Delta_a^2 / 2 $)

证明推论留给读者作为习⁠题。不过，本质上，任何一致的算法都必须选择其动作，使得期望下

#ceq($ k a - a* k^2_(overline(G)_n^(-1)) <= (1 + o(1)) Delta_a^2 / (2 log(n)) $)

现在，由于 $a^*$ 通常会被线性地选中，对于次优的 $a$，常常可以轻易证明 $lim_(n→∞) (||a-a^*||_(overline(G)_n^(-1)))/(||a||_(overline(G)_n^(-1))) → 1$。这给算法的动作带来了所需的约束，相关推论中的优化问题就是通过在该约束下最小化遗憾得到的。

#heading(level: 2)[乐观主义的阴云]

该定理及其推论对基于“在不确定性面前乐观”原则的策略具有令人不安的含义，因为它们永远不可能是渐近最优的。原因在于，这些策略不会选择它们已经积累了足够统计信息以证明其次优的动作；但在线性情形下，当这些动作对其他统计信息尚不那么明确的动作非常有信息量时，执行这些动作可能是值得的。正如我们将看到的，在最简单的情形——即各臂之间存在信息共享时——出现了一个有问题的例子。具体来说，当维度 $d = 2$、臂数 $k = 3$ 时。

令 $A = \{a_1, a_2, a_3\}$，其中 $a_1 = e_1$，$a_2 = e_2$，$a_3 = (1 - ε, γ ε)$，且 $γ ≥ 1$、$ε > 0$ 很小。令 $θ = (1, 0)$，从而最优动作为 $a^* = a_1$，且 $Δ_(a_2) = 1$，$Δ_(a_3) = ε$。若 $ε$ 非常小，则 $a_1$ 与 $a_3$ 指向几乎相同的方向，因此只选择这些臂并不提供足够信息，以便迅速学习 $a_1$ 与 $a_3$ 中哪一个是最优的。另一方面，$a_2$ 与 $a_1 - a_3$ 指向非常不同的方向，这意味着选择 $a_2$ 能够让学习者迅速确定事实上 $a_1$ 是最优的。现在我们说明定理与推论如何展示这一点。首先我们计算推论 25.2 中优化问题的最优解。回想一下，我们试图最小化

#ceq($ sum_(a ∈ A) α(a) Δ_a    "subject ->"    ||a||^2_(H(α)^(-1)) ≤ (Δ_a^2)/2    "for all"    a ∈ A    "with"    Δ_a > 0,    H(α) = sum_(a ∈ A) α(a) a a^> $)

其中 $H(α) = sum_(a ∈ A) α(a) a a^>$。显然我们应令 $α(a_1)$ 任意大，随后计算显示

#ceq($ lim_(α(a_1)→∞) H(α)^(-1) = mat((0, 0), (0, 1/(α(a_3) ε^2 γ^2 + α(a_2)))) $)

这些约束意味着  
#ceq($ lim_(alpha(a_1) -> infinity) k a_2 k_(H(alpha)^(-1))^2 <= 1/2 $)  
#ceq($ lim_(alpha(a_1) -> infinity) k a_3 k_(H(alpha)^(-1))^2 <= epsilon^2/2 $)  

给定 $gamma >= 1$，这化为约束 $alpha(a_3) epsilon^2 + alpha(a_2) >= 2 gamma^2$。由于我们正在最小化 $alpha(a_2) + epsilon alpha(a_3)$，可很容易看出在 $2 gamma^2 <= 2/epsilon$ 的条件下，$alpha(a_2) = 2 gamma^2$ 且 $alpha(a_3) = 0$。因此，只要 $epsilon$ 相对 $gamma$ 足够小，遗憾的最优速率就是 $c(A, theta) = 2 gamma^2$，从而由定理 25.3 可知存在一个策略，使  
#ceq($ lim sup_(n -> infinity) frac(R_n(A, theta), log(n)) = 2 gamma^2 $)  
现在我们论证：对于充分大的 $gamma$ 和任意小的 $epsilon$，任何一致的乐观算法的遗憾至少为  
#ceq($ lim sup_(n -> infinity) frac(R_n(A, theta), log(n)) = Omega(1/epsilon) $)  
也就是说，它可以任意差于最优速率！那么这是为什么呢？回忆乐观算法选择  
#ceq($ A_t = op("argmax")_(a in A) max_(tilde(theta) in C_t) <a, tilde(theta)> $)  
其中 $C_t subset RR^d$ 是一个置信集，我们假设其以高概率包含真实的 $theta$。至此，这并未大大限制我们所说的乐观算法所属的类别。现在我们假设存在一个常数 $c > 0$，使得  
#ceq($ C_t subset \{ tilde(theta) : k hat(theta)_t - tilde(theta) k_(V_t) <= c sqrt(log(n)) \} $)  
其中 $V_t = sum_(s = 1)^t A_s A_s^T$。因此现在我们进一步询问，乐观算法在上文所述的例子中选取动作 $a_2 = e_2$ 的频率可能为何。由于我们假设 $theta in C_t$ 以高概率成立，故有  
#ceq($ max_(tilde(theta) in C_t) <a_1, tilde(theta)> >= 1 $)  
另一方面，如果 $T_(a_2)(t - 1) > 4 c^2 log(n)$，则  
#ceq($ max_(tilde(theta) in C_t) <a_2, tilde(theta)> = max_(tilde(theta) in C_t) <a_2, tilde(theta) - theta> <= 2 c k a_2 k_(V_t^(-1)) sqrt(log(n)) <= 2 c sqrt(frac(log(n), T_(a_2)(t - 1))) < 1 $)  
这意味着 $a_2$ 不会被选中超过 $1 + 4 c^2 log(n)$ 次。因此如果 $gamma = Omega(c^2)$，则乐观算法选中 $a_2$ 的频率不够高，并且一个简单计算表明它至少要选中 $a_3$ 不少于 $Omega(log(n)/epsilon^2)$ 次。

并遭受遗憾 $Omega(log(n)/epsilon)$。其要点在于，乐观算法不会选择统计上次优的动作，但对于线性赌博机而言，为了获取关于其他动作的信息，更常地选择这些动作可能是最优的。

本结论推广到结构化赌博机问题，其中选择一个动作可以让你获得关于其他动作奖励的信息。在这类模型中，乐观原则通常能提供基本的保证，但可能无法最优地利用问题的结构。

#heading(level: 2)[备注]

#noteitem("1", [已知与定理 25.3 中的下界匹配的所有算法，都基于（或受启发于）求解定义 $c(A, theta)$ 的优化问题，其中使用估计值 $theta$。不幸的是，这些算法在有限时间内并不特别实用。据我们所知，它们没有任何一个在极小极大意义上是近最优的。为线性赌博机构造一个实用的渐近最优算法，是一个令人着迷的开放问题。])
#noteitem("2", [在第 36 章中，我们将介绍随机化贝叶斯算法——即用于有限臂和线性赌博机的 汤普森采样算法。虽然 汤普森采样通常经验上优于 UCB，但它并不能克服这里描述的问题。])

#heading(level: 2)[文献注记]

本章的定理均出自作者之手：Lattimore 与 Szepesvári [2017]。第 25.2 节中的例子最初出现在 Soare 等人 [2014] 的论文中，该论文处理线性赌博机的最佳臂识别问题（关于最佳臂识别的介绍，见第 33 章）。与下界匹配的基于优化的算法由 Lattimore 与 Szepesvári [2017]、Ok 等人 [2018]、Combes 等人 [2017] 和 Hao 等人 [2020] 提出，其中后者还处理了具有有限多个上下文的上下文情形。

#heading(level: 2)[习⁠题]

#exer("25.1", [证明推论 25.2。])

#exer("25.2", [证明定理 25.1 的第一部分。])

#exer("25.3", [给出动作集 $A$、参数向量 $theta in RR^d$ 和向量 $a in RR^d$ 的例子，使得：(a) $c(A union \{a\}, theta) > c(A, theta)$；(b) $c(A union \{a\}, theta) < c(A, theta)$。])
