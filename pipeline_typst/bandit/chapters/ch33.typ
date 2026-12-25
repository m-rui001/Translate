#import "../style.typ": *
#chapter(33)[纯探索]

迄今为止提出的所有策略都旨在最大化累积奖励。因此，策略必须仔细平衡探索与利用。但如果探索不产生任何代价，会怎样呢？以研究者拥有 $k$ 种新药的配置、并在 $n$ 只老鼠上实验的预算为例。研究者希望找到最有希望的药物配置用于随后的人类试验，而不关心老鼠的结果。此类问题被称为*纯探索*问题。虽然它与累积遗憾情形存在相似之处，但也有差异。本章概述各类纯探索问题，并描述基本算法思想。

#fig("33.1", [老鼠从实验中永远获益不到。], [#figph("33.1")])

#heading(level: 2)[简单遗憾]

设 $nu$ 为 $k$ 臂随机赌博机，$pi = (pi_t)_(t = 1)^(n + 1)$ 为一策略。在纯探索情形下，衡量策略性能的一种方式是*简单遗憾*：

#ceq($ R_"simple"^n (pi, nu) = EE_(nu, pi) [Delta_(A_(n + 1)) (nu)] $)

第 $n + 1$ 回合所选的动作具有特殊作用。在老鼠的例子中，它代表实验结束时推荐进一步调查的配置。我们首先分析均匀探索（UE）策略：它在前 $n$ 轮确定性地探索每个臂，并在第 $n + 1$ 轮推荐经验最优臂。其伪代码见算法 20。

#thm("33.1")[设 $pi$ 为算法 20 的策略，$nu in cal(E)_"SG"^k (1)$ 为 $1$-次高斯赌博机。则对所有 $n >= k$，
#ceq($ R_"simple"^n (pi, nu) <= min_(Delta >= 0) [ Delta + sum_(i : Delta_i (nu) > Delta) Delta_i (nu) exp( - (n / (4 k)) Delta_i (nu)^2 ) ] $)，成立。]

#algo("20", [均匀探索], [
#algoline("1:")[*for* $t = 1, dots, n$ *do*]
#algoline("2:")[　选择 $A_t = 1 + (t mod k)$]
#algoline("3:")[*end for*]
#algoline("4:")[选择 $A_(n+1) = op("argmax")_(i in [k]) hat(mu)_i (n)$]
])

#proof[
令 $Delta_i = Delta_i (nu)$ 且 $P = P_(nu pi)$。不失一般性，假设 $Delta_1 = 0$，并取某个次优臂 $i$ 使 $Delta_i > Delta$。注意到 $A_(n+1) = i$ 蕴含 $hat(mu)_i (n) >= hat(mu)_1 (n)$。臂 $i$ 的抽取次数 $T_i (n)$ 是确定性的，且 $T_i(n) >= floor(n / k)$，因此由定理 5.3 与引理 5.4，
#eqn("(33.1)", $ P (hat(mu)_i (n) >= hat(mu)_1 (n)) = P (hat(mu)_i (n) - hat(mu)_1 (n) >= 0) <= exp (- floor(n / k) Delta_i^2 / 4 ) $)
简单遗憾的定义给出
#ceq($ R_"simple"^n (pi, nu) = sum_(i=1)^k Delta_i P (A_(n+1) = i) <= Delta + sum_(i : Delta_i > Delta) Delta_i P (A_(n+1) = i) $)
通过代入式 (33.1) 并对所有 $Delta >= 0$ 取最小值，即完成证明。
]

定理突出了简单遗憾与累积遗憾之间的一些重要区别。若 $nu$ 固定且 $n$ 趋于无穷，则简单遗憾以指数速度收敛到零。另一方面，若 $n$ 固定且 $nu$ 被允许变化，则我们处于最坏情况情形。定理 33.1 可用于在该情形下通过选择 $Delta = 2 sqrt((k log(k))/(n))$ 推导出上界，经短暂的代数运算可知，对于 $n >= k$，存在一个普适常数 $C > 0$，使得
#eqn("(33.2)", $ R_"simple"^n (U E, nu) <= C sqrt(k log(k)/n) quad "for all" quad nu in cal(E)_k^"SG" (1) $)
在习⁠题 33.1 中，我们要求你使用第 15 章的技巧证明：对所有策略，存在一个赌博机 $nu in cal(E)_k^N (1)$，使得 $R_"simple"^n (pi, nu) >= C sqrt(k/n)$，其中 $C > 0$ 是某个普适常数。事实上，式 (33.2) 中对 $k$ 的对数依赖对均匀探索是紧的（习⁠题 33.2），但存在另一种策略使简单遗憾达到上述下界，仅差常数因子。实现这一点有多种方法，但最直接的方法是通过从旨在最小化累积遗憾的算法进行约化得到。

#prop("33.2")[
设 $pi = (pi_t)_(t=1)^n$ 为一策略，并定义
#ceq($ pi_(n+1) (i | a_1, x_1, dots, a_n, x_n) = 1/n sum_(t=1)^n 1 \{a_t = i\} $)。
则 $(pi_t)_(t=1)^(n+1)$ 的简单遗憾满足
#ceq($ R_"simple"^n ((pi_t)_(t=1)^(n+1), nu) = (R_n (pi, nu))/n $)，
其中 $R_n (pi, nu)$ 是策略 $pi = (pi_t)_(t=1)^n$ 在赌博机 $nu$ 上的累积遗憾。
]

#proof[
由遗憾分解恒等式 (4.5)，
#ceq($ R_n (pi, nu) = n EE [ sum_(i=1)^k Delta_i (T_i (n))/n ] = n EE [ Delta_(A_(n+1)) ] = n R_"simple"^n ((pi_t)_(t=1)^(n+1), nu) $)，
其中第一次等号由累积遗憾的定义给出，第三次等号由 $pi_(n+1)$ 的定义给出，最后一次等号由简单遗憾的定义给出。
]

由前述命题可直接得出一个推论：$k$ 臂赌博机上的极小极大简单遗憾为 $O (sqrt(k/n))$ 阶。

#cor("33.3")[
存在一个常数 $0 < C$，使得对所有 $n, k >= 1$，
#ceq($ op("inf")_pi op("sup")_(nu in cal(E)_k^"SG" (1) : Delta (nu) in [0, 1]^k) R_n^"simple" (pi, nu) <= C sqrt(k / n) $)。
]
#proof[
将前述结果与定理 9.1 结合即可。
]

命题 33.2 使我们产生了这样的希望：为最小化累积遗憾而设计的策略，其简单遗憾也可能表现良好。事实上，这在最坏情况意义下是成立的，这得到了习⁠题 33.1 和命题 33.2 的证实。然而，当用于“简单”实例时，为最小化累积遗憾而设计的策略是浪费的。这是因为这些策略花费大部分时间玩最优臂，并且只把次优臂玩到最低限度，以确保它们不成为最优臂。在纯探索中，这导致了一种高度次优的策略，其简单遗憾渐近为多项式，而根据定理 33.1，简单遗憾应当以指数速度下降。关于累积遗憾最小化算法的次优性，以及指向文献的指针，请见本章末注记 2 的更多细节。

#heading(level: 2)[固定置信度下的最佳臂识别]

最佳臂识别是纯探索的一种变体，在该变体中，学习者仅因识别出恰好最优的臂而获奖。最佳臂识别有两种变体。在本节中，我们考虑固定置信度情形：学习者被给定一个置信度 $delta in (0, 1)$，并应尽可能少地使用样本，输出一个以至少 $1 - delta$ 的概率是最优的臂。在另一种变体中，学习者必须在 $n$ 轮之后做出决策，目标是最小化选择次优臂的概率。我们将在下一节处理这一替代情形。

在固定置信度下，学习者仍照常选择策略 $pi = (pi_t)_(t=1)^infinity$。不过，回合数不预先固定：学习者选择一个相对于滤子 $cal(F) = (F_t)_(t=0)^infinity$ 适应的停时 $tau$，其中 $F_t = sigma(A_1, X_1, dots, A_t, X_t)$。学习者还选择一个取值于 $[k]$ 的 $F_tau$-可测随机变量 $psi$。停时表示学习者停止的时刻，而 $psi in [k]$ 是推荐的动作；由可测性假设，它仅依赖于 $(A_1, X_1, dots, A_tau, X_tau)$。根据我们关于停时的定义（见定义 3.6），$tau = infinity$ 是可能的，这仅意味着学习者永远无法作出停止的决定。当然，学习者表现出这种行为将不会受到鼓励！函数 $psi$ 称为选择规则。

#defn("33.4")[三元组 $(pi, tau, psi)$ 在置信水平 $delta in (0, 1)$ 下对环境类 $cal(E)$ 是可靠的，若对所有 $nu in cal(E)$，
#eqn("(33.3)", $ P_(nu, pi)(tau < infinity and Delta_psi(nu) > 0) <= delta $)。]

固定置信度最佳臂识别的目标，是找到一个可靠的学习者，使得 $E_(nu, pi)[tau]$ 在环境 $nu in cal(E)$ 上被最小化。由于这是一个多目标准则，单独存在某个最优学习者事先并无理由相信。然而，学习者必须满足式 (33.3) 的条件，恰好扮演着第 16 章渐近下界中一致性假设的角色，从而允许一种实例依赖的渐近最优性意义。有限时域下的情形更为复杂，如注记 7 所述。

#remark[若 $cal(E)$ 足够丰富，且 $nu$ 有多个最优臂，则没有任何可靠的学习者能以正概率在有限时间内停止。原因在于，无法拒绝“一个最优臂比另一个稍微更好”的假设。你将在习⁠题 33.10 中研究这一点。还要注意，在我们的定义中，$1_(\{tau = t\})$ 是 $A_1, X_1, dots, A_t, X_t$ 的确定性函数。若允许 $tau$ 或 $psi$ 还依赖于某种外生随机源，随后的所有结论都不会改变。]

#heading(level: 3)[下界]

我们从下界开始，它作为随后上界的目标。设 $cal(E)$ 为一组任意的 $k$ 臂随机赌博机环境，并对 $nu in cal(E)$ 定义
#ceq($ i^*(nu) = op("argmax")_(i in [k]) mu_i(nu) quad "and" quad cal(E)_"alt"(nu) = \{nu' in cal(E) : i^*(nu') inter i^*(nu) = emptyset\} , $)
即 $cal(E)$ 中与 $nu$ 具有不同最优臂的赌博机构成的集合。

#thm("33.5")[设 $(pi, tau, psi)$ 对置信水平 $delta in (0, 1)$ 对 $cal(E)$ 是可靠的，并令 $nu in cal(E)$。则 $E_(nu pi) [tau] >= c^*(nu) log (1/(4 delta))$，其中
#eqn("(33.4)", $ c^*(nu)^(-1) = sup_(alpha in cal(P)_(k-1)) inf_(nu' in cal(E)_"alt"(nu)) sum_(i=1)^k alpha_i D(nu_i, nu_i') $)
当 $c^*(nu)^(-1) = 0$ 时，$c^*(nu) = infinity$。]
#proof[第一个结果在 $E_(nu pi) [tau] = infinity$ 时显然成立。其余情况下，设 $E_(nu pi) [tau] < infinity$，这蕴含 $P_(nu pi) (tau = infinity) = 0$。接着任取 $nu' in cal(E)_"alt"(nu)$，并定义事件 $E = \{tau < infinity "且" psi in.not i^*(nu')\} in F_tau$。于是，
#eqn("(33.5)", $ 2 delta >= P_(nu pi)(E^c) + P_(nu' pi)(E) >= 1/2 exp( - sum_(i=1)^k E_(nu pi) [T_i(tau)] D(nu_i, nu_i') ) $)
其中第一不等式来自可靠性的定义，最后一个不等式来自 Bretagnolle–Huber 不等式（定理 14.2）以及引理 15.1 的停时版本（见习⁠题 15.7）。第二不等式成立，因为 $P_(nu pi)(tau = infinity) = 0$ 且 $i^*(nu) inter i^*(nu') = emptyset$，并且
#ceq($ E^c = \{tau = infinity\} union \{tau < infinity "且" psi in i^*(nu')\} subset.eq \{tau = infinity\} union \{tau < infinity "且" psi in.not i^*(nu)\} . $)
整理式 (33.5) 得到
#eqn("(33.6)", $ sum_(i=1)^k E_(nu pi) [T_i(tau)] D(nu_i, nu_i') >= log (1/(4 delta)) $)，
这蕴含 $E_(nu pi) [tau] > 0$。利用这一点、$c^*(nu)$ 的定义以及式 (33.6)，
#eqn("(33.7)", $ (E_(nu pi) [tau])/c^*(nu) &= E_(nu pi) [tau] sup_(alpha in cal(P)_(k-1)) inf_(nu' in cal(E)_"alt"(nu)) sum_(i=1)^k alpha_i D(nu_i, nu_i') \
  &>= E_(nu pi) [tau] inf_(nu' in cal(E)_"alt"(nu)) sum_(i=1)^k (E_(nu pi) [T_i(tau)]) / (E_(nu pi) [tau]) D(nu_i, nu_i') \
  &= inf_(nu' in cal(E)_"alt"(nu)) sum_(i=1)^k E_(nu pi) [T_i(tau)] D(nu_i, nu_i') \
  &>= log (1/(4 delta)) $)
其中最后一个不等式来自式 (33.6)。整理即完成证明。
特别地，当 $c^*(nu)^(-1) = 0$ 时，若假设 $E_(nu pi) [tau] < infinity$，会导致矛盾。]

定理 33.5 并不依赖于 $cal(E)$ 为非结构化。将赌博机设为有限臂的假设也可以通过适当的可测性假设被放松。

一会儿我们将证明，定理 33.5 中的界在 $delta -> 0$ 时，当 $cal(E) = cal(E)_N^k (1)$ 时是渐近最优的，该结果在伯努利赌博机或分布来自指数族的更一般情形下同样成立。在此之前，我们先花一点时间来理解常数 $c^*(nu)$。设 $alpha^*(nu) in cal(P)_(k-1)$ 满足

#ceq($ c^*(nu)^(-1) = inf_(nu' in cal(E)_"alt"(nu)) sum_(i=1)^k alpha_i^*(nu) D(nu_i, nu_i') . $)

关于这个优化问题有几点观察：

(a) 当 $cal(E) = cal(E)_N^k (1)$ 且 $nu in cal(E)$ 具有唯一最优臂时，$alpha^*(nu)$ 的值是唯一的。在非结构化的 $cal(E)$ 中，只要分布来自指数族，唯一性依然成立。

(b) 式 (33.7) 中的不等式在 $E_(nu pi)[T_i(tau)] / E_(nu pi)[tau] = alpha_i^*(nu)$ 时最紧，这表明策略只有在 $delta$ 趋向于零的极限中，按照比例 $alpha_i^*(nu)$ 恰好播放臂 $i$ 的情况下，才能达到下界。

(c) 当 $cal(E) = cal(E)_N^2 (1)$ 且 $nu in cal(E)$ 具有唯一最优臂时，有

#ceq($ c^*(nu)^(-1) = 1/2 sup_(alpha in [0,1]) inf_(nu' in cal(E)_"alt"(nu)) [alpha (mu_1(nu) - mu_1(nu'))^2 + (1 - alpha)(mu_2(nu) - mu_2(nu'))^2 ] $)

#ceq($ = 1/2 sup_(alpha in [0,1]) alpha (1 - alpha) (mu_1(nu) - mu_2(nu))^2 = 1/8 (mu_1(nu) - mu_2(nu))^2 . $)

在这种情况下，我们观察到 $alpha_1^*(nu) = alpha_2^*(nu) = 1/2$。

(d) 设 $sigma^2 in (0, infinity)^k$ 固定，且 $cal(E) = \{ (N(mu_i, sigma_i^2))_(i=1)^k : mu in RR^k \}$。习⁠题 33.4 要求你验证：当 $k = 2$ 时，
#eqn("(33.8)", $ c^*(nu) = (2(sigma_1 + sigma_2)^2)/(Delta_2^2) , $)
这毫不意外地表明，任一臂的方差增大时问题都会变得更难。在习⁠题 33.4 中，你将证明当 $k >= 2$ 时，
#ceq($ (2 sigma_(i^*)^2)/(Delta_min^2) + sum_(i != i^*) (2 sigma_i^2)/(Delta_i^2) <= c^*(nu) <= (2 sigma_(i^*)^2)/(Delta_min^2) + sum_(i != i^*) (2 sigma_i^2)/(Delta_i^2) + 2 sqrt( (2 sigma_(i^*)^2)/(Delta_min^2) sum_(i != i^*) (2 sigma_i^2)/(Delta_i^2) ) , $)
其中 $Delta_min = min_(i != i^*) Delta_i$ 是最小的次优间隙。这一界准确地捕捉了如下直觉：每个次优臂都必须被抽取足够多次，才能与最优臂区分开；而最优臂也必须被观测足够多次，才能与次优臂区分开。当 $k = 2$ 时，这个界小于式 (33.8) 给出的 $c^*(nu)$ 的值，表明在这种情况下仍有改进空间。

#heading(level: 3)[策略、停止/选择规则与上界]

定理 33.5 中的界对许多环境类是渐近紧的。为简便起见，我们只考虑高斯情形。

本节中，我们假设 $cal(E) = cal(E)_N^k(1)$ 是单位方差的 $k$ 臂高斯赌博机（高斯 赌博机s）的集合。

我们需要为该环境构造一个可靠的三元组 $(pi, tau, psi)$，并使 $E_(nu pi)[tau]$ 在 $delta -> 0$ 时与定理 33.5 中的下界匹配。二者都由下界所提供的见解推出。策略应按 $alpha_i^*(nu)$ 的比例选择动作 $i$，而这必须由数据估计。停止规则的动机来自如下观察：式 (33.6) 表明，可靠的停止规则必须满足

#ceq($ sum_(i=1)^k E_(nu pi)[T_i(tau)] D(nu_i, nu_i') >= log(1/(4 delta)) quad "for all" quad nu' in cal(E)_"alt"(nu) . $)

如果该不等式取等，那么我们或许猜测一个合理的停止规则是：首先满足以下条件的那一轮 $t$：

#ceq($ inf_(nu' in cal(E)_"alt"(nu)) sum_(i=1)^k T_i(t) D(nu_i, nu_i') > log(1/delta) . $)

这里有两个问题：(a) $nu$ 未知，因此该表达式无法求值；(b) 我们已将期望抽取次数替换为实际抽取次数。尽管如此，我们仍坚持下去。为处理第一个问题，我们可以尝试将 $nu$ 替换为均值向量为 $hat(mu)(t)$ 的高斯赌博机环境，记为 $hat(nu)(t)$。于是令

#ceq($ Z_t = inf_(nu' in cal(E)_"alt"(hat(nu)(t))) sum_(i=1)^k T_i(t) D(hat(nu)_i(t), nu_i') = 1/2 inf_(mu' in cal(E)_"alt"(hat(mu)(t))) sum_(i=1)^k T_i(t) (hat(mu)_i(t) - mu_i(nu'))^2 $)

我们将证明存在选择 $beta_t(delta) approx log(t/delta)$，使得若 $tau = min\{t : Z_t > beta_t(delta)\}$，则时刻 $tau$ 处的经验最优臂是最佳臂，概率至少为 $1 - delta$。下一步是构造一个使 $tau$ 的期望渐近匹配下界的策略。正如我们前面所论述的那样，如果策略要匹配下界，它应大致按比例 $alpha_i^*(nu)$ 播放臂 $i$。这促使我们用 $hat(alpha)(t) = alpha^*(hat(nu)(t))$ 估计 $alpha^*(nu)$，然后播放使 $t hat(alpha)_i(t) - T_i(t)$ 最大化的臂。若 $hat(alpha)(t)$ 不精确，那么或许收集到的样本不足以让算法改进其估计。为克服这最后一个挑战，策略包含足够的强制探索，以确保最终 $hat(alpha)(t)$ 以高概率收敛到 $alpha^*(nu)$。所有这些思想结合在一起，就得到了 track-and-stop 策略（算法 21）。

#algo("21", [Track-and-stop（跟踪-停止）], [
#algoline("1:")[输入 $delta$ 与 $beta_t(delta)$]
#algoline("2:")[每个臂选择一次，并令 $t = k$]
#algoline("3:")[*while* $Z_t < beta_t(delta)$ *do*]
#algoline("4:")[　若 $op("argmin")_(i in [k]) T_i(t) <= sqrt(t)$，则]
#algoline("5:")[　　选择 $A_(t+1) = op("argmin")_(i in [k]) T_i(t)$]
#algoline("6:")[　否则]
#algoline("7:")[　　选择 $A_(t+1) = op("argmax")_(i in [k]) (t hat(alpha)_i^*(t) - T_i(t))$]
#algoline("8:")[　*end if*]
#algoline("9:")[　观测奖励 $X_(t+1)$，更新统计量并令 $t <- t + 1$]
#algoline("10:")[*end while*]
#algoline("11:")[返回 $psi = i^*(hat(nu)(t))$，$tau = t$]
])

#thm("33.6")[设 $(pi, tau, psi)$ 为 track-and-stop（算法 21）的策略、停时和选择规则。存在某个 $beta_t(delta)$ 的取法，使得 track-and-stop 是可靠的，并且对所有 $nu in cal(E)$ 且 $|i^*(nu)| = 1$ 都有
#ceq($ lim_(delta -> 0) (E_(nu pi)[tau]) / log(1/delta) = c^*(nu) $)
成立。]

#lem("33.7")[令 $f : [k, infinity) -> RR$ 由 $f(x) = exp(k - x) (x/k)^k$ 给出，并令 $beta_t(delta) = k log(t^2 + t) + f^(-1)(delta)$。则对 $tau = min\{t : Z_t >= beta_t(delta)\}$，有
#ceq($ PP(i^*(hat(nu)(tau)) != i^*(nu)) <= delta $)
成立。]

#proof[
注意 $|i^*(hat(nu)(t))| > 1$ 蕴含 $Z_t = 0$。因此当 $tau < infinity$ 时 $|i^*(hat(nu)(tau))| = 1$，选择规则是良定义的。记 $mu = mu(nu)$ 与 $Delta = Delta(nu)$，且不失一般性假设 $Delta_1 = 0$。由 $tau$ 与 $Z_t$ 的定义，
#ceq($ \{nu in cal(E)_"alt"(hat(nu)(tau))\} subset.eq (1/2 sum_(i=1)^k T_i(tau) (hat(mu)_i(tau) - mu_i)^2 >= beta_tau(delta)) . $)
利用 $cal(E)_"alt"(hat(nu)(tau))$ 的定义可得
#ceq($ PP(1 in.not i^*(hat(nu)(tau))) = PP(nu in cal(E)_"alt"(hat(nu)(tau))) <= PP( 1/2 sum_(i=1)^k T_i(tau)(hat(mu)_i(tau) - mu_i)^2 >= beta_tau(delta) ) . $)
然后应用第 33.2.3 节中的引理 33.8 与命题 33.9。
]

由于 $f$ 在 $[k, infinity)$ 上严格递减，且 $f(k) = 1$、$lim_(x -> infinity) f(x) = 0$，因此 $f^(-1)(delta)$ 是良定义的。事实上，$f^(-1)$ 存在用 Lambert $W$ 函数表示的闭式解。由 $f$ 的形式可验证 $lim_(delta -> 0) f^(-1)(delta) / log(1/delta) = 1$，等价地写作 $f^(-1)(delta) = (1 + o(1)) log(1/delta)$。

$beta_t(delta)$ 的一个候选可从证明中提取，并满足 $beta_t(delta) approx 2k log t + log(1/delta)$。通过用迭代对数定律的界替代引理 33.8，可将其改进为约为 $k log log(t) + log(1/delta)$。下面，我们概述定理 33.6 的证明。更完整的梗概见习⁠题 33.6。

*定理 33.6 的证明梗概*：引理 33.7 表明 $(pi, tau)$ 是可靠的。剩下要控制停时的期望。直觉是直接的。随着样本不断收集，我们期望 $hat(alpha)(t) approx alpha^*(nu)$ 且 $hat(mu) approx mu$，并且

#ceq($ Z_t = inf_(tilde(nu) in cal(E)_"alt"(hat(nu)(t))) (sum_(i=1)^k T_i(t)(hat(mu)_i(t) - mu_i(tilde(nu)))^2)/2 approx t inf_(tilde(nu) in cal(E)_"alt"(nu)) (sum_(i=1)^k alpha_i^*(nu)(mu_i(nu) - mu_i(tilde(nu)))^2)/2 = t / c^*(nu) . $)

只要近似足够准确，算法应在

#ceq($ t / c^*(nu) >= beta_t(delta) = (1 + o(1)) log(1/delta) $)

成立后停止，即在 $t >= (1 + o(1)) c^*(nu) log(1/delta)$ 时停止。

#heading(level: 3)[集中]

第一个集中定理来自推论 5.5 和并界。

#lem("33.8")[设 $(X_t)_(t=1)^infinity$ 为均值为 $mu$、单位方差的独立高斯随机变量序列，记 $hat(mu)_n = (1/n) sum_(t=1)^n X_t$。则
#ceq($ PP(exists n in NN^+ : n/2 (hat(mu)_n - mu)^2 >= log(1/delta) + log(n(n + 1))) <= delta . $)]

正如我们早些时候所指出的，$log(n(n + 1))$ 项可以改进为约 $log log(n)$。你可以使用剥离技巧（第 9 章）或混合方法（习⁠题 20.9）来做到这一点。由于 $(X_t)$ 是高斯变量，你也可以使用切线近似和 Bachelier–Lévy 公式（习⁠题 9.4）。

#prop("33.9")[设 $g : NN -> RR$ 为递增函数，对每个 $i in [k]$，记 $S_(i 1), S_(i 2), dots$ 为随机变量的无穷序列，满足对所有 $delta in (0, 1)$，
#ceq($ PP(exists s in NN : S_(i s) >= g(s) + log(1/delta)) <= delta . $)
则当 $(S_i)_(i=1)^k$ 相互独立且 $x >= 0$ 时，
#ceq($ PP(exists s in NN^k : sum_(i=1)^k S_(i s_i) >= k g(1/k sum_(i=1)^k s_i) + x) <= (x/k)^k exp(k - x) . $)
]
#proof[
对每个 $i in [k]$，令 $W_i = max \{ w in [0, 1] : S_(i s) < g(s) + log(1/w), "对所有" s in NN \}$，其中约定 $log(1/0) = infinity$。注意 $W_i$ 是良定义的。则对任意 $s in NN^k$，
#ceq($ sum_(i=1)^k S_(i s_i) <= sum_(i=1)^k g(s_i) + sum_(i=1)^k log(1/W_i) <= k g(1/k sum_(i=1)^k s_i) + sum_(i=1)^k log(1/W_i) . $)
由假设，$(W_i)_(i=1)^k$ 相互独立，且对所有 $x in [0, 1]$ 满足 $PP(W_i <= x) <= x$。利用习⁠题 5.16 的结果即可完成证明。
]

#heading(level: 2)[预算约束下的最佳臂识别]

在最佳臂识别的固定预算变体中，学习者被给定时域 $n$，并应选择策略 $pi = (pi_t)_(t=1)^(n+1)$，使得 $A_(n+1)$ 次优的概率最小化。与置信度约束不同，时域上的约束使得该设定比固定置信度设定略微微妙一些，且结果并不那么干净。

一个朴素的做法是使用均匀探索策略，但正如第 33.1 节中所讨论的，当次优间隙彼此不相似时，这种方法会得到较差的结果。为克服这一问题，序贯折半（sequential halving）算法将预算划分为 $L = ceil(log_2(k))$ 个阶段。在第一个阶段，算法均等地选择每个臂。随后，下半部分的臂被剔除，并重复该过程。

#thm("33.10")[若 $nu in cal(E)_"SG"^k (1)$ 具有均值向量 $mu = mu(nu)$ 且 $mu_1 >= dots >= mu_k$，且 $pi$ 为序贯折半，则
#ceq($ PP_(nu pi)(Delta_(A_(n+1)) > 0) <= 3 log_2(k) exp(- n / (16 H_2(mu) log_2(k))) $)，其中 $H_2(mu) = max_(i : Delta_i > 0) i/(Delta_i^2)$。]

均值排序上的假设仅用于 $H_2$ 的简洁定义，否则 $H_2$ 需要通过对臂的置换来定义。算法本身完全对称。在习⁠题 33.8 中，我们将引导你完成定理 33.10 的证明。

量 $H_2(mu)$ 看起来有些不寻常，但它自然地出现在分析中。它与一个更为熟悉的量相关联，如下所示。定义 $H_1(mu) = sum_(i=1)^k min\{1/Delta_i^2, 1/Delta_min^2\}$。则

#eqn("(33.9)", $ H_2(mu) <= H_1(mu) <= (1 + log(k)) H_2(mu) $)

#algo("22", [Sequential halving（顺序折半）], [
#algoline("1:")[输入 $n$ 和 $k$]
#algoline("2:")[设 $L = ceil(log_2(k))$，$A_1 = [k]$]
#algoline("3:")[*for* $ell = 1, dots, L$ *do*]
#algoline("4:")[　设 $T_ell = floor(n / (L |A_ell|))$]
#algoline("5:")[　选择 $A_ell$ 中每个臂恰好 $T_ell$ 次]
#algoline("6:")[　对每个 $i in A_ell$，根据臂 $i$ 的最后 $T_ell$ 个样本，计算 $hat(mu)_(ell i)$ 为臂 $i$ 的经验均值]
#algoline("7:")[　设 $A_(ell+1)$ 包含 $A_ell$ 中前 $ceil(|A_ell|/2)$ 个臂]
#algoline("8:")[*end for*]
#algoline("9:")[返回 $A_(L+1)$ 中的臂作为 $A_(n+1)$]
])

此外，两个不等式本质上都紧（习⁠题 33.7）。让我们看看定理 33.10 中的界与均匀探索（uniform exploration，与算法 20 相同）相比如何。与定理 33.1 的证明类似，均匀探索选择次优臂的概率可由定理 5.3 和引理 5.4 轻松控制：

#ceq($ PP_(nu, U E)(Delta_(A_(n+1)) > 0) <= sum_(i: Delta_i > 0) PP(hat(mu)_i(n) >= hat(mu)_1(n)) <= sum_(i: Delta_i > 0) exp(- floor(n/k) Delta_i^2 / 4) $)

假设 $Delta = Delta_2 = Delta_k$，使得所有次优臂具有相同的次优间隙。则 $H_2 = k / Delta^2$，顺序折半与均匀探索指数中的项分别为 $Theta(n Delta^2 / (k log k))$ 与 $Theta(n Delta^2 / k)$，这意味着均匀探索实际上比顺序折半稍好（至少当 $n$ 足够大时）。另一方面，如果 $Delta_2 = Delta$ 很小，但对所有 $i > 2$ 有 $Delta_i = 1$，则 $H_2 = Theta(1 / Delta^2)$，指数分别为 $Theta(n Delta^2)$ 与 $Theta(n Delta^2 / k)$，此时顺序折半明显更好。这种差距的原因在于均匀探索的非自适应性，它在臂 $i > 2$ 上浪费了许多样本。尽管在固定预算设定下不存在渐近匹配的上下界，顺序折半的界已知大致是最优的。

#heading(level: 2)[注记]

#noteitem("1", [本章研究的问题属于随机优化（stochastic optimisation）文献，其中简单遗憾（simple 遗憾）被称为期望次优性（expected suboptimality）。纯探索有许多变体。在本章开头的例子中，一名医学研究人员可能想要获得关于不同处理之间差异的最可靠的信息。这属于纯信息寻求问题，即统计学中关于最优实验设计的范畴，我们之前已经遇到过这类问题。])

#noteitem("2", [我们曾提到，对累积遗憾具有对数级性能的算法并不适合纯探索。设策略 $pi$ 在 $cal(E) = cal(E)_N^k$ 上具有渐近最优的累积遗憾，即对所有 $nu in cal(E)$，都有 $lim_(n -> infinity) E_(nu pi)[T_i(n)]/log(n) = 2/Delta_i(nu)$。你将在习⁠题 33.5 中证明：对任意 $epsilon > 0$，存在 $nu in cal(E)$ 使最优臂唯一，且
#ceq($ lim inf_(n -> infinity) (- log(PP_(nu pi)(A_(n+1) in.not i^*(nu)))) / log(n) <= 1 + epsilon . $)
这表明，对累积遗憾最小化的渐近最优策略在最佳臂识别方面的表现是：其选择次优臂的概率仅随 $n$ 多项式衰减。无论如何选择 $A_(n+1)$，此结论均成立。])

#noteitem("3", [一个相关的观察是：运行为最小化累积遗憾而设计的算法之后，均值的经验估计量往往呈现负偏。这是因为这些算法会一直拉臂，直至它们的经验均值足够小。])

#noteitem("4", [尽管在纯探索的设定中不存在探索/利用困境，但在某种意义上仍存在“探索困境”：最优的探索策略依赖于一个未知量。这意味着该策略必须（在一定程度上）在用于学习如何探索的样本数量，与实际执行探索的样本数量之间进行权衡。])

#noteitem("5", [最佳臂识别是热门话题，它适合简单的分析与算法。不过，我们对最优臂的正确识别这一焦点却引发了对该设定实用性的质疑。事实上，只要次优臂的次优间隙相对于预算足够小，任何次优臂都是可以接受的，而这个事实更应由简单遗憾准则来刻画。当然，简单遗憾也可被朴素地界定为 $R_n^"simple" <= max_i Delta_i PP(Delta_(A_(n+1)) > 0)$，在某些情形下该界是紧的，而在另一些情形下则是松的。])

#noteitem("6", [定理 33.5 中所给界的等价形式为
#ceq($ E_(nu pi)[tau] >= min \{ sum_(i=1)^k alpha_i : alpha_1, dots, alpha_k >= 0, inf_(nu' in cal(E)_"alt"(nu)) sum_(i=1)^k alpha_i D(nu_i, nu_i') >= log(4/delta) \} . $)
此形式由式 (33.6) 立即得到，只需注意到 $E_(nu pi)[tau] = sum_i E_(nu pi)[T_i(tau)]$。定理中的版本更受青睐，因为它是一个闭式表达式。习⁠题 33.3 要求你探究两种形式之间的关系。])

#noteitem("7", [Track-and-stop 算法中的强制探索足以达到渐近最优。我们对证明对任意阈值 $C t^p$（$p in (0, 1)$）均成立这一事实感到不安。$sqrt(t)$ 并无任何本质性的意义。我们目前不知道一种有原则的方式来调节强制的探索量，或者是否存在更好的针对最佳臂识别的算法设计。理想情况下，应当提供与定理 33.5 给出的有限时间下界相匹配的有限时间上界。这在多大程度上可行，看起来仍是一个公开问题。])

#noteitem("8", [$beta_t(delta)$ 的选择显著影响 track-and-stop 的实际性能。我们认为此处给出的分析大体是紧的，唯一可改进之处是引理 33.8 中给出的朴素集中不等式，可以用迭代对数定律的有限时间版本来改进（例如参见习⁠题 20.9）。])

#noteitem("9", [纯探索中或许最实用的设定尚未受到任何关注，即针对简单遗憾的依赖于实例的上下界。更好的做法是能够理解 $Delta_(A_(n+1))$ 的分布。])

#heading(level: 2)[文献注记]

在机器学习文献中，赌博机的纯探索似乎首先由 Even-Dar 等人 [2002]、Mannor 与 Tsitsiklis [2004] 以及 Even-Dar 等人 [2006] 在“大概率正确”（Probability Approximately Correct）设定下研究，其目标是以尽可能少的样本以高概率找到一个 $epsilon$-最优臂。一段平静期之后，该领域由 Bubeck 等人 [2009] 与 Audibert 和 Bubeck [2010b] 重新启动。第 33.2 节中固定置信度设定的渐近最优算法由 Garivier 与 Kaufmann [2016] 提出，他们还给出了指数族的结果以及深入的直觉和历史背景。Degenne 与 Koolen [2019] 以及 Degenne 等人 [2019] 通过引入某种乐观性并使用在线学习增量式地求解优化问题，向 track-and-stop 的基本原理注入了一些新思想，从而带来了理论与实践上的改进。类似的问题也在贝叶斯设定下由 Russo [2016] 研究，他关注的是设计这样一类算法：选择次优臂的后验概率以最优速率指数级收敛到零。更近期，Qin 等人 [2017] 设计了一种在频率学派与贝叶斯两种设定下都最优的策略。Garivier 与 Kaufmann [2016] 使用的停止规则受到 Chernoff [1959] 中类似规则的启发。序贯折半（sequential halving）算法由 Karnin 等人 [2013] 提出，下界的最好综述则由 Carpentier 与 Locatelli [2016] 给出。除此之外，还有许多其他方法，其综述由 Jamieson 与 Nowak [2014] 提供。注记 2 中讨论的负面结果出自 Bubeck 等人 [2009]。纯探索最近已成为一个热门话题，并正在向有限臂情形之外扩展。例如，它已被推广到线性赌博机 [Soare et al., 2014]、连续臂赌博机 [Valko et al., 2013a]、树搜索 [Garivier et al., 2016a, Huang et al., 2017a] 以及组合赌博机 [Chen et al., 2014, Huang et al., 2018]。

连续臂情形也称为零阶（或导数自由）随机优化，并在对未知奖励函数的各种假设下被研究，通常假设 $A subset.eq RR^d$。由于与优化问题显而易见的联系，这一文献通常考虑损失，或成本，而非奖励，于是奖励函数随即被称为目标函数。这一文献的大部分只在目标函数上提出弱假设，例如光滑性。注意，在连续臂情形下，遗憾最小化可能仅比最小化简单遗憾稍微困难一些，因为即使实例依赖的简单遗憾也可能以缓慢的多项式速率衰减。尽管这一文献浩如烟海，其中大部分都集中在没有严格有限时间分析的启发式方法上。这一情形下发展出来的方法维护目标函数的一个近似，并常常使用分支定界技术来聚焦对最优值的搜索。有关算法思想的一瞥，请参见 [Conn et al., 2009, Rios and Sahinidis, 2013]。当对最优解的搜索被巧妙组织起来时，这些方法能够适应“局部光滑性”，并享有各种最优性保证 [Valko et al., 2013a]。这一文献的一个巨大部分考虑的是更容易的问题，即寻找一个局部极小化器，或者只寻找一个驻点。另一个巨大部分与目标函数为凸函数的情形有关。经典书籍 Nemirovsky 与 Yudin [1983] 的第 9 章描述了两种互补的方法（一种几何的，一种分析的），并勾勒了它们的分析。对于强凸且光滑的函数类，已知极小极大简单遗憾为 $Theta(d^2/n)$ [Shamir, 2013]。理解简单遗憾关于维度的依赖关系，超出强凸且光滑的情形，是目前最主要的待解决挑战。Hu 等人 [2016] 证明了这样一类算法的简单遗憾下界为 $Omega(n^(-1/3))$，这类算法是通过注入随机噪声来构造梯度估计的（例如 Katkovnik 与 Kulchitsky [1972]、Nemirovsky 与 Yudin [1983] 等所做的那样）；结合 Nemirovsky 与 Yudin [1983] 给出的 $O(n^(-1/2))$ 上界（另见 Agarwal et al. 2013, Liang et al. 2014），这确立了该方法在 $n >> d$ 情形下的劣势。有趣的是，与“最优算法”相比，经验证据反而更青睐这些基于梯度的技术。因此，在改进我们对这一问题的理解方面仍有很大空间。这一设定应当与可获得无偏噪声梯度估计的情形相对照；在后一种情形下，镜像下降（见第 28 章）等方法给出最优速率。那是一个理解得更为透彻的问题，在各种设定下都有匹配的极小极大简单遗憾上下界（例如 Nemirovsky 与 Yudin [1983] 的第 5 章，或 Rakhlin et al. [2012]）。

纯探索问题的变体也在统计学的一个分支“排序与选择”（ranking and selection）中被研究。排序与选择方面最早的文献可以追溯到至少 1950 年代。一篇给出这一文献一个小角落瞥见的相对较新的论文是 Chan 与 Lai [2006] 的。我们引用这篇论文的原因在于它对本章尤为相关。用我们的术语说，Chan 与 Lai 考虑的是参数化设定下的 PAC 设定，即支撑各臂的分布属于某个已知的指数族分布。类似于此处考虑的 track-and-stop 程序的一个程序，被证明在置信参数趋近于 1 时既可靠又渐近最优。我们也喜欢 Goldsman [1983] 从模拟优化（simulation optimisation）视角对 1980 年代之前文献的简短易读综述。

与此相关的设定主要在运筹学社区研究，称为序数优化（ordinal optimisation）。在其最简单的形式中，序数优化关心的是找到在 $k$ 个臂中回报（pay-offs）最高的那个臂。Ho et al. [1992] 在随机模拟优化文献中定义了这一问题，强调找不到一个“优良臂”（good arms）的概率随每个臂观测数 $n$ 指数衰减，与估计最优臂价值的误差缓慢 $n^(-1/2)$ 衰减形成对比，而这一文献称之为基数优化（cardinal optimisation）。鉴于本章结果，这不应太令人意外。这一文献中的一个有趣转折是，错误概率无需依赖于 $k$（见习⁠题 33.9）。当然，代价是简单遗憾（simple 遗憾）一般不受控制。在某种意义上，序数优化是最优臂识别（best-arm identification）的自然推广。因此，它也会导致当真正目标是使简单遗憾很小时，算法选择并非最合适的结果。基于贝叶斯推理，Chen et al. [2000] 给出了高斯最佳臂识别问题中样本的渐近最优分配的启发式表达式。他们把求最优分配的问题称为“最优计算预算分配”（optimal computing budget allocation, OCBA）问题。他们的工作可视为第 33.2 节结果的先驱。Glynn 和 Juneja [2015] 进一步给出了这一文献的指针，同时把它连接到 赌博机 文献。

最优臂识别也曾在对抗设定（adversarial setting）[Jamieson and Talwalkar, 2016, Li et al., 2018, Abbasi-Yadkori et al., 2018] 中被考虑。另一个相关设定称为最大臂赌博机问题（max-armed 赌博机 problem），其中目标是在 $n$ 轮内获得可能的最大单次奖励 [Cicirello and Smith, 2005, Streeter and Smith, 2006a,b, Carpentier and Valko, 2014, Achab et al., 2017]。

#heading(level: 2)[习⁠题]

#exer("33.1", [简单遗憾下界])[证明存在普适常数 $C > 0$，使得对所有 $n >= k > 1$ 和所有策略 $pi$，存在 $nu in cal(E)_N^k$，满足 $Delta(nu) in [0, 1]^k$，且 $R_n^"simple"(pi, nu) >= C sqrt(k/n)$。]

#exer("33.2", [均匀探索的次优性])[证明存在普适常数 $C > 0$，使得对所有 $n >= k > 1$，存在 $nu in cal(E)_N^k$，满足 $Delta(nu) in [0, 1]^k$，且 $R_n^"simple"(U E, nu) >= C sqrt(k log(k)/n)$。]

#exer("33.3")[设 $L > 0$，且 $D subset.eq [0, infinity)^k without {0}$ 非空。证明
#ceq($ op("inf") \{ norm(alpha)_1 : alpha in [0, infinity)^k, inf_(d in D) ⟨alpha, d⟩ >= L \} = (sup_(alpha in cal(P)_(k-1)) inf_(d in D) ⟨alpha, d⟩)^(-1) L . $)]

#exer("33.4", [（高斯赌博机的最优臂识别）])[设 $sigma_1^2, dots, sigma_k^2$ 固定，$cal(E) = \{(N(mu_i, sigma_i^2))_(i=1)^k : mu in RR^k\}$ 为给定方差的高斯赌博机所组成的集合。设 $nu in cal(E)$ 为一赌博机，使得对所有 $i > 1$，$mu_1 (nu) > mu_i (nu)$。记 $mu = mu (nu)$ 与 $Delta = Delta (nu)$。
(a) 对任意 $alpha in [0, infinity)^k$，证明
#ceq($ inf_(tilde(nu) in cal(E)_"alt"(nu)) sum_(i=1)^k alpha_i D(nu_i, tilde(nu)_i) = 1/2 min_(i > 1) (alpha_1 alpha_i Delta_i^2)/(alpha_1 sigma_i^2 + alpha_i sigma_1^2) . $)
(b) 证明若 $k = 2$，则 $c^*(nu) = 2(sigma_1 + sigma_2)^2 / Delta_2^2$。
(c) 证明 $c^*(nu) >= (2 sigma_1^2)/Delta_min + sum_(i=2)^k (2 sigma_i^2)/Delta_i^2$。
(d) 证明
#ceq($ c^*(nu) <= (2 sigma_1^2)/Delta_min + sum_(i=2)^k (2 sigma_i^2)/Delta_i^2 + 2 sqrt( (2 sigma_1^2)/Delta_min^2 sum_(i=2)^k (2 sigma_i^2)/Delta_i^2 ) . $)
(e) 证明若 $sigma_i^2 / Delta_i^2 = sigma_1^2 / Delta_min^2$ 对所有 $i$ 成立，则式 (33.10) 取等号。]

#exer("33.5", [（累积遗憾算法在最优臂识别中的次优性）])[设 $pi$ 是 $cal(E) = cal(E)_N^k$ 中的渐近最优赌博机策略，即对所有 $nu in cal(E)$，
#ceq($ lim_(n -> infinity) R_n(pi, nu) / log(n) = sum_(i : Delta_i (nu) > 0) 2 / Delta_i (nu) . $)
(a) 对任意 $epsilon > 0$，证明存在一 $nu in cal(E)$，具有唯一最优臂，使得
#ceq($ lim inf_(n -> infinity) (- log(PP_(nu pi) (Delta_(A_(n+1)) > 0))) / log(n) <= 1 + epsilon . $)
(b) 你能证明相同的结果，但将 $lim inf$ 替换为 $lim sup$ 吗？
(c) 若把 $pi$ 渐近最优的假设替换为“存在普适常数 $C > 0$，使得
#ceq($ R_n(pi, nu) <= C sum_(i : Delta_i (nu) > 0) (Delta_i (nu) + log(n)/Delta_i (nu)) $)”,
会发生什么？]

#exer("33.6", [（track-and-stop 的分析）])[在此习⁠题中，你将完成定理 33.6 的证明。设 $nu$ 具有唯一最优臂。取 $cal(E)$ 为度规为 $d(nu_1, nu_2) = ||mu(nu_1) - mu(nu_2)||_infinity$ 的度量空间。取 $epsilon > 0$ 为一个小常数，并定义随机时刻
#ceq($ tau_nu (epsilon) = 1 + max \{ t : d(hat(nu)_t, nu) >= epsilon \} $)
#ceq($ tau_alpha (epsilon) = 1 + max \{ t : ||alpha^*(nu) - alpha^*(hat(nu)_t)||_infinity >= epsilon \} $)
#ceq($ tau_T (epsilon) = 1 + max \{ t : ||T(t)/t - alpha_i^*(nu)||_infinity >= epsilon \} $)
请注意，这些不是停时。请完成以下各问：
(a) 证明 $alpha^*(nu)$ 是唯一的。
(b) 证明 $alpha^*$ 在 $nu$ 处连续。
(c) 证明对所有 $epsilon > 0$，$EE[tau_nu(epsilon)] < infinity$。
(d) 证明对所有 $epsilon > 0$，$EE[tau_alpha(epsilon)] < infinity$。
(e) 证明对所有 $epsilon > 0$，$EE[tau_T(epsilon)] < infinity$。
(f) 证明 $lim_(delta -> 0) EE[tau_delta] / log(1/delta) <= c^*(nu)$。]

#exer("33.7", [复杂度度量比较])[
证明以下各项：
(a) 令 $L = 1 + sum_(i=3)^k 1/i$，证明 $H_2(mu) <= H_1(mu) <= L H_2(mu)$。结合 $L <= 1 + log(k)$ 这一事实，证明式 (33.9) 成立。
(b) 找出 $mu$ 和 $mu'$，使得 $H_2(mu) = H_1(mu)$ 且 $H_1(mu') = L H_2(mu')$。由此得出式 (33.9) 中的不等式是紧的。
]

#exer("33.8", [顺序折半的分析])[
本习⁠题的目的是证明定理 33.10。不失一般性，假设 $mu = mu(nu)$ 满足 $mu_1 >= mu_2 >= dots >= mu_k$。给定一个集合 $A subset.eq [k]$，令
#ceq($ op("TopM")(A, m) = \{ i in [k] : sum_(j <= i) 1_(j in A) <= m \} $)
为 $A$ 中的前 $m$ 个臂。为了简化问题，你还可以假设 $k$ 是 2 的幂，使得 $|A_ell| = k 2^(1-ell)$ 且 $T_ell = n 2^(ell-1) / log_2(k)$。
(a) 证明 $|A_(L+1)| = 1$。
(b) 设 $i$ 是 $A_ell$ 中的一个次优臂，且假设 $1 in A_ell$。证明
#ceq($ PP( hat(mu)_1^ell <= hat(mu)_i^ell | i in A_ell, 1 in A_ell ) <= exp( - T_ell Delta_i^2 / 4 ) . $)
(c) 设 $A_ell' = A_ell without op("TopM")(A_ell, ceil(|A_ell|/4))$ 为第 $ell$ 轮中底部四分之三的臂。证明如果最优臂在第 $ell$ 阶段后被淘汰，则
#ceq($ N_ell = sum_(i in A_ell') 1_( hat(mu)_i^ell >= hat(mu)_1^ell ) >= |A_ell'| / 3 . $)
(d) 设 $i_ell = min A_ell'$，证明
#ceq($ EE[N_ell | A_ell] <= |A_ell'| max_(i in A_ell') exp( - Delta_i^2 n 2^(ell-1) / (4 log_2(k)) ) <= |A_ell'| exp( - n Delta_(i_ell)^2 / (16 i_ell log_2(k)) ) . $)
(e) 将前两部分与马尔可夫不等式结合，可证明
#ceq($ PP(1 in.not A_(ell+1) | 1 in A_ell) <= 3 exp( - T Delta_(i_ell)^2 / (16 log^2(k) i_ell) ) . $)
(f) 把各部分联系起来，证明定理 33.10。
]

#exer("33.9")[令 $PP$ 为可测集 $cal(X)$ 上的分布，$mu : cal(X) -> [0, 1]$ 为可测函数，$alpha, delta in (0, 1)$，并定义 $mu_alpha^* = inf\{y : PP(mu(X) < y) >= 1 - alpha\}$。证明：若 $n >= log(1/delta) / log(1/(1 - alpha))$，则对独立的 $X_1, dots, X_n tilde.op PP$，以概率 $1 - delta$ 成立 $max_(i in [n]) mu(X_i) >= mu_alpha^*$。]

#exer("33.10", [多个最优臂与可靠性])[本习⁠题全程设 $k > 1$。(a) 令 $cal(E) = cal(E)_N^k(1)$。证明：对任意可靠对 $(pi, tau)$ 以及 $nu in cal(E)$，若 $|i^*(nu)| > 1$，则 $PP_(nu pi)(tau = infinity) = 1$。(b) 将上一部分换成 $cal(E) = cal(E)_B^k$ 重做。(c) 描述一个无结构类 $k$ 臂随机赌博机 $cal(E)$ 及 $nu in cal(E)$，使得 $|i^*(nu)| > 1$，且存在可靠对 $(pi, tau)$，满足 $PP_(nu pi)(tau = infinity) = 0$。]

#exer("33.11", [近似正确算法（Probably approximately correct algorithms）])[本习⁠题讨论设计 $(epsilon, delta)$-PAC 算法。(a) 对每个 $epsilon > 0$ 和 $delta in (0, 1)$ 以及臂数 $k > 1$，设计策略 $pi$ 与停时 $tau$，使对所有 $nu in cal(E)$，
#ceq($ PP_(nu pi)(Delta_(A_tau) >= epsilon) <= delta quad "且" quad E_(nu pi)[tau] <= C k / epsilon^2 log(k/delta) $)，
其中 $C > 0$ 为普适常数。(b) 事实上，对 $k$ 的对数依赖可以被消除。设计策略 $pi$ 与停时 $tau$，使对所有 $nu in cal(E)$，
#ceq($ PP_(nu pi)(Delta_(A_tau) >= epsilon) <= delta quad "且" quad E_(nu pi)[tau] <= C k / epsilon^2 log(1/delta) $)。(c) 证明一个下界，表明部分 (b) 中的界在最坏情况下（至多差常数因子）是紧的。]

提示：上述习⁠题的部分 (b) 是一个具有挑战性的问题。最简单的做法是使用一个按阶段进行的消除算法：在每个阶段结束时，按其经验估计排在后一半的臂被消除。细节见 Even-Dar 等人 [2002] 的论文。
