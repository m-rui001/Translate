#import "../template.typ": *
#chap("8", "SDE 的数值仿真")

本章讨论用数值近似求解（或仿真）随机微分方程。本章试图把常微分方程中熟悉的数值求解概念与 SDE 的随机对应物联系起来。我们先回顾 ODE 的泰勒级数近似，再推广到 SDE 的强与弱伊藤–泰勒级数近似。之后重点讨论确定性龙格–库塔方法——数值求解微分方程的一类重要显式与隐式方法；然后讨论强随机龙格–库塔方法与弱方法。我们会尽量提供通用工具，但值得注意的是，对于随机微分方程，问题的特殊结构往往对求解方法的复杂度有很大影响。章末简要讨论 Verlet 方法与精确算法，二者都不严格属于伊藤–泰勒或龙格–库塔框架。下一章介绍的一些方法也可用于 SDE 的数值仿真与数值求解。

== ODE 的泰勒级数

求 ODE 近似解的一种方法是沿时间方向使用泰勒级数展开。尽管作为实际 ODE 数值近似方法，它已在很大程度上被龙格–库塔型无导数方法取代，但它仍是寻找与分析数值格式的重要理论工具（例如龙格–库塔理论就基于泰勒级数）。对于 SDE，相应的伊藤–泰勒级数解为 SDE 的数值方法提供了有用基础。然而，不能简单地把基于 ODE 的数值格式套用到 SDE 上。一个不便的事实是，在随机情形下，龙格–库塔方法不像 ODE 中那样容易使用。

本节详细推导基于泰勒级数的 ODE 解，因为伊藤–泰勒级数的推导可类似进行。先过一遍确定性情形，就更容易看清随机情形技术细节背后的本质。

考虑微分方程
#eqn("8.1", $ (dif bold(x)(t))/(dif t) = bold(f)(bold(x)(t), t), quad bold(x)(t_0) = "给定", $)
积分得
#eqn("8.2", $ bold(x)(t) = bold(x)(t_0) + integral_(t_0)^t bold(f)(bold(x)(tau), tau) dif tau. $)
若 $bold(f)$ 可微，还可把 $t |-> bold(f)(bold(x)(t), t)$ 写成微分方程
#eqn("8.3", $ (dif bold(f)(bold(x)(t), t))/(dif t) = (partial)/(partial t) bold(f)(bold(x)(t), t) + sum_i f_i (bold(x)(t), t) (partial)/(partial x_i) bold(f)(bold(x)(t), t) $)
的解，其中 $bold(f)(bold(x)(t_0), t_0)$ 是给定初始条件。其积分形式为
#eqn("8.4", $ bold(f)(bold(x)(t), t) = bold(f)(bold(x)(t_0), t_0) + integral_(t_0)^t ((partial)/(partial t) bold(f)(bold(x)(tau), tau) + sum_i f_i (bold(x)(tau), tau) (partial)/(partial x_i) bold(f)(bold(x)(tau), tau)) dif tau. $)
此时方便定义线性算子
#eqn("8.5", $ cal(L)(⋅) = (partial)/(partial t)(⋅) + sum_i f_i (partial)/(partial x_i)(⋅) $)
并把积分方程改写为
#eqn("8.6", $ bold(f)(bold(x)(t), t) = bold(f)(bold(x)(t_0), t_0) + integral_(t_0)^t cal(L) bold(f)(bold(x)(tau), tau) dif tau. $)
代入式 (8.2) 得
#eqn("8.7", $ bold(x)(t) = bold(x)(t_0) + bold(f)(bold(x)(t_0), t_0)(t - t_0) + integral_(t_0)^t integral_(t_0)^tau cal(L) bold(f)(bold(x)(tau'), tau') dif tau' dif tau. $)
右边的被积项又可定义为微分方程
#eqn("8.8", $ (dif [cal(L) bold(f)(bold(x)(t), t)])/(dif t) = (partial [cal(L) bold(f)(bold(x)(t), t)])/(partial t) + sum_i f_i (bold(x)(t), t) (partial [cal(L) bold(f)(bold(x)(t), t)])/(partial x_i) = cal(L)^2 bold(f)(bold(x)(t), t) $)
的解，其积分形式为
#eqn("8.9", $ cal(L) bold(f)(bold(x)(t), t) = cal(L) bold(f)(bold(x)(t_0), t_0) + integral_(t_0)^t cal(L)^2 bold(f)(bold(x)(tau), tau) dif tau. $)
代入 $bold(x)(t)$ 的方程，得
#eqn("8.10", $ bold(x)(t) = bold(x)(t_0) + bold(f)(bold(x)(t_0), t_0)(t - t_0) + 1/2 cal(L) bold(f)(bold(x)(t_0), t_0)(t - t_0)^2 + integral_(t_0)^t integral_(t_0)^tau integral_(t_0)^(tau') cal(L)^2 bold(f)(bold(x)(tau''), tau'') dif tau'' dif tau' dif tau. $)
若将此过程无限继续，就得到 ODE 解的泰勒级数展开：
#eqn("8.11", $ bold(x)(t) = bold(x)(t_0) + bold(f)(bold(x)(t_0), t_0)(t - t_0) + 1/(2!) cal(L) bold(f)(bold(x)(t_0), t_0)(t - t_0)^2 + 1/(3!) cal(L)^2 bold(f)(bold(x)(t_0), t_0)(t - t_0)^3 + dots.c $)
由上述推导还可知，若级数截断到第 $n$ 项，余项误差为
#eqn("8.12", $ bold(r)_n (t) = integral_(t_0)^t dots.c integral_(t_0)^tau cal(L)^n bold(f)(bold(x)(tau), tau) dif tau^(n+1), $)
它可通过分部积分和积分中值定理进一步化简。为推导任意函数 $bold(x)(t)$ 的级数展开，可把它定义为平凡微分方程
#eqn("8.13", $ (dif bold(x)(t))/(dif t) = bold(f)(t), quad bold(x)(t_0) = "给定", $)
的解，其中 $bold(f)(t) = dif bold(x)(t) \/ dif t$。因为 $bold(f)$ 与 $bold(x)$ 无关，有 $cal(L)^n bold(f)(t) = dif^(n+1) bold(x)(t) \/ dif t^(n+1)$，于是相应级数成为经典泰勒级数：
#eqn("8.15", $ bold(x)(t) = bold(x)(t_0) + (dif bold(x))/(dif t)(t_0)(t - t_0) + 1/(2!) (dif^2 bold(x))/(dif t^2)(t_0)(t - t_0)^2 + 1/(3!) (dif^3 bold(x))/(dif t^3)(t_0)(t - t_0)^3 + dots.c $)

== 基于伊藤–泰勒级数的 SDE 强近似

伊藤–泰勒级数（参见 Kloeden 等，1994；Kloeden 和 Platen，1999）是 ODE 泰勒级数向 SDE 的推广。推导与上一节的泰勒级数解基本相同，只是把时间导数计算替换为应用伊藤公式。

考虑 SDE
#eqn("8.16", $ dif bold(x) = bold(f)(bold(x), t) dif t + bold(L)(bold(x), t) dif bold(beta), quad bold(x)(t_0) tilde p(bold(x)(t_0)), $)
其中 $bold(x)(t) in RR^n$，布朗运动 $bold(beta)(t) in RR^s$ 的扩散矩阵为 $bold(Q)$，初始条件与布朗运动独立。积分形式为
#eqn("8.17", $ bold(x)(t) = bold(x)(t_0) + integral_(t_0)^t bold(f)(bold(x)(tau), tau) dif tau + integral_(t_0)^t bold(L)(bold(x)(tau), tau) dif bold(beta)(tau). $)
对 $bold(f)(bold(x)(t), t)$ 与 $bold(L)(bold(x)(t), t)$ 应用伊藤公式，漂移项给出式 (8.18)，扩散矩阵给出式 (8.19)（原文各式）：
#eqn("8.20", $ bold(f)(bold(x)(t), t) &= bold(f)(bold(x)(t_0), t_0) + integral_(t_0)^t (partial bold(f))/(partial t) dif tau + integral_(t_0)^t sum_i (partial bold(f))/(partial x_i) f_i dif tau \
&quad + integral_(t_0)^t sum_i (partial bold(f))/(partial x_i) [bold(L) dif bold(beta)]_i + integral_(t_0)^t 1/2 sum_(i,j) (partial^2 bold(f))/(partial x_i partial x_j) [bold(L) bold(Q) bold(L)^T]_(i j) dif tau, $)
#eqn("8.21", $ bold(L)(bold(x)(t), t) &= bold(L)(bold(x)(t_0), t_0) + integral_(t_0)^t (partial bold(L))/(partial t) dif tau + integral_(t_0)^t sum_i (partial bold(L))/(partial x_i) f_i dif tau \
&quad + integral_(t_0)^t sum_i (partial bold(L))/(partial x_i) [bold(L) dif bold(beta)]_i + integral_(t_0)^t 1/2 sum_(i,j) (partial^2 bold(L))/(partial x_i partial x_j) [bold(L) bold(Q) bold(L)^T]_(i j) dif tau. $)
定义如下两个算子：
#eqn("8.22", $ cal(L)_t (⋅) &= (partial (⋅))/(partial t) + sum_i (partial (⋅))/(partial x_i) f_i + 1/2 sum_(i,j) (partial^2 (⋅))/(partial x_i partial x_j) [bold(L) bold(Q) bold(L)^T]_(i j), \
cal(L)_(beta, j) (⋅) &= sum_i (partial (⋅))/(partial x_i) L_(i j), quad j = 1, 2, dots.c, s, $)
则可方便地写为
#eqn("8.23", $ bold(f)(bold(x)(t), t) = bold(f)(bold(x)(t_0), t_0) + integral_(t_0)^t cal(L)_t bold(f) dif tau + sum_j integral_(t_0)^t cal(L)_(beta, j) bold(f) dif beta_j (tau), $)
#eqn("8.24", $ bold(L)(bold(x)(t), t) = bold(L)(bold(x)(t_0), t_0) + integral_(t_0)^t cal(L)_t bold(L) dif tau + sum_j integral_(t_0)^t cal(L)_(beta, j) bold(L) dif beta_j (tau). $)
代入式 (8.17) 得
#eqn("8.25", $ bold(x)(t) &= bold(x)(t_0) + bold(f)(bold(x)(t_0), t_0)(t - t_0) + bold(L)(bold(x)(t_0), t_0)(bold(beta)(t) - bold(beta)(t_0)) \
&quad + integral_(t_0)^t integral_(t_0)^tau cal(L)_t bold(f) dif tau' dif tau + sum_j integral_(t_0)^t integral_(t_0)^tau cal(L)_(beta, j) bold(f) dif beta_j (tau') dif tau \
&quad + integral_(t_0)^t integral_(t_0)^tau cal(L)_t bold(L) dif tau' dif bold(beta)(tau) + sum_j integral_(t_0)^t integral_(t_0)^tau cal(L)_(beta, j) bold(L) dif beta_j (tau') dif bold(beta)(tau). $)
它可写成
#eqn("8.26", $ bold(x)(t) = bold(x)(t_0) + bold(f)(bold(x)(t_0), t_0)(t - t_0) + bold(L)(bold(x)(t_0), t_0)(bold(beta)(t) - bold(beta)(t_0)) + bold(r)(t), $)
其中余项 $bold(r)(t)$ 由更高阶重随机积分构成（式 8.27）。

舍去余项即得一阶近似：
#eqn("8.28", $ bold(x)(t) approx bold(x)(t_0) + bold(f)(bold(x)(t_0), t_0)(t - t_0) + bold(L)(bold(x)(t_0), t_0)(bold(beta)(t) - bold(beta)(t_0)). $)
这引出第 3.4 节已讨论的欧拉–丸山方法。

#algo("8.1", "欧拉–丸山方法", [
抽取 $hat(bold(x))(t_0) tilde p(bold(x)(t_0))$，把时间区间 $[t_0, t]$ 分为 $M$ 个长度为 $Delta t$ 的步。每一步 $k$：
+ 从分布 $bold(beta)_k tilde cal(N)(bold(0), bold(Q) Delta t)$ 抽取随机变量 $bold(beta)_k$。
+ 计算
  #eqx[$hat(bold(x))(t_(k+1)) = hat(bold(x))(t_k) + bold(f)(hat(bold(x))(t_k), t_k) Delta t + bold(L)(hat(bold(x))(t_k), t_k) bold(beta)_k.$]
])

随机数值积分方法的强收敛阶大致可定义为最大指数 $gamma$，使得用 $M = 1\/Delta t$ 个长度 $Delta t$ 的步数值求解 SDE 时，存在常数 $K$ 满足
#eqn("8.31", $ E[abs(bold(x)(t_M) - hat(bold(x))(t_M))] <= K Delta t^gamma. $)
随机方法还存在第二类收敛，即弱收敛阶，下一节详细讨论。

可以证明（Kloeden 和 Platen，1999），在足够正则的假设下，欧拉–丸山方法的强收敛阶为 $gamma = 1\/2$，但后面会看到其弱收敛阶为 $alpha = 1$。强收敛阶只有 $1\/2$ 的原因是，余项中含 $dif beta_j(tau) dif beta(tau)$ 的项积分后留下含 $dif beta(tau)$ 的项，它只有 $dif t^(1/2)$ 阶。因此展开该项可把强收敛阶提高到 1。

现在对 $cal(L)_(beta, j) bold(L)(bold(x)(tau), tau)$ 做与式 (8.24) 相同的展开，得
#eqn("8.32", $ cal(L)_(beta, j) bold(L)(bold(x)(t), t) = cal(L)_(beta, j) bold(L)(bold(x)(t_0), t_0) + integral_(t_0)^t cal(L)_t cal(L)_(beta, j) bold(L) dif t + sum_j integral_(t_0)^t cal(L)_(beta, j)^2 bold(L) dif beta_j (tau). $)
代入式 (8.25) 得
#eqn("8.33", $ bold(x)(t) = bold(x)(t_0) + bold(f)(bold(x)(t_0), t_0)(t - t_0) + bold(L)(bold(x)(t_0), t_0)(bold(beta)(t) - bold(beta)(t_0)) + sum_j cal(L)_(beta, j) bold(L)(bold(x)(t_0), t_0) integral_(t_0)^t integral_(t_0)^tau dif beta_j (tau') dif bold(beta)(tau) + "余项". $)
关键在于出现的迭代伊藤积分
#eqn("8.34", $ integral_(t_0)^t integral_(t_0)^tau dif beta_j (tau') dif bold(beta)(tau). $)
计算这类积分及更一般的迭代伊藤积分相当不平凡。不过，假定确实能计算该积分并抽取相应布朗增量（注意各项并不独立），就得到如下 Milstein 方法。

#algo("8.2", "Milstein 方法", [
抽取 $hat(bold(x))(t_0) tilde p(bold(x)(t_0))$，把时间区间分为 $M$ 个长度 $Delta t$ 的步。每一步 $k$：
+ 联合抽取布朗运动增量及其迭代伊藤积分：
  #eqx[$bold(beta)_k = bold(beta)(t_(k+1)) - bold(beta)(t_k), quad bold(v)_k = integral_(t_k)^(t_(k+1)) integral_(t_k)^tau dif bold(beta)_j (tau') dif bold(beta)(tau).$]
+ 计算
  #eqx[$hat(bold(x))(t_(k+1)) = hat(bold(x))(t_k) + bold(f)(hat(bold(x))(t_k), t_k) Delta t + bold(L)(hat(bold(x))(t_k), t_k) bold(beta)_k + sum_j [sum_i (partial bold(L))/(partial x_i) bold(L)_(i j) bold(v)_k.$]
])

前一方法的强、弱收敛阶均为 1（$gamma = alpha = 1$）。困难在于联合抽取迭代随机积分与布朗运动（参见 Kloeden 和 Platen，1999）。但如果噪声是加性的，即 $bold(L)(bold(x), t) = bold(L)(t)$，Milstein 方法退化为欧拉–丸山方法；因此在加性噪声情形下，欧拉–丸山的强收敛阶也是 $gamma = 1$。

标量情形下可计算迭代随机积分：
#eqn("8.37", $ integral_(t_0)^t integral_(t_0)^tau dif beta(tau') dif beta(tau) = 1/2 [(beta(t) - beta(t_0))^2 - q(t - t_0)]. $)
于是标量 Milstein 方法可显式写成：

#algo("8.3", "标量 Milstein 方法", [
抽取 $hat(bold(x))(t_0) tilde p(bold(x)(t_0))$，把区间分为 $M$ 个长度 $Delta t$ 的步。每一步 $k$：
+ 抽取 $beta_k tilde cal(N)(0, q Delta t)$。
+ 计算
  #eqx[$hat(x)(t_(k+1)) = hat(x)(t_k) + f(hat(x)(t_k), t_k) Delta t + L(hat(x)(t_k), t_k) beta_k + 1/2 (partial L(hat(x)(t_k), t_k))/(partial x) L(hat(x)(t_k), t_k)(beta_k^2 - q Delta t).$]
])

通过纳入更多项可构造更高阶伊藤–泰勒展开；但若要推导高于 Milstein 的方法，会遇到更难计算的更高阶迭代伊藤积分。幸运的是，加性噪声情形容易得多，而且通常也很有用。考虑 $bold(L)$ 为常数的情形，此时 $cal(L)_t bold(L) = cal(L)_(beta, j) bold(L) = 0$。于是式 (8.25) 给出
#eqn("8.40", $ bold(x)(t) = bold(x)(t_0) + bold(f)(bold(x)(t_0), t_0)(t - t_0) + bold(L)(bold(beta)(t) - bold(beta)(t_0)) + integral_(t_0)^t integral_(t_0)^tau cal(L)_t bold(f) dif tau' dif tau + sum_j integral_(t_0)^t integral_(t_0)^tau cal(L)_(beta, j) bold(f) dif beta_j dif tau. $)
由于式 (8.24) 的恒等式完全一般，也可将其用于 $cal(L)_t bold(f)$ 与 $cal(L)_(beta, j) bold(f)$，得式 (8.41)、(8.42)，代入得
#eqn("8.43", $ bold(x)(t) &= bold(x)(t_0) + bold(f)(bold(x)(t_0), t_0)(t - t_0) + bold(L)(bold(beta)(t) - bold(beta)(t_0)) \
&quad + cal(L)_t bold(f)(bold(x)(t_0), t_0) ((t - t_0)^2)/2 + sum_j cal(L)_(beta, j) bold(f)(bold(x)(t_0), t_0) integral_(t_0)^t [bold(beta)_j (tau) - bold(beta)_j (t_0)] dif tau \
&quad + "余项". $)
因此近似为
#eqn("8.44", $ bold(x)(t) &approx bold(x)(t_0) + bold(f)(bold(x)(t_0), t_0)(t - t_0) + bold(L)(bold(beta)(t) - bold(beta)(t_0)) \
&quad + cal(L)_t bold(f)(bold(x)(t_0), t_0) ((t - t_0)^2)/2 + sum_j cal(L)_(beta, j) bold(f)(bold(x)(t_0), t_0) integral_(t_0)^t [bold(beta)_j (tau) - bold(beta)_j (t_0)] dif tau. $)
注意 $bold(beta)(t) - bold(beta)(t_0)$ 与积分 $integral_(t_0)^t [bold(beta)_j (tau) - bold(beta)_j (t_0)] dif tau$ 指的是同一布朗运动，故二者相关。幸运的是二者都是高斯的，联合分布容易计算：
#eqn("8.45", $ mat(integral_(t_0)^t [bold(beta)(tau) - bold(beta)(t_0)] dif tau; bold(beta)(t) - bold(beta)(t_0)) tilde cal(N)(mat(0; 0), mat(bold(Q)(t - t_0)^3\/3, bold(Q)(t - t_0)^2\/2; bold(Q)(t - t_0)^2\/2, bold(Q)(t - t_0))). $)
由此近似得到强收敛阶 1.5 的伊藤–泰勒展开方法，最近也在滤波理论语境中研究过（Arasaratnam 等，2010；Särkkä 和 Solin，2012）。

#algo("8.4", "常扩散矩阵的强 1.5 阶伊藤–泰勒方法", [
抽取 $hat(bold(x))(t_0) tilde p(bold(x)(t_0))$，把区间分为 $M$ 个长度 $Delta t$ 的步。每一步 $k$：
+ 从联合分布
  #eqx[$mat(bold(xi)_k; bold(beta)_k) tilde cal(N)(mat(bold(0); bold(0)), mat(bold(Q) Delta t^3\/3, bold(Q) Delta t^2\/2; bold(Q) Delta t^2\/2, bold(Q) Delta t))$]
  抽取随机变量 $bold(xi)_k$ 与 $bold(beta)_k$。
+ 计算
  #eqx[$hat(bold(x))(t_(k+1)) = hat(bold(x))(t_k) + bold(f)(hat(bold(x))(t_k), t_k) Delta t + bold(L) bold(beta)_k + bold(a)(hat(bold(x))(t_k)) (Delta t^2)/2 + sum_j bold(b)(hat(bold(x))(t_k)) bold(xi)_k,$]
  其中
  #eqx[$bold(a)(hat(bold(x))(t_k)) = (partial bold(f))/(partial t) + sum_i (partial bold(f))/(partial x_i) f_i + 1/2 sum_(i,j) (partial^2 bold(f))/(partial x_i partial x_j) [bold(L) bold(Q) bold(L)^T]_(i j), quad b_(k, j) = sum_i (partial bold(f))/(partial x_i) L_(i j).$]
])

关于高阶迭代伊藤积分，有一个由伊藤本人（Itô，1951）给出的标量关系：对 $n$ 次迭代伊藤积分应用伊藤公式，得
#eqn("8.49", $ n! integral_(t_0)^t integral_(t_0)^(tau_n) dots.c integral_(t_0)^(tau_2) dif beta(tau_1) dots.c dif beta(tau_n) = q^(n/2) (t - t_0)^(n/2) H_n ((beta(t) - beta(t_0))/(sqrt(q(t - t_0)))), $)
其中 $H_n(t)$ 是概率论中的埃尔米特多项式（$H_0 (t) = 1$，$H_1 (t) = t$，$H_2 (t) = t^2 - 1$，$H_3 (t) = t^3 - 3t$，dots.c），由递推 $H_(n+1)(t) = t H_n (t) - dif\/dif t H_n (t)$ 定义。式 (8.37) 的结果容易由上式验证。

== 伊藤–泰勒级数的弱近似

求解 SDE 的兴趣并不总在解的轨迹上。人们往往更关心给定时刻轨迹的分布而非其路径。因此，我们可能希望构造能足够准确描述状态轨迹概率分布的近似。伊藤过程的弱近似——即在分布上近似相同的过程——在构造近似时提供了大得多的自由。

例如，可以把 $bold(x)(t_0)$ 的分布替换为其他适当的概率分布，更重要的是可以把随机增量 $bold(beta)_k$ 替换为具有相似矩性质的更方便的近似 $hat(bold(beta))_k$。

这里所需的近似比强收敛准则所需的弱得多。弱收敛阶定义为最大指数 $alpha$，使得对任意多项式函数 $g$ 有
#eqn("8.50", $ abs(E[g(bold(x)(t_M))] - E[g(hat(bold(x))(t_M))]) <= K Delta t^alpha. $)
当扩散系数消失（$bold(L)(bold(x), t) = bold(0)$）时，取 $g(bold(x)) = bold(x)$，该弱收敛准则化为 ODE 的通常确定性收敛准则——强收敛准则也亦然。

对弱收敛，只需近似伊藤过程 $bold(x)(t)$ 的分布，因此可用具有相似矩性质的随机变量替代高斯增量。据此，可把算法 8.1 中的增量替换为近似增量 $hat(bold(beta))_k$，得到简化的弱欧拉–丸山格式
#eqn("8.51", $ hat(bold(x))(t_(k+1)) = hat(bold(x))(t_k) + bold(f)(hat(bold(x))(t_k), t_k) Delta t + bold(L)(hat(bold(x))(t_k), t_k) hat(bold(beta))_k, $)
其中 $hat(beta)_k^((j))$（$j = 1, 2, dots.c, s$）必须是满足适当矩条件的独立随机变量。例如可使用如下两点分布随机变量（Kloeden 和 Platen，1999）：
#eqn("8.52", $ P(hat(beta)_k^((j)) = plus.minus sqrt(Delta t)) = 1/2. $)
如前节所述，多维与高阶伊藤–泰勒近似还涉及额外随机变量与迭代伊藤积分，实践中难以使用。弱伊藤–泰勒近似也同样如此，但处理起来比强近似简单得多。经验法则是，Kloeden 和 Platen（1999）指出：当展开中包含直到重数 $alpha$ 的随机积分时，伊藤–泰勒近似以任意所需弱阶 $alpha = 1.0, 2.0, dots.c$ 收敛。作为例子，他们给出如下标量时不变弱 2.0 阶格式：

#algo("8.5", "标量弱 2.0 阶伊藤–泰勒方法", [
抽取 $hat(x)(t_0) tilde p(x(t_0))$，把区间分为 $M$ 个长度 $Delta t$ 的步。每一步 $k$：
#eqx[$hat(x)(t_(k+1)) = hat(x)(t_k) + f(hat(x)(t_k)) Delta t + L(hat(x)(t_k)) hat(beta)_k + 1/2 L(hat(x)(t_k)) (partial L(hat(x)(t_k)))/(partial x)(hat(beta)_k^2 - Delta t) + (partial f(hat(x)(t_k)))/(partial x) L(hat(x)(t_k)) hat(u)_k + 1/2 (f(hat(x)(t_k)) (partial f(hat(x)(t_k)))/(partial x) + 1/2 (partial^2 f(hat(x)(t_k)))/(partial x^2) L^2 (hat(x)(t_k)))(Delta t)^2 + (f(hat(x)(t_k)) (partial L(hat(x)(t_k)))/(partial x) + 1/2 (partial^2 L(hat(x)(t_k)))/(partial x^2) L^2 (hat(x)(t_k)))(hat(beta)_k Delta t - hat(u)_k).$]
])

可取（见 Kloeden 和 Platen，1999，第 14.2 节及式 29–32）
#eqn("8.54", $ hat(beta)_k = beta_k quad "与" quad hat(u)_k = 1/2 beta_k Delta t, quad beta_k tilde cal(N)(0, Delta t), $)
或者不考虑正态增量，而使用
#eqn("8.55", $ hat(beta)_k = (Delta t)^(1/2) xi_k quad "与" quad hat(u)_k = 1/2 (Delta t)^(3/2) xi_k, $)
其中 $xi_k$ 是独立三点分布随机变量：
#eqn("8.56", $ P(xi_k = plus.minus sqrt(3)) = 1/6 quad "与" quad P(xi_k = 0) = 2/3. $)

#example("8.6", "从三角非线性 SDE 仿真", [
考虑非线性伊藤随机微分方程模型：
#eqn("8.57", $ dif x = -1/10^2 sin(x) cos^3 (x) dif t + 1/10 cos^2 (x) dif beta, quad x(0) = x_0. $)
该模型有解 $x(t) = arctan(1\/10 beta(t) + tan(x_0))$，我们将它作为真值，其中 $beta(t)$ 是标准布朗运动。漂移 $f(x)$ 与扩散 $L(x)$ 的一、二阶导数为
#eqx[$(dif f)/(dif x) = -1/100 cos^2 (x)(2 cos(2x) - 1), quad (dif L)/(dif x) = 1/5 sin(x) cos(x),$]
#eqx[$(dif^2 f)/(dif x^2) = 1/100 (sin(2x) + 2 sin(4x)), quad (dif^2 L)/(dif x^2) = 1/5 cos(2x).$]
把算法 8.5 的弱 2.0 阶格式应用于该问题，并在 $t = 10$ 刻画解。取大步长 $Delta t = 1$，仿真 10000 条轨迹。图 8.1 展示了分别使用三点分布增量与高斯增量时 $hat(x)(10)$ 取值的直方图。尽管两种解的矩性质（均值、方差、偏度、峰度等）相似，高斯增量在可视化中显得更整洁。
])

#fig("8.1", [例 8.6 中 $t = 10$ 时的精确概率密度，以及用弱 2.0 阶格式分别使用三点分布增量与高斯增量仿真的 10000 个样本的直方图。两种解 (a)、(b) 具有相似的矩性质。], width: 80%)

== 普通龙格–库塔方法

龙格–库塔（RK）方法是近似求解常微分方程的一类重要迭代方法。其名称源于德国数学家 Carl Runge 和 Martin Wilhelm Kutta，现代许多方法都建立在其工作之上。

最简单的龙格–库塔方法是（前向）欧拉格式（见算法 2.6），它基于 ODE 系统的序贯线性化。该方法易于理解与实现，但全局误差线性依赖于步长 $Delta t$。Runge 的创新在于：把积分区间细分为中间步骤（如早先求积方法中的中点法则，其中被积函数与 $t$ 无关）可以构造更高效的方法。这类高阶方法能用更少步数达到同样精度，因而很有吸引力。

考虑第 2 章的一阶非线性 ODE
#eqn("8.58", $ (dif bold(x)(t))/(dif t) = bold(f)(bold(x)(t), t), quad bold(x)(t_0) = "给定", $)
积分得
#eqn("8.59", $ bold(x)(t) = bold(x)(t_0) + integral_(t_0)^t bold(f)(bold(x)(tau), tau) dif tau. $)
回忆上一章用泰勒级数展开 ODE 的解：
#eqn("8.60", $ bold(x)(t) = bold(x)(t_0) + bold(f)(bold(x)(t_0), t_0)(t - t_0) + 1/(2!) cal(L) bold(f)(bold(x)(t_0), t_0)(t - t_0)^2 + 1/(3!) cal(L)^2 bold(f)(bold(x)(t_0), t_0)(t - t_0)^3 + dots.c, $)
其中线性算子 $cal(L)(⋅) = partial\/(partial t)(⋅) + sum_i f_i partial\/(partial x_i)(⋅)$。若只考虑到 $Delta t$ 项，就得到无导数的欧拉格式。这里希望得到更高阶方法。为简单起见，停在 $(t - t_0)^2 = (Delta t)^2$ 项：
#eqn("8.63", $ bold(x)(t_0 + Delta t) approx bold(x)(t_0) + bold(f)(bold(x)(t_0), t_0) Delta t + 1/2 ((partial)/(partial t) bold(f)(bold(x)(t_0), t_0) + sum_i f_i (bold(x)(t_0), t_0) (partial)/(partial x_i) bold(f)(bold(x)(t_0), t_0))(Delta t)^2. $)
该式仍含导数，目标是把它用函数 $bold(f)(⋅, ⋅)$ 在若干点的取值表示。即寻找形式
#eqn("8.64", $ bold(x)(t_0 + Delta t) approx bold(x)(t_0) + a bold(f)(bold(x)(t_0), t_0) Delta t + b bold(f)(bold(x)(t_0) + c bold(f)(bold(x)(t_0), t_0) Delta t, t_0 + d Delta t) Delta t, $)
其中 $a, b, c, d$ 未知。最后一项可在 $bold(f)(bold(x)(t_0), t_0)$ 附近做截断泰勒展开（线性化）：
#eqn("8.65", $ bold(f)(bold(x)(t_0) + c bold(f)(bold(x)(t_0), t_0) Delta t, t_0 + d Delta t) approx bold(f)(bold(x)(t_0), t_0) + c sum_i f_i (bold(x)(t_0), t_0) (partial)/(partial x_i) bold(f)(bold(x)(t_0), t_0) Delta t + d (partial bold(f))/(partial t) Delta t. $)
合并两式得
#eqn("8.66", $ bold(x)(t_0 + Delta t) approx bold(x)(t_0) + (a + b) bold(f)(bold(x)(t_0), t_0) Delta t + b (c sum_i f_i (partial bold(f))/(partial x_i) + d (partial bold(f))/(partial t))(Delta t)^2. $)
与式 (8.63) 比较，得到系数条件
#eqn("8.67", $ a = 1/2, quad b = 1/2, quad c = 1, quad d = 1. $)
因此该方法的近似步可写为
#eqn("8.68", $ hat(bold(x))(t_0 + Delta t) = bold(x)(t_0) + 1/2 [bold(f)(tilde(bold(x))_1, t_0) + bold(f)(tilde(bold(x))_2, t_0 + Delta t)] Delta t, $)
其中支撑值
#eqn("8.69", $ tilde(bold(x))_1 = bold(x)(t_0), quad tilde(bold(x))_2 = bold(x)(t_0) + bold(f)(tilde(bold(x))_1, t_0) Delta t. $)
这里推导出的是两阶段方法（实际上就是算法 2.7 的 Heun 方法）。如何截断、截断什么，决定展开中的项数，从而也影响需求解的方程数。阶数越高，推导越复杂；但一般原则不变：龙格–库塔方法通过在若干点计算函数 $bold(f)(⋅, ⋅)$ 并加权这些计算值来构造。

普通龙格–库塔方法的一般 $s$ 阶段算法可写为：

#algo("8.7", "龙格–库塔方法", [
从 $hat(bold(x))(t_0) = bold(x)(t_0)$ 出发，把区间分为 $M$ 步 $t_0 < t_1 < dots.c < t_M = t$，使 $Delta t = t_(k+1) - t_k$。方法由其 Butcher 表
#eqx[$mat(bold(c), bold(A); , bold(alpha)^T)$]
定义。每一步 $k$：
#eqx[$hat(bold(x))(t_(k+1)) = hat(bold(x))(t_k) + sum_(i=1)^s alpha_i bold(f)(tilde(bold(x))_i, tilde(t)_i) Delta t,$]
其中 $tilde(t)_i = t_k + c_i Delta t$，$tilde(bold(x))_i = hat(bold(x))(t_k) + sum_(j=1)^s A_(i j) bold(f)(tilde(bold(x))_j, tilde(t)_j) Delta t$。
])

普通龙格–库塔方法常用如下表格（Butcher 表）表示：
#eqn("8.72", $ mat(c_1, A_(1,1), , , ; c_2, A_(2,1), A_(2,2), , ; dots.v, dots.v, dots.v, , ; c_s, A_(s,1), A_(s,2), dots.c, A_(s,s); , alpha_1, alpha_2, dots.c, alpha_s). $)
显式龙格–库塔方法称为\_相容\_的，若对 $i = 2, 3, dots.c, s$ 有 $sum_(j=1)^(i-1) A_(i j) = c_i$。

下面给出两种常用方法的 Butcher 表。

#example("8.8", "前向欧拉", [
算法 2.6 的前向欧拉格式具有 Butcher 表
#eqn("8.73", $ mat(0, 0; , 1), $)
它给出递推 $hat(bold(x))(t_(k+1)) = hat(bold(x))(t_k) + bold(f)(hat(bold(x))(t_k), t_k) Delta t$。
])

#example("8.9", "四阶龙格–库塔方法", [
算法 2.8 的经典 RK4 方法具有如下 Butcher 表：
#eqn("8.74", $ mat(0, , , , ; 1/2, 1/2, , , ; 1/2, 0, 1/2, , ; 1, 0, 0, 1, ; , 1/6, 1/3, 1/3, 1/6). $)
])

上述龙格–库塔格式都是所谓显式格式。当解包含快速变化项时，显式格式可能出现数值不稳定；这类问题称为刚性方程，需要显式格式使用很小步长才能不发散。

更适合刚性问题的是所谓隐式龙格–库塔方法，它们为迭代解提供额外稳定性。隐式方法的 Butcher 表不再是下三角，而可以是满的。使用满表的后果是每一步都必须求解一个代数方程组，计算代价显著增加；但隐式方法比显式方法稳定性更好，尤其对刚性方程。

#example("8.10", "后向欧拉", [
隐式后向欧拉格式具有 Butcher 表
#eqn("8.75", $ mat(1, 1; , 1), $)
它给出递推 $hat(bold(x))(t_(k+1)) = hat(bold(x))(t_k) + bold(f)(hat(bold(x))(t_(k+1)), t_k + Delta t) Delta t$。
])

龙格–库塔方法还有许多其他主题，如稳定性分析与自适应步长方法，这里不讨论。

#example("8.11", "ODE 求解器比较", [
研究二维非线性常微分方程组：
#eqn("8.76", $ dot(x)_1 = x_1 - x_2 - x_1^3, quad dot(x)_2 = x_1 + x_2 - x_2^3. $)
该系统只有一个不动点 $bold(x) = (0, 0)$（不稳定螺线），但还有一个极限环。我们通过仿真该问题的轨迹来检验各种龙格–库塔方法。取时间跨度 $[0, 10]$，步长 $Delta t = 24$。演示的方法为前向（显式）欧拉法、Heun 法、后向（隐式）欧拉法和经典四阶龙格–库塔法。图 8.2 给出每种方法分别从四个象限出发的六条轨迹。理想情况下结果应对称，但前向欧拉的结果明显与其余方法不符。
])

#fig("8.2", [例 8.11 中四种龙格–库塔格式在相同问题、步长 $Delta t = 24$ 下的演示（$x_1$–$x_2$ 平面）。], width: 86%)

== 强随机龙格–库塔方法

本章前面考虑的伊藤–泰勒近似的一个实际缺点是，每一步都必须确定并计算漂移与扩散函数的各阶导数。不过，存在避免使用导数的离散时间近似，一般称为随机龙格–库塔方法。随机版本的龙格–库塔方法不像确定性方法那样简单。

如前所述，欧拉–丸山格式容易通过离散化时间区间并把 SDE 求解器写成递推算法来构造，因此可看作最简单的随机龙格–库塔方法——类似于把欧拉法看作简单的普通龙格–库塔格式。

实践中，高阶随机龙格–库塔方法可通过把 Milstein 方法（算法 8.2 或 8.3）中的闭式导数替换为适当有限差分来导出（见 Kloeden 等，1994；Kloeden 和 Platen，1999）。若启发式地把算法 8.3 中的偏导数替换为有限差分，对时不变标量模型可写出
#eqn("8.77", $ hat(x)(t_(k+1)) = hat(x)(t_k) + f(hat(x)(t_k)) Delta t + L(hat(x)(t_k)) beta_k + 1/(2 sqrt(Delta t)) [L(tilde(x)) - L(hat(x)(t_k))][beta_k^2 - q Delta t], $)
其中支撑值 $tilde(x) = hat(x)(t_k) + L(hat(x)(t_k)) sqrt(Delta t)$。该方法的强收敛阶为 1.0。

但我们仍无法摆脱 Milstein 方法中出现的迭代伊藤积分。需要指出，随机龙格–库塔方法不能简单作为确定性龙格–库塔方法的推广——见 Burrage 等（2006），它是对 Wilkie（2004）文章的回应。

为提供适用面更广的视角，采用与普通龙格–库塔方法类似的推导。回忆多维 SDE
#eqn("8.78", $ dif bold(x) = bold(f)(bold(x)(t), t) dif t + bold(L)(bold(x)(t), t) dif bold(beta), quad bold(x)(t_0) tilde p(bold(x)(t_0)), $)
积分形式为式 (8.79)，对 $bold(f)$、$bold(L)$ 应用伊藤公式并整理得伊藤–泰勒展开 (8.80)。与上节一样，可对其中每一项考虑各种程度的截断展开；整理后可得到与普通 RK 格式类似的表格化形式，但涉及迭代与交叉伊藤积分的额外项使公式复杂化。

Rößler（2010）考虑了一类一般的多维强 1.0 阶随机龙格–库塔格式，其中迭代积分在格式主体中避免出现，只出现在支撑值中。更一般的表述将在下一节考虑弱阶方法时给出。Rößler 的一般多维格式可概括为如下算法。

#algo("8.12", "强 1.0 阶随机龙格–库塔方法", [
从 $hat(bold(x))(t_0) tilde p(bold(x)(t_0))$ 出发，把区间分为 $M$ 个长度 $Delta t$ 的步。方法由扩展 Butcher 表
#eqx[$mat(bold(c)^((0)), bold(A)^((0)), bold(B)^((0)); bold(c)^((1)), bold(A)^((1)), bold(B)^((1)); , bold(alpha)^T, bold(beta)^((1) T), bold(beta)^((2) T))$]
刻画。每一步 $k$：
#eqx[$hat(bold(x))(t_(k+1)) = hat(bold(x))(t_k) + sum_i alpha_i bold(f)(hat(bold(x))_i^((0)), t_k + c_i^((0)) Delta t) Delta t + sum_(i,n) (beta_i^((1)) bold(beta)_k^((n)) + beta_i^((2)) sqrt(Delta t)) bold(L)_n (hat(bold(x))_i^((n)), t_k + c_i^((1)) Delta t),$]
支撑值
#eqx[$hat(bold(x))_i^((0)) = hat(bold(x))(t_k) + sum_j A_(i j)^((0)) bold(f)(hat(bold(x))_j^((0)), t_k + c_j^((0)) Delta t) Delta t + sum_(j,l) B_(i j)^((0)) bold(L)_l (hat(bold(x))_j^((l)), t_k + c_j^((1)) Delta t) bold(beta)_k^((l)),$]
#eqx[$hat(bold(x))_i^((n)) = hat(bold(x))(t_k) + sum_j A_(i j)^((1)) bold(f)(hat(bold(x))_j^((0)), t_k + c_j^((0)) Delta t) Delta t + sum_(j,l) B_(i j)^((1)) bold(L)_l (hat(bold(x))_j^((l)), t_k + c_j^((1)) Delta t) (tilde(beta))_k^((l,n))/sqrt(Delta t),$]
对 $i = 1, 2, dots.c, s$ 与 $n = 1, 2, dots.c, s$。
])

算法 8.12 中的增量由伊藤积分给出：
#eqn("8.85", $ bold(beta)_k^((i)) = integral_(t_k)^(t_(k+1)) dif bold(beta)_i (tau), quad tilde(beta)_k^((i,j)) = integral_(t_k)^(t_(k+1)) integral_(t_k)^(tau_2) dif bold(beta)_i (tau_1) dif bold(beta)_j (tau_2), $)
对 $i, j = 1, 2, dots.c, s$。增量 $bold(beta)_k^((i))$ 是正态随机变量，联合满足 $bold(beta)_k tilde cal(N)(bold(0), bold(Q) Delta t)$。迭代伊藤积分 $tilde(beta)_k^((i,j))$ 更棘手。当 $i = j$ 时，由式 (8.49) 可得
#eqn("8.87", $ tilde(beta)_k^((i,i)) = 1/2 [(bold(beta)_k^((i)))^2 - bold(Q)_(i i) Delta t], $)
这也可推广到更高阶。当 $i != j$ 时，不能精确仿真该积分，但可近似。近似格式见 Wiktorsson（2001），实现细节见 Gilsing 和 Shardlow（2007）。

#example("8.13", "欧拉–丸山的 Butcher 表", [
欧拉–丸山方法的扩展 Butcher 表为
#eqn("8.88", $ mat(0, 0, 0; 0, 0, 0; , 1, 1, 0), $)
如前所述其强收敛阶为 0.5。
])

构造有用且有效的随机龙格–库塔格式是一个精细过程，这里不展开。转而介绍 Rößler（2010）提出的一个相当高效且通用的格式，可写成如下算法。

#algo("8.14", "Rößler 强 1.0 阶随机龙格–库塔方法", [
考虑具有如下扩展 Butcher 表的随机龙格–库塔方法（原书表中数值），对应迭代格式
#eqx[$hat(bold(x))(t_(k+1)) = hat(bold(x))(t_k) + 1/2 {bold(f)(hat(bold(x))(t_k), t_k) + bold(f)(hat(bold(x))_2^((0)), t_k + Delta t)} Delta t + sum_n {bold(beta)_k^((n)) bold(L)_n (hat(bold(x))(t_k), t_k) + 1/2 sqrt(Delta t) bold(L)_n (hat(bold(x))_2^((n)), t_k + Delta t) - bold(L)_n (hat(bold(x))_3^((n)), t_k + Delta t)},$]
支撑值
#eqx[$hat(bold(x))_2^((0)) = hat(bold(x))(t_k) + bold(f)(hat(bold(x))(t_k), t_k) Delta t, quad hat(bold(x))_2^((n)) = hat(bold(x))(t_k) + bold(f)(hat(bold(x))(t_k), t_k) Delta t + sum_l bold(L)_l (hat(bold(x))(t_k), t_k) (tilde(beta))_k^((l,n))/sqrt(Delta t),$]
#eqx[$hat(bold(x))_3^((n)) = hat(bold(x))(t_k) + bold(f)(hat(bold(x))(t_k), t_k) Delta t - sum_l bold(L)_l (hat(bold(x))(t_k), t_k) (tilde(beta))_k^((l,n))/sqrt(Delta t).$]
])

#example("8.15", "Duffing van der Pol 振子", [
考虑如下简化的 Duffing van der Pol 振子：
#eqn("8.93", $ dot(dot(x)) + dot(x) - (alpha - x^2) x = x w(t), quad alpha > 0, $)
由谱密度为 $q$ 的乘性白噪声 $w(t)$ 驱动。以 $bold(x)(t) = (x, dot(x))$ 为状态，相应的二维伊藤 SDE 为
#eqn("8.94", $ mat(dif x_1; dif x_2) = mat(x_2; x_1 (alpha - x_1^2) - x_2) dif t + mat(0; x_1) dif beta, $)
其中 $beta(t)$ 是一维布朗运动。确定性版本（$q = 0$）有稳态 $bold(x) = (0, 0)$ 与 $bold(x) = (plus.minus sqrt(alpha), 0)$，前者也是该随机微分方程的退化稳态。

取 $alpha = 1$。先研究无扩散（$q = 0$）的确定性解。图 8.3 给出 10 条轨迹，每条初始值 $x_1(0)$ 不同。取步长 $Delta t = 25$，时间跨度 $[0, 20]$。然后用 $q = 0.52$ 的 SDE 模型重复该结果，每条轨迹使用相同的噪声实现，并用算法 8.14 的强 1.0 阶方法仿真。图 8.4 给出轨迹演化。
])

#fig("8.3", [例 8.15 中 Duffing van der Pol 振子模型仿真的轨迹。确定性解（$q = 0$）收敛到两个稳态之一；随机情形（$q = 0.52$）各轨迹使用相同的噪声实现。(a) 确定性；(b) 随机。], width: 86%)
#fig("8.4", [图 8.3 中随机 Duffing van der Pol 振子模型的轨迹随时间的演化。], width: 78%)

通过考虑伊藤–泰勒展开中的更多项可构造更高阶方法。然而，这未必很实用，因为所需函数计算次数随格式复杂度增长。不过对于具有某些特殊结构的模型仍可能可行，例如可交换噪声、加性噪声模型（$bold(L)(bold(x), t) approx bold(L)(t) = bold(L)(t)$）或对角噪声模型。

Kloeden 等（1994）、Kloeden 和 Platen（1999）以及 Rößler（2006）也提出了许多随机龙格–库塔方法。若噪声为加性，则可推导算法 8.4 方法的龙格–库塔对应物，用有限差分近似替代闭式导数（Kloeden 和 Platen，1999）。当 $bold(L)$ 为常数时，得到如下算法。

#algo("8.16", "常扩散的强 1.5 阶 SRK 方法", [
抽取 $hat(bold(x))(t_0) tilde p(bold(x)(t_0))$，把区间分为 $M$ 个长度 $Delta t$ 的步。每一步 $k$：
+ 从联合分布
  #eqx[$mat(bold(xi)_k; bold(beta)_k) tilde cal(N)(mat(bold(0); bold(0)), mat(bold(Q) Delta t^3\/3, bold(Q) Delta t^2\/2; bold(Q) Delta t^2\/2, bold(Q) Delta t))$]
  抽取 $bold(xi)_k$ 与 $bold(beta)_k$。
+ 计算
  #eqx[$hat(bold(x))(t_(k+1)) = hat(bold(x))(t_k) + bold(f)(hat(bold(x))(t_k), t_k) Delta t + bold(L) bold(beta)_k + 1/4 sum_j [bold(f)(hat(bold(x))_j^+, t_(k+1)) - 2 bold(f)(hat(bold(x))(t_k), t_k) + bold(f)(hat(bold(x))_j^-, t_(k+1))] Delta t + 1/(2 sqrt(Delta t)) sum_j [bold(f)(hat(bold(x))_j^+, t_(k+1)) - bold(f)(hat(bold(x))_j^-, t_(k+1))] bold(xi)_(k, j),$]
  其中支撑值 $hat(bold(x))_j^(plus.minus) = hat(bold(x))(t_k) + 1/s bold(f)(hat(bold(x))(t_k), t_k) Delta t plus.minus bold(L)_j sqrt(Delta t)$（$j = 1, 2, dots.c, s$）。
])

== 弱随机龙格–库塔方法

本章前面看到，可以构造 SDE 的弱近似，此时关心的不是解轨迹而是其分布。计算上通常方便用龙格–库塔式近似替代弱伊藤–泰勒近似，从而避免使用漂移与扩散系数的导数。

作为这类弱格式的例子，考虑 Platen 提出的如下时不变 SDE 标量弱 2.0 阶龙格–库塔格式（见 Kloeden 和 Platen，1999）：
#eqn("8.98", $ hat(x)(t_(k+1)) = hat(x)(t_k) + 1/2 [f(hat(x)(t_k)) + f(tilde(x))] Delta t + 1/4 [L(tilde(x)^+) + 2 L(hat(x)(t_k)) + L(tilde(x)^-)] hat(beta)_k + 1/(4 sqrt(Delta t)) [L(tilde(x)^+) - L(tilde(x)^-)](hat(beta)_k^2 - q Delta t), $)
支撑值 $tilde(x) = hat(x)(t_k) + f(hat(x)(t_k)) Delta t + L(hat(x)(t_k)) hat(beta)_k$、$tilde(x)^plus.minus = hat(x)(t_k) + f(hat(x)(t_k)) Delta t plus.minus L(hat(x)(t_k)) sqrt(Delta t)$。

Rößler（2009）考虑了一类一般的多维弱 2.0 阶随机龙格–库塔格式。为简单起见，下面只考虑仅由标准布朗运动驱动的模型；对扩散矩阵 $bold(Q)$ 非单位阵的模型，可把缩放并入扩散矩阵。Rößler 的一般多维格式如下。

#algo("8.17", "弱 2.0 阶随机龙格–库塔方法", [
从 $hat(bold(x))(t_0) tilde p(bold(x)(t_0))$ 出发，把区间分为 $M$ 步 $t_0 < t_1 < dots.c < t_M = t$，使 $Delta t = t_(k+1) - t_k$。方法由扩展 Butcher 表（含 $bold(c)^((0))$、$bold(A)^((0))$、$bold(B)^((0))$；$bold(c)^((1))$、$bold(A)^((1))$、$bold(B)^((1))$；$bold(c)^((2))$、$bold(A)^((2))$、$bold(B)^((2))$；以及 $bold(alpha)^T, bold(beta)^((1) T), dots.c, bold(beta)^((4) T)$）刻画。每一步 $k$：
#eqx[$hat(bold(x))(t_(k+1)) = hat(bold(x))(t_k) + sum_i alpha_i bold(f)(hat(bold(x))_i^((0)), t_k + c_i^((0)) Delta t) Delta t + sum_(i,n) beta_i^((1)) bold(L)_n (hat(bold(x))_i^((n)), t_k + c_i^((1)) Delta t) hat(bold(beta))_k^((n)) + sum_(i,n) beta_i^((2)) bold(L)_n (hat(bold(x))_i^((n)), t_k + c_i^((1)) Delta t) (hat(beta))_k^((n,n))/sqrt(Delta t) + sum_(i,n) beta_i^((3)) bold(L)_n (hat(bold(x))_i^((n)), t_k + c_i^((2)) Delta t) hat(bold(beta))_k^((n)) + sum_(i,n) beta_i^((4)) bold(L)_n (hat(bold(x))_i^((n)), t_k + c_i^((2)) Delta t) sqrt(Delta t),$]
支撑值按式 (8.101)–(8.103) 定义（见原文）。
])

算法 8.17 中的增量由双伊藤积分给出（与强随机龙格–库塔情形完全相同），但在弱格式中可使用如下近似（参见例如 Kloeden 和 Platen，1999；Rößler，2009）：
#eqn("8.104", $ hat(beta)_k^((i,j)) = cases(1/2 (hat(beta)_k^((i)) hat(beta)_k^((j)) + sqrt(Delta t) hat(u)_k^((i))) & "若" i < j, 1/2 (hat(beta)_k^((i)) hat(beta)_k^((j)) - sqrt(Delta t) hat(u)_k^((j))) & "若" i > j, 1/2 [(hat(beta)_k^((i)))^2 - Delta t] & "若" i = j), $)
对 $i, j = 1, 2, dots.c, s$。这里只需要 $2 s - 1$ 个独立随机变量，不再遇到强随机龙格–库塔格式中的交叉项积分问题。例如可取 $hat(beta)_k^((i))$ 为独立三点分布随机变量：
#eqn("8.105", $ P(hat(beta)_k^((i)) = plus.minus sqrt(3 Delta t)) = 1/6 quad "与" quad P(hat(beta)_k^((i)) = 0) = 2/3, $)
支撑变量 $hat(u)_k^((i))$ 为独立两点分布随机变量：
#eqn("8.106", $ P(hat(u)_k^((i)) = plus.minus sqrt(Delta t)) = 1/2. $)
Rößler（2009）例如提出如下多维弱 2.0 阶随机龙格–库塔格式，它只需计算两次 $bold(f)(⋅, ⋅)$、每个 $bold(L)_i (⋅)$ 只计算五次。

#algo("8.18", "Rößler 弱 2.0 阶随机龙格–库塔方法", [
考虑具有如下扩展 Butcher 表的随机龙格–库塔方法（原书表中数值），对应迭代格式：
#eqx[$hat(bold(x))(t_(k+1)) = hat(bold(x))(t_k) + Delta t/2 {bold(f)(hat(bold(x))(t_k), t_k) + bold(f)(hat(bold(x))_2^((0)), t_k + Delta t)} + sum_n [1/2 bold(L)_n (hat(bold(x))(t_k), t_k) + 1/4 bold(L)_n (hat(bold(x))_2^((n)), t_k + Delta t) + 1/4 bold(L)_n (hat(bold(x))_3^((n)), t_k + Delta t)] hat(bold(beta))_k^((n)) + sum_n [1/2 bold(L)_n (hat(bold(x))_2^((n)), t_k + Delta t) - 1/2 bold(L)_n (hat(bold(x))_3^((n)), t_k + Delta t)] (hat(beta))_k^((n,n))/sqrt(Delta t) + sum_n [1/4 bold(L)_n (tilde(bold(x))_2^((n)), t_k + Delta t) + 1/4 bold(L)_n (tilde(bold(x))_3^((n)), t_k + Delta t) - 1/2 bold(L)_n (hat(bold(x))(t_k), t_k)] hat(bold(beta))_k^((n)) + sum_n [1/2 bold(L)_n (tilde(bold(x))_2^((n)), t_k + Delta t) - 1/2 bold(L)_n (tilde(bold(x))_3^((n)), t_k + Delta t)] sqrt(Delta t),$]
支撑值 $hat(bold(x))_1^((0)) = hat(bold(x))_1^((n)) = tilde(bold(x))_1^((n)) = hat(bold(x))(t_k)$，其余按式 (8.109)–(8.113) 定义（见原文）。
])

#example("8.19", "Duffing van der Pol 问题的弱近似", [
例 8.15 中考虑了两稳态的零扩散 van der Pol 振子。现在关心初始条件 $bold(x)(0) = (.3, 0)$ 时 $t = 20$ 的解。采用弱 2.0 阶的算法 8.18 随机龙格–库塔方法，时间跨度 $[0, 20]$，离散间隔 $Delta t = 24$。$Delta t$ 这么大时欧拉–丸山方法给不出合理结果。图 8.5 给出 $x_1 (20)$ 取值的直方图。
])

#fig("8.5", [例 8.19 中用弱 2.0 阶随机龙格–库塔格式仿真的 10000 个样本在 $t = 20$ 时 Duffing van der Pol 振子状态 $x_1 (t)$ 的直方图。], width: 70%)

== 随机 Verlet 算法

随机 Verlet 算法（见 Burrage 等，2007）是一种数值求解二阶随机微分方程的格式，最著名的是用于积分牛顿运动方程，主要应用于分子动力学、计算机图形学及其他工程领域。

考虑如下形式的二阶 SDE：
#eqn("8.114", $ dot(dot(x)) = f(x) - gamma b^2 (x) dot(x) + b(x) w(t), $)
其中 $gamma$ 是阻尼参数，$w(t)$ 是谱密度为 $q$ 的白噪声过程，$b(x)$ 是给定函数。若 $b(x)$ 不是常数，模型具有乘性噪声。可将其改写为一阶方程组：
#eqn("8.115", $ dif bold(x)(t) = bold(v)(t) dif t, quad dif bold(v)(t) = -gamma b^2 (bold(x)(t)) bold(v)(t) dif t + bold(f)(bold(x)(t)) dif t + b(bold(x)(t)) dif bold(beta)(t). $)
Verlet 方法基于考虑离散时间步 $t_(k-1)$ 与 $t_(k+1)$ 之间的中心差分，由相应两个伊藤–泰勒展开相加得到。这里考虑 Verlet 算法族中称为蛙跳法的变体，它包含支撑半步。蛙跳法中速度与位置相继更新而非同时更新。

#algo("8.20", "蛙跳 Verlet", [
从初始分布抽取 $hat(bold(x))(t_0)$、$hat(bold(v))(t_0)$，把区间分为 $M$ 个长度 $Delta t$ 的步。每一步 $k$：
+ 抽取 $beta_k tilde cal(N)(0, q Delta t)$。
+ 计算半步支撑值：
  #eqx[$tilde(bold(x)) = hat(bold(x))(t_k) + 1/2 bold(v)(t_k) Delta t.$]
+ 更新速度与位置：
  #eqx[$hat(bold(v))(t_(k+1)) = hat(bold(v))(t_k) - gamma b^2 (tilde(bold(x))) hat(bold(v))(t_k) Delta t + bold(f)(tilde(bold(x))) Delta t + b(tilde(bold(x))) beta_k,$]
  #eqx[$hat(bold(x))(t_(k+1)) = tilde(bold(x)) + 1/2 hat(bold(v))(t_(k+1)) Delta t.$]
])

当 $b(x) = 0$ 时，该方法化为标准的普通蛙跳格式（参见例如 Allen 和 Tildesley，1991）。

蛙跳 Verlet 算法的优点是保持位置与速度的独立；此外它是时间可逆的，即向前与向后积分行为相同。该算法不需要比欧拉–丸山方法更多的函数计算，因此对这类二阶 SDE 很有吸引力。

#example("8.21", "弹簧模型的蛙跳解", [
回忆例 3.10 的随机弹簧模型。该模型是 LTI SDE，前面已给出闭式解。取 $b(x) = 1$、$gamma = gamma_0$、$f(x) = -nu^2 x$，可将其改写为式 (8.114) 的二阶形式。图 8.6 给出估计 $dot(x)(t)$ 方差 $\hat(P)_(dot(x))(t)$ 的平均绝对误差随步长 $Delta t$ 的变化。其他参数固定为 $nu = 1$、$gamma = 1$、$q = 1$。将蛙跳 Verlet 与计算复杂度相近的欧拉–丸山方法比较，后者对这类二阶 SDE 的表现较差。
])

#fig("8.6", [例 8.21 中弹簧模型估计 $dot(x)(t)$ 方差时蛙跳 Verlet 与欧拉–丸山方法的平均绝对误差比较。], width: 78%)

== 精确算法

精确算法（Beskos 和 Roberts，2005；Beskos 等，2006a,b，2008；Iacus，2008）可用于从如下形式 SDE 仿真精确样本（无离散化误差）：
#eqn("8.120", $ dif bold(x) = bold(f)(bold(x)) dif t + dif bold(beta), $)
其中 $bold(f)$ 可表示为标量函数的梯度，$bold(f)(bold(x)) = nabla phi(bold(x))$，$bold(beta)$ 是标准布朗运动向量。利用第 7.1 节的兰佩尔蒂变换（同时注意其限制），该方法可推广到其他类型 SDE。

首先回忆，拒绝采样是通过从另一概率分布 $q_2$ 抽样来从某概率分布 $q_1$ 抽样的方法。该方法要求对某 $epsilon > 0$ 有 $q_1 (x) <= epsilon q_2 (x)$。拒绝采样按如下步骤进行：
+ 从 $q_2 (x)$ 抽取 $x$；
+ 从均匀分布 $U(0, 1)$ 抽取随机变量 $u$；
+ 若 $u < epsilon q_1 (x) \/ q_2 (x)$，接受 $x$，否则回到第一步。

不过，也可等价地按如下方式构造拒绝采样，这对精确算法更有用：
+ 抽取 $(x, I)$，使 $x tilde q_2 (x)$ 且 $P(I = 1 | x) = epsilon q_1 (x) \/ q_2 (x)$；
+ 若 $I = 1$ 则接受 $x$，否则回到第一步。

对 SDE，需要把似然比 $q_1 (x)\/q_2 (x)$ 替换为 Radon–Nikodym 导数。考虑以布朗运动为提议分布从 SDE 抽样。设 $P_x$ 与 $P_beta$ 分别为过程 $bold(x)$ 与布朗运动的测度，则由吉尔萨诺夫定理有似然比
#eqn("8.121", $ (dif P_x)/(dif P_beta) = exp(integral_0^T bold(f)^T (bold(beta)) dif bold(beta) - 1/2 integral_0^T norm(bold(f)(bold(beta)))^2 dif t). $)
假设存在标量函数 $phi$ 使 $bold(f)(bold(x)) = nabla phi(bold(x))$。对 $phi(bold(beta))$ 应用伊藤公式得式 (8.123)，即式 (8.124)，从而
#eqn("8.125", $ (dif P_x)/(dif P_beta) = exp(phi(bold(beta)(T)) - phi(bold(beta)(0)) - 1/2 integral_0^T [norm(bold(f)(bold(beta)))^2 + nabla ⋅ bold(f)(bold(beta))] dif t). $)
现在定义有偏布朗运动 $tilde(bold(beta))$，使其终点具有正比于
#eqn("8.126", $ h(tilde(bold(beta))(T)) prop exp(phi(tilde(bold(beta))(T)) - 1/(2T) norm(tilde(bold(beta))(T))^2) $)
的密度。则有
#eqn("8.127", $ (dif P_x)/(dif P_(tilde(beta))) prop exp(-1/2 integral_0^T [norm(bold(f)(bold(beta)))^2 + nabla ⋅ bold(f)(bold(beta))] dif t). $)
只要 $norm(bold(f)(bold(beta)))^2 + nabla ⋅ bold(f)(bold(beta))$ 有下界，就可找到非负函数 $rho$ 使
#eqn("8.128", $ (dif P_x)/(dif P_(tilde(beta))) prop exp(-integral_0^T rho(bold(beta)) dif t) <= 1. $)
该函数形式为
#eqn("8.129", $ rho(bold(beta)) = 1/2 [norm(bold(f)(bold(beta)))^2 + nabla ⋅ bold(f)(bold(beta))] - c, $)
其中 $c$ 是适当常数。再假设 $rho(bold(beta)) <= M$。于是有：

#defblock("定理 8.22", [设 $Pi$ 是 $[0, T] times [0, M]$ 上单位强度的齐次泊松过程，$N$ 是过程在 $rho$ 图像下方 $(t, rho(t))$ 的点数。则
#eqx[$p(N = 0) = exp(-integral_0^T rho(t) dif t).$]
])

现在可把事件 $N = 0$ 取为拒绝采样中的事件 $I = 1$。关键观察是：要判断是否 $N = 0$，无需抽取 $bold(beta)$ 的整个路径——只需知道泊松过程抽样点处 $rho(bold(beta)(t))$ 的值，为此能够抽取这些点（即过程的骨架）就足够了。

基本算法如下（Beskos 等，2006b 中称为 EA1）。

#algo("8.23", "精确算法", [
精确算法（EA）由以下步骤构成：
+ 从强度为 $Lambda = T M$ 的泊松分布仿真 $Phi$。
+ 在 $[0, T] times [0, M]$ 上均匀仿真 $Phi$ 个样本 $(t_i, x_i)$。
+ 在时刻 ${t_i}$ 仿真有偏布朗运动 $tilde(bold(beta))$ 的骨架，使 $tilde(bold(beta))(T) tilde h$ 且 $tilde(bold(beta))(0) = 0$。
+ 通过检查多少次 $x_i < rho(tilde(bold(beta))(t_i))$ 来评估 $N$。
+ 若 $N = 0$ 转到第 6 步，否则回到第 1 步。
+ 在所有点对 $(t_(i+1), t_i)$ 之间仿真布朗桥。
])

对有界区域的各种扩展见 Beskos 和 Roberts（2005）以及 Beskos 等（2006a,b，2008）的文章。

#example("8.24", "正弦扩散的精确仿真", [
考虑正弦扩散模型
#eqn("8.131", $ dif x = sin(x) dif t + dif beta, quad x(0) = 0, $)
其中 $beta(t)$ 是标准布朗运动。可取 $phi(x) = 1 - cos(x)$，于是
#eqn("8.132", $ rho(beta) = 1/2 [sin^2 (beta) + cos(beta) + 1]. $)
取 $T = 1.5$，用精确算法从该 SDE 仿真，并画出时刻 $T$ 的解的直方图。样本分布的直方图见图 8.7。
])

#fig("8.7", [用精确算法仿真的正弦扩散模型在 $T = 1.5$ 时的 $N = 100000$ 条样本路径的直方图（见例 8.24）。], width: 70%)

== 习题

#exer("8.1", [考虑标量 SDE
#eqn("8.133", $ dif x = c x dif t + g x dif beta, quad x(0) = x_0, $)
其中 $c$、$g$、$x_0$ 为正的常数，$beta(t)$ 是标准布朗运动。\
(a) 用伊藤公式验证该方程的解为 $x(t) = x_0 exp((c - g^2\/2) t + g beta(t))$。\
(b) 用 Milstein 方法从方程仿真轨迹，取 $x_0 = 1$、$c = 1\/10$、$g = 1\/10$，检验 $t = 1$ 时的直方图与从上述精确解抽样得到的直方图相同。])

#exer("8.2", [考虑 Beneš SDE
#eqn("8.134", $ dif x = tanh(x) dif t + dif beta, quad x(0) = 0, $)
其中 $beta(t)$ 是标准布朗运动。回忆其概率密度为 $p(x, t) = 1/sqrt(2 pi t) cosh(x) exp(-x^2\/(2t)) exp(-t\/8)$。用如下数值方法从该模型仿真：\
(a) 用前面给出的强 1.5 阶伊藤–泰勒级数方法仿真 1000 条轨迹，在 $t = 5$ 时把直方图与精确解比较。\
(b) 用前面给出的弱 2.0 阶伊藤–泰勒级数方法，分别使用 (i) 高斯增量与 (ii) 三点分布随机变量仿真 1000 条轨迹，在 $t = 5$ 时把直方图与精确分布比较。\
(c) 对不同方法在 $t in [0, 5]$ 的仿真轨迹能说些什么？])

#exer("8.3", [考虑如下扩展 Butcher 表的简单强 1.0 阶随机龙格–库塔方法（原书表 8.135）。\
(a) 写出与该表对应的迭代方程。\
(b) 考虑 Duffing van der Pol 振子模型（式 8.94），其中 $beta(t)$ 是一维布朗运动（$q = 0.52$），$alpha = 1$。用刚构造的方法从 $x_2 (0) = 0$、$x_1 (0) = 4, 3.9, dots.c, 2$ 画轨迹，时间跨度 $[0, 10]$，在 $(x_1, x_2)$ 平面画出结果。\
(c) 尝试不同步长 $Delta t = 2^k$（$k = 0, 2, 4, 6$），目视比较 (b) 实现的方法与欧拉–丸山格式产生的轨迹。])

#exer("8.4", [考虑如下二维 SDE：
#eqx[$mat(dif x_1; dif x_2) = mat(-3/2 x_1; -3/2 x_2) dif t + mat(1/10 x_1, 0; 0, 1/10 x_2) dif bold(beta),$]
其中 $bold(beta)(t) = (beta_1 (t), beta_2 (t))$，每个 $beta_i (t)$ 是标准布朗运动，初值 $bold(x)(0) = (1\/10, 1\/10)$。\
(a) 为该问题实现欧拉–丸山格式。\
(b) 为该问题实现如下弱 2.0 阶龙格–库塔方法（遵循算法 8.17，原书表略）。\
(c) 用欧拉–丸山与弱 2.0 阶龙格–库塔方法分别仿真 1000 条轨迹，步长 $Delta t = 2^k$（$k = 0, 1, dots.c, 6$）。把结果与期望值 $E[x_i (t)] = 1\/10 exp(-3\/2 t)$（$i = 1, 2$）比较，并画出绝对误差随步长的变化。])

#exer("8.5", [考虑如下描述环面上随机流的 SDE（$n = 2$，$s = 4$）：
#eqx[$dif bold(x) = bold(L)(bold(x)) dif bold(beta),$]
其中 $bold(beta)(t) = (beta_1 (t), dots.c, beta_4 (t))$，每个 $beta_i$ 是标准布朗运动。扩散矩阵 $bold(L)(bold(x))$ 的列取为（$alpha = 1$）：
#eqx[$bold(L)_1 (bold(x)) = mat(cos alpha; sin alpha) sin(x_1), quad bold(L)_2 (bold(x)) = mat(cos alpha; sin alpha) cos(x_1),$]
#eqx[$bold(L)_3 (bold(x)) = mat(-sin alpha; cos alpha) sin(x_2), quad bold(L)_4 (bold(x)) = mat(-sin alpha; cos alpha) cos(x_2).$]
(a) 考虑 $[0, 2 pi] times [0, 2 pi]$ 上均匀 $15 times 15$ 网格的初始点集 $bold(x)(0)$。对每条轨迹使用相同布朗运动实现（重置随机种子）的欧拉–丸山方法，步长 $Delta t = 24$。画出 $t = 0.5, 1.0, 2.0, 4.0$ 时的分布（考虑 $x_i$ 模 $2 pi$ 以停留在环面上）。\
(b) 实现算法 8.18 的弱 2.0 阶龙格–库塔格式并重复上述实验。])

#exer("8.6", [考虑双阱势模型
#eqx[$dif x = -lambda(x - x^3) dif t + 1/2 sqrt(1 + x^2) dif beta,$]
其中 $beta(t)$ 是标准布朗运动。仿真轨迹以刻画从 $x(0) = 1$ 出发在 $t = 10$ 的解：\
(a) 用欧拉–丸山格式；\
(b) 用算法 8.18 的弱 2.0 阶随机龙格–库塔格式；\
(c) 研究步长 $Delta t$ 的影响。])

#exer("8.7", [考虑适合 Verlet 积分格式的二阶 SDE 模型族，取 $f(x) = x - x^3$、$b(x) = x$、$gamma = 1$、$q = 1$。\
(a) 写出给定模型对应的伊藤 SDE。\
(b) 在区间 $[0, 10]$ 上用 (i) 蛙跳 Verlet 算法与 (ii) 欧拉–丸山方法仿真 10000 条轨迹，步长 $Delta t = 1\/10$，初值 $bold(x) = (.1, 0)$。比较结果。\
(c) 研究 $Delta t$ 增大时两种方法的行为。])

#exer("8.8", [考虑用精确算法从 Beneš SDE $dif x = tanh(x) dif t + dif beta$ 抽样。此时似然比会变成什么？实现所得算法并与精确密度比较。])
