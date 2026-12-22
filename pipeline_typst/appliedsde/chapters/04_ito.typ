#import "../template.typ": *
#chap("4", "伊藤微积分与随机微分方程")

伊藤微积分（或随机微积分，完整理论参见例如 Karatzas 和 Shreve，1991；Øksendal，2003）是随机过程的积分与微分理论。实际上，它更多是积分理论而非微分理论；随机过程的微分理论属于 Malliavin 微积分（Nualart，2006）的范畴，超出本书范围。本章首先说明如何把 SDE 表示为等价的积分方程，这会引出关于方程中布朗运动的随机积分的定义问题。然后说明为什么这种积分不能定义为黎曼积分、斯蒂尔杰斯积分甚至勒贝格积分，而必须研究一种全新的积分，即伊藤积分。给定该积分的定义后，便可推导随机微积分的计算规则。其基石是伊藤公式——随机过程的链式法则——几乎所有其他结果都可由它推出。借助该公式，我们可以严格推导上一章启发式得到的线性 SDE 解。我们还会讨论即使知道如何定义非线性 SDE，求解它们仍然困难，最后介绍其他随机微积分，其中最著名的是斯特拉托诺维奇随机微积分。

== 伊藤随机积分

如上一章所述，随机微分方程可以启发式地看作如下向量微分方程：
#eqn("4.1", $ (dif bold(x))/(dif t) = bold(f)(bold(x), t) + bold(L)(bold(x), t) bold(w)(t), $)
其中 $bold(w)(t)$ 是零均值白色高斯过程。虽然这多少没错，但并非全部真相。本节旨在阐明随机微分方程背后究竟发生了什么，以及应当如何处理它们。

前述方程的问题在于，它不能是传统意义上的微分方程，因为普通微分方程理论不允许 $bold(w)(t)$ 这样的不连续函数出现在微分方程中（回忆皮卡–林德勒夫定理的问题）。这个问题并非纯理论问题，因为解实际上取决于噪声数学定义中无穷小的差异，因此若不施加进一步限制，即使给定了白噪声 $bold(w)(t)$ 的一个实现，解也不是唯一的。

幸运的是，这个问题有解决办法，但为找到它，需要把问题归结为定义一种新型积分——伊藤积分，即关于随机过程的积分。为此，首先把微分方程从某个初始时刻 $t_0$ 到终止时刻 $t$ 形式积分：
#eqn("4.2", $ bold(x)(t) - bold(x)(t_0) = integral_(t_0)^t bold(f)(bold(x)(t), t) dif t + integral_(t_0)^t bold(L)(bold(x)(t), t) bold(w)(t) dif t. $)
右端第一个积分只是关于时间的普通积分，可定义为 $t |-> bold(f)(bold(x)(t), t)$ 的黎曼积分，或者在需要更多一般性时定义为关于勒贝格测度的勒贝格积分。

第二个积分才是问题所在。首先，由于白噪声过程无界且不连续，它不能定义为黎曼积分。回忆黎曼意义下的积分将定义为如下极限：
#eqn("4.3", $ integral_(t_0)^t bold(L)(bold(x)(t), t) bold(w)(t) dif t = lim_(n -> oo) sum_k bold(L)(bold(x)(t'_k), t'_k) bold(w)(t'_k) (t_(k+1) - t_k), $)
其中 $t_0 < t_1 < dots.c < t_n = t$ 且 $t'_k in [t_k, t_(k+1)]$。在黎曼积分的语境中，所谓达布上和与下和是通过选择 $t'_k$ 使被积函数 $bold(L)(bold(x)(t'_k), t'_k) bold(w)(t'_k)$ 分别取最大值和最小值来定义的。当上和与下和收敛到同一值时，黎曼积分有定义，该值即为积分值。对于白噪声，$bold(w)(t'_k)$ 无界，并且在任何有限区间内取任意小和任意大的值，因此黎曼积分不收敛。

我们也可以尝试把第二个积分定义为比黎曼积分更一般的斯蒂尔杰斯积分。为此需要把增量 $bold(w)(t) dif t$ 解释为另一个过程 $bold(beta)(t)$ 的增量，使积分变成
#eqn("4.4", $ integral_(t_0)^t bold(L)(bold(x)(t), t) bold(w)(t) dif t = integral_(t_0)^t bold(L)(bold(x)(t), t) dif bold(beta)(t). $)
事实证明，合适的对象正是上一章已经讨论过的布朗运动：

#defblock("定义 4.1", [（布朗运动）布朗运动 $bold(beta)(t) in RR^s$ 是一个连续随机过程，具有以下性质：
+ 任意增量 $bold(beta)_k = bold(beta)(t_(k+1)) - bold(beta)(t_k)$ 是零均值高斯随机变量，协方差为 $bold(Q) Delta t_k$，其中 $bold(Q)$ 是布朗运动的扩散矩阵，$Delta t_k = t_(k+1) - t_k$。
+ 当增量的时间区间不重叠时，增量相互独立。
+ 过程从原点开始：$bold(beta)(0) = bold(0)$。
])

当布朗运动是一维时，记作 $beta(t)$。标量情形下，相应的扩散矩阵常称为扩散常数或扩散系数，记作 $q$。图 4.1 给出了标量布朗运动实现的一个例子。

由上述定义可得布朗运动的另一些性质：
+ 布朗运动 $t |-> beta(t)$ 处处不可微。
+ 白噪声可视为布朗运动的形式（或弱）导数，$w(t) = dif beta(t) \/ dif t$。

遗憾的是，用布朗运动增量把式 (4.2) 中第二个积分定义为式 (4.4)，仍不能解决存在性问题。问题在于 $beta(t)$ 的导数处处不连续，过于不规则，使斯蒂尔杰斯积分的定义和无法收敛。勒贝格积分同样如此。回忆斯蒂尔杰斯积分与勒贝格积分本质上都定义为如下形式的极限：
#eqn("4.5", $ integral_(t_0)^t bold(L)(bold(x)(t), t) dif bold(beta) = lim_(n -> oo) sum_k bold(L)(bold(x)(t'_k), t'_k) [bold(beta)(t_(k+1)) - bold(beta)(t_k)], $)
其中 $t_0 < t_1 < dots.c < t_n$ 且 $t'_k in [t_k, t_(k+1)]$。这两种定义都要求极限与 $t'_k in [t_k, t_(k+1)]$ 在区间上的位置无关。然而，对于关于布朗运动的积分，情况并非如此。因此斯蒂尔杰斯积分与勒贝格积分的定义都不适用。

问题的解决办法是伊藤随机积分，它基于如下观察：若固定取 $t'_k = t_k$，极限就变得唯一。于是伊藤积分可以（在 $L^2$ 意义下）定义为极限
#eqn("4.6", $ integral_(t_0)^t bold(L)(bold(x)(t), t) dif bold(beta)(t) = lim_(n -> oo) sum_k bold(L)(bold(x)(t_k), t_k) [bold(beta)(t_(k+1)) - bold(beta)(t_k)], $)
其中 $t_0 < t_1 < dots.c < t_n = t$。这是对 SDE 所需的随机积分的一个合理定义。

现在可以把随机微分方程 (3.34) 定义为指代相应的（伊藤）积分方程
#eqn("4.7", $ bold(x)(t) - bold(x)(t_0) = integral_(t_0)^t bold(f)(bold(x)(t), t) dif t + integral_(t_0)^t bold(L)(bold(x)(t), t) dif bold(beta)(t), $)
它应对任意 $t_0$ 与 $t$ 成立。

现在可以退一步，从该随机积分方程回到微分方程。若把式 (4.7) 中的积分限取为 $t$ 与 $t + dif t$（其中 $dif t$ “很小”），可把方程写成微分形式
#eqn("4.8", $ dif bold(x) = bold(f)(bold(x), t) dif t + bold(L)(bold(x), t) dif bold(beta), $)
它应理解为积分方程的简写。上式是 SDE 文献中最常用的形式（例如 Øksendal，2003；Karatzas 和 Shreve，1991）。现在形式上除以 $dif t$ 可得微分方程
#eqn("4.9", $ (dif bold(x))/(dif t) = bold(f)(bold(x), t) + bold(L)(bold(x), t) (dif bold(beta))/(dif t), $)
这也说明这里白噪声同样可以解释为布朗运动的形式导数。然而，由于伊藤微分具有非经典变换性质，在这种形式操作时必须非常小心。

现在也看清了为什么不能考虑更一般的微分方程
#eqn("4.10", $ (dif bold(x)(t))/(dif t) = bold(f)(bold(x)(t), bold(w)(t), t), $)
其中白噪声 $bold(w)(t)$ 通过非线性变换进入系统。无法把这个方程改写为关于布朗运动的随机积分，因此无法定义其数学意义。更一般地说，白噪声不应被看作自在的实体，它只作为布朗运动的形式导数而存在。因此，只有白噪声的线性函数才有意义，非线性函数则没有。

== 伊藤公式

考虑随机积分
#eqn("4.11", $ integral_0^t beta(t) dif beta(t), $)
其中 $beta(t)$ 是标准布朗运动，即扩散常数 $q = 1$ 的标量布朗运动。按普通微积分，我们会期望该积分的值为 $beta^2 (t)\/2$，但这是错误的。若选取划分 $0 = t_0 < t_1 < dots.c < t_n = t$，可如下重排各项：
#eqn("4.12", $ integral_0^t beta(t) dif beta(t) &= lim_(n -> oo) sum_k beta(t_k)[beta(t_(k+1)) - beta(t_k)] \
&= lim_(n -> oo) sum_k [1/2 (beta(t_(k+1)) - beta(t_k))^2 + 1/2 (beta^2 (t_(k+1)) - beta^2 (t_k))] \
&= 1/2 t + 1/2 beta^2 (t), $)
其中使用了第一项极限 $lim_(n -> oo) sum_k (beta(t_(k+1)) - beta(t_k))^2 = t$。类似地，$beta^2 (t)\/2$ 的伊藤微分是
#eqn("4.13", $ dif (1/2 beta^2 (t)) = beta(t) dif beta(t) + 1/2 dif t, $)
而不是我们可能期望的 $beta(t) dif beta(t)$。这是固定选择 $t'_k = t_k$ 的结果，也是其缺点。

计算伊藤微分进而伊藤积分的一般规则可概括为如下伊藤公式，它对应普通微积分中的链式法则。

#defblock("定理 4.2", [（伊藤公式）假设 $bold(x)(t)$ 是伊藤过程，考虑该过程的任意（标量）函数 $phi(bold(x)(t), t)$。则 $phi$ 的伊藤微分，即 $phi$ 的伊藤 SDE，为
#eqx[$dif phi = (partial phi)/(partial t) dif t + sum_i (partial phi)/(partial x_i) dif x_i + 1/2 sum_(i,j) (partial^2 phi)/(partial x_i partial x_j) dif x_i dif x_j$]
#eqx[$= (partial phi)/(partial t) dif t + (nabla phi)^T dif bold(x) + 1/2 tr{nabla^2 phi dif bold(x) dif bold(x)^T},$]
只要所需的偏导数存在，其中混合微分按以下规则组合：
#eqx[$dif beta dif t = 0, quad dif t dif beta = 0, quad dif beta dif beta^T = bold(Q) dif t.$]
])

*证明*　参见例如 Øksendal（2003）或 Karatzas 和 Shreve（1991）。

虽然上述伊藤公式只对标量函数 $phi$ 定义，但它对向量值函数的每个分量分别成立，因此也包含向量情形。还要注意，每个伊藤过程都有表示为如下形式 SDE 的解：
#eqn("4.16", $ dif bold(x) = bold(f)(bold(x), t) dif t + bold(L)(bold(x), t) dif bold(beta), $)
把前式代入伊藤公式中的 $dif bold(x)$，即可导出用函数 $bold(f)(bold(x), t)$ 与 $bold(L)(bold(x), t)$ 表示的微分显式。

伊藤公式可以从概念上通过泰勒级数展开导出：
#eqn("4.17", $ phi(bold(x) + dif bold(x), t + dif t) = phi(bold(x), t) + (partial phi(bold(x), t))/(partial t) dif t + sum_i (partial phi(bold(x), t))/(partial x_i) dif x_i + 1/2 sum_(i,j) (partial^2 phi)/(partial x_i partial x_j) dif x_i dif x_j + dots.c $)
保留到 $dif t$ 的一阶与 $dif bold(x)$ 的二阶，有
#eqn("4.18", $ dif phi = phi(bold(x) + dif bold(x), t + dif t) - phi(bold(x), t) approx (partial phi(bold(x), t))/(partial t) dif t + sum_i (partial phi(bold(x), t))/(partial x_i) dif x_i + 1/2 sum_(i,j) (partial^2 phi)/(partial x_i partial x_j) dif x_i dif x_j. $)
在确定性情形下，可以忽略二阶及更高阶项，因为 $dif bold(x) dif bold(x)^T$ 已经是 $dif t^2$ 阶。因此确定性的对应式为
#eqn("4.19", $ dif phi = (partial phi)/(partial t) dif t + (partial phi)/(partial bold(x)) dif bold(x). $)
在随机情形下，$dif bold(x) dif bold(x)^T$ 可能是 $dif t$ 阶，因为 $dif bold(beta) dif bold(beta)^T$ 同阶。这意味着二阶项也必须保留。

#example("4.3", [伊藤微分 $beta^2 (t)\/2$], [
把伊藤公式用于 $phi(x) = 1\/2 x^2$，取 $x(t) = beta(t)$，其中 $beta(t)$ 是标准布朗运动，得
#eqn("4.20", $ dif phi = beta dif beta + 1/2 dif beta^2 = beta dif beta + 1/2 dif t, $)
与预期一致。
])

#example("4.4", [伊藤微分 $sin(omega x)$], [
假设 $x(t)$ 是标量 SDE
#eqn("4.21", $ dif x = f(x) dif t + dif beta $)
的解，其中 $beta(t)$ 是扩散常数为 $q$ 的布朗运动。则 $sin(omega x(t))$（$omega > 0$ 为常数）的伊藤微分为
#eqn("4.22", $ dif [sin(omega x)] &= omega cos(omega x) dif x - 1/2 omega^2 sin(omega x) dif x^2 \
&= omega cos(omega x)[f(x) dif t + dif beta] - 1/2 omega^2 sin(omega x)[f(x) dif t + dif beta]^2 \
&= omega cos(omega x)[f(x) dif t + dif beta] - 1/2 omega^2 sin(omega x) q dif t. $)
])

== 线性 SDE 的显式解

本节推导一般时变线性 SDE 的完整解。设 SDE 具有形式
#eqn("4.23", $ dif bold(x) = bold(F)(t) bold(x) dif t + bold(u)(t) dif t + bold(L)(t) dif bold(beta), $)
其中 $bold(x)(t) in RR^n$ 是状态，$bold(u)(t) in RR^n$ 是输入，$bold(beta)(t) in RR^s$ 是扩散矩阵为 $bold(Q)$ 的布朗运动。初始条件假设为 $bold(x)(t_0)$ 的给定分布或固定值，并假设与 $bold(beta)$ 独立。

现在按与式 (2.34) 相同的方式定义转移矩阵 $bold(Psi)(⋅, t)$。用积分因子 $bold(Psi)(t_0, t)$ 乘前式 SDE 并整理，得
#eqn("4.24", $ bold(Psi)(t_0, t) dif bold(x) - bold(Psi)(t_0, t) bold(F)(t) bold(x) dif t = bold(Psi)(t_0, t) bold(u)(t) dif t + bold(Psi)(t_0, t) bold(L)(t) dif bold(beta). $)
应用伊藤公式和积分因子的性质，得
#eqn("4.25", $ dif [bold(Psi)(t_0, t) bold(x)] = bold(Psi)(t_0, t) bold(F)(t) bold(x) dif t + bold(Psi)(t_0, t) dif bold(x). $)
因此式 (4.24) 中的 SDE 可改写为
#eqn("4.26", $ dif [bold(Psi)(t_0, t) bold(x)] = bold(Psi)(t_0, t) bold(u)(t) dif t + bold(Psi)(t_0, t) bold(L)(t) dif bold(beta), $)
其中微分是伊藤微分。从 $t_0$ 到 $t$ 积分（伊藤意义下）得
#eqn("4.27", $ bold(Psi)(t_0, t) bold(x)(t) - bold(Psi)(t_0, t_0) bold(x)(t_0) = integral_(t_0)^t bold(Psi)(t_0, tau) bold(u)(tau) dif tau + integral_(t_0)^t bold(Psi)(t_0, tau) bold(L)(tau) dif bold(beta)(tau), $)
可进一步写成
#eqn("4.28", $ bold(x)(t) = bold(Psi)(t, t_0) bold(x)(t_0) + integral_(t_0)^t bold(Psi)(t, tau) bold(u)(tau) dif tau + integral_(t_0)^t bold(Psi)(t, tau) bold(L)(tau) dif bold(beta)(tau). $)
这就是线性 SDE 所要求的完整解。

对于线性时不变 SDE
#eqn("4.29", $ dif bold(x) = bold(F) bold(x) dif t + bold(L) dif bold(beta), $)
其中 $bold(F)$ 和 $bold(L)$ 为常数，$bold(beta)$ 的扩散矩阵 $bold(Q)$ 为常数，解简化为
#eqn("4.30", $ bold(x)(t) = exp(bold(F)(t - t_0)) bold(x)(t_0) + integral_(t_0)^t exp(bold(F)(t - tau)) bold(L) dif bold(beta)(tau). $)
与第 3.3 节式 (3.37) 比较可知，这个解正是我们所期望的——它就是在确定性解中形式地把 $bold(w)(tau) dif tau$ 替换为 $dif bold(beta)(tau)$ 所得到的结果。不过，这只是因为在式 (4.25) 中使用伊藤公式恰好得到了与确定性求导相同的结果。在非线性情形下，不能期望这种形式替换能给出正确结果。

#example("4.5", "Ornstein–Uhlenbeck 过程的解", [
标量 SDE
#eqn("4.31", $ dif x = -lambda x dif t + dif beta, quad x(0) = x_0, $)
其中 $lambda > 0$ 为给定常数，$beta(t)$ 为布朗运动，其完整解为
#eqn("4.32", $ x(t) = exp(-lambda t) x_0 + integral_0^t exp(-lambda(t - tau)) dif beta(tau). $)
取参数值 $lambda = 1\/2$、$x_0 = 4$，其解（称为 Ornstein–Uhlenbeck 过程）如图 4.2 所示。
])

前面结果也可推广到带乘性噪声的线性 SDE，一般可写成
#eqn("4.33", $ dif bold(x) = bold(F)(t) bold(x) dif t + bold(u)(t) dif t + bold(L)(t) dif bold(beta) + sum_i bold(B)_i (t) x_i dif bold(beta). $)
然而这些方程的解不再是高斯过程，构造解也不像加性噪声那样简单。因此本书只简要讨论乘性噪声情形，更多信息请读者参阅 Karatzas 和 Shreve（1991）、Kloeden 和 Platen（1999）以及 Gardiner（2004）的著作。

在线性时不变标量情形下，乘性噪声 SDE 的解相当简单，如下例所示。

#example("4.6", "带乘性噪声的线性时不变模型", [
SDE
#eqn("4.34", $ dif x = (a x + c) dif t + (b x + d) dif beta, quad x(0) = x_0, $)
其中 $a, b, c, d$ 为常数，$beta$ 为标准布朗运动，其解为（参见 Kloeden 和 Platen，1999）
#eqn("4.35", $ x(t) = Phi(t)(x_0 + (c - b d) integral_0^t 1/(Phi(s)) dif s + d integral_0^t 1/(Phi(s)) dif beta(s)), $)
其中
#eqn("4.36", $ Phi(t) = exp((a - 1/2 b^2) t + b beta(t)). $)
在金融应用中，带乘性噪声的标量线性 SDE 相当典型，因为它们可用于建模严格为正的过程。布莱克–舒尔斯模型就是这样一个例子。
])

#example("4.7", "布莱克–舒尔斯解", [
依据上例（例 4.6）的结果，例 3.8 中考虑的布莱克–舒尔斯模型的解为
#eqn("4.37", $ x(t) = exp((mu - 1/2 sigma^2) t + sigma beta(t)) x_0. $)
])

== 求解非线性 SDE

现在把注意力转向如下形式的非线性 SDE：
#eqn("4.38", $ dif bold(x) = bold(f)(bold(x), t) dif t + bold(L)(bold(x), t) dif bold(beta), $)
其中 $bold(x)(t) in RR^n$ 是状态，$bold(f)(bold(x), t)$ 是给定的向量值非线性函数，$bold(L)(bold(x), t)$ 是给定的矩阵值函数，$bold(beta)(t) in RR^s$ 是扩散矩阵为 $bold(Q)$ 的布朗运动。初始条件假设为 $bold(x)(t_0)$ 的给定分布或固定值，并假设与布朗运动 $bold(beta)$ 独立。

对于这类非线性 SDE，没有求精确解的通用方法。一种做法是先尝试求出对应确定性 ODE 的解，然后对确定性解应用伊藤公式，检验它是否也适用于随机情形。这种方法对线性 SDE 确实有效，这也是为什么我们在第 3 章尚无恰当 SDE 理论时就能正确确定线性 SDE 的解。然而，更一般地，非线性情形下连非齐次确定性 ODE 都很难求解，因此这种方法在实践中难以应用。

上述方法也是基于试探解（有根据的猜测）的方法的特例：求解非线性 SDE 的一种方式是猜测解，然后用伊藤公式检验。容易看出这种方法相当有限。不过，它可以通过对布朗运动的任意函数应用伊藤公式来确定可解的一类 SDE，但用这种方法求解给定 SDE 很困难。解与 SDE 的配对列表可参见例如 Kloeden 和 Platen（1999）。

#example("4.8", "把非线性 SDE 与解匹配", [
设我们的 SDE 的解为
#eqn("4.39", $ x(t) = sin(omega beta(t)), $)
其中 $omega > 0$ 为常数，$beta(t)$ 的扩散常数为 $q$。由伊藤公式得
#eqn("4.40", $ dif x = omega cos(omega beta) dif beta - 1/2 q omega^2 sin(omega beta) dif t = omega sqrt(1 - x^2 (t)) dif beta - 1/2 q omega^2 x(t) dif t. $)
也就是说，如果给定如下形式的 SDE：
#eqn("4.41", $ dif x = -1/2 q omega^2 x(t) dif t + omega sqrt(1 - x^2 (t)) dif beta, quad x(0) = 0, $)
就可以用试探解 $x(t) = sin(omega beta(t))$ 开始求解。用这种方式构造的更多可解 SDE 例子可参见 Kloeden 和 Platen（1999）的书。
])

求解非线性 SDE 的一种相当通用的方法是变量替换：令 $y = h(x)$（$h$ 为某个非线性函数），目标是使关于 $y$ 的 SDE 比关于 $x$ 的 SDE 更易求解。实践中这通常意味着把 SDE 化为可求解的线性 SDE。此外，这种方法主要适用于标量 SDE。

作为可应用上述方法的一类一般标量 SDE，Kloeden 和 Platen（1999）给出
#eqn("4.42", $ dif x = (alpha b(x) h(x) + 1/2 q b(x) (dif b)/(dif x)) dif t + b(x) dif beta, quad x(0) = x_0, $)
其中 $alpha$ 为常数，$b(x)$ 为给定函数，$beta(t)$ 是扩散系数为 $q$ 的布朗运动，并且
#eqn("4.43", $ h(x) = integral_xi^x 1/(b(u)) dif u, $)
其中 $xi$ 是任意点。现在可通过变量替换 $y = h(x)$ 求解该方程。利用伊藤公式可得 $y$ 应满足
#eqn("4.44", $ dif y = alpha y dif t + dif beta, $)
因此最终解为
#eqn("4.45", $ x(t) = h^(-1)(exp(alpha t) h(x_0) + integral_0^t exp(alpha(t - s)) dif beta(s)). $)

#example("4.9", "非线性标量 SDE", [
SDE
#eqn("4.46", $ dif x = (alpha x log x + 1/2 x) dif t + x dif beta, quad x(0) = x_0, $)
其中 $beta(t)$ 是标准布朗运动，是前一个方程在 $b(x) = x$ 时的特例，因此 $h(x) = log x$，从而
#eqn("4.47", $ x(t) = exp(exp(alpha t) log x_0 + integral_0^t exp(alpha(t - s)) dif beta(s)). $)
])

也可以使用积分因子法求解某些具有乘性线性漂移的非线性方程，详见 Henderson 和 Plaschko（2006）。此外，在 Kloeden 和 Platen（1999）以及 Iacus（2008）等书中还能找到一些其他可解 SDE 的特例。

== 解的存在性与唯一性

若给定布朗运动 $beta(t)$，能够构造由该布朗运动驱动的解 $x(t)$，则随机微分方程的解称为\_强解\_。若能够构造某个布朗运动 $tilde(beta)(t)$ 和随机过程 $tilde(x)(t)$，使二者构成该随机微分方程的解，则解称为\_弱解\_。强解存在总意味着弱解存在（每个强解也是弱解），但反过来不成立。

若对给定布朗运动，整个过程路径唯一，则解是\_强唯一\_的，因此强唯一性也称为\_逐路径唯一性\_。弱唯一性是指解的概率分布唯一，即不可能存在具有不同有限维分布的两种解。当方程没有强唯一解时，判定它是否有唯一弱解要比强解判据困难得多（参见例如 Ikeda 和 Watanabe，1981）。

一般形式 SDE
#eqn("4.48", $ dif bold(x) = bold(f)(bold(x), t) dif t + bold(L)(bold(x), t) dif bold(beta), quad bold(x)(t_0) = bold(x)_0, $)
的强唯一性可用随机皮卡迭代确定，它是确定性皮卡迭代的直接推广。首先把方程改写为积分形式
#eqn("4.49", $ bold(x)(t) = bold(x)_0 + integral_(t_0)^t bold(f)(bold(x)(tau), tau) dif tau + integral_(t_0)^t bold(L)(bold(x)(tau), tau) dif bold(beta)(tau). $)
然后用如下迭代近似解。

#algo("4.10", "随机皮卡迭代", [
从初始猜测 $phi_0 (t) = bold(x)_0$ 出发。给定 $bold(beta)$，通过如下递推计算近似 $phi_1 (t), phi_2 (t), dots.c$：
#eqx[$phi_(n+1) (t) = bold(x)_0 + integral_(t_0)^t bold(f)(phi_n (tau), tau) dif tau + integral_(t_0)^t bold(L)(phi_n (tau), tau) dif bold(beta)(tau).$]
])

可以证明，若函数 $bold(f)$ 与 $bold(L)$ 对 $bold(x)$ 至多线性增长且对同一变量利普希茨连续，则该迭代在均方意义下收敛到精确解（参见例如 Øksendal，2003）。若满足这些条件，则 SDE 存在唯一强解。

== 斯特拉托诺维奇微积分

也可以定义一种随机积分，使普通微积分的链式法则成立。对称化随机积分即斯特拉托诺维奇积分（Stratonovich，1968）可如下定义（Protter，2013）：
#eqn("4.51", $ integral_(t_0)^t bold(L)(bold(x)(t), t) dif_tilde(bold(beta))(t) = lim_(n -> oo) sum_k bold(L)(bold(x)(t'_k), t'_k) [bold(beta)(t_(k+1)) - bold(beta)(t_k)], $)
其中 $t_0 < t_1 < dots.c < t_n = t$，$t'_k = (t_k + t_(k+1))\/2$。与伊藤积分的区别在于：评估点不是区间的起点，而是中点。这保证了普通微积分的计算规则适用。斯特拉托诺维奇积分相对于伊藤积分的缺点是它不再是鞅（后面会简要讨论），这使理论分析更困难。

斯特拉托诺维奇随机微分方程（Stratonovich，1968；Øksendal，2003；Protter，2013）与伊藤微分方程类似，但涉及的是斯特拉托诺维奇意义下的随机积分。为区分伊藤与斯特拉托诺维奇随机微分方程，斯特拉托诺维奇积分在布朗微分前用一个小圆圈表示：
#eqn("4.52", $ dif bold(x) = bold(f)(bold(x), t) dif t + bold(L)(bold(x), t) dif_tilde(bold(beta)). $)
SDE 的白噪声解释自然地导出斯特拉托诺维奇意义下的随机微分方程。粗略地说，这是因为白噪声驱动微分方程的离散时间与光滑近似收敛到斯特拉托诺维奇意义下的随机微分方程，而非伊藤意义下的。不过，Wong 和 Zakai（1965）的这一结果严格来说只对标量 SDE 成立，因此不应把这一结论外推太远。

斯特拉托诺维奇 SDE 可以通过简单的变换公式转化为等价的伊藤方程（Stratonovich，1968；Øksendal，2003）。若扩散项与状态无关，即 $bold(L)(bold(x), t) = bold(L)(t)$，则该 SDE 的伊藤解释与斯特拉托诺维奇解释相同。

#algo("4.11", "把斯特拉托诺维奇 SDE 转化为伊藤 SDE", [
如下斯特拉托诺维奇意义下的 SDE
#eqx[$dif bold(x) = bold(f)(bold(x), t) dif t + bold(L)(bold(x), t) dif_tilde(bold(beta))$]
等价于如下伊藤意义下的 SDE：
#eqx[$dif bold(x) = tilde(bold(f))(bold(x), t) dif t + bold(L)(bold(x), t) dif bold(beta),$]
其中
#eqx[$tilde(f)_i (bold(x), t) = f_i (bold(x), t) + 1/2 sum_(j,l) (partial L_(i j)(bold(x), t))/(partial x_l) L_(l j)(bold(x), t).$]
])

也可以通过把被积函数评估在点 $t'_k = (1 - alpha) t_k + alpha t_(k+1)$（$alpha in [0, 1]$）来定义其他形式的随机积分与微积分。取 $alpha = 0$ 得到伊藤微积分，取 $alpha = 1\/2$ 得到斯特拉托诺维奇微积分作为特例。更多细节可参见例如 Protter（2013）。

== 习题

#exer("4.1", [伊藤公式：\
(a) 计算 $phi(beta, t) = t + exp(beta)$ 的伊藤微分，其中 $beta(t)$ 是扩散常数为 $q$ 的布朗运动。\
(b) 计算 $phi(x) = x^2$ 的伊藤微分，其中 $x$ 解标量 SDE
#eqx[$dif x = f(x) dif t + L dif beta,$]
参数 $L$ 为常数，$beta(t)$ 为标准布朗运动（$q = 1$）。\
(c) 计算 $phi(bold(x)) = bold(x)^T bold(x)$ 的伊藤微分，其中
#eqx[$dif bold(x) = bold(F) bold(x) dif t + dif bold(beta),$]
$bold(F)$ 为常数矩阵，$bold(beta)$ 的扩散矩阵为 $bold(Q)$。])

#exer("4.2", [验证
#eqx[$x(t) = exp(beta(t) - 1/2 t)$]
是 SDE
#eqx[$dif x = 1/2 x dif t + x dif beta$]
的解，其中 $beta(t)$ 是标准布朗运动（$q = 1$）。])

#exer("4.3", [考虑布莱克–舒尔斯模型
#eqx[$dif x = mu x dif t + sigma x dif beta,$]
其中 $mu$ 和 $sigma >= 0$ 为常数，$beta(t)$ 为标准布朗运动。\
(a) 通过变量替换 $y = log x$ 再变回，求解 $x(t)$。\
(b) 注意解是对数正态的，计算其均值 $m(t)$ 和方差 $P(t)$。\
(c) 把均值与方差的表达式同欧拉–丸山方法得到的数值结果比较（并验证）（参见习题 3.4）。])

#exer("4.4", [求均值回复 Ornstein–Uhlenbeck 过程的解，采用金融应用中常用的参数化（金融中该模型称为 Vasicek 模型）：
#eqn("4.56", $ dif x = kappa(theta - x) dif t + sigma dif beta(t), quad x(0) = x_0, $)
其中 $kappa$ 给出回复速度，$theta$ 是长期均衡，$sigma$ 代表波动率，$beta(t)$ 是扩散系数 $q = 1$ 的标准布朗运动。])

#exer("4.5", [由例 4.6 中线性时不变乘性噪声模型的解，推导例 4.7 给出的布莱克–舒尔斯解。])

#exer("4.6", [考虑非线性 SDE：
#eqx[$dif x = (lambda tanh(x)(a + 1/2 b^2 sech^2 (x))) dif t + b sech(x) dif beta,$]
其中 $beta(t)$ 是标准布朗运动。用第 4.4 节中一维非线性 SDE 的方法求解。提示：尝试 $h(x) = sinh(x)$。])

#exer("4.7", [也可以为伊藤过程推导分部积分公式。设 $beta(t)$ 是标准布朗运动。\
(a) 通过计算 $Phi(beta) Psi(beta)$ 的伊藤微分并对结果积分，证明
#eqx[$integral_0^t (partial Phi(x))/(partial x) Psi(x)|_(x = beta(tau)) dif beta(tau) &= Phi(beta(t)) Psi(beta(t)) - Phi(0) Psi(0) - integral_0^t Psi(x) (partial Phi(x))/(partial x)|_(x = beta(tau)) dif beta(tau) \
&quad - 1/2 integral_0^t ((partial^2 Phi(x))/(partial x^2) Psi(x) + 2 (partial Phi)/(partial x) (partial Psi)/(partial x) + Phi(x) (partial^2 Psi)/(partial x^2))|_(x = beta(tau)) dif t.$]
(b) 用此结果把如下积分表示为普通积分（提示：令 $Phi(x) = 1$）：
#eqx[$integral_0^t tanh(beta) dif beta.$]])

#exer("4.8", [把如下斯特拉托诺维奇 SDE 转化为等价的伊藤 SDE：
#eqx[$dif x = -tanh(x) dif t + x dif_tilde(beta),$]
其中 $beta(t)$ 是标量布朗运动。])

#exer("4.9", [把如下斯特拉托诺维奇 SDE 转化为等价的伊藤 SDE：
#eqx[$dif x_1 = -x_2 dif_tilde(beta), quad dif x_2 = x_1 dif_tilde(beta),$]
其中 $beta(t)$ 是标量布朗运动。])
