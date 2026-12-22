#import "../template.typ": *
#chap("7", "SDE 的有用定理与公式")

本章包含一组有用的结果与定理，它们处于更高级 SDE 分析与方法的边缘。尽管本章包含重要主题，但初读时可以安全跳过，因为它与本书主线有些偏离。我们先从兰佩尔蒂变换开始，用于求解乘性噪声 SDE；然后讨论布朗运动的各种构造与特征，包括维纳测度的定义。接着介绍并讨论可用于变换测度及求 SDE 弱解的吉尔萨诺夫定理。随后介绍杜布 $h$ 变换，作为使 SDE 以其终点为条件的方法；最后讨论连接 SDE 与量子力学和偏微分方程的路径积分及费曼–卡茨公式。

== 兰佩尔蒂变换

兰佩尔蒂（Lamperti）变换（参见例如 Iacus，2008；Møller 和 Madsen，2010）是 SDE
#eqn("7.1", $ dif x = f(x, t) dif t + L(x, t) dif beta $)
中的变量替换 $y = h(x, t)$，使之变为
#eqn("7.2", $ dif y = g(y, t) dif t + dif beta. $)
即把乘性噪声变换为加性噪声。该变换对 SDE 的数值处理等很有用，因为数值求解加性噪声 SDE (7.2) 通常比求解一般形式 (7.1) 更容易。虽然兰佩尔蒂变换在某种意义上可以推广到多维情形，但本质上是 一维变换（Møller 和 Madsen，2010）。

为说明兰佩尔蒂变换的思想，考虑标量 SDE
#eqn("7.3", $ dif x = f(x, t) dif t + L(x, t) dif beta, $)
其中 $beta(t)$ 是标准布朗运动。可定义变换
#eqn("7.4", $ y = h(x, t) = integral_xi^x 1/(L(u, t)) dif u, $)
其中 $xi$ 是任意点。对 $h$ 应用伊藤公式得
#eqn("7.5", $ dif y &= (partial h(x, t))/(partial t) dif t + (1/(L(x, t))) dif x + 1/2 ((partial L(x, t) \/ partial x))/(L^2 (x, t)) dif x^2 \
&= (partial)/(partial t) [integral_xi^x 1/(L(u, t)) dif u] dif t + (1/(L(x, t)))[f(x, t) dif t + L(x, t) dif beta] + 1/2 ((partial L(x, t) \/ partial x))/(L^2 (x, t)) L^2 (x, t) dif t \
&= ((partial)/(partial t) integral_xi^x 1/(L(u, t)) dif u + (f(x, t))/(L(x, t)) - 1/2 (partial L(x, t))/(partial x)) dif t + dif beta. $)
只要 $x = h^(-1)(y, t)$ 存在，就可用 $y$ 表示该 SDE：
#eqn("7.6", $ dif y = underbrace(((partial)/(partial t) integral_xi^x 1/(L(u, t)) dif u + (f(x, t))/(L(x, t)) - 1/2 (partial L(x, t))/(partial x))|_(x = h^(-1)(y, t)), g(y, t)) dif t + dif beta. $)
若 $bold(L)(bold(x), t)$ 是对角矩阵且每个 $L_(i i)(bold(x), t)$ 只依赖分量 $x_i$，该变换可推广到多维情形：对每个分量分别应用兰佩尔蒂变换。更一般地，变换没有简单公式，只能定义为偏微分方程组的解（Møller 和 Madsen，2010）。

#example("7.1", "兰佩尔蒂变换", [
再次考虑例 4.9 中的 SDE：
#eqn("7.7", $ dif x = (alpha x log x + 1/2 x) dif t + x dif beta. $)
相应的兰佩尔蒂变换为
#eqn("7.8", $ h(x) = integral_xi^x 1/x dif x = log x - log xi, $)
例如可取 $xi = 1$，于是 $h^(-1)(y) = exp(y)$。变换后的 SDE 为
#eqn("7.9", $ dif y = ((alpha x log x + 1/2 x)/x - 1/2)|_(x = exp(y)) dif t + dif beta = alpha y dif t + dif beta, $)
这是线性 SDE，容易求解。解出该方程再变换回去，即得前面得到的式 (4.47)。
])

== 布朗运动的构造与维纳测度

本节讨论布朗运动的一些构造。只考虑 $q = 1$ 的一维标准布朗运动（也常称为维纳过程），但所有思想都可推广到多维及具有其他初始条件的非标准布朗运动。作为定义 4.1 的特例已经看到，标准布朗运动是具有独立高斯增量的过程：
#eqn("7.10", $ beta(t_(k+1)) - beta(t_k) tilde cal(N)(0, t_(k+1) - t_k), quad t_(k+1) > t_k. $)
由此还可推出布朗运动处处不可微，且其二次变差为 $[beta, beta]_t = t$，其中二次变差定义为极限
#eqn("7.11", $ [beta, beta]_t = lim_(t_(k+1) - t_k -> 0) sum_(t_k <= t) abs(beta(t_(k+1)) - beta(t_k))^2. $)
事实证明，再加上过程连续的要求，上述性质就已刻画布朗运动。这称为 Lévy 刻画定理（参见例如 Karatzas 和 Shreve，1991）。

#defblock("定理 7.2", [（布朗运动的 Lévy 刻画）设 ${beta(t) | t in [0, 1]}$ 是连续鞅，$beta(0) = 0$ 且 $[beta, beta]_t = t$，则 $beta(t)$ 是标准布朗运动。])

基于式 (7.10)，还可写出任意有限维分布的概率密度 $p(beta(t_1), dots.c, beta(t_T))$：
#eqn("7.12", $ p(beta(t_1), dots.c, beta(t_T)) = product_(k=0)^(T-1) cal(N)(beta(t_(k+1)) | beta(t_k), t_(k+1) - t_k). $)
由于这对任意时间点集合都成立，它定义了整个过程的概率测度，称为维纳测度（Wiener，1923）。如今，维纳测度通常隐式定义为具有上述有限维分布的过程的概率测度。可以证明相应测度唯一、有连续版本并具有其他有用性质（参见例如 Karatzas 和 Shreve，1991；Rogers 和 Williams，2000a）。

在物理文献中（参见例如 Chaichian 和 Demichev，2001a），维纳测度通常不通过有限维分布定义，而与路径积分相关，这也接近 Wiener（1923）的原始阐述。把正态分布密度代入前式，得
#eqn("7.13", $ p(beta(t_1), dots.c, beta(t_T)) &= product_(k=0)^(T-1) 1/sqrt(2 pi (t_(k+1) - t_k)) exp(-1/(2(t_(k+1) - t_k)) (beta(t_(k+1)) - beta(t_k))^2) \
&= exp(-1/2 sum_(k=0)^(T-1) ((beta(t_(k+1)) - beta(t_k))^2)/((t_(k+1) - t_k)^2) (t_(k+1) - t_k)) product_(k=0)^(T-1) 1/sqrt(2 pi (t_(k+1) - t_k)). $)
离散路径集合 $B_T$ 的概率为
#eqn("7.14", $ P((beta(t_1), dots.c, beta(t_T)) in B_T) &= integral_(B_T) p(beta(t_1), dots.c, beta(t_T)) dif beta(t_1) dots.c dif beta(t_T) \
&= integral_(B_T) exp(-1/2 sum_(k=0)^(T-1) ((beta(t_(k+1)) - beta(t_k))^2)/((t_(k+1) - t_k)^2) (t_(k+1) - t_k)) product_(k=0)^(T-1) (dif beta(t_(k+1)))/(sqrt(2 pi (t_(k+1) - t_k))). $)
现在形式上取极限 $(beta(t_(k+1)) - beta(t_k))^2 \/ (t_(k+1) - t_k)^2 -> dot(beta)^2 (t)$，其中 $dot(beta) = dif beta \/ dif t$，从而形式上把区间 $[0, t]$ 上函数集合 $B$ 中 $beta in B$ 的维纳测度 $P_W$ 定义为
#eqn("7.15", $ P_W (beta in B) = integral_B exp(-1/2 integral_0^t dot(beta)^2 (tau) dif tau) product_(tau = 0)^t (dif beta(tau))/(sqrt(2 pi dif tau)), $)
用物理学的话说，这是一个关于路径 $beta(t)$ 的积分（“路径积分”）。注意表达式末尾的乘积实际上是区间 $[0, t]$ 上“连续乘积”的记号简写。

维纳测度的这种表示应视为形式表达式，因为布朗运动不可微，导数 $dot(beta)(t)$ 没有良好定义。不过在物理学实践中这种表示仍很好用。

也可以把布朗运动构造为随机游走的极限，即取整数步上下移动。注意构造 (7.10) 也可视为随机游走
#eqn("7.16", $ beta_(k+1) = beta_k + q_k, $)
其中 $q_k$ 是零均值高斯随机变量，方差为 $sigma_k = t_(k+1) - t_k$。中心极限定理指出，独立同分布、均值为零、方差为 $sigma$ 的随机变量 $xi_i$ 之和在如下意义下趋于高斯随机变量：
#eqn("7.17", $ (xi_1 + xi_2 + dots.c + xi_n)/sqrt(n) -> cal(N)(0, sigma), $)
当 $n -> oo$。令
#eqn("7.18", $ s_k = sum_(i=1)^k xi_i $)
并选取随机变量 $xi_i$ 以相等概率取 ${-1, 1}$。考虑过程
#eqn("7.19", $ S_n (t) = (s_(floor(n t)))/sqrt(n), $)
其中 $floor(⋅)$ 表示整数部分。则
#eqn("7.20", $ S_n (t_(k+1)) - S_n (t_k) = (s_(floor(n t_(k+1))))/sqrt(n) - (s_(floor(n t_k)))/sqrt(n) -> cal(N)(0, t_(k+1) - t_k), $)
当 $n -> oo$。因此可以把布朗运动构造为整数步随机游走的极限：
#eqn("7.21", $ beta(t) = lim_(n -> oo) S_n (t). $)
观察布朗运动的另一种方式是把它看作协方差函数为
#eqn("7.22", $ C(t, t') = min(t, t') $)
的零均值高斯过程。这也可直接由性质 (7.10) 得到。

考虑有限区间 $t in [0, T]$。Mercer 定理（Mercer，1909；Loève，1963）指出，可把上述协方差函数展开为
#eqn("7.23", $ C(t, t') = sum_(n=1)^oo lambda_n phi_n (t) phi_n (t'), $)
其中 $lambda_n$ 与 $phi_n$ 分别是协方差函数的特征值与特征函数，此处定义为
#eqn("7.24", $ integral_0^T C(t, t') phi_n (t') dif t' = lambda_n phi_n (t). $)
标准布朗运动的特征值与特征函数为
#eqn("7.25", $ lambda_n = (2 T)/((2n - 1) pi)^2, quad phi_n (t) = (2/T)^(1/2) sin(((2n - 1) pi)/(2 T) t). $)
于是可通过 Karhunen–Loève 展开构造布朗运动（Loève，1963）：
#eqn("7.26", $ beta(t) = sum_(n=1)^oo z_n phi_n (t), $)
其中 $z_n tilde cal(N)(0, lambda_n)$ 是独立高斯随机变量。

#example("7.3", "布朗运动的 Karhunen–Loève 级数", [
可以用 Karhunen–Loève 级数的有限截断来近似布朗运动。级数收敛到布朗运动的过程如图 7.1 所示。
])

也可以取 Hilbert 空间中任意正交归一基 ${phi'_n (t)}$（内积为
#eqn("7.27", $ ⟨ f, g ⟩ = integral_0^T f(tau) g(tau) dif tau $)）
并把 $[0, T]$ 上的布朗运动展开为
#eqn("7.28", $ beta(t) = sum_(n=1)^oo z_n integral_0^t phi'_n (tau) dif tau, $)
其中 $z_n tilde cal(N)(0, 1)$ 独立（参见例如 Luo，2006）。一个有趣的选择是使用 Haar 函数，它对应布朗运动的 Lévy–Ciesielski 构造（参见例如 Rogers 和 Williams，2000a）。

注意 Karhunen–Loève 展开对应在上述表示中选取
#eqn("7.29", $ phi'_n (t) = (2/T)^(1/2) cos(((2n - 1) pi)/(2 T) t). $)

#fig("7.1", [布朗运动的 Karhunen–Loève 展开示意：截断级数分别取 10、100 和 1000 项。随着 $N$ 增大，过程变得更加粗糙，最终在极限下不可微。], width: 82%)

== 吉尔萨诺夫定理

吉尔萨诺夫（Girsanov）定理是随机学中的重要定理，可用于变换 SDE 的概率测度。它常用于消除或变换 SDE 的漂移函数，也可用于求 SDE 的弱解。原始的吉尔萨诺夫定理是定理 7.8，由 Girsanov（1960）提出。除原始论文外，其推导还可参见例如 Karatzas 和 Shreve（1991）（另见 Øksendal，2003）。由吉尔萨诺夫定理推得定理 7.4 的过程可参见例如 Särkkä 和 Sottinen（2008）。这里我们从定理 7.4 反向走到定理 7.8。下一节给出定理背后的一些直觉。

与第 5 章一样，把伊藤过程 $bold(x)(t)$ 在时间区间 $[0, t]$ 上的整个路径记为
#eqn("7.30", $ X_t = {bold(x)(tau) | 0 <= tau <= t}. $)
设 $bold(x)(t)$ 是
#eqn("7.31", $ dif bold(x) = bold(f)(bold(x), t) dif t + dif bold(beta) $)
的解。这里为记号简单取 $bold(L)(bold(x), t) = bold(I)$。事实上，只要 $bold(L)(t)$ 对每个 $t$ 可逆，吉尔萨诺夫定理就适用于一般的时变 $bold(L)(t)$。在某些情形下可逆性要求还可放宽（参见 Särkkä 和 Sottinen，2008）。

对任意有限 $n$ 和任意有限时间集合 $t_1, dots.c, t_n$，联合概率密度 $p(bold(x)(t_1), dots.c, bold(x)(t_n))$ 存在（在满足某些技术条件下）。现在形式地把整个路径的概率密度定义为
#eqn("7.32", $ p(X_t) = lim_(n -> oo) p(bold(x)(t_1), dots.c, bold(x)(t_n)), $)
其中时间 $t_1, dots.c, t_n$ 需选得在极限下稠密。事实上该密度不可归一化，但仍可通过 $bold(x)$ 与另一过程 $bold(y)$ 的联合概率密度之比来定义密度：
#eqn("7.33", $ (p(X_t))/(p(Y_t)) = lim_(n -> oo) (p(bold(x)(t_1), dots.c, bold(x)(t_n)))/(p(bold(y)(t_1), dots.c, bold(y)(t_n))). $)
适当选择 $bold(y)$ 时这是有限量。路径泛函 $h(X_t)$ 的期望也可记为
#eqn("7.34", $ E[h(X_t)] = integral h(X_t) p(X_t) dif X_t. $)
在物理学中这类积分称为路径积分（Chaichian 和 Demichev，2001a,b；另见第 7.6 节）。注意该记号纯属形式，因为密度 $p(X_t)$ 实际上是无穷大量，但期望确实是有限的。现在计算一对过程的概率密度之比。

#defblock("定理 7.4", [（伊藤过程的似然比）考虑伊藤过程
#eqx[$dif bold(x) = bold(f)(bold(x), t) dif t + dif bold(beta), quad bold(x)(0) = bold(x)_0,$]
#eqx[$dif bold(y) = bold(g)(bold(y), t) dif t + dif bold(beta), quad bold(y)(0) = bold(x)_0,$]
其中 $bold(x)(t), bold(y)(t) in RR^n$，布朗运动 $bold(beta)(t) in RR^n$ 具有非奇异扩散矩阵 $bold(Q)$。则 $X_t$ 与 $Y_t$ 概率分布之比为
#eqx[$(p(X_t))/(p(Y_t)) = Z(t),$]
其中
#eqx[$Z(t) = exp(-1/2 integral_0^t [bold(f)(bold(y), tau) - bold(g)(bold(y), tau)]^T bold(Q)^(-1) [bold(f)(bold(y), tau) - bold(g)(bold(y), tau)] dif tau + integral_0^t [bold(f)(bold(y), tau) - bold(g)(bold(y), tau)]^T bold(Q)^(-1) dif bold(beta)(tau)),$]
其意义是：对从 0 到 $t$ 的路径的任意泛函 $h(⋅)$，
#eqx[$E[h(X_t)] = E[Z(t) h(Y_t)],$]
其中期望是关于布朗运动诱导的随机性取的。此外，在由变换后的概率密度
#eqx[$tilde(p)(X_t) = Z(t) p(X_t)$]
定义的测度下，过程
#eqx[$tilde(bold(beta)) = bold(beta) - integral_0^t [bold(f)(bold(y), tau) - bold(g)(bold(y), tau)] dif tau$]
是扩散矩阵为 $bold(Q)$ 的布朗运动。])

注意前一定理中要求状态与布朗运动维数相同（即 $s = n$），但正如 Särkkä 和 Sottinen（2008）所讨论的，这很容易放宽。

#defblock("注 7.5", [需要满足
#eqx[$E[exp(integral_0^t bold(f)(bold(y), tau)^T bold(Q)^(-1) bold(f)(bold(y), tau) dif tau)] < oo, quad E[exp(integral_0^t bold(g)(bold(y), tau)^T bold(Q)^(-1) bold(g)(bold(y), tau) dif tau)] < oo,$]
否则 $Z(t)$ 将为零。])

由定理 7.4 取 $bold(g) = bold(0)$，还可得到如下有用的特例。

#defblock("推论 7.6", [（伊藤过程与布朗运动的似然比）式 (7.35) 所定义过程 $X_t$ 的分布与驱动布朗运动的分布之比为
#eqx[$Z(t) = exp(-1/2 integral_0^t bold(f)^T (bold(beta), tau) bold(Q)^(-1) bold(f)(bold(beta), tau) dif tau + integral_0^t bold(f)^T (bold(beta), tau) bold(Q)^(-1) dif bold(beta)(tau)).$]
])

现在写出定理 7.4 的一个稍微更抽象的版本，它大致等价于随机学文献中通常见到的吉尔萨诺夫定理形式。

#defblock("定理 7.7", [（吉尔萨诺夫 I）设 $bold(psi)(t)$ 是由标准布朗运动 $bold(beta)(t)$ 驱动的过程，满足
#eqx[$E[integral_0^t bold(psi)^T (tau) bold(psi)(tau) dif tau] < oo,$]
则在由形式概率密度
#eqx[$tilde(p)(Theta_t) = Z(t) p(Theta_t), quad Theta_t = {bold(psi)(tau) | 0 <= tau <= t},$]
#eqx[$Z(t) = exp(integral_0^t bold(psi)^T (tau) dif bold(beta)(tau) - 1/2 integral_0^t bold(psi)^T (tau) bold(psi)(tau) dif tau)$]
定义的测度下，如下过程是标准布朗运动：
#eqx[$tilde(bold(beta))(t) = bold(beta)(t) - integral_0^t bold(psi)(tau) dif tau.$]
])

*推导*　在定理 7.4 中取 $bold(psi)(t) = bold(f)(bold(y), t) - bold(g)(bold(y), t)$、$bold(Q) = bold(I)$。

事实上上述推导尚未保证任取 $bold(psi)(t)$ 都能这样构造出来，但它仍揭示了似然比与吉尔萨诺夫定理之间的联系。尽管推导有限，定理 7.7 一般是成立的。详细技术条件见 Girsanov（1960）的原文。

不过，定理 7.7 仍是用路径形式概率密度的启发式记号。在定理的恰当表述中，$bold(psi)$ “由布朗运动驱动”实际意味着过程 $bold(psi)$ 适应于该布朗运动。记法上，通常把事件空间元素 $omega in Omega$ 写成 $bold(beta)(t, omega)$ 的自变量。过程 $bold(psi)(t, omega)$ 与 $Z(t, omega)$ 也应是事件空间元素的函数。事实上，$bold(psi)(t, omega)$ 应是布朗运动的非预期（不看向未来）泛函，即适应于布朗运动的自然滤子 $cal(F)_t$（Øksendal，2003）。此外，概率密度之比实际上是测度 $tilde(P)(omega)$ 关于另一测度 $P(omega)$ 的 Radon–Nikodym 导数。用这些记号，吉尔萨诺夫定理如下，这大致是随机学著作中的形式。

#defblock("定理 7.8", [（吉尔萨诺夫 II）设 $bold(beta)(t, omega)$ 是概率测度 $P$ 下的标准 $s$ 维布朗运动。设 $bold(psi): RR_+ times Omega -> RR^s$ 是适应过程，使得由
#eqx[$Z(t, omega) = exp(integral_0^t bold(psi)^T (t, omega) dif bold(beta)(t, omega) - 1/2 integral_0^t bold(psi)^T (t, omega) bold(psi)(t, omega) dif t)$]
定义的过程 $Z$ 满足 $E[Z(t, omega)] = 1$。则过程
#eqx[$tilde(bold(beta))(t, omega) = bold(beta)(t, omega) - integral_0^t bold(psi)(omega, tau) dif tau$]
在通过关系
#eqx[$E[(dif tilde(P))/(dif P)(omega) | cal(F)_t] = Z(t, omega)$]
定义的概率测度 $tilde(P)$ 下是标准布朗运动，其中 $cal(F)_t$ 是布朗运动 $bold(beta)(omega, t)$ 的自然滤子。])

吉尔萨诺夫定理可用于通过适当改变测度来消除漂移函数（参见例如 Øksendal，2003）。消除漂移的基本思想是适当地用漂移函数定义 $bold(psi)(t)$，使变换后的 SDE 中漂移相消。

该定理的一个有用应用是求 SDE 的弱解。弱解的构造基于如下结果：在变换后的测度下，过程 $tilde(bold(beta))(t)$ 是布朗运动。可以选取 $bold(psi)(t)$，使另一个容易构造的过程作为相应的 $tilde(bold(x))(t)$，求解由这个新布朗运动驱动的 SDE。下面的推论说明了这一点。

#defblock("推论 7.9", [（SDE 的弱解）假设过程 $bold(x)(t)$ 解随机微分方程
#eqx[$dif bold(x) = bold(f)(bold(x), t) dif t + dif bold(beta), quad bold(x)(0) = bold(x)_0.$]
若定义
#eqx[$Z(t) = exp(-1/2 integral_0^t bold(f)^T (bold(x)_0 + bold(beta)(tau), tau) bold(Q)^(-1) bold(f)(bold(x)_0 + bold(beta)(tau), tau) dif tau + integral_0^t bold(f)^T (bold(x)_0 + bold(beta)(tau), tau) bold(Q)^(-1) dif bold(beta)(tau)),$]
则任意函数 $h(⋅)$ 在 SDE 解上的期望可表示为
#eqx[$E[h(bold(x)(t))] = E[Z(t) h(bold(x)_0 + bold(beta)(t))].$]
此外，在变换后的概率密度 $tilde(p)(X_t) = Z(t) p(X_t)$ 下，对 $(tilde(bold(x)), tilde(bold(beta)))$，其中
#eqx[$tilde(bold(x))(t) = bold(x)_0 + bold(beta)(t), quad tilde(bold(beta))(t) = bold(beta)(t) - integral_0^t bold(f)(bold(x)_0 + bold(beta)(tau)) dif tau,$]
是该 SDE 的一个弱解。])

*证明*　若取 $bold(g) = bold(0)$，则由定理 7.4，$tilde(bold(beta))(t)$ 在变换后的测度下是布朗运动。把 $tilde(bold(x))(t)$ 代入 $tilde(bold(beta))(t)$ 的方程并整理，得
#eqx[$tilde(bold(x))(t) = bold(x)_0 + integral_0^t bold(f)(tilde(bold(x))(t)) dif t + tilde(bold(beta))(t),$]
这确实说明 $(tilde(bold(x)), tilde(bold(beta)))$ 是原 SDE 的弱解。

下例说明上述结果的用法，其中我们求出 SDE 的转移密度。

#example("7.10", "Beneš SDE 的弱解", [
考虑伊藤过程
#eqn("7.55", $ dif x = tanh(x) dif t + dif beta, quad x(0) = x_0, $)
其中 $beta(t)$ 是标准布朗运动。似然比为
#eqn("7.56", $ Z(t) = exp(integral_0^t tanh(x_0 + beta(t)) dif beta(t) - 1/2 integral_0^t tanh^2 (x_0 + beta(t)) dif t). $)
第一个积分可通过应用伊藤公式计算：
#eqn("7.57", $ dif(log cosh(x_0 + beta(t))) = tanh(x_0 + beta(t)) dif beta(t) + 1/2 (1 - tanh^2 (x_0 + beta(t))) dif t, $)
即
#eqn("7.58", $ integral_0^t tanh(x_0 + beta(t)) dif beta(t) - 1/2 integral_0^t tanh^2 (x_0 + beta(t)) dif t = log cosh(x_0 + beta(t)) - log cosh(x_0) - integral_0^t 1/2 dif t, $)
从而
#eqn("7.59", $ Z(t) = exp(log cosh(x_0 + beta(t)) - log cosh(x_0) - integral_0^t 1/2 dif t) = (cosh(x_0 + beta(t)))/(cosh(x_0)) exp(-t/2). $)
由于该项只依赖时刻 $t$ 布朗运动的状态，概率密度可显式计算。$tilde(x)(t) = x_0 + beta(t)$ 的概率密度为
#eqn("7.60", $ cal(N)(tilde(x)(t) | 0, t) = 1/sqrt(2 pi t) exp(-(tilde(x)(t) - x_0)^2/(2t)), $)
因此 $x(t)$ 的概率密度为
#eqn("7.61", $ p(x(t)) = 1/sqrt(2 pi t) (cosh(x(t)))/(cosh(x_0)) exp(-t/2) exp(-(x(t) - x_0)^2/(2t)). $)
由于这对任意初始条件成立，它意味着转移密度为
#eqn("7.62", $ p(x(t_(k+1)) | x(t_k)) = 1/sqrt(2 pi Delta t_k) (cosh(x(t_(k+1))))/(cosh(x(t_k))) exp(-(Delta t_k)/2) exp(-(x(t_(k+1)) - x(t_k))^2/(2 Delta t_k)), $)
其中 $Delta t_k = t_(k+1) - t_k$。
])

吉尔萨诺夫定理在随机滤波理论中也很重要（见第 10 章）。该定理可作为推导所谓 Kallianpur–Striebel 公式（连续时间中的贝叶斯法则）的起点，由此可推出整个随机滤波理论；该公式还可用于构造近似滤波解的蒙特卡洛（粒子）方法。详见 Crisan 和 Rozovskiĭ（2011）。在所谓的连续–离散滤波（连续时间动态、离散时间观测）中，该定理已被证明对构造条件 SDE 的重要性采样与精确采样方法很有用（Beskos 等，2006a；Särkkä 和 Sottinen，2008）。

#fig("7.2", [用欧拉–丸山方法从条件 Ornstein–Uhlenbeck 模型抽取的样本轨迹（见例 7.12）。], width: 80%)

== 吉尔萨诺夫定理的一些直觉

本节旨在为上一节的吉尔萨诺夫定理提供一些直觉。我们不去推导一般定理，而只勾勒一个离散时间类比版本的推导。首先考虑离散时间布朗运动与带漂移布朗运动的概率密度之比。设 $beta(t_k)$ 是扩散系数为 $q$ 的布朗运动，在时刻 $t_0 = 0, t_1 = Delta t, t_2 = 2 Delta t, dots.c$ 采样。采样后的布朗运动是如下离散时间过程：
#eqn("7.63", $ beta(t_k) = beta(t_(k-1)) + beta_k, quad beta_k tilde cal(N)(0, Delta t q), $)
其联合概率密度可表示为
#eqn("7.64", $ p(beta(t_1), dots.c, beta(t_n)) &= product_(k=1)^n 1/sqrt(2 pi Delta t q) exp(-(beta(t_k) - beta(t_(k-1)))^2/(2 Delta t q)) \
&= product_(k=1)^n 1/sqrt(2 pi Delta t q) exp(-(beta_k^2)/(2 Delta t q)) = (1/sqrt(2 pi Delta t q))^n exp(-1/(2 Delta t q) sum_(k=1)^n beta_k^2). $)
现在设另一个过程定义为
#eqn("7.65", $ x(t_k) = x(t_(k-1)) + f_k Delta t + beta_k, quad beta_k tilde cal(N)(0, Delta t q), $)
其中 $f_k$ 是给定均值序列。我们乘了因子 $Delta t$，使其可视为方程 $dif x = f(t) dif t + dif beta$ 的离散时间类比。因此过程 $x$ 是过程 $beta$ 的带漂移版本。后者的概率密度为
#eqn("7.66", $ p(x(t_1), dots.c, x(t_n)) &= product_(k=1)^n 1/sqrt(2 pi Delta t q) exp(-(x(t_k) - x(t_(k-1)) - f_k Delta t)^2/(2 Delta t q)) \
&= product_(k=1)^n [1/sqrt(2 pi Delta t q) exp(-((beta_k - f_k Delta t)^2)/(2 Delta t q))] \
&= (1/sqrt(2 pi Delta t q))^n exp(-1/(2 Delta t q) sum_(k=1)^n beta_k^2 + 1/q sum_(k=1)^n f_k beta_k - 1/(2q) sum_(k=1)^n f_k^2 Delta t). $)
概率密度之比现在具有有趣的形式：
#eqn("7.67", $ (p(x(t_1), dots.c, x(t_n)))/(p(beta(t_1), dots.c, beta(t_n))) = exp(1/q sum_(k=1)^n f_k beta_k - 1/(2q) sum_(k=1)^n f_k^2 Delta t) approx Z_n (beta(t_1), dots.c, beta(t_n)), $)
它显式地只是驱动随机变量 $beta_k$（或等价地 $beta(t_k)$）与偏置 $f_k$ 的函数，而不是 $x(t_k)$ 取值的函数。另一个有趣之处是，取极限 $n -> oo$ 时该表达式似乎仍有意义。事实上，我们预期
#eqn("7.68", $ exp(1/q sum_(k=1)^n f_k beta_k - 1/(2q) sum_(k=1)^n f_k^2 Delta t) -> exp(1/q integral_0^t f(t) dif beta - 1/(2q) integral_0^t f^2 (t) dif t), $)
这确实成立，也是吉尔萨诺夫定理的精髓。事实还表明，可以让 $f$ 依赖过程 $beta$，公式仍成立，这对应推论 7.6 的结果。类似地，也可以推导漂移为 $g$ 与 $f$ 的过程之间的似然比，得到对应定理 7.4 的结果。

由于 $Z_n$ 只是密度之比，对任意函数 $h$ 的期望有如下性质：
#eqn("7.69", $ E[h(x(t_1), dots.c, x(t_n))] = E[Z_n (beta(t_1), dots.c, beta(t_n)) h(beta(t_1), dots.c, beta(t_n))]. $)
现在可以认为 $Z_n$ 通过
#eqn("7.70", $ tilde(p)(beta(t_1), dots.c, beta(t_n)) = Z_n (beta(t_1), dots.c, beta(t_n)) p(beta(t_1), dots.c, beta(t_n)) $)
定义了变换后的概率分布（或测度）。还有一个有趣的过程可定义为
#eqn("7.71", $ tilde(beta)(t_k) = beta(t_k) - sum^k f_k Delta t. $)
事实证明，在 $tilde(p)$ 定义的分布下，该过程是布朗运动，其意义是：对任意函数 $h$，
#eqn("7.72", $ E[Z_n (beta(t_1), dots.c, beta(t_n)) h(tilde(beta)(t_1), dots.c, tilde(beta)(t_n))] = E[h(beta(t_1), dots.c, beta(t_n))]. $)

== 杜布 $h$ 变换

杜布 $h$ 变换（参见例如 Rogers 和 Williams，2000a,b）可用于推导把一个 SDE 以其终点为条件后得到的 SDE。它还可用于消除 SDE 的漂移，以及分析命中时间（过程到达状态空间某子集的时间）和 SDE 的游程（Rogers 和 Williams，2000b）。$h$ 变换的主要思想是把原 SDE 的转移密度乘以适当项（涉及 $h$ 函数），从而构造与变换后转移密度对应的 SDE。

把 SDE 的转移密度记为 $p(bold(y), t' | bold(x), t) approx p(bold(y)(t') | bold(x)(t))$。设函数 $h(t, bold(x))$ 由空时正则性
#eqn("7.73", $ h(t, bold(x)) = integral p(bold(y), t + s | bold(x), t) h(t + s, bold(y)) dif bold(y) $)
定义。现在可定义另一个马尔可夫过程，其转移核 $p_h (bold(y), t' | bold(x), t) approx p(bold(y)(t') | bold(x)(t))$ 为
#eqn("7.74", $ p_h (bold(y), t + s | bold(x), t) = p(bold(y), t + s | bold(x), t) (h(t + s, bold(y)))/(h(t, bold(x))). $)
由性质 (7.73)，这确实是概率密度，因此定义了马尔可夫过程：
#eqn("7.75", $ integral p_h (bold(y), t + s | bold(x), t) dif bold(y) = integral p(bold(y), t + s | bold(x), t) (h(t + s, bold(y)))/(h(t, bold(x))) dif bold(y) = (h(t, bold(x)))/(h(t, bold(x))) = 1. $)
假设我们的 SDE 具有形式
#eqn("7.76", $ dif bold(x) = bold(f)(bold(x), t) dif t + bold(L)(bold(x), t) dif bold(beta). $)
注意 (7.73) 意味着 $h(t, bold(x))$ 满足 $cal(A)_t h = 0$，其中 $cal(A)_t$ 是当前 SDE 的广义生成元（定义 5.3）。利用这一性质，可把 $p_h$ 的生成元计算为
#eqn("7.77", $ cal(A)_h phi(bold(x)) &= lim_(s arrow.r #0) (E_h [phi(bold(x)(t + s))] - phi(bold(x)(t)))/s = lim_(s arrow.r #0) (E[phi(bold(x)(t + s)) h(t + s, bold(y))] - phi(bold(x)(t)) h(bold(x), t))/(s h(t, bold(x))) \
&= 1/(h(t, bold(x))) cal(A)_t {h(t, bold(x)) phi(bold(x))} \
&= sum_i (f_i (bold(x), t) + (bold(L)(bold(x), t) bold(Q) bold(L)^T (bold(x), t) nabla h(t, bold(x)))/(h(t, bold(x)))) (partial phi(bold(x)))/(partial x_i) + 1/2 sum_(i,j) (partial^2 phi(bold(x)))/(partial x_i partial x_j) [bold(L) bold(Q) bold(L)^T]_(i j), $)
这表明新的 $h$ 变换后的 SDE 为
#eqn("7.78", $ dif bold(x) = (bold(f)(bold(x), t) + (bold(L)(bold(x), t) bold(Q) bold(L)^T (bold(x), t) nabla h(t, bold(x)))/(h(t, bold(x)))) dif t + bold(L) dif bold(beta) = (bold(f)(bold(x), t) + bold(L)(bold(x), t) bold(Q) bold(L)^T (bold(x), t) nabla log h(t, bold(x))) dif t + bold(L) dif bold(beta). $)

可用上述结果使 SDE 以其终点为条件。

#defblock("定理 7.11", [假设有形式 (7.76) 的 SDE，并希望使其解在时刻 $t = T$ 命中 $bold(x)(T)$。$h$ 变换给出终点条件过程如下：
#eqx[$dif bold(x) = (bold(f)(bold(x), t) + bold(L)(bold(x), t) bold(Q) bold(L)^T (bold(x), t) nabla log p(bold(x)(T) | bold(x)(t))) dif t + bold(L)(bold(x), t) dif bold(beta),$]
其中 $nabla$ 理解为作用于变量 $bold(x)(t)$。])

*证明*　SDE 以终点为条件可由贝叶斯法则实现：
#eqn("7.80", $ p(bold(x)(t + s) | bold(x)(t), bold(x)(T)) = (p(bold(x)(T) | bold(x)(t + s), bold(x)(t)) p(bold(x)(t + s) | bold(x)(t)))/(p(bold(x)(T) | bold(x)(t))) = (p(bold(x)(T) | bold(x)(t + s)) p(bold(x)(t + s) | bold(x)(t)))/(p(bold(x)(T) | bold(x)(t))). $)
令
#eqn("7.81", $ h(t, bold(x)) = p(bold(x)(T) | bold(x)(t)). $)
可验证该 $h$ 也满足空时正则性 (7.73)：
#eqn("7.82", $ p(bold(x)(T) | bold(x)(t)) = integral p(bold(x)(t + s) | bold(x)(t)) p(bold(x)(T) | bold(x)(t + s)) dif bold(x)(t + s). $)
把 (7.81) 代入 (7.78) 即得定理结果。

#example("7.12", "条件 Ornstein–Uhlenbeck 过程", [
假设原过程是 Ornstein–Uhlenbeck 过程：
#eqn("7.83", $ dif x = -lambda x dif t + sigma dif beta, quad x(0) = 0, $)
并希望以 $x(T) = x_T$ 为条件，其中 $x_T = 5$、$T = 1$。则
#eqn("7.84", $ h(t, x) = cal(N)(x_T | a(t) x, Sigma(t)), $)
其中
#eqn("7.85", $ a(t) = exp(-lambda(T - t)), quad Sigma(t) = (sigma^2 q)/(2 lambda) [1 - exp(-2 lambda(T - t))]. $)
$h$ 变换给出
#eqn("7.86", $ (partial)/(partial x) log h(t, x) = (partial)/(partial x) [-1/2 log(2 pi Sigma(t)) - 1/(2 Sigma(t)) (x_T - a(t) x)^2] = (a(t))/(Sigma(t)) (x_T - a(t) x), $)
从而
#eqn("7.87", $ dif x = (-lambda x + (sigma^2 q a(t))/(Sigma(t)) (x_T - a(t) x)) dif t + sigma dif beta. $)
该 SDE 的解如图 7.2 所示。
])

也可用 $h$ 变换消除 SDE 的漂移：构造空时正则的 $h$，使
#eqn("7.88", $ bold(L)(bold(x), t) bold(Q) bold(L)^T (bold(x), t) nabla log h(t, bold(x)) = -bold(f)(bold(x), t), $)
从而抵消漂移。$h$ 变换的更多应用参见 Rogers 和 Williams（2000b）。

== 路径积分

给定路径积分形式的维纳测度 (7.15)，还可以定义泛函 $F[beta]$ 关于该测度的积分（即期望）。该期望可形式地写为路径积分
#eqn("7.89", $ E[F] = integral F[beta] exp(-1/2 integral_0^t dot(beta)^2 (tau) dif tau) product_(tau = 0)^t (dif beta(tau))/(sqrt(2 pi dif tau)). $)
直接计算这类积分的方法及其与 SDE 的联系可参见例如 Chaichian 和 Demichev（2001a）以及 Zinn-Justin（2002）的书。量子力学也可以用特殊类型的路径积分表述，但不是关于维纳测度，而是关于适当振荡测度的（参见例如 Feynman 和 Hibbs，2010；Chaichian 和 Demichev，2001a；Zinn-Justin，2002）。

由于（维纳）路径积分只是泛函的期望，有时可以用 SDE 方法计算或近似其值。当能构造一个 SDE，使该泛函可表示为解在某个时刻的函数（而非泛函）时，路径积分就归结为计算 SDE 解的期望，可用本书介绍的数值方法完成。下例说明了这一点。

#example("7.13", "路径积分", [
计算泛函
#eqn("7.90", $ F[beta] = exp(integral_0^t beta(s) dif s) $)
的路径积分。现在 $x_1 (t) = integral_0^t beta(s) dif s$ 可构造为
#eqn("7.91", $ dif x_1 = x_2 dif t, quad dif x_2 = dif beta $)
的解，由此 $x_1 = integral_0^t beta(s) dif s tilde cal(N)(0, t^3\/3)$。因此该泛函的路径积分为
#eqn("7.92", $ E[F] = integral exp(x_1) cal(N)(x_1 | 0, t^3\/3) dif x_1 = exp(t^3/6). $)
])

实践中，路径积分常常关于比维纳测度更一般的测度来计算。如前所述，整个量子力学都可以用关于适当定义测度的路径积分来表述。用于计算 SDE 矩的路径积分方法可参见例如 Chow 和 Buice（2015）。

== 费曼–卡茨公式

费曼–卡茨（Feynman–Kac）公式（参见例如 Øksendal，2003；Pardoux 和 Răscanu，2014）给出了偏微分方程（PDE）的解与某些 SDE 解期望之间的联系。本节通过推导标量费曼–卡茨公式展示一般思想，并在算法中给出更一般的多维结果。公式的一些近期推广可参见例如 Simon（2015）以及 Piiroinen 和 Simon（2016）。

首先考虑关于函数 $u(x, t)$ 的如下 PDE：
#eqn("7.93", $ (partial u)/(partial t) + f(x) (partial u)/(partial x) + 1/2 L^2 (x) (partial^2 u)/(partial x^2) = 0, quad u(x, T) = Psi(x), $)
其中 $f(x)$、$L(x)$、$Psi(x)$ 是给定函数，$T$ 是固定时刻。在区间 $[t_0, T]$ 上定义过程 $x(t)$：
#eqn("7.94", $ dif x = f(x) dif t + L(x) dif beta, quad x(t_0) = x_0, $)
即过程在时刻 $t_0$ 从给定 $x_0$ 开始。对 $u(x, t)$ 应用伊藤公式并回忆它满足 PDE (7.93)，得
#eqn("7.95", $ dif u &= (partial u)/(partial t) dif t + (partial u)/(partial x) dif x + 1/2 (partial^2 u)/(partial x^2) dif x^2 \
&= (partial u)/(partial t) dif t + (partial u)/(partial x) f(x) dif t + (partial u)/(partial x) L(x) dif beta + 1/2 (partial^2 u)/(partial x^2) L^2 (x) dif t \
&= underbrace(((partial u)/(partial t) + f(x) (partial u)/(partial x) + 1/2 L^2 (x) (partial^2 u)/(partial x^2)), = 0) dif t + (partial u)/(partial x) L(x) dif beta = (partial u)/(partial x) L(x) dif beta. $)
从 $t_0$ 积分到 $T$ 得
#eqn("7.96", $ u(x(T), T) - u(x(t_0), t_0) = integral_(t_0)^T (partial u)/(partial x) L(x) dif beta, $)
代入初始项与终端项得
#eqn("7.97", $ Psi(x(T)) - u(x_0, t_0) = integral_(t_0)^T (partial u)/(partial x) L(x) dif beta. $)
两边取期望并回忆任意伊藤积分的期望为零，整理得
#eqn("7.98", $ u(x_0, t_0) = E[Psi(x(T))]. $)
这意味着，对任意 $x_0$ 和 $t_0$，可通过从 $x_0$、时刻 $t_0$ 启动式 (7.94) 的过程并运行到时刻 $T$ 来求解 $u(x_0, t_0)$：解就是 $Psi(x(T))$ 在过程实现上的期望。

该思想也可推广到如下方程：
#eqn("7.99", $ (partial u)/(partial t) + f(x) (partial u)/(partial x) + 1/2 L^2 (x) (partial^2 u)/(partial x^2) - r u = 0, quad u(x, T) = Psi(x), $)
其中 $r$ 是正常数。相应 SDE 相同，但需对 $exp(r t) u(x, t)$ 而非 $u(x, t)$ 应用伊藤公式。所得费曼–卡茨方程为
#eqn("7.100", $ u(x_0, t_0) = exp(-r(T - t_0)) E[Psi(x(T))]. $)
实践中，该结果意味着可通过仿真式 (7.94) 的路径并计算经验平均 (7.100) 来求解 PDE (7.99)。结果还可大幅推广，但这里只推广到多维情形，以保持结果简洁而有用。更一般结果参见 Pardoux 和 Răscanu（2014）、Simon（2015）以及 Piiroinen 和 Simon（2016）。由此得到如下算法。

#algo("7.14", "用 SDE 仿真求解后向 PDE", [
如下后向 PDE 的解 $u(bold(x), t)$ 的近似
#eqx[$(partial u(bold(x), t))/(partial t) + sum_i (partial u(bold(x), t))/(partial x_i) f_i (bold(x), t) + 1/2 sum_(i,j) (partial^2 u(bold(x), t))/(partial x_i partial x_j) [bold(L) bold(Q) bold(L)^T]_(i j) - r u(bold(x), t) = 0,$]
其中 $bold(x) in RR^n$、$bold(Q) in RR^(s times s)$，边界条件
#eqx[$u(bold(x), T) = Psi(bold(x))$]
对任意固定 $(bold(x)_0, t_0)$ 可如下计算：
+ 从时刻 $t_0$ 到 $T$ 仿真如下 SDE 的 $N$ 个解：
  #eqx[$dif bold(x) = bold(f)(bold(x), t) dif t + bold(L)(bold(x), t) dif bold(beta), quad bold(x)(t_0) = bold(x)_0,$]
  其中 $bold(x)(t) in RR^n$，布朗运动 $bold(beta)(t) in RR^s$ 具有扩散矩阵 $bold(Q)$。
+ 由仿真估计如下期望：
  #eqx[$u(bold(x)_0, t_0) = exp(-r(T - t_0)) E[Psi(bold(x)(T))].$]
])

当系统时不变时，可令 $u(bold(x), t) approx u(bold(x), T - t)$，得到如下前向 PDE 算法（详见 Pardoux 和 Răscanu，2014）。

#algo("7.15", "用 SDE 仿真求解前向 PDE", [
如下前向 PDE 的解 $u(bold(x), t)$（$bold(x) in RR^n$、$bold(Q) in RR^(s times s)$）
#eqx[$(partial u(bold(x), t))/(partial t) = sum_i (partial u(bold(x), t))/(partial x_i) f_i (bold(x), t) + 1/2 sum_(i,j) (partial^2 u(bold(x), t))/(partial x_i partial x_j) [bold(L) bold(Q) bold(L)^T]_(i j) - r u(bold(x), t),$]
边界条件
#eqx[$u(bold(x), 0) = Psi(bold(x))$]
对任意固定 $(bold(x)_0, t_0)$ 可如下计算：
+ 从时刻 0 到 $t_0$ 仿真如下 SDE 的 $N$ 个解：
  #eqx[$dif bold(x) = bold(f)(bold(x)) dif t + bold(L)(bold(x)) dif bold(beta), quad bold(x)(0) = bold(x)_0,$]
  其中 $bold(x)(t) in RR^n$，$bold(beta)(t) in RR^s$ 具有扩散矩阵 $bold(Q)$。
+ 由仿真估计如下期望：
  #eqx[$u(bold(x)_0, t_0) = exp(-r t_0) E[Psi(bold(x)(t_0))].$]
])

费曼–卡茨公式还可用于求完全不含时间变量的边值问题的解（参见例如 Øksendal，2003；Pardoux 和 Răscanu，2014；Simon，2015；Piiroinen 和 Simon，2016）。下面只考虑标量情形，类似推导也适用于多维情形。此外，严格推导本节结果需要定义随机停时的概念，这里没有定义，因此在这个意义上推导相当启发式。

考虑如下定义在有限区域 $Omega$（边界 $partial Omega$）上的函数 $u(x)$ 的边值问题：
#eqn("7.109", $ f(x) (partial u)/(partial x) + 1/2 L^2 (x) (partial^2 u)/(partial x^2) = 0, quad u(x) = Psi(x), quad x in partial Omega. $)
同样按式 (7.94) 定义过程 $x(t)$。对 $u(x)$ 应用伊藤公式给出
#eqn("7.110", $ dif u = (partial u)/(partial x) dif x + 1/2 (partial^2 u)/(partial x^2) dif x^2 = underbrace((f(x) (partial u)/(partial x) + 1/2 L^2 (x) (partial^2 u)/(partial x^2)), = 0) dif t + (partial u)/(partial x) L(x) dif beta = (partial u)/(partial x) L(x) dif beta. $)
设 $T_e$ 是过程 $x(t)$ 首次离开区域 $Omega$ 的时刻。从 $t_0$ 积分到 $T_e$ 得
#eqn("7.111", $ u(x(T_e)) - u(x(t_0)) = integral_(t_0)^(T_e) (partial u)/(partial x) L(x) dif beta. $)
$u(x)$ 在边界上的值为 $Psi(x)$，且 $x(t_0) = x_0$，因此
#eqn("7.112", $ Psi(x(T_e)) - u(x_0) = integral_(t_0)^(T_e) (partial u)/(partial x) L(x) dif beta. $)
取期望并整理得
#eqn("7.113", $ u(x_0) = E[Psi(x(T_e))]. $)
即对任意 $x_0$，可通过在任意时刻 $t_0$ 从 $x(t_0) = x_0$ 启动式 (7.94) 中的过程 $x(t)$，并计算 $Psi(x(T_e))$ 在过程首次离开区域 $Omega$ 的出口点上的期望，来得到 $u(x_0)$。

同样可将推导推广到如下方程：
#eqn("7.114", $ f(x) (partial u)/(partial x) + 1/2 L^2 (x) (partial^2 u)/(partial x^2) - r u = 0, quad u(x) = Psi(x), quad x in partial Omega, $)
得到
#eqn("7.115", $ u(x_0) = exp(-r(T_e - t_0)) E[Psi(x(T_e))]. $)
推广到多维即得如下算法（进一步推广见 Pardoux 和 Răscanu，2014）。

#algo("7.16", "用 SDE 仿真求解边值问题", [
如下定义在区域 $bold(x) in Omega subset RR^n$ 上的椭圆 PDE 的解 $u(bold(x))$ 的近似
#eqx[$sum_i (partial u(bold(x)))/(partial x_i) f_i (bold(x)) + 1/2 sum_(i,j) (partial^2 u(bold(x)))/(partial x_i partial x_j) [bold(L) bold(Q) bold(L)^T]_(i j) - r u(bold(x), t) = 0,$]
其中 $bold(Q) in RR^(s times s)$，边界条件为在区域 $Omega$ 的边界 $partial Omega$ 上
#eqx[$u(bold(x)) = Psi(bold(x)), quad bold(x) in partial Omega,$]
对任意固定 $bold(x)_0$ 可如下计算：
+ 从时刻 $t_0$（例如 $t_0 = 0$）到首次离开区域 $Omega$ 的时间 $T_e$，仿真如下 SDE 的 $N$ 个解：
  #eqx[$dif bold(x) = bold(f)(bold(x)) dif t + bold(L)(bold(x)) dif bold(beta), quad bold(x)(t_0) = bold(x)_0.$]
  其中 $bold(x)(t) in RR^n$，布朗运动 $bold(beta)(t) in RR^s$ 具有扩散矩阵 $bold(Q)$。
+ 由仿真估计如下期望：
  #eqx[$u(bold(x)_0) = exp(-r(T_e - t_0)) E[Psi(bold(x)(T_e))].$]
])

下例说明算法 7.16 的用法。

#fig("7.3", [子图 (a) 为例 7.17 中椭圆 PDE 的蒙特卡洛解，(b) 为有限差分解，(c) 为有限差分与蒙特卡洛解之间的误差，子图 (d) 说明方法：仿真一组 Ornstein–Uhlenbeck 过程直到它们离开矩形区域。], width: 92%)

#example("7.17", "用 SDE 仿真求解椭圆 PDE", [
考虑如下 PDE：
#eqn("7.120", $ f_1 (x, y) (partial u(x, y))/(partial x) + f_2 (x, y) (partial u(x, y))/(partial y) + q/2 ((partial^2 u(x, y))/(partial x^2) + (partial^2 u(x, y))/(partial y^2)) - r u(x, y) = 0, $)
其中 $f_1 (x, y) = x\/10$、$f_2 (x, y) = y\/10$，在正方形 $[0, L]^2$ 上具有如下边界条件：
#eqn("7.121", $ u(x, 0) = sin(2 pi x), quad u(x, L) = 1 - x, quad u(0, y) = y, quad u(L, y) = sin(2 pi y). $)
参数取 $L = 1$、$q = 1\/10$、$r = 1$。基于费曼–卡茨的蒙特卡洛解与有限差分近似在图 7.3 中比较。蒙特卡洛解是在 $50 times 50$ 网格的每个点上从 Ornstein–Uhlenbeck 过程出发 100 条，用精确转移密度仿真直到碰到某条边界计算得到的。
])

== 习题

#exer("7.1", [考虑修正 Cox–Ingersoll–Ross 模型 (5.69)，用兰佩尔蒂变换
#eqn("7.122", $ h(x) = integral_0^x 1/(L(u)) dif u = integral_0^x 1/(alpha_2 sqrt(1 + u^2)) dif u $)
变为 $y(t) = h(x(t))$。用 $y(t)$ 过程改写原过程。])

#exer("7.2", [仿照例 7.10 的技巧推导 Ornstein–Uhlenbeck 过程的弱解。])

#exer("7.3", [利用吉尔萨诺夫定理推导 SDE 模型
#eqx[$dif x = sin(x) dif t + dif beta$]
的弱解，其中 $beta(t)$ 是标准布朗运动。])

#exer("7.4", [考虑例 7.12 给出的解：\
(a) 写出解作为 $t$ 的函数的均值与方差表达式。\
(b) 用欧拉–丸山方法数值检验解与你的均值、方差表达式一致。])

#exer("7.5", [推导 Beneš 模型 $dif x = tanh(x) dif t + dif beta$ 在条件 $x(T) = x_T$ 下的条件 SDE（类似例 7.12）。])

#exer("7.6", [用有限差分和 SDE 仿真求解如下 PDE 并检验结果一致。该 PDE 为
#eqx[$(partial^2 u(x, y))/(partial x^2) + (partial^2 u(x, y))/(partial y^2) = 0$]
边界条件为
#eqx[$u(x, -1) = cos(pi x\/2), quad u(x, 1) = -cos(pi x\/2), quad u(-1, y) = cos(pi y\/2), quad u(1, y) = -cos(pi y\/2).$]])
