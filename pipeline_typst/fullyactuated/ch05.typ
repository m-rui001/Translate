#import "template.typ": *
#import "figures/cetz_figs.typ": *
= 第5章 鲁棒与自适应控制

本章讨论三类具有不确定性的全驱系统：

#li([•], [#set par(first-line-indent: 0pt); 鲁棒控制。对于具有非线性不确定性的单阶全驱系统模型，基于李雅普诺夫稳定性理论，提出了一种设计鲁棒镇定控制器和鲁棒跟踪控制器的直接方法。所提出的方法具有若干优点，特别是，状态向量全局收敛到一个椭球内，其半径可以任意小。此外，在单个全驱系统模型的情况下，当不存在不确定性时，闭环系统成为线性时不变系统。])
#v(0.2em)
#li([•], [#set par(first-line-indent: 0pt); 自适应控制。对于具有参数不确定性的 FAS 模型，基于李雅普诺夫稳定性理论，提出了自适应镇定控制器和自适应跟踪控制器的直接设计方法。所提方法同样具有若干优点。特别是，状态向量全局收敛到原点，并且在单个 FAS 模型的情况下，当未知参数不存在时，闭环系统成为 LTI 系统。])
#v(0.2em)
#li([•], [#set par(first-line-indent: 0pt); 鲁棒自适应控制。对于一类同时具有非线性不确定性和时变未知参数的 FAS 模型，基于李雅普诺夫稳定性理论，提出了鲁棒自适应镇定控制器和鲁棒自适应跟踪控制器的直接设计方法。所建立的控制器由三部分组成。基本部分抵消系统中的已知非线性，同时在闭环系统中配置线性主导项；鲁棒部分克服系统中非线性不确定性的影响；自适应部分在线调整控制器以适应未知时变参数向量的影响。所提控制器保证状态相对于给定信号的跟踪误差以及参数向量的估计误差最终全局收敛到一个有界椭球内。特别是，在未知参数向量为常值的情况下，给出了一种能够实现全局渐近跟踪的自适应方案。])
#v(0.2em)

© The Author(s) 2026 G.-R. Duan, Fully Actuated System Approach, https://doi.org/10.1007/978-981-96-8395-6_5

一个例子展示了所提鲁棒和/或自适应控制方法的效果及应用步骤。

== 5.1 鲁棒控制

=== 5.1.1 鲁棒镇定

不确定性 FAS 模型 在 Duan (2020a, 2020b, 2021a, 2021b) 中已经表明，许多无不确定性的系统可以转化为以下形式的 FAS 模型：

#eqn("5.1", $ x^((n)) = f \( x^((0 tilde.op n - 1)) \) + L \( x^((0 tilde.op n - 1)) \) u \, $)

其中 $x \,$$u in bb(R)^r$ 分别是状态向量和控制输入向量，$f \( x^((0 tilde.op n - 1)) \) in bb(R)^r$ 是连续向量函数，$L \( x^((0 tilde.op n - 1)) \) in bb(R)^(r times r)$ 是满足以下全驱假设的连续矩阵函数：

*假设 5.1* $det L (X) eq.not 0$ 或 $oo \, forall X in bb(R)^(n r) .$

相应地，对于一些受不确定性影响的非线性系统，通常也可以导出其 FAS 模型，但形式如下：

#eqn("5.2", $ x^((n)) = f \( x^((0 tilde.op n - 1)) \) + Delta f \( x^((0 tilde.op n - 1)) \) + L \( x^((0 tilde.op n - 1)) \) u \, $)

其中 $Delta f \( x^((0 tilde.op n - 1)) \) in bb(R)^r$ 是系统的非线性不确定性。上述不确定 FAS 模型的推导可能有两个途径：一是通过物理建模，例如见 Duan (2021b) 中的例 2，当扰动 $d_i \,$$i = 1 \, 2 \, 3 $ 被视为不确定性时；另一是通过模型转换。

在本节中，让我们考虑在以下条件下对由单阶 FAS 模型 (5.2) 表示的系统进行控制：

*假设 5.2* 存在一个非负连续标量函数 $rho \( x^((0 tilde.op n - 1)) \)$，使得非线性不确定性 $Delta f \( x^((0 tilde.op n - 1)) \) in bb(R)^r$ 满足

#eq0($ ∥Delta f \( x^((0 tilde.op n - 1)) \)∥ lt.eq rho \( x^((0 tilde.op n - 1)) \) . $)

我们指出，在本节中，还使用以下特殊记号：

#eq0($ I_n^(zws^compose) = mat(delim: "[", 0 quad, 0, quad 1; 0 quad, dots.down, quad 0; 1 quad, 0, quad 0) in bb(R)^(n times n) . $)

预备知识 为了给出上述具有动态不确定性的高阶系统 (5.2) 的控制律，让我们先给出两个预备结果。

*引理 5.1* 设 $A in bb(R)^(n times n)$ 满足

#eqn("5.3", $ upright("Re") thin lambda_i (A) < - gamma / 2 \, i = 1 \, 2 \, dots.h \, n \, $)

其中 $gamma > 0$，则存在正定矩阵 $P in bb(R)^(n times n)$ 满足

#eqn("5.4", $ A^(upright(T)) P + P A < - gamma P . $)

*证明* 由 (5.3) 可知矩阵 $A + gamma / 2 I$ 是稳定的，因此存在正定矩阵 $P$ 满足

#eq0($ (A + gamma / 2 I)^(upright(T)) P + P (A + gamma / 2 I) < 0 . $)

展开上述方程得到式 (5.4)。

*引理 5.2* 对任意 $mu > 0$，存在一组矩阵 $A_i in bb(R)^(r times r) \, thin i = 0 \, 1 \, dots.h \, n - 1$ 满足

#eqn("5.5", $ upright("Re") thin lambda_i (Phi (A_(0 tilde.op n - 1))) < - mu / 2 \, thin i = 1 \, 2 \, dots.h \, n r . $)

*证明* 鉴于

#eq0($ det (s I_(n r) - Phi (A_(0 tilde.op n - 1))) = det (s^n I_r + sum_(i = 0)^(n - 1) A_i s^i) \, $)

通过适当选择 $Phi (A_(0 tilde.op n - 1))$，$A_i \, thin i = 0 \, 1 \, dots.h \, n - 1$ 的特征值可以任意配置，因此结论成立。

由引理 5.1 可知，当 (5.5) 中的条件对某个 $mu > 0$ 成立时，存在正定矩阵 $P \( A_(0 tilde.op n - 1) \)$ 满足

#eqn("5.6", $ Phi^(upright(T)) \( A_(0 tilde.op n - 1) \) P \( A_(0 tilde.op n - 1) \) + P \( A_(0 tilde.op n - 1) \) Phi \( A_(0 tilde.op n - 1) \) < - mu P \( A_(0 tilde.op n - 1) \) . $)

将 $P \( A_(0 tilde.op n - 1) \)$ 分块为

#eqn("5.7", $ P \( A_(0 tilde.op n - 1) \) = mat(delim: "[", P_1 thin, P_2, dots.h.c, P_n) \, thin P_i in bb(R)^(n r times r) \, $)

我们可以进一步引入以下记号，这些记号将在本章中频繁使用：

#eqn("5.8", $ P_L \( A_(0 tilde.op n - 1) \) = P \( A_(0 tilde.op n - 1) \) mat(delim: "[", 0; I_r) = P_n . $)

为结束本小节，让我们陈述以下简单结果。

*引理 5.3* 设 $a \, b$ 为两个实数，且 $b > 0$。则以下关系成立：

#eqn("5.9", $ a - frac(a^2, 4 b) lt.eq b . $)

镇定控制器 关于具有非线性不确定性的高阶系统 (5.2) 的鲁棒镇定，我们有以下定理。

*定理 5.1* 假设系统 (5.2) 满足假设 5.1 和 5.2。令 $mu$ 和 $epsilon$ 为两个任意给定的正数，且 $A_i in bb(R)^(r times r) \, thin i = 0 \, 1 \, dots.h \, n - 1 $ 为一组满足 (5.5) 的矩阵。那么，如下控制律

#eqn("5.10", $ cases(u = - L^(- 1) \( x^((0 tilde.op n - 1)) \) (A_(0 tilde.op n - 1) x^((0 tilde.op n - 1)) + u^(*)), u^(*) = f \( x^((0 tilde.op n - 1)) \) + frac(1, 4 epsilon) rho^2 \( x^((0 tilde.op n - 1)) \) P_L^(upright(T)) \( A_(0 tilde.op n - 1) \) x^((0 tilde.op n - 1))) $)

对于不确定系统 (5.2) 保证状态 $x^((0 tilde.op n - 1))$ 收敛到如下以原点为中心的椭球内：

#eq0($ Theta_(mu \, epsilon) \( 0 \) = {x^((0 tilde.op n - 1)) |(x^((0 tilde.op n - 1)))^(upright(T)) P \( A_(0 tilde.op n - 1) \) x^((0 tilde.op n - 1)) lt.eq epsilon / mu} . $)

上述结果的证明请参见附录 B。

在 $n = 1$ 的情形下，系统(5.2) 变为

#eqn("5.11", $ dot(x) = f \( x \) + Delta f \( x \) + L \( x \) u \, $)

且鲁棒控制律变为

#eqn("5.12", $ u = L^(- 1) \( x \) (- A x - f \( x \) - frac(1, 4 epsilon) rho^2 \( x \) P_L^(upright(T)) \( A \) x) . $)

在这种情况下，不确定控制系统的状态 $x$ 最终收敛到如下椭球内：

#eq0($ Theta_(mu \, epsilon) \( 0 \) = {x |x^(upright(T)) P \( A \) x lt.eq epsilon / mu} . $)

=== 5.1.2 鲁棒跟踪

令 $x^(*) (t) in bb(R) ""^r$ 为待由状态 $x (t)$ 跟踪的参考信号，并定义

#eq0($ z = x - x^(*) \, $)

则有

#eqn("5.13", $ z^((i)) = x^((i)) - (x^(*))^((i)) \, thin i = 0 \, 1 \, dots.h \, n \, $)

且 $f (x^((0 tilde.op n - 1)))$、$Delta f (x^((0 tilde.op n - 1)))$ 和 $L (x^((0 tilde.op n - 1)))$ 均可转化为关于 $z^((0 tilde.op n - 1))$ 和 $t$ 的函数，即

#eqn("5.14", $ cases(f (x^((0 tilde.op n - 1))) = f (z^((0 tilde.op n - 1)) \, t), Delta f (x^((0 tilde.op n - 1))) = Delta f (z^((0 tilde.op n - 1)) \, t), L (x^((0 tilde.op n - 1))) = L (z^((0 tilde.op n - 1)) \, t) .) $)

因此系统 (5.2) 可以转化为

#eqn("5.15", $ z^((n)) = f (z^((0 tilde.op n - 1)) \, t) + Delta f (z^((0 tilde.op n - 1)) \, t) + L (z^((0 tilde.op n - 1)) \, t) u - (x^(*))^((n)) . $)

将定理 5.1 应用于上述系统，得到如下鲁棒镇定控制律：

#eq0( $ cases(u = - L^(- 1) (z^((0 tilde.op n - 1)) \, t) (A_(0 tilde.op n - 1) z^((0 tilde.op n - 1)) + u^(*)), u^(*) = frac(1, 4 epsilon) rho^2 \( z^((0 tilde.op n - 1)) \, t \) P_L^(upright(T)) \( A_(0 tilde.op n - 1) \) z^((0 tilde.op n - 1)) + f (z^((0 tilde.op n - 1)) \, t) - (x^(*))^((n)) .) $)

然后，再次反向利用 (5.13)–(5.14) 中的关系，我们可以得到原系统 (5.2) 的鲁棒跟踪控制律。

*定理 5.2* 假设系统 (5.2) 满足假设 5.1 和 5.2。令 $mu$ 和 $epsilon$ 为两个任意给定的正数，且 $A_i in bb(R)^(r times r) \, thin i = 0 \, 1 \, dots.h \, n - 1 $ 为一组满足 (5.5) 的矩阵。那么，如下控制律

#eq0( $ cases(u = - L^(- 1) \( x^((0 tilde.op n - 1)) \) (A_(0 tilde.op n - 1) x^((0 tilde.op n - 1)) + u^(*)), u^(*) = frac(1, 4 epsilon) rho^2 \( x^((0 tilde.op n - 1)) \) P_L^(upright(T)) \( A_(0 tilde.op n - 1) \) x^((0 tilde.op n - 1)) + f \( x^((0 tilde.op n - 1)) \) - u_0 \( x^(*) \)) $)

其中

#eq0($ u_0 \( x^(*) \) & = \( x^(*) \)^((n)) + A_(0 tilde.op n - 1) \( x^(*) \)^((0 tilde.op n - 1))\
 &  & + frac(1, 4 epsilon) rho^2 \( x^((0 tilde.op n - 1)) \) P_L^(upright(T)) \( A_(0 tilde.op n - 1) \) \( x^(*) \)^((0 tilde.op n - 1)) \, $)

保证状态 $x^((0 tilde.op n - 1))$ 全局收敛到如下以 $\( x^(*) \)^((0 tilde.op n - 1))$ 为中心的椭球带状区域内：

#eq0($ Theta_(mu \, epsilon) (\( x^(*) \)^((0 tilde.op n - 1))) = {x^((0 tilde.op n - 1)) |(\( x - x^(*) \)^((0 tilde.op n - 1)))^(upright(T)) P \( x - x^(*) \)^((0 tilde.op n - 1)) lt.eq epsilon / mu} . $)

*注 5.1* 在应用中，椭球 $Theta_(mu \, epsilon) \( 0 \)$ 和 $Theta_(mu \, epsilon) (\( x^(*) \)^((0 tilde.op n - 1)))$ 的半径可以通过两种方式综合调节，使其达到任意小：一是增大系统线性部分的稳定阈值 $mu$，二是减小 $epsilon$ 的取值，或等价地，增大控制的幅值。

*注 5.2* 所提出的方法可以推广到某些子全驱系统 [参见 Duan (2020a, 2021a)，以及本书第二卷]。实现这一推广的自然思路之一，是让系统的解安全地绕过可能使矩阵 $L (x^((0 tilde.op n - 1)))$ 降秩的“危险”区域。这可以通过恰当地选择一组初值和一个适当的参考信号 $x^(*) \( t \)$ 来实现。通过跟随参考信号 $x^(*) \( t \)$ 的“引导”并恰当地选择状态轨迹的起点，通常可以保持控制器的有界性和可实现性。

*注 5.3* 当非线性不确定性被去除时，我们可以选择 $rho (x^((0 tilde.op n - 1))) = 0 .$ 在这种情况下，闭环系统具有如下线性时不变形式：

#eq0($ x^(\( n \)) + A_(0 tilde.op n - 1) x^(\( 0 tilde.op n - 1 \)) = 0 \, $)

其可等价地写成如下状态空间形式：

#eq0($ dot(x)^(\( 0 tilde.op n - 1 \)) = Phi \( A_(0 tilde.op n - 1) \) x^(\( 0 tilde.op n - 1 \)) . $)

这表明，与许多其他非线性控制方法不同，所提出的 FAS 方法在不存在不确定性时产生一个线性时不变闭环系统 [另见 Duan (2020a, 2020b, 2021a)]。这一巨大优势最终使得线性控制系统设计的大多数理论和技术都可以适用。

*注 5.4* 由上述结果可见，为满足条件 (5.5)，只需选择一个满足如下关系的矩阵 $F$：

#eqn("5.16", $ upright("Re") thin lambda_i (F) < - mu / 2 \, thin i = 1 \, 2 \, dots.h \, n r . $)

显然，在选择 $F $ 时有相当多的自由度（DOFs），而另一方面我们还有参数矩阵 $Z $，它提供 $r^2 n$ 个自由度。所有这些自由度都可以进一步用于实现系统的附加性能 [参见，例如，Duan (1992a, 1993a)]。

最后，我们指出，对于矩阵 $A_(0 tilde.op n - 1)$ 的求解，命题 1.1 可直接使用。

=== 5.1.3 示例

*例 5.1* 所提出的鲁棒 FAS 方法在一些实际系统中的应用将在别处研究。在本节中，我们仅通过一个由如下一阶严格反馈系统（SFS）得到的示例来说明所提出方法的应用步骤（Kokotovic & Arcak, 2001, p. 648）：

#eqn("5.17", $ cases(dot(x)_1 = x_1^2 + x_2, dot(x)_2 = u) $)

其中所有变量均为标量。通过将一阶导数改为二阶导数，并同时加入不确定性，我们得到如下二阶不确定性 SFS：

#eqn("5.18", $ cases(dot.double(x)_1 = x_1^2 + Delta f_1 \( x_1 \) + x_2, dot.double(x)_2 = Delta f_2 \( x_1 \, dot(x)_2 \) + u .) $)

显然，我们有

#eq0($ G_1 = G_2 = 1 \, thin f_1 = x_1^2 \, thin f_2 = 0 . $)

不确定性项假定满足

#eqn("5.19", $ lr(|Delta f_1 \( x_1 \)|) lt.eq sigma_1 x_1^2 \, thin lr(|Delta f_2 \( x_1 \, dot(x)_2 \)|) lt.eq sigma_2 lr(|x_1 dot(x)_2|) \, $)

且

#eqn("5.20", $ lr(|frac(partial Delta f_1 \( x_1 \), partial x_1)|) lt.eq gamma_1 lr(|dot(x)_1|) \, thin lr(|frac(partial^2 Delta f_1 \( x_1 \), partial x_1^2)|) lt.eq gamma_2 lr(|dot.double(x)_1|) \, $)

其中 $sigma_i$ 和 $gamma_i \,$$i = 1 \, 2 $ 为某些非负标量。

根据 Duan (2021b) 中的推论 3.3，我们有 $L = 1 $ 且

#eqn("5.21", $ h \( x_1 \, x_2 \) & = [1 thin thin thin G_1] mat(delim: "[", frac(upright(d)^2, upright(d) t^2) (x_1^2 + Delta f_1 \( x_1 \)); Delta f_2 \( x_1 \, dot(x)_2 \))\
 & = [1 thin thin thin 1] mat(delim: "[", 2 dot(x)_1^2 + 2 x_1 dot.double(x)_1 + Delta dot.double(f)_1 \( x_1 \); Delta f_2 \( x_1 \, dot(x)_2 \))\
 & = 2 dot(x)_1^2 + 2 x_1 dot.double(x)_1 + Delta dot.double(f)_1 \( x_1 \) + Delta f_2 \( x_1 \, dot(x)_2 \) . $)

因此，可以推导出系统 (5.18) 的等效 FAS 模型，其中 $z = x_1$，如下所示：

#eqn("5.22", $ z^(\( 4 \)) = f (z^(\( 0 tilde.op 2 \))) + Delta f (z^(\( 0 tilde.op 3 \))) + u \, $)

其中

#eqn("5.23", $ f (z^(\( 0 tilde.op 2 \))) & = 2 dot(z)^2 + 2 z dot.double(z) \,\
Delta f (z^(\( 0 tilde.op 3 \))) & = Delta dot.double(f)_1 \( z \) + Delta f_2 \( z \, dot(x)_2 \)\
 & = Delta dot.double(f)_1 \( z \) + Delta f_2 (z \, (accent(z, ⃛) - 2 z dot(z) + Delta dot(f)_1 \( z \))) . $)

#eqn("5.24", $ f (z^(\( 0 tilde.op 2 \))) & = 2 dot(z)^2 + 2 z dot.double(z) \,\
Delta f (z^(\( 0 tilde.op 3 \))) & = Delta dot.double(f)_1 \( z \) + Delta f_2 \( z \, dot(x)_2 \)\
 & = Delta dot.double(f)_1 \( z \) + Delta f_2 (z \, (accent(z, ⃛) - 2 z dot(z) + Delta dot(f)_1 \( z \))) . $)

*命题 5.1* 系统 (5.22) 中的不确定性项满足

#eq0($ lr(|Delta f (z^(\( 0 tilde.op 3 \)))|) lt.eq rho (z^(\( 0 tilde.op 3 \))) \, $)

其中

#eq0($ rho (z^(\( 0 tilde.op 3 \))) = (gamma_1 lr(|dot(z)|) + gamma_2 dot(z)^2) lr(|dot.double(z)|) + sigma_2 lr(|z|) (lr(|accent(z, ⃛) - 2 z dot(z)|) + gamma_1 lr(|dot(z)|)^2) . $)

#eq0($ Delta dot.double(f)_1 \( z \) & = frac(upright(d), upright(d) t) (frac(partial Delta f_1 \( z \), partial z) dot(z))\
 & = frac(partial^2 Delta f_1 \( z \), partial z^2) dot(z)^2 + frac(partial Delta f_1 \( z \), partial z) dot.double(z) \, $)

利用 (5.20)，我们有

#eq0($ lr(|Delta dot.double(f)_1 \( z \)|) &  & lt.eq lr(|frac(partial^2 Delta f_1 \( z \), partial z^2)|) dot(z)^2 + lr(|frac(partial Delta f_1 \( z \), partial z)|) lr(|dot.double(z)|)\
 &  & lt.eq (gamma_1 lr(|dot(z)|) + gamma_2 dot(z)^2) lr(|dot.double(z)|) . $)

进一步利用 (5.19) 给出

#eq0($ &  & quad lr(|Delta f_2 (z \, (accent(z, ⃛) - 2 z dot(z) + Delta dot(f)_1 \( z \)))|)\
 &  & lt.eq sigma_2 lr(|z|) lr(|accent(z, ⃛) - 2 z dot(z) + frac(partial Delta f_1 \( z \), partial z) dot(z)|)\
 &  & lt.eq sigma_2 lr(|z|) (lr(|accent(z, ⃛) - 2 z dot(z)|) + lr(|frac(partial Delta f_1 \( z \), partial z)|) lr(|dot(z)|))\
 &  & lt.eq sigma_2 lr(|z|) (lr(|accent(z, ⃛) - 2 z dot(z)|) + gamma_1 lr(|dot(z)|)^2) . $)

最后，利用上述两个关系式以及定义 (5.24) 可得

#eq0($ lr(|Delta f (z^(\( 0 tilde.op 3 \)))|) &  & lt.eq lr(|Delta dot.double(f)_1 \( z \)|) + lr(|Delta f_2 (z \, (accent(z, ⃛) - 2 z dot(z) + Delta dot(f)_1 \( z \)))|)\
 &  & lt.eq (gamma_1 lr(|dot(z)|) + gamma_2 dot(z)^2) lr(|dot.double(z)|) + sigma_2 lr(|z|) (lr(|accent(z, ⃛) - 2 z dot(z)|) + gamma_1 lr(|dot(z)|)^2) . $)

因此结论成立。

利用上述命题中定义的函数 $rho (z^(\( 0 tilde.op 3 \)))$，我们可以为系统 (5.18)，或全驱系统 (5.22)–(5.24) 设计鲁棒镇定控制律

#eqn("5.25", $ cases(u = - (A_(0 tilde.op 3) z ""^((0 tilde.op 3)) + f \( z ""^((0 tilde.op 2)) \) + u^(*)), u^(*) = frac(1, 4 epsilon) rho^2 \( z^((0 tilde.op 3)) \) P_L^(upright(T)) \( A_(0 tilde.op 3) \) z^((0 tilde.op 3))) $)

其中 $A_(0 tilde.op 3)$ 的选取满足

#eqn("5.26", $ upright("Re") thin lambda_i (Phi (A_(0 tilde.op 3))) < - mu / 2 \, thin i = 1 \, 2 \, 3 \, 4 \, $)

$mu$ 和 $epsilon$ 是两个任意给定的正数。该控制器保证向量 $z^((0 tilde.op 3))$ 收敛到以下以原点为中心的椭球内：

#eq0($ Theta_(mu \, epsilon) \( 0 \) = {z^((0 tilde.op 3)) |(z^((0 tilde.op 3)))^(upright(T)) P z ""^((0 tilde.op 3)) lt.eq epsilon / mu} \, $)

其中 $P = P \( A_(0 tilde.op 3) \)$ 和 $P_L^(upright(T)) \( A_(0 tilde.op 3) \)$ 分别由 (5.6) 和 (5.8) 确定 $triangle.filled.small.l$

上述设计过程表明，基于单一全驱系统模型的设计甚至比所提出的高阶反步法更为简单，但应当指出，这两种方法需要关于非线性不确定性的不同先验知识。

== 5.2 自适应控制

=== 5.2.1 自适应镇定

考虑以下具有未知参数向量的全驱系统：

#eqn("5.27", $ x^((n)) = H^(upright(T)) \( x^((0 tilde.op n - 1)) \) theta + q \( x^((0 tilde.op n - 1)) \) + L \( x^((0 tilde.op n - 1)) \) u \, $)

其中 $x \,$$u in bb(R)^r$ 分别是状态向量和控制输入向量，$theta in bb(R)^m$ 是未知常向量，$q \( x^((0 tilde.op n - 1)) \) in bb(R)^r$ 是充分光滑的向量函数，$H \( x^((0 tilde.op n - 1)) \) in bb(R)^(m times r)$ 和 $L \( x^((0 tilde.op n - 1)) \) in bb(R)^(r times r)$ 是两个充分光滑的矩阵函数，且 $L \( x^((0 tilde.op n - 1)) \)$ 满足全驱假设 5.1。

上述全驱系统 (5.27) 表示了一类相当一般的“完全能控”系统模型，它既可以通过物理建模获得，也可以通过从其他类型模型转换得到 (Duan, 2020a, 2020b, 2021a, 2021b)。

为了建立具有未知参数的全驱系统 (5.27) 的控制律，我们需要以下准备工作。

当矩阵 $A_(0 tilde.op n - 1)$ 的选取使得矩阵 $Phi \( A_(0 tilde.op n - 1) \)$ 稳定时，由著名的李雅普诺夫定理可知，存在一个正定矩阵 $P \( A_(0 tilde.op n - 1) \)$ 满足

#eqn("5.28", $ Phi^(upright(T)) \( A_(0 tilde.op n - 1) \) P \( A_(0 tilde.op n - 1) \) + P \( A_(0 tilde.op n - 1) \) Phi \( A_(0 tilde.op n - 1) \) lt.eq - I_(n r) . $)

将 $P \( A_(0 tilde.op n - 1) \)$ 分块为

#eqn("5.29", $ P \( A_(0 tilde.op n - 1) \) = mat(delim: "[", P_1 thin, P_2, dots.h.c, P_n) \, thin P_i in bb(R)^(n r times r) . $)

同样，为方便起见，我们引入以下在本章中经常使用的记号：

#eqn("5.30", $ P_L \( A_(0 tilde.op n - 1) \) eq.delta P \( A_(0 tilde.op n - 1) \) mat(delim: "[", 0; I_r) = P_n . $)

关于具有未知参数的全驱系统 (5.27) 的控制，我们有以下定理。

*定理 5.3* 假设假设 5.1 成立。令 $A_i in bb(R)^(r times r) \, #h(0em) i = 0 \, 1 \, dots.h \, n - 1 $ 是一组矩阵，使得矩阵 $Phi \( A_(0 tilde.op n - 1) \)$ 稳定，且 $P_L \( A_(0 tilde.op n - 1) \)$ 由 (5.28)–(5.30) 给出。那么，对任意未知常向量 $theta in bb(R)^m$，存在自适应控制律

#eqn("5.31", $ cases(dot(hat(theta)) = H \( x^((0 tilde.op n - 1)) \) P_L^(upright(T)) \( A_(0 tilde.op n - 1) \) x^((0 tilde.op n - 1)), u = - L^(- 1) \( x^((0 tilde.op n - 1)) \) (A_(0 tilde.op n - 1) x^((0 tilde.op n - 1)) + u^(*)), u^(*) = H^(upright(T)) \( x^((0 tilde.op n - 1)) \) hat(theta) + q \( x^((0 tilde.op n - 1)) \)) $)

用于系统 (5.27)，使得闭环系统的状态满足

#li([1.], [#set par(first-line-indent: 0pt); $x^((0 tilde.op n - 1)) arrow.r 0 \, #h(0em) t arrow.r oo$；])
#v(0.2em)
#li([2.], [#set par(first-line-indent: 0pt); $∥theta - hat(theta)∥$ 有界。])
#v(0.2em)

上述结果的证明请参见附录 B。

=== 5.2.2 自适应跟踪

设 $x^(*) (t) in bb(R)^r$ 为待由 $x (t)$ 跟踪的参考信号，并令

#eq0($ z = x - x^(*) . $)

则

#eqn("5.32", $ z^((i)) = x^((i)) - (x^(*))^((i)) \, thin i = 0 \, 1 \, dots.h \, n \, $)

并且 $H (x^((0 tilde.op n - 1)))$、$q (x^((0 tilde.op n - 1)))$ 和 $L (x^((0 tilde.op n - 1)))$ 可以变换为关于 $z^((0 tilde.op n - 1))$ 和 $t$ 的函数，即，

#eqn("5.33", $ cases(H (x^((0 tilde.op n - 1))) = H (z^((0 tilde.op n - 1)) \, t), q (x^((0 tilde.op n - 1))) = q (z^((0 tilde.op n - 1)) \, t), L (x^((0 tilde.op n - 1))) = L (z^((0 tilde.op n - 1)) \, t) .) $)

因此系统 (5.27) 变为

#eqn("5.34", $ z^((n)) = H^(upright(T)) (z^((0 tilde.op n - 1)) \, t) theta + q (z^((0 tilde.op n - 1)) \, t) + L (z^((0 tilde.op n - 1)) \, t) u - (x^(*))^((n)) . $)

将定理 5.3 应用于上述系统，可得以下自适应镇定控制器

#eq0( $ cases(dot(hat(theta)) = H \( z^((0 tilde.op n - 1)) \, t \) P_L^(upright(T)) \( A_(0 tilde.op n - 1) \) z^((0 tilde.op n - 1)), u = - L^(- 1) (z^((0 tilde.op n - 1)) \, t) (A_(0 tilde.op n - 1) z^((0 tilde.op n - 1)) + u^(*)), u^(*) = H^(upright(T)) \( z^((0 tilde.op n - 1)) \, t \) hat(theta) + q \( z^((0 tilde.op n - 1)) \, t \) - (x^(*))^((n)) .) $)

再次利用 (5.32)–(5.33) 中的关系，得到原系统 (5.27) 的自适应跟踪控制律如下。

*定理 5.4* 假设系统 (5.27) 满足假设 5.1。令 $A_i in bb(R)^(r times r) \, #h(0em) i = 0 \, 1 \, dots.h \, n - 1 $ 是一组矩阵，使得 $Phi \( A_(0 tilde.op n - 1) \)$ 稳定，且 $P_L \( A_(0 tilde.op n - 1) \)$ 由 (5.28)–(5.30) 给出。那么，以下控制律

#eq0( $ cases(dot(hat(theta)) = H \( x^((0 tilde.op n - 1)) \) P_L^(upright(T)) \( A_(0 tilde.op n - 1) \) (x^((0 tilde.op n - 1)) - \( x^(*) \)^((0 tilde.op n - 1))), u = - L^(- 1) (x^((0 tilde.op n - 1))) (A_(0 tilde.op n - 1) x^((0 tilde.op n - 1)) + u^(*)), u^(*) = H^(upright(T)) \( x^((0 tilde.op n - 1)) \) hat(theta) + q \( x^((0 tilde.op n - 1)) \) + u_0 \( x^(*) \), u_0 \( x^(*) \) = - \( x^(*) \)^((n)) - A_(0 tilde.op n - 1) \( x^(*) \)^((0 tilde.op n - 1))) $)

当应用于系统 (5.27) 时，保证以下各项：

#li([1.], [#set par(first-line-indent: 0pt); $x^((0 tilde.op n - 1)) - (x^(*)) ""^((0 tilde.op n - 1)) arrow.r 0 \, #h(0em) t arrow.r oo$；])
#v(0.2em)
#li([2.], [#set par(first-line-indent: 0pt); $∥theta - hat(theta)∥$ 是有界的。])
#v(0.2em)

*注 5.5* 同样，所提方法可以推广到一些子全驱系统（Duan, 2021a）。实现这一点的一个自然思路是适当地选择一组初值和一个参考信号 $x^(*) \( t \)$，使得系统的解能够沿着“引导”信号 $L (x^((0 tilde.op n - 1)))$ 安全地绕过那些可能使矩阵 $x^(*) \( t \)$ 降秩的危险区域，从而保持控制器的有界性和可实现性。

=== 5.2.3 $P \( A_(0 tilde.op n - 1) \)$ 的求解

关于使 $A_(0 tilde.op n - 1)$ 稳定的矩阵 $Phi \( A_(0 tilde.op n - 1) \)$ 的求解，我们可以应用命题 1.1。

为满足该要求，只需选择一个对角元为负的对角矩阵 $F$。在期望复特征值的情形下，我们可以将如下块

#eqn("5.35", $ mat(delim: "[", - a, - b; b, - a) \, $)

作为对角块包含在 $a$ 中，其中 $b$ 和 $F .$ 是两个正标量。

进一步，为求解满足李雅普诺夫矩阵不等式 (5.28) 的矩阵 $P \( A_(0 tilde.op n - 1) \)$，只需考虑如下李雅普诺夫矩阵方程的解：

#eqn("5.36", $ Phi^(upright(T)) \( A_(0 tilde.op n - 1) \) P \( A_(0 tilde.op n - 1) \) + P \( A_(0 tilde.op n - 1) \) Phi \( A_(0 tilde.op n - 1) \) = - Q \, $)

其中 $Q in bb(R)^(n times n)$ 是任意正定矩阵。如果我们引入以下与方阵 $Phi in bb(R)^(n times n)$ 相关的记号：

#eq0($ det (s I + Phi) &  & eq.delta sum_(i = 0)^n c_i^Phi s^i \,\
upright("adj") (s I + Phi^(upright(T))) &  & eq.delta sum_(i = 0)^(n - 1) C_i^Phi s^i \, $)

那么由引理 4.3 [另见 Duan (2015, p. 356)] 可知，李雅普诺夫方程 (5.36) 的唯一解 $P \( A_(0 tilde.op n - 1) \)$ 由下式给出

#eqn("5.37", $ P = - sum_(i = 0)^(n - 1) C_i^Phi Q P_0^(- 1) Phi^i \, $)

其中

#eqn("5.38", $ P_0 = sum_(i = 0)^n c_i^Phi Phi^i . $)

显然，在 $F $ 的选择中存在相当多的自由度；另一方面，我们还有参数矩阵 $Z $，它提供 $r^2 n$ 个自由度。所有这些自由度都可以进一步用于实现系统的附加性能。

=== 5.2.4 示例

所提出的自适应全驱系统方法在一些实际系统中的应用将在别处研究。在本节中，我们仅考虑一个简单的示例（Kokotovic & Arcak, 2001, p. 649），它最初由 Kokotovic and Kanellakopoulos (1990) 提出：

#eqn("5.39", $ cases(dot(x)_1 = theta x_1^2 + x_2, dot(x)_2 = x_3, dot(x)_3 = u) $)

其中所有变量均为标量，$theta$ 是一个未知参数，其真值为 $0.8$。根据 Kokotovic and Arcak (2001, p. 649)，在“基准问题”中遇到了真正的困难。全局镇定和收敛最终由 Kanellakopoulos et al. (1991) 的第一个过参数化版本的自适应反步法实现，该方法还采用了 Feuer and Morse (1978) 的非线性阻尼。Jiang and Praly (1991) 将过参数化减少了一半，而 Krstic et al. (1992) 的调谐函数方法则完全消除了它。

FAS 模型与控制器 为推导系统的 FAS 模型，让我们重复 Duan (2021b) 中的过程。令 $z = x_1 .$ 然后，利用 (5.39)，可得

#eq0($ dot(z) & = dot(x)_1 = theta x_1^2 + x_2 = theta z^2 + x_2 \,\
dot.double(z) & = 2 theta z dot(z) + dot(x)_2 = 2 theta z dot(z) + x_3 \,\
accent(z, ⃛) & = 2 theta z dot.double(z) + 2 theta dot(z)^2 + dot(x)_3 = 2 theta z dot.double(z) + 2 theta dot(z)^2 + u . $)

因此，系统 (5.39) 等价于以下三阶 FAS：

#eqn("5.40", $ accent(z, ⃛) = 2 (dot(z)^2 + z dot.double(z)) theta + u \, $)

而系统 (5.39) 的原始状态由变换给出

#eqn("5.41", $ cases(x_1 = z, x_2 = dot(z) - theta z^2, x_3 = dot.double(z) - 2 theta z dot(z) .) $)

对应于 (5.27) 的形式，我们有

#eq0( $ cases(H (z^(\( 0 tilde.op 2 \))) = 2 (dot(z)^2 + z dot.double(z)), q (z^(\( 0 tilde.op 2 \))) = 0, L (z^(\( 0 tilde.op 2 \))) = 1) $)

因此，由定理 5.3，系统 (5.40) 的自适应镇定控制器为

#eqn("5.42", $ cases(dot(hat(theta)) = 2 (dot(z)^2 + z dot.double(z)) P_L^(upright(T)) (A_(0 tilde.op 2)) z^(\( 0 tilde.op 2 \)), u = - A_(0 tilde.op 2) z^(\( 0 tilde.op 2 \)) - 2 (dot(z)^2 + z dot.double(z)) hat(theta) .) $)

$A_(0 tilde.op 2)$ 和 $P_L (A_(0 tilde.op 2))$ 的求解

选择

#eqn("5.43", $ F = mat(delim: "[", - a, - b, 0; b, - a, 0; 0, 0, - c) \, $)

其中 $a \, b$ 和 $c$ 是三个正标量。显然，矩阵 $F$ 的特征值为 $- a plus.minus upright(j) b$ 和 $- c .$ 进一步选择

#eq0($ Z = mat(delim: "[", 1 thin, 1 thin, 1) \, $)

#eqn("5.44", $ V = mat(delim: "[", Z; Z F; Z F^2) = mat(delim: "[", 1, 1, 1; - a + b, - a - b, - c; a^2 - 2 a b - b^2, a^2 + 2 a b - b^2, c^2) \, $)

以及

#eqn("5.45", $ A_(0 tilde.op 2) = - Z F^3 V^(- 1) = mat(delim: "[", a_0, a_1, a_2) \, $)

其中

#eqn("5.46", $ cases(a_0 = c \( a^2 + b^2 \), a_1 = a^2 + b^2 + 2 a c, a_2 = 2 a + c .) $)

因此，利用上述得到的矩阵 $A_(0 tilde.op 2) $，以下矩阵

#eq0($ Phi \( A_(0 tilde.op 2) \) = V F V^(- 1) $)

也具有特征值 $- a plus.minus upright(j) b$ 和 $- c .$

特别地，选择

#eq0($ a = b = c = 1 \, $)

我们有

#eqn("5.47", $ V = mat(delim: "[", thin 1, thin 1, thin 1; thin 0, - 2, - 1; - 2, thin 2, thin 1) \, $)

以及

#eqn("5.48", $ A_(0 tilde.op 2) = mat(delim: "[", 2 thin, 4 thin, 3) . $)

因此我们可以得到

#eq0($ det \( s I + Phi \) & = s^3 - 3 s^2 + 4 s - 2 \,\
upright("adj") \( s I + Phi^(upright(T)) \) & = mat(delim: "[", s^2 - 3 s + 4, - 2, 2 s; - s + 3, s^2 - 3 s, 4 s - 2; 1, - s, s^2) . $)

这些产生

#eq0($ c_0^Phi = - 2 \, thin c_1^Phi = 4 \, thin c_2^Phi = - 3 \, thin c_3^Phi = 1 \, $)

以及

#eq0($ C_0^Phi = mat(delim: "[", 4, - 2, 0; 3, 0, - 2; 1, 0, 0) \, thin C_1^Phi = mat(delim: "[", - 3, 0, 2; - 1, - 3, 4; 0, - 1, 0) \, thin C_2^Phi = I_3 . $)

因此，我们进一步得到

#eq0($ P_0 = mat(delim: "[", - 4, 0, - 6; 12, 20, 18; - 36, - 60, - 34) \, $)

并且

#eq0($ P (A_(0 tilde.op 2)) = 1 / 40 mat(delim: "[", 78 thin, 56 thin, 10; 56 thin, 99 thin, 19; 10 thin, 19 thin, 13) \, $)

因此

#eq0($ P_L^(upright(T)) (A_(0 tilde.op 2)) = 1 / 40 mat(delim: "[", 10 thin, 19 thin, 13) . $)

仿真结果 基于上述得到的 $A_(0 tilde.op 2)$ 和 $P_L^(upright(T)) (A_(0 tilde.op 2))$，系统的自适应控制器最终可得到为

#eq0( $ cases(dot(hat(theta)) = 1 / 20 (dot(z)^2 + z dot.double(z)) (10 z + 19 dot(z) + 13 dot.double(z)), u = - (2 z + 4 dot(z) + 3 dot.double(z)) - 2 (dot(z)^2 + z dot.double(z)) hat(theta) .) $)

在仿真中，考虑两组初始值：

情形 A $hat(theta) \( 0 \) = - 1.0 $ 和

#eq0($ z \( 0 \) = 3.0 \, dot(z) \( 0 \) = 1.0 \, dot.double(z) \( 0 \) = 2.0 \, $)

其对应于

#eq0($ x_1 \( 0 \) = 3.0 \, x_2 \( 0 \) = - 6.2 \, x_3 \( 0 \) = - 2.8 . $)

情形 B $hat(theta) \( 0 \) = 1.5 $ 和

#eq0($ z \( 0 \) = 3.5 \, dot(z) \( 0 \) = - 0.5 \, dot.double(z) \( 0 \) = - 1.0 \, $)

其对应于

#fig("figures/fig_5_1.svg", [图 5.1　情形 A 的仿真结果])

#fig("figures/fig_5_2.svg", [图 5.2　情形 B 的仿真结果])

#eq0($ x_1 \( 0 \) = 3.5 \, x_2 \( 0 \) = - 10.3 \, x_3 \( 0 \) = 1.8 . $)

仿真结果如图 5.1 和图 5.2 所示。

从仿真结果可以观察到：

#li([1.], [#set par(first-line-indent: 0pt); 该非线性系统的响应形式与线性系统的响应形式有很大不同；并且])
#v(0.2em)
#li([2.], [#set par(first-line-indent: 0pt); 系统的响应更强烈地依赖于初始值。])
#v(0.2em)

== 5.3 鲁棒自适应控制

鲁棒控制和自适应控制都是系统与控制领域中非常重要的问题。在许多工程问题中，我们经常遇到同时具有非线性不确定性和参数不确定性的系统，这便引出了鲁棒自适应控制问题 (Tao, 2014)。值得指出的是，鲁棒自适应控制并非鲁棒控制与自适应控制的简单叠加，而是一个更具挑战性、值得广泛研究的课题。

=== 5.3.1 鲁棒自适应镇定

FAS 模型与预备知识 本节考虑以下不确定性 FAS 的控制：

#eqn("5.49", $ x^((n)) = f \( x^((0 tilde.op n - 1)) \) + Delta f \( x^((0 tilde.op n - 1)) \) + H^(upright(T)) \( x^((0 tilde.op n - 1)) \) theta + L \( x^((0 tilde.op n - 1)) \) u \, $)

其中 $x in bb(R)^r$ 和 $u in bb(R)^r$ 分别为状态向量和控制输入向量，$f \( x^((0 tilde.op n - 1)) \) in bb(R)^r$ 是连续向量函数，$H \( x^((0 tilde.op n - 1)) \) in bb(R)^(m times r)$ 和 $L \( x^((0 tilde.op n - 1)) \) in bb(R)^(r times r)$ 是两个连续矩阵函数，且 $L \( x^((0 tilde.op n - 1)) \)$ 满足全驱假设 5.1。此外，$Delta f (x^((0 tilde.op n - 1))) in bb(R)^r$ 是系统的不确定性非线性，满足假设 5.2。此外，$theta = theta (t) in bb(R)^m$ 是未知时变参数向量，具有预估计 $theta_0 = theta_0 (t) in bb(R)^m$，并满足

*假设 5.3* 对于两个非负实数 $delta_0$ 和 $delta_1$，有

#eq0($ ∥theta (t) - theta_0 (t)∥ lt.eq delta_0 \, #h(0em) ∥dot(theta) (t) - dot(theta)_0 (t)∥ lt.eq delta_1 \, #h(0em) forall t gt.eq 0 . $)

*注 5.6* 上述 FAS 模型 (5.49) 由于全驱假设 5.1，可能容易被误认为只代表极小一部分系统。事实上，许多处于状态空间形式的系统都可以转换为 FAS [见 Duan (2020a, 2020b, 2021a, 2021b)]。此外，许多实际系统也可以建模为 FAS。事实上，大多数物理系统都由某些物理定律支配，例如牛顿定律、拉格朗日方程、线动量与角动量定理、基尔霍夫电流与电压定律。当使用这些物理定律进行建模时，最初得到的是一系列二阶子系统。

从这个阶段出发，我们一方面可以通过变量扩展进一步得到状态空间模型，另一方面可以通过变量消去得到 FAS 模型。还应注意，许多物理 FAS 是存在的，它们在建模阶段就已经是二阶 FAS 的形式。

*注 5.7* 假设 5.2 以及针对第 5.3.3 节中常值未知参数向量情形所施加的假设5.4，都是非常常见的假设。进一步研究可以考虑非线性具有某些结构性质的情形。理论上，假设 5.3 也相当一般，并允许参数 $theta (t)$ 趋于无穷。然而，显然当 $delta_0$ 及其预估计 $delta_1$ 关于 $theta (t)$ 均一致有界时，上述假设 5.3 对某些 $theta_0 (t)$ 和 $t in lr([0 \, oo))$ 成立。

技术引理 为控制上述 FAS (5.49)，我们需要一些预备结果。

首先，令 $hat(theta)$ 为 $theta$ 的估计，并定义

#eqn("5.50", $ cases(tilde(theta) = theta - hat(theta), tilde(theta)_(e 0) = hat(theta) - theta_0, tilde(theta)_(r 0) = theta - theta_0) $)

则有如下引理。

*引理 5.4* 假设假设 5.3 满足，则对于 (5.50) 中定义的变量，以下关系成立：

#li([1.], [#set par(first-line-indent: 0pt); $tilde(theta) = tilde(theta)_(r 0) - tilde(theta)_(e 0) \;$])
#v(0.2em)
#li([2.], [#set par(first-line-indent: 0pt); $tilde(theta)_(r 0)^(upright(T)) tilde(theta) lt.eq 1 / 2 (delta_0^2 + ∥tilde(theta)∥^2) \;$])
#v(0.2em)
#li([3.], [#set par(first-line-indent: 0pt); $dot(tilde(theta))_(r 0)^(upright(T)) tilde(theta) lt.eq 1 / 2 (delta_1^2 + ∥tilde(theta)∥^2) .$])
#v(0.2em)

*证明* 第一个结论容易验证。根据假设 5.3，我们有

#eq0($ tilde(theta)_(r 0)^(upright(T)) tilde(theta) &  & lt.eq ∥tilde(theta)_(r 0)∥ ∥tilde(theta)∥\
 &  & lt.eq 1 / 2 (∥tilde(theta)_(r 0)∥^2 + ∥tilde(theta)∥^2)\
 &  & lt.eq 1 / 2 (delta_0^2 + ∥tilde(theta)∥^2) \,\
dot(tilde(theta))_(r 0)^(upright(T)) tilde(theta) &  & lt.eq ∥dot(tilde(theta))_(r 0)∥ ∥tilde(theta)∥\
 &  & lt.eq 1 / 2 (∥dot(tilde(theta))_(r 0)∥^2 + ∥tilde(theta)∥^2)\
 &  & lt.eq 1 / 2 (delta_1^2 + ∥tilde(theta)∥^2) . $)

因此第二个和第三个结论也成立。

其次，如果对任意 $mu > 0$，存在一组矩阵 $A_i in bb(R)^(r times r) \,$$i = 0 \, 1$$\, dots.h \,$$n - 1 $ 满足以下条件

#eqn("5.51", $ upright("Re") thin lambda_i (Phi (A_(0 tilde.op n - 1))) < - mu / 2 \, thin i = 1 \, 2 \, dots.h \, n r . $)

则根据引理 5.1 和 5.2，对任意 $mu > 0$，存在一个正定矩阵 $P (A_(0 tilde.op n - 1))$ 满足

#eqn("5.52", $ Phi^(upright(T)) \( A_(0 tilde.op n - 1) \) P \( A_(0 tilde.op n - 1) \) + P \( A_(0 tilde.op n - 1) \) Phi \( A_(0 tilde.op n - 1) \) lt.eq - mu P \( A_(0 tilde.op n - 1) \) . $)

如前面两节所做的那样，我们可以定义矩阵 $P_L \( A_(0 tilde.op n - 1) \) $，它将在以下各节中经常使用。

*注 5.8* 在以下讨论中，在不引起混淆的情况下，我们经常省略一些自变量，例如，$P \( A_(0 tilde.op n - 1) \)$ 和 $P_L \( A_(0 tilde.op n - 1) \)$ 分别记为 $P$ 和 $P_L$；$H \( x^((0 tilde.op n - 1)) \)$ 和 $L \( x^((0 tilde.op n - 1)) \)$ 分别记为 $H$ 和 $L$。

镇定控制器 对于同时具有不确定非线性和未知参数的 FAS (5.49)，设计如下鲁棒自适应镇定控制律：

#eqn("5.53", $ u = - L^(- 1) \( x^((0 tilde.op n - 1)) \) (u_0 + u_r + u_a) \, $)

其中

#eqn("5.54", $ u_0 = A_(0 tilde.op n - 1) x^((0 tilde.op n - 1)) + f \( x^((0 tilde.op n - 1)) \) $)

是基本部分，其目的是抵消系统中的已知非线性项 $f \( x^((0 tilde.op n - 1)) \)$ 并将线性项 $A_(0 tilde.op n - 1) x^((0 tilde.op n - 1))$ 配置到闭环系统中；而

#eqn("5.55", $ u_r = frac(1, 4 epsilon) rho^2 \( x^((0 tilde.op n - 1)) \) P_L^(upright(T)) \( A_(0 tilde.op n - 1) \) x^((0 tilde.op n - 1)) \, $)

其中 $epsilon$ 为任意选定的正实数，是鲁棒性部分，其作用是克服不确定非线性 $Delta f \( x^((0 tilde.op n - 1)) \)$ 的影响；而

#eqn("5.56", $ cases(dot(hat(theta)) = H \( x^((0 tilde.op n - 1)) \) P_L^(upright(T)) \( A_(0 tilde.op n - 1) \) x^((0 tilde.op n - 1)) - (mu + 1) (hat(theta) - theta_0) + dot(theta)_0, u_a = H^(upright(T)) \( x^((0 tilde.op n - 1)) \) hat(theta)) $)

是自适应部分，其目的是在线估计参数并根据估计结果相应地调整控制输入。

控制器三个部分的一个共同方面是它们都是状态 $x^((0 tilde.op n - 1))$ 的静态或动态反馈。它们的表达式实际上由李雅普诺夫稳定性理论确定，如下述结果的证明所示，该结果揭示了上述控制器对 FAS (5.49) 的能力。

*定理 5.5* 假设 FAS (5.49) 连同未知参数向量 $theta_0$ 的预估计 $theta $ 满足假设 5.1、5.2 和 5.3。令 $mu$ 和 $epsilon$ 为两个任意选择的非负实数，且 $A_i in bb(R)^(r times r) \, thin i = 0 \, 1 \, dots.h \, n - 1 $ 为一组满足 (5.51) 的矩阵。则系统 (5.49) 的控制律 (5.53)–(5.56) 保证闭环系统的状态 $x^((0 tilde.op n - 1))$ 和参数估计误差 $tilde(theta)$ 收敛到以下椭球：

#eq0($ Theta_((mu \, epsilon \, delta)) \( 0 \) = {mat(delim: "[", x^((0 tilde.op n - 1)); quad tilde(theta))| ∥x^((0 tilde.op n - 1))∥_P^2 + ∥tilde(theta)∥^2 lt.eq 2 frac(epsilon + delta, mu)} \, $)

其中

#eqn("5.57", $ delta = 1 / 2 (delta_1^2 + (mu + 1) delta_0^2) . $)

上述结果的证明请参见附录 B。

在 $n = 1$ 的情形下，系统 (5.49) 变为

#eqn("5.58", $ dot(x) = f \( x \) + Delta f \( x \) + H^(upright(T)) \( x \) theta + L \( x \) u \, $)

相应的鲁棒自适应控制律变为

#eqn("5.59", $ cases(dot(hat(theta)) = H \( x \) P_L^(upright(T)) \( A \) x - (mu + 1) (hat(theta) - theta_0) + dot(theta)_0, u = L^(- 1) \( x \) (- A x - f \( x \) - frac(1, 4 epsilon) rho^2 \( x \) P_L^(upright(T)) \( A \) x - H^(upright(T)) \( x \) hat(theta)) .) $)

在这种情况下，状态 $x$ 和参数估计误差 $tilde(theta)$ 最终收敛到以下椭球：

#eq0($ Theta_((mu \, epsilon \, delta)) \( 0 \) = {mat(delim: "[", x; tilde(theta)) |x^(upright(T)) P \( A \) x + tilde(theta)^(upright(T)) tilde(theta) lt.eq 2 frac(epsilon + delta, mu)} . $)

=== 5.3.2 鲁棒自适应跟踪

令 $x^(*) (t) in bb(R)^r$ 为待由 $x (t)$ 跟踪的充分光滑参考信号，并令

#eq0($ tilde(x) = x - x^(*) \, $)

则有

#eqn("5.60", $ tilde(x) ""^((i)) = x^((i)) - (x^(*))^((i)) \, thin i = 0 \, 1 \, dots.h \, n \, $)

且 FAS (5.49) 中的函数均可转化为关于 $tilde(x) ""^((0 tilde.op n - 1))$ 和 $t$ 的函数，即

#eqn("5.61", $ cases(f (x^((0 tilde.op n - 1))) = f (tilde(x) ""^((0 tilde.op n - 1)) \, t) quad, Delta f (x^((0 tilde.op n - 1))) = Delta f (tilde(x) ""^((0 tilde.op n - 1)) \, t) quad, rho (x^((0 tilde.op n - 1))) = rho (tilde(x) ""^((0 tilde.op n - 1)) \, t) quad, H (x^((0 tilde.op n - 1))) = H (tilde(x) ""^((0 tilde.op n - 1)) \, t) quad, L (x^((0 tilde.op n - 1))) = L (tilde(x) ""^((0 tilde.op n - 1)) \, t) .) $)

于是 FAS (5.49) 变为

#eqn("5.62", $ tilde(x) ""^((n)) & = f (tilde(x) ""^((0 tilde.op n - 1)) \, t) + Delta f (tilde(x) ""^((0 tilde.op n - 1)) \, t)\
 &  & + H^(upright("T")) (tilde(x) ""^((0 tilde.op n - 1)) \, t) theta + L (tilde(x) ""^((0 tilde.op n - 1)) \, t) u - (x^(*))^((n)) . $)

将定理 5.5 应用于上述系统，得到以下鲁棒自适应控制律：

#eqn("5.63", $ u = - L^(- 1) \( tilde(x) ""^((0 tilde.op n - 1)) \, t \) (u_0 + u_r + u_a) \, $)

其中

#eqn("5.64", $ u_0 = A_(0 tilde.op n - 1) tilde(x)^((0 tilde.op n - 1)) + f \( tilde(x) ""^((0 tilde.op n - 1)) \, t \) - (x^(*))^(\( n \)) \, $)

#eqn("5.65", $ u_r = frac(1, 4 epsilon) rho^2 \( tilde(x) ""^((0 tilde.op n - 1)) \, t \) P_L^(upright("T")) \( A_(0 tilde.op n - 1) \) tilde(x) ""^((0 tilde.op n - 1)) \, $)

#eqn("5.66", $ cases(dot(hat(theta)) = H \( tilde(x) ""^((0 tilde.op n - 1)) \, t \) P_L^(upright("T")) \( A_(0 tilde.op n - 1) \) tilde(x) ""^((0 tilde.op n - 1)) quad, #h(2em) - (mu + 1) (hat(theta) - theta_0) + dot(theta)_0 quad, u_a = H^(upright("T")) \( tilde(x) ""^((0 tilde.op n - 1)) \, t \) hat(theta) .) $)

将 (5.60)–(5.61) 中的关系代回 (5.63)–(5.66)，得到原 FAS (5.49) 的以下鲁棒自适应跟踪控制律：

#eqn("5.67", $ u = - L^(- 1) \( x^((0 tilde.op n - 1)) \) (hat(u)_0 + hat(u)_r + hat(u)_a) \, $)

其中

#eqn("5.68", $ cases(hat(u)_0 = A_(0 tilde.op n - 1) (x - x^(*))^((0 tilde.op n - 1)) + f \( x^((0 tilde.op n - 1)) \) - \( x^(*) \)^(\( n \)), hat(u)_r = frac(1, 4 epsilon) rho^2 \( x^((0 tilde.op n - 1)) \) P_L^(upright("T")) \( A_(0 tilde.op n - 1) \) (x - x^(*))^((0 tilde.op n - 1)), hat(u)_a = H^(upright("T")) \( x^((0 tilde.op n - 1)) \) hat(theta)) $)

$hat(theta)$ 由以下调节律给出：

#eqn("5.69", $ dot(hat(theta)) = H \( x^((0 tilde.op n - 1)) \) P_L^(upright("T")) \( A_(0 tilde.op n - 1) \) (x - x^(*))^((0 tilde.op n - 1)) quad\
#h(2em) - (mu + 1) (hat(theta) - theta_0) + dot(theta)_0 . $)

*定理 5.6* 假设 FAS (5.49) 连同未知参数向量 $theta_0$ 的预估计 $theta $ 满足假设 5.1–5.3。令 $mu$ 和 $epsilon$ 为两个任意选择的正实数，且 $A_i in bb(R)^(r times r) \, thin i = 0 \, 1 \, dots.h \, n - 1 $ 为一组满足 (5.51) 的矩阵。则不确定系统 (5.49) 的控制律 (5.67)–(5.69) 保证跟踪误差 $tilde(x) = x - x^(*)$ 和参数估计误差 $tilde(theta)$ 收敛到以下椭球：

#eq0($ &  & Theta_((mu \, epsilon \, delta)) (mat(delim: "[", tilde(x) ""^((0 tilde.op n - 1)); tilde(theta)))\
 & = {mat(delim: "[", tilde(x) ""^((0 tilde.op n - 1)); tilde(theta)) |∥tilde(x) ""^((0 tilde.op n - 1))∥_P^2 + ∥tilde(theta)∥^2 lt.eq 2 frac(epsilon + delta, mu)} . $)

为结束本节，我们进一步给出一些相关注记。

*注 5.9* 显然，椭球 $Theta_((mu \, epsilon \, delta)) (0)$ 和 $Theta_((mu \, epsilon \, delta)) ((tilde(x)^(*))^((0 tilde.op n - 1)))$ 的半径可以通过三种方式综合调节：第一是增大线性部分的稳定阈值 $mu$；第二是减小 $epsilon$ 的值，或等价地，增大控制量；第三是通过提高参数向量的预估计精度来减小 $delta_0$ 和 $delta_1$ 的值。前两个方面可以任意调节，但第三个方面不能。由于所提出的方法依赖于参数 $theta_0$ 的预估计 $theta$，在缺乏先验信息的情况下，很难获得具有很小值的 $delta_0$ 和 $delta_1$。这导致椭球 $Theta_((mu \, epsilon \, delta)) (0)$ 和 $Theta_((mu \, epsilon \, delta)) ((tilde(x)^(*))^((0 tilde.op n - 1)))$ 的半径不能任意小。

*注 5.10* 当未知时变参数 $theta$ 不存在时，有 $delta = 0$，并且控制律 $u_a$ 和 $hat(u)_a$ 的自适应部分消失。在这种情况下，本节的结果退化为 Duan (2021a) 中的结果。此时，通过增大稳定阈值 $mu$ 和增大控制量（等价地，减小 $epsilon$ 的值），最终椭球的半径可以按期望任意小。换言之，信号跟踪的期望精度可以得到保证。然而，当系统中存在未知时变参数时，情况变得复杂。

=== 5.3.3 进一步讨论

$theta$ 为常值的情形 当 FAS (5.49) 中的未知参数 $theta$ 为常值时，其预估计自然取为常值。于是，有 $dot(theta) = dot(theta)_0 = 0$，$delta_1 = 0$，并且

#eqn("5.70", $ delta_0 & = ∥theta - theta_0∥ \,\
delta & = 1 / 2 (mu + 1) delta_0^2 . $)

#eqn("5.71", $ delta_0 & = ∥theta - theta_0∥ \,\
delta & = 1 / 2 (mu + 1) delta_0^2 . $)

在这种情况下，系统的鲁棒自适应控制律由 (5.67)–(5.68) 以及如下参数调节律给出：

#eqn("5.72", $ dot(hat(theta)) = H \( x^((0 tilde.op n - 1)) \) P_L^(upright(T)) \( A_(0 tilde.op n - 1) \) (x - x^(*))^((0 tilde.op n - 1)) - (mu + 1) (hat(theta) - theta_0) \, $)

并且最终相关椭球的半径为

#eqn("5.73", $ r_(\( epsilon \, mu \, delta_0 \)) = frac(2 epsilon + (mu + 1) delta_0^2, mu) . $)

考虑到参数自适应律 (5.72) 以及状态最终收敛到的椭球半径都与参数 $theta_0$ 的预估计 $theta$ 有关，找到具有更高精度的 $theta_0$（更小的 $delta_0$）非常重要。在没有良好先验信息的情况下，参数向量 $theta_0$ 只能通过猜测选取，$delta_0$ 的值最终可能非常大，从而导致一个具有大半径的吸引椭球。

在本节中，让我们将假设 5.2 替换为

*假设 5.4* 存在非负连续标量函数 $rho \( x^((0 tilde.op n - 1)) \) $，使得

#eq0($ ∥Delta f \( x^((0 tilde.op n - 1)) \)∥ lt.eq rho \( x^((0 tilde.op n - 1)) \) ∥P_L^(upright(T)) x^((0 tilde.op n - 1))∥ . $)

在假设 5.1 和上述假设 5.4 下，我们将针对常数 $theta$ 的情形给出一种修改的自适应方案，该方案具有以下两个优点：

#li([1.], [#set par(first-line-indent: 0pt); 该自适应方案不依赖于参数 $theta \;$ 的先验估计])
#v(0.2em)
#li([2.], [#set par(first-line-indent: 0pt); 鲁棒自适应控制器保证状态 $x^((0 tilde.op n - 1))$ 收敛到零。])
#v(0.2em)

在参数向量 $theta$ 为常数的情形下，我们的鲁棒自适应控制器的修改包括以下两个方面：

#li([•], [#set par(first-line-indent: 0pt); 将鲁棒自适应控制器 (5.53)–(5.56) 中的鲁棒部分替换为 #parbreak #eqn("5.74", $ u_r = 1 / epsilon rho \( x^((0 tilde.op n - 1)) \) P_L^(upright(T)) \( A_(0 tilde.op n - 1) \) x^((0 tilde.op n - 1)) \, $) #parbreak 其中 $epsilon$ 是任意选定的不大于 1 的正实数，并且])
#v(0.2em)
#li([•], [#set par(first-line-indent: 0pt); 将鲁棒自适应控制器 (5.53)–(5.56) 中的自适应部分替换为以下内容： #parbreak #eqn("5.75", $ cases(dot(hat(theta)) = H \( x^((0 tilde.op n - 1)) \) P_L^(upright(T)) \( A_(0 tilde.op n - 1) \) x^((0 tilde.op n - 1)), u_a = H^(upright(T)) \( x^((0 tilde.op n - 1)) \) hat(theta) .) $)])
#v(0.2em)

因此，我们得到以下定理。

*定理 5.7* 假设 FAS (5.49) 满足假设 5.1 和 5.4，且参数向量 $theta$ 为常数。令 $mu$ 和 $epsilon$ 为两个选定的正实数，其中 $epsilon lt.eq 1 $，且 $A_i in bb(R)^(r times r) \, thin i = 0 \, 1 \, dots.h \, n - 1 $ 为一组满足 (5.51) 的矩阵。那么，由 (5.53)–(5.54) 和 (5.74)–(5.75) 给出的控制律，对于系统 (5.49)，保证

#li([•], [#set par(first-line-indent: 0pt); $lim_(t arrow.r oo) ∥x^((0 tilde.op n - 1))∥ = 0 italic(";")$])
#v(0.2em)
#li([•], [#set par(first-line-indent: 0pt); $∥tilde(theta)∥$ 有界。])
#v(0.2em)

上述结果的证明请参见附录 B。

在要求状态 $x (t)$ 跟踪给定信号 $x^(*) (t)$ 的情形下，系统的鲁棒自适应跟踪控制律变为

#eqn("5.76", $ u = - L^(- 1) \( x^((0 tilde.op n - 1)) \) (u^frown_0 + u^frown_r + u^frown_a) \, $)

其中

#eqn("5.77", $ cases(u^frown_0 = A_(0 tilde.op n - 1) (x - x^(*))^((0 tilde.op n - 1)) + f \( x^((0 tilde.op n - 1)) \) - \( x^(*) \)^(\( n \)), u^frown_r = 1 / epsilon rho \( x^((0 tilde.op n - 1)) \) P_L^(upright(T)) \( A_(0 tilde.op n - 1) \) (x - x^(*))^((0 tilde.op n - 1)), u^frown_a = H^(upright(T)) \( x^((0 tilde.op n - 1)) \) hat(theta)) $)

且 $hat(theta)$ 由自适应律给出

#eqn("5.78", $ dot(hat(theta)) = H \( x^((0 tilde.op n - 1)) \) P_L^(upright(T)) \( A_(0 tilde.op n - 1) \) (x - x^(*))^((0 tilde.op n - 1)) . $)

当该鲁棒自适应控制律应用于 FAS (5.49) 时，$| | tilde(theta) | |$ 保证有界，且

#eqn("5.79", $ lim_(t arrow.r oo) ∥(x - x^(*))^((0 tilde.op n - 1))∥ = 0 . $)

因此，在这种情况下可以实现系统状态向量对参考信号的渐近跟踪。在 $Delta f \( x^((0 tilde.op n - 1)) \) = 0 $ 的特殊情形下，该结果退化为 Duan (2021d) 中给出的结果。进一步注记

*注 5.11* 本节的工作再次证实了 Duan (2020a) 中所述的线性主导设计思想，即通过首先消除系统中的已知非线性、然后适当地设计闭环中的线性部分，来克服不确定性和未知参数的影响。本章提出的鲁棒自适应镇定控制律的线性主导部分 $A_i in bb(R)^(r times r) \, #h(0em) i = 0 \, 1 \, dots.h \, n - 1$，或 $Phi (A_(0 tilde.op n - 1))$，仍可通过 Duan (2020a) 中的参数化设计方法求解。具体而言，我们可以直接使用命题 1.1。

*注 5.12* 具有时变未知参数的非线性系统的自适应控制一直是系统与控制领域中的一个难点问题。第 5.3.1 节的结果表明，尽管系统中存在不确定非线性项和时变未知参数，我们仍能获得保证闭环系统稳定性（有界性）的控制律。然而，由于未知参数的时变特性，渐近稳定性一般是无法实现的。

*注 5.13* 与此同时还可以看出，第 5.3.2 节所考虑的跟踪问题的解不是在渐近意义下的，所建立的控制律可能无法保证较高的跟踪精度。所提控制律所能实现的是确保系统的实际运行状态不会过度偏离期望状态。这类跟踪要求有大量实际背景，例如远程导弹的中段制导、空间目标的监视与跟踪等。这些应用的一个共同特点是，在需要采取进一步“行动”之前，保持系统以较低能量运行，同时维持可承受且可控的性能。

*注 5.14* 在未知参数时变的情况下，一般来说，实现渐近跟踪或任意精度跟踪是非常困难的。为了提高跟踪精度，建议基于理论和技术分析、数值实验以及人的经验，尽可能多地获取关于未知参数的先验信息。关于未知参数的丰富先验信息使我们能够给出更小的 $delta_0$ 和 $delta_1$，从而提高跟踪精度。毕竟，没有必要争论参数估计是否实现，而只需将所提出的控制器视为一个动态补偿器。结论是，在该动态补偿器下实现了系统全局有界意义下的镇定。

*注 5.15* 干扰抑制或补偿一直是控制系统设计中的一个重要问题。本节 FAS 模型 (5.49) 中的未知参数 $theta$ 也可以视为一个未知干扰向量。干扰项 $H^(upright(T)) theta$ 表示系统的一种结构扰动。从这个角度看，本节的工作也可以视为具有结构扰动的系统的鲁棒控制。特别地，在干扰补偿理论中，常值干扰是一个重要情形并被广泛接受。当参数向量 $theta$ 为常值时，本节的工作也可以视为利用干扰估计器进行干扰补偿的鲁棒控制。

*注 5.16* 所提出的方法可以推广到某些子全驱系统。同样，这样做的一个自然想法是适当地选择一组初值和一个参考信号 $x^(*) (t)$，使得系统的解能够跟随“引导”信号 $L (x^((0 tilde.op n - 1)))$ 安全地绕过可能使矩阵 $x^(*) (t)$ 降秩的“危险区域”，从而保持控制器的有界性和可实现性。这一想法将在本系列的第 VII 部分 (Duan, 2021g) 中通过若干例子加以说明。

=== 5.3.4 说明性示例

回顾第 5.2.4 节中处理的以下系统，该系统由 Kokotovic and Kanellakopoulos (1990) 以及 Kokotovic and Arcak (2001), p. 649 所考虑：

#eqn("5.80", $ cases(dot(x)_1 = theta x_1^2 + x_2, dot(x)_2 = x_3, dot(x)_3 = u) $)

其中所有变量均为标量，$theta$ 是未知参数。根据 Koko-tovic and Arcak (2001, p. 649)，在这个“基准问题”中遇到了真正的困难。全局镇定和收敛最终通过 Kanellakopoulos et al. (1991) 的第一个过参数化版本的自适应反步法实现，该方法还采用了 Feuer and Morse (1978) 的非线性阻尼。Jiang and Praly (1991) 将过参数化减少到一半，而 Krstic et al. (1992) 的调节函数方法将其完全消除。

第 5.2.4 节将该系统转换为以下三阶全驱系统：

#eqn("5.81", $ accent(x, ⃛) = 2 (dot(x)^2 + x dot.double(x)) theta + u \, $)

并采用全驱系统方法求解了该系统的自适应控制。为了推导一个同时具有未知参数和非线性不确定性的示例系统，我们进一步向上述模型 (5.81) 添加一个非线性不确定项 $Delta f \( x \, dot(x) \, dot.double(x) \)$，得到以下全驱系统：

#eqn("5.82", $ accent(x, ⃛) = 2 (dot(x)^2 + x dot.double(x)) theta + Delta f \( x \, dot(x) \, dot.double(x) \) + u \, $)

其中不确定性 $Delta f \( x \, dot(x) \, dot.double(x) \)$ 满足

#eq0($ lr(|Delta f \( x \, dot(x) \, dot.double(x) \)|) lt.eq rho (x \, dot(x) \, dot.double(x)) \, $)

其中 $rho (x \, dot(x) \, dot.double(x))$ 为某个非负标量函数。

与 Duan (2021d) 不同，在本例中我们允许系统 (5.82) 中的参数 $theta$ 是时变的。应用定理 5.5，我们得到系统 (5.82) 的鲁棒自适应控制器如下：

#eqn("5.83", $ u = - (A_(0 tilde.op 2) x^((0 tilde.op 2)) + u_r + u_a) \, $)

其中

#eqn("5.84", $ u_r = frac(1, 4 epsilon) rho^2 \( x^((0 tilde.op 2)) \) P_L^(upright(T)) \( A_(0 tilde.op 2) \) x^((0 tilde.op 2)) \, $)

以及

#eqn("5.85", $ cases(u_a = 2 (dot(x)^2 + x dot.double(x)) hat(theta), dot(hat(theta)) = 2 (dot(x)^2 + x dot.double(x)) P_L^(upright(T)) \( A_(0 tilde.op 2) \) x^((0 tilde.op 2)) - (mu + 1) (hat(theta) - theta_0) + dot(theta)_0 .) $)

$A_(0 tilde.op 2)$ 和 $P_L (A_(0 tilde.op 2))$ 的求解 根据 Duan (2021d)，为了使矩阵 $Phi \( A_(0 tilde.op 2) \)$ 具有特征值 $- a plus.minus upright(j) b$ 和 $- c$，我们需要选择 $A_(0 tilde.op 2)$ 为

#eqn("5.86", $ A_(0 tilde.op 2) = mat(delim: "[", c (a^2 + b^2) thin thin, a^2 + 2 c a + b^2 thin thin, 2 a + c) . $)

特别地，选择

#eq0($ a = 5 \, thin b = 2 \, thin c = 10 \, $)

得到

#eqn("5.87", $ A_(0 tilde.op 2) = mat(delim: "[", 290 thin, 129 thin, 20) . $)

考虑李雅普诺夫方程

#eqn("5.88", $ (Phi \( A_(0 tilde.op 2) \) + 4 I_3)^(upright(T)) P + P (Phi \( A_(0 tilde.op 2) \) + 4 I_3) = - 10^(- 3) I_3 \, $)

这显然给出

#eq0($ Phi^(upright(T)) \( A_(0 tilde.op 2) \) P + P Phi \( A_(0 tilde.op 2) \) lt.eq - mu P \, $)

其中 $mu = 8$。通过求解 (5.88)，我们得到

#eq0($ P (A_(0 tilde.op 2)) = 10^(- 4) mat(delim: "[", 22005.24 thin, 5322.264 thin, 303.5377; 5322.264 thin, 1495.840 thin, 87.67925; 303.5377 thin, 87.67925 thin, 5.792453) \, $)

因此

#eq0($ P_L^(upright(T)) (A_(0 tilde.op 2)) = 10^(- 4) mat(delim: "[", 303.5377 thin, 87.67925 thin, 5.792453) . $)

仿真结果 不确定性 $Delta f \( x \, dot(x) \, dot.double(x) \)$ 及其界函数 $rho (x \, dot(x) \, dot.double(x))$ 分别选择为

#eq0($ Delta f \( x \, dot(x) \, dot.double(x) \) = 1 / 100 (3 x^2 + 2 x dot(x) + 98) \, $)

以及

#eq0($ rho (x \, dot(x) \, dot.double(x)) = 1 / 100 (4 x^2 + dot(x)^2 + 100) . $)

进一步取 $epsilon = 10^(- 5) $，则我们得到控制器的鲁棒部分为

#eqn("5.89", $ u_r = 5 / 2 (4 x^2 + dot(x)^2 + 100)^2 P_L^(upright(T)) \( A_(0 tilde.op 2) \) x^((0 tilde.op 2)) . $)

设参数 $theta$ 给定为

#eq0($ theta \( t \) = 2 + 0.2 sin (10 t) \, $)

并取 $theta \( t \)$ 的一个预估计为

#eq0($ theta_0 \( t \) = 1 \, thin t gt.eq 0 . $)

因此控制器的自适应部分变为

#eqn("5.90", $ cases(u_a = 2 (dot(x)^2 + x dot.double(x)) hat(theta), dot(hat(theta)) = 2 (dot(x)^2 + x dot.double(x)) P_L^(upright(T)) \( A_(0 tilde.op 2) \) x^((0 tilde.op 2)) - 9 (hat(theta) - 1) .) $)

在仿真中，考虑了两组初始值：

情形 A $hat(theta) \( 0 \) = - 1.0 $ 以及

#eq0($ x \( 0 \) = 3.0 \, dot(x) \( 0 \) = 1.0 \, dot.double(x) \( 0 \) = 2.0 . $)

情形 B $hat(theta) \( 0 \) = 1.5 $ 以及

#eq0($ x \( 0 \) = 3.5 \, dot(x) \( 0 \) = - 0.5 \, dot.double(x) \( 0 \) = - 1.0 . $)

仿真结果如图 5.3 和 5.4 所示。可以观察到，仿真结果与理论指示一致。此外，可以注意到控制 $u$ 的幅值相对较大。这是因为控制 $u$ 必须承担抵消系统中非线性的负担。

*注 5.17* 具有时变未知参数的非线性系统的自适应控制一直是系统与控制领域中的一个难题。本节进一步研究了 FAS 模型的鲁棒自适应控制问题。结果表明，对于具有非线性不确定性和时变未知参数的 FAS，在非常温和的条件下仍然存在鲁棒自适应控制律，保证闭环系统的全局稳定性（有界性）。

*注 5.18* 当未知参数向量为常值且非线性不确定性具有拟线性界时，进一步表明存在一种改进的自适应方案，该方案不依赖于参数 $theta$ 的预估计，并保证状态 $x^((0 tilde.op n - 1))$ 全局收敛到零，同时保持参数向量的估计有界。所提出的方法非常简单方便。在非线性不确定性和未知参数均不存在的特殊情况下，闭环系统退化为具有可任意配置特征结构的 LTI 系统。

#fig("figures/fig_5_3.svg", [图 5.3　情形 A 的仿真结果])

#fig("figures/fig_5_4.svg", [图 5.4　情形 B 的仿真结果])

*注 5.19* 本节的工作可以推广到具有非线性和参数不确定性的高阶子全驱系统情形。它也可以推广到不同类型的系统，如离散时间系统和随机系统。此外，基于所提出的结果，也可以如 Duan (2021c, 2021d) 中所处理的那样提出高阶反步法。

== 5.4 注记与参考文献

=== 5.4.1 相关参考文献

鲁棒控制 大多数实际系统都存在不确定性。鲁棒控制旨在在不确定性存在的情况下保持系统的稳定性和性能，已被公认为控制系统领域中最重要的课题之一。最终，它在过去几十年中引起了极大的关注。具有不确定性的线性系统的鲁棒控制已得到较为完善的解决（Dorato, 1987; Park et al., 2006; Bhattacharyya, 2017; Bhattacharyya & Keel, 1994; Zhou et al., 1996; Zhou & Doyle, 1998; Green & Limebeer, 2012）。而对于非线性系统的鲁棒控制，至今仍有许多问题悬而未决（Blondel et al., 1995）。

非线性系统广泛存在，并以各种形式出现。一方面，许多实际应用产生了各种类型的实际非线性系统；另一方面，也存在大量不同形式的“人造”非线性系统（Isidori, 1995; Qu ,1998; Khalil, 2002a; Lin ,2007）。在各种类型的非线性系统中，严格反馈系统（SFS）大概是已被充分研究的最大的非线性系统类型[见 Duan (2021b) 及其中的参考文献]。其特殊的三角结构使得镇定控制器的系统化递推设计过程成为可能，该方法被称为反步法。利用反步法对严格反馈系统进行鲁棒控制已被大量研究者所处理[例如 Kokotovic and Arcak (2001), Itou et al. (1999), Krstic et al. (1996), Jiang and Nijmeijer (1997)]。

与控制系统理论中的大多数结果一样，非线性系统鲁棒控制方面的工作主要局限于一级状态空间系统框架。

一级状态空间方法在半个多世纪里一直占据主导地位（Kalman, 1959, 1960a; Kalman et al., 1969）。控制系统分析与设计领域的大多数结果都是在一级系统框架中推导和呈现的。状态空间模型关注系统的状态，更适合、也更便于处理状态求解（响应分析）和观测（估计）问题。它可用于处理动力学系统的控制问题，但并非最佳选择。正是先入为主的观念使它如此流行，而它在处理动力学系统控制方面确实存在某些局限性（Duan, 2020a, 2020b, 2021a）。

全驱系统最初是一类物理系统，因此由于欠驱动系统广泛存在（Fantoni & Lozano, 2002; Spong et al., 2008），它们被认为只是整个控制系统集合中的一小部分。因此，尽管借助全驱动特性可以极其简单地解决其控制问题，全驱系统仍未受到足够关注。然而，全驱动这一概念可以被推广，如 Duan (2020a, 2020b, 2021a) 所做的那样，从而给出一类能够描述许多实际系统和理论系统的全驱系统模型。这促使我们提出所谓的全驱系统方法。事实上，全驱系统方法的关键步骤是为所考虑的非线性系统导出一个全驱系统模型，该模型通常由单个全驱系统模型或一组全驱系统模型组成。随后，利用模型的全驱动特性即可很好地解决系统的控制问题（Duan, 2020a, 2020b, 2021a）。

本章提出一种非线性系统的鲁棒控制方法，涉及以下几个方面。

首先，与不含不确定性的全驱系统模型的情形（Duan, 2020b, 2021a）类似，不确定全驱系统模型也由单个全驱系统模型或一组全驱系统模型组成。

其次，对于单个不确定非线性全驱系统模型，结果表明存在一种非常有效的全驱系统方法，用于设计镇定控制器或信号跟踪控制器，该方法能够使状态及其各相关阶导数都全局收敛到一个半径任意小的椭球内。此外，在不存在不确定性的情形下，所设计的控制律会导致一个具有任意可配置特征结构的线性时不变闭环系统。

自适应控制 自适应控制是一种能够控制具有参数不确定性的系统以确保期望性能的控制方法。自适应通常通过自适应律来实现，该自适应律自动调整具有不确定参数的动态系统的反馈控制器参数，并保证期望的稳定性行为。由于巨大的实际需求和广泛的理论挑战，自适应控制在文献中受到了极大关注[例如，参见综述论文 Kokotovic (1991) 和 Tao (2014)]。

自适应控制领域早期显著贡献的两个方面是自校正控制和模型参考自适应控制（MRAC）。自校正控制系统的基本理论、设计技术和应用在文献中得到广泛报道（Astrom, 1980; Astrom & Wittenmark, 1995; Goodwin & Sin, 1984; Mosca, 1995; Nassiri & Ren, 1997）。MRAC系统的一个主要特征是闭环控制系统与参考模型系统相匹配。MRAC的早期工作包括 Monopoli and Hsing (1975)、Landau (1979)、Goodwin et al. (1980)、Goodwin and Long (1980)、Chan and Goodwin (1982)。

对于非线性自适应控制，也取得了显著进展。首先，对某些可参数化形式的不确定非线性系统，如反馈线性化（且可参数化）系统、参数严格反馈系统和输出反馈（标准型）系统，其自适应控制已取得显著成功[例如，见 Kanellakopoulos et al. (1991)、Isidori (1995)、Krstic et al. (1995)、Sastry and Isidori (1989)、Marino and Tomei (1995)]。在 Seto et al. (1994)、Seto and Baillieul (1994) 中，提出了几类具有参数不确定性的非线性控制系统的设计方法，并表明这些方法可以无需线性化坐标变换即可应用。其次，针对具有级联结构的非线性系统，基于反步控制技术的非线性自适应控制设计受到了广泛关注[例如，见 Krstic et al. (1995)、Zhou and Wen (2008)]。第三，连续时间和离散时间多变量系统的自适应控制设计与分析取得了重大进展[见 Fradkov et al. (1999)、Tao (2003)、Astolfi et al. (2008)、Ding (2013)]。最后，在那些所谓的万能逼近器中，神经网络和模糊函数已被广泛用于某些复杂不确定非线性动力系统的基于逼近的自适应控制[例如，Brown and Harris (1994)、Farrell and Polycarpou (2006)、Ge et al. (2001)、Lewis et al. (2002)、Zhang and Liu (2006)]。这些也显著影响了自适应控制的不同研究领域，尤其是非线性系统的自适应控制。

鲁棒自适应控制中的反步设计几十年来一直是用于非线性系统控制的一种占主导地位的有效控制方法。非线性严格反馈系统自适应反步设计的系统而基础的介绍见经典著作 Krstic et al. (1995)。关于自适应反步以及一般自适应控制方案的发展与进步的优秀综述可见 Tao (2014) 的综述论文。

对于同时具有非线性不确定性和未知参数的严格反馈系统，许多研究者通过将鲁棒控制和自适应控制的思想与反步法相结合，提出了鲁棒自适应控制方案。这些方案在线调整参数向量的估计，同时确保关于系统非线性不确定性的鲁棒稳定性。这方面的工作包括具有有界不确定性的系统 (Freeman et al., 1996)、单输入单输出半严格反馈系统 (Yao & Tomizuka, 1997)、具有满足一类三角条件的非线性不确定性的严格反馈系统 (Polycarpou & Ioannou, 1996)，以及同时具有未建模动态和非线性不确定性的一类严格反馈系统 (Jiang & Praly, 1998)。

人们普遍认为滑模控制具有天然的鲁棒性特征，并已受到广泛关注。通过将滑模方法与改进的反步法相结合，提出了针对不确定严格反馈系统的鲁棒自适应控制算法 (Hou & Duan, 2011; Rios-Bolivar et al., 1996; Bartolini et al., 1996)。

对于具有非常复杂的非线性和参数不确定性的系统，还引入神经网络和模糊分析来设计鲁棒自适应控制律。例如，Gong and Yao (2001) 基于神经网络提出了一种针对不确定半严格反馈系统的鲁棒自适应控制算法，Farrell and Polycarpou (2006) 通过将神经网络和模糊分析与自适应逼近方法相结合，建立了一种通用的鲁棒自适应控制器。此外，还提出了利用神经网络对严格反馈系统进行鲁棒自适应控制的变结构控制方法 (Li et al., 2009)。

=== 5.4.2 关于结果的进一步讨论

已经表明，全驱系统模型是一类通用的系统表示形式，在处理动态系统控制方面具有巨大优势。本章中，全驱系统的鲁棒控制、自适应控制和鲁棒自适应控制问题都得到了有效处理。密切相关的文献包括 Duan (2021c, 2021d, 2021e)。

具有时变未知参数的非线性系统自适应控制一直是系统与控制领域的一个难题。研究表明，对于同时具有非线性不确定性和时变未知参数的全驱系统，在非常温和的条件下仍然存在鲁棒自适应控制律，能够保证闭环系统的全局稳定性（有界性）。

当未知参数向量为常值且非线性不确定性具有拟线性界时，进一步表明存在一种修正自适应方案，该方案不依赖于参数 $theta$ 的预估计，并保证状态 $x^((0 tilde.op n - 1))$ 全局收敛到零，同时保持参数向量的估计有界。

所提出的方法非常简单且方便。在非线性不确定性和未知参数均不存在的特殊情况下，闭环系统退化为具有可任意配置特征结构的线性时不变系统。

本章的工作可以推广到具有非线性和参数不确定性的高阶子全驱系统情形。它还可以推广到不同类型的系统，例如离散时间系统和随机系统。此外，基于所提出的结果，也可以提出高阶反步法，如 Duan (2021c, 2021d) 所处理的那样。

开放获取 本章依据知识共享署名 4.0 国际许可协议（http://creativecommons.org/licenses/by/4.0/）的条款获得许可，该协议允许以任何媒介或格式使用、共享、改编、分发和复制，只要您适当注明原作者和来源，提供知识共享许可协议的链接，并说明是否作出了修改。

本章中的图片或其他第三方材料均包含在本章的知识共享许可协议范围内，除非材料中的署名行另有说明。如果材料未包含在本章的知识共享许可协议范围内，且您的预期使用未获法规许可或超出许可的使用范围，您将需要直接向版权持有人获得许可。
