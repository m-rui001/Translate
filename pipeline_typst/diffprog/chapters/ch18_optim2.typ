#import "../template.typ": *

= 二阶优化
<chap:optim2>

我们在本章中回顾迭代形式为 $ bold(w)^(t + 1) colon.eq bold(w)^t - gamma^t B^t nabla L \( bold(w)^t \) \, $ 的方法，其中 $gamma^t$ 是步长，$B^t$ 是一个涉及二阶导数的预条件矩阵。

== 牛顿法
<optim:sec:newton>
=== 变分视角
<变分视角>
我们在 #link(<optim:eq:gd_variational>)[式 (17.2)] 中看到，梯度下降可以从变分视角得到启发：在该视角下，我们使用由当前梯度得到的、目标函数在当前迭代点附近的线性近似。 类似地，如果我们不仅能访问梯度，还能访问目标函数的海森矩阵，我们就可以使用目标函数在当前迭代点附近的二次近似。 更准确地说，给定函数 $L \( bold(w) \)$，我们可以考虑最小化 $L \( bold(w) \)$ 在当前迭代点 $bold(w)^t$ 附近的二阶泰勒近似， $ L \( bold(w) \) approx L \( bold(w)^t \) + chevron.l nabla L \( bold(w)^t \) \, bold(w) - bold(w)^t chevron.r + 1 / 2 chevron.l bold(w) - bold(w)^t \, nabla^2 L \( bold(w)^t \) \( bold(w) - bold(w)^t \) chevron.r . $ #strong[牛顿法]就是在当前迭代点 $bold(w)^t$ 附近迭代地最小化这一二次近似，即

#eqblock("(18.1)", $ bold(w)^(t + 1) = "arg min"_(bold(w) in cal(W)) L \( bold(w)^t \) + chevron.l nabla L \( bold(w)^t \) \, bold(w) - bold(w)^t chevron.r + 1 / 2 chevron.l bold(w) - bold(w)^t \, nabla^2 L \( bold(w)^t \) \( bold(w) - bold(w)^t \) chevron.r . $) <optim:eq:newton>

如果海森矩阵在 $bold(w)^t$ 处是正定的，记作 $nabla^2 L \( bold(w)^t \) succ 0$，那么该最小值是良定义且唯一的（例如当 $L$ 严格凸时就是这种情况）。此时迭代点可以解析地写为 $ bold(w)^(t + 1) = bold(w)^t - nabla^2 L \( bold(w)^t \)^(- 1) nabla L \( bold(w)^t \) . $ 如果海森矩阵不是正定的，最小值可能没有定义。忽视这一问题而直接采用解析表达式可能是危险的，因为例如当该二次函数严格凹（即 $nabla^2 L \( bold(w) \) prec 0$）时，这相当于在计算二次函数的最大值而非最小值。

=== 正则化牛顿法
<正则化牛顿法>
规避这一问题的一个简单技巧是给海森矩阵加上一个正则化项。也就是说，从变分的观点出发，我们可以加入一个邻近项 $1 / 2 parallel bold(w) - bold(w)^t parallel_2^2$， 鼓励迭代点保持在当前 $bold(w)^t$ 附近。这一正则化牛顿法的迭代点于是具有如下形式 $ bold(w)^(t + 1) = "arg min"_(bold(w) in cal(W)) med & L \( bold(w)^t \) + chevron.l nabla L \( bold(w)^t \) \, bold(w) - bold(w)^t chevron.r + 1 / 2 chevron.l bold(w) - bold(w)^t \, nabla^2 L \( bold(w)^t \) \( bold(w) - bold(w)^t \) chevron.r\
 & + eta^t / 2 parallel bold(w) - bold(w)^t parallel_2^2 \, $ 其中 $eta^t$ 控制正则化强度。 假设 $eta^t > 0$ 足够大，使得 $nabla^2 L \( bold(w)^t \) + eta^t "I"$ 为正定，则有 $ bold(w)^(t + 1) = bold(w)^t - bold(d)^t \, $ 其中我们定义了方向

#eqblock("(18.2)", $ bold(d)^t colon.eq \( nabla^2 L \( bold(w)^t \) + eta^t "I" \)^(- 1) nabla L \( bold(w)^t \) . $) <optim:eq:reg_newton_direction>

规避这一问题的其他技巧包括使用三次正则化，以及通过阈值化特征值或取其绝对值来修改海森矩阵的谱分解。有兴趣的读者可参阅例如 @nesterov2018lectures@wright1999numerical 以了解更多细节。

=== 近似方向
<近似方向>
我们注意到实现这类二阶优化算法的一个主要障碍：即使我们能免费获得目标函数的海森矩阵，且该海森矩阵是正定的，精确计算 #link(<optim:eq:reg_newton_direction>)[式 (18.2)] 中的方向 $bold(d)^t$ 也需要用梯度 $nabla L \( bold(w)^t \)$ 计算一次逆海森矩阵-向量积（IHVP）。精确地做到这一点 需要求解线性方程组 $ \( nabla^2 L \( bold(w)^t \) + eta^t "I" \) bold(d)^t = nabla L \( bold(w)^t \) \, $ 其先验复杂度为 $O \( P^3 \)$ 时间。然而在实践中，我们可以近似地计算 IHVP，如 #link(<higher:sec:ihvp>)[第 9.4 节] 中所解释的。

=== 收敛性保证
<收敛性保证>
虽然实现牛顿法带来更高的计算代价，但它也能享有更快的收敛速率。简言之，如果牛顿法初始化于一个足够接近 $mu$-强凸且海森矩阵为 $M$-Lipschitz 连续的函数的最小化子 $bold(w)^star.op$ 的点 $bold(w)^0 in cal(W)$（即 $parallel bold(w)^0 - bold(w)^(*) parallel_2 lt.eq frac(2 mu, 3 M)$），那么牛顿法以二次速率收敛 @nesterov2018lectures，即 $R \( t \) lt.eq O \( exp \( - 2^t \) \)$（关于性能保证的简要介绍见 #link(<optim:sec:perf>)[第 16.5 节]）。这远优于梯度下降。这样的效率推动了内点法的发展，后者借助对数障碍罚项的使用，成为约束优化领域的一项突破~@nesterov2018lectures。

=== 线搜索
<线搜索>
在实践中，我们可能无法获得足够接近最小化子的初始点。在这种情况下，即使对于牛顿步是良定义的严格凸函数，取 $bold(w)^(t + 1) = bold(w)^t - bold(d)^t$ 也可能无法保证目标函数值下降。 尽管如此，方向 $bold(d)^t$ 可能定义了如下所定义的下降方向。

#thmbox("定义", "18.1")[
#strong[下降方向]#h(0.5em) 若存在正步长 $gamma > 0$ 使得 $ L \( bold(w) - gamma bold(d) \) lt.eq L \( bold(w) \) \, $ 则点 $bold(d) in cal(W)$ 定义了目标函数 $L$ 在 $bold(w)$ 处的一个#strong[下降方向] $- bold(d)$。 如果 $L$ 可微，则当 $chevron.l - bold(d) \, nabla L \( bold(w) \) chevron.r < 0$ 时，$- bold(d)$ 是一个下降方向。
] <optim:rem:descent_dir>
对于不带正则化的牛顿法， 只要 $nabla L \( bold(w)^t \) eq.not 0$ 且 $nabla^2 L \( bold(w)^t \) succ 0$，$bold(d)^t = nabla^2 L \( bold(w)^t \)^(- 1) nabla L \( bold(w)^t \)$ 就是 $bold(w)^t$ 处的一个下降方向。如果 $nabla^2 L \( bold(w)^t \) succ.not 0$，选取 $eta^t > 0$ 使得 $nabla^2 L \( bold(w)^t \) + eta^t "I" succ 0$，也能保证 $bold(d)^t = - \( nabla^2 L \( bold(w)^t \) + eta^t "I" \)^(- 1) nabla L \( bold(w)^t \)$ 是一个下降方向（只要 $nabla L \( bold(w)^t \) eq.not 0$）。于是牛顿法通常配备一种线搜索方法，尝试采取如下形式的步 $ bold(w)^(t + 1) = bold(w)^t - gamma^t bold(d)^t $ 其中 $gamma^t$ 取为 ${ rho^tau \, tau in bb(N) }$（$rho in \( 0 \, 1 \)$）中最大的步长，直到目标函数满足充分下降条件，例如对 $c in \( 0 \, 1 \)$， $ L \( bold(w)^t - gamma^t bold(d)^t \) lt.eq L \( bold(w)^t \) - c gamma^t chevron.l nabla L \( bold(w)^t \) \, nabla^2 L \( bold(w)^t \)^(- 1) nabla L \( bold(w)^t \) chevron.r . $ 对于强凸函数，这样的实现表现出两个阶段：第一阶段中牛顿步通过使用步长 $gamma^t < 1$ 被"阻尼"，第二阶段是超快收敛阶段，其中取步长 $gamma^t = 1$，目标函数下降非常快。即使远离最优点，牛顿方向也能有利地适应目标函数的局部几何，从而相比普通梯度下降加速收敛，如下文所解释。

=== 几何解释
<几何解释>
为了理解牛顿法相比梯度下降的高效性，考虑一个简单二次函数的最小化 $ L \( bold(w) \) = 1 / 2 a w_1^2 + 1 / 2 b w_2^2 $ 其中 $a gt.double b gt.eq 0$，如 #link(<optim:fig:newton>)[图 18.1] 所示。梯度下降沿着方向 $nabla L \( bold(w) \) = \( a w_1 \, b w_2 \)^top$ 移动，其步长受第一个坐标方向变化的限制，从而产生一些振荡。如果我们简单地将梯度按 $\( a \, b \)$ 缩放，即采取如下形式的步 $ bold(w)^(t + 1) = bold(w)^t - gamma "diag" \( a^(- 1) \, b^(- 1) \) nabla L \( bold(w)^t \) \, $ 那么两个坐标方向的变化都会被归一化为一，步长可以直接取 $gamma = 1$，从而直接得到 $bold(w)^star.op$。换言之，通过使方向几何与目标函数所诱导的几何相适应，我们可以避免振荡。

这正是牛顿法所做的：利用海森矩阵的逆来修改梯度方向。形式化地，在第 $t$ 次迭代，考虑修改后的目标函数 $ tilde(L) \( bold(v) \) = L \( A bold(v) \) med upright("其中") med A = nabla^2 L \( bold(w)^t \)^(- 1 \/ 2) \, $ 其中 $L$ 严格凸，$A$ 是海森矩阵的逆矩阵平方根。容易验证，一个牛顿步等价于在 $tilde(L)$ 上的一步梯度步，即 $ bold(v)^(t + 1) = bold(v)^t - nabla tilde(L) \( bold(v)^t \) med arrow.l.r.double med bold(w)^(t + 1) = bold(w)^t - \( nabla^2 L \( bold(w)^t \) \)^(- 1) nabla L \( bold(w)^t \) $ 其中 $ bold(w)^t = A bold(v)^t = nabla^2 L \( bold(w)^t \)^(- 1 \/ 2) bold(v)^t . $ 在 $A$ 所诱导的几何下，目标函数的条件数通常更好，如 #link(<optim:fig:newton>)[图 18.1] 所示。这解释了牛顿法的高效性。特别地，对于任何强凸二次函数，一个牛顿步即可在一次迭代内到达最优点，而梯度步可能需要多得多的迭代次数。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/optim/fig/newton.pdf", width: 88%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 18.1* #h(0.4em) 左：用梯度下降最小化二次函数 $L \( bold(w) \) colon.eq 1 / 2 a w_1^2 + 1 / 2 b w_2^2$。当 $a gt.double b gt.eq 0$ 时，梯度下降通常会发生振荡。右：用牛顿法最小化相当于改变问题的几何以避免振荡。]]
] <optim:fig:newton>

=== 随机牛顿法
<随机牛顿法>
现在考虑期望损失 $ min_(bold(w) in cal(W)) med L \( bold(w) \) colon.eq bb(E)_(S tilde.op rho) [L \( bold(w) \; S \)] . $ 在这种情况下，可以像构造梯度估计那样构造海森矩阵的估计，利用 $ bb(E)_(S tilde.op rho) [nabla^2 L \( bold(w) \; S \)] = nabla^2 L \( bold(w) \) . $ 于是我们记 $ g \( bold(w) \; S \) approx nabla L \( bold(w) \) \, quad H \( bold(w) \; S' \) approx nabla^2 L \( bold(w) \) $ 分别为梯度和海森矩阵的随机估计，其中 $S \, S'$ 独立地取自 $rho$ 或取自具有不同小批量规模的小批量近似。一种#strong[随机牛顿法]的实现可以是 $ bold(w)^(t + 1) = bold(w)^t - gamma^t \( H \( bold(w)^t \; S' \) + eta^t "I" \)^(- 1) g \( bold(w)^t \; S \) \, $ 其中 $eta^t gt.eq 0$ 使得 $\( H \( bold(w)^t \; S' \) + eta^t "I" \)^(- 1) succ 0$，而 $gamma^t$ 可以固定或选取以满足某种充分下降条件。有兴趣的读者可参阅例如 @xu2020second 以了解更多细节与变体。

== 高斯-牛顿法
<optim:sec:gauss_newton>
牛顿法~#link(<optim:eq:newton>)[(18.1)] 对于非凸目标函数通常没有良好的定义，因为海森矩阵在当前迭代点处可能不是正定的。 我们在 #link(<higher:sec:gnvp>)[第 9.2 节] 中看到，高斯-牛顿矩阵可用于定义海森矩阵的半正定近似。 这里，我们从变分与#strong[部分线性化]的视角重新审视高斯-牛顿法。虽然原始的高斯-牛顿法源于非线性最小二乘，但我们将首先描述其向任意凸损失函数的推广，因为它既更一般又更容易解释。

=== 外层函数精确的情形
<外层函数精确的情形>
考虑如下形式的复合目标函数 $ L \( bold(w) \) colon.eq ell \( f \( bold(w) \) \) \, $ 其中 $ell : cal(M) arrow.r bb(R)$ 是一个#strong[凸]函数，例如作用在给定样本上的凸损失函数，而 $f : cal(W) arrow.r cal(M)$ 是一个#strong[非线性]函数，例如一个参数为 $bold(w) in cal(W)$ 的神经网络，并在同一样本上求值。 我们看到，梯度下降和牛顿法分别相当于使用 $L \( bold(w) \)$ 在当前迭代点 $bold(w)^t$ 附近的#strong[线性]近似和#strong[二次]近似。作为两者之间的折中，高斯-牛顿法使用 $f$ 在 $bold(w)^t$ 附近的线性化 $ f \( bold(w) \) approx f \( bold(w)^t \) + partial f \( bold(w)^t \) \( bold(w) - bold(w)^t \) $ 但保持 $ell$ 不变，从而得到目标函数 $ bold(w)^(t + 1) & colon.eq "arg min"_(bold(w) in cal(W)) ell \( f \( bold(w)^t \) + partial f \( bold(w)^t \) \( bold(w) - bold(w)^t \) \)\
 & = "arg min"_(bold(w) in cal(W)) ell \( partial f \( bold(w)^t \) bold(w) + f \( bold(w)^t \) - partial f \( bold(w)^t \) bold(w)^t \)\
 & = "arg min"_(bold(w) in cal(W)) ell \( J^t bold(w) + bold(delta)^t \) \, $ 其中我们定义了简写 $J^t colon.eq partial f \( bold(w)^t \)$ 和 $bold(delta)^t colon.eq f \( bold(w)^t \) - partial f \( bold(w)^t \) bold(w)^t$。 我们称 $ell \( J^t bold(w) + bold(delta)^t \)$ 为 $L = ell compose f$ 在 $bold(w)^t$ 处的#strong[部分线性化]， 以区别于梯度下降中所用的 $L$ 的完全线性化。

由于凸函数与线性函数的复合仍是凸函数， 即使 $L \( bold(w) \)$ 非凸，该目标函数也是#strong[凸]的。 在实践中，我们常常加入一个近端项作为正则化，从而定义

#eqblock("(18.3)", $ bold(w)^(t + 1) colon.eq "arg min"_(bold(w) in cal(W)) ell \( J^t bold(w) + bold(delta)^t \) + eta^t / 2 parallel bold(w) - bold(w)^t parallel_2^2 . $) <optim:eq:modified_gauss_newton>

我们可以把这个更新看作#strong[近端点]更新的近似 $ "arg min"_(bold(w) in cal(W)) L \( bold(w) \) + eta^t / 2 parallel bold(w) - bold(w)^t parallel_2^2 \, $ 其中 $L \( bold(w) \)$ 已被其部分线性化所替代。 使用基于梯度的求解器求解 #link(<optim:eq:modified_gauss_newton>)[式 (18.3)] 需要计算 $bold(w) mapsto ell \( J^t bold(w) + bold(delta)^t \)$ 的梯度， 即 $bold(w) mapsto \( J^t \)^(*) nabla ell \( J^t bold(w) + bold(delta)^t \)$。 因此，用自动微分计算该梯度需要执行一次前向传播来计算 JVP $J^t bold(w)$，以及一次反向传播来计算 VJP $\( J^t \)^(*) nabla ell \( bold(z) \)$。关于这些算子的介绍见 #link(<diff:sec:jvp_vjp>)[第 2.3 节]，关于自动微分的介绍见 #link(<chap:auto_diff>)[第 8 章]。

采用任意凸外层损失的高斯-牛顿方法通常被称为修正高斯-牛顿（modified Gauss-Newton）@nesterov2007modified 或 prox-linear @drusvyatskiy2019efficiency。经典的高斯-牛顿方法与 Levenberg-Marquardt 方法 @levenberg1944method@marquardt1963algorithm 源于非线性最小二乘，并在 $ell \( bold(z) \)$ 为二次函数时得到恢复 @kelley1995iterative，例如 $ell \( bold(z) \) colon.eq 1 / 2 parallel bold(z) - bold(y) parallel_2^2$，其中 $bold(y)$ 为某个参考目标。经典的高斯-牛顿方法对应于不使用正则化（即 $eta^t = 0$），而 Levenberg-Marquardt 方法使用正则化（通常称为阻尼，可能在迭代过程中改变 $eta^t$）。关于不同变体的综述，可参见例如~@messerer2021survey。

=== 使用近似外层函数
<使用近似外层函数>
高斯-牛顿方法的另一种变体是将凸损失 $ell$ 替换为其在 $bold(z)^t colon.eq f \( bold(w)^t \)$ 处的二次近似， $ q^t \( bold(z) \) colon.eq ell \( bold(z)^t \) + chevron.l nabla ell \( bold(z)^t \) \, bold(z) - bold(z)^t chevron.r + 1 / 2 chevron.l bold(z) - bold(z)^t \, nabla^2 ell \( bold(z)^t \) \( bold(z) - bold(z)^t \) chevron.r approx ell \( bold(z) \) $ 并据此定义更新 $ bold(w)^(t + 1) colon.eq "arg min"_(bold(w) in cal(W)) q^t \( J^t bold(w) + bold(delta)^t \) + eta^t / 2 parallel bold(w) - bold(w)^t parallel_2^2 . $ 注意，$ell$ 已被替换为其二次近似 $q^t$。与 #link(<optim:eq:newton>)[式 (18.1)] 中牛顿法的目标函数在 $f$ 为非线性时先验地是一个#strong[非凸二次函数]不同，该目标函数总是一个#strong[凸二次函数]。简单的计算表明 $ bold(w)^(t + 1) = "arg min"_(bold(w) in cal(W)) med & L \( bold(w)^t \) + chevron.l bold(q)^t \, J^t \( bold(w) - bold(w)^t \) chevron.r\
 & + 1 / 2 chevron.l bold(w) - bold(w)^t \, \( J^t \)^(*) Q^t J^t \( bold(w) - bold(w)^t \) chevron.r + eta^t / 2 parallel bold(w) - bold(w)^t parallel_2^2 $ 其中 $bold(q)^t colon.eq nabla ell \( f \( bold(w)^t \) \) in cal(M) = bb(R)^Z \, Q^t colon.eq nabla^2 ell \( f \( bold(w)^t \) \) in bb(R)^(Z times Z) .$ 闭式解为 $ bold(w)^(t + 1) & = bold(w)^t - \( \( J^t \)^(*) Q^t J^t + eta^t "I" \)^(- 1) \( J^t \)^(*) bold(q)^t\
 & = bold(w)^t - \( nabla_(upright(G N))^2 \( ell compose f \) \( bold(w)^t \) + eta^t "I" \)^(- 1) nabla L \( bold(w)^t \) \, $ 其中我们使用了 $L = ell compose f$ 的（广义）#strong[高斯-牛顿矩阵]，其定义见 #link(<higher:sec:gnvp>)[第 9.2 节]。

=== 线搜索
<线搜索-1>
与牛顿法类似，高斯-牛顿方法的迭代序列在单独使用时可能发散。然而，方向 $- \( nabla_(upright(G N))^2 \( ell compose f \) \( bold(w)^t \) + eta^t "I" \)^(- 1) nabla L \( bold(w)^t \)$ 对任意 $eta^t > 0$ 都定义了一个下降方向，并可与步长 $gamma^t$（通常通过线搜索选取）相结合，得到如下形式的迭代： $ bold(w)^(t + 1) = bold(w)^t - gamma^t \( nabla_(upright(G N))^2 \( ell compose f \) \( bold(w)^t \) + eta^t "I" \)^(- 1) nabla L \( bold(w)^t \) . $

=== 随机高斯-牛顿方法
<随机高斯-牛顿方法>
在深度学习中，目标函数通常由损失函数与网络函数的复合在样本上的期望构成： $ L \( bold(w) \) = bb(E)_(S tilde.op rho) \[ L \( bold(w) \; S \) \] = bb(E)_(\( X \, Y \) tilde.op rho) \[ ell \( f \( bold(w) \; X \) \; Y \) \] $ 其中 $S = \( X \, Y \)$ 表示输入 $X$ 与其对应标签 $Y$ 组成的样本对。在这种情况下，正如 #link(<higher:sec:gnvp>)[第 9.2 节] 中已经研究过的，高斯-牛顿矩阵 $nabla_(upright(G N))^2 L$ 是各个高斯-牛顿矩阵的期望： $ nabla_(upright(G N))^2 L \( bold(w) \; bold(x) \, bold(y) \) & colon.eq partial f \( bold(w) \; bold(x) \)^top nabla^2 ell \( f \( bold(w) \; bold(x) \) \) partial f \( bold(w) \; bold(x) \) \,\
nabla_(upright(G N))^2 L \( bold(w) \) & colon.eq bb(E)_(\( X \, Y \) tilde.op rho) \[ nabla_(upright(G N))^2 L \( bold(w) \; bold(x) \, bold(y) \) \] . $ 我们可以分别用 $bold(g) \( bold(w) \; S \) approx nabla L \( bold(w) \)$ 和 $G \( bold(w) \; S' \) approx nabla_(upright(G N))^2 L \( bold(w) \)$（其中 $S \, S' tilde.op rho$）来估计梯度与高斯-牛顿矩阵，或使用小批量近似。因此，#strong[随机]高斯-牛顿方法执行如下迭代： $ bold(w)^(t + 1) colon.eq bold(w)^t - gamma^t \( G \( bold(w)^t \; S' \) + eta^t "I" \)^(- 1) bold(g) \( bold(w)^t \; S \) \, $ 其中 $eta^t gt.eq 0$，$gamma^t$ 可固定或按某个准则选取。

== 自然梯度下降
<optim:sec:nat_grad>
自然梯度下降~@amari1998natural 遵循与梯度下降类似的原理：在当前迭代点处对目标函数进行线性化，并在邻近项的约束下最小化该近似。它与梯度下降的区别在于邻近项的选取：它不使用#strong[参数]之间的平方欧氏距离，而是使用这些参数所定义的#strong[概率分布]之间的 KL 散度。

#heading(level: 4, numbering: none)[负对数似然]
<负对数似然>
我们考虑如下形式的目标函数： $ min_(bold(w) in cal(W)) L \( bold(w) \) = bb(E)_(S tilde.op rho) [L \( bold(w) \; S \)] = bb(E)_(S tilde.op rho) [- log q_(bold(w)) \( S \)] \, $ 其中 $rho$ 是未知的数据分布（但我们可以从中采样），而 $q_(bold(w))$ 是由 $bold(w)$ 参数化的概率分布。正如 #link(<chap:proba_learn>)[第 3 章] 中所回顾的，负对数似然可以用作损失函数（许多损失函数都可以从这一视角来理解，包括平方损失与 logistic 损失）。在无监督设定下，$S = Y$，我们直接使用 $q_(bold(w)) \( Y \)$。在监督设定下，$S = \( X \, Y \)$，我们利用乘积法则 $bb(P) \( X \, Y \) = bb(P) \( X \) bb(P) \( Y \| X \)$ 将 $q_(bold(w)) \( S \)$ 参数化为 $ q_(bold(w)) \( bold(x) \, bold(y) \) colon.eq rho_X \( bold(x) \) p_(bold(theta)) \( bold(y) \) \, $ 其中 $rho_X$ 是 $X$ 的边缘分布，$p_(bold(theta)) \( bold(y) \)$ 是某个概率分布的 PMF/PDF，而 $bold(theta) = f \( bold(w) \; bold(x) \)$ 例如是参数为 $bold(w) in cal(W)$、输入为 $bold(x) in cal(X)$ 的神经网络。

=== 变分视角
<变分视角-1>
自然梯度下降的动机来自如下形式的更新： $ bold(w)^(t + 1) = "arg min"_(bold(w) in cal(W)) L \( bold(w)^t \) + chevron.l nabla L \( bold(w)^t \) \, bold(w) - bold(w)^t chevron.r + upright(K L) \( q_(bold(w)^t) \, q_(bold(w)) \) \, $ 其中 $upright(K L) \( p \, q \) colon.eq integral p \( bold(z) \) log frac(p \( bold(z) \), q \( bold(z) \)) d bold(z)$ 是 KL 散度。与梯度下降不同，这里的邻近项是当前分布 $q_(bold(w)^t)$ 与候选概率分布 $q_(bold(w))$ 之间的 KL 散度。上述问题一般是难以求解的，因为 KL 散度可能没有闭式表达式。不过，可以证明 @amari1998natural 其二次近似具有简单的形式： $ upright(K L) \( q_(bold(w)^t) \, q_(bold(w)) \) approx 1 / 2 chevron.l bold(w) - bold(w)^t \, nabla_(upright(F))^2 L \( bold(w)^t \) \( bold(w) - bold(w)^t \) chevron.r $ 其中我们使用了费舍尔信息矩阵 $nabla_(upright(F))^2 L \( bold(w) \)$，其研究见 #link(<higher:sec:fisher>)[第 9.3 节]。借助 KL 散度的这一二次近似，自然梯度下降相当于计算如下迭代： $ bold(w)^(t + 1) colon.eq "arg min"_(bold(w) in cal(W)) med & L \( bold(w)^t \) + chevron.l nabla L \( bold(w)^t \) \, bold(w) - bold(w)^t chevron.r\
 & + 1 / 2 chevron.l bold(w) - bold(w)^t \, nabla_(upright(F))^2 L \( bold(w)^t \) \( bold(w) - bold(w)^t \) chevron.r + eta^t / 2 parallel bold(w) - bold(w)^t parallel_2^2 \, $ 其中添加了一个二次邻近项以保证解的唯一性。由于 $nabla_(upright(F))^2 L \( bold(w)^t \)$ 是半正定的，这是一个严格凸问题。其闭式解为 $ bold(w)^(t + 1) = bold(w)^t - \( nabla_(upright(F))^2 L \( bold(w)^t \) + eta^t "I" \)^(- 1) nabla L \( bold(w)^t \) . $ 由于当 $p_(bold(theta))$ 是指数族分布时，高斯-牛顿矩阵与费舍尔信息矩阵等价（#link(<higher:prop:equiv_fisher_gn>)[命题 9.6]），在这种情况下高斯-牛顿方法与自然梯度方法是一致的。

=== 随机自然梯度下降
<随机自然梯度下降>
在实践中，我们可能无法以闭式形式获得 $nabla L \( bold(w)^t \)$，因为它是关于 $rho$ 的期望。 此外，$nabla_(upright(F))^2 L \( bold(w)^t \)$ 也可能无法以闭式形式计算。为了估计费舍尔信息矩阵， 我们可以利用（参见 #link(<higher:sec:fisher>)[第 9.3 节]），采用简写 $bold(theta) colon.eq f \( bold(w) \, X \)$， $ nabla_(upright(F))^2 L \( bold(w) \) = bb(E)_(X tilde.op rho_(cal(X))) bb(E)_(Y tilde.op p_(bold(theta))) \[ nabla L \( bold(w) \; X \, Y \) times.o nabla L \( bold(w) \; X \, Y \) \] . $ 于是，对于从 $rho$ 采样的 $S$ 和从 $q_(bold(w)^t) \( bold(x) \, bold(y) \) = p_(cal(X)) \( bold(x) \) rho_(bold(theta)) \( bold(y) \)$ 采样的 $S'$，我们可以构造估计 $bold(g) \( bold(w)^t \; S \) approx nabla L \( bold(w)^t \, S \)$ 和 $F \( bold(w)^t \; S' \) approx nabla_(upright(F))^2 L \( bold(w)^t \)$。 随机自然梯度下降便可实现为 $ bold(w)^(t + 1) = bold(w)^t - gamma^t \( F \( bold(w)^t \; S' \) + eta^t "I" \)^(- 1) bold(g) \( bold(w)^t \; S \) \, $ 其中 $gamma^t$ 是步长，可以通过线搜索选取。

在深度学习中，与逆费舍尔矩阵或高斯-牛顿矩阵的乘积的计算代价可能仍然很高。已有若干近似方法被提出， 例如 KFAC @martens2015optimizing@botev2017practical， 它对这些矩阵使用一种计算高效的结构化近似。

== 拟牛顿法
<拟牛顿法>
=== BFGS 算法
<bfgs>
#strong[拟牛顿]法的一个著名例子是 BFGS 方法 @broyden1970convergence@fletcher1970new@goldfarb1970family@shanno1970conditioning， 其缩写来自其作者的名字。BFGS 更新的基本原理同样源于一个变分视角。我们希望为目标函数构建一个简单的二次模型 $h^t \( bold(w) \) = L \( bold(w)^t \) + chevron.l nabla L \( bold(w)^t \) \, bold(w) - bold(w)^t chevron.r + 1 / 2 chevron.l bold(w) - bold(w)^t \, Q^t \( bold(w) - bold(w)^t \) chevron.r$，其中 $Q^t$ 沿迭代构建，而不是取为 $nabla^2 L \( bold(w)^t \)$。这样的二次模型的一个理想性质是：其在相邻迭代点处的梯度与原函数的梯度相匹配，即 $nabla h^t \( bold(w)^t \) = nabla L \( bold(w)^t \)$ 且 $nabla h^t \( bold(w)^(t - 1) \) = nabla L \( bold(w)^(t - 1) \)$。一个更简单的条件称为#strong[割线条件]，即考虑这些向量的差，也就是确保 $  & nabla h^t \( bold(w)^t \) - nabla h^t \( bold(w)^(t - 1) \) = nabla L \( bold(w)^t \) - nabla L \( bold(w)^(t - 1) \)\
arrow.l.r.double & Q^t \( bold(w)^t - bold(w)^(t - 1) \) = nabla L \( bold(w)^t \) - nabla L \( bold(w)^(t - 1) \)\
arrow.l.r.double & bold(w)^t - bold(w)^(t - 1) = B^t \( nabla L \( bold(w)^t \) - nabla L \( bold(w)^(t - 1) \) \) \, $ 其中 $B^t = \( Q^t \)^(- 1)$。构建满足割线方程的海森矩阵逆的替代矩阵 $B^t$，可以按如下方式进行： $ B^(t + 1) colon.eq ("I" - rho^t bold(s)^t \( bold(y)^t \)^top) B^t ("I" - rho^t bold(s)^t \( bold(y)^t \)^top) + rho^t bold(s)^t \( bold(s)^t \)^top $ 其中 $ bold(s)^t & colon.eq bold(w)^(t + 1) - bold(w)^t\
bold(y)^t & colon.eq nabla L \( bold(w)^(t + 1) \) - nabla L \( bold(w)^t \)\
rho^t & colon.eq frac(1, chevron.l bold(s)^t \, bold(y)^t chevron.r) . $ BFGS 的典型实现需要在内存中存储 $B^t in bb(R)^(P times P)$， 当 $P$ 很大时这是不可行的。

=== 有限内存 BFGS
<有限内存-bfgs>
在实践中，人们通常更倾向于使用 BFGS 的有限内存版本，称为 LBFGS~@liu1989limited。LBFGS 的关键观察是：我们不需要在内存中显式构造 $B^t$：我们只需要将它与梯度 $nabla L \( bold(w)^t \)$ 相乘。也就是说，我们可以把 $B^t$ 视为一个线性映射。 幸运的是，只要我们在内存中存储 $\( bold(s)^1 \, bold(y)^1 \, rho^1 \) \, dots.h \, \( bold(s)^t \, bold(y)^t \, rho^t \)$，$B^t$ 与任意向量 $bold(v)$ 的乘积就可以高效计算。 在实践中，通常只使用少量历史值以降低内存和计算开销。 由于 LBFGS 具有类似二阶方法的优点而代价大大降低，它已成为一种事实上的算法， 对于没有特殊结构的中等规模问题，其表现优于大多数其他算法~@liu1989limited。

== 近似海森矩阵对角逆预条件子
<近似海森矩阵对角逆预条件子>
#link(<higher:sec:diag_approx>)[第 9.7 节] 中发展的海森矩阵对角近似的一个应用是获得海森矩阵对角逆的廉价近似， $ B^t colon.eq "diag" \( \| H_11^t \|^(- 1) \, dots.h \, \| H_(P P)^t \|^(- 1) \) . $ 例如，这样的缩放足以使~#link(<optim:fig:newton>)[图 18.1] 中给出的二次例子奏效。 许多优化算法，包括流行的 ADAM， 都可以被视为使用了近似海森矩阵对角逆的预条件子。

== 小结
<小结>
- 我们回顾了牛顿法、高斯-牛顿法、自然梯度下降、拟牛顿法和预条件方法。

- 我们采用了变分视角，其中方法的下一次迭代被计算为在最小化函数的近似（线性、部分线性、二次）与邻近项（平方欧氏距离、KL 散度）之间权衡的解。

- 我们证明了所有方法都使用如下形式的迭代： $ bold(w)^(t + 1) colon.eq bold(w)^t - gamma^t B^t nabla L \( bold(w)^t \) $ 但在计算 $B^t nabla L \( bold(w)^t \)$ 所需的代价与所使用的关于 $L$ 的信息丰富程度之间存在不同的权衡。
