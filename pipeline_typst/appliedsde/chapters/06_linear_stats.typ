#import "../template.typ": *
#chap("6", "线性随机微分方程的统计量")

线性 SDE 在应用中很有用，因为出人意料地多的物理系统与电气系统都可以建模为线性 SDE。我们已在第 4.3 节推导了线性 SDE 的完整解，但尚未完整刻画其统计量、转移密度和计算方法。本章首先计算线性 SDE 的均值与协方差——由于线性 SDE 的解是高斯过程，这完全刻画了其解。我们还会讨论等价离散化，它与线性 SDE 的转移密度相关。还会介绍矩阵分式分解，这是求 LTI SDE 的解和等价离散化的一种有用数值方法。最后，用李雅普诺夫方程和傅里叶分析讨论 LTI SDE 的协方差函数与稳态解。更多细节可参阅各类卡尔曼滤波著作（例如 Grewal 和 Andrews，2001）——线性 SDE 在目标跟踪应用中比在数学 SDE 著作中更受关注，因此在卡尔曼滤波书中讨论得更充分。

== 线性 SDE 的均值、协方差与转移密度

考虑一般形式的线性随机微分方程
#eqn("6.1", $ dif bold(x) = bold(F)(t) bold(x) dif t + bold(u)(t) dif t + bold(L)(t) dif bold(beta), $)
其中 $bold(x)(t) in RR^n$ 是状态，初始条件为 $bold(x)(t_0) tilde cal(N)(bold(m)_0, bold(P)_0)$，$bold(F)(t)$ 与 $bold(L)(t)$ 是时间矩阵值函数，$bold(u)(t) in RR^n$ 是时间向量值函数，$bold(beta)(t) in RR^s$ 是扩散矩阵为 $bold(Q)$ 的布朗运动。初始条件假设与布朗运动独立。

均值和协方差可由式 (5.50) 与 (5.51) 解出，此时它们化为
#eqn("6.2", $ (dif bold(m))/(dif t) = bold(F)(t) bold(m) + bold(u)(t), quad (dif bold(P))/(dif t) = bold(F)(t) bold(P) + bold(P) bold(F)^T (t) + bold(L)(t) bold(Q) bold(L)^T (t), $)
初始条件为 $bold(m)(t_0) = bold(m)_0$、$bold(P)(t_0) = bold(P)_0$。这些微分方程的通解为（回忆式 2.34 中转移矩阵 $bold(Psi)(⋅, t)$ 的定义）：
#eqn("6.3", $ bold(m)(t) = bold(Psi)(t, t_0) bold(m)(t_0) + integral_(t_0)^t bold(Psi)(t, tau) bold(u)(tau) dif tau, $)
#eqn("6.4", $ bold(P)(t) = bold(Psi)(t, t_0) bold(P)(t_0) bold(Psi)^T (t, t_0) + integral_(t_0)^t bold(Psi)(t, tau) bold(L)(tau) bold(Q) bold(L)^T (tau) bold(Psi)^T (t, tau) dif tau, $)
它们也可由式 (4.28) 显式解的均值与协方差得到。

由于解是布朗运动的线性变换，而布朗运动是高斯的，故解是高斯的：
#eqn("6.5", $ p(bold(x), t) approx p(bold(x)(t)) = cal(N)(bold(x)(t) | bold(m)(t), bold(P)(t)), $)
可通过验证该密度确实满足相应的 FPK 方程 (5.11) 来确认。此外，形式上取初始条件 $bold(m)(s) = bold(x)(s)$、$bold(P)(s) = bold(0)$，可得转移密度
#eqn("6.6", $ p(bold(x)(t) | bold(x)(s)) = cal(N)(bold(x)(t) | bold(m)(t | s), bold(P)(t | s)), $)
其中
#eqn("6.7", $ bold(m)(t | s) = bold(Psi)(t, s) bold(x)(s) + integral_s^t bold(Psi)(t, tau) bold(u)(tau) dif tau, quad bold(P)(t | s) = integral_s^t bold(Psi)(t, tau) bold(L)(tau) bold(Q) bold(L)^T (tau) bold(Psi)^T (t, tau) dif tau. $)
有用的是，上述结果意味着原线性 SDE 在（弱）分布意义下等价于如下离散时间系统：
#eqn("6.8", $ bold(x)(t_(k+1)) = bold(A)_k bold(x)(t_k) + bold(u)_k + bold(q)_k, quad bold(q)_k tilde cal(N)(bold(0), bold(Sigma)_k), $)
其中
#eqn("6.9", $ bold(A)_k &= bold(Psi)(t_(k+1), t_k), quad bold(u)_k = integral_(t_k)^(t_(k+1)) bold(Psi)(t_(k+1), tau) bold(u)(tau) dif tau, $)
#eqx[$bold(Sigma)_k = bold(Sigma)(t_(k+1), t_k) = integral_(t_k)^(t_(k+1)) bold(Psi)(t_(k+1), tau) bold(L)(tau) bold(Q) bold(L)^T (tau) bold(Psi)^T (t_(k+1), tau) dif tau.$]
这在卡尔曼滤波语境中有时称为 SDE 的\_等价离散化\_（参见 Grewal 和 Andrews，2001；Särkkä，2006，2013）。该等价的意义在于两个系统的分布在点集 ${t_k}$ 上一致。

#example("6.1", "时变 Ornstein–Uhlenbeck 过程", [
考虑如下时变 Ornstein–Uhlenbeck 过程，其中 $lambda(t)$ 是给定时间函数，布朗运动的扩散常数为 $q$：
#eqn("6.12", $ dif x = -lambda(t) x dif t + dif beta. $)
在一维情形下，可用式 (2.34) 的性质显式求解转移矩阵（此时为标量）：
#eqn("6.13", $ (partial Psi(tau, t))/(partial tau) = -lambda(tau) Psi(tau, t), quad (partial Psi(tau, t))/(partial t) = -Psi(tau, t)(-lambda(t)), quad Psi(t, t) = 1. $)
其解为
#eqn("6.14", $ Psi(s, t) = exp(-integral_t^s lambda(tau) dif tau). $)
值得注意的是，该表达式不能简单地把参数 $lambda(t)$ 换成矩阵就推广到多维情形，因为矩阵乘积不像标量乘积那样可交换。等价离散化矩阵（此时为标量）为
#eqn("6.15", $ a_k = exp(-integral_(t_k)^(t_(k+1)) lambda(tau) dif tau), quad Sigma_k = q integral_(t_k)^(t_(k+1)) exp(-2 integral_(tau)^(t_(k+1)) lambda(tau') dif tau') dif tau, $)
且 $u_k = 0$。这些量给出给定离散点 $t_1, t_2, dots.c$ 上的（弱）解：
#eqn("6.16", $ x(t_(k+1)) = a_k x(t_k) + q_k, quad q_k tilde cal(N)(0, Sigma_k). $)
])

== 线性时不变 SDE

对于线性时不变（LTI）SDE
#eqn("6.17", $ dif bold(x) = bold(F) bold(x) dif t + bold(L) dif bold(beta), $)
其中 $bold(F)$ 与 $bold(L)$ 为常数，均值与协方差同样由式 (6.2) 给出，现为
#eqn("6.18", $ (dif bold(m))/(dif t) = bold(F) bold(m), quad (dif bold(P))/(dif t) = bold(F) bold(P) + bold(P) bold(F)^T + bold(L) bold(Q) bold(L)^T. $)
因此唯一区别是矩阵 $bold(F)$、$bold(L)$ 为常数，且没有输入。在 LTI SDE 情形下，转移矩阵是指数矩阵 $bold(Psi)(t, tau) = exp(bold(F)(t - tau))$，代入式 (6.3)、(6.4) 可得
#eqn("6.19", $ bold(m)(t) = exp(bold(F)(t - t_0)) bold(m)(t_0), $)
#eqn("6.20", $ bold(P)(t) = exp(bold(F)(t - t_0)) bold(P)(t_0) exp(bold(F)(t - t_0))^T + integral_(t_0)^t exp(bold(F)(t - tau)) bold(L) bold(Q) bold(L)^T exp(bold(F)(t - tau))^T dif tau. $)
转移密度为
#eqn("6.21", $ p(bold(x)(t) | bold(x)(s)) = cal(N)(bold(x)(t) | bold(m)(t | s), bold(P)(t | s)), $)
其中
#eqn("6.22", $ bold(m)(t | s) = exp(bold(F)(t - s)) bold(x)(s), quad bold(P)(t | s) = integral_s^t exp(bold(F)(t - tau)) bold(L) bold(Q) bold(L)^T exp(bold(F)(t - tau))^T dif tau. $)
相应的等价离散系统为
#eqn("6.23", $ bold(x)(t_(k+1)) = bold(A)_k bold(x)(t_k) + bold(q)_k, quad bold(q)_k tilde cal(N)(bold(0), bold(Sigma)_k), $)
其中 $Delta t_k = t_(k+1) - t_k$，
#eqn("6.24", $ bold(A)_k = bold(A)(Delta t_k) = exp(bold(F) Delta t_k), quad bold(Sigma)_k = bold(Sigma)(Delta t_k) = integral_0^(Delta t_k) exp(bold(F)(Delta t_k - tau)) bold(L) bold(Q) bold(L)^T exp(bold(F)(Delta t_k - tau))^T dif tau. $)
这些表达式有时（实际上相当经常）可以闭式求值。也有许多数值计算方法可用，其综述见 Axelsson 和 Gustafsson（2015）。下一节讨论一种利用矩阵分式分解计算上述协方差的特别有用的方法。

用上述量表示，转移密度为
#eqn("6.26", $ p(bold(x)(t) | bold(x)(s)) = cal(N)(bold(x)(t) | bold(A)(t - s) bold(x)(s), bold(Sigma)(t - s)). $)

#example("6.2", "离散化的 Ornstein–Uhlenbeck 过程", [
对于（LTI）Ornstein–Uhlenbeck 过程
#eqn("6.27", $ dif x = -lambda x dif t + sigma dif beta, $)
其中 $lambda > 0$，布朗运动的扩散常数为 $q$，得到转移密度
#eqn("6.28", $ p(x(t) | x(s)) = cal(N)(x(t) | m(t | s), P(t | s)), $)
其中
#eqn("6.29", $ m(t | s) = exp(-lambda(t - s)) x(s), quad P(t | s) = q/(2 lambda) [1 - exp(-2 lambda(t - s))]. $)
相应的离散化矩阵（标量）为
#eqn("6.30", $ a_k = exp(-lambda Delta t_k), quad Sigma_k = q/(2 lambda) [1 - exp(-2 lambda Delta t_k)], $)
其中 $Delta t_k = t_(k+1) - t_k$，与式 (6.15) 一致，等价离散系统仍具有式 (6.16) 的形式。
])

式 (6.24)、(6.25) 常出现在跟踪文献中（Bar-Shalom 等，2001；Grewal 和 Andrews，2001；Särkkä，2006，2013），因为它们可用于把连续–离散卡尔曼滤波问题转化为等价离散时间卡尔曼滤波问题。该语境下的典型模型如下例。

#example("6.3", "离散化的维纳速度模型", [
维纳速度模型（参见例如 Bar-Shalom 等，2001；Särkkä，2006）是目标跟踪中的典型模型，其中速度（过程的一阶导数）建模为维纳过程，即布朗运动。在白噪声解释下，这意味着加速度（即二阶导数）是谱密度为 $q$ 的白噪声过程：
#eqn("6.31", $ (dif^2 x(t))/(dif t^2) = w(t). $)
在更严格的伊藤 SDE 形式下，该模型可写为
#eqn("6.32", $ mat(dif x_1; dif x_2) = underbrace(mat(0, 1; 0, 0), bold(F)) mat(x_1; x_2) dif t + underbrace(mat(0; 1), bold(L)) dif beta, $)
其中 $beta(t)$ 是扩散系数为 $q$ 的布朗运动，$x_1 (t) approx x(t)$ 是实际过程，$x_2 (t)$ 是其导数。

等价离散时间模型的矩阵如下（注意 $bold(F)$ 是幂零矩阵，$bold(F)^n = bold(0)$ 对 $n > 1$）：
#eqn("6.33", $ bold(A)(Delta t) = exp(bold(F) Delta t) = bold(I) + bold(F) Delta t + 1/(2!) bold(F)^2 Delta t^2 + dots.c = mat(1, Delta t; 0, 1), $)
#eqx[$bold(Sigma)(Delta t) = integral_0^(Delta t) mat(1, Delta t - tau; 0, 1) mat(0, 0; 0, q) mat(1, Delta t - tau; 0, 1)^T dif tau = mat(1/3 Delta t^3, 1/2 Delta t^2; 1/2 Delta t^2, Delta t) q.$]
因此维纳速度模型的转移密度为
#eqn("6.34", $ p(bold(x)(t) | bold(x)(s)) = cal(N)(mat(x_1 (t); x_2 (t)) | mat(x_1 (s) + x_2 (s)(t - s); x_2 (s)), mat(q/3 (t - s)^3, q/2 (t - s)^2; q/2 (t - s)^2, q(t - s))). $)
])

#example("6.4", "离散化的汽车模型", [
上述维纳速度模型的二维版本已在例 3.4 中给出，用于建模汽车运动。相同模型也用于卡尔曼滤波与平滑语境（例如 Särkkä，2013）。相应的离散时间模型矩阵为
#eqn("6.35", $ bold(A)(Delta t) = mat(1, 0, Delta t, 0; 0, 1, 0, Delta t; 0, 0, 1, 0; 0, 0, 0, 1), quad bold(Sigma)(Delta t) = mat(q_1 (Delta t^3)/3, 0, (q_1 Delta t^2)/2, 0; 0, (q_2 Delta t^3)/3, 0, (q_2 Delta t^2)/2; (q_1 Delta t^2)/2, 0, q_1 Delta t, 0; 0, (q_2 Delta t^2)/2, 0, q_2 Delta t), $)
其中 $q_1$ 与 $q_2$ 是驱动布朗运动的扩散系数。
])

== 矩阵分式分解

由式 (6.2) 或 (6.18) 求解协方差 $bold(P)(t)$ 的一种方便数值方法是使用矩阵分式（参见例如 Stengel，1994；Grewal 和 Andrews，2001；Särkkä，2006；Axelsson 和 Gustafsson，2015）。若定义矩阵 $bold(C)(t)$ 与 $bold(D)(t)$ 使 $bold(P)(t) = bold(C)(t) bold(D)^(-1)(t)$，则当 $bold(C)(t)$、$bold(D)(t)$ 满足微分方程
#eqn("6.37", $ mat(dif bold(C)\/dif t; dif bold(D)\/dif t) = mat(bold(F)(t), bold(L)(t) bold(Q) bold(L)^T (t); bold(0), bold(F)^T (t)) mat(bold(C); bold(D)), $)
且 $bold(P)(t_0) = bold(C)(t_0) bold(D)^(-1)(t_0)$ 时，$bold(P)(t)$ 满足矩阵李雅普诺夫微分方程
#eqn("6.36", $ (dif bold(P))/(dif t) = bold(F)(t) bold(P) + bold(P) bold(F)^T (t) + bold(L)(t) bold(Q) bold(L)^T (t). $)
例如可取
#eqn("6.38", $ bold(C)(t_0) = bold(P)(t_0) quad "与" quad bold(D)(t_0) = bold(I). $)
矩阵分式分解的便利之处在于式 (6.37) 是一个“正常”的线性微分方程：矩阵从左侧乘未知量；而李雅普诺夫微分方程 (6.36) 有从右侧的矩阵乘法。正因如此，式 (6.4)、(6.20) 中的协方差解比式 (6.3)、(6.19) 中的均值解更复杂。

矩阵分式分解在线性时变系统情形特别有用。若微分方程 (6.37) 是时不变的（即 $bold(F)$、$bold(L)$ 为常数），则可用矩阵指数求解：
#eqn("6.39", $ mat(bold(C)(t); bold(D)(t)) = exp(mat(bold(F), bold(L) bold(Q) bold(L)^T; bold(0), bold(F)^T)(t - t_0)) mat(bold(C)(t_0); bold(D)(t_0)). $)
最终解为 $bold(P)(t) = bold(C)(t) bold(D)^(-1)(t)$。这很有用，因为现在均值和协方差都可通过简单的矩阵指数计算求解，便于数值处理。这些矩阵指数也常常可以用拉普拉斯变换等闭式求得。

在滤波与平滑（见第 10 章）中，我们常常希望通过数值方法构造式 (6.24)、(6.25) 中的矩阵 $bold(A)(Delta t)$ 与 $bold(Sigma)(Delta t)$，因为这些数值矩阵可直接用于离散时间卡尔曼滤波器，推断 SDE 在离散时刻的状态。矩阵分式分解对这一任务同样有用。首先注意，$bold(A)(Delta t)$ 的数值计算容易，因为它只是矩阵指数，已有很好的数值计算方法。然而，$bold(Sigma)(Delta t)$ 的积分表达式从数值角度看更成问题。

事实证明，矩阵分式也可把 $bold(Sigma)(Delta t)$ 的计算归结为简单的矩阵指数（参见例如 Särkkä，2006；Axelsson 和 Gustafsson，2015）。技巧在于该矩阵也是微分方程
#eqn("6.40", $ (dif bold(Sigma)(Delta t))/(dif Delta t) = bold(F) bold(Sigma)(Delta t) + bold(Sigma)(Delta t) bold(F)^T + bold(L) bold(Q) bold(L)^T, quad bold(Sigma)(0) = bold(0) $)
的解。因此可用矩阵分式求解 $bold(Sigma)(Delta t) = bold(C)_Sigma (Delta t) bold(D)_Sigma^(-1) (Delta t)$，其中
#eqn("6.41", $ mat(bold(C)_Sigma (Delta t); bold(D)_Sigma (Delta t)) = underbrace(exp(mat(bold(F), bold(L) bold(Q) bold(L)^T; bold(0), bold(F)^T) Delta t), bold(H)(Delta t)) mat(bold(0); bold(I)). $)
还需指出（参见例如 Axelsson 和 Gustafsson，2015），上述矩阵指数 $bold(H)(Delta t)$ 总具有形式
#eqn("6.42", $ bold(H)(Delta t) = mat(bold(A)(Delta t), bold(Sigma)(Delta t) bold(A)(Delta t)^T; bold(0), bold(A)(Delta t)^T), $)
其中 $bold(A)(Delta t) = exp(bold(F) Delta t)$。这也意味着总有 $bold(D)_Sigma^(-1)(Delta t) = bold(A)^T (Delta t)$，因此实际上不必计算矩阵求逆。

#example("6.5", "维纳速度模型的矩阵分式解", [
对维纳速度模型 (6.32)，得到
#eqn("6.43", $ mat(bold(C)_Sigma (Delta t); bold(D)_Sigma (Delta t)) = exp(underbrace(mat(0, 1, 0, 0; 0, 0, 0, q; 0, 0, 0, 0; 0, 0, 1, 0), bold(G)) Delta t) mat(bold(0); bold(I)). $)
通过手工或符号计算可知，该矩阵是 4 次幂零的，即 $n >= 4$ 时 $bold(G)^n = bold(0)$。因此
#eqn("6.44", $ exp(bold(G) Delta t) = bold(I) + bold(G) Delta t + bold(G)^2 (Delta t^2)/2 + bold(G)^3 (Delta t^3)/6 = mat(1, Delta t, -(q Delta t^3)/6, (q Delta t^2)/2; 0, 1, -(q Delta t^2)/2, q Delta t; 0, 0, 1, 0; 0, 0, Delta t, 1). $)
由此得
#eqn("6.45", $ bold(C)_Sigma (Delta t) = mat(-(q Delta t^3)/6, (q Delta t^2)/2; -(q Delta t^2)/2, q Delta t), quad bold(D)_Sigma^(-1) (Delta t) = mat(1, 0; -Delta t, 1), $)
进而
#eqn("6.46", $ bold(Sigma)(Delta t) = bold(C)_Sigma (Delta t) bold(D)_Sigma^(-1) (Delta t) = mat(1/3 Delta t^3, 1/2 Delta t^2; 1/2 Delta t^2, Delta t) q, $)
与 (6.33) 中的解一致。
])

显然，矩阵 $bold(G)$ 并不总是幂零的，且通常符号计算矩阵指数也未必可行。幸运的是，MATLAB® 或 Python 等常用软件包已经提供高效的矩阵指数数值计算函数，可方便地用于数值计算矩阵分式分解，从而得到等价离散化。下例说明这一点。

#example("6.6", "弹簧模型的离散化", [
回忆例 3.10 中的弹簧模型，在恰当的 SDE 解释下其形式为
#eqn("6.47", $ underbrace(mat(dif x_1; dif x_2), dif bold(x)) = underbrace(mat(0, 1; -nu^2, -gamma), bold(F)) underbrace(mat(x_1; x_2), bold(x)) dif t + underbrace(mat(0; 1), bold(L)) dif beta. $)
若要离散化该模型，会遇到一个问题：$bold(A)(Delta t)$ 的矩阵指数已相当复杂，不能指望闭式算出式 (6.33) 中 $bold(Sigma)(Delta t)$ 的积分。因此需要数值积分，这可能很繁琐。不过，对给定参数值，可以数值使用矩阵分式分解并如下进行离散化。例如假设参数 $nu = 1$、$gamma = 1\/10$、$Delta t = 1\/2$，则数值 $bold(G)$ 矩阵及 $bold(G) Delta t$ 的矩阵指数为
#eqn("6.48", $ bold(G) = mat(0, 1.0000, 0, 0; 1.0000, 0.1000, 0, 1.0000; 0, 0, 0, 1.0000; 0, 0, 1.0000, 0.1000), quad exp(bold(G) Delta t) approx mat(0.8796, 0.4676, 0.0203, 0.1199; 0.4676, 0.8328, 0.1199, 0.4593; 0, 0, 0.8755, 0.4916; 0, 0, 0.4916, 0.9247). $)
上述矩阵指数用 MATLAB® 内置的 `expm` 函数计算。矩阵指数
#eqn("6.49", $ bold(A)(Delta t) = exp(bold(F) Delta t) approx mat(0.8796, 0.4676; 0.4676, 0.8328) $)
位于式 (6.48) 第二个矩阵的左上角。离散化协方差则为
#eqn("6.50", $ bold(Sigma)(Delta t) approx underbrace(mat(0.0203, 0.1199; 0.1199, 0.4593), bold(C)_Sigma (Delta t)) underbrace(mat(0.8796, 0.4676; 0.4676, 0.8328), bold(D)_Sigma^(-1) (Delta t) = bold(A)^T (Delta t)) approx mat(0.0382, 0.1093; 0.1093, 0.4386), $)
这里把中间量的显示截断到四位小数，而结果是通过数值上直接从式 (6.48) 第二个矩阵的矩阵指数中提取分块计算得到的。
])

#defblock("注 6.7", [（带常数输入的 LTI SDE）初看之下，上述方法似乎不能直接用于带常数输入 $bold(u)$ 的 LTI SDE 离散化：
#eqx[$dif bold(x) = bold(F) bold(x) dif t + bold(u) dif t + bold(L) dif bold(beta),$]
但事实并非如此。因为可以把方程改写为
#eqx[$dif bold(x) = bold(F) bold(x) dif t + bold(u) dif t + bold(L) dif bold(beta), quad dif bold(u) = bold(0).$]
此时可对联合状态空间 $(bold(x), bold(u))$ 做离散化，从而为离散化增加一个系数 $bold(B)(Delta t)$：
#eqx[$bold(x)(t_(k+1)) = bold(A)(Delta t_k) bold(x)(t_k) + bold(B)(Delta t_k) bold(u) + bold(q)_k.$]
若输入是时变的 $bold(u)(t)$，也可直接用此结果构造对输入贡献的零阶保持（ZOH）近似。通过额外的增广技巧，还可以构造关于输入的高阶近似（$n$ 阶保持）。])

== 线性 SDE 的协方差函数

到目前为止，我们只考虑了状态的时间边缘统计量，即单个时刻 $t$ 的 $bold(x)(t)$ 的统计量。然而，有时我们关心不同时刻 $t$ 与 $s$ 状态的相互作用。这种相互作用（直到二阶）由协方差函数刻画：
#eqn("6.54", $ bold(C)(t, s) = E[(bold(x)(t) - bold(m)(t))(bold(x)(s) - bold(m)(s))^T], $)
其中 $bold(m)(t) = E[bold(x)(t)]$，$bold(m)(s) = E[bold(x)(s)]$。协方差函数是矩阵值函数，给出向量 $bold(x)(t)$ 与 $bold(x)(s)$ 之间的互协方差矩阵。令 $t = s$，得到 $bold(P)(t) = bold(C)(t, t)$，即 $bold(x)(t)$ 的边缘协方差。

现在计算
#eqn("6.55", $ dif bold(x) = bold(F)(t) bold(x) dif t + bold(L)(t) dif bold(beta), quad bold(x)(t_0) tilde cal(N)(bold(m)(t_0), bold(P)(t_0)) $)
的协方差函数，其中初始条件同样假设与布朗运动独立。此处为记号方便省略了输入 $bold(u)(t)$，但所推导的协方差函数对带确定性输入的线性 SDE (6.1) 同样有效，因为确定性输入不影响协方差函数。

由式 (4.28)，SDE 的解可表示为
#eqn("6.56", $ bold(x)(t) = bold(Psi)(t, t_0) bold(x)(t_0) + integral_(t_0)^t bold(Psi)(t, tau) bold(L)(tau) dif bold(beta)(tau), $)
其中 $bold(Psi)$ 是式 (2.34) 定义的转移矩阵。取期望得均值
#eqn("6.57", $ bold(m)(t) = E[bold(Psi)(t, t_0) bold(x)(t_0)] = bold(Psi)(t, t_0) bold(m)(t_0). $)
利用初始条件与布朗运动的独立性，得协方差函数
#eqn("6.58", $ bold(C)(t, s) &= E[(bold(x)(t) - bold(m)(t))(bold(x)(s) - bold(m)(s))^T] \
&= E[(bold(Psi)(t, t_0)(bold(x)(t_0) - bold(m)(t_0)) + integral_(t_0)^t bold(Psi)(t, tau) bold(L)(tau) dif bold(beta)(tau)) \
&quad times (bold(Psi)(s, t_0)(bold(x)(t_0) - bold(m)(t_0)) + integral_(t_0)^s bold(Psi)(s, tau) bold(L)(tau) dif bold(beta)(tau))^T] \
&= E[bold(Psi)(t, t_0)(bold(x)(t_0) - bold(m)(t_0))(bold(x)(t_0) - bold(m)(t_0))^T bold(Psi)^T (s, t_0)] \
&quad + E[integral_(t_0)^t bold(Psi)(t, tau) bold(L)(tau) dif bold(beta)(tau) (integral_(t_0)^s bold(Psi)(s, tau) bold(L)(tau) dif bold(beta)(tau))^T]. $)
方便的做法是分两种情形计算：
- 若 $t < s$，第一项给出
#eqn("6.59", $ E[bold(Psi)(t, t_0)(bold(x)(t_0) - bold(m)(t_0))(bold(x)(t_0) - bold(m)(t_0))^T bold(Psi)^T (s, t_0)] = bold(Psi)(t, t_0) bold(P)(t_0) bold(Psi)^T (s, t_0) = bold(Psi)(t, t_0) bold(P)(t_0) bold(Psi)^T (t, t_0) bold(Psi)^T (s, t). $)
第二项给出
#eqn("6.60", $ E[integral_(t_0)^t bold(Psi)(t, tau) bold(L)(tau) dif bold(beta)(tau) (integral_(t_0)^s bold(Psi)(s, tau) bold(L)(tau) dif bold(beta)(tau))^T] &= integral_(t_0)^t bold(Psi)(t, tau) bold(L)(tau) bold(Q) bold(L)^T (tau) bold(Psi)^T (s, tau) dif tau \
&= integral_(t_0)^t bold(Psi)(t, tau) bold(L)(tau) bold(Q) bold(L)^T (tau) [bold(Psi)(s, t) bold(Psi)(t, tau)]^T dif tau \
&= (integral_(t_0)^t bold(Psi)(t, tau) bold(L)(tau) bold(Q) bold(L)^T (tau) bold(Psi)^T (t, tau) dif tau) bold(Psi)^T (s, t), $)
其中 $bold(P)(t)$ 为边缘协方差。因此当 $t < s$ 时，由式 (6.4) 得
#eqn("6.61", $ bold(C)(t, s) = bold(P)(t) bold(Psi)^T (s, t). $)
- 若 $t >= s$，类似地有
#eqn("6.62", $ E[bold(Psi)(t, t_0)(bold(x)(t_0) - bold(m)(t_0))(bold(x)(t_0) - bold(m)(t_0))^T bold(Psi)^T (s, t_0)] = bold(Psi)(t, s) bold(Psi)(s, t_0) bold(P)(t_0) bold(Psi)^T (s, t_0), $)
以及
#eqn("6.63", $ E[integral_(t_0)^t bold(Psi)(t, tau) bold(L)(tau) dif bold(beta)(tau) (integral_(t_0)^s bold(Psi)(s, tau) bold(L)(tau) dif bold(beta)(tau))^T] = bold(Psi)(t, s) integral_(t_0)^s bold(Psi)(s, tau) bold(L)(tau) bold(Q) bold(L)^T (tau) bold(Psi)^T (s, tau) dif tau, $)
从而当 $t >= s$ 时
#eqn("6.64", $ bold(C)(t, s) = bold(Psi)(t, s) bold(P)(s). $)

由上述推导，协方差函数可写为
#eqn("6.65", $ bold(C)(t, s) = cases(bold(P)(t) bold(Psi)^T (s, t) & "若" t < s, bold(Psi)(t, s) bold(P)(s) & "若" t >= s). $)
在 LTI 情形下，$bold(Psi)(t, s) = exp((t - s) bold(F))$，因此
#eqn("6.66", $ bold(C)(t, s) = cases(bold(P)(t) exp((s - t) bold(F))^T & "若" t < s, exp((t - s) bold(F)) bold(P)(s) & "若" t >= s). $)

== 线性 SDE 的稳态解

本节考虑 SDE 的稳态解。当 SDE 时不变并在适当意义下稳定时，解在 $t -> oo$ 时趋于稳态。等价地，可以认为过程从 $t_0 -> -oo$ 开始，因而在时刻 $t$ 解已达到稳态。我们已在第 5.2 节看到，若漂移具有特殊的势函数梯度形式，稳态可直接由 FPK 方程解出。这里考虑如下形式 LTI SDE 的稳态解：
#eqn("6.67", $ dif bold(x) = bold(F) bold(x) dif t + bold(L) dif bold(beta), $)
其中不需要满足梯度条件。事实证明，这种（非奇异）稳态解只有当矩阵 $bold(F)$ 稳定（即 Hurwitz 矩阵），即其特征值实部严格为负时才存在。

由于线性 SDE 的解由均值与协方差刻画，我们的目标是求解稳态均值与协方差。注意在稳态时，均值与协方差的时间导数应为零：
#eqn("6.68", $ (dif bold(m))/(dif t) = bold(F) bold(m) = bold(0), quad (dif bold(P))/(dif t) = bold(F) bold(P) + bold(P) bold(F)^T + bold(L) bold(Q) bold(L)^T = bold(0). $)
第一式意味着稳态均值应为零 $bold(m)_infinity = bold(0)$。这里下标 $infinity$ 表示稳态值，在某种意义上对应经过无限长时间后的值。第二式引出所谓的李雅普诺夫方程，它是所谓代数黎卡提方程（ARE）的特例：
#eqn("6.69", $ bold(F) bold(P)_infinity + bold(P)_infinity bold(F)^T + bold(L) bold(Q) bold(L)^T = bold(0). $)
稳态协方差 $bold(P)_infinity$ 可由上述方程代数求解。注意，虽然该方程关于 $bold(P)_infinity$ 是线性的，但不能通过简单的矩阵求逆求解，因为矩阵 $bold(F)$ 同时出现在协方差的左侧和右侧。不过，大多数数学软件包（如 MATLAB®）都有内置例程可数值求解这类方程。

值得注意的是，一旦算出了 LTI SDE 的矩阵 $bold(P)_infinity$，构造等价离散化会容易一些。注意李雅普诺夫方程的等价离散时间版本为
#eqn("6.70", $ bold(P)_infinity = bold(A)(Delta t) bold(P)_infinity bold(A)^T (Delta t) + bold(Sigma)(Delta t), $)
其中 $bold(A)(Delta t)$、$bold(Sigma)(Delta t)$ 分别由式 (6.24)、(6.25) 给出。这意味着一旦算出 $bold(P)_infinity$ 和 $bold(A)(Delta t)$，就可容易地计算
#eqn("6.71", $ bold(Sigma)(Delta t) = bold(P)_infinity - bold(A)(Delta t) bold(P)_infinity bold(A)^T (Delta t), $)
无需再用矩阵分式来计算 $bold(Sigma)(Delta t)$。

把稳态协方差函数 $bold(P)(t) = bold(P)_infinity$ 代入式 (6.66)，即可得到稳态时的协方差函数。结果表明，协方差函数不显式依赖时间 $t$ 与 $s$，而只依赖于差 $s - t$。于是令 $tau = s - t$，稳态协方差函数成为
#eqn("6.72", $ bold(C)(tau) = cases(bold(P)_infinity exp(-bold(F) tau)^T & "若" tau > 0, exp(bold(F) tau) bold(P)_infinity & "若" tau <= 0), $)
这里只写成了单变量 $tau$ 的函数。下一节将继续沿用这种略微滥用的记号。这个函数有时称为自协方差函数，这里也简单称之为协方差函数。

#example("6.8", "Ornstein–Uhlenbeck 模型的稳态解", [
考虑 Ornstein–Uhlenbeck SDE
#eqn("6.73", $ dif x = -lambda x dif t + sigma dif beta, $)
的稳态解，其中 $lambda > 0$，布朗运动 $beta$ 的扩散常数 $q > 0$。稳态方差由
#eqn("6.74", $ (dif P)/(dif t) = -2 lambda P + sigma^2 q = 0 $)
给出，得 $P = (sigma^2 q)/(2 lambda)$；协方差函数为
#eqn("6.75", $ C(tau) = cases((sigma^2 q)/(2 lambda) exp(-lambda tau) & "若" tau >= 0, (sigma^2 q)/(2 lambda) exp(lambda tau) & "若" tau < 0), $)
也可简写为
#eqn("6.76", $ C(tau) = (sigma^2 q)/(2 lambda) exp(-lambda abs(tau)). $)
])

== LTI SDE 的傅里叶分析

研究 LTI SDE 稳态解的另一种方法是使用傅里叶域。此时一个有用的量是谱密度，它是过程傅里叶变换绝对值平方的期望。例如，若（实值）标量过程 $x(t)$ 的傅里叶变换为 $X(i omega)$，则其谱密度为
#eqn("6.77", $ S_x (omega) = E[abs(X(i omega))^2] = E[X(i omega) overline(X(i omega))]. $)
对于向量过程 $bold(x)(t)$，有谱密度矩阵
#eqn("6.78", $ bold(S)_x (omega) = E[bold(X)(i omega) bold(X)^T (i omega)]. $)
若 $bold(w)(t)$ 是谱密度为 $bold(Q)$ 的白噪声过程，这真正意味着傅里叶变换绝对值平方的期望为 $bold(Q)$：
#eqn("6.79", $ bold(S)_w (omega) = E[bold(W)(i omega) bold(W)^T (i omega)] = bold(Q). $)
不过使用它时必须格外小心，因为白噪声过程的傅里叶变换只作为光滑过程极限的一种定义。幸运的是，只要只处理线性系统，这个定义确实有效。它也为确定随机微分方程的协方差函数提供了有用工具。

如上一节所见，零均值平稳随机过程 $bold(x)(t)$ 的协方差函数可定义为
#eqn("6.80", $ bold(C)_x (tau) = E[bold(x)(t) bold(x)^T (t + tau)]. $)
该函数与 $t$ 无关，因为假设过程平稳。这形式上意味着过程从 $t_0 = -oo$ 开始并已达到稳态，其统计量不再依赖绝对时间 $t$，只依赖时间差 $tau$。

Wiener–Khinchin 定理指出，协方差函数是谱密度的逆傅里叶变换：
#eqn("6.81", $ bold(C)_x (tau) = cal(F)^(-1)[bold(S)_x (omega)]. $)
对白噪声过程，
#eqn("6.82", $ bold(C)_w (tau) = cal(F)^(-1)[bold(Q)] = bold(Q) cal(F)^(-1)[1] = bold(Q) delta(tau), $)
与预期一致。

现在考虑 SDE
#eqn("6.83", $ (dif bold(x))/(dif t) = bold(F) bold(x) + bold(L) bold(w) $)
并假设它已达到稳态，因而均值为零。回忆上一节，稳态只有在矩阵 $bold(F)$ 对应稳定系统（即所有特征值实部为负）时才存在。现在假设确实如此。

与第 2.4 节类似，可得 $bold(x)(t)$ 的傅里叶变换 $bold(X)(i omega)$ 的解：
#eqn("6.84", $ bold(X)(i omega) = ((i omega) bold(I) - bold(F))^(-1) bold(L) bold(W)(i omega), $)
其中 $bold(W)(i omega)$ 是白噪声 $bold(w)(t)$ 的形式傅里叶变换。注意该变换严格来说并不存在，因为白噪声过程不是平方可积的，但现在暂且假定它存在。

$bold(x)(t)$ 的谱密度由矩阵给出：
#eqn("6.85", $ bold(S)_x (omega) &= (bold(F) - (i omega) bold(I))^(-1) bold(L) E[bold(W)(i omega) bold(W)^T (i omega)] bold(L)^T (bold(F) + (i omega) bold(I))^(-T) \
&= (bold(F) - (i omega) bold(I))^(-1) bold(L) bold(Q) bold(L)^T (bold(F) + (i omega) bold(I))^(-T). $)
因此协方差函数为
#eqn("6.86", $ bold(C)_x (tau) = cal(F)^(-1)[(bold(F) - (i omega) bold(I))^(-1) bold(L) bold(Q) bold(L)^T (bold(F) + (i omega) bold(I))^(-T)]. $)
虽然看起来复杂，但它提供了一种不必先显式求解方程就能计算随机微分方程解之协方差函数的有效方法。

注意由式 (6.72)，有
#eqn("6.87", $ bold(C)_x (0) = bold(P)_infinity, $)
其中 $bold(P)_infinity$ 是上一节考虑的稳态解，因此还得到恒等式
#eqn("6.88", $ bold(P)_infinity = 1/(2 pi) integral_(-oo)^oo (bold(F) - (i omega) bold(I))^(-1) bold(L) bold(Q) bold(L)^T (bold(F) + (i omega) bold(I))^(-T) dif omega, $)
它有时可用于求解稳态（代数）李雅普诺夫方程。

由协方差函数还可利用式 (6.72) 提取离散化矩阵：
#eqn("6.89", $ bold(A)(Delta t) = bold(C)_x^T (Delta t) bold(P)_infinity^(-1), $)
再由式 (6.71) 计算 $bold(Sigma)(Delta t)$。因此，只要知道线性时不变伊藤过程的完整协方差函数，就能构造其等价离散化，而无须构造其连续时间状态空间形式。

#example("6.9", "Ornstein–Uhlenbeck 过程的谱与协方差", [
考虑白噪声形式的 Ornstein–Uhlenbeck SDE：
#eqn("6.90", $ (dif x)/(dif t) = -lambda x + w, $)
其中 $lambda > 0$，白噪声 $w(t)$ 的谱密度为 $q$。两边取形式傅里叶变换得
#eqn("6.91", $ (i omega) X(i omega) = -lambda X(i omega) + W(i omega), $)
解出 $X(i omega)$ 得
#eqn("6.92", $ X(i omega) = (W(i omega))/(i omega + lambda). $)
于是得到谱密度
#eqn("6.93", $ S_x (omega) = (E[abs(W(i omega))^2])/(abs(i omega + lambda)^2) = q/(omega^2 + lambda^2), $)
其中 $q$ 是白噪声输入过程 $w(t)$ 的谱密度。傅里叶逆变换给出协方差函数
#eqn("6.94", $ C_x (tau) = q/(2 lambda) exp(-lambda abs(tau)), $)
与 (6.76) 的结果一致。此外，
#eqn("6.95", $ P_infinity = 1/(2 pi) integral_(-oo)^oo q/(lambda^2 + omega^2) dif omega = q/(2 lambda), $)
这正是 (6.74) 中稳态李雅普诺夫方程的解。
])

如前所述，本节分析并不完全严格，因为不得不计算白噪声的傅里叶变换
#eqn("6.96", $ W(i omega) = integral_(-oo)^oo w(t) exp(-i omega t) dif t, $)
它作为普通积分没有良好定义。显而易见的代换 $dif beta = w(t) dif t$ 也帮不上忙，因为仍然难以定义所得高度振荡的随机过程意味着什么。

这个问题可通过使用积分傅里叶变换解决。可以证明（参见例如 Van Trees，1968），每个平稳高斯过程 $x(t)$ 都具有如下表示：
#eqn("6.97", $ x(t) = integral_(-oo)^oo exp(i omega t) dif bold(Z)(i omega), $)
其中 $omega |-> bold(Z)(i omega)$ 是某个具有独立增量的复值高斯过程。则均方误差 $E[abs(bold(Z)(omega_(k+1)) - bold(Z)(omega_k))^2]$ 大致对应于区间 $[omega_k, omega_(k+1)]$ 上的平均功率。谱密度对应一个函数 $S(omega)$，使得
#eqn("6.98", $ E[abs(bold(Z)(omega_(k+1)) - bold(Z)(omega_k))^2] = 1/(2 pi) integral_(omega_k)^(omega_(k+1)) S(omega) dif omega, $)
其中常数因子来自 $S(omega)$ 的双边性以及逆傅里叶变换中的常数因子 $(2 pi)^(-1)$。

把前面分析中的傅里叶变换替换为积分傅里叶变换，就可以不依赖白噪声的形式傅里叶变换推导 LTI SDE 协方差函数的谱密度。不过结果完全相同。关于这一过程的更多信息，参见例如 Van Trees（1968）。

处理该问题的另一种方法是回忆：形如
#eqn("6.99", $ (dif bold(x))/(dif t) = bold(F) bold(x) + bold(L) bold(u) $)
的 LTI ODE（其中 $bold(u)(t)$ 是光滑过程）的解，当 $bold(u)(t)$ 的相关长度趋于零时，趋近于相应 LTI SDE 在斯特拉托诺维奇意义下的解。因此可以先用以协方差函数
#eqn("6.100", $ bold(C)_u (tau; Delta t) = bold(Q) 1/(sqrt(2 pi) Delta t) exp(-tau^2/(2 Delta t^2)) $)
为高斯过程的随机过程替换形式白噪声过程，它在 $Delta t -> 0$ 时给出白噪声：
#eqn("6.101", $ lim_(Delta t arrow.r #0) bold(C)_u (tau; Delta t) = bold(Q) delta(tau). $)
若按本节开头进行推导，最终得到如下谱密度：
#eqn("6.102", $ bold(S)_x (omega; Delta t) = (bold(F) - (i omega) bold(I))^(-1) bold(L) bold(Q) exp(-(Delta t^2)/2 omega^2) bold(L)^T (bold(F) + (i omega) bold(I))^(-T). $)
现在取 $Delta t -> 0$ 的极限，得到白噪声输入对应的谱密度：
#eqn("6.103", $ bold(S)_x (omega) = lim_(Delta t arrow.r #0) bold(S)_x (omega; Delta t) = (bold(F) - (i omega) bold(I))^(-1) bold(L) bold(Q) bold(L)^T (bold(F) + (i omega) bold(I))^(-T), $)
与第 6.6 节的结果一致。这也意味着 $bold(x)$ 的协方差函数确实是
#eqn("6.104", $ bold(C)_x (tau) = cal(F)^(-1)[(bold(F) - (i omega) bold(I))^(-1) bold(L) bold(Q) bold(L)^T (bold(F) + (i omega) bold(I))^(-T)]. $)

== 习题

#exer("6.1", [考虑“维纳加速度模型”，其线性时不变 SDE 的模型矩阵为
#eqx[$bold(F) = mat(0, 1, 0; 0, 0, 1; 0, 0, 0) quad "与" quad bold(L) = mat(0; 0; 1),$]
这对应 $dif^3 x(t) \/ dif t^3 = w(t)$。以 $bold(A)(Delta t)$ 与 $bold(Sigma)(Delta t)$ 的形式给出离散时间解。])

#exer("6.2", [为例 3.5 中给出的智能手机姿态跟踪线性 SDE
#eqx[$dif bold(g)_L = bold(omega)_L times bold(g)_L dif t + dif bold(beta)$]
给出以 $bold(A)(Delta t)$ 与 $bold(Sigma)(Delta t)$ 表示的离散时间解，其中 $bold(g)_L$ 表示本地看到的重力，$bold(omega)_L$ 是角速度（这里假设为常数），$bold(beta)(t)$ 是扩散矩阵为 $q bold(I)$ 的布朗运动。回忆习题 3.6 已用罗德里格斯公式求出了矩阵指数。])

#exer("6.3", [计算 Ornstein–Uhlenbeck 过程
#eqx[$dif x = -lambda x dif t + sigma dif beta,$]
的矩阵分式分解，其中 $beta(t)$ 是扩散常数为 $q$ 的布朗运动。])

#exer("6.4", [基于注 6.7 推导 $bold(B)(Delta t_k)$ 的表达式。])

#exer("6.5", [推导维纳速度模型
#eqx[$dif bold(x) = mat(0, 1; 0, 0) bold(x) dif t + mat(0; 1) dif beta$]
的协方差函数，其中 $lambda > 0$，$beta(t)$ 是扩散系数为 $q$ 的布朗运动，初始条件为 $bold(x)(0) = bold(0)$。])

#exer("6.6", [推导非平稳模型
#eqx[$dif bold(x) = mat(0, 1; 0, 0) bold(x) dif t$]
的协方差函数，其中 $bold(x)(0) tilde cal(N)(bold(0), "diag"(0, sigma))$。])

#exer("6.7", [定理 5.6 指出，当漂移可写成势函数的梯度时，可构造形如式 (5.26) 的 FPK 方程稳态解。对于线性 SDE $dif bold(x) = bold(F) bold(x) dif t + bold(L) dif bold(beta)$，这对矩阵 $bold(F)$ 意味着什么条件？能否用此结果得到方程 (6.69) 的一类解？])

#exer("6.8", [推导 Matérn（$nu = 3\/2$）模型
#eqn("6.105", $ dif bold(x) = mat(0, 1; -lambda^2, -2 lambda) bold(x) dif t + mat(0; 1) dif beta, $)
的稳态均值 $bold(m)_infinity$ 与协方差 $bold(P)_infinity$：通过求解均值与协方差微分方程的稳态。参数 $lambda > 0$，$beta(t)$ 是扩散系数为 $q$ 的布朗运动。同时推导该过程的协方差函数。])

#exer("6.9", [仿照例 6.9，用傅里叶变换推导 Matérn（$nu = 3\/2$）模型 (6.105) 的稳态解与协方差函数。])
