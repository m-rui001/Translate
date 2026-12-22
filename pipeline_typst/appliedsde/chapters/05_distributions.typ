#import "../template.typ": *
#chap("5", "SDE 的概率分布与统计量")

SDE 的解是随机过程，因此其解具有特定的概率分布和统计量。本章首先简要讨论伊藤过程的鞅性质（完整理论参见例如 Rogers 和 Williams，2000a,b），并讨论与 SDE 统计量相关的生成元。然后推导福克–普朗克–柯尔莫哥洛夫方程，它是描述 SDE 解的概率密度演化的偏微分方程。我们还会讨论 SDE 的马尔可夫性质与转移密度，并推导 SDE 的均值、协方差及其他矩的一般方程。

== 鞅性质与 SDE 的生成元

本节讨论伊藤过程的鞅性质与生成元，它们是 SDE 理论分析中的重要概念。把伊藤过程 $bold(x)(t)$ 截至时刻 $t$ 的历史记为
#eqn("5.1", $ X_t = {bold(x)(tau) | 0 <= tau <= t}. $)
更正式地，伊藤过程的历史不应通过其显式路径定义，而应通过它生成的 $sigma$-代数定义（参见例如 Øksendal，2003）。随着 $t$ 增大，历史作为 $t$ 的函数称为\_滤子\_，即递增的 $sigma$-代数族。不过出于教学原因，这里只简单说伊藤过程的历史。

鞅的定义如下。

#defblock("定义 5.1", [（鞅）随机过程 $bold(x)(t)$ 若有界期望 $E[abs(bold(x)(t))] < oo$，并且满足
#eqx[$E[bold(x)(t) | X_s] = bold(x)(s), quad "对所有" t >= s,$]
则称为鞅。])

事实证明，所有伊藤积分都是鞅，这可从布朗运动本身也是鞅推出。然而，伊藤 SDE 的解只有在漂移 $bold(f)(bold(x), t) = bold(0)$ 时才是鞅。关于鞅及其在随机微积分中作用的更多信息，读者可参阅 Øksendal（2003）、Karatzas 和 Shreve（1991）以及 Rogers 和 Williams（2000a,b）的著作。

伊藤过程及更一般随机过程理论中的另一个有用概念是（无穷小）生成元。对于伊藤过程，其定义如下。

#defblock("定义 5.2", [（生成元）随机过程 $bold(x)(t)$ 对函数 $phi(bold(x))$ 的（无穷小）生成元可定义为
#eqx[$cal(A) phi(bold(x)) = lim_(s arrow.r #0) (E[phi(bold(x)(t + s))] - phi(bold(x)(t)))/s,$]
其中 $phi(⋅)$ 是适当正则的函数。对于定义为 SDE
#eqx[$dif bold(x) = bold(f)(bold(x), t) dif t + bold(L)(bold(x), t) dif bold(beta)$]
之解的伊藤过程，生成元（作用于某函数 $phi$）为
#eqx[$cal(A) phi(bold(x)) = sum_i (partial phi(bold(x)))/(partial x_i) f_i (bold(x), t) + 1/2 sum_(i,j) (partial^2 phi(bold(x)))/(partial x_i partial x_j) [bold(L)(bold(x), t) bold(Q) bold(L)^T (bold(x), t)]_(i j).$]
])

对于时不变随机过程（如时不变 SDE），也可以等价地定义
#eqn("5.6", $ cal(A) phi(bold(x)) = lim_(t arrow.r #0) (E[phi(bold(x)(t))] - phi(bold(x)(0)))/t, $)
这是经典定义，当 SDE 不显式依赖时间（即 $bold(f)(bold(x))$ 与 $bold(L)(bold(x))$ 只依赖 $bold(x)$）时二者等价。

我们还可对时变函数 $phi(bold(x), t)$ 定义类似算子。由于生成元经典上不是这样定义的，我们称该算子为\_广义生成元\_。

#defblock("定义 5.3", [（广义生成元）时变过程对时变函数 $phi(bold(x), t)$ 的广义（无穷小）生成元可定义为
#eqx[$cal(A)_t phi(bold(x), t) = lim_(s arrow.r #0) (E[phi(bold(x)(t + s), t + s)] - phi(bold(x)(t), t))/s,$]
对于时变 SDE
#eqx[$dif bold(x) = bold(f)(bold(x), t) dif t + bold(L)(bold(x), t) dif bold(beta)$]
的解，它由下式给出（注意开头出现的时间导数）：
#eqx[$cal(A)_t phi(bold(x), t) = (partial phi)/(partial t) + sum_i (partial phi)/(partial x_i) f_i (bold(x), t) + 1/2 sum_(i,j) (partial^2 phi)/(partial x_i partial x_j) [bold(L)(bold(x), t) bold(Q) bold(L)^T (bold(x), t)]_(i j).$]
])

== 福克–普朗克–柯尔莫哥洛夫方程

本节推导伊藤过程 $bold(x)(t)$ 的概率密度方程，其中过程定义为 SDE
#eqn("5.10", $ dif bold(x) = bold(f)(bold(x), t) dif t + bold(L)(bold(x), t) dif bold(beta) $)
的解，$bold(x)(t) in RR^n$ 是状态，$bold(f)(bold(x), t)$ 是给定向量值函数，$bold(L)(bold(x), t)$ 是给定矩阵值函数，$bold(beta)(t) in RR^s$ 是扩散矩阵为 $bold(Q)$ 的布朗运动。初始条件为 $bold(x)(t_0) tilde p(bold(x)(t_0))$，并假设与布朗运动独立。

相应的概率密度通常记为 $p(bold(x)(t))$，但本节为强调密度实际上是 $bold(x)$ 和 $t$ 两者的函数，有时写作 $p(bold(x), t)$。

#defblock("定理 5.4", [（福克–普朗克–柯尔莫哥洛夫方程）式 (5.10) 中 SDE 之解的概率密度 $p(bold(x), t)$ 满足如下偏微分方程（PDE）：
#eqx[$(partial p(bold(x), t))/(partial t) = -sum_i (partial)/(partial x_i) [f_i (bold(x), t) p(bold(x), t)] + 1/2 sum_(i,j) (partial^2)/(partial x_i partial x_j) {[bold(L)(bold(x), t) bold(Q) bold(L)^T (bold(x), t)]_(i j) p(bold(x), t)}.$]
该 PDE 在此称为福克–普朗克–柯尔莫哥洛夫（FPK）方程。在物理文献中它常称为福克–普朗克方程，在随机学中则是前向柯尔莫哥洛夫方程，因此得名。给定初始状态 $bold(x)(t_0)$ 上的概率密度 $p(bold(x)(t_0)) approx p(bold(x), t_0)$，该 PDE 是以时刻 $t = t_0$ 的 $p(bold(x), t_0)$ 为初始条件的初值问题。])

*证明*　设 $phi(bold(x))$ 是任意二次可微函数。由伊藤公式，$phi(bold(x)(t))$ 的伊藤微分为
#eqn("5.12", $ dif phi &= sum_i (partial phi)/(partial x_i) dif x_i + 1/2 sum_(i,j) (partial^2 phi)/(partial x_i partial x_j) dif x_i dif x_j \
&= sum_i (partial phi)/(partial x_i) f_i (bold(x), t) dif t + sum_i (partial phi)/(partial x_i) [bold(L)(bold(x), t) dif bold(beta)]_i + 1/2 sum_(i,j) (partial^2 phi)/(partial x_i partial x_j) [bold(L)(bold(x), t) bold(Q) bold(L)^T (bold(x), t)]_(i j) dif t. $)
两边对 $bold(x)$ 取期望并形式上除以 $dif t$，得
#eqn("5.13", $ (dif E[phi])/(dif t) = sum_i E[(partial phi)/(partial x_i) f_i (bold(x), t)] + 1/2 sum_(i,j) E[(partial^2 phi)/(partial x_i partial x_j) [bold(L)(bold(x), t) bold(Q) bold(L)^T (bold(x), t)]_(i j)]. $)
左边可写成
#eqn("5.14", $ (dif E[phi])/(dif t) = dif/(dif t) integral phi(bold(x)) p(bold(x), t) dif bold(x) = integral phi(bold(x)) (partial p(bold(x), t))/(partial t) dif bold(x). $)
回忆多维分部积分公式
#eqn("5.15", $ integral_Omega (partial u(bold(x)))/(partial x_i) v(bold(x)) dif bold(x) = integral_(partial Omega) u(bold(x)) v(bold(x)) n_i dif S - integral_Omega u(bold(x)) (partial v(bold(x)))/(partial x_i) dif bold(x), $)
其中 $bold(n)$ 是积分区域 $Omega$ 边界 $partial Omega$ 的外法向，$dif S$ 是其面积元。由于积分区域是整个 $RR^n$，右边边界项应消失，公式变为
#eqn("5.16", $ integral_Omega (partial u(bold(x)))/(partial x_i) v(bold(x)) dif bold(x) = -integral_Omega u(bold(x)) (partial v(bold(x)))/(partial x_i) dif bold(x). $)
对式 (5.13) 右边第一项，现在得到
#eqn("5.17", $ E[(partial phi)/(partial x_i) f_i (bold(x), t)] = integral (partial phi)/(partial x_i) f_i (bold(x), t) p(bold(x), t) dif bold(x) = -integral phi(bold(x)) (partial)/(partial x_i) [f_i (bold(x), t) p(bold(x), t)] dif bold(x), $)
其中使用了分部积分公式，取 $u(bold(x)) = phi(bold(x))$、$v(bold(x)) = f_i (bold(x), t) p(bold(x), t)$。对第二项，类似地有
#eqn("5.18", $ &E[(partial^2 phi)/(partial x_i partial x_j) [bold(L)(bold(x), t) bold(Q) bold(L)^T (bold(x), t)]_(i j)] \
&= integral (partial^2 phi)/(partial x_i partial x_j) [bold(L)(bold(x), t) bold(Q) bold(L)^T (bold(x), t)]_(i j) p(bold(x), t) dif bold(x) \
&= -integral (partial)/(partial x_j) { (partial phi)/(partial x_i) [bold(L) bold(Q) bold(L)^T]_(i j) p } dif bold(x) \
&= integral phi(bold(x)) (partial^2)/(partial x_i partial x_j) {[bold(L) bold(Q) bold(L)^T]_(i j) p} dif bold(x), $)
这里先取 $u(bold(x)) = partial phi \/ partial x_j$、$v(bold(x)) = [bold(L) bold(Q) bold(L)^T]_(i j) p(bold(x), t)$ 使用分部积分，再取 $u(bold(x)) = phi(bold(x))$ 使用一次。

把式 (5.14)、(5.17)、(5.18) 代入 (5.13)，得
#eqn("5.19", $ integral phi(bold(x)) (partial p(bold(x), t))/(partial t) dif bold(x) = -sum_i integral phi(bold(x)) (partial)/(partial x_i)[f_i p] dif bold(x) + 1/2 sum_(i,j) integral phi(bold(x)) (partial^2)/(partial x_i partial x_j){[bold(L) bold(Q) bold(L)^T]_(i j) p} dif bold(x), $)
也可写为
#eqn("5.20", $ integral phi(bold(x)) [(partial p)/(partial t) + sum_i (partial)/(partial x_i)[f_i p] - 1/2 sum_(i,j) (partial^2)/(partial x_i partial x_j){[bold(L) bold(Q) bold(L)^T]_(i j) p}] dif bold(x) = 0. $)
要使该式对任意 $phi(bold(x))$ 成立，方括号中的项必须为零，即得 FPK 方程。

#example("5.5", "扩散方程", [
在例 3.1 中，我们通过考虑小时间间隔内的随机布朗运动推导了扩散方程。注意布朗运动可定义为 SDE
#eqn("5.21", $ dif x = dif beta $)
的解。若把布朗运动的扩散常数取为 $q = 2 D$，则 FPK 方程化为
#eqn("5.22", $ (partial p)/(partial t) = D (partial^2 p)/(partial x^2), $)
与式 (3.7) 的结果相同。
])

当 SDE 与时间无关，即具有形式
#eqn("5.23", $ dif bold(x) = bold(f)(bold(x)) dif t + bold(L)(bold(x)) dif bold(beta), $)
时，FPK 方程的解常常收敛到满足 $partial p(bold(x), t) \/ partial t = 0$ 的稳态解。若把该稳态解记为 $p(bold(x))$，它应满足稳态 FPK 方程
#eqn("5.24", $ sum_i (partial)/(partial x_i)[f_i (bold(x)) p(bold(x))] - 1/2 sum_(i,j) (partial^2)/(partial x_i partial x_j){[bold(L)(bold(x)) bold(Q) bold(L)^T (bold(x))]_(i j) p(bold(x))} = 0. $)
虽然一般求解该方程很困难，但当 SDE 恰具有特殊形式
#eqn("5.25", $ dif bold(x) = 1/2 nabla v(bold(x)) dif t + dif bold(beta) $)
时，稳态概率密度 $p(bold(x))$ 是可解的，其中 $v(bold(x))$ 是势函数，使得漂移函数 $bold(f)(bold(x)) = nabla v(bold(x))$，$bold(beta)(t)$ 是扩散矩阵 $bold(Q) = q bold(I)$（$q > 0$）的布朗运动。我们有如下定理。

#defblock("定理 5.6", [（FPK 的稳态解）对应于 (5.25) 的 FPK 方程的稳态解为
#eqx[$p(bold(x)) = 1/Z exp(v(bold(x))\/q),$]
其中归一化常数
#eqx[$Z = integral exp(v(bold(x))\/q) dif bold(x).$]
])

对于更一般的稳态 FPK 解，读者可参阅 Gardiner（2004）。

#example("5.7", "Ornstein–Uhlenbeck 过程的稳态分布", [
Ornstein–Uhlenbeck 过程（见例 4.5）具有形式 (5.25)，其中 $v(x) = -lambda x^2$。因此稳态解应具有形式
#eqn("5.28", $ p(x) prop exp(-(lambda x^2)/q), $)
这是均值为零、方差为 $q\/(2 lambda)$ 的正态分布的概率密度。
])

== FPK 方程的算子表述

本节用算子理论讨论 FPK 方程的推导与解释。算子的视角让我们洞察上一节 FPK 推导中究竟发生了什么。定义两个函数 $phi$ 与 $psi$ 之间的 $L^2$ 内积如下：
#eqn("5.29", $ ⟨ phi, psi ⟩ = integral phi(bold(x)) psi(bold(x)) dif bold(x). $)
函数 $phi(bold(x)(t))$ 的期望现在可以用内积写为
#eqn("5.30", $ E[phi(bold(x)(t))] = ⟨ phi, p ⟩, $)
其中 $p = p(bold(x), t)$。这也意味着由伊藤公式推出的式 (5.13) 可紧凑地写为
#eqn("5.31", $ dif/(dif t) ⟨ phi, p ⟩ = ⟨ cal(A) phi, p ⟩, $)
其中 $cal(A)$ 是式 (5.5) 定义的生成元。

回忆算子 $cal(A)$ 关于给定内积的（形式）伴随算子是满足对一切 $phi$ 和 $psi$ 有
#eqn("5.32", $ ⟨ cal(A) phi, psi ⟩ = ⟨ phi, cal(A)^* psi ⟩ $)
的算子 $cal(A)^*$。利用伴随算子，式 (5.31) 可写为
#eqn("5.33", $ dif/(dif t) ⟨ phi, p ⟩ = ⟨ phi, cal(A)^* p ⟩. $)
由于 $phi$ 与时间无关，也可写为
#eqn("5.34", $ ⟨ phi, (partial p)/(partial t) ⟩ = ⟨ phi, cal(A)^* p ⟩. $)
因为 $phi$ 任意，上式成立只能有
#eqn("5.35", $ (partial p)/(partial t) = cal(A)^* p. $)
现在可以验证，伴随算子为
#eqn("5.36", $ cal(A)^* phi(bold(x)) = -sum_i (partial)/(partial x_i)[f_i (bold(x), t) phi(bold(x))] + 1/2 sum_(i,j) (partial^2)/(partial x_i partial x_j){[bold(L)(bold(x), t) bold(Q) bold(L)^T (bold(x), t)]_(i j) phi(bold(x))}, $)
这正是定理 5.4 的 FPK 方程中出现的算子，因此式 (5.35) 实际上就是 FPK 方程。上一节中我们通过直接分部积分推导了 $cal(A)$ 的伴随。也可以直接使用伴随算子的性质，如下例所示。

#example("5.8", "用算子伴随推导 FPK", [
考虑一维 SDE
#eqn("5.37", $ dif x = f(x) dif t + L(x) dif beta, $)
此时算子 $cal(A)$ 为
#eqn("5.38", $ cal(A) = f(x) partial/(partial x) + 1/2 L^2 (x) q partial^2/(partial x^2). $)
回忆如下 $L^2$ 伴随计算规则：
- 与函数 $f(x)$ 相乘的运算自伴（即该算子是自伴的）。
- 微分运算满足 $(partial \/ partial x)^* = -partial \/ partial x$，因此二阶导数算子自伴：$(partial^2 \/ partial x^2)^* = partial^2 \/ partial x^2$。
- 和的伴随为 $(A_1 + A_2)^* = A_1^* + A_2^*$，两个算子乘积的伴随为 $(A_1 A_2)^* = A_2^* A_1^*$。

于是得到
#eqn("5.39", $ ⟨ cal(A) phi, p ⟩ &= ⟨ f(x) partial/(partial x) phi + 1/2 L^2(x) q partial^2/(partial x^2) phi, p ⟩ \
&= ⟨ f(x) partial/(partial x) phi, p ⟩ + 1/2 q ⟨ L^2(x) partial^2/(partial x^2) phi, p ⟩ \
&= ⟨ partial/(partial x) phi, f(x) p ⟩ + 1/2 q ⟨ partial^2/(partial x^2) phi, L^2(x) p ⟩ \
&= ⟨ phi, -partial/(partial x) f(x) p ⟩ + 1/2 q ⟨ phi, partial^2/(partial x^2) L^2(x) p ⟩ \
&= ⟨ phi, -partial/(partial x) f(x) p + 1/2 q partial^2/(partial x^2) L^2(x) p ⟩, $)
由此恢复伴随算子
#eqn("5.40", $ cal(A)^* phi(x) = -partial/(partial x)[f(x) phi(x)] + 1/2 q partial^2/(partial x^2)[L^2 (x) phi(x)]. $)
])

注意式 (5.35) 类似于形如 $dif bold(x)(t) \/ dif t = cal(A) bold(x)(t)$ 的线性微分方程，可容易地解为 $bold(x)(t) = exp(cal(A)(t - t_0)) bold(x)(t_0)$，其中 $exp(⋅)$ 是矩阵指数。类似地，当 $cal(A)$ 不显式依赖时间时，可以（至少在形式上）把 FPK 的解表示为
#eqn("5.41", $ p(bold(x), t) = exp(cal(A)^* (t - t_0)) p(bold(x), t_0), $)
其中 $exp(⋅)$ 现在是算子的指数。算子 $exp(cal(A) t)$ 实际上是由算子 $cal(A)$ 生成的半群，它可以严格定义。该半群算子的核在物理学中有时称为传播子。

== SDE 的马尔可夫性质与转移密度

本节讨论伊藤过程的马尔可夫性质及相应的转移核。马尔可夫过程的定义如下。

#defblock("定义 5.9", [（马尔可夫过程）随机过程 $bold(x)(t)$ 称为马尔可夫过程，如果给定现在，其未来与过去独立：
#eqx[$p(bold(x)(t) | X_s) = p(bold(x)(t) | bold(x)(s)), quad "对所有" t >= s.$]
])

事实证明，所有伊藤过程（即伊藤随机微分方程的解）都是马尔可夫过程。证明可参见例如 Øksendal（2003，定理 7.1.2）。这意味着所有伊藤过程在概率意义上完全由转移密度 $p(bold(x)(t) | bold(x)(s))$ 刻画。转移密度也是 FPK 方程在时刻 $s$ 集中于 $bold(x)(s)$ 的退化（狄拉克 delta）初始密度下的解。

#defblock("定理 5.10", [（SDE 的转移密度）SDE (5.10) 的转移密度 $p(bold(x)(t) | bold(x)(s))$（$t >= s$）是 FPK 方程 (5.11) 在初始条件 $t = s$ 时 $p(bold(x)(t) | bold(x)(s)) = delta(bold(x)(t) - bold(x)(s))$ 下的解。更显式地，若把从 $bold(y)(s)$ 到 $bold(x)(t)$ 的转移密度记为 $p(bold(x), t | bold(y), s)$，则它满足
#eqx[$(partial p(bold(x), t | bold(y), s))/(partial t) = cal(A)^* p(bold(x), t | bold(y), s), quad p(bold(x), s | bold(y), s) = delta(bold(x) - bold(y)),$]
其中 $cal(A)^*$ 由式 (5.36) 定义。])

转移密度还满足另一个方程，即后向柯尔莫哥洛夫方程（回忆 FPK 也称为前向柯尔莫哥洛夫方程）。

#defblock("定理 5.11", [（后向柯尔莫哥洛夫方程）若把从 $bold(x)(s)$ 到 $bold(y)(t)$ 的转移密度记为 $p(bold(y), t | bold(x), s)$，则它满足后向柯尔莫哥洛夫方程
#eqx[$-(partial p(bold(y), t | bold(x), s))/(partial s) = cal(A) p(bold(y), t | bold(x), s), quad p(bold(y), s | bold(x), s) = delta(bold(y) - bold(x)),$]
其中 $cal(A)$ 是式 (5.5) 定义的生成元。])

一旦知道 SDE 的转移密度，还可利用马尔可夫性质给出 SDE 有限维分布的显式公式。

#defblock("注 5.12", [（SDE 的有限维分布）对任意有限时间指标集 $t_0 < t_1 < dots.c < t_T$，过程取值的联合分布（即有限维分布）由概率密度刻画：
#eqx[$p(bold(x)(t_0), bold(x)(t_1), dots.c, bold(x)(t_T)) = p(bold(x)(t_0)) product_(k=1)^T p(bold(x)(t_k) | bold(x)(t_(k-1))).$]
该结果在贝叶斯滤波理论（Särkkä，2013）中很重要，因为它表明具有离散时间观测的 SDE 模型上的贝叶斯滤波问题总能转化为等价的离散时间贝叶斯滤波问题。后面章节将回到这一点。])

#defblock("注 5.13", [（Chapman–Kolmogorov 方程）马尔可夫性质还意味着转移密度具有如下群性质。对任意三个时刻 $t_1 < t_2 < t_3$，有 Chapman–Kolmogorov 方程
#eqx[$p(bold(x)(t_3) | bold(x)(t_1)) = integral p(bold(x)(t_3) | bold(x)(t_2)) p(bold(x)(t_2) | bold(x)(t_1)) dif bold(x)(t_2).$]
虽然 Chapman–Kolmogorov 方程可由 FPK 方程推出，但也可以由它推出 FPK 方程，例如 Jazwinski（1970）就是这样做的。因此在这个意义上二者等价。])

== SDE 的均值与协方差

第 5.2 节推导了 FPK 方程，原则上它是状态的完整概率描述。状态分布的均值、协方差及其他矩都可从其解导出。然而，我们通常主要关心分布的均值与协方差，希望避免把求解 FPK 方程作为中间步骤。

观察第 5.2 节式 (5.13)，可将其解释为状态分布一般矩的方程。通过包含时间导数（即把右边的生成元替换为定义 5.3 中的广义生成元），该方程可推广到时变 $phi(bold(x), t)$：
#eqn("5.47", $ (dif E[phi])/(dif t) = E[(partial phi)/(partial t)] + sum_i E[(partial phi)/(partial x_i) f_i (bold(x), t)] + 1/2 sum_(i,j) E[(partial^2 phi)/(partial x_i partial x_j) [bold(L) bold(Q) bold(L)^T]_(i j)]. $)
若选择函数 $phi(bold(x), t) = x_u$（$bold(x)$ 的第 $u$ 个分量），则式 (5.47) 简化为
#eqn("5.48", $ (dif E[x_u])/(dif t) = E[f_u (bold(x), t)], $)
可看作状态均值各分量的微分方程。若把均值函数记为 $bold(m)(t) = E[bold(x)(t)]$，并选择函数 $phi(bold(x), t) = x_u x_v - m_u (t) m_v (t)$，则式 (5.47) 给出
#eqn("5.49", $ (dif E[x_u x_v - m_u (t) m_v (t)])/(dif t) = E[(x_v - m_v (t)) f_u (bold(x), t)] + E[(x_u - m_u (t)) f_v (bold(x), t)] + [bold(L)(bold(x), t) bold(Q) bold(L)^T (bold(x), t)]_(u v). $)
若把协方差记为 $bold(P)(t) = E[(bold(x)(t) - bold(m)(t))(bold(x)(t) - bold(m)(t))^T]$，则式 (5.48) 与 (5.49) 可写成如下矩阵形式：
#eqn("5.50", $ (dif bold(m))/(dif t) = E[bold(f)(bold(x), t)], $)
#eqn("5.51", $ (dif bold(P))/(dif t) = E[bold(f)(bold(x), t)(bold(x) - bold(m))^T] + E[(bold(x) - bold(m)) bold(f)^T (bold(x), t)] + E[bold(L)(bold(x), t) bold(Q) bold(L)^T (bold(x), t)], $)
它们分别是状态均值与协方差的微分方程。然而，这些方程本身在实践中无法直接使用，因为期望应关于状态的实际分布来取，而该分布由 FPK 方程的解给出。只有在高斯情形下，前两阶矩才真正刻画解。尽管在非线性情形下不能直接使用这些方程，它们仍为构造 SDE 的高斯近似提供了有用起点。

值得注意的是，由于 $E[E[bold(f)(bold(x), t)](bold(x) - bold(m))^T] = bold(0)$，可得
#eqn("5.52", $ E[bold(f)(bold(x), t)(bold(x) - bold(m))^T] = E[(bold(f)(bold(x), t) - E[bold(f)(bold(x), t)])(bold(x) - bold(m))^T], $)
因此协方差方程也可等价地写为
#eqn("5.53", $ (dif bold(P))/(dif t) &= E[(bold(f)(bold(x), t) - E[bold(f)(bold(x), t)])(bold(x) - bold(m))^T] \
&quad + E[(bold(x) - bold(m))(bold(f)(bold(x), t) - E[bold(f)(bold(x), t)])^T] + E[bold(L)(bold(x), t) bold(Q) bold(L)^T (bold(x), t)], $)
这在推导线性 SDE 的方程时很有用。

#example("5.14", "Ornstein–Uhlenbeck 过程的矩", [
再次考虑例 4.5 中已求解的 Ornstein–Uhlenbeck 过程：
#eqn("5.54", $ dif x = -lambda x dif t + sigma dif beta, quad x(0) = x_0, $)
其中 $lambda > 0$，$beta(t)$ 是扩散常数为 $q$ 的布朗运动。此时 $f(x) = -lambda x$，因此
#eqn("5.55", $ E[f(x)] = -lambda E[x] = -lambda m, quad E[f(x)(x - m)] = -lambda E[(x - m)^2] = -lambda P. $)
于是均值与方差的微分方程为
#eqn("5.56", $ (dif m)/(dif t) = -lambda m, quad (dif P)/(dif t) = -2 lambda P + sigma^2 q, $)
初始条件为 $m(0) = x_0$、$P(0) = 0$。由于 Ornstein–Uhlenbeck 过程的解是高斯过程，这两个矩就刻画了整个状态分布，其密度为
#eqn("5.57", $ p(x, t) approx p(x(t)) = cal(N)(x(t) | m(t), P(t)). $)
如前面讨论的，在非线性 SDE 情形下，均值和协方差微分方程往往是不封闭的：仅知道均值与协方差，无法计算方程右端的期望。下面给出一个这样的例子。
])

#example("5.15", "正弦扩散模型的矩", [
常用来演示 SDE 数值方法的一个非线性 SDE 例子是
#eqn("5.58", $ dif x = sin(x) dif t + dif beta, $)
其中 $beta(t)$ 是扩散常数为 $q$ 的布朗运动。均值与方差方程为
#eqn("5.59", $ (dif m)/(dif t) = E[sin(x)], quad (dif P)/(dif t) = 2 E[sin(x)(x - m)] + q. $)
仅知道 $x$ 的均值与方差，无法计算右端的期望，因为 $E[sin(x)]$ 依赖于 $x$ 的高阶矩，而不知道 $x$ 的完整分布就无法知道这些高阶矩：
#eqn("5.60", $ sin(x) = x - x^3/(3!) + x^5/(5!) - dots.c $)
有时即使过程非高斯，仍可能从一组封闭的微分方程解出均值与协方差。例如带乘性噪声的线性 SDE 就是如此。
])

#example("5.16", "布莱克–舒尔斯模型的统计量", [
考虑如下带乘性噪声的线性布莱克–舒尔斯 SDE（3.31）：
#eqn("5.61", $ dif x = mu x dif t + sigma x dif beta, $)
其中 $beta$ 是标准布朗运动。现在可以写出均值与方差方程：
#eqn("5.62", $ (dif m)/(dif t) = mu m, quad (dif P)/(dif t) = 2 mu P + sigma^2 P + sigma^2 m^2, $)
它们可解出每个时间步的解的均值与方差。然而，与加性噪声线性方程不同，该 SDE 的解不是高斯的。
])

== SDE 的高阶矩

也可以推导 SDE 高阶矩的微分方程。然而所需方程数量会迅速增大，因为若状态维数为 $n$，独立三阶矩的数量是状态维数的立方 $n^3$，四阶矩数量是四次 $n^4$，依此类推。一般的矩方程可参见例如 Socha（2008）的书。

为说明其思想，考虑标量 SDE
#eqn("5.63", $ dif x = f(x) dif t + L(x) dif beta. $)
回忆任意二次可微函数 $phi(x)$ 的期望满足
#eqn("5.64", $ (dif E[phi(x)])/(dif t) = E[(partial phi(x))/(partial x) f(x)] + q/2 E[(partial^2 phi(x))/(partial x^2) L^2 (x)]. $)
把它用于 $phi(x) = x^n$（$n >= 2$），得
#eqn("5.65", $ (dif E[x^n])/(dif t) = n E[x^(n-1) f(x, t)] + q/2 n(n - 1) E[x^(n-2) L^2 (x)], $)
原则上这给出了三阶矩、四阶矩等的方程。也可以为中心矩、累积量或拟矩推导类似的微分方程。然而，除非 $f(x)$ 与 $L(x)$ 是线性（或仿射）函数，$n$ 阶矩的方程会依赖于更高阶（大于 $n$）的矩。因此要实际计算所需期望，需要积分无穷多个矩方程，这在实践中不可能。该问题可用矩封闭方法近似解决，这类方法通常基于用适当的近似替代高阶矩（或累积量、拟矩）。例如可以把高于某阶的累积量设为零，或用其稳态值近似矩、累积量和拟矩（Socha，2008）。

在标量情形下，给定一组矩、累积量或拟矩，可以构造具有这些矩、累积量和拟矩的分布，例如最大熵分布（Cover 和 Thomas，2006）。遗憾的是，在多维情形下情况要复杂得多。

== 习题

#exer("5.1", [写出 Beneš SDE
#eqn("5.66", $ dif x = -tanh(x) dif t + dif beta, quad x(0) = 0, $)
的生成元 $cal(A)$，其中 $beta(t)$ 是标准布朗运动。])

#exer("5.2", [FPK 方程：\
(a) 写出 Beneš 方程 (5.66) 的 FPK 方程，并验证如下概率密度是它的解：
#eqx[$p(x, t) = 1/sqrt(2 pi t) cosh(x) exp(-x^2\/(2t)) exp(-t\/8).$]
(b) 画出 $t in [0, 5]$ 时概率密度的演化。\
(c) 用欧拉–丸山方法从该 SDE 仿真 1000 条轨迹，并目视检查在 $t = 5$ 时直方图与正确密度一致。])

#exer("5.3", [FPK 方程的数值解：用有限差分法求解式 (5.66) 中 Beneš SDE 的 FPK 方程。为简单起见，可选有限区间 $x in [-L, L]$，并使用狄利克雷边界条件 $p(-L, t) = p(L, t) = 0$。\
(a) 把区间分为 $n$ 个网格点，令 $h = 2L\/(n + 1)$。在网格上用
#eqx[$(partial p(x, t))/(partial x) approx (p(x + h, t) - p(x - h, t))/(2h), quad (partial^2 p(x, t))/(partial x^2) approx (p(x + h, t) - 2 p(x, t) + p(x - h, t))/(h^2)$]
近似 $p(x, t)$ 的偏导数。\
(b) 令 $bold(p)(t) = (p(h - L, t), p(2h - L, t), dots.c, p(n h - L, t))^T$，由上述近似构造形如
#eqx[$(dif bold(p))/(dif t) = bold(F) bold(p)$]
的方程。\
(c) 分别用 (i) 隐式后向欧拉法、(ii) 数值计算 $exp(bold(F) Delta t)$、(iii) 前向欧拉法求解上述方程，并检验结果与上一题的解一致。])

#exer("5.4", [考虑我们在例 3.2 中已讨论过的布朗运动朗之万模型（$m = 1$）：
#eqn("5.67", $ (dif^2 x)/(dif t^2) = -c (dif x)/(dif t) + w, quad x(0) = (dif x \/ dif t)(0) = 0, $)
其中 $c = 6 pi eta r$，白噪声 $w(t)$ 具有某谱密度 $q$。\
(a) 把上述模型解释为伊藤 SDE，并写成二维状态空间形式的 SDE。\
(b) 写出均值 $bold(m)(t)$ 与协方差 $bold(P)(t)$ 各元素的微分方程。说明均值为零，并求出协方差矩阵 $bold(P)(t)$ 的元素 $P_(11)(t)$、$P_(12)(t)$、$P_(21)(t)$、$P_(22)(t)$ 的闭式解。提示：先解 $P_(22)(t)$，再用它求 $P_(12)(t) = P_(21)(t)$，最后解 $P_(11)(t)$。\
(c) 求 $t -> oo$ 时的极限解 $P_(22)(t)$，并利用下式确定扩散系数（谱密度）$q$：
#eqx[$E[(dif x \/ dif t)^2] = (R T)/N.$]
(d) 画出 $P_(11)(t)$，说明它渐近趋于一条直线。计算 $t -> oo$ 时 $P_(11)(t)$ 的渐近解，并说明它给出朗之万的结果。])

#exer("5.5", [稳态 FPK 方程：证明式 (5.26) 是相应稳态 FPK 方程（式 5.24）的解。])

#exer("5.6", [在所谓的 Metropolis 调整朗之万蒙特卡洛方法中（参见例如 Girolami 和 Calderhead，2011），其思想是构造一个 SDE，使它的稳态解为给定的概率分布 $pi(x)$。\
(a) 构造形如 (5.25) 的 SDE，使稳态解为 Gamma 分布，其概率密度为
#eqx[$pi(x) = b^a/(Gamma(a)) x^(a-1) exp(-b x),$]
其中 $a, b > 0$ 为常数，伽马函数定义为 $Gamma(a) = integral_0^oo x^(a-1) exp(-x) dif x$。\
(b) 用欧拉–丸山方法仿真该 SDE，检验解确实稳定到该分布。])

#exer("5.7", [证明习题 5.1 中的算子 $cal(A)$ 是习题 5.2 中 FPK 方程的算子 $cal(A)^*$ 的伴随。])

#exer("5.8", [回忆均值回复 Ornstein–Uhlenbeck 过程为
#eqx[$dif x = kappa(theta - x) dif t + sigma dif beta(t), quad x(0) = x_0,$]
其中 $kappa$ 给出回复速度，$theta$ 是长期均衡，$sigma$ 代表波动率。\
(a) 回忆（习题 4.4）或求出完整解 $x(t)$。\
(b) 推导解的均值 $m(t)$ 与方差 $P(t)$ 的表达式。])

#exer("5.9", [Cox–Ingersoll–Ross（CIR）模型在金融中用于建模利率。模型为
#eqx[$dif x = (alpha_1 - alpha_2 x) dif t + alpha_3 sqrt(x) dif beta(t), quad x(0) = x_0 > 0,$]
其中 $alpha_1, alpha_2, alpha_3 > 0$。Cox–Ingersoll–Ross 模型的转移密度有闭式表达：考虑变换过程 $y(t) = 2 c x(t)$，其中 $c = 2 alpha_2 \/ (alpha_3^2 (1 - e^(alpha_2 t)))$。其转移密度是非中心 $chi^2$ 概率密度
#eqn("5.68", $ 1/2 exp(-(y + lambda)/2) (y/lambda)^(delta/4 - 1/2) I_(delta/2 - 1)(sqrt(lambda y)), $)
自由度为 $delta = 4 alpha_1 \/ alpha_3^2$，非中心参数为 $lambda = y_0 exp(-alpha_2 t)$。$I_alpha$ 表示第一类修正贝塞尔函数。推导原过程 $x(t)$ 的转移密度表达式。])

#exer("5.10", [证明修正 CIR 模型
#eqn("5.69", $ dif x = alpha_1 x dif t + alpha_2 sqrt(1 + x^2) dif beta, $)
其中 $alpha_1^2 > alpha_2^2$，具有正比于
#eqx[$1/(1 + x^2)^(1 + alpha_1 \/ alpha_2^2)$]
的稳态分布密度。重新参数化该密度，说明它实际上是学生 $t$ 分布的概率密度。])

#exer("5.11", [布莱克–舒尔斯模型的统计量：\
(a) 在给定初始条件 $m(0) = m_0$、$P(0) = P_0$ 下，求解微分方程 (5.62) 得到均值 $m(t)$ 与方差 $P(t)$。\
(b) 用欧拉–丸山方法验证你的解是正确的。])

#exer("5.12", [推导 Ornstein–Uhlenbeck 过程直到四阶的矩：\
(a) 通过求解矩微分方程；\
(b) 通过用均值与方差表示高斯过程的矩。])
