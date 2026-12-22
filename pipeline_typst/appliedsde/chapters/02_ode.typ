#import "../template.typ": *
#chap("2", "常微分方程的一些背景")

本章从特别适合随机微分方程（SDE）语境的角度，介绍确定性（非随机）常微分方程（ODE）的背景知识。由于 SDE 本质上是非齐次微分方程（即带有输入），我们重点讨论适用于这类方程的求解方法。此外，线性、特别是线性时不变（LTI）ODE 系统在应用中十分重要，因此我们回顾基于矩阵指数和转移矩阵的求解方法，并讨论基于傅里叶变换与拉普拉斯变换的 LTI ODE 求解方法以及矩阵指数的计算方法。关于 ODE 方法与理论的更多细节，读者可参阅 Kreyszig（1993）、Tenenbaum 和 Pollard（1985）以及 Hairer 等（2008）的著作，当然在许多其他书中也能找到同样的内容。

== 什么是常微分方程？

ODE 是指未知量为一个函数、且方程中包含该未知函数导数的方程。例如，受迫弹簧–质量系统（或电信中的谐振电路等）的二阶微分方程一般可写为
#eqn("2.1", $ (dif^2 x(t))/(dif t^2) + gamma (dif x(t))/(dif t) + nu^2 x(t) = w(t), $)
其中 $nu$ 和 $gamma$ 是决定弹簧谐振角频率与阻尼的常数。力 $w(t)$ 是某个给定函数，它可能依赖于时间，也可能不依赖。在这个方程中，位置变量 $x$ 称为\_因变量\_，时间 $t$ 称为\_自变量\_。方程是\_二阶\_的，因为它包含二阶导数而没有更高阶项；它是\_线性\_的，因为 $x(t)$ 在方程中线性出现；它还是\_非齐次\_的，因为含有强迫项 $w(t)$。这个非齐次项在后续章节中将变得至关重要，因为把它替换为随机过程就会得到随机微分方程。

这里，微分方程的一个解被定义为\_特解\_，即满足方程且不含任意常数的函数；而\_通解\_则包含由若干自由常数参数化的所有特解。要真正解出微分方程，需要用某些初始条件把通解确定下来。在上述情形中，这意味着我们需要知道在某个固定的初始时刻 $t = t_0$ 时弹簧–质量系统的位置 $x(t)$ 和速度 $dif x(t) \/ dif t$。给定这些初始值后，方程有唯一解（假设 $w(t)$ 连续）。除了初始条件外，我们也可以固定其他（边界）条件来获得唯一解，但这里只考虑给定初始条件的微分方程。

注意，人们通常不显式写出 $x$ 和 $w$ 对 $t$ 的依赖，而把方程写成
#eqn("2.2", $ (dif^2 x)/(dif t^2) + gamma (dif x)/(dif t) + nu^2 x = w. $)
虽然这种“省墨水”的记号有时会引起误解，但它非常常用；只要没有混淆的风险，本书也会采用。此外，由于本节乃至全书主要讨论常微分方程，我们经常省略“常”字，直接称之为微分方程。

时间导数有时也用变量上方的点表示，例如 $dot(x) = dif x \/ dif t$、$dot(dot(x)) = dif^2 x \/ dif t^2$ 等等。在这种牛顿记号下，前一个微分方程可写为
#eqn("2.3", $ dot(dot(x)) + gamma dot(x) + nu^2 x = w. $)

任意 $n$ 阶微分方程（几乎）总能转化为一阶向量微分方程。例如，在前面的弹簧模型中，若定义状态变量 $bold(x)(t) = (x_1 (t), x_2 (t)) = (x(t), dif x(t) \/ dif t)$，则可将前一个微分方程改写为一阶向量微分方程：
#eqn("2.4", $ underbrace(mat(dif x_1 (t)\/dif t; dif x_2 (t)\/dif t), dif bold(x)(t)\/dif t) = underbrace(mat(0, 1; -nu^2, -gamma) mat(x_1 (t); x_2 (t)), bold(f)(bold(x)(t))) + underbrace(mat(0; 1), bold(L)) w(t). $)

前一方程可视为如下形式模型的特例：
#eqn("2.5", $ (dif bold(x)(t))/(dif t) = bold(f)(bold(x)(t), t) + bold(L)(bold(x)(t), t) w(t), $)
其中向量值函数 $bold(x)(t) in RR^n$ 通常称为系统的\_状态\_，$bold(f)(⋅, ⋅)$ 与 $bold(L)(⋅, ⋅)$ 是任意函数，$w(t) in RR^s$ 是某种（向量值）强迫函数、驱动函数或系统输入。注意，我们可以把右边的第二项吸收到第一项中，得到
#eqn("2.6", $ (dif bold(x)(t))/(dif t) = bold(f)(bold(x)(t), t), $)
从这个意义上说，式 (2.5) 略有冗余。然而，形式 (2.5) 在随机微分方程的语境中非常有用，因此显式地考虑它是有益的。

$n$ 阶微分方程的一阶向量微分方程表示通常称为微分方程的\_状态空间形式\_。由于 $n$ 阶微分方程（几乎）总能转化为等价的 $n$ 维向量值一阶微分方程，因此方便的做法是直接考虑这类一阶方程，而不显式处理 $n$ 阶方程。于是本书主要针对一阶向量微分方程展开理论与求解方法，并假定 $n$ 阶方程总是先转化为这一类方程。

式 (2.4) 中的弹簧–质量模型也是如下线性微分方程的特例：
#eqn("2.7", $ (dif bold(x)(t))/(dif t) = bold(F)(t) bold(x)(t) + bold(L)(t) w(t), $)
这是一类在应用中经常出现且非常有用的微分方程。线性方程的好处在于我们实际上可以求出其解，而一般非线性微分方程则不然。这类方程将在接下来的几节中分析。

== 线性时不变微分方程的解

考虑如下标量线性齐次微分方程，其在 $t = 0$ 处给定固定的初始条件：
#eqn("2.8", $ (dif x)/(dif t) = F x, quad x(0) = "给定". $)
其中 $F$ 是常数。例如可用分离变量法求解：形式上乘以 $dif t$ 并除以 $x$，得到
#eqn("2.9", $ (dif x)/x = F dif t. $)
若将左边从 $x(0)$ 积分到 $x(t)$，右边从 $0$ 积分到 $t$，得到
#eqn("2.10", $ log x(t) - log x(0) = F t, $)
解出 $x(t)$ 即得最终解
#eqn("2.11", $ x(t) = exp(F t) x(0). $)

得到同一解的另一种方法是对原微分方程两边从 $0$ 到 $t$ 积分。由于 $integral_0^t (dif x \/ dif t) dif t = x(t) - x(0)$，可将解 $x(t)$ 表示为
#eqn("2.12", $ x(t) = x(0) + integral_0^t F x(tau) dif tau. $)
现在把方程右端代入积分中的 $x(tau)$，得到
#eqn("2.13", $ x(t) &= x(0) + integral_0^t F (x(0) + integral_0^(tau) F x(tau') dif tau') dif tau \
&= x(0) + F x(0) integral_0^t dif tau + integral_0^t integral_0^(tau) F^2 x(tau') dif tau' dif tau \
&= x(0) + F x(0) t + integral_0^t integral_0^(tau) F^2 x(tau') dif tau' dif tau. $)
对最后一个积分中的 $x(tau')$ 做同样的代换，进一步得到
#eqn("2.14", $ x(t) &= x(0) + F x(0) t + integral_0^t integral_0^(tau) F^2 [x(0) + integral_0^(tau') F x(tau'') dif tau''] dif tau' dif tau \
&= x(0) + F x(0) t + F^2 x(0) integral_0^t integral_0^(tau) dif tau' dif tau + integral_0^t integral_0^(tau) integral_0^(tau') F^3 x(tau'') dif tau'' dif tau' dif tau \
&= x(0) + F x(0) t + F^2 x(0) t^2/2 + integral_0^t integral_0^(tau) integral_0^(tau') F^3 x(tau'') dif tau'' dif tau' dif tau. $)
容易看出，重复此过程会得到如下形式的解：
#eqn("2.15", $ x(t) &= x(0) + F x(0) t + F^2 x(0) t^2/2 + F^3 x(0) t^3/6 + dots.c \
&= (1 + F t + F^2 t^2/(2!) + F^3 t^3/(3!) + dots.c) x(0). $)
括号中的级数可以认出是 $exp(F t)$ 的泰勒级数。因此，只要该级数确实收敛（它确实收敛），我们就再次得到解
#eqn("2.16", $ x(t) = exp(F t) x(0). $)

齐次线性微分方程 (2.8) 的多维推广为
#eqn("2.17", $ (dif bold(x))/(dif t) = bold(F) bold(x), quad bold(x)(0) = "给定", $)
其中 $bold(F)$ 是常数（即与时间无关的）矩阵。对于这个多维方程，不能使用分离变量法，因为它只适用于标量方程。不过，基于级数的方法仍然有效，并给出如下形式的解：
#eqn("2.18", $ bold(x)(t) = (bold(I) + bold(F) t + (bold(F)^2 t^2)/(2!) + (bold(F)^3 t^3)/(3!) + dots.c) bold(x)(0). $)
括号中的级数可以看作指数函数的矩阵推广。这个级数正是指数矩阵的定义：
#eqn("2.19", $ exp(bold(F) t) = bold(I) + bold(F) t + (bold(F)^2 t^2)/(2!) + (bold(F)^3 t^3)/(3!) + dots.c $)
因此方程 (2.17) 的解可以写为
#eqn("2.20", $ bold(x)(t) = exp(bold(F) t) bold(x)(0). $)
注意，矩阵指数不能通过计算矩阵 $bold(F) t$ 各个元素的标量指数来得到，它是一个完全不同的函数。有时为了与逐元素计算区分，矩阵指数写作 $"expm"(bold(F) t)$，但这里我们沿用通常的约定，直接写作 $exp(bold(F) t)$。大多数商业和开源数学软件（如 MATLAB® 与 Python）都内置了矩阵指数函数。除了这种数值解法外，指数也可以通过解析方式计算，例如直接使用泰勒级数展开、利用拉普拉斯变换或傅里叶变换，或借助凯莱–哈密顿定理（Åström 和 Wittenmark，1997）。

#example("2.1", "矩阵指数", [
为说明矩阵指数与逐元素指数之间的区别，考虑方程
#eqn("2.21", $ (dif^2 x)/(dif t^2) = 0, quad x(0) = "给定", quad (dif x \/ dif t)(0) = "给定", $)
其状态空间形式可写为
#eqn("2.22", $ (dif bold(x))/(dif t) = underbrace(mat(0, 1; 0, 0), bold(F)) bold(x), quad bold(x)(0) = "给定", $)
其中 $bold(x) = (x, dif x \/ dif t)$。由于对 $n > 1$ 有 $bold(F)^n = bold(0)$，矩阵指数就是
#eqn("2.23", $ exp(bold(F) t) = bold(I) + bold(F) t = mat(1, t; 0, 1), $)
这与逐元素矩阵指数完全不同：
#eqn("2.24", $ mat(1, t; 0, 1) != mat(exp(0), exp(t); exp(0), exp(0)) = mat(1, e^t; 1, 1). $)
])

现在考虑如下右端含非齐次项的线性微分方程：
#eqn("2.25", $ (dif bold(x)(t))/(dif t) = bold(F) bold(x)(t) + bold(L) w(t), $)
其中 $bold(x)(t_0)$ 给定，矩阵 $bold(F)$ 与 $bold(L)$ 为常数。对于非齐次方程，求解方法有很多，尤其是当我们不想把 $w(t)$ 限制为特定类型的强迫函数时。不过，下面的积分因子法可用于求解一般非齐次方程。

若把式 (2.25) 中的 $bold(F) bold(x)(t)$ 移到左边，并乘以称为\_积分因子\_的 $exp(bold(F) t)$，得到
#eqn("2.26", $ exp(bold(F) t) (dif bold(x)(t))/(dif t) - exp(bold(F) t) bold(F) bold(x)(t) = exp(bold(F) t) bold(L) w(t). $)
由矩阵指数的定义可以推出如下性质：
#eqn("2.27", $ dif/(dif t) [exp(bold(F) t)] = exp(bold(F) t) bold(F). $)
关键在于观察到
#eqn("2.28", $ dif/(dif t) [exp(bold(F) t) bold(x)(t)] = exp(bold(F) t) (dif bold(x)(t))/(dif t) + exp(bold(F) t) bold(F) bold(x)(t), $)
它正是式 (2.26) 的左端。于是可将方程改写为
#eqn("2.29", $ dif/(dif t) [exp(bold(F) t) bold(x)(t)] = exp(bold(F) t) bold(L) w(t). $)
从 $t_0$ 到 $t$ 积分，得到
#eqn("2.30", $ exp(bold(F) t) bold(x)(t) - exp(bold(F) t_0) bold(x)(t_0) = integral_(t_0)^t exp(bold(F) tau) bold(L) w(tau) dif tau, $)
整理后即得最终解
#eqn("2.31", $ bold(x)(t) = exp(bold(F)(t - t_0)) bold(x)(t_0) + integral_(t_0)^t exp(bold(F)(t - tau)) bold(L) w(tau) dif tau. $)
在推导中我们还使用了恒等式 $exp(bold(F) s) exp(bold(F) t) = exp(bold(F)(s + t))$，它成立是因为矩阵 $bold(F) s$ 与 $bold(F) t$ 可交换。表达式 (2.31) 是方程 (2.25) 的完整解。

== 一般线性微分方程的解

本节考虑更一般的时变线性微分方程的解。相应的随机方程是一类很有用的方程，因为它们可以相当类似地以（半）闭式求解，与本节考虑的确定性情形相仿。

上一节用矩阵指数给出的解只在矩阵 $bold(F)$ 为常数时有效。因此，对于如下时变齐次方程
#eqn("2.32", $ (dif bold(x))/(dif t) = bold(F)(t) bold(x), quad bold(x)(t_0) = "给定", $)
矩阵指数解不再适用。不过，我们可以把解表示为
#eqn("2.33", $ bold(x)(t) = bold(Psi)(t, t_0) bold(x)(t_0), $)
其中 $bold(Psi)(t, t_0)$ 是\_转移矩阵\_，由以下性质定义：
#eqn("2.34", $ (partial bold(Psi)(tau, t))/(partial tau) &= bold(F)(tau) bold(Psi)(tau, t), quad (partial bold(Psi)(tau, t))/(partial t) = -bold(Psi)(tau, t) bold(F)(t), \
bold(Psi)(tau, t) &= bold(Psi)(tau, s) bold(Psi)(s, t), quad bold(Psi)(t, t) = bold(I). $)
转移矩阵 $bold(Psi)(t, t_0)$ 一般没有闭式表达式。然而，给定转移矩阵后，我们可以类似时不变情形构造非齐次方程
#eqn("2.35", $ (dif bold(x))/(dif t) = bold(F)(t) bold(x) + bold(L)(t) w(t), quad bold(x)(t_0) = "给定" $)
的解。这一次的积分因子是 $bold(Psi)(t_0, t) = bold(Psi)(t, t_0)^(-1)$，所得解为
#eqn("2.36", $ bold(x)(t) = bold(Psi)(t, t_0) bold(x)(t_0) + integral_(t_0)^t bold(Psi)(t, tau) bold(L)(tau) w(tau) dif tau. $)

== 傅里叶变换

求解非齐次线性时不变微分方程的一种非常有用的方法是傅里叶变换。函数 $g(t)$ 的傅里叶变换定义为
#eqn("2.37", $ G(i omega) = cal(F)[g(t)] = integral_(-oo)^oo g(t) exp(-i omega t) dif t, $)
其中 $i$ 是虚数单位。相应的逆傅里叶变换为
#eqn("2.38", $ g(t) = cal(F)^(-1)[G(i omega)] = 1/(2 pi) integral_(-oo)^oo G(i omega) exp(i omega t) dif omega. $)
多维变换按分量进行。注意傅里叶变换有许多种记号约定，但本书通篇采用上述参数化。傅里叶变换可用于求解微分方程，是因为对任意非负整数 $n$ 有
#eqn("2.39", $ cal(F)[dif^n g(t) \/ dif t^n] = (i omega)^n cal(F)[g(t)], $)
它把微分转化为乘以 $i omega$。此外，卷积定理指出卷积在变换后变为乘积：
#eqn("2.40", $ cal(F)[g(t) * h(t)] = cal(F)[g(t)] cal(F)[h(t)], $)
其中卷积定义为
#eqn("2.41", $ g(t) * h(t) = integral_(-oo)^oo g(t - tau) h(tau) dif tau. $)
要将上述性质用于求解 ODE，要求初始条件为零。不过在实际中这并不是限制，因为可以调整非齐次项，使其效果等价于给定的初始条件。

#example("2.2", "弹簧模型的傅里叶变换解", [
为展示傅里叶变换的用处，考虑弹簧模型
#eqn("2.42", $ (dif^2 x(t))/(dif t^2) + gamma (dif x(t))/(dif t) + nu^2 x(t) = w(t). $)
对方程取傅里叶变换并利用导数法则，得到
#eqn("2.43", $ (i omega)^2 X(i omega) + gamma (i omega) X(i omega) + nu^2 X(i omega) = W(i omega), $)
其中 $X(i omega)$ 是 $x(t)$ 的傅里叶变换，$W(i omega)$ 是 $w(t)$ 的傅里叶变换。解出 $X(i omega)$ 得
#eqn("2.44", $ X(i omega) = (W(i omega))/((i omega)^2 + gamma (i omega) + nu^2). $)
于是方程的解由逆傅里叶变换给出：
#eqn("2.45", $ x(t) = cal(F)^(-1)[(W(i omega))/((i omega)^2 + gamma (i omega) + nu^2)]. $)
不过，对于一般的 $w(t)$，注意右端实际上是（傅里叶域）传递函数
#eqn("2.46", $ H(i omega) = 1/((i omega)^2 + gamma (i omega) + nu^2) $)
与 $W(i omega)$ 的乘积。若先计算冲激响应函数
#eqn("2.47", $ h(t) = cal(F)^(-1)[1/((i omega)^2 + gamma (i omega) + nu^2)] = b^(-1) exp(a t) sin(b t) u(t), $)
其中 $a = -gamma\/2$，$b = sqrt(nu^2 - gamma^2\/4)$，$u(t)$ 是亥维赛（Heaviside）阶跃函数（$t < 0$ 时为 0，$t >= 0$ 时为 1），那么这个乘积就可以转化为卷积。完整解可表示为
#eqn("2.48", $ x(t) = integral_(-oo)^oo h(t - tau) w(tau) dif tau, $)
它可以解释为：把信号 $w(t)$ 输入一个冲激响应为 $h(t)$ 的线性系统（滤波器）来构造 $x(t)$。
])

也可以用傅里叶变换求解一般线性时不变非齐次方程
#eqn("2.49", $ (dif bold(x)(t))/(dif t) = bold(F) bold(x)(t) + bold(L) w(t). $)
逐分量取傅里叶变换得
#eqn("2.50", $ (i omega) bold(X)(i omega) = bold(F) bold(X)(i omega) + bold(L) bold(W)(i omega). $)
解出 $bold(X)(i omega)$ 得
#eqn("2.51", $ bold(X)(i omega) = ((i omega) bold(I) - bold(F))^(-1) bold(L) bold(W)(i omega). $)
与式 (2.31) 比较并回忆 $bold(x)(0) = bold(0)$，现在可以看出实际上有
#eqn("2.52", $ cal(F)^(-1)[((i omega) bold(I) - bold(F))^(-1)] = exp(bold(F) t) u(t), $)
其中 $u(t)$ 是亥维赛阶跃函数。这个恒等式也提供了计算矩阵指数的一种途径。

#example("2.3", "通过傅里叶变换计算矩阵指数", [
例 2.1 中考虑的矩阵指数也可以按如下方式计算：
#eqn("2.53", $ exp(mat(0, 1; 0, 0) t) = cal(F)^(-1)[mat(1/(i omega), 1/(i omega)^2; 0, 1/(i omega)) mat(0, 1; 0, 0) + dots.c] = mat(1, t; 0, 1). $)
])

== 拉普拉斯变换

求解线性时不变微分方程的另一常用方法是拉普拉斯变换（参见例如 Kreyszig，1993）。对所有 $t >= 0$ 有定义的函数 $f(t)$ 的拉普拉斯变换为
#eqn("2.54", $ F(s) = cal(L)[f(t)] = integral_0^oo f(t) exp(-s t) dif t, $)
逆变换为 $f(t) = cal(L)^(-1)[F(s)]$。

与傅里叶变换类似，拉普拉斯变换的用处在于它能把许多常见的“困难”微分方程化为“‘简单’的辅助方程”，通过代数运算即可求解；对辅助方程的解做逆变换，就得到原问题的解。

拉普拉斯变换也具有与傅里叶变换类似的导数性质（参见式 2.39），区别在于它还可以把初始条件考虑进去。若 $x(0)$ 给定，则
#eqn("2.55", $ cal(L)[(dif x(t))/(dif t)] = s X(s) - x(0), $)
其中 $X(s) = cal(L)[x(t)]$。应用 $n$ 次得到
#eqn("2.56", $ cal(L)[(dif^n x(t))/(dif t^n)] = s^n X(s) - s^(n-1) x(0) - dots.c - (dif^(n-1) x)/(dif t^(n-1)) (0). $)
拉普拉斯变换在零初始条件下尤其有用，其求解方法与傅里叶变换非常相似。

#example("2.4", "弹簧模型的拉普拉斯变换解", [
我们用拉普拉斯变换求解例 2.2 中已经考虑过的微分方程
#eqn("2.57", $ (dif^2 x(t))/(dif t^2) + gamma (dif x(t))/(dif t) + nu^2 x(t) = w(t), $)
初始条件为 $x(0) = 0$，$(dif x \/ dif t)(0) = 0$。对两边取拉普拉斯变换得
#eqn("2.58", $ s^2 X(s) + gamma s X(s) + nu^2 X(s) = W(s), $)
其中 $W(s) = cal(L)[w(t)]$。微分方程的解为
#eqn("2.59", $ X(s) = (1/(s^2 + gamma s + nu^2)) W(s). $)
我们也可以认出拉普拉斯域传递函数
#eqn("2.60", $ H(s) = 1/(s^2 + gamma s + nu^2), $)
并利用拉普拉斯变换的卷积性质
#eqn("2.61", $ cal(L)[h(t) * x(t)] = cal(L)[h(t)] cal(L)[x(t)], $)
写出微分方程的解为
#eqn("2.62", $ x(t) = h(t) * w(t) = integral_(-oo)^oo h(t - tau) w(tau) dif tau, $)
其中
#eqn("2.63", $ h(t) = cal(L)^(-1)[H(s)] = b^(-1) exp(a t) sin(b t) u(t) $)
正是式 (2.47) 中已经得到的冲激响应。
])

现在考虑向量微分方程
#eqn("2.64", $ (dif bold(x)(t))/(dif t) = bold(F) bold(x)(t) + bold(L) w(t) $)
带有非零初始条件 $bold(x)(0) != 0$。对方程取向量值的拉普拉斯变换并利用导数性质，得到
#eqn("2.65", $ s bold(X)(s) - bold(x)(0) = bold(F) bold(X)(s) + bold(L) bold(W)(s), $)
其中 $bold(W)(s) = cal(L)[w(t)]$。解出 $bold(X)(s)$ 得
#eqn("2.66", $ bold(X)(s) = (s bold(I) - bold(F))^(-1) bold(x)(0) + (s bold(I) - bold(F))^(-1) bold(L) bold(W)(s), $)
它对应于式 (2.31) 中 $t_0 = 0$ 时的解。由此可见，矩阵指数具有表示
#eqn("2.67", $ exp(bold(F) t) = cal(L)^(-1)[(s bold(I) - bold(F))^(-1)] $)
（$t >= 0$）。与傅里叶变换一样，这个表达式有时对计算矩阵指数很有用，下面的例子即可说明。

#example("2.5", "通过拉普拉斯变换计算矩阵指数", [
再次考虑例 2.1 中矩阵指数的求解。现在可以计算
#eqn("2.68", $ (s bold(I) - bold(F))^(-1) = mat(1\/s, 1\/s^2; 0, 1\/s), $)
它应当就是矩阵指数的拉普拉斯变换。回忆 $cal(L)[1] = integral_0^oo exp(-s t) dif t = 1\/s$ 以及 $cal(L)[t] = integral_0^oo t exp(-s t) dif t = 1\/s^2$，即得
#eqn("2.69", $ exp(bold(F) t) = mat(1, t; 0, 1). $)
])

== 微分方程的数值解

对于如下一般非线性微分方程
#eqn("2.70", $ (dif bold(x)(t))/(dif t) = bold(f)(bold(x)(t), t), quad bold(x)(t_0) = "给定", $)
没有求出解析解的通用方法。不过可以对解进行数值近似。

若把方程从 $t$ 积分到 $t + Delta t$，得到
#eqn("2.71", $ bold(x)(t + Delta t) = bold(x)(t) + integral_t^(t + Delta t) bold(f)(bold(x)(tau), tau) dif tau. $)
如果知道如何计算右端的积分，就可以通过在时间步 $t_0, t_1 = t_0 + Delta t, t_2 = t_0 + 2 Delta t, dots.c$ 上迭代前一方程来生成解，从而得到一串解：
#eqn("2.72", $ bold(x)(t_0 + Delta t) &= bold(x)(t_0) + integral_(t_0)^(t_0 + Delta t) bold(f)(bold(x)(tau), tau) dif tau, \
bold(x)(t_0 + 2 Delta t) &= bold(x)(t_0 + Delta t) + integral_(t_0 + Delta t)^(t_0 + 2 Delta t) bold(f)(bold(x)(tau), tau) dif tau, \
bold(x)(t_0 + 3 Delta t) &= bold(x)(t_0 + 2 Delta t) + integral_(t_0 + 2 Delta t)^(t_0 + 3 Delta t) bold(f)(bold(x)(tau), tau) dif tau, \
&dots.c $)
现在通过构造右端积分的各种近似，就可以导出多种数值方法。在欧拉法中，使用近似
#eqn("2.73", $ integral_t^(t + Delta t) bold(f)(bold(x)(tau), tau) dif tau ~~ bold(f)(bold(x)(t), t) Delta t, $)
从而得到如下算法。

#algo("2.6", "欧拉法", [
从 $hat(bold(x))(t_0) = bold(x)(t_0)$ 出发，把积分区间 $[t_0, t]$ 分为 $M$ 步 $t_0 < t_1 < t_2 < dots.c < t_M = t$，使得 $Delta t = t_(k+1) - t_k$。在每一步 $k$，按如下方式近似解：
#eqx[$hat(bold(x))(t_(k+1)) = hat(bold(x))(t_k) + bold(f)(hat(bold(x))(t_k), t_k) Delta t.$]
])

数值积分方法的（全局）阶定义为最大的指数 $alpha$，使得用 $M = 1 \/ Delta t$ 个长度为 $Delta t$ 的步长数值求解 ODE 时，存在常数 $K$ 满足
#eqn("2.75", $ abs(hat(bold(x))(t_M) - bold(x)(t_M)) <= K Delta t^alpha, $)
其中 $hat(bold(x))(t_M)$ 是近似解，$bold(x)(t_M)$ 是真解。由于欧拉法中泰勒级数被舍去的第一项为 $Delta t^2$ 阶，积分 $1 \/ Delta t$ 步的误差与 $Delta t$ 成正比，因此欧拉法的阶为 $alpha = 1$。

我们也可以利用梯形近似改进近似精度：
#eqn("2.76", $ integral_t^(t + Delta t) bold(f)(bold(x)(tau), tau) dif tau ~~ (Delta t)/2 [bold(f)(bold(x)(t), t) + bold(f)(bold(x)(t + Delta t), t + Delta t)], $)
由此得到近似积分规则
#eqn("2.77", $ bold(x)(t_(k+1)) ~~ bold(x)(t_k) + (Delta t)/2 [bold(f)(bold(x)(t_k), t_k) + bold(f)(bold(x)(t_(k+1)), t_(k+1))], $)
这是一个隐式规则，因为 $bold(x)(t_(k+1))$ 也出现在右端。要实际使用这种隐式规则，每一步都需要求解非线性方程，当 $bold(x)$ 的维数很高时计算代价往往太大。因此这里只考虑显式规则，即下一个值 $bold(x)(t_(k+1))$ 不出现在右端。若把右端的 $bold(x)(t_(k+1))$ 替换为其欧拉近似，就得到 Heun 法。

#algo("2.7", "Heun 法", [
从 $hat(bold(x))(t_0) = bold(x)(t_0)$ 出发，把区间 $[t_0, t]$ 分为 $M$ 步 $t_0 < t_1 < t_2 < dots.c < t_M = t$，使得 $Delta t = t_(k+1) - t_k$。在每一步 $k$，按如下方式近似解：
#eqx[$tilde(bold(x))(t_(k+1)) = hat(bold(x))(t_k) + bold(f)(hat(bold(x))(t_k), t_k) Delta t,$]
#eqx[$hat(bold(x))(t_(k+1)) = hat(bold(x))(t_k) + (Delta t)/2 [bold(f)(hat(bold(x))(t_k), t_k) + bold(f)(tilde(bold(x))(t_(k+1)), t_(k+1))].$]
可以证明 Heun 法的全局阶为 $alpha = 2$。
])

另一类有用的方法是龙格–库塔法。经典的细阶龙格–库塔方法如下（原书为四阶，即 RK4）：

#algo("2.8", "四阶龙格–库塔法", [
从 $hat(bold(x))(t_0) = bold(x)(t_0)$ 出发，把区间 $[t_0, t]$ 分为 $M$ 步 $t_0 < t_1 < t_2 < dots.c < t_M = t$，使得 $Delta t = t_(k+1) - t_k$。在每一步 $k$，按如下方式近似解：
#eqx[$bold(k)_1 = bold(f)(hat(bold(x))(t_k), t_k) Delta t,$]
#eqx[$bold(k)_2 = bold(f)(hat(bold(x))(t_k) + bold(k)_1 \/ 2, t_k + Delta t \/ 2) Delta t,$]
#eqx[$bold(k)_3 = bold(f)(hat(bold(x))(t_k) + bold(k)_2 \/ 2, t_k + Delta t \/ 2) Delta t,$]
#eqx[$bold(k)_4 = bold(f)(hat(bold(x))(t_k) + bold(k)_3, t_k + Delta t) Delta t,$]
#eqx[$hat(bold(x))(t_(k+1)) = hat(bold(x))(t_k) + 1/6 (bold(k)_1 + 2 bold(k)_2 + 2 bold(k)_3 + bold(k)_4).$]
])

上述龙格–库塔法可以通过写出解的泰勒级数展开，并选择系数使许多低阶项相消而导出。该方法的阶为 $alpha = 4$。

事实上，上述所有积分方法都基于解的泰勒级数展开。这带来一点问题：对于 SDE，泰勒级数展开并不存在，所有方法都至少需要在某种程度上加以修改。不过，可以用所谓的伊藤–泰勒级数代替泰勒级数，再推导出类似的算法。由于伊藤–泰勒级数比泰勒级数复杂得多，所得算法也比确定性情形更复杂。我们将在第 8 章回到这个问题。

此外还存在大量其他数值 ODE 求解器。例如，上述方法都具有固定步长，但也有自动调整步长的变步长方法。然而，为随机微分方程构造变步长方法要比确定性方程复杂得多，因此这里不作讨论。

#example("2.9", "ODE 的数值解", [
考虑式 (2.1) 中的弹簧–质量模型。令参数为 $nu = 2$、$gamma = 1$，强迫项为零。将其写成状态空间形式 (2.4) 后，得到微分方程 $dif bold(x) \/ dif t = bold(f)(bold(x), t)$，其中
#eqn("2.80", $ bold(f)(bold(x), t) = mat(0, 1; -nu^2, -gamma) bold(x). $)
下面在区间 $t in [0, 10]$ 上对解进行数值近似。图 2.1(a) 给出了步长 $Delta t = 0.1$ 时欧拉法、Heun 法和四阶龙格–库塔（RK4）法的结果，可以看到欧拉法的步长明显过大。图 2.1(b) 更详细地展示了步长对模拟路径误差的影响。
])

#fig("2.1", [例 2.9 中欧拉法、Heun 法与四阶龙格–库塔法的比较。(a) 中步长 $Delta t = 0.1$ 对欧拉法来说明显过大；(b) 直观展示了步长对绝对误差的影响。], width: 88%)

== 皮卡–林德勒夫定理

微分方程中的一个重要问题是解是否存在且唯一。为分析这些问题，考虑如下一般方程：
#eqn("2.81", $ (dif bold(x)(t))/(dif t) = bold(f)(bold(x)(t), t), quad bold(x)(t_0) = bold(x)_0, $)
其中 $bold(f)(bold(x), t)$ 是某个给定函数。两边从 $t_0$ 到 $t$ 积分得
#eqn("2.82", $ bold(x)(t) = bold(x)_0 + integral_(t_0)^t bold(f)(bold(x)(tau), tau) dif tau. $)
现在可以利用这个恒等式，通过如下皮卡迭代求得微分方程的近似解（参见例如 Tenenbaum 和 Pollard，1985）。

#algo("2.10", "皮卡迭代", [
从初始猜测 $phi_0 (t) = bold(x)_0$ 出发，通过递推式计算近似 $phi_1 (t), phi_2 (t), phi_3 (t), dots.c$：
#eqx[$phi_(n+1) (t) = bold(x)_0 + integral_(t_0)^t bold(f)(phi_n (tau), tau) dif tau.$]
])

上述递推（我们在第 2.2 节求线性微分方程的解时已经用过）可以证明收敛到唯一解
#eqn("2.84", $ lim_(n -> oo) phi_n (t) = bold(x)(t), $)
只要 $bold(f)(bold(x), t)$ 对两个自变量均连续，且对第一个自变量满足利普希茨连续条件。

这个递推的推论就是皮卡–林德勒夫定理：在上述连续性条件下，微分方程在 $t = t_0$ 附近某个区间内存在解且解唯一。我们要强调定理中一个看似温和却很重要的问题：函数 $bold(f)(bold(x), t)$ 需要连续。这一点很重要，因为对于随机微分方程，相应的函数处处不连续，因此需要全新的存在性理论。

== 习题

#exer("2.1", [考虑初值问题
#eqx[$(dif x(t))/(dif t) = alpha(beta - x(t)), quad x(0) = x_0,$]
其中 $alpha$ 与 $beta$ 为常数。\
(a) 用积分因子法求其解；\
(b) 用拉普拉斯变换求其解。])

#exer("2.2", [求解 ODE 的一种方法是使用试探解（有根据的猜测）。证明 $x(t) = c_1 sin(omega t) + c_2 cos(omega t)$ 是二阶 ODE
#eqn("2.85", $ dot(dot(x)) + omega^2 x = 0, quad omega > 0 $)
的解。])

#exer("2.3", [用分离变量法求解微分方程
#eqx[$(dif y)/(dif t) = y^2 - 1$]
其初始条件为 $y(0) = 0$。])

#exer("2.4", [在经典 ODE 文献中，ODE 系统通常按其不动点（微分方程的根）的性质来分类。查阅其含义，画出下列 ODE 的性态，并分类其全部不动点：\
(a) $dot(x) = 1 + 2 cos x$；\
(b) $dot(x) = x - y$ 且 $dot(y) = 1 - e^x$；\
(c) $dot(x) = x - y$ 且 $dot(y) = x^2 - 4$。])

#exer("2.5", [研究如下微分方程的性态：
#eqx[$dot(dot(x)) + dot(x) - (alpha - x^2) x = 0, quad alpha > 0:$]
(a) 将问题改写为一阶 ODE；\
(b) 求该 ODE 的不动点；\
(c) 刻画不动点的性质；\
(d) 画出 $(x, dot(x))$ 平面上轨线的性态。])

#exer("2.6", [我们希望求方程
#eqx[$a (dif^2 y)/(dif t^2) + b (dif y)/(dif t) + c y = u$]
的拉普拉斯域解，其中 $y(t)$ 是未知的时变函数，$u(t)$ 是给定函数。按以下步骤求解：\
(a) 计算方程的拉普拉斯变换；\
(b) 解出 $Y(s)$；\
(c) 取逆拉普拉斯变换，给出 $y(t)$ 的解。])

#exer("2.7", [我们希望计算 $exp(bold(F) t)$，其中 $t >= 0$，
#eqx[$bold(F) = mat(0, 1, 0; 0, 0, 1; 0, 0, 0).$]
(a) 利用矩阵指数的级数展开定义求解（注意该矩阵是幂零矩阵）；\
(b) 仿照例 2.5 用拉普拉斯变换求解。])

#exer("2.8", [使用计算机代数系统（如 MATLAB®）计算矩阵指数
#eqx[$exp(mat(0, 1; -nu^2, -gamma) t).$]
如何从结果中提取冲激响应 (2.47)？])

#exer("2.9", [考虑初值问题 $dot(x) = x$，其中 $x(0) = 1$。\
(a) 解析求解该问题。$x(1)$ 的精确值是多少？\
(b) 为该 ODE 实现欧拉法。取步长为 1，数值估计 $x(1)$。然后对步长 $10^(-n)$（$n = 1, 2, 3, 4$）重复计算。])

#exer("2.10", [实现四阶龙格–库塔法（RK4）和 Heun 法，求解如下二阶 ODE：
#eqx[$dot(dot(x)) + dot(x) - (alpha - x^2) x = 0, quad alpha > 0,$]
其中 $alpha = 1$。$Delta t$ 的选取如何影响两种方法得到的结果？])

#exer("2.11", [证明皮卡迭代对线性系统
#eqx[$(dif bold(x)(t))/(dif t) = bold(F) bold(x)(t)$]
收敛：说明它是一个压缩映射。假设 $norm(bold(F)) < 1$。])
