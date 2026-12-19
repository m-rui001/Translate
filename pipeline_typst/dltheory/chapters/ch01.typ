= 预训练
<ch:tools>
#block[
我对这门课最强的记忆就是最开始：他并非从某种深刻的自然原理或某个实验讲起，而是从复习高斯积分开始。显然，有些计算要做。

Joe Polchinski，回忆 Richard Feynman 的量子力学课程 \[5\]。

]
本书的目标是发展一套能够从理论上理解深度学习的原理。也许最重要的原理是：宽而深的神经网络由近高斯分布支配。因此，要读完本书，你需要熟练掌握高斯积分与微扰论。本章的#emph[预训练]包括对这些工具的旋风式介绍，以及对我们所需一些关键统计概念的简要概述。唯一的先修要求是熟练掌握线性代数、多元微积分和初等概率论。

基于此，我们在 @sec:Gauss 从对高斯积分的详细讨论开始。重点将放在计算单项式对高斯分布的平均值的计算工具上，最终导出#emph[威克定理]。

接下来，在 @sec:not-Gauss 中，我们先一般地讨论#emph[期望值]与#emph[可观测量]。把可观测量看作通过重复实验学习概率分布的一种方式，我们会引出统计学中的矩与累积量概念，以及物理学家相应的全 $M$ 点关联函数与连通 $M$ 点关联函数概念。我们将特别强调连通关联函数，因为它们直接刻画分布偏离高斯的程度。

在 @sec:perturbation 中，我们引入概率分布的负对数概率或#emph[作用量]表示，并解释作用量如何让我们系统地变形高斯分布，从而给出非高斯分布的紧凑表示。特别地，我们专注于近高斯分布：其偏离高斯的程度由作用量中的小#emph[耦合]实现；并展示如何用微扰论把非高斯耦合与连通关联函数这样的可观测量联系起来。通过把这类耦合当作微扰，我们可以把近高斯分布的任意关联函数变换成高斯积分之和；随后每个积分都可用 @sec:Gauss 中发展的工具求值。这将是我们最重要的技巧之一，因为我们研究的神经网络都由近高斯分布支配，其非高斯耦合会随着网络变宽而成为微扰小量。

由于所有这些操作都需要烂熟于心，在第一章中我们宁可写得啰唆些——无论是文字、公式还是例子——目的就是让这些材料尽可能透明易懂。

== 高斯积分
<sec:Gauss>
本节目标是引入高斯积分与高斯概率分布，并最终导出威克定理 @eq:Wick-multi。该定理给出了计算多变量高斯分布任意矩的操作公式，将在全书中使用。

==== 单变量高斯积分
<single-variable-gaussian-integrals>
让我们慢慢来，从最简单的单变量高斯函数开始：

$ e^(- z^2 / 2) thin . $<eq:Gaussian-function-single-variable>

这个函数的图像就是著名的#emph[钟形曲线]，关于 $z = 0$ 处的峰值对称，并在 $\| z \| gt.double 1$ 很大时迅速衰减。仅凭 @eq:Gaussian-function-single-variable 本身还不能作为概率分布，因为它未归一化。为了找出正确的归一化因子，我们需要计算高斯积分

$ I_1 equiv integral_(- oo)^oo d z med e^(- z^2 / 2) thin . $<eq:single-variable-gaussian>

作为一个古老的对象，有一个巧妙技巧来计算这类积分。首先考虑它的平方：

$ I_1^2 = (integral_(- oo)^oo d z med e^(- z^2 / 2))^2 = integral_(- oo)^oo d x med e^(- x^2 / 2) integral_(- oo)^oo d y med e^(- y^2 / 2) = integral_(- oo)^oo integral_(- oo)^oo d x d y med e^(- 1 / 2 (x^2 + y^2)) thin \, $

其中中间一步只是更换了哑积分变量的名字。接着，我们换到极坐标 $\( x \, y \) = \( r cos phi.alt \, r sin phi.alt \)$，积分测度变为 $d x d y = r d r d phi.alt$，于是得到两个初等积分需要计算：

$ I_1^2 = integral_(- oo)^oo integral_(- oo)^oo d x d y med e^(- 1 / 2 (x^2 + y^2)) = & integral_0^oo r d r integral_0^(2 pi) d phi.alt med e^(- r^2 / 2) thin\
= & 2 pi integral_0^oo d r med r e^(- r^2 / 2) = 2 pi lr(|- e^(- r^2 / 2)|)_(r = 0)^(r = oo) = 2 pi thin . $

最后，开平方即可求出高斯积分 @eq:single-variable-gaussian：

$ I_1 = integral_(- oo)^oo d z med e^(- z^2 / 2) = sqrt(2 pi) thin . $

用这个归一化因子除高斯函数，我们定义单位方差的#strong[高斯概率分布]为

$ p #h(-0.17em) (z) equiv 1 / sqrt(2 pi) e^(- z^2 / 2) thin \, $

它现已正确归一化，即 $integral_(- oo)^oo d z thin p #h(-0.17em) (z) = 1$。这种零均值、单位方差的分布有时称为#emph[标准正态分布]。

把这个结果推广到具有#strong[方差] $K > 0$ 的高斯分布非常容易。相应的归一化因子为

$ I_K equiv integral_(- oo)^oo d z med e^(- frac(z^2, 2 K)) = sqrt(K) integral_(- oo)^oo d u med e^(- u^2 / 2) = sqrt(2 pi K) thin \, $<eq:single_Gauss>

其中中间一步我们把积分变量重新缩放为 $u = z \/ sqrt(K)$。于是可以定义方差为 $K$ 的高斯分布：

$ p #h(-0.17em) (z) equiv 1 / sqrt(2 pi K) e^(- frac(z^2, 2 K)) thin . $<eq:single_Gauss_with_mean>

这个分布的图像同样是一条钟形曲线，关于 $z = 0$ 对称，但现在带有一个刻画其宽度的尺度 $K$，并在 $\| z \| gt.double sqrt(K)$ 时衰减。更一般地，我们可以平移钟形曲线的中心：

$ p #h(-0.17em) (z) equiv 1 / sqrt(2 pi K) e^(- frac((z - s)^2, 2 K)) thin \, $<eq:Gaussian-with-mean>

于是它现在关于 $z = s$ 对称。这个中心值 $s$ 称为分布的#strong[均值]，因为：

$ bb(E) [z] equiv integral_(- oo)^oo d z med p #h(-0.17em) (z) z = & 1 / sqrt(2 pi K) integral_(- oo)^oo d z med e^(- frac((z - s)^2, 2 K)) z thin\
= & 1 / I_K integral_(- oo)^oo d w med e^(- frac(w^2, 2 K)) (s + w) thin\
= & frac(s I_K, I_K) + 1 / I_K integral_(- oo)^oo d w (e^(- frac(w^2, 2 K)) w) thin\
= & s thin \, $

其中中间一步我们把变量平移为 $w = z - s$，最后一步注意到第二项的积分变量关于符号翻转 $w arrow.l.r - w$ 是奇函数，因而积分为零。

专注于零均值高斯分布，我们来考虑一般函数 $cal(O) #h(-0.17em) (z)$ 的其他#strong[期望值]，即

$ bb(E) [cal(O) #h(-0.17em) (z)] equiv integral_(- oo)^oo d z med p #h(-0.17em) (z) cal(O) #h(-0.17em) (z) = 1 / sqrt(2 pi K) integral_(- oo)^oo d z med e^(- frac(z^2, 2 K)) cal(O) #h(-0.17em) (z) thin . $

我们常常把这些函数 $cal(O) #h(-0.17em) (z)$ 称为#strong[可观测量]，因为它们可以对应实验的测量结果。一类特殊的期望值叫作#strong[矩]，对应在积分中被积函数里插入 $z^M$，其中 $M$ 为任意整数：

$ bb(E) [z^M] = 1 / sqrt(2 pi K) integral_(- oo)^oo d z med e^(- frac(z^2, 2 K)) z^M thin . $

注意，当指数 $M$ 为奇数时积分为零，因为此时被积函数关于符号翻转 $z arrow.l.r - z$ 为奇。对于偶数个 $z$ 插入，即 $M = 2 m$ 的情形，我们需要计算如下形式的积分：

$ I_(K \, m) equiv integral_(- oo)^oo d z med e^(- frac(z^2, 2 K)) z^(2 m) thin . $<eq:single-variable-z-insertions>

这些对象几乎和 @eq:single-variable-gaussian 一样古老，同样有一个巧妙技巧来求值：

$ I_(K \, m) = & integral_(- oo)^oo d z med e^(- frac(z^2, 2 K)) z^(2 m) = (2 K^2 frac(d, d K))^m integral_(- oo)^oo d z med e^(- frac(z^2, 2 K)) = (2 K^2 frac(d, d K))^m I_K thin\
= & (2 K^2 frac(d, d K))^m sqrt(2 pi) K^(1 / 2) = sqrt(2 pi) K^(frac(2 m + 1, 2)) \( 2 m - 1 \) \( 2 m - 3 \) dots.h.c 1 thin \, $

其中第二行代入了 $I_K$ 的表达式 @eq:single_Gauss。因此，偶数阶矩由如下简单公式给出：#footnote[这个带有 $2 m = 2$ 的公式说明了为什么我们称 $K$ 为方差，因为对于方差为 $K$ 的零均值高斯分布，我们有 $upright("var") \( z \) equiv bb(E) [(z - bb(E) [z])^2] = bb(E) [z^2] - bb(E) [z]^2 = bb(E) [z^2] = K$。]

$ bb(E) [z^(2 m)] = I_(K \, m) / sqrt(2 pi K) = K^m (2 m - 1) ! ! thin \, $<eq:single_Wick>

其中我们引入了双阶乘

$ (2 m - 1) ! ! equiv \( 2 m - 1 \) \( 2 m - 3 \) dots.h.c 1 = frac((2 m) !, 2^m m !) thin . $

结果 @eq:single_Wick 就是单变量高斯分布的威克定理。

其实还有另一种很好的方式推导 @eq:single_Wick，它可以更自然地推广到多变量高斯分布。这个推导从考虑带有#strong[源项] $J$ 的高斯积分开始，定义为

$ Z_(K \, J) equiv integral_(- oo)^oo d z med e^(- frac(z^2, 2 K) + J z) thin . $<eq:partition-function-single-variable-definition>

注意，当源项设为零时，我们恢复高斯积分的归一化，得到关系 $Z_(K \, J = 0) = I_K$。在物理文献中，$Z_(K \, J)$ 有时称为#strong[带源配分函数]；正如我们马上会看到的，这个积分充当矩的#strong[生成函数]。我们可以通过在指数中配方来计算 $Z_(K \, J)$：

$ - frac(z^2, 2 K) + J z = - frac((z - J K)^2, 2 K) + frac(K J^2, 2) thin \, $

从而把积分 @eq:partition-function-single-variable-definition 改写为

$ Z_(K \, J) = e^(frac(K J^2, 2)) integral_(- oo)^oo d z med e^(- frac((z - J K)^2, 2 K)) = e^(frac(K J^2, 2)) I_K = e^(frac(K J^2, 2)) sqrt(2 pi K) thin \, $

其中中间等号注意到被积函数只是一个平移后的高斯函数，方差为 $K$。

现在，我们可以把带源高斯积分 $Z_(K \, J)$ 与带插入的高斯积分 $I_(K \, m)$ 联系起来。通过对 $Z_(K \, J)$ 关于源 $J$ 求导，并#emph[然后]把源设为零，我们观察到

$ I_(K \, m) = integral_(- oo)^oo d z med e^(- frac(z^2, 2 K)) z^(2 m) = [(frac(d, d J))^(2 m) integral_(- oo)^oo d z med e^(- frac(z^2, 2 K) + J z)] #scale(x: 300%, y: 300%)[\|]_(J = 0) = [(frac(d, d J))^(2 m) Z_(K \, J)] #scale(x: 300%, y: 300%)[\|]_(J = 0) thin . $

换句话说，积分 $I_(K \, m)$ 简单地与配分函数 $Z_(K \, J)$ 在 $J = 0$ 附近的偶数阶泰勒系数相关联。例如，对 $2 m = 2$，我们有

$ bb(E) [z^2] = I_(K \, 1) / sqrt(2 pi K) = [(frac(d, d J))^2 e^(frac(K J^2, 2))] #scale(x: 300%, y: 300%)[\|]_(J = 0) = [e^(frac(K J^2, 2)) (K + K^2 J^2)] #scale(x: 300%, y: 300%)[\|]_(J = 0) = K thin \, $

而对 $2 m = 4$，我们有

$ bb(E) [z^4] = I_(K \, 2) / sqrt(2 pi K) = [(frac(d, d J))^4 e^(frac(K J^2, 2))] #scale(x: 300%, y: 300%)[\|]_(J = 0) = [e^(frac(K J^2, 2)) (3 K^2 + 6 K^3 J^2 + K^4 J^4)] #scale(x: 300%, y: 300%)[\|]_(J = 0) = 3 K^2 thin . $

注意，任何带有悬空源 $J$ 的项在设 $J = 0$ 后都会消失。这一观察给出了一种简单的方法来计算一般 $m$ 的关联函数：把指数 $Z_(K \, J) \/ I_K = exp #h(-0.17em) (frac(K J^2, 2))$ 作泰勒展开，保留具有恰当数量源项的项，使表达式不为零。照此办理，我们得到

$ bb(E) [z^(2 m)] = & I_(K \, m) / sqrt(2 pi K) = [(frac(d, d J))^(2 m) e^(frac(K J^2, 2))] #scale(x: 300%, y: 300%)[\|]_(J = 0) = {(frac(d, d J))^(2 m) [sum_(k = 0)^oo frac(1, k !) (K / 2)^k J^(2 k)]} #scale(x: 300%, y: 300%)[\|]_(J = 0) thin\
= & (frac(d, d J))^(2 m) [frac(1, m !) (K / 2)^m J^(2 m)] = K^m frac((2 m) !, 2^m m !) = K^m \( 2 m - 1 \) ! ! thin \, $<eq:gaussian-single-variable-insertions>

这就完成了我们对单变量高斯分布威克定理 @eq:single_Wick 的第二种推导。这个推导比第一个巧妙推导长得多，但可以非常自然地推广到多变量高斯分布，下面我们就转向它。

==== 多变量高斯积分
<multivariable-gaussian-integrals>
加快速度，我们现在准备处理 $N$ 维变量 $z_mu$ 的多变量高斯积分，其中 $mu = 1 \, dots.h \, N$。#footnote[在整本书中，除上下文足够清楚的情形外，我们会尽量明确写出向量、矩阵和张量的分量指标。] 多变量高斯函数定义为

$ exp #h(-0.17em) [- 1 / 2 sum_(mu \, nu = 1)^N z_mu \( K^(- 1) \)_(mu nu) thin z_nu] thin \, $<eq:multi-gauss-fn>

其中方差或#strong[协方差矩阵] $K_(mu nu)$ 是 $N$ 乘 $N$ 的对称正定矩阵，其逆 $\( K^(- 1) \)_(mu nu)$ 的定义使得它们的矩阵乘积给出 $N$ 乘 $N$ 的单位矩阵：

$ sum_(rho = 1)^N \( K^(- 1) \)_(mu rho) thin K_(rho nu) = delta_(mu nu) thin . $<eq:inverse-kernel>

这里我们还引入了#strong[克罗内克 δ] $delta_(mu nu)$，它满足

$ delta_(mu nu) equiv cases(delim: "{", 1 thin \, & mu = nu thin \,, 0 thin \, & mu eq.not nu thin .) $<eq:Kronecker-delta>

克罗内克 δ 只是单位矩阵的一种方便表示。

现在，要从高斯函数 @eq:multi-gauss-fn 构造概率分布，我们仍需计算归一化因子

$ I_K equiv & integral d^N #h(-0.17em) z thin exp #h(-0.17em) [- 1 / 2 sum_(mu \, nu = 1)^N z_mu \( K^(- 1) \)_(mu nu) thin z_nu] thin\
= & integral_(- oo)^oo d z_1 integral_(- oo)^oo d z_2 dots.h.c integral_(- oo)^oo d z_N thin exp #h(-0.17em) [- 1 / 2 sum_(mu \, nu = 1)^N z_mu \( K^(- 1) \)_(mu nu) thin z_nu] thin . $<eq:multivariable-gaussian-integral>

要计算这个积分，首先回忆线性代数中的事实：给定一个 $N$ 乘 $N$ 的对称矩阵 $K_(mu nu)$，总存在一个正交矩阵#footnote[#emph[正交矩阵] $O_(mu nu)$ 是转置 $(O^T)_(mu nu)$ 等于其逆的矩阵，即 $\( O^T O \)_(mu nu) = delta_(mu nu)$。] $O_(mu nu)$，使 $K_(mu nu)$ 对角化为 $\( O K O^T \)_(mu nu) = lambda_mu delta_(mu nu)$，特征值为 $lambda_(mu = 1 \, dots.h \, N)$，并使其逆对角化为 $\( O K^(- 1) O^T \)_(mu nu) = (1 \/ lambda_mu) delta_(mu nu)$。考虑到这一点，在两次插入单位矩阵为 $delta_(mu nu) = \( O^T O \)_(mu nu)$ 之后，积分指数中的求和可以用特征值表示为

$ sum_(mu \, nu = 1)^N z_mu \( K^(- 1) \)_(mu nu) z_nu & = sum_(mu \, rho \, sigma \, nu = 1)^N z_mu thin \( O^T O \)_(mu rho) \( K^(- 1) \)_(rho sigma) \( O^T O \)_(sigma nu) thin z_nu\
 & = sum_(mu \, nu = 1)^N \( O z \)_mu \( O K^(- 1) O^T \)_(mu nu) \( O z \)_nu\
 & = sum_(mu = 1)^N 1 / lambda_mu \( O z \)_mu^2 thin \, $

其中最后一行利用了逆协方差矩阵的对角化性质。记住对于正定矩阵 $K_(mu nu)$，特征值全部为正 $lambda_mu > 0$，于是我们看到 $lambda_mu$ 设定了高斯函数在每个特征方向上的衰减尺度。接着回忆多元微积分中的事实：用正交矩阵 $O$ 作变量代换 $u_mu equiv \( O z \)_mu$ 使积分测度不变，即 $d^N #h(-0.17em) z = d^N #h(-0.17em) u$。综合起来，这让我们可以把多变量高斯积分 @eq:multivariable-gaussian-integral 分解为单变量高斯积分 @eq:single_Gauss 的乘积，得到

$ I_K = & integral_(- oo)^oo d u_1 integral_(- oo)^oo d u_2 dots.h.c integral_(- oo)^oo d u_N med exp #h(-0.17em) (- frac(u_1^2, 2 lambda_1) - frac(u_2^2, 2 lambda_2) - dots.h - frac(u_N^2, 2 lambda_N)) thin\
= & product_(mu = 1)^N [integral_(- oo)^oo d u_mu med exp #h(-0.17em) (- frac(u_mu^2, 2 lambda_mu))] = product_(mu = 1)^N sqrt(2 pi lambda_mu) = sqrt(product_(mu = 1)^N (2 pi lambda_mu)) thin . $

最后，再回忆线性代数的一个事实：矩阵特征值的乘积等于矩阵的行列式。因此，我们可以紧凑地把多变量高斯积分的值写成

$ I_K = integral d^N #h(-0.17em) z med exp #h(-0.17em) [- 1 / 2 sum_(mu \, nu = 1)^N z_mu \( K^(- 1) \)_(mu nu) z_nu] = sqrt(lr(|2 pi K|)) thin \, $<eq:det_formula>

其中 $lr(|A|)$ 表示方阵 $A$ 的行列式。

既然算出了归一化因子，我们就可以定义方差为 $K_(mu nu)$ 的零均值#strong[多变量高斯概率分布]：

$ p #h(-0.17em) (z) = 1 / sqrt(lr(|2 pi K|)) exp #h(-0.17em) [- 1 / 2 sum_(mu \, nu = 1)^N z_mu \( K^(- 1) \)_(mu nu) thin z_nu] thin . $<eq:multi-gauss-dis>

顺便也引入一种记号约定：省去逆协方差 $\( K^(- 1) \)_(mu nu)$ 上的上标“$- 1$”，而改为把分量指标放在上面：

$ K^(mu nu) equiv \( K^(- 1) \)_(mu nu) thin . $<eq:Einstein>

这样，我们用分量指标是放下还是放上来区分协方差 $K_(mu nu)$ 和逆协方差 $K^(mu nu)$。采用这个继承自#emph[广义相对论]的记号，逆协方差的定义方程 @eq:inverse-kernel 就改写为

$ sum_(rho = 1)^N K^(mu rho) K_(rho nu) = delta_(med nu)^mu thin \, $<eq:inverse-kernel-compacter>

而多变量高斯分布 @eq:multi-gauss-dis 写成

$ p #h(-0.17em) (z) = 1 / sqrt(lr(|2 pi K|)) exp #h(-0.17em) (- 1 / 2 sum_(mu \, nu = 1)^N z_mu K^(mu nu) z_nu) thin . $<eq:multi-gauss-dis-compacter>

虽然这可能需要花点时间习惯，但这种记号既节省篇幅，也省得你手写那么多笔画。#footnote[如果你愿意，在笔记里也可以彻底进入广义相对论模式，采用#emph[爱因斯坦求和约定]：只要指标以上下配对的形式重复出现，就省略求和号。例如，采用这一约定，逆的定义方程可直接写成 $K^(mu rho) K_(rho nu) = delta_(med nu)^mu$，高斯函数写成 $exp #h(-0.17em) (- 1 / 2 z_mu K^(mu nu) z_nu)$。

具体到神经网络，你会发现爱因斯坦求和约定对#emph[样本]指标可能有帮助，但对#emph[神经元]指标有时会让人困惑。为了格外清晰，本书正文不采用这一约定，不过现在提一下，因为我们私下计算时确实常用这类约定来简化。] 无论采用哪种写法，零均值多变量高斯概率分布 @eq:multi-gauss-dis-compacter 都在 $z = 0$ 处达到峰值，其衰减方向依赖于协方差矩阵 $K_(mu nu)$。更一般地，我们可以把高斯分布的峰值平移到 $s_mu$：

$ p #h(-0.17em) (z) = 1 / sqrt(lr(|2 pi K|)) exp #h(-0.17em) [- 1 / 2 sum_(mu \, nu = 1)^N (z - s)_mu K^(mu nu) (z - s)_nu] thin \, $<eq:multi-gauss-dis-compacter-with-mean>

它定义了均值为 $bb(E) [z_mu] = s_mu$、协方差为 $K_(mu nu)$ 的一般多变量高斯分布。这是高斯分布最一般的形式。

接下来，考虑零均值多变量高斯分布的矩：

$ bb(E) [z_(mu_1) dots.h.c z_(mu_M)] equiv & integral d^N #h(-0.17em) z med p #h(-0.17em) (z) z_(mu_1) dots.h.c z_(mu_M) thin\
= & 1 / sqrt(lr(|2 pi K|)) integral d^N #h(-0.17em) z med exp #h(-0.17em) (- 1 / 2 sum_(mu \, nu = 1)^N z_mu K^(mu nu) z_nu) thin z_(mu_1) dots.h.c z_(mu_M) = I_(K \, (mu_1 \, dots.h \, mu_M)) / I_K thin \, $

其中我们引入了带插入的多变量高斯积分

$ I_(K \, (mu_1 \, dots.h \, mu_M)) equiv integral d^N #h(-0.17em) z med exp #h(-0.17em) (- 1 / 2 sum_(mu \, nu = 1)^N z_mu K^(mu nu) z_nu) thin z_(mu_1) dots.h.c z_(mu_M) thin . $<eq:multi_insertions>

沿用单变量情形的做法，我们通过加入源项 $J^mu$ 来构造积分 $I_(K \, (mu_1 \, dots.h \, mu_M))$ 的生成函数：

$ Z_(K \, J) equiv integral d^N #h(-0.17em) z med exp #h(-0.17em) (- 1 / 2 sum_(mu \, nu = 1)^N z_mu K^(mu nu) z_nu + sum_(mu = 1)^N J^mu z_mu) thin . $<eq:multi-variate-gaussian-partition>

顾名思义，对生成函数 $Z_(K \, J)$ 关于源 $J^mu$ 求导会拉下 $z_mu$ 的一个幂，因此求导 $M$ 次后我们有

$  & [frac(d, d J^(mu_1)) frac(d, d J^(mu_2)) dots.h.c frac(d, d J^(mu_M)) Z_(K \, J)] #scale(x: 300%, y: 300%)[\|]_(J = 0) thin\
= & integral d^N #h(-0.17em) z med exp #h(-0.17em) (- 1 / 2 sum_(mu \, nu = 1)^N z_mu K^(mu nu) z_nu) thin z_(mu_1) dots.h.c z_(mu_M) = I_(K \, (mu_1 \, dots.h \, mu_M)) thin . $<eq:multi-gaussian-insertions-and-partition-function>

所以，与单变量情形一样，配分函数 $Z_(K \, J)$ 在 $J^mu = 0$ 附近展开的泰勒系数，与带插入的积分 $I_(K \, (mu_1 \, dots.h \, mu_M))$ 直接相关。因此，如果我们知道 $Z_(K \, J)$ 的闭式表达式，就能很容易地计算积分 $I_(K \, (mu_1 \, dots.h \, mu_M))$ 的值。

为了以闭式求出生成函数 $Z_(K \, J)$，我们再次仿照单变量情形，在 @eq:multi-variate-gaussian-partition 的被积函数指数中配方：

$  & - 1 / 2 sum_(mu \, nu = 1)^N z_mu K^(mu nu) z_nu + sum_(mu = 1)^N J^mu z_mu thin\
= & - 1 / 2 sum_(mu \, nu = 1)^N (z_mu - sum_(rho = 1)^N K_(mu rho) J^rho) K^(mu nu) (z_nu - sum_(lambda = 1)^N K_(nu lambda) J^lambda) + 1 / 2 sum_(mu \, nu = 1)^N J^mu K_(mu nu) J^nu thin\
= & - 1 / 2 sum_(mu \, nu = 1)^N w_mu K^(mu nu) w_nu + 1 / 2 sum_(mu \, nu = 1)^N J^mu K_(mu nu) J^nu thin \, $

其中我们引入了平移变量 $w_mu equiv z_mu - sum_(rho = 1)^N K_(mu rho) J^rho$。利用这一代换，生成函数可以显式求出：

$ Z_(K \, J) = & exp #h(-0.17em) (1 / 2 sum_(mu \, nu = 1)^N J^mu K_(mu nu) J^nu) integral d^N #h(-0.17em) w med exp #h(-0.17em) [- 1 / 2 sum_(mu \, nu = 1)^N w_mu K^(mu nu) w_nu] thin\
= & sqrt(lr(|2 pi K|)) exp #h(-0.17em) (1 / 2 sum_(mu \, nu = 1)^N J^mu K_(mu nu) J^nu) thin \, $<eq:multi-gaussian-Z-J>

其中最后一步使用了多变量积分 $I_K$ 的公式 @eq:det_formula。有了生成函数 $Z_(K \, J)$ 的闭式表达式 @eq:multi-gaussian-Z-J，我们就可以通过对它求导来计算带插入的高斯积分 $I_(K \, (mu_1 \, dots.h \, mu_M))$，使用 @eq:multi-gaussian-insertions-and-partition-function。对于偶数个 $M = 2 m$ 插入，我们得到一个非常好的公式：

$ bb(E) [z_(mu_1) dots.h.c z_(mu_(2 m))] = & I_(K \, (mu_1 \, dots.h \, mu_(2 m))) / I_K = 1 / I_K [frac(d, d J^(mu_1)) dots.h.c frac(d, d J^(mu_(2 m))) Z_(K \, J)] #scale(x: 300%, y: 300%)[\|]_(J = 0) thin\
= & frac(1, 2^m m !) frac(d, d J^(mu_1)) frac(d, d J^(mu_2)) dots.h.c frac(d, d J^(mu_(2 m))) (sum_(mu \, nu = 1)^N J^mu K_(mu nu) J^nu)^m thin . $<eq:nice-formula-for-multivariable-moments>

对于奇数个 $M = 2 m + 1$ 插入，设 $J = 0$ 后会留下悬空源，因此这些积分消失。你也可以从任意奇数阶矩的被积函数看出这一点：它关于积分变量 $z_mu arrow.l.r - z_mu$ 的符号翻转是奇的。

现在，让我们花点时间用这个公式算几个矩。对于 $2 m = 2$，我们有

$ bb(E) [z_(mu_1) z_(mu_2)] = 1 / 2 frac(d, d J^(mu_1)) frac(d, d J^(mu_2)) (sum_(mu \, nu = 1)^N J^mu K_(mu nu) J^nu) = K_(mu_1 mu_2) . $<eq:Wick-second-moment>

这里，应用导数乘积法则并对两个 $J$ 求导有 $2 ! = 2$ 种方式，由于协方差的对称性 $K_(mu_1 mu_2) = K_(mu_2 mu_1)$，它们都给出同一表达式。这个表达式 @eq:Wick-second-moment 在多变量情形下验证了为什么我们一直把 $K_(mu nu)$ 称为协方差：因为我们显式地看到它就是协方差。

接下来，对 $2 m = 4$ 我们得到更复杂的表达式

$ bb(E) [z_(mu_1) z_(mu_2) z_(mu_3) z_(mu_4)] = & frac(1, 2^2 2 !) frac(d, d J^(mu_1)) frac(d, d J^(mu_2)) frac(d, d J^(mu_3)) frac(d, d J^(mu_4)) (sum_(mu \, nu = 1)^N J^mu K_(mu nu) J^nu) (sum_(rho \, lambda = 1)^N J^rho K_(rho lambda) J^lambda) thin\
= & K_(mu_1 mu_2) K_(mu_3 mu_4) + K_(mu_1 mu_3) K_(mu_2 mu_4) + K_(mu_1 mu_4) K_(mu_2 mu_3) thin . $<eq:Wick-fourth-moment>

这里我们注意到，现在对四个 $J$ 求导有 $4 ! = 24$ 种方式，但只有三种不同方式把位于 $mu$ 下的四个辅助指标 $1 \, 2 \, 3 \, 4$ 配对。于是每种配对给出 $24 \/ 3 = 8 = 2^2 2 !$ 个等价项，正好与总因子 $1 \/ \( 2^2 2 ! \)$ 相消。

对于一般的 $2 m$，对源求导有 $\( 2 m \) !$ 种方式，其中 $2^m m !$ 种等价。这给出 $\( 2 m \) ! \/ \( 2^m m ! \) = \( 2 m - 1 \) ! !$ 个不同项，对应位于 $mu$ 下的 $2 m$ 个辅助指标 $1 \, dots.h \, 2 m$ 的 $\( 2 m - 1 \) ! !$ 种不同配对。@eq:nice-formula-for-multivariable-moments 分母中的因子 $1 \/ \( 2^m m ! \)$ 保证每一项的系数归一化为 1。因此，最一般地，我们可以用下面的公式表达多变量高斯分布的矩：

$ bb(E) [z_(mu_1) dots.h.c z_(mu_(2 m))] = sum_("所有配对") K_(mu_(k_1) mu_(k_2)) dots.h.c K_(mu_(k_(2 m - 1)) mu_(k_(2 m))) thin \, $<eq:Wick-multi>

再次重申，求和遍及 $mu$ 下的 $2 m$ 个辅助指标所有可能的不同配对，使得结果包含我们上面描述的 $\( 2 m - 1 \) ! !$ 项。和中每一项里的每个协方差因子 $K_(mu nu)$ 称为一个#strong[威克收缩]，对应辅助指标的一种特定配对。于是每一项由 $m$ 个不同的威克收缩组成，代表把所有辅助指标配对起来的一种不同方式。为了确保你理解这种配对如何运作，请回看 $2 m = 2$ 情形 @eq:Wick-second-moment——只有一个威克收缩——以及 $2 m = 4$ 情形 @eq:Wick-fourth-moment——有三种不同方式作两个威克收缩——然后试着算出 $2 m = 6$ 情形，它给出 $\( 6 - 1 \) ! ! = 15$ 种不同方式作三个威克收缩：

$ bb(E) [z_(mu_1) z_(mu_2) z_(mu_3) z_(mu_4) z_(mu_5) z_(mu_6)] = & K_(mu_1 mu_2) K_(mu_3 mu_4) K_(mu_5 mu_6) + K_(mu_1 mu_3) K_(mu_2 mu_4) K_(mu_5 mu_6) + K_(mu_1 mu_4) K_(mu_2 mu_3) K_(mu_5 mu_6) thin\
+ & K_(mu_1 mu_2) K_(mu_3 mu_5) K_(mu_4 mu_6) + K_(mu_1 mu_3) K_(mu_2 mu_5) K_(mu_4 mu_6) + K_(mu_1 mu_5) K_(mu_2 mu_3) K_(mu_4 mu_6) thin\
+ & K_(mu_1 mu_2) K_(mu_5 mu_4) K_(mu_3 mu_6) + K_(mu_1 mu_5) K_(mu_2 mu_4) K_(mu_3 mu_6) + K_(mu_1 mu_4) K_(mu_2 mu_5) K_(mu_3 mu_6) thin\
+ & K_(mu_1 mu_5) K_(mu_3 mu_4) K_(mu_2 mu_6) + K_(mu_1 mu_3) K_(mu_5 mu_4) K_(mu_2 mu_6) + K_(mu_1 mu_4) K_(mu_5 mu_3) K_(mu_2 mu_6) thin\
+ & K_(mu_5 mu_2) K_(mu_3 mu_4) K_(mu_1 mu_6) + K_(mu_5 mu_3) K_(mu_2 mu_4) K_(mu_1 mu_6) + K_(mu_5 mu_4) K_(mu_2 mu_3) K_(mu_1 mu_6) thin . $

公式 @eq:Wick-multi 就是#strong[威克定理]。把它框起来。花点时间回味一下。

#block[
… \
… \
… \

]
好。你现在已经是一位高斯大师了。呼口气，然后像 Neo 那样说：“我懂了高斯积分。”

矩的讨论到此结束，现在正是转入下一节的好时机，在那里你将学习更一般的概率分布。

== 概率、关联与统计，等等
<sec:not-Gauss>
在上一节引入高斯分布时，我们简要触及了期望与矩的概念。它们对非高斯概率分布也同样有定义，所以现在让我们重新介绍这些概念，并扩展它们的定义，着眼于理解描述宽神经网络的近高斯分布。

给定 $N$ 维随机变量 $z_mu$ 的#strong[概率分布] $p \( z \)$，我们可以通过测量 $z_mu$ 的函数来了解其统计性质。我们一般地把这类可测函数称为#strong[可观测量]，记作 $cal(O) \( z \)$。可观测量的#strong[期望值]

$ bb(E) [cal(O) \( z \)] equiv integral d^N #h(-0.17em) z med p \( z \) thin cal(O) \( z \) thin $<eq:expectation-value-definition>

刻画随机函数 $cal(O) \( z \)$ 的平均值。注意，可观测量 $cal(O) \( z \)$ 不一定是标量值函数，例如分布的二阶矩就是一个矩阵值可观测量，由 $cal(O) \( z \) = z_mu z_nu$ 给出。

从操作上说，可观测量是我们通过做实验测量、以便与描述 $z_mu$ 的底层概率分布理论模型相联系的量。具体来说，我们反复测量作为实验者自然能接触到的可观测量，收集它们的统计量，然后把这些统计量与由某个描述 $p \( z \)$ 的理论模型计算出的那些可观测量期望值预言相比较。

考虑到这一点，很自然地要问：通过测量可观测量 $cal(O) \( z \)$，我们能了解到关于底层分布 $p \( z \)$ 的哪类信息？对于先验未知的分布，是否存在一组可观测量，可以作为 $p \( z \)$ 的充分探针，使我们能利用这些信息来预言未来所有涉及 $z_mu$ 的实验结果？

考虑我们已经遇到过的一类可观测量：$z_mu$ 的#strong[矩]或#strong[#emph[M] 点关联函数]，由期望给出#footnote[在本书余下部分，我们常常使用物理学术语 #emph[$M$ 点关联函数]而不是统计学术语 #emph[矩]，尽管它们意思相同，可以互换使用。]

$ bb(E) [z_(mu_1) z_(mu_2) dots.h.c z_(mu_M)] = integral d^N #h(-0.17em) z med p \( z \) thin z_(mu_1) z_(mu_2) dots.h.c z_(mu_M) thin . $

原则上，知道一个分布的各阶 $M$ 点关联函数，就能通过泰勒展开计算任意解析可观测量 $cal(O) \( z \)$ 的期望值：

$ bb(E) [cal(O) \( z \)] = & bb(E) [sum_(M = 0)^oo frac(1, M !) sum_(mu_1 \, dots.h \, mu_M = 1)^N frac(partial^M cal(O), partial z_(mu_1) dots.h.c partial z_(mu_M)) #scale(x: 300%, y: 300%)[\|]_(z = 0) z_(mu_1) z_(mu_2) dots.h.c z_(mu_M)] thin\
= & sum_(M = 0)^oo frac(1, M !) sum_(mu_1 \, dots.h \, mu_M = 1)^N frac(partial^M cal(O), partial z_(mu_1) dots.h.c partial z_(mu_M)) #scale(x: 300%, y: 300%)[\|]_(z = 0) bb(E) [z_(mu_1) z_(mu_2) dots.h.c z_(mu_M)] thin \, $<eq:observables-and-moments>

其中最后一行利用期望的线性性质——继承自 @eq:expectation-value-definition 中积分的线性性质——把泰勒系数移到了期望之外。因此，显然所有 $M$ 点关联函数的集合就几乎完全刻画了一个概率分布。#footnote[事实上，通过拉普拉斯变换或傅里叶变换，矩提供了概率分布的对偶描述。例如，概率分布 $p \( z \)$ 的拉普拉斯变换为

$ Z_J equiv bb(E) [exp #h(-0.17em) (sum_mu J^mu z_mu)] = integral [product_mu d z_mu] med p \( z \) exp #h(-0.17em) (sum_mu J^mu z_mu) . $

与高斯情形一样，这个积分给出 $p \( z \)$ 的各阶 $M$ 点关联函数的生成函数，这意味着可以由这些关联函数重构 $Z_J$。然后可以通过逆拉普拉斯变换得到概率分布。]

然而，这种用全部关联函数给出的描述有些笨重，在操作上不可行。要可靠地估计 $M$ 点关联函数，我们必须在每次抽样时同时测量随机变量的 $M$ 个分量，并多次重复这种测量。随着 $M$ 增大，这项任务很快变得不切实际。事实上，如果我们能轻松地对所有 $M$ 进行这种测量，那么我们对 $p \( z \)$ 的理论模型就不再是有用的抽象了；由 @eq:observables-and-moments 我们早已知道所有可做实验的结果，没有什么留给我们去预言。

就这一点而言，几乎所有有用的分布都可以用有限数量的量有效地描述，从而获得简约的表示。例如，考虑方差为 $K_(mu nu)$ 的零均值 $n$ 维高斯分布。非零的 $2 m$ 点关联函数由威克定理 @eq:Wick-multi 给出：

$ bb(E) [z_(mu_1) z_(mu_2) dots.h.c z_(mu_(2 m))] = sum_("所有配对") K_(mu_(k_1) mu_(k_2)) dots.h.c K_(mu_(k_(2 m - 1)) mu_(k_(2 m))) thin \, $<eq:Wick_compact>

它们完全由方差 $K_(mu nu)$ 的 $N \( N + 1 \) \/ 2$ 个独立分量确定。方差本身可以通过测量两点关联函数来估计：

$ bb(E) [z_mu z_nu] = K_(mu nu) thin . $

这与我们把分布本身描述为“方差为 $K_(mu nu)$ 的零均值 $N$ 维高斯分布”是一致的：在其中我们只需指定同一组数 $K_(mu nu)$ 就能挑出心中所想的那个特定分布。对于零均值高斯分布，没有理由去测量或跟踪任何更高点关联函数，因为它们通过 @eq:Wick_compact 完全由方差约束。

更一般地，如果有一种系统的方法，无需做无穷多次实验就能了解非高斯概率分布，那就太好了。对于近高斯分布，一组有用的可观测量由统计学家所称的#strong[累积量]和物理学家所称的#strong[连通关联函数]给出。#footnote[在本章之外，正如我们经常使用 $M$ 点关联函数而非矩这个术语一样，我们将使用 $M$ 点连通关联函数而非累积量这个术语。当我们想指矩而不是累积量时，有时会说#emph[全关联函数]以区别于#emph[连通关联函数]。] 由于这些量的形式定义有些笨重且不直观，让我们从几个简单例子开始。

第一个累积量或连通一点关联函数与全一点关联函数相同：

$ bb(E) [z_mu] #scale(x: 120%, y: 120%)[\|]_("连通") equiv bb(E) [z_mu] thin . $<eq:C1>

这只是分布的#emph[均值]。第二个累积量或连通两点关联函数为

$ bb(E) [z_mu z_nu] #scale(x: 120%, y: 120%)[\|]_("连通") equiv & bb(E) [z_mu z_nu] - bb(E) [z_mu] bb(E) [z_nu] thin\
= & bb(E) [(z_mu - bb(E) [z_mu]) (z_nu - bb(E) [z_nu])] equiv upright("Cov") #h(-0.17em) [z_mu \, thin z_nu] thin \, $<eq:C2>

也称为分布的#emph[协方差]。注意，在连通版本中，随机变量 $z_mu$ 在平方之前先减去了均值。量 $accent(Delta z, ̂)_mu equiv z_mu - bb(E) [z_mu]$ 表示随机变量围绕其均值的#strong[涨落]。直观上，这类涨落对正的贡献与对负的贡献一样可能，$bb(E) [accent(Delta z, ̂)_mu] = bb(E) [z_mu] - bb(E) [z_mu] = 0$，所以必须平方才能估计这类涨落的大小。

此时，让我们把注意力限制在符号翻转对称 $z_mu arrow.r - z_mu$ 下不变的分布上；零均值高斯分布 @eq:multi-gauss-dis-compacter 就具有这一对称性。重要的是，我们为描述神经网络而研究的近高斯分布也将具有这种#emph[宇称对称性]。对于所有具有此对称性的偶分布，所有奇数阶矩和所有奇数点连通关联函数都消失。

有了这个限制，下一个最简单的可观测量是四阶累积量或连通四点关联函数，由下式给出：

$  & bb(E) [z_(mu_1) z_(mu_2) z_(mu_3) z_(mu_4)] #scale(x: 120%, y: 120%)[\|]_("连通") thin\
= & bb(E) [z_(mu_1) z_(mu_2) z_(mu_3) z_(mu_4)] thin\
 & - bb(E) [z_(mu_1) z_(mu_2)] bb(E) [z_(mu_3) z_(mu_4)] - bb(E) [z_(mu_1) z_(mu_3)] bb(E) [z_(mu_2) z_(mu_4)] - bb(E) [z_(mu_1) z_(mu_4)] bb(E) [z_(mu_2) z_(mu_3)] thin . $<eq:C4>

对于高斯分布，回忆威克定理 @eq:Wick_compact，最后三项恰好减去用来计算第一项的三对威克收缩，因此

$ bb(E) [z_(mu_1) z_(mu_2) z_(mu_3) z_(mu_4)] #scale(x: 120%, y: 120%)[\|]_("连通") = 0 . $<eq:C4-gaussian>

几乎可以说按设计，连通四点关联函数在高斯分布下消失，而非零值标志着偏离高斯统计。#footnote[在统计学中，单个随机变量 $z$ 的连通四点关联函数在除以方差平方归一化后称为#emph[超额峰度]。它是与高斯分布相比分布尾部的一个自然度量，也可作为离群值可能性的度量。特别地，正值表示更肥的尾，负值表示更薄的尾。] <footnote-kurtosis> 事实上，连通四点关联函数也许是衡量非高斯性的最简单指标。

现在我们有了一点直觉，可以讨论第 $M$ 个累积量或 $M$ 点连通关联函数的定义了。为完整起见，我们先给出一般定义，然后再次限制到宇称 $z_mu arrow.r - z_mu$ 下对称的分布。该定义是#emph[归纳式的]，并且有些反直觉：它把第 $M$ 阶矩用从 $1$ 阶到 $M$ 阶的连通关联函数表示：

$  & bb(E) [z_(mu_1) z_(mu_2) dots.h.c z_(mu_M)] thin\
equiv & bb(E) [z_(mu_1) z_(mu_2) dots.h.c z_(mu_M)] #scale(x: 120%, y: 120%)[\|]_("连通") thin\
 & + sum_("所有划分") bb(E) [z_(mu_(k_1^(\[ 1 \]))) dots.h.c z_(mu_(k_(nu_1)^(\[ 1 \])))] #scale(x: 300%, y: 300%)[\|]_("连通") dots.h.c bb(E) [z_(mu_(k_1^(\[ s \]))) dots.h.c z_(mu_(k_(nu_s)^(\[ s \])))] #scale(x: 300%, y: 300%)[\|]_("连通") thin \, $<eq:cumu>

其中求和遍及把 $M$ 个变量所有可能地划分成 $s > 1$ 个簇、簇大小为 $\( nu_1 \, dots.h \, nu_s \)$ 的情形，即 $\( k_1^(\[ 1 \]) \, dots.h \, k_(nu_1)^(\[ 1 \]) \) \, dots.h \, \( k_1^(\[ s \]) \, dots.h \, k_(nu_s)^(\[ s \]) \)$。通过把第 $M$ 阶矩分解成 $M$ 阶及更低阶连通关联函数乘积之和，我们看到连通 $M$ 点关联函数对应一种#emph[新的]关联类型，它不能用更低阶的连通关联函数表达。我们在上面讨论连通四点关联函数作为非高斯性的简单度量时已经看到了一个例子。

为了看清这个抽象定义如何实际运作，让我们重新审视这些例子。首先，我们平凡地恢复均值与一点连通关联函数之间的关系：

$ bb(E) [z_mu] #scale(x: 120%, y: 120%)[\|]_("连通") = bb(E) [z_mu] thin \, $

因为一个 $M = 1$ 变量无法再划分成更小的块。对于 $M = 2$，定义 @eq:cumu 给出

$ bb(E) [z_(mu_1) z_(mu_2)] = & bb(E) [z_(mu_1) z_(mu_2)] #scale(x: 120%, y: 120%)[\|]_("连通") + bb(E) [z_(mu_1)] #scale(x: 120%, y: 120%)[\|]_("连通") bb(E) [z_(mu_2)] #scale(x: 120%, y: 120%)[\|]_("连通") thin\
= & bb(E) [z_(mu_1) z_(mu_2)] #scale(x: 120%, y: 120%)[\|]_("连通") + bb(E) [z_(mu_1)] bb(E) [z_(mu_2)] thin . $

整理以用矩表示连通两点函数，我们看到这等价于先前对协方差的定义 @eq:C2。

此时，让我们再次限制到在 $z_mu arrow.r - z_mu$ 下不变的宇称对称分布，记住这意味着所有奇数点连通关联函数都将消失。对于这类分布，对 $M = 4$ 计算定义 @eq:cumu 给出

$ bb(E) [z_(mu_1) z_(mu_2) z_(mu_3) z_(mu_4)] = & bb(E) [z_(mu_1) z_(mu_2) z_(mu_3) z_(mu_4)] #scale(x: 120%, y: 120%)[\|]_("连通") thin\
 & + bb(E) [z_(mu_1) z_(mu_2)] #scale(x: 120%, y: 120%)[\|]_("连通") bb(E) [z_(mu_3) z_(mu_4)] #scale(x: 120%, y: 120%)[\|]_("连通") thin\
 & + bb(E) [z_(mu_1) z_(mu_3)] #scale(x: 120%, y: 120%)[\|]_("连通") bb(E) [z_(mu_2) z_(mu_4)] #scale(x: 120%, y: 120%)[\|]_("连通") thin\
 & + bb(E) [z_(mu_1) z_(mu_4)] #scale(x: 120%, y: 120%)[\|]_("连通") bb(E) [z_(mu_2) z_(mu_3)] #scale(x: 120%, y: 120%)[\|]_("连通") thin . $<eq:C4-reversed>

由于当均值为零时 $bb(E) [z_(mu_1) z_(mu_2)] = bb(E) [z_(mu_1) z_(mu_2)] #scale(x: 120%, y: 120%)[\|]_("连通")$，这同样只是对这类零均值分布先前连通四点关联函数表达式 @eq:C4 的重新整理。

为了看到新东西，我们继续对 $M = 6$ 计算：

$ bb(E) [z_(mu_1) z_(mu_2) z_(mu_3) z_(mu_4) z_(mu_5) z_(mu_6)] = & bb(E) [z_(mu_1) z_(mu_2) z_(mu_3) z_(mu_4) z_(mu_5) z_(mu_6)] #scale(x: 120%, y: 120%)[\|]_("连通") thin\
 & + bb(E) [z_(mu_1) z_(mu_2)] #scale(x: 120%, y: 120%)[\|]_("连通") bb(E) [z_(mu_3) z_(mu_4)] #scale(x: 120%, y: 120%)[\|]_("连通") bb(E) [z_(mu_5) z_(mu_6)] #scale(x: 120%, y: 120%)[\|]_("连通") thin\
 & + [14 med "其他" med \( 2 \, 2 \, 2 \) med "划分"] thin\
 & + bb(E) [z_(mu_1) z_(mu_2) z_(mu_3) z_(mu_4)] #scale(x: 120%, y: 120%)[\|]_("连通") bb(E) [z_(mu_5) z_(mu_6)] #scale(x: 120%, y: 120%)[\|]_("连通") thin\
 & + [14 med "其他" med \( 4 \, 2 \) med "划分"] thin \, $<eq:six-point-moment-in-terms-of-connected>

其中我们把全六点关联函数表达为连通两点、四点和六点关联函数乘积之和。整理上述表达式，并用它们的定义 @eq:C2 和 @eq:C4 表示两点与四点连通关联函数，就得到连通六点关联函数的表达式：

$  & bb(E) [z_(mu_1) z_(mu_2) z_(mu_3) z_(mu_4) z_(mu_5) z_(mu_6)] #scale(x: 120%, y: 120%)[\|]_("连通") thin\
= & bb(E) [z_(mu_1) z_(mu_2) z_(mu_3) z_(mu_4) z_(mu_5) z_(mu_6)] thin\
 & - {bb(E) [z_(mu_1) z_(mu_2) z_(mu_3) z_(mu_4)] bb(E) [z_(mu_5) z_(mu_6)] + [14 med "其他" med \( 4 \, 2 \) med "划分"]} thin\
 & + 2 {bb(E) [z_(mu_1) z_(mu_2)] bb(E) [z_(mu_3) z_(mu_4)] bb(E) [z_(mu_5) z_(mu_6)] + [14 med "其他" med \( 2 \, 2 \, 2 \) med "划分"]} thin . $<eq:C6>

这种整理对计算很有用，因为先计算分布的矩，再整理所得表达式以求出连通关联函数是简单的。

回到 @eq:six-point-moment-in-terms-of-connected，容易看出连通六点关联函数对高斯分布消失。记住连通四点关联函数对高斯分布也消失，我们看到十五个 $\( 2 \, 2 \, 2 \)$ 划分项恰好等于方程左边计算全关联函数时由威克收缩产生的十五项。事实上，把连通关联函数的一般定义 @eq:cumu 应用于零均值高斯分布，归纳可知所有 $M$ 点连通关联函数（$M > 2$）都将消失。#footnote[要看出这一点，注意若所有更高点连通关联函数都消失，则定义 @eq:cumu 等价于威克定理 @eq:Wick_compact，其中 @eq:cumu 里的非零项——划分为大小 (2, …, 2) 的簇——恰好对应 @eq:Wick_compact 中的不同配对。] 因此，连通关联函数是衡量分布偏离高斯性程度的非常自然的量。

考虑到这一点，我们终于可以把#strong[近高斯分布]定义为：所有 $M > 2$ 的连通关联函数都#emph[很小]的分布。#footnote[正如我们在 @sec:Gauss 中所讨论的，方差设定了高斯分布的尺度。对近高斯分布，我们要求所有 $2 m$ 点连通关联函数与方差的适当幂相比都是参数上小的，即示意性地 $\| bb(E) [z_(mu_1) dots.h.c z_(mu_(2 m))] \|_("连通") \| lt.double \| K_(mu nu) \|^m$。] 事实上，描述神经网络的非高斯分布通常具有如下性质：随着网络变宽，连通四点关联函数变小，更高点连通关联函数变得更小。对于这些近高斯分布，少数几个领头连通关联函数就能给出分布的简洁而准确描述，正如少数几个领头泰勒系数可以在展开点附近很好地描述一个函数。

== 近高斯分布
<sec:perturbation>
既然我们已用可测的偏离高斯统计量——即通过小而非零的连通关联函数——定义了近高斯分布，自然会问：如何把这些可观测量与分布的实际函数形式 $p \( z \)$ 联系起来？我们可以通过作用量建立这一联系。

#strong[作用量] $S \( z \)$ 是一个函数，它通过关系

$ p \( z \) prop e^(- S \( z \)) thin . $<eq:action-representation-of-distribution>

定义概率分布 $p \( z \)$。在统计学文献中，作用量 $S \( z \)$ 有时称为#emph[负对数概率]，但我们再次沿用物理文献的叫法，称它为作用量。为使 @eq:action-representation-of-distribution 作为概率分布有意义，$p \( z \)$ 需要可归一化，以便满足

$ integral d^N #h(-0.17em) z med p \( z \) = 1 thin . $

这时就轮到#emph[归一化因子]或#strong[配分函数]

$ Z equiv integral d^N #h(-0.17em) z med e^(- S \( z \)) thin $

登场了。算出配分函数后，我们可以为特定作用量 $S \( z \)$ 定义概率分布：

$ p \( z \) equiv e^(- S \( z \)) / Z thin . $<eq:general-prob-ac-map>

反过来，给定一个概率分布，我们可以关联一个作用量 $S \( z \) = - log [p \( z \)]$，直到一个可加的不确定性：该不确定性源于作用量的常数平移可以被配分函数中的乘法因子抵消。#footnote[一种约定是选择该常数，使作用量在其全局最小值处取零。]

作用量是近似某类统计过程——尤其是具有近高斯统计的过程——非常方便的方式。为了说明这一点，我们先从描述高斯分布的最简单作用量开始，然后展示如何系统地微扰它，以纳入各种非高斯性。

==== 二次作用量与高斯分布
<quadratic-action-and-the-gaussian-distribution>
既然我们已经知道高斯分布的函数形式，只需从 @eq:multi-gauss-dis-compacter 的指数中读出作用量即可：

$ S \( z \) = 1 / 2 sum_(mu \, nu = 1)^N K^(mu nu) z_mu z_nu thin \, $<eq:intro-quadratic-action-reprint>

其中再次提醒，矩阵 $K^(mu nu)$ 是方差矩阵 $K_(mu nu)$ 的逆。配分函数由我们在 @sec:Gauss 中计算的归一化积分 @eq:det_formula 给出：

$ Z = integral d^N #h(-0.17em) z med e^(- S \( z \)) = I_K = sqrt(lr(|2 pi K|)) thin . $

这个#strong[二次作用量]是最简单的可归一化作用量，并作为定义其他分布的起点。

正如接下来要展示的，对高斯分布的积分是计算近高斯分布下期望的基本构件。因此，为了区分一般期望与对高斯分布的积分，让我们引入一种特殊的#emph[左矢-右矢]或者说 $⟨dot.op⟩$ 记号，用来计算#emph[高斯]期望值。对于可观测量 $cal(O) \( z \)$，定义#strong[高斯期望]为

$ ⟨cal(O) \( z \)⟩_K equiv 1 / sqrt(lr(|2 pi K|)) integral [product_(mu = 1)^N d z_mu] exp #h(-0.17em) (- 1 / 2 sum_(mu \, nu = 1)^N K^(mu nu) z_mu z_nu) cal(O) \( z \) thin . $<eq:gauss-braket>

特别地，用这种记号，威克定理可以写成

$ ⟨z_(mu_1) z_(mu_2) dots.h.c z_(mu_(2 m))⟩_K = sum_("所有配对") K_(mu_(k_1) mu_(k_2)) dots.h.c K_(mu_(k_(2 m - 1)) mu_(k_(2 m))) thin . $<eq:Wick_compacter>

如果我们讨论的是方差为 $K_(mu nu)$ 的高斯分布，那么可以互换使用记号 $bb(E) [thin dot.op thin]$ 和 $⟨dot.op⟩_K$。如果我们讨论的是近高斯分布 $p \( z \)$，那么 $bb(E) [thin dot.op thin]$ 表示关于 $p \( z \)$ 的期望，即 @eq:expectation-value-definition。然而，在计算这种期望时，我们常会遇到高斯积分，这时就用这种左右矢记号 $⟨dot.op⟩_K$ 来简化表达式。

==== 四次作用量与微扰论
<quartic-action-and-perturbation-theory>
现在，让我们找出一个表示近高斯分布的作用量，其连通四点关联函数#emph[很小]但非零：

$ bb(E) [z_(mu_1) z_(mu_2) z_(mu_3) z_(mu_4)] #scale(x: 120%, y: 120%)[\|]_("连通") = O #h(-0.17em) (epsilon.alt) thin . $<eq:C4epsilon>

这里我们引入了一个小参数 $epsilon.alt lt.double 1$，并指出该关联函数应为 $epsilon.alt$ 阶。对于神经网络，稍后会发现扮演小参数 $epsilon.alt$ 角色的是 $1 \/ "宽度"$。

我们应该能够通过给二次作用量 @eq:intro-quadratic-action-reprint 加上一个小四次项来#emph[变形]高斯分布，从而产生小的连通四点关联函数，由此得到#strong[四次作用量]

$ S \( z \) = 1 / 2 sum_(mu \, nu = 1)^N K^(mu nu) z_mu z_nu + frac(epsilon.alt, 4 !) sum_(mu \, nu \, rho \, lambda = 1)^N V^(mu nu rho lambda) z_mu z_nu z_rho z_lambda thin \, $<eq:quartic-action-intro>

其中#strong[四次耦合] $epsilon.alt V^(mu nu rho lambda)$ 是一个 $\( N times N times N times N \)$ 维#strong[张量]，对它的四个指标完全对称。因子 $1 \/ 4 !$ 是约定性的，用来补偿由于指标对称性导致求和中的重复计数。虽然这还不是二者联系的证明，但请注意耦合 $epsilon.alt V^(mu nu rho lambda)$ 具有恰当数量的分量，足以忠实再现连通四点关联函数 @eq:C4epsilon，后者同样是一个 $\( N times N times N times N \)$ 维对称张量。至少从这个角度看，我们开了个好头。

现在让我们确立四次耦合与连通四点关联函数之间的对应关系。注意，一般而言，对非高斯作用量不可能以闭式算出任何期望值——甚至包括配分函数。因此，为了计算连通四点关联函数，我们需要使用#strong[微扰论]，把所有东西展开到小参数 $epsilon.alt$ 的一阶，其中每一项随后都可以闭式求值。既然这说起来容易做起来难，那我们就动手算。

首先计算配分函数：

$ Z = & integral [product_mu d z_mu] med e^(- S \( z \)) thin\
= & integral [product_mu d z_mu] exp #h(-0.17em) (- 1 / 2 sum_(mu \, nu) K^(mu nu) z_mu z_nu - epsilon.alt / 24 sum_(rho_1 \, dots.h \, rho_4) V^(rho_1 rho_2 rho_3 rho_4) z_(rho_1) z_(rho_2) z_(rho_3) z_(rho_4)) thin\
= & sqrt(lr(|2 pi K|)) ⟨exp #h(-0.17em) (- epsilon.alt / 24 sum_(rho_1 \, dots.h \, rho_4) V^(rho_1 rho_2 rho_3 rho_4) z_(rho_1) z_(rho_2) z_(rho_3) z_(rho_4))⟩_K thin . $

第二行我们代入了四次作用量的表达式 @eq:quartic-action-intro，最后一行我们用了高斯期望的左右矢记号 @eq:gauss-braket，方差为 $K_(mu nu)$。正如前面所说，最后一行的那个高斯期望无法闭式求值。不过，由于参数 $epsilon.alt$ 很小，我们可以把指数作泰勒展开，将配分函数表示为若干简单高斯期望之和，而这些期望可用威克定理 @eq:Wick_compacter 求值：

$ Z = & sqrt(lr(|2 pi K|)) ⟨1 - epsilon.alt / 24 sum_(rho_1 \, dots.h \, rho_4) V^(rho_1 rho_2 rho_3 rho_4) z_(rho_1) z_(rho_2) z_(rho_3) z_(rho_4) + O #h(-0.17em) (epsilon.alt^2)⟩_K thin\
= & sqrt(lr(|2 pi K|)) [1 - epsilon.alt / 24 sum_(rho_1 \, dots.h \, rho_4) V^(rho_1 rho_2 rho_3 rho_4) ⟨z_(rho_1) z_(rho_2) z_(rho_3) z_(rho_4)⟩_K + O #h(-0.17em) (epsilon.alt^2)] thin\
= & sqrt(lr(|2 pi K|)) [1 - epsilon.alt / 24 sum_(rho_1 \, dots.h \, rho_4) V^(rho_1 rho_2 rho_3 rho_4) (K_(rho_1 rho_2) K_(rho_3 rho_4) + K_(rho_1 rho_3) K_(rho_2 rho_4) + K_(rho_1 rho_4) K_(rho_2 rho_3)) + O #h(-0.17em) (epsilon.alt^2)] thin\
= & sqrt(lr(|2 pi K|)) [1 - 1 / 8 epsilon.alt sum_(rho_1 \, dots.h \, rho_4) V^(rho_1 rho_2 rho_3 rho_4) K_(rho_1 rho_2) K_(rho_3 rho_4) + O #h(-0.17em) (epsilon.alt^2)] thin . $<eq:first-order-perturbation-theory-partition-function>

在最后一行，我们利用四次耦合的总对称性并重新标记一些求和哑指标，把三个 $K^2$ 项合并到了一起。

类似地，我们来计算两点关联函数：

$  & bb(E) [z_(mu_1) z_(mu_2)] = 1 / Z integral [product_mu d z_mu] med e^(- S \( z \)) thin z_(mu_1) z_(mu_2) thin\
= & sqrt(lr(|2 pi K|)) / Z ⟨z_(mu_1) z_(mu_2) exp #h(-0.17em) (- epsilon.alt / 24 sum_(rho_1 \, dots.h \, rho_4) V^(rho_1 rho_2 rho_3 rho_4) z_(rho_1) z_(rho_2) z_(rho_3) z_(rho_4))⟩_K thin\
= & sqrt(lr(|2 pi K|)) / Z [⟨z_(mu_1) z_(mu_2)⟩_K - epsilon.alt / 24 sum_(rho_1 \, dots.h \, rho_4) V^(rho_1 rho_2 rho_3 rho_4) ⟨z_(mu_1) z_(mu_2) z_(rho_1) z_(rho_2) z_(rho_3) z_(rho_4)⟩_K + O #h(-0.17em) (epsilon.alt^2)] thin\
= & [1 + 1 / 8 epsilon.alt sum_(rho_1 \, dots.h \, rho_4) V^(rho_1 rho_2 rho_3 rho_4) K_(rho_1 rho_2) K_(rho_3 rho_4)] K_(mu_1 mu_2) thin\
 & - epsilon.alt / 24 sum_(rho_1 \, dots.h \, rho_4) V^(rho_1 rho_2 rho_3 rho_4) (3 K_(mu_1 mu_2) K_(rho_1 rho_2) K_(rho_3 rho_4) + 12 K_(mu_1 rho_1) K_(mu_2 rho_2) K_(rho_3 rho_4)) + O #h(-0.17em) (epsilon.alt^2) thin\
= & K_(mu_1 mu_2) - epsilon.alt / 2 sum_(rho_1 \, dots.h \, rho_4) V^(rho_1 rho_2 rho_3 rho_4) K_(mu_1 rho_1) K_(mu_2 rho_2) K_(rho_3 rho_4) + O #h(-0.17em) (epsilon.alt^2) thin . $<eq:second-moment-interaction>

这里，从第一行到第二行，我们代入了四次作用量表达式 @eq:quartic-action-intro，并把积分改写为高斯期望。接着，在按 $epsilon.alt$ 展开到一阶后，下一步我们把 @eq:first-order-perturbation-theory-partition-function 代入分母中的配分函数 $Z$，并用展开式 $1 \/ \( 1 - x \) = 1 + x + O #h(-0.17em) (x^2)$ 把 $1 \/ Z$ 展开到 $epsilon.alt$ 的一阶。在同一步中，我们还注意到，在高斯期望 $⟨z_(mu_1) z_(mu_2) z_(rho_1) z_(rho_2) z_(rho_3) z_(rho_4)⟩_K$ 产生的十五项中，有 $z_(mu_1)$ 与 $z_(mu_2)$ 彼此收缩的三种方式，以及它们不彼此收缩的十二种方式。再次鉴于 $V^(rho_1 rho_2 rho_3 rho_4)$ 的对称性，这是唯一重要的区分。

最后，计算全四点关联函数：

$  & bb(E) [z_(mu_1) z_(mu_2) z_(mu_3) z_(mu_4)] = 1 / Z integral [product_mu d z_mu] med e^(- S \( z \)) thin z_(mu_1) z_(mu_2) z_(mu_3) z_(mu_4) thin\
= & sqrt(lr(|2 pi K|)) / Z [⟨z_(mu_1) z_(mu_2) z_(mu_3) z_(mu_4)⟩_K - epsilon.alt / 24 sum_(rho_1 \, dots.h \, rho_4) V^(rho_1 rho_2 rho_3 rho_4) ⟨z_(mu_1) z_(mu_2) z_(mu_3) z_(mu_4) z_(rho_1) z_(rho_2) z_(rho_3) z_(rho_4)⟩_K + O #h(-0.17em) (epsilon.alt^2)] thin\
= & [1 + 1 / 8 epsilon.alt sum_(rho_1 \, dots.h \, rho_4) V^(rho_1 rho_2 rho_3 rho_4) K_(rho_1 rho_2) K_(rho_3 rho_4)] [K_(mu_1 mu_2) K_(mu_3 mu_4) + K_(mu_1 mu_3) K_(mu_2 mu_4) + K_(mu_1 mu_4) K_(mu_2 mu_3)] thin\
 & - epsilon.alt / 24 sum_(rho_1 \, dots.h \, rho_4) V^(rho_1 rho_2 rho_3 rho_4)\
 & times #scale(x: 180%, y: 180%)[\(] 3 K_(mu_1 mu_2) K_(mu_3 mu_4) K_(rho_1 rho_2) K_(rho_3 rho_4) + 12 K_(mu_1 rho_1) K_(mu_2 rho_2) K_(mu_3 mu_4) K_(rho_3 rho_4) + 12 K_(mu_3 rho_1) K_(mu_4 rho_2) K_(mu_1 mu_2) K_(rho_3 rho_4) thin\
 & med med + 3 K_(mu_1 mu_3) K_(mu_2 mu_4) K_(rho_1 rho_2) K_(rho_3 rho_4) + 12 K_(mu_1 rho_1) K_(mu_3 rho_2) K_(mu_2 mu_4) K_(rho_3 rho_4) + 12 K_(mu_2 rho_1) K_(mu_4 rho_2) K_(mu_1 mu_3) K_(rho_3 rho_4) thin\
 & med med + 3 K_(mu_1 mu_4) K_(mu_2 mu_3) K_(rho_1 rho_2) K_(rho_3 rho_4) + 12 K_(mu_1 rho_1) K_(mu_4 rho_2) K_(mu_2 mu_3) K_(rho_3 rho_4) + 12 K_(mu_2 rho_1) K_(mu_3 rho_2) K_(mu_1 mu_4) K_(rho_3 rho_4) thin\
 & quad + 24 K_(mu_1 rho_1) K_(mu_2 rho_2) K_(mu_3 rho_3) K_(mu_4 rho_4) #scale(x: 180%, y: 180%)[\)] + O #h(-0.17em) (epsilon.alt^2) thin . $<eq:full-four-point-intro>

从第一行到第二行，我们代入了四次作用量表达式 @eq:quartic-action-intro，按 $epsilon.alt$ 展开到一阶，并用左右矢记号 @eq:gauss-braket 改写。第三行，我们再次把配分函数 $Z$ 的表达式 @eq:first-order-perturbation-theory-partition-function 代入，把 $1 \/ Z$ 展开到 $epsilon.alt$ 的一阶，然后用威克定理 @eq:Wick_compacter 计算四阶与八阶高斯矩。（是的，我们知道计算 $⟨z_(mu_1) z_(mu_2) z_(mu_3) z_(mu_4) z_(rho_1) z_(rho_2) z_(rho_3) z_(rho_4)⟩_K$ 并不有趣。各项的分解仍取决于 $mu$ 型指标是否与 $rho$ 型指标收缩。）通过注意到一些项因 $1 / 8 - 3 / 24 = 0$ 而相消，而另一些项在利用两点关联函数表达式 @eq:second-moment-interaction 看到

$  & K_(mu_1 mu_2) K_(mu_3 mu_4) - epsilon.alt / 24 sum_(rho_1 \, dots.h \, rho_4) V^(rho_1 rho_2 rho_3 rho_4) (12 K_(mu_1 rho_1) K_(mu_2 rho_2) K_(mu_3 mu_4) K_(rho_3 rho_4) + 12 K_(mu_3 rho_1) K_(mu_4 rho_2) K_(mu_1 mu_2) K_(rho_3 rho_4)) thin\
 & = bb(E) [z_(mu_1) z_(mu_2)] bb(E) [z_(mu_3) z_(mu_4)] + O #h(-0.17em) (epsilon.alt^2) thin \, $

后可以很好地重新组合，我们可以简化该表达式，最终得到

$  & bb(E) [z_(mu_1) z_(mu_2) z_(mu_3) z_(mu_4)] thin\
= & bb(E) [z_(mu_1) z_(mu_2)] bb(E) [z_(mu_3) z_(mu_4)] + bb(E) [z_(mu_1) z_(mu_3)] bb(E) [z_(mu_2) z_(mu_4)] + bb(E) [z_(mu_1) z_(mu_4)] bb(E) [z_(mu_2) z_(mu_3)] thin\
 & - epsilon.alt sum_(rho_1 \, dots.h \, rho_4) V^(rho_1 rho_2 rho_3 rho_4) K_(mu_1 rho_1) K_(mu_2 rho_2) K_(mu_3 rho_3) K_(mu_4 rho_4) + O #h(-0.17em) (epsilon.alt^2) thin . $

有了全四点关联函数 @eq:full-four-point-intro 和两点关联函数 @eq:second-moment-interaction，我们终于可以把连通四点关联函数 @eq:C4 计算为

$ bb(E) [z_(mu_1) z_(mu_2) z_(mu_3) z_(mu_4)] #scale(x: 120%, y: 120%)[\|]_("连通") = - epsilon.alt sum_(rho_1 \, dots.h \, rho_4) V^(rho_1 rho_2 rho_3 rho_4) K_(mu_1 rho_1) K_(mu_2 rho_2) K_(mu_3 rho_3) K_(mu_4 rho_4) + O #h(-0.17em) (epsilon.alt^2) thin . $<eq:single-variable-connected-four-point>

这在两者都很小时显式揭示了连通四点关联函数与作用量中四次耦合之间的关系。我们看到，对于由四次作用量 @eq:quartic-action-intro 实现的近高斯分布，该分布——正如所承诺的——是#emph[近似]高斯的：耦合 $epsilon.alt V^(rho_1 rho_2 rho_3 rho_4)$ 的强度直接控制着分布偏离高斯统计的程度，这一程度由连通四点关联函数衡量。这也表明，四指标张量 $V^(rho_1 rho_2 rho_3 rho_4)$ 在分量 $z_(rho_1) z_(rho_2) z_(rho_3) z_(rho_4)$ 之间产生非平凡关联，而这些关联无法由任意一对随机变量 $z_mu z_nu$ 的关联 $K_(mu nu)$ 另行构建出来。

最后注意，连通两点关联函数 @eq:second-moment-interaction——即这个近高斯分布的协方差——也因四次耦合 $epsilon.alt V^(rho_1 rho_2 rho_3 rho_4)$ 而从其高斯值 $K_(mu_1 mu_2)$ 发生移动。因此，近高斯变形不仅产生由连通四点关联函数 @eq:single-variable-connected-four-point 衡量的复杂四点关联模式，还能修改高斯两点关联的细节。

既然我们看到如何计算近高斯分布的统计量，让我们退一步思考是什么使之成为可能。只要问题中存在一个小 $epsilon.alt lt.double 1$ 但非零 $epsilon.alt > 0$ 的无量纲参数 $epsilon.alt$，我们就能做这类微扰计算。这使微扰论在问题具有任何极端尺度——无论小#emph[还是]大——时都成为极其强大的理论分析工具。

重要的是，这与实践中从理论上理解神经网络直接相关。我们将在后面几章说明，真实网络有一个参数 $n$——一层中的神经元数——通常很大 $n gt.double 1$，但当然不是无穷 $n < oo$。这意味着我们可以按这个大参数的倒数展开描述这类网络的分布，例如 $epsilon.alt = 1 \/ n$。事实上，当参数 $n$ 很大——实践中通常如此——时，描述神经网络的分布就变成近高斯分布，从而在理论上可处理。这类展开称为#strong[1/#emph[n] 展开]或#strong[大 #emph[n] 展开]，它将成为我们学习深度学习理论原理的主要工具之一。

==== #emph[旁白]：统计独立性与相互作用
<aside-statistical-independence-and-interactions>
四次作用量 @eq:quartic-action-intro 是#strong[相互作用理论]最简单的模型之一。我们通过把四次耦合与非零连通四点关联函数的非高斯统计联系起来，显式展示了这一点。这里，让我们借助#emph[统计独立性]的概念，尝试为#emph[相互作用]提供一种直观含义。

回忆概率论：两个随机变量 $x$ 和 $y$ 统计独立，是指它们的联合分布分解为

$ p \( x \, y \) = p \( x \) p \( y \) thin . $<eq:independence-random-variables>

对于高斯分布，如果方差矩阵 $K_(mu nu)$ 是对角的，则 $z_mu$ 的不同分量之间完全没有关联；它们显然彼此统计独立。

即使 $K_(mu nu)$ 不是对角的，我们仍可以通过旋转到正确基底来解开高斯分布的关联。正如 @sec:Gauss 中所讨论的，总存在一个正交矩阵 $O$ 把协方差对角化为 $\( O K O^T \)_(mu nu) = lambda_mu delta_(mu nu)$。用变量 $u_mu equiv \( O z \)_mu$ 表示，分布看起来像

$ p \( z \) & = 1 / sqrt(lr(|2 pi K|)) exp #h(-0.17em) (- sum_(mu = 1)^N frac(u_mu^2, 2 lambda_mu)) = product_(mu = 1)^N (e^(- frac(u_mu^2, 2 lambda_mu)) / sqrt(2 pi lambda_mu)) = p #h(-0.17em) (u_1) dots.h.c p \( u_N \) thin . $<eq:gaussian-statistical-independence-day>

于是我们看到，在 $u$ 坐标基下，原来的多变量高斯分布分解为 $N$ 个统计独立的单变量高斯分布。

我们还看到，用作用量来说，统计独立性的特征是作用量分解为若干独立项之和。当存在非零非高斯耦合时，这种变量间相互作用的解开一般来说是不可能的。例如，一个正交矩阵 $O_(mu nu)$ 有 $tilde.op N^2$ 个分量用于改变基底，而四次耦合 $epsilon.alt V^(mu nu rho lambda)$ 有 $tilde.op N^4$ 个分量使随机变量相互关联，所以一般不可能把四次作用量重新表达为 $N$ 个不同变量的函数之和。由于作用量不能写成 $N$ 个分离项之和，联合分布无法分解，各分量也不会彼此独立。因此，不可能把近高斯分布分解为 $N$ 个统计独立分布的乘积。在这个意义上，#emph[相互作用]所指的就是#emph[统计独立性]的破坏。#footnote[敏锐的读者可能会问，当我们考虑 $N = 1$ 的单变量分布时，是否还存在任何相互作用，因为此时没有别的变量可与之作用。对于近高斯分布，即使 $N = 1$，我们在 @eq:second-moment-interaction 中看到分布的方差从其高斯值 $K$ 发生移动，并依赖于四次耦合 $epsilon.alt V$。在物理学中，我们说这种移动是由四次耦合 $epsilon.alt V$ 诱导的#emph[自相互作用]造成的，因为它改变了可观测量相对于我们用来比较的#emph[自由]高斯理论的值，尽管这里并没有统计独立性概念可以诉诸。

换句话说，即使作用量只涉及一项，这样的非高斯分布的配分函数或关联函数也没有闭式解；也就是说，当 $S \( z \) = frac(z^2, 2 K) + frac(1, 4 !) epsilon.alt V z^4$ 时，没有技巧能让我们精确计算形如 $e^(- S \( z \))$ 的积分。这意味着我们仍然必须借助微扰论来分析这类分布中的自相互作用。] <footnote:self-interaction>

==== 近高斯作用量
<nearly-gaussian-actions>
我们已经用一个具体例子说明了如何变形二次作用量来实现最简单的近高斯分布，现在对近高斯分布给出更一般的视角。下面我们将继续要求分布在最 $z_mu arrow.r - z_mu$ 的宇称对称性下不变。在作用量表示中，这对应于只包含偶次项。#footnote[施加这样的宇称对称性，从而作用量中没有奇次项，意味着所有奇数阶矩以及所有奇数点连通关联函数都将消失。]

记住这一限制，但除此之外非常一般地，我们可以通过#emph[变形]高斯作用量来表达#strong[非高斯分布]：

$ S \( z \) = 1 / 2 sum_(mu \, nu = 1)^N K^(mu nu) z_mu z_nu + sum_(m = 2)^k frac(1, \( 2 m \) !) sum_(mu_1 \, dots.h \, mu_(2 m) = 1)^N s^(mu_1 dots.h.c mu_(2 m)) z_(mu_1) dots.h.c z_(mu_(2 m)) thin \, $<eq:schematic-action-decomposition>

其中因子 $1 \/ \( 2 m \) !$ 是约定性的，用来补偿由于系数 $s^(mu_1 dots.h.c mu_(2 m))$ 中指标 $mu_1 \, dots.h \, mu_(2 m)$ 的隐含对称性（来自变量乘积 $z_(mu_1) dots.h.c z_(mu_(2 m))$ 的置换对称性）导致的求和重复计数。作用量非高斯部分的项数由整数 $k$ 控制。如果 $k$ 无界，那么 $S \( z \)$ 就是任意偶函数，而 $p \( z \)$ 可以是任意宇称对称分布。当展开多项式 $S \( z \)$ 截断到相当小的阶数 $k$——比如四次作用量的 $k = 2$——就能很好地表示所关心的统计过程时，作用量最为有用。

系数 $s^(mu_1 dots.h.c mu_(2 m))$ 一般称为#strong[非高斯耦合]，它们控制 $z_mu$ 的#strong[相互作用]。#footnote[类似地，作用量中的系数 $K^(mu nu)$ 有时称为#emph[二次耦合]，因为二次作用量中分量 $z_mu$ 与分量 $z_nu$ 的#emph[耦合]导致非平凡的#emph[关联]，即 $upright("Cov") #h(-0.17em) [z_mu \, thin z_nu] = K_(mu nu)$。] 特别地，作用量中一起出现的特定分量 $z_mu$ 的乘积，与这些变量之间连通关联的存在之间有直接对应关系；@eq:schematic-action-decomposition 中项的阶数直接贡献到该阶的连通关联函数。我们在 @eq:single-variable-connected-four-point 中看到了一个例子，它把四次项与连通四点关联函数联系起来。这样，耦合给出了一种非常直接的方式来控制非高斯关联的阶数和模式，而作用量的总体阶数则提供了一种系统地纳入越来越复杂关联模式的方式。

如果你还记得 @sec:not-Gauss，我们把近高斯分布定义为所有这类连通关联函数都很小的分布。等价地，从作用量视角说，近高斯分布就是作用量具有 @eq:schematic-action-decomposition 形式、且所有耦合 $s^(mu_1 dots.h.c mu_(2 m))$ 对所有 $1 lt.eq m lt.eq k$ 都是参数上小的非高斯分布：

$ \| s^(mu_1 dots.h.c mu_(2 m)) \| lt.double \| K^(mu nu) \|^m thin \, $<eq:parametrical-small-world>

鉴于指标不匹配，这个方程有些示意性。#footnote[尽管如此，这个示意性方程在量纲上是一致的。为了支持这一说法，让我们简要介绍#emph[量纲分析]：设随机变量 $z_mu$ 具有量纲 $zeta$，记作 $\[ z_mu \] = zeta^1$。所谓#emph[量纲]，你应当想到类似长度单位的东西，例如我们把表达式 $\[ z_mu \] = zeta^1$ 读作“$z$ 的一个分量以 $zeta$ 为单位计量”。具体单位是任意的：例如对于长度，我们可以选择 `米`、`英寸` 或 `秒差距`，只要用的是长度单位，而#emph[不是]比如 `米`$""^2$，后者将是面积单位。重要的是，我们不能把量纲不同的量相加或相等：把长度加到面积上没有逻辑意义。这类似于计算机科学中的#emph[类型安全]概念，例如我们不应把 `str` 类型变量加到 `int` 类型变量上。

现在，由于作用量 $S \( z \)$ 是指数 $p \( z \) prop e^(- S \( z \))$ 的宗量，它必须是#emph[无量纲的]；否则指数 $e^(- S) = 1 - S + S^2 / 2 + dots.h$ 将违反我们刚才描述的量纲相加规则。由作用量的无量纲要求，我们推知逆协方差矩阵的量纲为 $\[ K^(mu nu) \] = zeta^(- 2)$，而协方差本身的量纲为 $\[ K_(mu nu) \] = zeta^2$。类似地，@eq:schematic-action-decomposition 中所有非高斯耦合的量纲为 $\[ s^(mu_1 dots.h.c mu_(2 m)) \] = zeta^(- 2 m)$。因此 @eq:parametrical-small-world 两边具有相同量纲，使这个方程在量纲上一致。

更具体地，考虑四次作用量 @eq:quartic-action-intro。如果我们让四次耦合的张量部分具有量纲 $\[ V^(mu nu rho lambda) \] = zeta^(- 4)$，那么参数 $epsilon.alt$ 就是无量纲的，正如所称。这意味着我们可以一致地把 $epsilon.alt$ 与 1 比较，其参数小性 $epsilon.alt lt.double 1$ 意味着完整四次耦合 $epsilon.alt V^(mu nu rho lambda)$ 远小于二次耦合的平方，并且连通四点关联函数 @eq:single-variable-connected-four-point 远小于连通两点关联函数 @eq:second-moment-interaction 的平方。] <foot:dimensional-analysis> 重要的是，比较对象是逆方差或二次耦合 $K^(mu nu)$ 的适当幂，因为正如我们已经解释的，方差设定了高斯分布的尺度，而我们正是在把近高斯分布与高斯分布相比较。

正如我们将在 @ch:ngp 中看到的，宽神经网络由近高斯分布描述。特别地，我们将发现这类网络由一类特殊的近高斯分布描述，其连通关联函数#emph[按层级]小，标度为

$ bb(E) [z_(mu_1) dots.h.c z_(mu_(2 m))] #scale(x: 120%, y: 120%)[\|]_("连通") = O \( epsilon.alt^(m - 1) \) thin \, $<eq:connected-correlator-hierarchy>

同一个参数 $epsilon.alt$ 控制各阶 $2 m$ 点连通关联函数的不同标度。重要的是，随着 $epsilon.alt$ 变小，来自更高点连通关联函数的非高斯性在参数上变得越来越不重要。

这意味着，对于具有层级标度 @eq:connected-correlator-hierarchy 的近高斯分布，我们可以通过在 $epsilon.alt$ 的某个固定阶数处#emph[截断]作用量，一致地近似该分布。具体而言，我们可以用形如 @eq:schematic-action-decomposition 的作用量来忠实表示直到 $O \( epsilon.alt^(k - 1) \)$ 阶的所有关联，忽略 $O \( epsilon.alt^k \)$ 阶及更高阶的连通关联。只要 $epsilon.alt$ 足够小且 $k$ 足够高使 $O \( epsilon.alt^k \)$ 可忽略，所得作用量就为所关心的统计过程提供了有用而有效的描述。

实践中，截断到 $k = 2$ 的四次作用量 @eq:quartic-action-intro 足以让我们建模现实的有限宽神经网络。这个四次作用量捕捉了近高斯分布与高斯分布之间重要的#emph[定性]差异，纳入了随机变量不同分量之间的非平凡相互作用。此外，截断到 $O #h(-0.17em) (epsilon.alt)$ 与截断到 $O #h(-0.17em) (epsilon.alt^2)$ 的近高斯分布统计量 @eq:connected-correlator-hierarchy 之间的差异主要是#emph[定量的]：两种情形下都有非平凡的非高斯关联，但高阶关联的模式只在小程度上不同，差异被 $O #h(-0.17em) (epsilon.alt^2)$ 压低。这样，由四次作用量表示的分布足够复杂，能够捕捉神经网络中最显著的非高斯效应，同时又足够简单，在解析上可处理。
