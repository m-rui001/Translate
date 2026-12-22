#import "../template.typ": *
#chap("11", "SDE 模型中的参数估计")

在 SDE 实际建模中经常出现的问题是参数估计。我们可能知道 SDE 的参数形式，但参数值未知；同时可能有一组实验数据，希望用来确定参数值。本章旨在概述这类问题的解，特别关注基于统计似然的推断方法，也给出其他类型方法的指引。

SDE 模型中的参数估计问题历史悠久，不同类型模型中的参数估计方法综述可参见例如 Nielsen 等（2000）、Sørensen（2004）、Särkkä 等（2015b）的文章，Jeisman（2005）与 Mbalawata（2014）的论文，以及 Rao（1999）与 Iacus（2008）的著作。对于部分观测系统，该问题与（离散时间）状态空间模型（或隐马尔可夫模型）中的参数估计密切相关，这类模型的参数估计方法已在 Särkkä（2013）与 Cappé 等（2005）的著作中总结。

== 参数估计方法概述

在这里考虑的典型设定中，有一个带（未知）参数向量 $theta = (theta_1, theta_2, dots.c, theta_d)$ 的 SDE：
#eqn("11.1", $ dif bold(x) = bold(f)(bold(x), t; theta) dif t + bold(L)(bold(x), t; theta) dif bold(beta), quad bold(x)(t_0) = bold(x)_0. $)
布朗运动的扩散矩阵 $bold(Q)(theta)$ 也可能依赖参数。此外，我们有一组 SDE 的观测。例如，可能在有限个时间点上已知状态 $bold(x)(t)$ 的值；或者只有状态的部分观测，且这些观测可能受噪声污染。

#example("11.1", "Ornstein–Uhlenbeck 模型中的参数", [
例如考虑 Ornstein–Uhlenbeck 过程
#eqn("11.2", $ dif x = -lambda x dif t + sigma dif beta, quad x(0) = x_0. $)
为参数估计，可假设参数 $lambda$ 与 $q$ 未知，即未知参数向量 $theta = (lambda, q)$。此外可假设已知 SDE 在时刻 $x(Delta t), x(2 Delta t), dots.c, x(T Delta t)$ 的取值，构成用于估计参数的数据。
])

若观测到有限个 SDE 取值，比如 $bold(x)(t_1), bold(x)(t_2), dots.c, bold(x)(t_T)$，SDE 参数估计的经典方法是最大似然（ML）方法。由于 SDE 的马尔可夫性质（参见第 5.4 节），可写出给定参数时观测值的似然如下：
#eqn("11.3", $ p(bold(x)(t_1), dots.c, bold(x)(t_T) | theta) = product_(k=0)^(T-1) p(bold(x)(t_(k+1)) | bold(x)(t_k); theta), $)
其中 $p(bold(x)(t_(k+1)) | bold(x)(t_k); theta)$ 是第 5.4 节讨论的 SDE 转移密度。在 ML 方法中，我们希望最大化前述似然表达式，或等价地最小化负对数似然：
#eqn("11.4", $ ell(theta) = -log p(bold(x)(t_1), dots.c, bold(x)(t_T) | theta) = -sum_(k=0)^(T-1) log p(bold(x)(t_(k+1)) | bold(x)(t_k); theta). $)
或者，给定似然，可使用直接对后验分布进行推断的贝叶斯方法：
#eqn("11.5", $ p(theta | bold(x)(t_1), dots.c, bold(x)(t_T)) = (p(bold(x)(t_1), dots.c, bold(x)(t_T) | theta) p(theta))/(p(bold(x)(t_1), dots.c, bold(x)(t_T))) prop p(theta) product_(k=0)^(T-1) p(bold(x)(t_(k+1)) | bold(x)(t_k); theta), $)
其中 $p(theta)$ 是先验分布，$prop$ 表示正比于某个常数。典型贝叶斯方法包括最大后验（MAP）估计、拉普拉斯近似、马尔可夫链蒙特卡洛及其他蒙特卡洛方法。

要使用 ML 或贝叶斯方法，需要能计算似然，而这通常很困难。因为似然依赖转移密度，而转移密度是 FPK 方程的解（见第 5.4 节），难以计算。若知道转移密度，则可显式计算似然——线性 SDE 确实如此。这类模型中的参数估计在第 11.3 节考虑。

对于一般多维非线性 SDE，无法求解 FPK，因而转移密度未知。此时典型做法是把 SDE 或似然中的转移密度替换为易处理的近似。例如可用已介绍的各种 SDE 离散化方法（伊藤–泰勒、随机龙格–库塔、线性化）构造转移密度可计算的离散时间 SDE 近似；另一种方式是直接用前几章介绍的高斯近似、埃尔米特展开或其他近似来近似 SDE 的转移密度。

本章还讨论部分观测与含噪观测的 SDE 模型。这类模型中我们不直接观测 $bold(x)(t_1), bold(x)(t_2), dots.c, bold(x)(t_T)$，而只观测其含噪版本，如 $bold(y)_k = bold(H) bold(x)(t_k) + bold(r)_k$，其中 $bold(H)$ 是某（可能奇异的）矩阵，$bold(r)_k tilde cal(N)(bold(0), bold(R))$ 是高斯噪声。更一般地，如上一章所述，观测可能来自条件分布 $p(bold(y)_k | bold(x)(t_k))$。这些模型中不能使用前面的似然表达式，而需要计算给定参数时测量的边缘似然 $p(bold(y)_1, bold(y)_2, dots.c, bold(y)_T | theta)$ 或相应后验分布 $p(theta | bold(y)_1, bold(y)_2, dots.c, bold(y)_T)$，至少精确到一个未知常数因子。为在这些模型中进行参数估计，需要把上一章的滤波与平滑方法作为参数估计方法的组成部分，以计算边缘似然或后验分布。

== 参数估计的计算方法

如前节所述，只要能计算似然 $p(bold(x)(t_1), bold(x)(t_2), dots.c, bold(x)(t_T) | theta)$ 或其负对数 $ell(theta) = -log p(bold(x)(t_1), dots.c, bold(x)(t_T) | theta)$，就有大量现成的计算方法来估计参数 $theta$。本节讨论其中几种：基于优化的方法与马尔可夫链蒙特卡洛（MCMC）方法。更多细节与更高级的计算方法参见 Luenberger 和 Ye（2008）、Liu（2001）、Brooks 等（2011）、Gelman 等（2013）以及 Särkkä（2013）的著作。

估计参数最简单的方法是关于参数值最大化测量值的似然，这可看作寻找最拟合数据的参数的方法。算法形式如下。

#algo("11.2", "ML 估计", [
SDE 参数的最大似然估计可通过寻找使式 (11.4) 定义的负对数似然 $ell(theta)$ 最小的参数向量 $theta_("ML")$ 得到：
#eqx[$theta_("ML") = argmin_theta ell(theta).$]
实践中，最小值可通过解析地令导数为零，或使用数值优化方法计算（参见例如 Luenberger 和 Ye，2008）。
])

在贝叶斯设定中，还可能有先验分布 $p(theta)$，它限制或加权可能的参数值。于是可用下式定义未归一化的负对数后验：
#eqn("11.7", $ ell_p (theta) = ell(theta) - log p(theta). $)
有了先验信息，ML 估计推广为算法 11.3 中的最大后验估计。

#algo("11.3", "MAP 估计", [
SDE 参数的 MAP 估计 $theta_("MAP")$ 可通过最小化式 (11.7) 定义的未归一化负对数后验得到：
#eqx[$theta_("MAP") = argmin_theta ell_p (theta).$]
])

基于似然推断的另一类完全不同的算法是 MCMC 方法。这类方法在贝叶斯分析中尤其常用（Gelman 等，2013；Särkkä，2013），但也有大量其他应用（Liu，2001；Brooks 等，2011）。

在 SDE 语境中，MCMC 的目标是从后验分布 (11.5) 生成样本。即不是通过单个最大值（MAP 估计）总结后验分布，而是从分布生成一组样本。这些样本可用于计算最佳参数估计（如后验均值）以及参数估计的不确定性（如后验协方差）。

最常见的 MCMC 方法是算法 11.4 中的 Metropolis–Hastings 算法。实现它只需能计算未归一化负对数后验 (11.7)。

#algo("11.4", "Metropolis–Hastings 算法", [
从分布 $p(theta) prop exp(-ell_p (theta))$ 生成样本的 Metropolis–Hastings（MH）算法如下：
+ 从任意初始分布抽取起点 $theta^((0))$。
+ 对每次迭代 $i = 1, 2, dots.c, N$：
  - 从提议分布采样候选点 $theta^*$：$theta^* tilde q(theta^* | theta^((i-1)))$。
  - 计算接受概率：$alpha_i = min(1, exp(ell_p (theta^((i-1))) - ell_p (theta^*)) (q(theta^((i-1)) | theta^*))/(q(theta^* | theta^((i-1)))) )$。
  - 生成均匀随机变量 $u tilde cal(U)(0, 1)$，若 $u <= alpha_i$ 则令 $theta^((i)) = theta^*$，否则 $theta^((i)) = theta^((i-1))$。
])

Metropolis 算法是 MH 的常用特例，其提议分布对称：$q(theta^((i-1)) | theta^*) = q(theta^* | theta^((i-1)))$。此时接受概率简化为
#eqn("11.12", $ alpha_i = min{1, exp(ell_p (theta^((i-1))) - ell_p (theta^*))}. $)
MH 算法基本上只有一个设计参数，即提议分布 $q(theta^* | theta)$。然而该分布几乎完全决定算法行为，以特定方式选取它可得到不同品牌的 MCMC 方法。详见 Brooks 等（2011）。

== 线性 SDE 模型中的参数估计

本节考虑线性 SDE 中的 ML 与贝叶斯推断。线性 SDE 的特殊之处在于转移密度是高斯的，因而可高效计算。某些简单情形下还可闭式计算参数的 ML（或 MAP）估计；更一般地则需借助上节概述的计算方法。

先从例 11.1 已见过的 Ornstein–Uhlenbeck 过程开始：
#eqn("11.13", $ dif x = -lambda x dif t + sigma dif beta, quad x(0) = x_0, $)
其中 $lambda$ 未知，$beta$ 的扩散常数 $q$ 未知。因此未知参数向量为 $theta = (lambda, q)$，并假设已在 $x(Delta t), x(2 Delta t), dots.c, x(T Delta t)$ 观测到 SDE 轨迹。

该 SDE 的转移密度为（回忆例 6.2）
#eqn("11.14", $ p(x(t + Delta t) | x(t)) = cal(N)(x(t + Delta t) | exp(-lambda Delta t) x(t), q/(2 lambda) [1 - exp(-2 lambda Delta t)]). $)
因此负对数似然可写为
#eqn("11.15", $ ell(lambda, q) = -sum_(k=0)^(T-1) [1/2 log((2 pi q)/(2 lambda)[1 - exp(-2 lambda Delta t)]) + (lambda)/(q[1 - exp(-2 lambda Delta t)])(x(t_(k+1)) - exp(-lambda Delta t) x(t_k))^2]. $)
不过，为实际计算 ML 估计，用如下参数重新参数化负对数似然更方便：
#eqn("11.16", $ a = exp(-lambda Delta t), quad Sigma = q/(2 lambda)[1 - exp(-2 lambda Delta t)], $)
从而给出
#eqn("11.17", $ ell(a, Sigma) = -sum_(k=0)^(T-1) [1/2 log(2 pi Sigma) + 1/(2 Sigma)(x(t_(k+1)) - a x(t_k))^2]. $)
令关于 $a$ 与 $Sigma$ 的导数为零，得
#eqn("11.18", $ a_("ML") = (sum_(k=0)^(T-1) x(t_k) x(t_(k+1)))/(sum_(k=0)^(T-1) x(t_k) x(t_k)), quad Sigma_("ML") = 1/T sum_(k=0)^(T-1) (x(t_(k+1)) - a_("ML") x(t_k))^2, $)
用原参数 $lambda$、$q$ 表示即得最终 ML 估计：
#eqn("11.19", $ lambda_("ML") = -1/(Delta t) log((sum_(k=0)^(T-1) x(t_k) x(t_(k+1)))/(sum_(k=0)^(T-1) x(t_k) x(t_k))), quad q_("ML") = 1/T (2 lambda_("ML")/(1 - exp(-2 lambda_("ML") Delta t)) sum_(k=0)^(T-1) (x(t_(k+1)) - exp(-lambda_("ML") Delta t) x(t_k))^2. $)

原则上也可对更一般的 LTI SDE
#eqn("11.20", $ dif bold(x) = bold(F)(theta) bold(x) dif t + bold(L)(theta) dif bold(beta), quad bold(x)(0) = bold(x)_0 $)
做类似推断，其中布朗运动向量 $bold(beta)$ 的扩散矩阵为 $bold(Q)(theta)$。在 $bold(x)(Delta t), bold(x)(2 Delta t), dots.c, bold(x)(T Delta t)$ 采样，得负对数似然
#eqn("11.21", $ ell(bold(A), bold(Sigma)) = sum_(k=0)^(T-1) [1/2 log abs(2 pi bold(Sigma)) + 1/2 (bold(x)(t_(k+1)) - bold(A) bold(x)(t_k))^T bold(Sigma)^(-1) (bold(x)(t_(k+1)) - bold(A) bold(x)(t_k))], $)
其中已用
#eqn("11.22", $ bold(A) = exp(bold(F)(theta) Delta t), quad bold(Sigma) = integral_0^(Delta t) exp(bold(F)(theta)(Delta t - tau)) bold(L)(theta) bold(Q)(theta) bold(L)^T (theta) exp(bold(F)(theta)(Delta t - tau))^T dif tau $)
写出。令关于 $bold(A)$ 与 $bold(Sigma)$ 的导数为零，得
#eqn("11.23", $ bold(Sigma)_("ML") = 1/T sum_(k=0)^(T-1) (bold(x)(t_(k+1)) - bold(A) bold(x)(t_k))(bold(x)(t_(k+1)) - bold(A) bold(x)(t_k))^T, quad bold(A)_("ML") = (sum_(k=0)^(T-1) bold(x)(t_(k+1)) bold(x)^T (t_k))(sum_(k=0)^(T-1) bold(x)(t_k) bold(x)^T (t_k))^(-1), $)
之后还需由式 (11.23) 解出 $theta$。遗憾的是，当参数 $theta$ 非平凡地出现在 $bold(A)$ 与 $bold(Q)$ 中时，该解很少可能，甚至往往不存在。

上述一般 $bold(A)$、$bold(Q)$ 的推导未考虑 $theta$ 的维数可能显著低于 $bold(A)$、$bold(Q)$，因此除非能由 $bold(A)$、$bold(Q)$ 唯一解出参数，否则得不到正确的 ML 估计。此外，采样周期 $Delta t$ 往往不是常数，SDE 也可能是时变的，SDE 中还可能有未知偏移函数。对于一般形式的线性 SDE
#eqn("11.24", $ dif bold(x) = bold(F)(t; theta) bold(x) dif t + bold(u)(t; theta) dif t + bold(L)(t; theta) dif bold(beta), $)
建议直接考虑负对数似然，一般形式为
#eqn("11.25", $ ell(theta) = sum_(k=0)^(T-1) [1/2 log abs(2 pi bold(Sigma)_k (theta)) + 1/2 (bold(x)(t_(k+1)) - bold(A)_k (theta) bold(x)(t_k) - bold(u)_k (theta))^T bold(Sigma)_k^(-1)(theta)(bold(x)(t_(k+1)) - bold(A)_k (theta) bold(x)(t_k) - bold(u)_k (theta))], $)
其中 $bold(A)_k (theta)$、$bold(u)_k (theta)$、$bold(Sigma)_k (theta)$ 分别由式 (6.9)、(6.10)、(6.11) 给出。现在可用数值优化方法求负对数似然的最小值（例如 Luenberger 和 Ye，2008）。为此还需计算关于参数的导数，困难在于推导偏导数 $partial bold(A)_k (theta) \/ partial theta_i$、$partial bold(u)_k (theta) \/ partial theta_i$ 与 $partial bold(Sigma)_k (theta) \/ partial theta_i$；这可用矩阵分式分解完成（参见例如 Mbalawata 等，2013）。

式 (11.25) 的负对数似然表达式也允许使用贝叶斯参数估计方法。因为由式 (11.7)，参数的后验分布可写为
#eqn("11.26", $ p(theta | bold(x)(t_1), bold(x)(t_2), dots.c, bold(x)(t_T)) prop p(theta) exp(-ell(theta)) = exp(-ell_p (theta)), $)
其中 $p(theta)$ 是先验分布。该未归一化后验分布可代入各种 MCMC 方法（参见例如 Brooks 等，2011），或通过数值优化最小化其负对数计算 MAP 估计（或拉普拉斯近似；见 Gelman 等，2013）（例如 Luenberger 和 Ye，2008）。

#fig("11.1", [例 11.5 中 Ornstein–Uhlenbeck 模型的后验计算。(a) 为用于后验计算的模拟数据（$lambda = 1\/2$，$q = 1$）；(b) 为后验分布及 ML/MAP 估计 $lambda_("MAP") = 0.80$、$q_("MAP") = 0.99$；(c) 为用 Metropolis–Hastings 生成的后验 MCMC 样本。], width: 92%)

#example("11.5", "Ornstein–Uhlenbeck 模型的精确参数估计", [
使用精确负对数似然 (11.15) 与均匀先验，Ornstein–Uhlenbeck 模型
#eqn("11.27", $ dif x = -lambda x dif t + sigma dif beta, quad x(0) = 0 $)
的参数 $lambda$ 与 $q$ 的后验分布如图 11.1 所示，用于后验的数据也一并展示。数据用 $lambda = 1\/2$、$q = 1$ 生成，采样周期 $Delta t = 1\/10$，共 100 个点。
])

== 近似似然方法

对于式 (11.1) 的一般非线性 SDE，额外挑战是转移密度的计算难以实现。这也使参数估计更难，因为无法计算式 (11.3) 中的似然或式 (11.4) 中的负对数似然。

在近似似然方法中，我们用近似替换似然，更具体地说是替换用于计算似然的转移密度。一种方法是用转移密度可计算的连续或离散时间系统近似 SDE，可使用第 8 章讨论的各种 SDE 仿真与离散化方法。

例如，回忆算法 8.1 中欧拉–丸山方法的一步为
#eqn("11.28", $ hat(bold(x))(t_(k+1)) = hat(bold(x))(t_k) + bold(f)(hat(bold(x))(t_k), t_k; theta) Delta t + bold(L)(hat(bold(x))(t_k), t_k; theta) bold(beta)_k, $)
其中 $bold(beta)_k tilde cal(N)(bold(0), bold(Q)(theta) Delta t)$。它具有高斯转移密度，从而给出近似
#eqn("11.29", $ p(bold(x)(t_(k+1)) | bold(x)(t_k); theta) approx cal(N)(bold(x)(t_(k+1)) | bold(x)(t_k) + bold(f)(bold(x)(t_k), t_k; theta) Delta t, bold(L)(bold(x)(t_k), t_k; theta) bold(Q)(theta) bold(L)^T (bold(x)(t_k), t_k; theta) Delta t). $)
于是式 (11.3) 中似然的近似为
#eqn("11.30", $ p(bold(x)(t_1), dots.c, bold(x)(t_T) | theta) approx product_(k=0)^(T-1) cal(N)(bold(x)(t_(k+1)) | bold(x)(t_k) + bold(f)(bold(x)(t_k), t_k; theta) Delta t, bold(L)(bold(x)(t_k), t_k; theta) bold(Q)(theta) bold(L)^T (bold(x)(t_k), t_k; theta) Delta t), $)
负对数似然 (11.4) 的近似则为
#eqn("11.31", $ hat(ell)(theta) &= sum_(k=0)^(T-1) [1/2 log abs(2 pi bold(L)(bold(x)(t_k), t_k; theta) bold(Q)(theta) bold(L)^T (bold(x)(t_k), t_k; theta) Delta t) \
&quad + 1/2 (bold(x)(t_(k+1)) - bold(x)(t_k) - bold(f)(bold(x)(t_k), t_k; theta) Delta t)^T (bold(L) bold(Q) bold(L)^T Delta t)^(-1) \
&quad times (bold(x)(t_(k+1)) - bold(x)(t_k) - bold(f)(bold(x)(t_k), t_k; theta) Delta t)], $)
其精度与欧拉–丸山方法一样（不）精确——因此预期只在 $Delta t$ 较小时有效。类似地，可用 Milstein 一步或更高阶伊藤–泰勒展开方法、强或弱龙格–库塔及相关方法近似 SDE。唯一限制是需能计算离散时间近似对应的转移密度。算法形式如下。

#algo("11.6", "基于离散化的近似似然估计", [
基于 SDE 离散化的近似似然参数估计可如下进行：
+ 使用欧拉–丸山、伊藤–泰勒展开或随机龙格–库塔等 SDE 离散化构造 SDE 的离散时间近似。
+ 设 $hat(p)(bold(x)(t_(k+1)) | bold(x)(t_k); theta)$ 是离散时间近似的转移密度，近似负对数似然为
  #eqx[$hat(ell)(theta) = -sum_(k=0)^(T-1) log hat(p)(bold(x)(t_(k+1)) | bold(x)(t_k); theta).$]
+ 用前述近似 $hat(ell)$ 替换精确似然 $ell$，进行最大似然估计或任意形式的贝叶斯估计。
])

除直接近似 SDE 外，也可近似其转移密度。一种一般的转移密度近似方法是高斯近似，可使用第 9.1、9.2、9.3 节考虑的高斯与线性化近似，或用第 9.4 节所述前两阶矩的泰勒级数展开。甚至欧拉–丸山也具有这种形式，尽管更高阶伊藤–泰勒方法通常没有。最终得到形式如下的转移密度近似：
#eqn("11.33", $ p(bold(x)(t_(k+1)) | bold(x)(t_k); theta) approx cal(N)(bold(x)(t_(k+1)) | bold(mu)(bold(x)(t_k), Delta t; theta), bold(Sigma)(bold(x)(t_k), Delta t; theta)), $)
再把它代入似然表达式。于是得到如下算法。

#algo("11.7", "高斯近似似然参数估计", [
基于高斯近似的近似似然参数估计可如下进行：
+ 使用线性化、矩近似或其他方法，构造 $p(bold(x)(t_(k+1)) | bold(x)(t_k); theta)$ 的高斯近似的均值 $bold(mu)(bold(x)(t_k), Delta t; theta)$ 与协方差 $bold(Sigma)(bold(x)(t_k), Delta t; theta)$。
+ 近似负对数似然为
  #eqx[$hat(ell)(theta) = -sum_(k=0)^(T-1) log cal(N)(bold(x)(t_(k+1)) | bold(mu)(bold(x)(t_k), Delta t; theta), bold(Sigma)(bold(x)(t_k), Delta t; theta)) = sum_(k=0)^(T-1) [1/2 log abs(2 pi bold(Sigma)) + 1/2 (bold(x)(t_(k+1)) - bold(mu))^T bold(Sigma)^(-1)(bold(x)(t_(k+1)) - bold(mu))].$]
+ 用前述近似替换精确似然，进行最大似然估计或任意形式的贝叶斯估计。
])

注意，近似前述高斯近似均值与协方差的一种方式是取 SDE 的条件均值 $E[bold(x)(t_(k+1)) | bold(x)(t_k)]$ 与协方差 $"Cov"[bold(x)(t_(k+1)) | bold(x)(t_k)]$，即矩匹配。然而这未必总能给出整个似然的最佳近似（参见 Archambeau 和 Opper，2011；García-Fernández 等，2017；Tronarp 等，2018）。

并非所有转移密度都能近似为高斯，例如多峰时。此时可使用非高斯近似，如第 9.5 节考虑的埃尔米特展开。也可像第 9.6 节所述用有限差分或 Galerkin 方法数值求解 FPK 偏微分方程，同样得到转移密度的近似。第 9.4 节的泰勒级数展开也可用于近似转移密度的矩，而给定矩即可构造密度的最大熵近似（Cover 和 Thomas，2006）。第 9.7 节的仿真似然方法原本也正是为此目的提出的。于是得到如下算法。

#algo("11.8", "非高斯近似似然估计", [
基于转移密度近似的非高斯近似似然参数估计可如下进行：
+ 用适当方法（前述方法之一）构造转移密度的参数化近似 $hat(p)(bold(x)(t_(k+1)) | bold(x)(t_k); theta)$，然后近似负对数似然为
  #eqx[$hat(ell)(theta) = -sum_(k=0)^(T-1) log hat(p)(bold(x)(t_(k+1)) | bold(x)(t_k); theta).$]
+ 用前述近似 $hat(ell)$ 替换精确似然 $ell$，进行最大似然估计或任意形式的贝叶斯估计。
])

#fig("11.2", [欧拉–丸山近似对例 11.9 中 Ornstein–Uhlenbeck 模型参数后验分布的影响。(a)、(b) 为精确后验及其 MCMC 样本，(c)、(d) 为相应的近似。欧拉–丸山近似下的参数点估计为 $hat(lambda)_("MAP") = 0.77$、$hat(q)_("MAP") = 0.91$，而精确后验下为 $lambda_("MAP") = 0.80$、$q_("MAP") = 0.99$。], width: 92%)

#example("11.9", "Ornstein–Uhlenbeck 模型的近似参数估计", [
用例 11.5 的参数估计问题，采用基于欧拉–丸山转移密度近似的近似似然方法重复。图 11.2 比较了精确与近似后验。由图可见，近似的影响是参数间相关性的丧失。
])

== 间接观测 SDE 的似然方法

本章到目前为止假定状态 $bold(x)(t_1), bold(x)(t_2), bold(x)(t_3), dots.c$ 已被完美测量。然而如第 10 章所见，许多实际问题中我们不直接观测状态，而只看到与状态间接相关且含噪声的测量 $bold(y)_1, bold(y)_2, dots.c$。事实证明，滤波与平滑方法可与参数估计方法结合，从而从这种间接、含噪测量中估计参数。这类 SDE 模型方法已在例如 Singer（2002）、Mbalawata 等（2013）、Särkkä 等（2015b）中提出，其离散时间类比见 Cappé 等（2005）与 Särkkä（2013）。不过其思想至少可追溯到 Schweppe（1965）与 Jazwinski（1970）。

假设模型具有形式
#eqn("11.36", $ dif bold(x) = bold(f)(bold(x), t; theta) dif t + bold(L)(bold(x), t; theta) dif bold(beta)(t), quad bold(y)_k tilde p(bold(y)_k | bold(x)(t_k); theta), $)
其中 $theta$ 是系统的未知参数向量。这是连续–离散模型，第 10.5 节已为其发展了两类贝叶斯滤波器。解的关键在于注意到式 (10.54) 中作为贝叶斯滤波方程副产品的归一化常数 $Z_k$ 实际上是
#eqn("11.37", $ Z_k (theta) = integral p(bold(y)_k | bold(x)(t_k); theta) p(bold(x)(t_k) | bold(y)_1, dots.c, bold(y)_(k-1); theta) dif bold(x)(t_k) = p(bold(y)_k | bold(y)_1, dots.c, bold(y)_(k-1); theta). $)
现在可用预测误差分解表示边缘似然：
#eqn("11.38", $ p(bold(y)_1, dots.c, bold(y)_T | theta) = product_(k=1)^T p(bold(y)_k | bold(y)_1, dots.c, bold(y)_(k-1); theta) = product_(k=1)^T Z_k (theta). $)
因此，只要能计算或准确近似 $Z_k (theta)$ 各项，就可得到（边缘）负对数似然的表达式：
#eqn("11.39", $ ell(theta) = -log p(bold(y)_1, dots.c, bold(y)_T | theta) = -sum_(k=1)^T log Z_k (theta). $)
对线性高斯模型，可用卡尔曼滤波器精确计算这些似然；对非线性非高斯模型则需近似。幸运的是，可用于近似连续–离散滤波的同一批近似也能给出 $Z_k (theta)$ 各项的近似。

所得似然表达式或近似可进一步用 MCMC 等方法优化或采样。更多信息参见 Särkkä（2013）、Mbalawata 等（2013）与 Särkkä 等（2015b）。

== 期望最大化、变分贝叶斯及其他方法

还有许多本章未讨论的参数估计方法。例如未考虑估计函数方法、广义矩方法，以及基于近似连续时间估计量的方法。更多细节参见 Rao（1999）和 Iacus（2008）的书。我们也只考虑了参数模型，尽管漂移函数等的非参数估计也是可能的（见第 12.6 节及 Rao，1999；Ruttor 等，2013）。

上节的间接观测情形还衍生出许多其他 SDE 参数估计方法族。例如，期望最大化方法可用于近似离散时间状态空间模型的最大似然方法（如 Shumway 和 Stoffer，1982；Särkkä，2013；Kokkala 等，2016）。不过只要先离散化模型，这些方法也直接适用于连续–离散 SDE 模型。所谓变分贝叶斯方法（例如 Šmídl 和 Quinn，2006）在 SDE 离散化后也可用于 SDE 语境。Archambeau 和 Opper（2011）还发展了可直接用于估计 SDE 参数的变分贝叶斯方法。

== 习题

#exer("11.1", [考虑如下未知参数 $theta$ 的问题：$x_k = theta + r_k$，$k = 1, 2, dots.c, T$，其中 $r_k tilde cal(N)(0, sigma)$ 独立。\
(a) 给定测量 $x_1, x_2, dots.c, x_T$，推导 $theta$ 的 ML 估计。\
(b) 固定 $theta = 1$、$sigma = 1$，从上述模型仿真一组数据，计算 ML 估计。它与真值有多接近？\
(c) 画出负对数似然作为参数 $theta$ 的函数。最大值是否接近真值？])

#exer("11.2", [假设式 (11.40) 中有高斯先验密度 $p(theta) = cal(N)(theta | 0, sigma_theta^2)$。\
(a) 推导 $theta$ 的 MAP 估计。\
(b) 估计作为 $sigma_theta$ 的函数如何表现？\
(c) 固定 $theta = 1$、$sigma = 1$、$sigma_theta = 2$，从模型仿真数据并计算 MAP 估计。它与真值有多接近？\
(d) 画出参数的后验分布。真值是否充分落在分布支撑内？])

#exer("11.3", [用 MCMC 估计式 (11.40) 中的参数 $theta$：\
(a) 固定 $theta = 1$、$sigma = 1$、$sigma_theta = 2$，从式 (11.40)（带先验）仿真数据。\
(b) 实现用于采样参数 $theta$ 的 MH 算法。使用高斯提议分布 $q(theta^* | theta) = cal(N)(theta^* | theta, sigma_q^2)$，并选择 $sigma_q$ 使约 1\/4 的提议被接受。\
(c) 画出真实后验分布与样本直方图。结果是否一致？])

#exer("11.4", [补全 Ornstein–Uhlenbeck ML 估计推导的细节：\
(a) 由 (11.17) 推导式 (11.18)。\
(b) 推导式 (11.19)。])

#exer("11.5", [在维纳速度模型语境中考虑参数估计 (11.23)。假设唯一未知量是 $q$：\
(a) 回忆例 6.3 中 $bold(A)(Delta t)$ 与 $bold(Sigma)(Delta t)$ 的表达式。\
(b) 选取某 $Delta t$ 与 $q$，从该例的精确离散时间模型仿真数据。\
(c) 用式 (11.23) 计算估计 $bold(A)_("ML")$ 与 $bold(Sigma)_("ML")$。\
(d) $bold(A)$ 的估计是否与正确值匹配？能否由 $bold(Sigma)$ 的估计确定参数 $q$？])

#exer("11.6", [利用上题数据，通过负对数似然表达式 (11.25) 数值求 ML 估计来估计 $q$。])

#exer("11.7", [仍用相同数据，用 MH 算法从后验分布生成样本，估计参数 $q$ 的后验分布（$q > 0$ 上均匀先验 $p(q) prop 1$）。使用对数变换 $phi = log q$，它把均匀先验变为 $p(phi) prop exp(phi)$。])

#exer("11.8", [用矩阵分式分解推导式 (11.25) 的导数（参见例如 Mbalawata 等，2013），并用维纳速度模型数值检验其正确性。])

#exer("11.9", [考虑如下模型，其中参数 $theta_1$ 与 $theta_2$ 未知：
#eqx[$dif x = theta_1 sin(x - theta_2) dif t + dif beta, quad x(0) = 0,$]
$beta$ 是标准布朗运动。\
(a) 用欧拉–丸山方法从模型仿真数据。\
(b) 用转移密度的欧拉–丸山近似计算参数的最大似然估计。\
(c) 在两者独立 $cal(N)(0, 1)$ 先验下计算参数的 MAP 估计。\
(d) 用 MH 算法从参数后验分布仿真样本。])

#exer("11.10", [用算法 8.4 的伊藤–泰勒方法重复习题 11.9。])

#exer("11.11", [用算法 9.4 的线性化近似替换转移密度，重复习题 11.9。])

#exer("11.12", [扩展例 10.19 的卡尔曼滤波方程，使其可用于计算参数 $lambda$ 与 $q$ 的边缘似然。用仿真数据，通过最大化边缘似然从含噪观测估计参数。])
