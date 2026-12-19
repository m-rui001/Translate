#import "../template.typ": *

= 优化基础


== 目标函数
<目标函数>
考虑一个函数 $L$，例如评估参数为 $bold(w) in cal(W)$（其中 $cal(W) = bb(R)^P$）的模型所产生的误差或"损失"$L \( bold(w) \)$。 为了找到尽可能好的模型参数化，我们希望最小化 $L \( bold(w) \)$，即近似地计算 $ L^star.op colon.eq inf_(bold(w) in cal(W)) L \( bold(w) \) \, $ 并假设下确界存在（即 $L \( bold(w) \)$ 有下界）。若解存在，我们将其记为 $ bold(w)^star.op in "arg min"_(bold(w) in cal(W)) L \( bold(w) \) colon.eq {bold(w) in cal(W) : L \( bold(w) \) = min_(bold(w)' in cal(W)) L \( bold(w)' \)} . $ 一般而言，解析解是不可得的，近似地计算这样的最小值需要优化算法。 优化算法是一种迭代过程，它从初始点 $bold(w)^0$ 出发，经过 $t$ 次迭代后输出一个点 $bold(w)^t$，该点以某种精度 $epsilon$ 近似 $L$ 的最小值，即

#eqblock("(16.1)", $ L \( bold(w)^t \) - L^star.op lt.eq epsilon . $) <optim:eq:epsilon_accurate>

== 预言机
<预言机>
为了产生收敛到最小值的迭代点 $bold(w)^1 \, bold(w)^2 \, dots.h$，算法自然需要能够访问关于 $L$ 的信息。 例如，算法先验地需要能够计算 $L$ 的值，以判断其值是否下降了。关于函数的这类信息由 #strong[预言机]（oracle）的概念形式化~@nemirovski1983problem。 形式上，预言机是算法可以调用的过程，用于访问目标函数 $L \( bold(w) \)$ 在任意给定点 $bold(w) in cal(W)$ 处的信息。 我们通常主要考虑以下三种预言机。

- #strong[零阶预言机：]计算函数值 $L \( bold(w) \) in bb(R)$。

- #strong[一阶预言机：]当 $L$ 可微时，计算梯度 $nabla L \( bold(w) \) in cal(W)$。

- #strong[二阶预言机：]当 $L$ 二阶可微时，计算海森矩阵 $nabla^2 L \( bold(w) \)$，或对任意向量 $bold(v) in cal(W)$ 计算海森-向量积（HVP）$nabla^2 L \( bold(w) \) bold(v) in cal(W)$。

给定函数 $L$ 的一个预言机 $cal(O)$，我们可以形式地将优化算法定义为一个过程，它把下一个迭代点计算为所有过去与当前信息的函数。形式上，算法 $cal(A)$ 从起始点 $bold(w)^0$ 出发构建序列 $bold(w)^1 \, dots.h \, bold(w)^t$： $ bold(w)^(t + 1) colon.eq cal(A) \( bold(w)^0 \, dots.h \, bold(w)^t \, cal(O) \( bold(w)^0 \) \, dots.h \, cal(O) \( bold(w)^t \) \, bold(lambda) \) \, $ 其中 $bold(lambda) in Lambda subset.eq bb(R)^Q$ 封装了算法的一些超参数，例如步长。通常，算法仅根据当前迭代点收集的信息来构建下一个迭代点，而不使用所有过去的迭代点。也就是说，它们的形式为 $bold(w)^(t + 1) = cal(A) \( bold(w)^t \, cal(O) \( bold(w)^t \) \, bold(lambda) \)$。 一个经典的例子是梯度下降算法， 它使用一阶预言机来计算如下形式的迭代点： $ bold(w)^(t + 1) colon.eq bold(w)^t - gamma nabla L \( bold(w)^t \) \, $ 其中步长 $gamma$ 是算法的一个超参数。因此，预言机的概念区分了不同类别的算法。 例如，我们可以考虑零阶算法或一阶算法。

== 优化算法的变分视角
<优化算法的变分视角>
最基本的优化算法之一是#strong[近端点]（proximal point）方法，它由 $bold(w)^t$ 产生 $bold(w)^(t + 1)$： $ bold(w)^(t + 1) colon.eq "arg min"_(bold(w) in cal(W)) L \( bold(w) \) + frac(1, 2 gamma) parallel bold(w) - bold(w)^t parallel_2^2 . $ 换言之，下一个迭代点是通过求解最小化函数 $L$ 与保持接近 $bold(w)^t$ 之间的折中而产生的。 遗憾的是，执行这一参数更新所涉及的优化问题与原优化问题一样困难， 这使得近端点方法不切实际。

正如我们将在 #link(<chap:optim>)[第 17 章] 与 #link(<chap:optim2>)[第 18 章] 中看到的， 许多优化算法可以被视为近端点方法的一种近似，其意义在于它们求解 $ bold(w)^(t + 1) colon.eq "arg min"_(bold(w) in cal(W)) tilde(L) \( bold(w) \, bold(w)^t \) + frac(1, 2 gamma) parallel bold(w) - bold(w)^t parallel_2^2 . $ 或更一般地 $ bold(w)^(t + 1) colon.eq "arg min"_(bold(w) in cal(W)) tilde(L) \( bold(w) \, bold(w)^t \) + 1 / gamma d \( bold(w) \, bold(w)^t \) \, $ 其中 $tilde(L) \( bold(w) \, bold(w)^t \)$ 是 $L \( bold(w) \)$ 在 $bold(w)^t$ 附近的近似，而 $d \( bold(w) \, bold(w)' \)$ 是 $bold(w)$ 与 $bold(w)'$ 之间的某种形式的距离。 $tilde(L)$ 与 $d$ 的不同选择导致不同的优化算法，以及不同的折中。

== 函数类别
<optim:sec:function_classes>
在从理论上研究算法时，通过限制在某些函数类别上，往往可以得到更强的结论。我们已经在 #link(<chap:diff>)[第 2 章] 中讨论了连续函数与可微函数。本节回顾另外几个重要的类别。

=== Lipschitz 函数
<lipschitz-函数>
Lipschitz 连续性是连续性的一种更强形式。 直观地说，Lipschitz 连续函数的变化速度是受限的。

#thmbox("定义", "16.1")[
#strong[Lipschitz 连续函数]#h(0.5em) 若对任意 $bold(w) \, bold(v) in cal(W)$ 都有 $ parallel g \( bold(w) \) - g \( bold(v) \) parallel_2 lt.eq beta parallel bold(w) - bold(v) parallel_2 \, $ 则称函数 $g : cal(W) arrow.r cal(F)$ 是 $beta$-#strong[Lipschitz 连续]的。
] <optim:def:lipschitz>
注意，该定义对向量值函数同样成立。

#heading(level: 4, numbering: none)[关于任意范数]
<关于任意范数>
借助 #link(<duality:sec:dual_norms>)[第 19.1 节] 中回顾的对偶范数，我们可以给出基于任意范数而非 $2$-范数的更一般的 Lipschitz 连续性定义。此外，我们还可以考虑输入定义域某个子集上的 Lipschitz 连续性。

#thmbox("定义", "16.2")[
#strong[关于某范数的 Lipschitz 连续函数]#h(0.5em) 若对任意 $bold(w) \, bold(v) in cal(C)$ 都有 $ parallel g \( bold(w) \) - g \( bold(v) \) parallel_(*) lt.eq beta parallel bold(w) - bold(v) parallel \, $ 则称函数 $g : cal(W) arrow.r cal(F)$ 在集合 $cal(C) subset.eq cal(W)$ 上关于范数 $parallel dot.op parallel$ 是 $beta$-Lipschitz 的。
]
当 $parallel dot.op parallel = parallel dot.op parallel_2$ 时，由于 $2$-范数与自身对偶，我们便回到 #link(<optim:def:lipschitz>)[定义 16.1]。

=== 光滑函数
<光滑函数>
若可微函数 $L$ 的梯度是 $beta$-Lipschitz 连续的，则称它是 $beta$-光滑的。在 #link(<optim:def:lipschitz>)[定义 16.1] 中取 $g \( bold(w) \) = nabla L \( bold(w) \)$，我们得到如下定义。

#thmbox("定义", "16.3")[
#strong[光滑函数]#h(0.5em) 若对任意 $bold(w) \, bold(v) in cal(W)$ 都有 $ parallel nabla L \( bold(w) \) - nabla L \( bold(v) \) parallel_2 lt.eq beta parallel bold(w) - bold(v) parallel_2 \, $ 则可微函数 \
$L : cal(W) arrow.r bb(R)$ 对 $beta > 0$ 是 $beta$-#strong[光滑]的。
] <optim:def:smooth>
光滑性保证了梯度在某点 $bold(w)$ 处提供的信息在 $bold(w)$ 的邻域内是有意义的，因为其变化是有上界的。如果变化没有界，那么在任意接近 $bold(w)$ 的点 $bold(v)$ 处的梯度可能发生剧烈变化，使得一阶预言机提供的信息可能毫无用处。

函数的光滑性可以解释为函数具有一个二次上界，如下所形式化。

#thmbox("命题", "16.1")[
#strong[光滑函数]#h(0.5em) 若可微函数 $L : cal(W) arrow.r bb(R)$ 是 $beta$-光滑的，则对所有 $bold(w) \, bold(v) in cal(W)$， $ \| L \( bold(w) \) - L \( bold(v) \) + chevron.l nabla L \( bold(v) \) \, bold(w) - bold(v) chevron.r \| lt.eq beta / 2 parallel bold(w) - bold(v) parallel_2^2 . $ 特别地，我们有 $ L \( bold(w) \) lt.eq L \( bold(v) \) + chevron.l nabla L \( bold(v) \) \, bold(w) - bold(v) chevron.r + beta / 2 parallel bold(w) - bold(v) parallel_2^2 . $
] <optim:prop:smoothness>
#block[
#strong[证明.] 证明方法是利用目标函数沿 $bold(w) - bold(v)$ 方向的积分表示来界定 $\| L \( bold(v) \) - L \( bold(w) \) - chevron.l nabla L \( bold(w) \) \, bold(v) - bold(w) chevron.r \|$，即 $\| L \( bold(v) \) - L \( bold(w) \) - chevron.l nabla L \( bold(w) \) \, bold(v) - bold(w) chevron.r \| = \| integral_0^1 chevron.l nabla L \( bold(w) + s \( bold(v) - bold(w) \) \) \, bold(v) - bold(w) chevron.r d s - chevron.l nabla L \( bold(w) \) \, bold(v) - bold(w) chevron.r \| lt.eq integral_0^1 parallel nabla L \( bold(w) + s \( bold(v) - bold(w) \) \) - nabla L \( bold(w) \) parallel_2 d s parallel bold(v) - bold(w) parallel_2 lt.eq beta parallel bold(w) - bold(v) parallel_2^2 \/ 2$，其中最后一个不等式由光滑性假设与标准积分得到。~◻

]
换言之，$L \( bold(w) \)$ 在 $bold(v)$ 附近被 $bold(w)$ 的一个二次函数同时上界和下界。我们将在 #link(<optim:sec:gd>)[第 17.1 节] 中看到，这一刻画为梯度下降提供了一个变分视角。

#heading(level: 4, numbering: none)[关于任意范数]
<关于任意范数-1>
我们可以将 #link(<optim:def:smooth>)[定义 16.3] 中光滑性的定义推广到任意范数。

#thmbox("定义", "16.4")[
#strong[关于某范数的光滑函数]#h(0.5em) 函数 $L : cal(W) arrow.r bb(R)$ 称为在集合 $cal(C)$ 上关于范数 $parallel dot.op parallel$ 是 $beta$-光滑的，若对所有 $bold(w) \, bold(v) in cal(C)$ $ parallel nabla L \( bold(w) \) - nabla L \( bold(v) \) parallel_(*) lt.eq beta / 2 parallel bold(w) - bold(v) parallel . $
]
一个等价的刻画如下，它将 #link(<optim:prop:smoothness>)[命题 16.1] 推广到任意范数（参见例如 #cite(<beck_2017>, form: "prose", supplement: [Theorem 5.8])）。

#thmbox("命题", "16.2")[
#strong[关于某范数的光滑函数]#h(0.5em) 若可微函数 $L : cal(W) arrow.r bb(R)$ 在集合 $cal(C)$ 上关于范数 $parallel dot.op parallel$ 是 $beta$-光滑的，则对所有 $bold(w) \, bold(v) in cal(C)$ $ \| underbrace(L \( bold(w) \) - L \( bold(v) \) - chevron.l nabla L \( bold(v) \) \, bold(w) - bold(v) chevron.r, B_L \( bold(w) \, bold(v) \)) \| lt.eq beta / 2 parallel bold(w) - bold(v) parallel^2 \, $ 其中 $B_L$ 是由 $L$ 生成的 Bregman 散度 （#link(<duality:def:bregman_div>)[定义 19.2]）。
]
=== 凸函数
<凸函数>
凸函数是指其在两个或多个点的平均值处的取值小于这些点处函数值的平均值的函数。这在 图~#link(<optim:fig:cvx>)[图 16.2] 中作了说明，并在下面形式化。

#thmbox("定义", "16.5")[
#strong[凸函数]#h(0.5em) 函数 $L : cal(W) arrow.r bb(R)$ 称为#strong[凸]的，若 对所有 $bold(w) \, bold(v) in cal(W)$ 和 $tau in \[ 0 \, 1 \]$ $ L \( tau bold(w) + \( 1 - tau \) bold(v) \) lt.eq tau L \( bold(w) \) + \( 1 - tau \) L \( bold(v) \) . $ 若上述不等式对所有 $bold(w) eq.not bold(v)$ 都是严格的，则称函数 $L$ 是#strong[严格凸]的。
]
上述刻画可以很容易地推广到多个点。也就是说，对于 $bold(w)_1 \, dots.h \, bold(w)_n in cal(W)$ 和 $tau_1 \, dots.h \, tau_n gt.eq 0$，且满足 $sum_(i = 1)^n tau_i = 1$（即 $tau_1 \, dots.h \, tau_n$ 定义了 $\[ n \]$ 上的一个概率分布），若 $L$ 是凸的，则有 $ L (sum_(i = 1)^n tau_i bold(w)_i) lt.eq sum_(i = 1)^n tau_i L \( bold(w)_i \) . $ 点 $sum_(i = 1)^n tau_i bold(w)_i$ 称为凸组合。 这可以看作是把函数在平均点处的取值与这些点处函数值的平均值进行比较，并且还可以进一步推广到任意随机变量。

#thmbox("命题", "16.3")[
#strong[Jensen 不等式]#h(0.5em) 函数 $L : cal(W) arrow.r bb(R)$ 是凸的，当且仅当它满足 #strong[Jensen 不等式]，即对 $cal(W)$ 上的任意随机变量 $W$， $ L \( bb(E) \[ W \] \) lt.eq bb(E) \[ L \( W \) \] \, $ 前提是这些期望是良定义的。
]
若所考虑的函数是可微的，凸性的另一种刻画方式是观察函数的线性近似如何下界该函数。这在 图~#link(<optim:fig:cvx>)[图 16.2] 中作了说明，并在下面形式化。

#thmbox("定义", "16.6")[
#strong[可微凸函数]#h(0.5em) 可微函数 $L : cal(W) arrow.r bb(R)$ 是凸的，当且仅当对所有 $bold(w) \, bold(v) in cal(W)$ $ L \( bold(v) \) gt.eq L \( bold(w) \) + chevron.l nabla L \( bold(w) \) \, bold(v) - bold(w) chevron.r . $ 函数 $L$ 是严格凸的，当且仅当上述不等式对任意 $bold(w) eq.not bold(v)$ 都是严格的。
] <optim:def:convex_differentiable>
上述刻画点明了凸函数在优化中的重要性：如果我们能找到一个梯度为零的点 $hat(bold(w))$，那么我们就知道已经找到了最小值，因为 $ nabla L \( hat(bold(w)) \) = upright(bold(0)) arrow.r.double.long forall bold(v) in bb(R)^P \, med L \( bold(v) \) gt.eq L \( hat(bold(w)) \) arrow.r.double.long L \( hat(bold(w)) \) = L^star.op . $ 这意味着，只要能够获得函数的梯度或其近似，我们就拥有判断是否找到了全局最小值的充分准则。如下文详述，在对光滑函数进行梯度下降时，凸性保证了以次线性速率收敛到最小值。

最后，若函数是二阶可微的，则函数的凸性可以用函数的海森矩阵来刻画。

#thmbox("命题", "16.4")[
#strong[二阶可微凸函数]#h(0.5em) 二阶可微函数 $L : cal(W) arrow.r bb(R)$ 是凸的，当且仅当其海森矩阵是半正定的， $ forall bold(w) in cal(W) \, med nabla^2 L \( bold(w) \) succ.curly.eq 0 \, med upright("即") \, med forall bold(w) \, bold(v) in cal(W) \, med chevron.l bold(v) \, nabla^2 L \( bold(w) \) bold(v) chevron.r gt.eq 0 . $ 函数 $L$ 是严格凸的，当且仅当海森矩阵是正定的，$forall bold(w) in cal(W) \, med nabla^2 L \( bold(w) \) succ 0$，即 $forall bold(w) \, bold(v) in cal(W)$，$chevron.l bold(v) \, nabla^2 L \( bold(w) \) bold(v) chevron.r > 0$。
] <optim:prop:convex_twice_differentiable>
=== 强凸函数
<强凸函数>
凸性还可以通过考虑 $mu$-强凸函数来加强。

#thmbox("定义", "16.7")[
#strong[强凸函数]#h(0.5em) 函数 $L : cal(W) arrow.r bb(R)$ 称为 $mu$-#strong[强凸]的（$mu > 0$），若对所有 $bold(w) \, bold(v) in cal(W)$ 和 $tau in \[ 0 \, 1 \]$ $ L \( tau bold(w) + \( 1 - tau \) bold(v) \) lt.eq tau L \( bold(w) \) + \( 1 - tau \) L \( bold(v) \) - mu / 2 tau \( 1 - tau \) parallel bold(w) - bold(v) parallel_2^2 . $ 可微函数 $L$ 是 $mu$-强凸的，当且仅当对所有 $bold(w) \, bold(v) in cal(W)$ $ L \( bold(v) \) gt.eq L \( bold(w) \) + chevron.l nabla L \( bold(w) \) \, bold(w) - bold(v) chevron.r + mu / 2 parallel bold(w) - bold(v) parallel_2^2 . $ 二阶可微函数是 $mu$-强凸的，当且仅当其海森矩阵满足 $ forall bold(w) in cal(W) \, med nabla^2 L \( bold(w) \) succ.curly.eq mu "I" \, med upright("即") \, med forall bold(w) \, bold(v) in cal(W) \, med chevron.l bold(v) \, nabla^2 L \( bold(w) \) bold(v) chevron.r gt.eq mu parallel bold(v) parallel_2^2 . $
] <optim:def:strongly_convex>
可微函数的强凸性刻画表明 $L \( bold(w) \)$ 被一个二次函数下界。 这使得我们能够设计线性收敛的算法，稍后将会说明。我们自然有以下蕴含关系 $ L upright(" 强凸") arrow.r.double.long L upright(" 严格凸") arrow.r.double.long L upright(" 凸") . $

#heading(level: 4, numbering: none)[关于任意范数]
<关于任意范数-2>
一个函数可以关于任意范数是强凸的，只需将 #link(<optim:def:strongly_convex>)[定义 16.7] 中的 $2$-范数替换为该范数即可。对于可微的强凸函数，我们有如下等价刻画，它将 #link(<optim:def:strongly_convex>)[定义 16.7] 推广到任意范数。

#thmbox("命题", "16.5")[
#strong[可微的强凸函数]#h(0.5em) 若可微函数 $L : cal(W) arrow.r bb(R)$ 关于集合 $cal(C)$ 上的范数 $parallel dot.op parallel$ 是 $mu$-强凸的，则对所有 $bold(w) \, bold(v) in cal(C)$ $ mu / 2 parallel bold(w) - bold(v) parallel^2 lt.eq underbrace(L \( bold(w) \) - L \( bold(v) \) - chevron.l nabla L \( bold(v) \) \, bold(w) - bold(v) chevron.r, B_L \( bold(w) \, bold(v) \)) . $
] <optim:prop:strongly_convex_any_norm>
显然，若函数 $L$ 是 $mu$-强凸的，则 $lambda L$ 是 $\( mu lambda \)$-强凸的。由于所有范数都是等价的，若一个函数关于某个范数是强凸的，那么它关于另一个范数也是强凸的。然而，明确指出强凸性所关于的范数可以得到更好的常数 $mu$（就例如梯度下降等算法的收敛速度而言，常数越大越好）。我们还强调，指出强凸性在哪个集合上成立也很重要。下面我们给出一些例子。

#thmbox("例", "16.1")[
#strong[强凸函数]#h(0.5em) 函数 $f \( bold(u) \) = 1 / 2 parallel bold(u) parallel_2^2$ 在 $bb(R)^M$ 上关于 $parallel dot.op parallel_2$ 是 $1$-强凸的。

函数 $f \( bold(u) \) = chevron.l bold(u) \, log bold(u) chevron.r$ 在 $triangle.stroked.t^M$ 上关于 $parallel dot.op parallel_1$ 是 $1$-强凸的。 应用 #link(<optim:prop:strongly_convex_any_norm>)[命题 16.5]， 我们对所有 $bold(p) \, bold(q) in triangle.stroked.t^M$ 得到 $ 1 / 2 parallel bold(p) - bold(q) parallel_1^2 lt.eq B_f \( bold(p) \, bold(q) \) = upright(K L) \( bold(p) \, bold(q) \) \, $ 这就是著名的 #strong[Pinsker 不等式]。 我们在 #link(<optim:fig:pinsker>)[图 16.1] 中对该不等式进行了实证验证。

更一般地，$f \( bold(u) \)$ 在任意有界集合 $cal(C) subset bb(R)_(+)^M$ 上关于 $parallel dot.op parallel_1$ 是 $1 / mu$-强凸的，其中 $mu = sup_(bold(u) in cal(C)) parallel bold(u) parallel_1$ @blondel_2019。 然而，它在 $bb(R)_(+)^M$ 上不是强凸的，因为该集合不是有界的。
]
#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/optim/fig/pinsker.pdf", width: 70%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 16.1* #h(0.4em) Pinsker 不等式 $1 / 2 parallel bold(p) - bold(q) parallel_1^2 lt.eq upright(K L) \( bold(p) \, bold(q) \)$ 的图形化验证， 其中 $bold(p) colon.eq \( pi \, 1 - pi \)$，$bold(q) colon.eq \( 0.3 \, 0.7 \)$。]]
] <optim:fig:pinsker>

=== 非凸函数
<非凸函数>
一般而言，函数的最小值点处梯度必为零，即 $ bold(w)^star.op in "arg min"_(bold(w) in cal(W)) L \( bold(w) \) arrow.r.double.long nabla L \( bold(w)^star.op \) = 0 . $ 为理解这一点，考虑函数 $F : t arrow.r L \( bold(w)^star.op - t nabla L \( bold(w)^star.op \) \)$。若 $nabla L \( bold(w)^star.op \) eq.not 0$，则 $F' \( 0 \) = - parallel nabla L \( bold(w)^star.op \) parallel_2^2 eq.not 0$。因此，存在一个小的 $t > 0$ 使得 $F \( t \) < F \( 0 \)$，即 $L \( bold(w)^star.op \)$ 不是最小值。然而，若函数不是凸的，其逆命题一般不成立：找到一个梯度为零的点并不能保证我们找到了全局最小值，如图~#link(<optim:fig:noncvx>)[图 16.3] 所示。

对于非凸函数，梯度为零的点被称为#strong[驻点]。驻点可能是#strong[局部极大值点]或#strong[局部极小值点]。形式化地，$hat(bold(w))$ 是局部极小值点，若 $ exists r > 0 \, med upright("使得") med forall bold(v) in cal(W) med upright("满足") med parallel bold(v) - hat(bold(w)) parallel lt.eq r \, med upright("都有") med L \( bold(v) \) gt.eq L \( hat(bold(w)) \) . $ 局部极大值点的定义类似，只是在 $hat(bold(w))$ 的邻域内 $L \( bold(v) \) lt.eq L \( hat(bold(w)) \)$。因此，对于非凸函数，收敛速度通常用梯度范数 $parallel nabla L \( bold(w)^t \) parallel_2$ 收敛到 $0$ 的速度来表示。这类理论结果并不保证收敛到全局最小值，而只是收敛到一个点，在该点处仅凭梯度信息先验地可能无法再取得进一步进展。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#grid(columns: 2, align: center, column-gutter: 1.2em, [#align(center)[#image("/images/optim/fig/cvx.pdf", width: 100%)]
#v(0.3em)
#align(center)[#text(size: 9.5pt)[*图 16.2* #h(0.4em) 凸函数：任意割线位于函数上方，任意切线位于函数下方，梯度为零的点是一个极小值点。]] <optim:fig:cvx>], [#align(center)[#image("/images/optim/fig/noncvx.pdf", width: 100%)]
#v(0.3em)
#align(center)[#text(size: 9.5pt)[*图 16.3* #h(0.4em) 非凸函数：梯度为零的点不一定是全局最小值点。]] <optim:fig:noncvx>])
]

== 性能保证
<optim:sec:perf>
对于给定的函数类，我们可以将算法的性能定义为该算法找到一个如 #link(<optim:eq:epsilon_accurate>)[式 (16.1)] 中所述的 $epsilon$-精确解所需的迭代次数。这被称为算法的#strong[计算复杂度]，记为 $ t = T \( epsilon \) . $ 另一种方式，算法的性能可以用#strong[收敛速度]来表述，即算法在 $t$ 次迭代后达到的精度， $ epsilon = R \( t \) \, $ 其中 $R$ 是一个当 $t arrow.r + oo$ 时趋于零的递减正函数。通常，$R$ 包含了被最小化函数的性质，例如其光滑常数 $beta$，以及初始点的信息，例如其函数值。相应的计算复杂度 $T \( epsilon \)$ 则由满足 $R \( t \) lt.eq epsilon$ 的最小迭代次数 $t$ 给出， $ T \( epsilon \) = min { t in bb(N) : R \( t \) lt.eq epsilon } . $

收敛速度通常可以通过考察第 $t$ 次迭代的进展比来分类，进展比定义为 $ rho_t colon.eq frac(R \( t \), R \( t - 1 \)) . $ 渐近收敛速度则定义为 $ rho_oo colon.eq lim_(t arrow.r + oo) rho_t . $ 我们可以将收敛速度分类如下。

+ #strong[次线性收敛速度，$rho_oo = 1$：]算法运行时间越长，进展越慢。也就是说，当 $t arrow.r + oo$ 时，相对进展最终趋于停滞。此类 $R \( t \)$ 的例子包括 $O \( 1 \/ t \) \, O \( 1 \/ t^2 \)$，或更一般地，对某个 $alpha > 0$ 的 $O \( 1 \/ t^alpha \)$。这等价于 $T \( epsilon \) = O \( epsilon^(- 1 \/ alpha) \)$。

+ #strong[线性收敛速度，$rho_oo = c in \( 0 \, 1 \)$：] 算法最终在每次迭代中达到恒定的相对进展状态，得到总体速度 $R \( t \) = O \( exp \( - c t \) \)$，其中 $c$ 取决于目标函数的性质。这对应于 $T \( epsilon \) = O \( c^(- 1) ln epsilon^(- 1) \)$。

+ #strong[超线性收敛速度，$rho_oo = 0$：] 相对进展在每次新迭代中都更好。例如，$R \( t \) = O \( exp \( - t^2 \) \)$ 会出现这种情况，得到 $T \( epsilon \) = O \( sqrt(ln epsilon^(- 1)) \)$；或者 $R \( t \) = O \( exp \( - 2^t \) \)$，这被专门称为#strong[二次速度]，得到 $T \( epsilon \) = O \( ln ln epsilon^(- 1) \)$。

这在 #link(<optim:fig:rates>)[图 16.4] 中进行了说明。

注意，"线性"一词可能具有误导性，因为这些收敛速率实际上是指数级的。它们之所以被称为"线性"，是因为其在对数尺度下的表现。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#grid(columns: 2, align: center, column-gutter: 0.6em, [#image("/images/optim/fig/convergence_rate.pdf", width: 100%)], [#image("/images/optim/fig/progress_ratio.pdf", width: 100%)])
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 16.4* #h(0.4em) #strong[左：]收敛速率。#strong[右：]进展比。具有次线性收敛速率的算法最终会停止取得进展。 具有线性收敛速率的算法最终会达到恒定进展的状态。 具有超线性收敛速率的算法在每次迭代后取得更快的进展。]]
] <optim:fig:rates>

#heading(level: 4, numbering: none)[上界与下界]
<上界与下界>
配备给定预言机（例如一阶预言机）的一类算法的最优性能可以被上界或下界所界定。这使得我们能够证明，仅能访问某类特定预言机的算法在理论上不可能优于某个数值。例如，在一阶预言机下最小化限制在 $\[ 0 \, 1 \]^P$ 上的 $beta$-光滑函数的计算复杂度下界为 $c / epsilon^P$ ~@nemirovski1983problem[1.1.7]。例如，取 $P = 10$ 且 $epsilon = 10^(- 3)$，则需要 $10^30$ 次迭代。注意，这些结果从构造上讲是悲观的。算法在该函数类的某个具体实例上的实际性能可能远好于这种最坏情形，拟牛顿法等流行算法便是如此。通过进一步将函数类限制为凸函数集合，可以获得更好的计算复杂度，而凸函数在优化以及许多其他领域中扮演着核心角色。

#heading(level: 4, numbering: none)[零阶与一阶的对比]
<零阶与一阶的对比>
对于光滑强凸函数类，最优一阶算法的计算复杂度（在常数因子和对数因子范围内）比最优零阶算法好 $P$ 倍 @nesterov2018lectures@nesterov2017random。 这一理论比较表明，虽然零阶优化算法在低维数 $P$ 的问题上可能与一阶优化算法表现相当，但在高维问题（即 $P gt.double 1$）上它们可能慢得多。

在不同的设定下，例如使用随机 预言机~@duchi2015optimal 或针对不同的函数类，比较结果可能略有不同，例如得到 $sqrt(P)$ 因子而非 $P$。然而，在当前所考虑的框架下，同样的结论依然成立：一阶优化算法可以提供与维数无关的快速收敛速率，而零阶优化算法的收敛速率通常依赖于问题的维数，使其不适合高维问题。

这解释了一阶算法在训练神经网络方面的巨大成功。幸运的是，利用#link(<chap:auto_diff>)[第 8 章] 中研究的反向模式自动微分，可以证明计算梯度所需的复杂度与求值函数本身大致相同~#link(<auto_diff:sec:complexity_dag>)[第 8.3.3 小节]。

== 本章小结
<本章小结>
- 我们在函数上可获得的信息可以通过#strong[预言机]的概念来形式化。零阶预言机只能对函数求值；一阶预言机还可以计算梯度；二阶预言机还可以计算海森矩阵或海森矩阵-向量积（HVP）。

- 本书中回顾的大多数优化算法都可以从#strong[变分视角]来看待，其中下一次迭代是通过优化函数近似与邻近项之间的权衡而产生的。不同的近似和不同的邻近项会导致不同的算法。

- 我们还回顾了不同的函数类以及性能保证。
