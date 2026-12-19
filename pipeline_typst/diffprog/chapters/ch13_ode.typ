#import "../template.typ": *

= 常微分方程与伴随法


== 微分方程
<chap:ode>
=== 参数化微分方程
<参数化微分方程>
#heading(level: 4, numbering: none)[从残差神经网络到神经常微分方程]
<从残差神经网络到神经常微分方程>
从 $bold(s)_0 colon.eq bold(x)$ 出发， 残差神经网络（在 #link(<neural_nets:sec:residual>)[第 4.6 节] 中已回顾）对 $k in { 1 \, dots.h \, K }$ 迭代 $ bold(s)_k colon.eq bold(s)_(k - 1) + h_k \( bold(s)_(k - 1) \, bold(w)_k \) . $ 残差神经网络可以被看作是对离散时间下输入的增量变化进行参数化（因此得名"残差"） $ bold(s)_k - bold(s)_(k - 1) = h_k \( bold(s)_(k - 1) \, bold(w)_k \) . $ #cite(<chen2018neural>, form: "prose") 提出改为参数化连续时间（瞬时）变化。他们考虑了输入在连续时间中的演化 $bold(s) \( t \)$，该演化由一个以 $bold(w)$ 为参数的函数 $h \( t \, bold(s) \, bold(w) \)$ 驱动，并从 $bold(x)$ 出发。形式上，演化 $bold(s) \( t \)$ 是如下#strong[常微分方程]（ODE）的解

#eqblock("(13.1)", $ bold(s) \( 0 \) & = bold(x)\
bold(s)' \( t \) & = h \( t \, bold(s) \( t \) \, bold(w) \) quad t in \[ 0 \, T \] $) <ode:eq:ode>

这里，$bold(s)' \( t \)$ 是 #link(<diff:remark:jac_scalar_case>)[注 2.4] 中定义的 $bold(s)$ 的导数向量，$T$ 表示轨迹的终止时刻。这样的#strong[神经常微分方程]（neural ODE）~@chen2018neural 的输出即为 $f \( bold(x) \, bold(w) \) colon.eq bold(s) \( T \)$。 或者，该输出也可以被看作一个#strong[积分]问题的解

#eqblock("(13.2)", $ f \( bold(x) \, bold(w) \) = bold(s) \( T \) = bold(x) + integral_0^T h \( t \, bold(s) \( t \) \, bold(w) \) d t . $) <ode:eq:ode_integral_form>

类似~#link(<ode:eq:ode>)[式 (13.1)] 的微分方程出现在许多超越神经常微分方程的情境中，从物理系统建模到流行病建模~@braun1983differential。此外，#link(<ode:eq:ode>)[式 (13.1)] 中给出的微分方程只是常微分方程的一个例子，还可以考虑受控微分方程或随机微分方程。

#heading(level: 4, numbering: none)[解的存在性]
<解的存在性>
首先最关键的问题是 $bold(s) \( t \)$ 是否良定义。幸运的是，在温和的条件下答案是肯定的，如下文回顾的 Picard-Lindelöf 定理所示~@butcher2016numerical[Theorem 16]。

#thmbox("定理", "13.1")[
#strong[常微分方程解的存在性与唯一性]#h(0.5em) 若 $h : \[ 0 \, T \] times cal(S) arrow.r cal(S)$ 关于其第一个变量连续，且关于其第二个变量 Lipschitz 连续，则对某个给定的 $bold(s)_0 in cal(S)$，存在唯一的可微映射 $bold(s) : \[ 0 \, T \] arrow.r cal(S)$ 满足 $ bold(s) \( 0 \) & = bold(s)_0\
bold(s)' \( t \) & = h \( t \, bold(s) \( t \) \) quad t in \[ 0 \, T \] \, $
]
对于与时间无关的线性函数 $h \( t \, bold(s) \) = bold(A) bold(s)$， #link(<ode:eq:ode_integral_form>)[式 (13.2)] 中的积分可以闭式计算为 $ bold(s)_t = exp \( t bold(A) \) \( bold(s)_0 \) \, $ 其中 $exp \( bold(A) \)$ 是矩阵指数。因此，输出 $bold(s) \( T \)$ 可以表示为参数的简单函数（此处为 $bold(A)$）。 然而，一般而言，我们无法获得这样的解析解，正如求解 #link(<chap:imp_diff>)[第 11 章] 中的优化问题时一样，我们需要借助某种迭代算法。

#heading(level: 4, numbering: none)[积分方法]
<积分方法>
为了数值求解一个常微分方程， 我们可以使用#strong[积分方法]，其目标是构造一个序列 $bold(s)_k$，在时刻 $t_k$ 处逼近解 $bold(s) \( t \)$。最简单的积分方法是#strong[显式欧拉方法]，它在时刻 $t_(k - 1)$ 与 $t_k$ 之间将解近似为 $ bold(s) \( t_(k - 1) \) - bold(s) \( t_k \) & = integral_(t_(k - 1))^(t_k) h \( t \, bold(s) \( t \) \, bold(w) \) d t\
 & approx delta_k h \( t_(k - 1) \, bold(s) \( t_(k - 1) \) \, bold(w) \) \, $ 其中时间步长为 $ delta_k colon.eq t_k - t_(k - 1) . $ 由此得到的积分格式为：从 $bold(s)_0 = bold(x)$ 出发， 对 $k in { 1 \, dots.h \, K }$ 计算 $ bold(s)_k colon.eq bold(s)_(k - 1) + delta_k h \( t_(k - 1) \, bold(s)_(k - 1) \, bold(w) \) . $ 将 $delta_k h \( t_(k - 1) \, bold(s)_(k - 1) \, bold(w) \)$ 视同 $h_k \( bold(s)_(k - 1) \, bold(w)_k \)$，我们发现残差神经网络本质上就是神经常微分方程经显式欧拉方法离散化的结果；更准确地说，是一个非自治的神经常微分方程，参见例如~@davis2020time。

欧拉前向方法只是众多积分方法中的一种。仅举几例，还有隐式欧拉方法、半隐式方法、龙格-库塔方法、线性多步方法等。详细综述可参见例如~#cite(<gautschi2011numerical>, form: "prose")。积分方法的质量由其相容性与稳定性来衡量~@gautschi2011numerical。这些概念自然地影响着常微分方程求值与微分技术的发展。我们在下文简要总结。

给定固定的时间间隔 $delta_k = delta$ 与 $K = ceil.l T \/ delta ceil.r$ 个点，若当 $delta arrow.r 0$（从而 $k arrow.r + oo$）时有 $parallel bold(s)_k - bold(s) \( k delta \) parallel = O \( delta^k \)$，则称该积分方法是#strong[$k$ 阶相容的]。阶数 $k$ 越高，在所考虑的点上达到近似误差 $epsilon$ 所需的点就越少。项 $parallel bold(s)_k - bold(s) \( k delta \) parallel = O \( delta^k \)$ 让人联想到有限差分中遇到的误差（#link(<chap:finite_diff>)[第 7 章]），被称为#strong[截断误差]。

方法的（绝对）#strong[稳定性]由一组时间步长定义：使得积分方法能够积分 $s' \( t \) = lambda s \( t \)$（其中 $lambda in bb(C)$）且当 $t arrow.r + oo$ 时不发散。

=== 连续伴随方法
<连续伴随方法>
由于不同的参数 $bold(w)$ 会诱导出与 #link(<ode:eq:ode>)[式 (13.1)] 中 $h \( t \, bold(s) \, bold(w) \)$ 相关联的不同轨迹，我们可能希望通过最小化某个准则来选择其中一条轨迹。例如，我们可以考虑通过在轨迹终点上最小化损失 $L$ 来选择 $bold(w) in cal(W)$，

#eqblock("(13.3)", $ min_(bold(w) in cal(W)) L \( f \( bold(x) \, bold(w) \) \, bold(y) \) \, $) <ode:eq:optim_through_ode>

其中 $ f \( bold(x) \, bold(w) \) colon.eq bold(s) \( T \) = bold(x) + integral_0^T h \( t \, bold(s) \( t \) \, bold(w) \) d t . $ 为了求解此类问题，我们需要通过常微分方程解的向量-雅可比积（VJP）来获取 $L$ 与 $f$ 复合后的梯度。得益于下文介绍的#strong[连续时间伴随方法]~@pontryagin1985mathematical，这些 VJP 实际上本身可以被刻画为一个常微分方程的解，其证明推迟至 #link(<ode:sec:proofs>)[第 13.1.6 小节]。

#thmbox("命题", "13.1")[
#strong[连续时间伴随方法]#h(0.5em) 考虑函数 $h : \[ 0 \, T \] times cal(S) times cal(W) arrow.r cal(S)$， 其关于第一个变量连续，关于第二个变量 Lipschitz 连续且连续可微。假设 $partial_3 h \( t \, bold(s) \, bold(w) \)$ 对任意 $t \, bold(s) \, bold(w)$ 都存在，且同样关于第一个变量连续、关于第二个变量 Lipschitz 连续。 记 $bold(s) : \[ 0 \, T \] arrow.r cal(S)$ 为常微分方程 $ bold(s) \( 0 \) & = bold(x)\
bold(s)' \( t \) & = h \( t \, bold(s) \( t \) \, bold(w) \) quad t in \[ 0 \, T \] \, $ 的解，$f \( bold(x) \, bold(w) \) = bold(s) \( T \)$ 为该常微分方程在时刻 $T$ 的末状态。

那么，函数 $f$ 是可微的，且对输出方向 $bold(u) in cal(S)$，其沿 $bold(u)$ 的 VJP 为 $ partial f \( bold(x) \, bold(w) \)^(*) bold(u) = \( bold(r) \( 0 \) \, bold(g) \) $ 其中 $ bold(g) = integral_0^T partial_3 h \( t \, bold(s) \( t \) \, bold(w) \)^(*) bold(r) \( t \) d t $ 且 $bold(r)$ 求解#strong[伴随]（反向）常微分方程 $ bold(r)' \( t \) & = - partial_2 h \( t \, bold(s) \( t \) \, bold(w) \)^(*) bold(r) \( t \)\
bold(r) \( T \) & = bold(u) . $ 特别地，对于可微损失 $L : cal(S) arrow.r bb(R)$，梯度 $nabla \( L compose f \) \( bold(x) \, bold(w) \)$ 可通过取 $bold(r) \( T \) = nabla L \( bold(s) \( T \) \)$ 求解伴随常微分方程而得到。
] <ode:thm:adjoint_method>
#thmbox("例", "13.1")[
#strong[通过求解常微分方程来拟合数据]#h(0.5em) 作为一个说明性的例子，我们可以考虑优化一个常微分方程（ODE）的参数来拟合某些数据点。也就是说，我们可以寻找一个修正的 Lotka--Volterra 常微分方程的连续时间解 $bold(z) \( t \; bold(w) \)$ $ bold(z)' \( t \; bold(w) \) = vec(alpha z_1 \( t \; bold(w) \) - beta z_1 \( t \; bold(w) \) z_2 \( t \; bold(w) \), - gamma z_2 \( t \; bold(w) \) + delta z_1 \( t \; bold(w) \) z_2 \( t \; bold(w) \)) + bold(c) \, $ 其中 $bold(w) = \( alpha \, beta \, gamma \, delta \, bold(c) \)$，使其拟合某些观测值 $bold(z)_1 \, dots.h \, bold(z)_T$。于是优化问题为 $ min_(bold(w)) sum_(j = 1)^T parallel bold(z) \( t_j \; bold(w) \) - bold(z)_j parallel^2 \, $ 它需要对常微分方程的解 $bold(z) \( dot.op \; bold(w) \)$ 关于其候选参数 $bold(w)$ 进行反向传播。#link(<ode:fig:regression_ode>)[图 13.1] 展示了这样一个候选参数不断变化的问题。
]
#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/diff_thru_int/fig/ode_regression.pdf", width: 60%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 13.1* #h(0.4em) 寻找常微分方程的最优参数以拟合某些观测数据。 圆点表示一个动力系统在等间隔时间上被观测到的轨迹（这里用渐变色表示时间，颜色越浅，时间越大）。每条线表示由某组超参数 $bold(w)$ 给出的常微分方程的解。目标是找到常微分方程的超参数，使其解拟合数据点。绿色和橙色的线未能做到这一点，而蓝色的线拟合了数据。为了计算这样的参数 $bold(w)$，我们需要对常微分方程的解进行反向传播。]]
] <ode:fig:regression_ode>

=== 基于连续伴随状态法的梯度
<基于连续伴随状态法的梯度>
#link(<ode:thm:adjoint_method>)[命题 13.1] 给出了梯度的形式化定义。然而，正如计算映射 $f \( bold(x) \, bold(w) \)$ 本身一样，计算其向量-雅可比积（VJP）或 $L compose f$ 的梯度也需要求解一个积分问题。注意，在~#link(<ode:thm:adjoint_method>)[命题 13.1] 中对 $bold(r) \( t \)$ 的积分同样需要 $bold(s) \( t \)$ 的值。因此，我们需要同时对 $bold(r) \( t \)$ 和 $bold(s) \( t \)$ 进行积分。这种方法通常被称为#strong[先优化后离散化]（optimize-then-discretize），因为我们首先在连续时间下表述梯度（"优化部分"），然后再对所得的常微分方程进行离散化。

#heading(level: 4, numbering: none)[简单的离散化格式]
<简单的离散化格式>
第一种方法是定义一个可以在时间上向后近似 $bold(s) \( t \)$ 的向后离散化格式。也就是说，通过定义 $bold(sigma) \( t \) = bold(s) \( T - t \) \, bold(rho) \( t \) = bold(r) \( T - t \)$，以及 $bold(gamma) \( t \) = integral_t^T partial_3 h \( tau \, bold(s) \( tau \) \, bold(w) \)^(*) bold(r) \( tau \) d tau$，$L compose f$ 的 导数由 $\( bold(rho) \( T \) \, bold(gamma) \( T \) \)$ 给出。函数 $bold(sigma) \, bold(rho) \, bold(gamma)$ 是一个标准常微分方程的解 $ bold(sigma) \( 0 \) & = bold(s) \( T \) \, quad bold(sigma)' \( t \) = - h \( T - t \, bold(sigma) \( t \) \, bold(w) \) \,\
bold(rho) \( 0 \) & = nabla L \( bold(s) \( T \) \) \, quad bold(rho)' \( t \) = partial_2 h \( T - t \, bold(sigma) \( t \) \, bold(w) \)^(*) bold(rho) \( t \) \,\
bold(gamma) \( 0 \) & = 0 \, quad bold(gamma)' \( t \) = partial_3 h \( T - t \, bold(sigma) \( t \) \, bold(w) \)^(*) bold(rho) \( t \) . $ 上述常微分方程随后可以用任何积分方法求解。然而请注意，它首先需要用某种积分方法计算 $bold(s) \( T \)$ 和 $nabla L \( bold(s) \( T \) \)$。使用显式欧拉法求解前向和后向常微分方程的梯度整体计算过程总结在 #link(<ode:algo:optimize_then_discretize>)[算法 13.1] 中。

#block(breakable: false, width: 100%, stroke: (bottom: 0.6pt + rgb("#888")), inset: (x: 0.4em, y: 0.6em), above: 1.0em, below: 1.1em)[
#grid(columns: (1.8em, 1fr), column-gutter: 0.7em, row-gutter: 0.42em,
    [], [*算法 13.1* #h(0.8em) 基于连续伴随状态法与显式欧拉离散化的梯度计算],
    grid.hline(stroke: 0.4pt + rgb("#aaa")),
    [1], [#pad(left: 0.0em)[#strong[函数：] $h : \[ 0 \, T \] times cal(S) times cal(W) arrow.r bb(R)$, $L : cal(S) arrow.r bb(R)$]],
    [2], [#pad(left: 0.0em)[#strong[输入：]输入 $bold(x)$，参数 $bold(w)$， 离散步数 $K$。]],
    [3], [#pad(left: 0.0em)[设定离散步长 $delta = T \/ K$，记 $h_k \( bold(s) \, bold(w) \) = h \( k delta \, bold(s) \, bold(w) \)$。]],
    [4], [#pad(left: 0.0em)[设 $bold(s)_0 colon.eq bold(x)$]],
    [5], [#pad(left: 0.0em)[*对于* $k colon.eq 1 \, dots.h \, K$ *执行：* #h(0.8em) #text(size: 9pt)[▷ 前向离散化]]],
    [6], [#pad(left: 1.25em)[计算 $bold(s)_k colon.eq bold(s)_(k - 1) + delta h_(k - 1) \( bold(s)_(k - 1) \, bold(w) \)$。]],
    [7], [#pad(left: 0.0em)[计算 $bold(u) colon.eq nabla L \( bold(s)_K \)$。]],
    [8], [#pad(left: 0.0em)[初始化 $bold(r)_K colon.eq bold(u)$，$hat(bold(s))_K = bold(s)_K$，$bold(g)_K = upright(bold(0))$]],
    [9], [#pad(left: 0.0em)[*对于* $k colon.eq K \, dots.h \, 1$ *执行：* #h(0.8em) #text(size: 9pt)[▷ 后向离散化]]],
    [10], [#pad(left: 1.25em)[计算 $hat(bold(s))_(k - 1) colon.eq hat(bold(s))_k - delta h_k \( hat(bold(s))_k \, bold(w) \)$]],
    [11], [#pad(left: 1.25em)[计算 $bold(r)_(k - 1) colon.eq bold(r)_k + delta partial_2 h_k \( hat(bold(s))_k \, bold(w) \)^(*) bold(r)_k$]],
    [12], [#pad(left: 1.25em)[计算 $bold(g)_(k - 1) colon.eq bold(g)_k + delta partial_3 h_k \( hat(bold(s))_k \, bold(w) \)^(*) bold(r)_k$]],
    [13], [#pad(left: 0.0em)[#strong[输出：]$\( bold(r)_0 \, bold(g)_0 \) approx nabla \( L compose f \) \( bold(x) \, bold(w) \)$]],
)
] <ode:algo:optimize_then_discretize>

#link(<ode:algo:optimize_then_discretize>)[算法 13.1] 自然地看起来像是针对具有#strong[共享权重]的残差神经网络的自动微分反向模式。一个显著的差别在于，中间计算结果 $bold(s)_k$ 并不保存在内存中，而是在后向常微分方程的求解过程中计算新的变量 $hat(bold(s))_k$。人们可能认为，切换到连续时间后，我们就解决了反向模式自动微分中遇到的内存问题。 遗憾的是，这是以数值稳定性为代价的。由于我们在 #link(<ode:algo:optimize_then_discretize>)[算法 13.1] 中使用离散化格式通过 $hat(bold(s))_k$ 在时间上向后重新计算中间状态，我们会累积一些截断误差。

为了理解这里的问题，考虑对同一组参数反复应用~#link(<ode:algo:optimize_then_discretize>)[算法 13.1]，但每次使用 $hat(bold(s))_0$ 而不是 $bold(s)_0 = bold(x)$。在连续情形下，$bold(sigma) \( T \) = bold(s) \( 0 \)$。但经过离散化后，$hat(bold(s))_0 approx bold(sigma) \( T \)$ 并不等于 $bold(s)_0$。因此，用 $bold(s)_0 = hat(bold(s))_0$ 应用 #link(<ode:algo:optimize_then_discretize>)[算法 13.1] 时，即使从连续时间的角度看本应如此，我们也不会得到相同的输出。 这一现象在 #link(<ode:fig:diff_ode>)[图 13.2] 中得到了说明。 它直观地展示了为什么 #link(<ode:algo:optimize_then_discretize>)[算法 13.1] 会在梯度的估计中引入一些噪声。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/diff_thru_int/fig/ode_diff.pdf", width: 88%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 13.2* #h(0.4em) 使用连续伴随状态法时的前向与后向离散化。]]
] <ode:fig:diff_ode>

#heading(level: 4, numbering: none)[多重打靶格式]
<多重打靶格式>
另一种方法是将前向和后向常微分方程联合积分。也就是说，我们可以通过多重打靶法或配点法~@stoer1980introduction 求解一个带边界值的常微分方程

#block(width: 100%, above: 0.6em, below: 0.6em)[#align(center)[$ bold(s)' \( t \) & = h \( t \, bold(s) \( t \) \, bold(w) \) \, quad bold(s) \( 0 \) = bold(x) \,\
bold(r)' \( t \) & = - partial_2 h \( t \, bold(s) \( t \) \, bold(w) \)^(*) bold(r) \( t \) \, quad bold(r) \( T \) = nabla L \( bold(s) \( T \) \)\
bold(g)' \( t \) & = - partial_3 h \( t \, bold(s) \( t \) \, bold(w) \)^(*) bold(r) \( t \) \, quad bold(g) \( T \) = 0 \, $]] 

这种方法仍然需要先近似计算 $nabla L \( bold(s) \( T \) \)$。

=== 通过离散化的反向模式求梯度
<通过离散化的反向模式求梯度>
一种更简单的方法是将~#link(<ode:eq:optim_through_ode>)[式 (13.3)] 中的目标函数替换为其用某种数值方法（例如前向欧拉离散化格式）离散化后的版本。也就是说，我们要求解 $ min_(bold(w) in cal(W)) quad L \( bold(s)_K \) quad upright("其中") quad bold(s)_k = bold(s)_(k - 1) + delta h \( k delta \, bold(s)_(k - 1) \, bold(w) \) med k in { 1 \, dots.h \, K } \, $ 其中 $bold(s)_0 = upright(bold(0))$，$delta$ 为某个离散化步长。目标函数的梯度可以通过自动微分来计算。这种方法通常被称为#strong[先离散后优化]（discretize-then-optimize）。乍一看，这种方法可能存在极高的内存需求。事实上，为了得到 ODE 的精确解，数值积分方法可能需要 $K$ 非常大。由于反向模式自动微分的朴素实现的内存随 $K$ 线性增长，用先离散后优化的方法计算梯度可能代价过高。然而，如~#link(<auto_diff:sec:checkpointing>)[第 8.5 节] 所解释的，内存需求可以很容易地通过检查点来摊销；另见 @gholaminejad2019anode。

与#strong[先优化后离散]（optimize-then-discretize）方法一样，我们在前向离散化过程中仍会累积一些截断误差。这种离散化误差在以反向模式计算梯度时同样会出现。先离散后优化的方法可以看作是在计算某个替代目标函数的梯度。对于该目标函数而言，梯度是正确且良定义的。然而，它们可能与真实 ODE 形式的梯度不匹配。

为了比较先离散后优化与先优化后离散这两种方法，#cite(<gholaminejad2019anode>, form: "prose") 通过选取 $h$ 使其关于 $bold(s)$ 为线性，从而在一个解可以解析计算的 ODE 上比较了它们的性能。作者观察到，先离散后优化总体上优于先优化后离散。实际上，通过使用可逆微分格式可以找到一个折中方案。

=== 可逆离散化格式
<可逆离散化格式>
我们对先优化后离散或先离散后优化方法的阐述使用的是简单的前向欧拉离散化格式。然而，对于这两种方法，我们本可以改用其他离散化格式，例如可逆离散化格式。

可逆离散化格式是指其离散化步骤的逆存在闭式公式的离散化格式。形式上，离散化方法 $cal(M)$ 通过对 $k in \( 1 \, dots.h \, K \)$ 计算

#eqblock("(13.4)", $ t_k \, bold(s)_k \, bold(c)_k = cal(M) \( t_(k - 1) \, bold(s)_(k - 1) \, bold(c)_(k - 1) \; h \, delta \) \, $) <ode:eq:forward_reversible>

来构建 ODE $bold(s)' \( t \) = h \( t \, bold(s) \( t \) \)$ 在区间 $\[ 0 \, T \]$ 上解的近似 $\( bold(s)_k \)_(k = 1)^K$，其中 $delta > 0$ 是某个固定的离散化步长，$t_k$ 是时间步（通常 $t_k = t_(k - 1) + delta$），$bold(s)_k$ 是 $bold(s) \( t_k \)$ 的近似，而 $bold(c)_k$ 是离散化方法用来构建迭代的一些附加上下文变量。显式欧拉方法没有上下文，但正如优化方法可能更新某些内部状态一样，离散化方法也可以更新某些上下文变量。#link(<ode:eq:forward_reversible>)[式 (13.4)] 中的离散化格式是前向离散化格式，因为我们取了正的离散化步长。通过取负的离散化步长，我们得到相应的后向离散化格式，对 $k in \( K \, dots.h \, 1 \)$， $ t_(k - 1) \, bold(s)_(k - 1) \, bold(c)_(k - 1) = cal(M) \( t_k \, bold(s)_k \, bold(c)_k \; h \, - delta \) . $ 如果我们能够访问 $cal(M)^(- 1)$，从离散化步骤的输出重新计算其输入，即 $ t_(k - 1) \, bold(s)_(k - 1) \, bold(c)_k = cal(M)^(- 1) \( t_k \, bold(s)_k \, bold(c)_k \; h \, delta \) \, $ 则该离散化方法是#strong[可逆的]。如果后向离散化格式恰好是前向离散化格式的逆，即 $ cal(M) \( t_k \, bold(s)_k \, bold(c)_k \; h \, - delta \) = cal(M)^(- 1) \( t_k \, bold(s)_k \, bold(c)_k \; h \, delta \) \, $ 则可逆离散化方法是#strong[对称的]。显式欧拉方法显然不是对称的，并且先验地不可逆，除非我们能够从方程 $bold(y)_k = bold(y)_(k - 1) + delta f \( bold(y)_(k - 1) \)$ 中解出 $bold(y)_(k - 1)$。

#heading(level: 4, numbering: none)[蛙跳方法]
<蛙跳方法>
另一方面，（异步）#strong[蛙跳方法]（leapfrog method）@zhuang2021mali@mutze2013asynchronous 是对称可逆离散化方法的一个例子。对于常数离散化步长 $delta$，给定 $t_(k - 1) \, bold(s)_(k - 1) \, bold(c)_(k - 1)$ 和函数 $h$，它计算 $ macron(t)_(k - 1) & colon.eq t_(k - 1) + delta / 2\
macron(bold(s))_(k - 1) & colon.eq bold(s)_(k - 1) + delta / 2 bold(c)_(k - 1)\
macron(bold(c))_(k - 1) & colon.eq h \( macron(t)_(k - 1) \, macron(bold(s))_(k - 1) \)\
t_k & colon.eq macron(t)_(k - 1) + delta / 2\
bold(s)_k & colon.eq macron(bold(s))_(k - 1) + delta / 2 macron(bold(c))_(k - 1)\
bold(c)_k & colon.eq 2 macron(bold(c))_(k - 1) - bold(c)_(k - 1)\
cal(M) \( t_(k - 1) \, bold(s)_(k - 1) \, bold(c)_(k - 1) \; h \, delta \) & colon.eq \( t_k \, bold(s)_k \, bold(c)_k \) . quad $ 可以验证我们确实有 $cal(M) \( t_k \, bold(s)_k \, bold(c)_k \; h \, - delta \) = \( t_(k - 1) \, bold(s)_k \, bold(c)_k \)$。

通过在先优化后离散方法中使用可逆的对称离散化格式，我们确保在后向离散化传播结束时能够精确地恢复原始输入。因此，通过重复前向和后向离散化格式，我们总能得到相同的梯度，而这对于显式欧拉格式是不成立的。

通过在先离散后优化方法中使用可逆离散化格式，我们解决了反向模式自动微分的内存问题。如 #link(<auto_diff:sec:reversible>)[第 8.6 节] 中所解释的，我们可以在反向传播过程中重新计算中间值，而不是存储它们。

#heading(level: 4, numbering: none)[动量残差网络]
<动量残差网络>
在蛙跳方法中，附加变量 $bold(c)_k$ 实际上可以被解释为某个系统的速度，该系统的加速度由给定的函数驱动，即 $bold(s)'' \( t \) = h \( t \, bold(s) \( t \) \, bold(w) \)$。这样的解释为通常的神经 ODE 范式提供了替代方案。例如，#strong[动量神经网络]（momentum neural networks）@sander2021momentum 可以被解释为#strong[二阶常微分方程]的离散化，它天然适合使用内存占用较低的可逆微分格式。

=== 连续伴随方法的证明
<ode:sec:proofs>
在下文中，我们记 $bold(s) \( t \, bold(x) \, bold(w) \)$ 为给定输入 $bold(x)$ 和参数 $bold(w)$ 时，ODE 在时刻 $t$ 的解。我们在此聚焦于 VJP 的表述。证明依赖于 $bold(s) \( t \, bold(x) \, bold(w) \)$ 偏导数的存在性，我们在此不展开，相关事实在给定假设下的完整证明可参见例如 #cite(<pontryagin1985mathematical>, form: "prose")。

我们利用 ODE 约束引入伴随变量，这次以一个连续可微函数 $bold(r)$ 的形式。对任意这样的函数 $bold(r)$，我们有 $ chevron.l f \( bold(x) \, bold(w) \) \, bold(u) chevron.r & = chevron.l bold(s) \( T \, bold(x) \, bold(w) \) \, bold(u) chevron.r\
 & quad + integral_0^T chevron.l bold(r) \( t \) \, h \( t \, bold(s) \( t \, bold(x) \, bold(w) \) \, bold(w) \) - partial_t bold(s) \( t \, bold(x) \, bold(w) \) chevron.r d t \, $ 其中使用莱布尼茨记号，如 $partial_t bold(s) \( t \, bold(x) \, bold(w) \) = partial_1 bold(s) \( t \, bold(x) \, bold(w) \)$。于是 VJP 可分解为 $  & partial_(bold(w)) f \( bold(x) \, bold(w) \)^(*) \[ bold(u) \]\
 & = partial_(bold(w)) bold(s) \( T \, bold(x) \, bold(w) \)^(*) bold(u)\
 & quad + integral_0^T \( partial_(bold(w)) bold(s) \( t \, bold(x) \, bold(w) \)^(*) partial_(bold(s)) h \( t \, bold(s) \( t \, bold(x) \, bold(w) \) \, bold(w) \)^(*) - partial_(bold(w) t)^2 bold(s) \( t \, bold(x) \, bold(w) \)^(*) \) bold(r) \( t \) d t\
 & quad + integral_0^T partial_(bold(w)) h \( t \, bold(s) \( t \, bold(x) \, bold(w) \) \, bold(w) \)^(*) bold(r) \( t \) d t \,\
 & partial_(bold(x)) f \( bold(x) \, bold(w) \)^(*) \[ bold(u) \]\
 & = partial_(bold(x)) bold(s) \( T \, bold(x) \, bold(w) \)^(*) bold(u)\
 & quad + integral_0^T \( partial_(bold(x)) bold(s) \( t \, bold(x) \, bold(w) \)^(*) partial_(bold(s)) h \( t \, bold(s) \( t \, bold(x) \, bold(w) \) \, bold(w) \)^(*) - partial_(bold(x) t)^2 bold(s) \( t \, bold(x) \, bold(w) \)^(*) \) bold(r) \( t \) d t $ 这里二阶导数项 $partial_(bold(w) t)^2 bold(s) \( t \, bold(x) \, bold(w) \)^(*) bold(r) \, partial_(bold(x) t)^2 bold(s) \( t \, bold(x) \, bold(w) \)^(*) bold(r)$ 对应于 $chevron.l bold(s) \( t \, bold(x) \, bold(w) \) \, bold(r) chevron.r$ 的二阶导数。由于海森矩阵是对称的（施瓦茨定理见~#link(<diff:thm:symmetry_hessian>)[命题 2.10]），我们可以交换 $t$ 与 $bold(w)$ 或 $bold(x)$ 的求导次序。然后，为了仅用 $bold(s)$ 的一阶导数来表示梯度，我们使用分部积分，例如得到 $ integral_0^T partial_(bold(w) t)^2 bold(s) \( t \, bold(x) \, bold(w) \)^(*) bold(r) \( t \) d t & = integral_0^T partial_(t bold(w))^2 bold(s) \( t \, bold(x) \, bold(w) \)^(*) bold(r) \( t \) d t\
 & = \( partial_(bold(w)) bold(s) \( T \, bold(x) \, bold(w) \)^(*) bold(r) \( T \) - partial_(bold(w)) bold(s) \( 0 \, bold(x) \, bold(w) \)^(*) bold(r) \( 0 \) \)\
 & quad - integral_0^T partial_(bold(w)) bold(s) \( t \, bold(x) \, bold(w) \)^(*) partial_t bold(r) \( t \) d t . $ 由于 $bold(s) \( 0 \) = bold(x)$，我们有 $partial_(bold(w)) bold(s) \( 0 \, bold(x) \, bold(w) \)^(*) bold(r) \( 0 \) = 0$。于是关于 $bold(w)$ 的 VJP 可写为 $  & partial_(bold(w)) f \( bold(x) \, bold(w) \)^(*) \[ bold(u) \]\
 & = partial_(bold(w)) bold(s) \( T \, bold(x) \, bold(w) \)^(*) \[ bold(u) - bold(r) \( T \) \]\
 & quad + integral_0^T partial_(bold(w)) bold(s) \( t \, bold(x) \, bold(w) \)^(*) \[ partial_(bold(s)) h \( t \, bold(s) \( t \, bold(x) \, bold(w) \) \, bold(w) \)^(*) bold(r) \( t \) + partial_t bold(r) \( t \) \] d t\
 & quad + integral_0^T partial_(bold(w)) h \( t \, bold(s) \( t \, bold(x) \, bold(w) \) \, bold(w) \)^(*) bold(r) \( t \) d t . $ 通过选取 $bold(r) \( t \)$ 使其满足伴随 ODE $ partial_t bold(r) \( t \) = - partial_(bold(s)) h \( t \, bold(s) \( t \, bold(x) \, bold(w) \) \, bold(w) \)^(*) bold(r) \( t \) \, quad bold(r) \( T \) = bold(u) \, $ VJP 的表达式可简化为 $ partial_(bold(w)) f \( bold(x) \, bold(w) \)^(*) \[ bold(u) \] = integral_0^T partial_(bold(w)) h \( t \, bold(s) \( t \, bold(x) \, bold(w) \) \, bold(w) \)^(*) bold(r) \( t \) d t . $ 对于关于 $bold(x)$ 的 VJP，我们可以类似地进行。使用分部积分，这次我们有 $partial_(bold(x)) bold(s) \( 0 \, bold(x) \, bold(w) \)^(*) bold(r) \( 0 \) = bold(r) \( 0 \)$，因为 $bold(s) \( 0 \) = bold(x)$。选取满足伴随 ODE 的同一条曲线 $bold(r) \( t \)$，我们得到 $ partial_(bold(x)) f \( bold(x) \, bold(w) \)^(*) \[ bold(u) \] = bold(r) \( 0 \) . $ 反向 ODE 的解曲线 $bold(r)$ 的存在性可以很容易地由 Picard--Lindelöf 定理及上述假设得到。

== 本章小结
<本章小结>
- 我们研究了如何对积分求微分，重点讨论了期望与微分方程的解。

- 对于对期望求微分，我们研究了两种主要方法：得分函数估计器（SFE，又称 REINFORCE）和路径梯度估计器（PGE，又称重参数化技巧）。

- SFE 适用于容易从分布中采样且其对数概率密度函数（log-PDF）是#strong[显式]可得的情形。它是一个无偏估计器，但已知存在高方差问题。

- PGE 适用于推前分布，即通过一个变换或一列变换#strong[隐式]定义的分布。这些分布可以通过向变换中注入随机性来源（如噪声）而容易地采样。只要我们能交换积分与求微分的次序，就可以容易地得到其期望梯度的无偏、低方差估计器。

- 如果我们有一个显式分布，有时可以借助#strong[位置-尺度变换]或#strong[逆变换]将其转换为隐式分布。

- 反之，如果我们有一个隐式分布，可以使用#strong[变量替换定理]将其转换为显式分布。然而，该公式需要计算逆雅可比矩阵的行列式，通常计算代价高昂。归一化流使用可逆变换，从而在设计上使逆雅可比矩阵的计算代价很低。

- #strong[随机计算图]可以在每个节点上混合使用显式分布与隐式分布。

- 对于对微分方程的解求微分，可以考虑两种方法。

- 我们可以借助#strong[连续伴随方法]将梯度表示为一个微分方程的解。然后可以在时间上对该梯度所满足的微分方程进行反向离散化。这是#strong[先优化后离散化]方法。

- 我们也可以先对问题进行离散化，使得梯度只需通过在离散化步骤上应用反向模式自动微分来计算。这是#strong[先离散化后优化]方法。先优化后离散化方法没有内存开销，但前向与反向离散化过程之间的不一致常常导致数值误差。先离散化后优化方法不引入这种不一致，但可能带来很大的内存开销。

- #strong[可逆离散化格式]可以规避内存开销，因为它们使得在时间上反向重新计算中间离散化步骤成为可能。
