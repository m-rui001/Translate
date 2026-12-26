#import "../style.typ": *
#chapter(20)[最小二乘估计量的置信界]

在上一章中，我们推导了一类置信上界算法的遗憾界，该算法依赖于某种特定的置信集。本章的目的是为这些选择提供依据。

假设某个赌博机算法选择了动作 $A_1,dots,A_t in RR^d$，并且获得了奖励 $X_1,dots,X_t$，其中 $X_s = ⟨theta, A_s⟩ + eta_s$，而 $eta_s$ 是零均值噪声。回忆上一章，$theta^*$ 的惩罚最小二乘估计是使

#ceq($ L_t(theta) = sum_(s=1)^t (X_s - ⟨theta, A_s⟩)^2 + lambda‖theta‖_2^2 $)

最小化的 $theta$；其中 $lambda >= 0$ 是惩罚因子。它由

#eqn("(20.1)", $ hat(theta)_t = V_t(lambda)^(-1) sum_(s=1)^t X_s A_s quad quad  "with" quad V_t(lambda) = lambda I + sum_(s=1)^t A_s A_s^T $)

给出。

从现在开始，为方便起见，记 $V_t = V_t(0)$。当 $A_1,dots,A_t$ 由赌博机算法选择时，为 $theta^*$ 设计置信集是一个出人意料微妙的问题。困难之所以产生，源于动作既不固定也不独立，而是通过奖励紧密相关。我们用本章的第一节通过做一些简化假设来建立直觉。急于求成的读者可以直接跳到第 20.1 节。在本节其余部分，我们假设如下：

1. 无正则化：$lambda = 0$，且 $V_t$ 可逆。
2. 独立次高斯噪声：$(eta_s)_s$ 相互独立，且均为 1-次高斯。
3. 固定设计：$A_1,dots,A_t$ 在不知悉 $X_1,dots,X_t$ 的情况下被确定性地选择。

这些假设在赌博机设定中没有一个是合理的，但简化有助于分析，并带来洞见。

$lambda = 0$ 的假设意味着，在本节中，$hat(theta)_t$ 只是 $theta$ 的普通最小二乘估计量。要求 $V_t$ 非奇异意味着 $(A_s)_(s=1)^t$ 必须张成 $RR^d$，因此 $t$ 至少为 $d$。

沿方向 x ∈ R#super[d] 比较 θ∗ 与 θ̂#sub[t]，我们有
#ceq($ x, hat(theta)_t - theta^* &= x, V_(t-1)^(-1) sum_(s=1)^t (A_s X_s - theta^*) \
  &= x, V_(t-1)^(-1) sum_(s=1)^t (A_s (A_s theta^* + eta_s) - theta^*) \
  &= x, V_(t-1)^(-1) sum_(s=1)^t A_s eta_s = sum_(s=1)^t x, V_(t-1)^(-1) A_s eta_s $)

由于 (η#sub[s])#sub[s] 相互独立且为 1-次高斯的，由引理 5.4 与定理 5.3，
#ceq($ P ( x, hat(theta)_t - theta^* >= sqrt( 2 sum_(s=1)^t (x, V_(t-1)^(-1) A_s)^2 log (1/delta) ) ) <= delta. $)

一点线性代数表明
#ceq($ sum_(s=1)^t (x, V_(t-1)^(-1) A_s)^2 = x, V_t^(-1) x. $)

从而
#eqn("(20.2)", $ P ( hat(theta)_t - theta^*, x >= sqrt( 2 x^top V_t^(-1) x log (1/delta) ) ) <= delta. $)

如果只关心单个或少数几个向量 x 的置信界，我们可以到此为止。对于大型动作集合（含有超过 Ω(2#super[d]) 个动作的集合），一种做法是将该界转换为关于 ‖θ̂#sub[t] − θ\*‖#sub[V#sub[t]] 的界。为开始该过程，注意
#ceq($ ‖hat(theta)_t - theta^*‖_(V_t) = (hat(theta)_t - theta^*, V_t^(1/2) X), quad X = V_t^(1/2) (hat(theta)_t - theta^*) / ‖hat(theta)_t - theta^*‖_(V_t). $)

问题在于 X 是随机的，而我们只对确定性的 x 证明了 (20.2)。处理这类问题的标准方法是使用覆盖论证。首先我们找出一个有限集 C#sub[ε] ⊂ R#super[d]，使得无论 X 取何值，总存在某个 x ∈ C#sub[ε]，使得 x 与 X 相距 ε 以内。然后用并界和三角不等式即可完成。由其定义，我们有 ‖X‖₂² = XᵀX = 1，这意味着 X ∈ S#super[d−1] = {x ∈ R#super[d] : ‖x‖₂ = 1}。利用 X ∈ S#super[d−1]，我们看到只需覆盖 S#super[d−1]。下面的引理给出覆盖集大小所需的保证。

#lem("20.1")[存在集合 C#sub[ε] ⊂ R#super[d]，使得 |C#sub[ε]| ≤ (3/ε)#super[d]，且对所有 x ∈ S#super[d−1] 都存在 y ∈ C#sub[ε]，使得 ‖x − y‖₂ ≤ ε。]

本引理的证明需要一定的工作量，但并不涉及特别深入的内容。该工作被推迟到习⁠题 20.3 与 20.4。设 C#sub[ε] 为引理给出的覆盖集，并定义事件
#ceq($ E = \{ exists x in C_epsilon : V_t^(1/2) x, hat(theta)_t - theta^* >= sqrt(2 log (|C_epsilon| / delta)) \}. $)

利用 ‖V#sub[t]#super[1/2] x‖#sub[V#sub[t]#super[-1]] = ‖x‖₂ = 1 这一事实，结合并界与式 (20.2)，可知 P(E) ≤ δ。当 E 不发生时，柯西-施瓦茨不等式表明

that

#ceq($ ||hat(theta)_t - theta^*||_(V_t) = max_(x in S^(d-1)) <V_t x, hat(theta)_t - theta^*> $)

#ceq($ = max_(x in S^(d-1)) min_(y in C_epsilon) < V_t(x - y), hat(theta)_t - theta^*> + < V_t y, hat(theta)_t - theta^*> $)

#ceq($ < max_(x in S^(d-1)) min_(y in C_epsilon) ||hat(theta)_t - theta^*||_(V_t) ||x - y||_2^2 + 2 log(|C_epsilon|/delta) $)

#ceq($ <= epsilon ||hat(theta)_t - theta^*||_(V_t) + 2 log(|C_epsilon|/delta) . $)

整理得到

#ceq($ ||hat(theta)_t - theta^*||_(V_t) < 1/(1 - epsilon) * 2 log(|C_epsilon|/delta) . $)

现在在 $epsilon > 0$ 的选择上存在一种张力。分母中的项表明 $epsilon$ 应当很小，但由引理 20.1，$C_epsilon$ 的基数在 $epsilon -> 0$ 时迅速增长。若取 $epsilon = 1/2$，

#eqn("(20.3)", $P(||hat(theta)_t - theta^*||_(V_t) >= 2 sqrt(d log(6) + log(1/delta))) <= delta$)

除常数与其他细微差别外，这已经是要多好有多好的结果。然而不幸的是，这一分析之所以成立，只是因为假定了 $V_t$ 是确定性的。当动作由赌博机算法选择时，该假设不再成立，相关思想需要修改。

现在移除前一节中的极限假设。当然，仍有一些条件需要保留。在本节其余部分，假设如下：

1. 存在 θ∗ ∈ Rd，使得对所有 t ≥ 1，Xt = hθ∗, At i + ηt。
2. 噪声条件下 1-次高斯：对所有 α ∈ R 与 t ≥ 1，
       E [exp(αηt ) | Ft−1 ] ≤ exp(α²/2) a.s. ，(20.4)
   其中 Ft−1 是使 A1 , X1 , . . . , At−1 , Xt−1 , At 均为 Ft−1-可测的条件 σ-代数。
3. 此外，假设 λ > 0。
在 Ft−1 的定义中包含 At，允许噪声依赖过去的选择，包括最近的动作。这通常至关重要，如 伯努利 奖励情形所示。我们此时已去掉 (At )t=1#super[∞] 事先固定的假设。

#eqn("(20.4)", $E[exp(alpha eta_t) | F_(t - 1)] <= exp(alpha^2/2)$)

λ > 0 的假设保证 $V_t(λ)$ 可逆，并允许我们放宽“动作张成 $R^d$”的要求。另外注意，在本节中，我们允许互动序列无限长。

由于我们希望尾概率指数衰减，人们很容易想到尝试 Cramér–Chernoff 方法：
#ceq($PP(norm(hat(theta)_t - theta^*)_(V_t(lambda))^2 >= u^2) <= inf_(α > 0) E[exp(α k hat(θ)_t − θ^* k_2^(V_t(λ)) − α u^2)]$)

遗憾的是，我们不知道如何界定这个期望。我们还能以某种方式仍然使用 Cramér–Chernoff 方法吗？我们向最后再看一次 λ = 0 的特殊情形取灵感，设
#ceq($V_t = sum_(s = 1)^t A_s A_s^T$)
可逆。令
#ceq($S_t = sum_(s = 1)^t η_s A_s$)

回忆
#ceq($hat(θ)_t = V_t^(−1) sum_(s = 1)^t X_s A_s = θ^* + V_t^(−1) S_t$)
因此，
#ceq($1/2 norm(hat(theta)_t - theta^*)_(V_t)^2 = 1/2 norm(S_t)_(V_t^(-1))^2 = max_(x ∈ R^d)(⟨x, S_t⟩ − 1/2 k x k_2^(V_t))$)

第二个等号的要点在于，以引入一个最大值为代价，将鞅 $(S_t)_t$ 与 $V_t$ 分开。这个第二个等号是（Fenchel）对偶性的一个特殊情形。正如我们稍后在第 26 章将看到的，对于足够好的凸函数 $f$，可以证明对某个合适的函数 $f^*$，对任意 $x ∈ R^d$（属于 $f$ 的定义域），
#ceq($f(x) = sup_(u ∈ R^d)(⟨u, x⟩ − f^*(u))$)
其好处在于，对任意固定的 $u$，$x$ 以线性方式出现。

下一引理表明，最大值内项的指数在 λ > 0 时仍然是上鞅。

#lem("20.2")[对所有 $x ∈ R^d$，过程 $M_t(x) = exp(⟨x, S_t⟩ - 1/2 norm(x)_(V_t(lambda))^2)$ 是关于 $F$ 适应的非负上鞅，且 $M_0(x) ≤ 1$。]

#proof[
对所有 $t$，$M_t(x)$ 是 $F_t$-可测的，且非负，这从定义中是显然的。我们需要证明
#ceq($E[M_t(x) | F_(t−1)] ≤ M_(t−1)(x) quad "a.s." $)
事实是 $(η_t)$ 条件上 1-次高斯，意味着
#ceq($E[exp(η_t ⟨x, A_t⟩) | F_(t−1)] ≤ exp(⟨x, A_t⟩^2/2) = exp(k x k_2^(A_t A_t^T)/2) quad "a.s." $)
]

于是
#ceq($ E[M_t(x) | F_(t-1)] &= E[ exp( 1/2 ⟨x, S_t⟩ − k/2 ||x||_(V_t)^2 ) | F_(t-1) ] \
  &= M_(t-1)(x) E[ exp( η_t ⟨x, A_t⟩ − k/2 ||x||_(A_t A_t^(⊤))^2 ) | F_(t-1) ] \
  &≤ M_(t-1)(x) quad "a.s." $)

最后，注意 $M_0(x) ≤ 1$ 是显然的。

为简化起见，现在再次考虑 $λ = 0$ 的情形。结合上述引理与线性化思想几乎就可以解决问题。克拉默–切尔诺夫方法给出
#eqn("(20.5)", $ P( 1/2 ||hat(θ)_t − θ*||_(V_t)^2 ≥ log(1/δ) ) &= P( exp( max_(x ∈ RR^d) [ ⟨x, S_t⟩ − 1/2 ||x||_(V_t)^2 ] ) ≥ 1/δ ) \
  &≤ δ E[ exp( max_(x ∈ RR^d) [ ⟨x, S_t⟩ − 1/2 ||x||_(V_t)^2 ] ) ] \
  &= δ E[ max_(x ∈ RR^d) M_t(x) ] $)

引理 20.2 表明 $E[M_t(x)] ≤ 1$。这看起来相当有希望，但最大值项的存在形成了障碍，因为 $E[max_(x ∈ RR^d) M_t(x)] ≥ max_(x ∈ RR^d) E[M_t(x)]$，这与我们在上面使用它的方向相反。这意味着我们不能直接用这条引理去界定式 (20.5)。有两种途径可以继续。第一种是对 x 的可能的近最优点进行覆盖论证，最终会成功。更优雅的方式是从式 (20.5) 获得启发，并使用拉普拉斯方法（Laplace’s method）来近似良好行为指数函数的积分，我们接下来将对此加以说明。

#heading(level: 2)[Laplace’s Method（拉普拉斯方法）]

我们简要回顾一维函数的拉普拉斯方法。假设 $f : [a, b] → RR$ 二阶可微，并在 $x_0 ∈ (a, b)$ 处有唯一最大值，且 $−q = f''(x_0) < 0$。拉普拉斯方法用于近似 $f(x_0)$ 的做法是计算积分
#ceq($ I_s = ∫_a^b exp(s f(x)) d x $)
其中 $s > 0$ 是一个较大的数。由泰勒展开，我们可以写为
#ceq($ f(x) = f(x_0) − q/2 (x − x_0)^2 + R(x) $)
其中 $R(x) = o((x − x_0)^2)$。在适当的技术性假设下，
#ceq($ I_s ∼ exp(s f(x_0)) ∫_a^b exp( − s q (x − x_0)^2 / 2 ) d x $)
当 $s → infinity$。

#fig("20.1", [Laplace 近似的示意图：f(x) = cos(x) exp(−x²/20)，在 x₀ = 0 处取最大值，q = −f″(x₀) = 11/10。实线为 exp(sf(x))/exp(sf(x₀)) 的图，虚线为 exp(−sq(x − x₀)²)。], [#figph("20.1")])

此外，当 s 变大时，

#ceq($ integral_a^b exp(-(s q (x-x_0)^2)/2) d x ∼ integral_(-infinity)^(infinity) exp(-(s q (x-x_0)^2)/2) d x = sqrt(2pi/(s q)) $)

因此

#ceq($ I_s ∼ exp(s f(x_0)) sqrt(2pi/(s q)) $)

其次应清楚：我们对 Lebesgue 测度积分这个事实并不太重要。只要该测度在最大化点邻域上取正质量，我们就可以对任何其他测度积分。该方法如图 20.1 所示。要记住的要点是：如果我们对一个具有明显最大值的函数的指数积分，那么可以期望该积分接近最大值的指数函数。

#heading(level: 3)[混合方法]

Laplace 近似表明

#eqn("(20.6)", $ max_x M_t(x) ≈ integral_(R^d) M_t(x) d h(x) $)

其中 h 是 R#super[d] 上的某个测度，被选择使得该积分可用闭式计算。这并非该方法的要求，但它确实缩短了论证。将最大值替换为积分的主要好处是得到下面的引理，你将在习⁠题 20.5 中证明。

#lem("20.3")[设 $h$ 为 $RR^d$ 上的概率测度；则，$overline(M)_t = integral_(RR^d) M_t (x) dif h(x)$ 是一个 $cal(F)$-适配的非负上鞅，且 $overline(M)_0 = 1$。]

下列定理是由其推导出置信集的关键结果。
#thm("20.4")[对所有 $λ > 0$ 与 $δ ∈ (0, 1)$，
#ceq($P(exists t ∈ N : k S t k_(V_t(λ)^(-1)) ≥ 2 log(1/δ) + log(det(V_t(λ))/λ^d)) ≤ δ.$)]
证明将在稍后给出。不过首先是其含义。

#thm("20.5")[设 $δ ∈ (0, 1)$。则以至少 $1 − δ$ 的概率，对所有 $t ∈ N$，
#ceq($sqrt(k hat(θ)_t − θ ast  k_(V_t(λ))) < sqrt(λ k θ ast  k_2^2 + 2 log(1/δ) + log(det(V_t(λ))/λ^d)).$)
此外，若 $k θ ast  k_2 ≤ m_2$，则 $P(exists t ∈ N_+ : θ ast  ∈ C_t) ≤ δ$，其中
#ceq($C_t = \{ θ ∈ R^d : k hat(θ)_(t−1) − θ k_(V_(t−1)(λ)) < sqrt(m_2^2 λ + 2 log(1/δ) + log(det(V_(t−1)(λ))/λ^d)) \}.$)]

#proof[我们只需比较 $k S t k_(V_t(λ)^(-1))$ 与 $k hat(θ)_t − θ ast  k_(V_t(λ))$：
#ceq($k hat(θ)_t − θ ast  k_(V_t(λ)) = k V_t(λ)^(-1) S t + (V_t(λ)^(-1) V_t − I) θ ast  k_(V_t(λ))$)
#ceq($≤ k S t k_(V_t(λ)^(-1)) + (θ ast ^> (V_t(λ)^(-1) V_t − I) V_t(λ) (V_t(λ)^(-1) V_t − I) θ ast )^(1/2)$)
#ceq($= k S t k_(V_t(λ)^(-1)) + λ^(1/2) (θ ast ^> (I − V_t(λ)^(-1) V_t) θ ast )^(1/2)$)
#ceq($≤ k S t k_(V_t(λ)^(-1)) + λ^(1/2) k θ ast  k $)
结果由定理 20.4 得出。]

#proof[证明定理 20.4. 令 $H = λ I ∈ R^(d×d)$，$h = N(0, H^(-1))$，并且
#ceq($overline(M)_t = ∫_(R^d) M_t(x) d h(x)$)
#ceq($= sqrt(1/((2π)^d det(H^(-1)))) ∫_(R^d) exp(h x, S t i − 1/2 k x k_(V_t)^2 − 1/2 k x k_H^2) d x.$)
由引理 20.3，$overline(M)_t$ 是非负上鞅，因此最大不等式（定理 3.9）表明
#eqn("(20.7)", $P(sup_(t∈N) log(overline(M)_t) ≥ log(1/δ)) = P(sup_(t∈N) overline(M)_t ≥ 1/δ) ≤ δ.$)
现在我们转向研究 $overline(M)_t$。在 $overline(M)_t$ 的定义中配方，得到
#ceq($1/2 h x, S t i − 1/2 k x k_(V_t)^2 − 1/2 k x k_H^2 = 1/2 k S t k_((H+V_t)^(-1))^2 − 1/2 k x − (H+V_t)^(-1) S t k_(H+V_t)^2.$)
第一项 $k S t k_((H+V_t)^(-1))^2$ 不依赖于 $x$，并且可以被移出]
)

积分，留下一个可精确积分的二次“高斯”项，得到
#eqn("(20.8)", $overline(M)_t = ( frac(det(H), det(H+V_t)) )^(1/2) exp( frac(1, 2)   k S_t k (H+V_t)^(-1) )$)
将此表达式代入式 (20.7) 并整理即得。

#heading(level: 2)[注记]

#noteitem("1", [回忆上一章：当假设 $k A_t k^2 ≤ L$ 时，
#eqn("(20.9)", $frac(det(V_t(λ)), λ^d) ≤ (frac(1, d) trace(frac(V_t(λ), λ)))^d ≤ (1+frac(n L^2, λ d))^d$)
一般地，当置信区间作为算法的一部分使用时，应优先采用对数行列式形式；但右端有一个具体形式，在陈述遗憾界时可能很有用。])

#noteitem("2", [将上一条注记中的界代入 定理 20.5 并取 $λ = 1$，得到置信集
$  C_t = \{θ ∈ R^d : k hat(θ)_(t-1) − θ k_(V_(t-1)^((1))) < m^2 + 2 log(frac(1, δ)) + d log(1+frac(n L^2, d)) \}.  $
到常数因子和一个 $log(n)$ 因子为止，半径对 $n,d$ 和 $δ$ 的依赖关系与我们在固定设计情形下得到的相同（参见式 (20.3)），这表明 定理 20.5 可能相当紧。考虑当每个基向量 $\{e_1, ..., e_d\}$ 都被播放 $m$ 次的情形时，$D = k hat(θ)_t − θ k_(V_t)^2$ 以 $d$ 个自由度的卡方分布分布。由此可见，平方根下以系数二出现的第一项来自噪声的方差，而涉及 $d log(n)$ 的项 平方根 是偏差（$D$ 的期望值）。特别地，这表明 $sqrt(d)$ 这一因子无法避免。])

#noteitem("3", [若使用上述任一置信集（定理中的那一个，或式 (20.3) 中的那一个）来推导某个固定 $x ∈ R^d$ 处预测误差的置信界，我们会得到一个随 $sqrt(d)$ 缩放的置信宽度（例如式 (19.13)），这与式 (20.2) 中的置信宽度不同，后者与 $d$ 无关。因此，如果人们关心在固定输入 $x$ 处均值的高概率界，就应避免通过整个参数向量的置信集来获得结论。这留下了一个问题：在固定输入 $x$ 处是否可能有类似于式 (20.2) 的界，但采用顺序设计？在 习⁠题 20.2 中你将对这一问题给出否定回答。首先注意到，当动作是通过固定设计选择时，对式 (20.2) 积分可知])

对式 (20.2) 积分可知 $EE[⟨hat(theta)_t - theta^*, x⟩^2 / norm(x)_(V^(-1))^2] = O(1)$。在习⁠题中，你将证明存在一种顺序设计，使得 $EE[⟨hat(theta)_t - theta^*, x⟩^2 / norm(x)_(V^(-1))^2] = Omega(d)$，这表明对某些顺序设计，因子 $d$ 是必需的。对于固定 $x$ 的顺序设计，如何设计能够自适应地调整设计中依赖量的置信界，仍是一个有趣的公开问题。

#noteitem("4", [上鞅自然出现在依赖 Cramér–Chernoff 方法的证明中。引理 12.2 的证明就是一个例子。凡是涉及依赖于 Cramér–Chernoff 方法的随机变量和的证明，大多都可以改写，使得证明取决于某个适当序列的上鞅性质，这一点会变得很清楚。])

#heading(level: 2)[文献注记]

形如定理 20.5 的界称为自归一化界 [de la Peña et al., 2008]。混合方法可追溯到 Robbins 与 Siegmund [1970] 的工作。在实践中，混合方法相对于覆盖论证所带来的改进相当大。关于序列分析中鞅方法的历史综述见 Lai [2009]。引理 20.1 的一个简单证明见 van de Geer [2000] 书中的引理 2.5。计算覆盖数（或相关的填充数）本身就是一个完整的领域，即使在最显然的例子中也有公开问题。主要参考文献是 Rogers [1964]，它如今略显陈旧，但仍很有趣。

#heading(level: 2)[习⁠题]

#exer("20.1", [（固定设计的下界）])[令 $n = m d$，其中 $m$ 为整数，并令 $A_1, ..., A_n$ 为一个固定设计，其中每个基向量 $e_1, ..., e_d$ 恰好被播放 $m$ 次。再令 $(eta_t)_(t=1)^n$ 为一列独立标准高斯随机变量，且 $X_t = ⟨theta^*, A_t⟩ + eta_t$。最后，令 $hat(theta)_n$ 为 $theta^* in RR^d$ 的普通最小二乘估计量。证明 $EE[norm(hat(theta)_n - theta^*)_(V_n)^2] = d$。

本习⁠题表明，一般而言，对于自归一化界，式 (20.3) 中对 $d$ 的依赖是不可避免的，即使在固定设计设定下也是如此。]

#exer("20.2", [（顺序设计的下界）])[令 $n >= 2 d$，并令 $(eta_t)_(t=1)^n$ 为一列独立标准高斯随机变量。求一列

随机向量 $(A_t)_(t=1)^n$，其中 $A_t in RR^d$ 使得 $V_n = sum_(t=1)^n A_t A_t^T$ 几乎必然可逆，且对所有 $t$，$A_t$ 关于 $σ(A_1, η_1, ..., A_(t-1), η_(t-1))$ 可测，并且
$E[⟨hat(θ)_n, 1⟩² / (‖1‖_2² V_n^(-1))] >= c d$，
其中 $c > 0$ 是绝对常数，$S_n = sum_(t=1)^n η_t A_t$，且 $hat(θ)_n = V_n^(-1) S_n$。

提示 取 $A_1, ..., A_d$ 为标准基向量。随后自适应地选择所选基向量，将 $⟨hat(θ)_n, 1⟩$ 的估计值推离零。]

对于习⁠题 20.4，其中我们要求你证明引理 20.1，一些标准定义会很有用。

#defn("20.6", title: [覆盖与铺装])[设 $A subset RR^d$。$A$ 的子集 $C subset.eq A$ 称为 $A$ 的 $ε$-覆盖，如果 $A subset.eq union_(x in C) B(x, ε)$，其中 $B(x, ε) = \{y in RR^d : ‖x − y‖ <= ε\}$ 是以 $x$ 为中心的 $ε$-球。$A$ 的 $ε$-铺装是 $A$ 的子集 $P subset.eq A$，满足对于任意 $x, y in P$，$‖x − y‖ > ε$（注意是严格不等式）。$A$ 的 $ε$-覆盖数是 $N(A, ε) = min\{|C| : C$ 是 $A$ 的 $ε$-覆盖$\}$，而 $A$ 的 $ε$-铺装数是 $M(A, ε) = max\{|P| : P$ 是 $A$ 的 $ε$-铺装$\}$，其中我们允许覆盖数和铺装数取 $+∞$ 的值。]

这些定义可以重复用于伪度量空间。设 $X$ 是一个集合，$d : X × X → [0, ∞)$ 是对称的函数，满足三角不等式，且对一切 $x in X$ 有 $d(x, x) = 0$。注意允许不同的 $x$ 和 $y$ 满足 $d(x, y) = 0$，所以 $d$ 不必是度量。次数题目中所陈述的关于覆盖与铺装的基本结论，在这种更一般的定义下也依然成立。在应用中我们常常需要覆盖数和铺装数的对数，它们称为 $X$ 在尺度 $ε$ 处的度量熵。正如我们将看到的，无论我们考虑铺装还是覆盖，这些量往往非常接近。

#exer("20.3", [覆盖与铺装 设 $A subset RR^d$，$B$ 为 $RR^d$ 的单位球，$"vol"( dot )$ 为通常的体积（Lebesgue 测度下的测度）。为简洁起见，令 $N(ε) = N(A, ε)$ 和 $M(ε) = M(A, ε)$。证明以下结论成立：

(a) 当 $ε ≥ 0$ 减小时，$ε → N(ε)$ 是增函数。

(b) $M(2ε) <= N(ε) <= M(ε)$。

(c) 有下式成立：
#ceq($ 1/ε^d * "vol"(A)/"vol"(B) <= N(ε) <= M(ε) <= "vol"(A + 2ε B)/"vol"(1/2 ε B)^(*) <= "vol"(3/2 A)/"vol"(1/2 ε B) <= 3^d "vol"(A)/(ε^d "vol"(B)) $)
其中 (∗) 在假设 $ε B ⊆ A$ 且 $A$ 为凸时成立；对 $U, V ⊆ RR^d$ 和 $c in RR$，$U + V = \{u + v : u in U, v in V\}$ 且 $c U = \{c u : u in U\}$。])

(d) 固定 $epsilon > 0$。则 $N(epsilon) < +infinity$ 当且仅当 $A$ 有界。对 $M(epsilon)$ 同样成立。

#exer("20.4", [利用上一习⁠题的结果证明引理 20.1。])

#exer("20.5", [证明引理 20.3。

提示 使用“截面”引理 [Kallenberg, 2002, 引理 1.26] 以证明 $overline(M)_t$ 关于 $F_t$ 可测。])

#exer("20.6", [（Hoeffding–Azuma）设 $X_1, dots, X_n$ 为适应于滤子 $cal(F) = (F_t)_t$ 的随机变量列。假设几乎处处有 $|X_t| in [a_t, b_t]$，其中 $(a_t)$ 与 $(b_t)$ 为任意固定序列且 $a_t <= b_t$ 对所有 $t in [n]$ 成立。证明对任意 $epsilon > 0$，

$P(sum_(t=1)^n (X_t - E[X_t | F_(t-1)] >= epsilon) <= exp(-frac(2epsilon^2, sum_(t=1)^n (b_t - a_t)^2))$。

提示 或许有助于回忆第 5 章注记 4 中的霍夫丁引理，其中指出：对 $X in [a, b]$ 的随机变量 $X$，矩母函数满足 $M_X(lambda) <= exp(lambda^2 (b - a)^2 / 8)$。])

#exer("20.7", [（Hoeffding–Azuma 的扩展）以下是霍夫丁–亚祖玛的一个简单扩展，在实践中常有用武之地。设 $X_1, dots, X_n$ 为适应于滤子 $cal(F) = (F_t)_t$ 的随机变量列，$A_t, B_t$ 为 $F_(t-1)$-可测随机变量，且几乎处处有 $P(X_t in [A_t, B_t] | F_(t-1)) = 1$。令 $R^2 = sum_(t=1)^n (B_t - A_t)^2$。则对任意 $epsilon > 0$ 与 $r > 0$，

(a) $P\{R <= r\} s e c t \{sum_(t=1)^n (X_t - E[X_t | F_(t-1)] >= epsilon\} <= exp(-frac(2epsilon^2, r))$，

(b) $P(sum_(t=1)^n (X_t - E[X_t | F_(t-1)] >= epsilon) <= P(R > r) + exp(-frac(2epsilon^2, r))$。

这一结果的效用在于这样一个事实：很多时候某个适应列的值域本身是随机的，并且以低概率可以任意大。上述结果的参考文献是 McDiarmid [1998] 的综述。])

#exer("20.8", [设 $delta in (0, 1)$，$cal(F) = (F_t)_(t=0)$ 为滤子，$(X_t)_(t=1)$ 为 $cal(F)$-适应列，且满足对于所有 $lambda in RR$，几乎处处 $E[exp(lambda X_t) | F_(t-1)] <= exp(lambda^2 sigma^2 / 2)$。])

#exer("20.8", [设 $S_n = sum_(t=1)^n X_t$。证明对任意 $rho > 0$，
  $PP exists t : |S_t| >= sqrt(2 t (t sigma^2 + rho^2) log( sqrt(t sigma^2 + rho^2)/(rho^2 delta) )) <= delta.$])

#exer("20.9", [本练习沿用习⁠题 20.8 的记号。设 $f$ 是支撑在 $[0, infinity)$ 上的概率密度函数，且
  $M_n = integral_0^infinity f(lambda) exp(lambda S_n - lambda^2 n / 2) d lambda$.

  (a) 证明 $op("argmax")_(lambda in RR) (lambda S_n - lambda^2 n / 2) = S_n / n$.

  (b) 设 $f(lambda)$ 在 $lambda > 0$ 时递减。证明对任意 $epsilon > 0$ 以及 $Lambda_n = S_n / n$，有
  $M_n >= epsilon Lambda_n f(Lambda_n (1 + epsilon)) exp((1 - epsilon^2) S_n^2 / (2 n))$.

  (c) 利用上述结果证明，对任意 $delta in (0, 1)$，
  $PP exists n : S_n >= sqrt(2 n inf_(epsilon > 0) ( log(1/delta) + log(1/(epsilon Lambda_n f(Lambda_n (1 + epsilon)))) / (1 - epsilon^2) )) <= delta.$

  (d) 找到一个 $f$，使得 $integral_0^infinity f(lambda) d lambda = 1$，$f(lambda) >= 0$ 对所有 $lambda in RR$ 成立，并且
  $log (1/(lambda f(lambda))) = (1 + o(1)) log log(1/lambda)$
  当 $lambda -> 0$ 时成立。

  (e) 利用前述结果证明
  $PP lim sup_(n -> infinity) S_n / sqrt(2 n log log(n)) <= 1$ = 1.])

前面这些练习的最后部分构成了迭代对数律陈述的一半，该律陈述为
$lim sup_(n -> infinity) S_n / sqrt(2 n log log(n)) = 1$ α-几乎必然。
也就是说，偏和 $(S_n)_n$ 的最大涨落量几乎必然是 $sqrt(2 n log log n)$ 的量级，当 $n -> infinity$ 时成立。

#exer("20.10", [设 $F = (F_t)_(t=0)^n$ 是滤子，$X_1, X_2, ..., X_n$ 是一列 $F$-adapted 随机变量，满足 $X_t in \{-1, 0, 1\}$，且 $mu_t = EE[X_t | F_(t-1), X_t != 0]$，])

当 $P(X_t!= 0|cal F_(t-1))=0$ 时，我们将其定义为零。于是，令 $S_t=sum_(s=1)^t (X_s-mu_s|X_s|)$ 与 $N_t=sum_(s=1)^t |X_s|$，则
#ceq($P(exists t <= n : |S_t| >= sqrt(2 N_t log(sqrt(c N_t)/delta)) and N_t > 0) <= delta$)
其中 $c>0$ 是通用常数。

该结果在作者等人的一篇论文中出现，其常数取 $c=4 sqrt(2/pi/erf(1/sqrt(2))) ≈ 3.43$ [Lattimore et al., 2018]。

#exer("20.11", [序贯似然比与置信集。设 $(Theta,cal G)$ 为可测空间，$(P_theta:theta i n Theta)$ 为从 $(Theta,cal G)$ 到 $(RR,cal B(RR))$ 的概率核。假设存在一个公共测度 $mu$，使得对所有 $theta i n Theta$，$P_theta << mu$，并令 $\{p_theta:theta i n Theta\}$ 是一族密度，满足 $p_theta=d P_theta/d mu$。你可以假设 $p_theta(x)$ 关于 $theta$ 与 $x$ 联合可测；第 34 章末尾的 注记 8 在此作了解释，保证此类选择的存在。固定 $theta^*i n Theta$，令 $(X_t)_(t=1)^(infinity)$ 为一列独立随机变量，其分布为 $P_(theta^*)$。令 $hat(theta)_t i n Theta$ 为 $sigma(X_1,dots,X_t)$-可测。对每个 $theta i n Theta$，定义 $L_t(theta)=sum_(s=1)^t log(p_(hat(theta)_(s-1))(X_s)/p_theta(X_s))$。(a) 证明对任意 $d e l t a i n(0,1)$，$P(sup_(t>=1) L_t(theta^*)>= log(1/delta))<= delta$。(b) 证明 $Theta_t=\{theta:L_t(theta)<log(1/delta)\}$ 是一列置信集，使得 $P(exists t i n N N "使" theta^*in.not Theta_t)<= delta$。(c) 令 $Theta=RR$、$cal G=cal B(RR)$、$P_theta=cal N(theta,sigma^2)$，并令 $mu$ 为勒贝格测度。令 $hat(theta)_t=0$ 当 $t=0$，否则令 $hat(theta)_t=(1/t)sum_(s=1)^t X_s$。写出 $Theta_t$ 的表达式，并研究它与另一类置信区间的比较。特别地，与由样本均值的次高斯性得到的置信区间（例如式 (5.6) 与 (5.7)）相比较，也与由 $Z=sum_(s=1)^t (X_s-theta^*)^2/sigma^2$ 服从 $chi^2(t)$ 的事实得到的置信区间相比较，因此
#ceq($P(Z >= t + 2 sqrt(t x) + 2x) <= e^(-x) "for" "any" x >= 0$)
（参见第 5 章的 注记 5，以及 Laurent 与 Massart 的 引理 1, 2000）。])

#remark[提示：使用 Cramér–Chernoff 方法，并观察 $(exp(L_t(theta^*)))_(t=1)^(infinity)$ 是鞅。]

#remark[$p_(hat(theta)_(s-1))(X_s)/p_theta(X_s)$ 这些量被称为似然比。似然比的乘积构成鞅是经典参数统计的基础性结果。上述习⁠题中出现的序贯形式基于 Lai 与 Robbins 的引理 2 [Lai and Robbins, 1985]；他们引用 Robbins 与 Siegmund [1972] 作为原始来源。]
