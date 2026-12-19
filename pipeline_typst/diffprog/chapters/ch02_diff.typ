#import "../template.typ": *

= 微分
<chap:diff>

在本章中，我们回顾关键的微分概念。 特别地，我们强调线性映射所扮演的基础性角色。

== 一元函数
<一元函数>
=== 导数
<diff:sec:der_def>
为了研究函数，我们需要刻画函数在点附近的无穷小变化，这由#strong[极限]的概念来定义。

#thmbox("定义", "2.1")[
#strong[极限]#h(0.5em) 我们称 $c in bb(R)$ 是 $f : bb(R) arrow.r bb(R)$ 当 $v in bb(R)$ 趋近于 $w in bb(R)$ 时的#strong[极限]，记作 $ lim_(v arrow.r w) f \( v \) = c \, $ 如果对任意 $epsilon > 0$，存在 $R > 0$，使得对任意满足 $0 < \| v - w \| lt.eq R$ 的 $v in bb(R)$，都有 $\| f \( v \) - c \| lt.eq epsilon$。
]
我们也可以写作：当 $v arrow.r w$ 时 $f \( v \) arrow.r c$。 极限在加法和乘法下保持不变。也就是说，若 $lim_(v arrow.r w) f \( v \) = c$ 且 $lim_(v arrow.r w) g \( v \) = d$，则对任意 $a \, b in bb(R)$，记 $\( a f + b g \) \( w \) colon.eq a f \( w \) + b g \( w \)$ 以及 $\( f g \) \( w \) colon.eq f \( w \) g \( w \)$，根据极限的定义，我们有 $lim_(v arrow.r w) \( a f + b g \) \( v \) = a c + b d$ 以及 $lim_(v arrow.r w) \( f g \) \( v \) = c d$。 极限在加法和数乘下保持不变这一性质通常被称为极限的线性性，后文的许多定义都将继承这一性质。

有了极限的概念，我们就可以界定一类"表现良好"的函数：其在任意点处的极限等于函数在该点处的取值的函数。满足这一性质的函数被称为#strong[连续的]。

#thmbox("定义", "2.2")[
#strong[连续函数]#h(0.5em) 函数 $f : bb(R) arrow.r bb(R)$ 在点 $w in bb(R)$ 处连续，如果 $ lim_(v arrow.r w) f \( v \) = f \( w \) . $ 若函数 $f$ 在其定义域内的所有点处都连续，则称 $f$ 是连续的。
] <diff:def:continuity>
尽管连续性的概念看起来是一个温和的假设，但机器学习中常用的若干函数，例如 Heaviside 阶跃函数（如~#link(<diff:fig:continuity>)[图 2.2] 左图所示），并不连续，因而需要特殊处理。

#thmbox("注", "2.1")[
#strong[小 $o$ 记号]#h(0.5em) 在下文中，我们将使用朗道（Landau）的小 $o$ 记号。我们写作 $ g \( v \) = o \( f \( v \) \) med upright("as") med v arrow.r w $ 如果 $ lim_(v arrow.r w) frac(\| g \( v \) \|, \| f \( v \) \|) = 0 . $ 也就是说，在极限 $v arrow.r w$ 下，函数 $f$ 支配 $g$。 例如，$f$ 在 $w$ 处连续当且仅当 $ f \( w + delta \) = f \( w \) + o \( 1 \) med upright("as") med delta arrow.r 0 . $
]
现在我们来解释导数。 考虑函数 $f : bb(R) arrow.r bb(R)$。如#link(<diff:fig:derivative>)[图 2.1] 所示，它在区间 $\[ w_0 \, w_0 + delta \]$ 上的取值可以由连接其函数值 $f \( w_0 \)$ 与 $f \( w_0 + delta \)$ 的割线来近似，割线是一条斜率为 $\( f \( w_0 + delta \) - f \( w_0 \) \) \/ delta$ 的线性函数。当 $w_0$ 附近的无穷小变化 $delta$ 趋于极限时，割线收敛于 $f$ 在 $w_0$ 处的#strong[切线]，由此得到的斜率便定义了 $f$ 在 $w_0$ 处的导数。下面的定义将这一直觉形式化。

#thmbox("定义", "2.3")[
#strong[导数]#h(0.5em) $f : bb(R) arrow.r bb(R)$ 在 $w in bb(R)$ 处的#strong[导数]定义为

#eqblock("(2.1)", $ f' \( w \) colon.eq lim_(delta arrow.r 0) frac(f \( w + delta \) - f \( w \), delta) \, $) <diff:eq:derivative_definition>

前提是该极限存在。若 $f' \( w \)$ 在某个特定的 $w$ 处有定义，我们称函数 $f$ 在 $w$ 处#strong[可微]。 若 $f$ 在任意 $w in bb(R)$ 处都可微，我们称它#strong[处处可微]，或简称可微。
] <diff:def:der>
#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/diff/fig/derivative.pdf", width: 65%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 2.1* #h(0.4em) 函数 $f$ 在点 $w_0$ 附近可以由一条割线局部近似，割线是斜率为 $a$、截距为 $b$ 的线性函数 $w mapsto a w + b$，它在 $w_0$ 处以值 $u_0 = f \( w_0 \)$ 穿过 $f$，并在 $w_0 + delta$ 处以值 $u_delta = f \( w_0 + delta \)$ 穿过 $f$。利用 $u_0 = a w_0 + b$ 与 $u_delta = a \( w_0 + delta \) + b$，我们求得其 斜率为 $a = \( f \( w_0 + delta \) - f \( w_0 \) \) \/ delta$，截距为 $b = f \( w_0 \) - a w_0$。函数 $f$ 在点 $w_0$ 处的导数 $f' \( w \)$ 于是定义为斜率 $a$ 当 $delta arrow.r 0$ 时的极限。 它就是 $f$ 在 $w_0$ 处切线的斜率。函数在 $w$ 处的取值 $f \( w \)$ 于是可以在 $w_0$ 附近由 $w mapsto f' \( w_0 \) w + f \( w_0 \) - f' \( w_0 \) w_0 = f \( w_0 \) + f' \( w_0 \) \( w - w_0 \)$ 局部近似。]]
] <diff:fig:derivative>

若 $f$ 在给定的 $w$ 处可微，则如以下命题所示，它在 $w$ 处必然#strong[连续]。 连续函数在给定点 $w$ 处的不可微性通常用折角来说明，如#link(<diff:fig:continuity>)[图 2.2] 所示。

#thmbox("命题", "2.1")[
#strong[可微性蕴含连续性]#h(0.5em) 若 $f : bb(R) arrow.r bb(R)$ 在 $w in bb(R)$ 处可微，则它在 $w in bb(R)$ 处连续。
] <diff:prop:dir_cont>
#block[
#strong[证明.] 用小 $o$ 记号表示，$f$ 在 $w$ 处可微是指存在 $f' \( w \) in bb(R)$，使得 $ f \( w + delta \) = f \( w \) + f' \( w \) delta + o \( delta \) med upright("as") med delta arrow.r 0 . $ 由于当 $delta arrow.r 0$ 时 $f' \( w \) delta + o \( delta \) = o \( 1 \)$， 故 $f$ 在 $w$ 处连续。~◻

]
#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/diff/fig/continuity.pdf", width: 80%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 2.2* #h(0.4em) 不连续性与不可微性的示意。 #strong[左。]一个不连续的函数，其函数值在 $0$ 处有一个跳跃。 #strong[中。]一个连续但非处处可微的函数， 在 $- 1$ 和 $1$ 处有折角。 #strong[右。]一个处处可微的函数。]]
] <diff:fig:continuity>

除了能够在 $w$ 的邻域内构造 $f$ 的线性近似之外，由于导数 $f'$ 是 $f$ 在 $w$ 处切线的斜率，它还告诉我们 $f$ 在 $w$ 附近的#strong[单调性]。 若 $f' \( w \)$ 为正，则函数在 $w$ 附近递增；反之，若 $f' \( w \)$ 为负，则函数递减。这类信息可用于开发迭代算法，例如梯度下降， 它通过计算形如 $w_(t + 1) = w_t - gamma f' \( w_t \)$（其中 $gamma > 0$）的迭代点来寻求最小化 $f$，从而沿 $f$ 在 $w_t$ 附近的下降方向移动。

对于若干初等函数，如 $w^n$、$e^w$、$ln w$、$cos w$ 或 $sin w$，它们的导数可以直接通过应用 #link(<diff:eq:derivative_definition>)[式 (2.1)] 中导数的定义得到，下面我们举例说明。

#thmbox("例", "2.1")[
#strong[幂函数的导数]#h(0.5em) 考虑 $f \( w \) = w^n$，其中 $w in bb(R)$，$n in bb(N) \\ { 0 }$。对任意 $delta in bb(R)$，我们有 $ frac(f \( w + delta \) - f \( w \), delta) & = frac(\( w + delta \)^n - w^n, delta)\
 & = frac(sum_(k = 0)^n binom(n, k) delta^k w^(n - k) - w^n, delta)\
 & = sum_(k = 1)^n binom(n, k) delta^(k - 1) w^(n - k)\
 & = binom(n, 1) w^(n - 1) + sum_(k = 2)^n binom(n, k) delta^(k - 1) w^(n - k) \, $ 其中，在第二行我们使用了二项式定理。由于 $binom(n, 1) = n$ 且 $lim_(delta arrow.r 0) sum_(k = 2)^n binom(n, k) delta^(k - 1) w^(n - k) = 0$，我们得到 $f' \( w \) = n w^(n - 1)$。
] <diff:exm:analytic_der>
#thmbox("注", "2.2")[
#strong[定义在 $bb(R)$ 的子集 $cal(U)$ 上的函数]#h(0.5em) 为简单起见，我们针对定义在整个实数集 $bb(R)$ 上的函数给出了导数的定义。如果函数 $f : cal(U) arrow.r bb(R)$ 定义在实数集的一个子集 $cal(U) subset.eq bb(R)$ 上， 例如定义在 $cal(U) = bb(R)_(+)$ 上的 $f \( w \) = sqrt(w)$，那么 $f$ 在 $w in cal(U)$ 处的导数 由~#link(<diff:eq:derivative_definition>)[式 (2.1)] 中的极限定义，前提是函数 $f$ 在 $w$ 的某个邻域内有良好定义，也就是说，存在 $r > 0$ 使得对任意 $\| delta \| lt.eq r$ 都有 $w + delta in cal(U)$。如果 $f$ 在 $cal(U)$ 的#strong[内部]（即满足当 $r$ 足够小时 ${ w + delta : \| delta \| lt.eq r } subset.eq cal(U)$ 的点 $w in cal(U)$ 的集合）中的任意一点 $w$ 处都可微， 则称 $f$ 是#strong[处处可微的]，简称可微的。对于位于 $cal(U)$ 边界上的点（例如当 $cal(U) = \[ a \, b \]$ 时的 $a$ 和 $b$）， 可以定义 $f$ 在 $a$ 和 $b$ 处的右导数和左导数，即分别从右侧逼近 $a$ 或从左侧逼近 $b$ 来取极限。
]
=== 微积分运算法则
<diff:sec:calculus_rules>
对于给定的 $w in bb(R)$ 以及两个函数 $f : bb(R) arrow.r bb(R)$ 和 $g : bb(R) arrow.r bb(R)$，在 $f$ 和 $g$ 在 $w$ 处可微性的适当条件下， $f$ 和 $g$ 的初等运算（如它们的和、积或复合）的导数可以很容易地从导数的定义推导出来。例如，如果 $f$ 和 $g$ 的导数在 $w$ 处存在，那么它们的加权和或乘积的导数也存在，并满足以下法则

#block(width: 100%, above: 0.6em, below: 0.6em)[#align(center)[$ forall a \, b in bb(R) \, med \( a f + b g \)' \( w \) & = a f' \( w \) + b g' \( w \) #h(2em) upright("（线性性）")\
\( f g \)' \( w \) & = f' \( w \) g \( w \) + f \( w \) g' \( w \) \, #h(2em) upright("（乘积法则）") $]] 

其中 $\( f g \) \( w \) colon.eq f \( w \) g \( w \)$。线性性可以直接由极限的线性性验证。对于乘积法则，用小 $o$ 记号表示，当 $delta arrow.r 0$ 时，我们有 $ \( f g \) \( w + delta \) & = \( f \( w \) + f' \( w \) delta + o \( delta \) \) \( g \( w \) + g' \( w \) delta + o \( delta \) \)\
 & = f \( w \) g \( w \) + f' \( w \) g \( w \) delta + f \( w \) g' \( w \) delta + o \( delta \) \, $ 由此得证。

如果 $g$ 在 $w$ 处的导数以及 $f$ 在 $g \( w \)$ 处的导数存在，那么复合函数 $\( f compose g \) \( w \) colon.eq f \( g \( w \) \)$ 在 $w$ 处的导数 存在，且由下式给出

#block(width: 100%, above: 0.6em, below: 0.6em)[#align(center)[$ quad \( f compose g \)' \( w \) = f' \( g \( w \) \) g' \( w \) . #h(2em) upright("（链式法则）") $]] 

我们将在 #link(<diff:thm:chain_rule>)[命题 2.2] 中更一般地证明这一结果。 正如后文所见，线性性和乘积法则可以看作链式法则的副产品，这使得链式法则成为求微分的基石。

考虑一个可以用初等函数的和、积或复合表达的函数，例如 $f \( w \) colon.eq e^w ln w + cos w^2$。它的导数可以通过对 $f$ 分解为初等运算和 初等函数的结构应用上述法则来计算。

#thmbox("例", "2.2")[
#strong[应用求微分法则]#h(0.5em) 考虑 $f \( w \) colon.eq e^w ln w + cos w^2$。 $f$ 在 $w > 0$ 处的导数可以 按如下步骤逐步计算，记 $"sq" \( w \) colon.eq w^2$， $ quad f' \( w \) & = \( exp dot.op ln \)' \( w \) + \( cos compose "sq" \)' \( w \)\
quad \( exp dot.op ln \)' \( w \) & = exp' \( w \) dot.op ln \( w \) + exp \( w \) dot.op ln' \( w \)\
quad quad \( cos compose "sq" \)' \( w \) & = cos' \( "sq" \( w \) \) "sq"' \( w \)\
quad exp' \( w \) & = exp \( w \) \, quad ln' \( w \) = 1 \/ w \,\
quad "sq"' \( w \) & = 2 w \, quad cos' \( w \) = - sin \( w \) . quad $ 因此我们得到 $f' \( w \) = e^w ln w + e^w \/ w - 2 w sin w^2$。
] <diff:exm:symb_der>
这样的过程是纯机械性的，因而适合自动化流程，这正是 #link(<chap:auto_diff>)[第 8 章] 中介绍的自动微分的核心思想。

=== 莱布尼茨记号
<莱布尼茨记号>
导数的概念最早由牛顿和莱布尼茨在 18#super[th] 世纪独立提出~@ball1960short。后者 将导数视为无穷小变化的商。也就是说，记 $u = f \( w \)$ 为通过 $f$ 依赖于 $w$ 的变量，莱布尼茨将 $f$ 的导数视为商 $ f' = frac(d u, d w) quad upright("其中") quad f' \( w \) = frac(d u, d w)\|_w $ 其中 $d u$ 和 $d w$ 分别表示 $u$ 和 $w$ 的无穷小变化，符号 $\|_w$ 表示在给定点 $w$ 处求导数的值。 这种记号简化了最早由莱布尼茨发现的链式法则的表述~@rodriguez2010semiotic，因为对于 $v = g \( w \)$ 和 $u = f \( v \)$，我们有 $ frac(d u, d w) = frac(d u, d v) dot.op frac(d v, d w) . $ 这暗示了在考虑复合时导数是相乘的。在求值时，莱布尼茨记号下的链式法则恢复了上面给出的公式： $ frac(d u, d w)\|_w = frac(d u, d v)\|_(g \( w \)) frac(d v, d w)\|_w = f' \( g \( w \) \) g' \( w \) = \( f compose g \)' \( w \) . $ 莱布尼茨记号能够将链式法则表示为商的简单乘积，这使它在几个世纪中广受欢迎，尤其是在 力学领域~@ball1960short。莱布尼茨记号背后的原理，即"无穷小变化"的概念，因其潜在的逻辑问题而受到后来数学家的质疑~@ball1960short。由欧拉首先引入、后经拉格朗日进一步推广的记号 $f' \( w \)$~@cajori1993history 随后在众多数学教科书中占据了主导地位。无穷小变化的概念后来通过使用超实数集得到了严格定义。超实数通过将每个数视为一个非无穷小部分与一个无穷小部分之和来扩展实数集~@hewitt1948rings。无穷小变化的形式体系还通过对偶数的概念支撑了自动微分算法的发展。

== 多元函数
<多元函数>
=== 方向导数
<方向导数>
现在我们考虑一个具有多维输入 $bold(w) colon.eq \( w_1 \, dots.h \, w_P \) in bb(R)^P$ 的函数 $f : bb(R)^P arrow.r bb(R)$。 机器学习中最重要的例子是这样一个函数：它把神经网络在 $bb(R)^P$ 中的参数 $bold(w)$ 映射到 $bb(R)$ 中的一个损失值。$f$ 的变化需要沿特定方向来定义，例如 $f$ 在 $bold(w) in bb(R)^P$ 处沿方向 $bold(v) in bb(R)^P$ 变化量为 $delta > 0$ 时的变化 $f \( bold(w) + delta bold(v) \) - f \( bold(w) \)$。 这一考虑自然引出了方向导数的定义。

#thmbox("定义", "2.4")[
#strong[方向导数]#h(0.5em) 函数 $f$ 在 $bold(w)$ 处沿#strong[方向] $bold(v)$ 的#strong[方向导数]定义为

#block(width: 100%, above: 0.6em, below: 0.6em)[#align(center)[$ partial f \( bold(w) \) \[ bold(v) \] colon.eq lim_(delta arrow.r 0) frac(f \( bold(w) + delta bold(v) \) - f \( bold(w) \), delta) \, $]] 

前提是该极限存在。
] <diff:def:dir_deriv>
我们使用记号 $\[ bold(v) \]$ 是为了强调：对于给定的输入 $bold(w)$，我们可以把 $bold(v) mapsto partial f \( bold(w) \) \[ bold(v) \]$ 看作一个函数。这对于定义 $f$ 在 $bold(w)$ 处的可微性（#link(<diff:def:differentiability>)[定义 2.6]）以及稍后定义线性映射（#link(<diff:sec:jvp_vjp>)[第 2.3 节]）至关重要。

方向导数的一个例子是计算函数 $f$ 在 $bold(w)$ 处沿任一典范方向的导数 $ bold(e)_i colon.eq \( 0 \, dots.h \, 0 \, underbrace(1, i) \, 0 \, dots.h \, 0 \) . $ 由此我们可以定义#strong[偏导数]的概念，对 $i in \[ P \]$ 记为

#block(width: 100%, above: 0.6em, below: 0.6em)[#align(center)[$ partial_i f \( bold(w) \) colon.eq partial f \( bold(w) \) \[ bold(e)_i \] = lim_(delta arrow.r 0) frac(f \( bold(w) + delta bold(e)_i \) - f \( bold(w) \), delta) . $]] 

在莱布尼茨记号下，这也记作 $partial_i f \( bold(w) \) = frac(partial f \( bold(w) \), partial w_i)$ 或 $partial_i f \( bold(w) \) = partial_(w_i) f \( bold(w) \)$。由于只沿函数的第 $i$#super[th] 个坐标移动，偏导数相当于对函数 $omega_i mapsto f \( w_1 \, dots.h \, omega_i \, dots.h \, w_P \)$ 在 $omega_i$ 附近求微分，而让所有其他坐标固定在它们的值 $w_i$。

=== 梯度
<diff:sec:grad>
现在我们介绍梯度向量，它汇集了各偏导数。我们首先回顾线性映射与线性形式的定义。

#thmbox("定义", "2.5")[
#strong[线性映射、线性形式]#h(0.5em) 若函数 $l : bb(R)^P arrow.r bb(R)^M$ 对任意 $a_1 \, a_2 in bb(R)$，$bold(v)_1 \, bold(v)_2 in bb(R)^D$ 满足 $ l \[ a_1 bold(v)_1 + a_2 bold(v)_2 \] = a_1 l \[ bold(v)_1 \] + a_2 l \[ bold(v)_2 \] \, $ 则称其为#strong[线性映射]。 取值于 $bb(R)$ 的线性映射 $l : bb(R)^P arrow.r bb(R)$ 称为#strong[线性形式]。
] <diff:def:linear>
线性性在函数的可微性中起着关键作用。

#thmbox("定义", "2.6")[
#strong[可微性、单输出情形]#h(0.5em) 函数 $f : bb(R)^P arrow.r bb(R)$ 在 $bold(w) in bb(R)^P$ 处是#strong[可微的]，如果它的方向导数沿任意方向都有定义、对任意方向 $bold(v)$ 都是线性的，并且 $ lim_(parallel bold(v) parallel_2 arrow.r 0) frac(\| f \( bold(w) + bold(v) \) - f \( bold(w) \) - partial f \( bold(w) \) \[ bold(v) \] \|, parallel bold(v) parallel_2) = 0 \, $ 其中 $parallel bold(v) parallel_2 colon.eq sqrt(chevron.l bold(v) \, bold(v) chevron.r)$。
] <diff:def:differentiability>
现在我们可以引入梯度。

#thmbox("定义", "2.7")[
#strong[梯度]#h(0.5em) 可微函数 $f : bb(R)^P arrow.r bb(R)$ 在点 $bold(w) in bb(R)^P$ 处的#strong[梯度]定义为偏导数构成的向量 $ nabla f \( bold(w) \) colon.eq vec(partial_1 f \( bold(w) \), dots.v, partial_P f \( bold(w) \)) = vec(partial f \( bold(w) \) \[ bold(e)_1 \], dots.v, partial f \( bold(w) \) \[ bold(e)_P \]) in bb(R)^P . $ 由线性性，$f$ 在 $bold(w)$ 处沿方向 $bold(v) = sum_(i = 1)^P v_i bold(e)_i$ 的方向导数由下式给出： $ quad partial f \( bold(w) \) \[ bold(v) \] = sum_(i = 1)^P v_i partial f \( bold(w) \) \[ bold(e)_i \] = chevron.l bold(v) \, nabla f \( bold(w) \) chevron.r in bb(R) . $
] <diff:def:gradient>
这里，$chevron.l dot.op \, dot.op chevron.r$ 表示内积。 我们在 #link(<diff:sec:euc_spaces>)[第 2.3.2 小节] 中给出其在欧几里得空间中的定义。

在上面的定义中，梯度可以用来计算方向导数这一事实，只是 $partial f \( bold(w) \) \[ bold(v) \]$ 关于 $bold(v)$ 的线性性的直接推论。然而，在后续小节介绍的更抽象的情形中，梯度将直接通过这一性质来定义。

举一个简单的例子，形如 $f \( bold(w) \) = chevron.l bold(a) \, bold(w) chevron.r = sum_(i = 1)^P a_i w_i$ 的任意线性函数都是可微的，因为对任意 $bold(v)$，特别地当 $parallel bold(v) parallel arrow.r 0$ 时，我们有 $\( chevron.l bold(a) \, bold(w) + bold(v) chevron.r - chevron.l bold(a) \, bold(w) chevron.r - chevron.l bold(a) \, bold(v) chevron.r \) \/ parallel bold(v) parallel_2 = 0$。 此外，它的梯度自然为 $nabla f \( bold(w) \) = bold(a)$。

更一般地，为了证明一个函数可微并求出其梯度，一种方法是在 $bold(v) = upright(bold(0))$ 附近近似 $f \( bold(w) + bold(v) \)$。 如果我们能找到一个向量 $bold(g)$ 使得 $ f \( bold(w) + bold(v) \) = f \( bold(w) \) + chevron.l bold(g) \, bold(v) chevron.r + o \( parallel bold(v) parallel_2 \) \, $ 那么 $f$ 在 $bold(w)$ 处可微，因为 $chevron.l bold(g) \, dot.op chevron.r$ 是线性的。 此外，此时 $bold(g)$ 就是 $f$ 在 $bold(w)$ 处的梯度。

#thmbox("注", "2.3")[
#strong[Gateaux 可微性与 Fréchet 可微性]#h(0.5em) 可微性存在多种定义。#link(<diff:def:differentiability>)[定义 2.6] 中给出的定义是#strong[Fréchet 可微]函数的定义。另一方面，如果 $f : bb(R)^P arrow.r bb(R)$ 沿任意方向都有良定义的方向导数，则称该函数是#strong[Gateaux 可微的]。注意，沿任意方向的方向导数存在并不是函数可微的充分条件。换言之，任何 Fréchet 可微函数都是 Gateaux 可微的，但反之不然。作为反例，可以验证函数 $f \( x_1 \, x_2 \) colon.eq x_1^3 \/ \( x_1^2 + x_2^2 \)$ 在 $0$ 处是 Gateaux 可微的，但在 $0$ 处不是（Fréchet）可微的（因为其在 0 处的方向导数不是线性的）。

一些作者还要求 Gateaux 可微函数沿任意方向的方向导数都是线性的。这样的函数仍然不一定是 Fréchet 可微函数。事实上，#link(<diff:def:differentiability>)[定义 2.6] 中的极限是对任意趋于 $0$ 的向量（可能以病态的方式）取的，而方向导数仅从单一方向的角度考察这类极限。

在本章的剩余部分， 所有可微性的定义均指 Fréchet 可微性。
]
下一个例子说明如何计算 logistic 损失的梯度，并验证其可微性。

#thmbox("例", "2.3")[
#strong[logistic 损失的梯度]#h(0.5em) 考虑 logistic 损失 $ell \( bold(theta) \, bold(y) \) colon.eq - chevron.l bold(y) \, bold(theta) chevron.r + log sum_(i = 1)^M e^(theta_i)$， 它度量 logits $bold(theta) in bb(R)^M$ 相对于正确标签 $bold(y) in { bold(e)_1 \, dots.h \, bold(e)_M }$ 的预测误差。 让我们在固定 $bold(y)$ 的条件下计算该损失关于 $bold(theta)$ 的梯度，即我们要计算 $f \( bold(theta) \) colon.eq ell \( bold(theta) \, bold(y) \)$ 的梯度。 将 $f$ 分解为 $f = l + upright(l o g s u m e x p)$，其中 $l \( bold(theta) \) colon.eq chevron.l - bold(y) \, bold(theta) chevron.r$，且 $ upright(l o g s u m e x p) \( bold(theta) \) colon.eq log sum_(i = 1)^M exp \( theta_i \) \, $ 即 log-sum-exp 函数。 函数 $l$ 是线性的，因此可微，其梯度为 $nabla l \( bold(theta) \) = - bold(y)$。因此我们关注 $upright(l o g s u m e x p)$。记 $exp \( bold(theta) \) = \( exp \( theta_1 \) \, dots.h \, exp \( theta_M \) \)$，利用 $exp \( x \) = 1 + x + o \( x \)$、$log \( 1 + x \) = x + o \( x \)$，并记 $dot.c$ 为逐元素乘积，我们得到 $ upright(l o g s u m e x p) \( bold(theta) + bold(v) \) & = log (chevron.l exp \( bold(theta) + bold(v) \) \, "𝟏" chevron.r)\
 & = log (chevron.l exp \( bold(theta) \) dot.c exp \( bold(v) \) \, "𝟏" chevron.r)\
 & = log (chevron.l exp \( bold(theta) \) dot.c \( "𝟏" + bold(v) + o \( parallel bold(v) parallel_2 \) \) \, "𝟏" chevron.r)\
 & = log (chevron.l exp \( bold(theta) \) \, "𝟏" chevron.r + chevron.l exp \( bold(theta) \) \, bold(v) chevron.r + o \( parallel bold(v) parallel_2 \))\
 & = log (chevron.l exp \( bold(theta) \) \, "𝟏" chevron.r) + ⟨frac(exp \( bold(theta) \), chevron.l exp \( bold(theta) \) \, "𝟏" chevron.r) \, bold(v)⟩ + o \( parallel bold(v) parallel_2 \) . $ 上述对 $upright(l o g s u m e x p) \( bold(theta) + bold(v) \)$ 的分解表明它是可微的，且 $nabla upright(l o g s u m e x p) \( bold(theta) \) = upright(s o f t a r g m a x) \( bold(theta) \)$，其中 $ upright(s o f t a r g m a x) \( bold(theta) \) & colon.eq (e^(theta_1) \/ (sum_(j = 1)^M e^(theta_j)) \, dots.h \, e^(theta_M) \/ (sum_(j = 1)^M e^(theta_j))) . $ 综上，我们得到 $nabla f \( bold(theta) \) = - bold(y) + upright(s o f t a r g m a x) \( bold(theta) \)$。
] <diff:exm:grad>
#heading(level: 4, numbering: none)[梯度的线性性]
<梯度的线性性>
多输入函数的可微性概念自然地继承了单输入函数导数的线性性。对任意 $u_1 \, dots.h \, u_M in bb(R)$ 以及任意在 $bold(w)$ 处可微的多输入函数 $f_1 \, dots.h \, f_M$，函数 $u_1 f_1 + dots.h + u_M f_M$ 在 $bold(w)$ 处可微，且其梯度为 $ nabla \( u_1 f_1 + dots.h + u_M f_M \) \( bold(w) \) = u_1 nabla f_1 \( bold(w) \) + dots.h + u_M nabla f_M \( bold(w) \) . $

#heading(level: 4, numbering: none)[梯度为什么有用？]
<梯度为什么有用>
当 $f$ 可微时，若 $ chevron.l bold(v) \, nabla f \( bold(w) \) chevron.r > 0 \, $ 则称 $bold(v)$ 是 $f$ 从 $bold(w)$ 出发的一个#strong[上升方向]。 反之，若 $ chevron.l bold(v) \, nabla f \( bold(w) \) chevron.r < 0 \, $ 则称 $bold(v)$ 是 $f$ 从 $bold(w)$ 出发的一个#strong[下降方向]。 根据这一定义，梯度给出了 $f$ 从 $bold(w)$ 出发的#strong[最陡上升方向]。为说明原因，我们注意到 $ "arg max"_(bold(v) in bb(R)^P \, parallel bold(v) parallel_2 lt.eq 1) chevron.l bold(v) \, nabla f \( bold(w) \) chevron.r & = "arg max"_(bold(v) in bb(R)^P \, parallel bold(v) parallel_2 lt.eq 1) partial f \( bold(w) \) \[ bold(v) \]\
 & = nabla f \( bold(w) \) \/ parallel nabla f \( bold(w) \) parallel_2 \, $ 其中我们假设 $nabla f \( bold(w) \) eq.not upright(bold(0))$。梯度 $nabla f \( bold(w) \)$ 与函数的水平集（即共享同一函数值 $f \( bold(w) \)$ 的点 $bold(w)$ 的集合）正交，并指向 $f$ 取值更大的方向，如#link(<diff:fig:gradient>)[图 2.3] 所示。 反之，负梯度 $- nabla f \( bold(w) \)$ 指向 $f$ 取值更小的方向。这一观察促成了梯度下降等优化算法的发展。该算法基于迭代地执行更新 $bold(w)_(t + 1) colon.eq bold(w)_t - gamma nabla f \( bold(w)_t \)$，其中 $gamma > 0$。因此，它通过沿 $bold(w)_t$ 附近的#strong[最陡下降方向]（在相差一个乘性因子的意义下由 $- nabla f \( bold(w)_t \)$ 给出）移动来寻找 $f$ 的极小值点。 更多细节另见#link(<optim:rem:descent_dir>)[定义 18.1]。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#grid(columns: 2, align: center, column-gutter: 1.2em, [#align(center)[#image("/images/diff/fig/gradient.pdf", width: 100%)]
#v(0.3em)
#align(center)[#text(size: 9.5pt)[*图 2.3* #h(0.4em) 函数 $f : bb(R)^2 arrow.r bb(R)$ 在 $\( w_1 \, w_2 \)$ 处的梯度是水平集 $L_(f \( w_1 \, w_2 \)) = { \( w'_1 \, w'_2 \) : f \( w'_1 \, w'_2 \) = f \( w_1 \, w_2 \) }$ 的切空间的法向量，并指向函数值更大的点。]] <diff:fig:gradient>], [#align(center)[#image("/images/diff/fig/dir_deriv.pdf", width: 100%)]
#v(0.3em)
#align(center)[#text(size: 9.5pt)[*图 2.4* #h(0.4em) 参数曲线 $f : bb(R) arrow.r bb(R)^2$ 在 $w$ 处的方向导数是曲线在点 $f \( w \) in bb(R)^2$ 处的切线。]] <diff:fig:directional_deriv>])
]

=== 雅可比矩阵
<diff:sec:jac>
现在考虑多输出函数 $f : bb(R)^P arrow.r bb(R)^M$，其定义为 $f \( bold(w) \) colon.eq \( f_1 \( bold(w) \) \, dots.h \, f_M \( bold(w) \) \)$，其中 $f_j : bb(R)^P arrow.r bb(R)$。机器学习中一个典型的例子是神经网络。方向导数的概念可以推广到这类函数，方法是将其定义为由逐坐标的方向导数组成的向量： $ partial f \( bold(w) \) \[ bold(v) \] colon.eq lim_(delta arrow.r 0) frac(f \( bold(w) + delta bold(v) \) - f \( bold(w) \), delta) = lim_(delta arrow.r 0) vec(frac(f_1 \( bold(w) + delta bold(v) \) - f_1 \( bold(w) \), delta), dots.v, frac(f_M \( bold(w) + delta bold(v) \) - f_M \( bold(w) \), delta)) in bb(R)^M \, $ 其中各极限（若存在）逐坐标地取。因此，$f$ 在方向 $bold(v) in bb(R)^P$ 上的方向导数是汇集了每个 $f_j$ 的方向导数的向量，即 $partial f \( bold(w) \) \[ bold(v) \] = \( partial f_j \( bold(w) \) \[ bold(v) \] \)_(j = 1)^M$。特别地，我们可以将 $f$ 在 $bold(w)$ 处的#strong[偏导数]定义为向量 $ partial_i f \( bold(w) \) colon.eq partial f \( bold(w) \) \[ bold(e)_i \] = vec(partial_i f_1 \( bold(w) \), dots.v, partial_i f_M \( bold(w) \)) in bb(R)^M . $ 与导数的通常定义一样，方向导数可以提供函数在当前输入附近的线性近似，如#link(<diff:fig:directional_deriv>)[图 2.4] 中针对参数曲线 $f : bb(R) arrow.r bb(R)^2$ 所示。

正如单输出情形一样，可微性不仅定义为沿任意方向的方向导数存在，还要求在所选方向上具有线性性。

#thmbox("定义", "2.8")[
#strong[可微性，多输出情形]#h(0.5em) 若函数 $f : bb(R)^P arrow.r bb(R)^M$ 在点 $bold(w) in bb(R)^P$ 处的方向导数沿任意方向都有定义、且在任意方向上都是线性的，并且 $ lim_(parallel bold(v) parallel_2 arrow.r 0) frac(parallel f \( bold(w) + bold(v) \) - f \( bold(w) \) - partial f \( bold(w) \) \[ bold(v) \] parallel_2, parallel bold(v) parallel_2) = 0 \, $ 则称该函数在点 $bold(w)$ 处（Fréchet）#strong[可微]。
] <diff:def:differentiability_jac>
每个坐标函数的偏导数汇集在一起构成#strong[雅可比矩阵]。

#thmbox("定义", "2.9")[
#strong[雅可比矩阵]#h(0.5em) 可微函数 $f : bb(R)^P arrow.r bb(R)^M$ 在 $bold(w)$ 处的#strong[雅可比]定义为汇集各坐标函数偏导数的矩阵（前提是这些偏导数存在）， $ bold(partial) f \( bold(w) \) & colon.eq mat(delim: "(", partial_1 f_1 \( bold(w) \), dots.h, partial_P f_1 \( bold(w) \); dots.v, dots.down, dots.v; partial_1 f_M \( bold(w) \), dots.h, partial_P f_M \( bold(w) \)) in bb(R)^(M times P) . $ 雅可比矩阵可以表示为偏导数列的堆叠，或梯度行的堆叠， $ bold(partial) f \( bold(w) \) & = vec(partial_1 f \( bold(w) \) \, dots.h \, partial_P f \( bold(w) \)) = vec(nabla f_1 \( bold(w) \)^top, dots.v, nabla f_M \( bold(w) \)^top) in bb(R)^(M times P) . $ 由线性性，$f$ 在 $bold(w)$ 处沿任意输入方向 $bold(v) = sum_(i = 1)^P v_i bold(e)_i in bb(R)^P$ 的方向导数为 $ partial f \( bold(w) \) \[ bold(v) \] = sum_(i = 1)^P v_i partial_i f \( bold(w) \) = bold(partial) f \( bold(w) \) bold(v) in bb(R)^M . $
] <diff:def:jac>
注意，我们使用粗体的 $bold(partial)$ 来表示被视为矩阵的雅可比。雅可比矩阵自然地推广了前文介绍的导数与梯度概念。与单输入情形一样，要证明一个函数可微，一种方法是在 $bold(v) = upright(bold(0))$ 附近对 $f \( bold(w) + bold(v) \)$ 进行逼近。如果我们能找到一个线性映射 $l$，使得 $ f \( bold(w) + bold(v) \) = f \( bold(w) \) + l \[ bold(v) \] + o \( parallel bold(v) parallel_2 \) \, $ 那么 $f$ 在 $bold(w)$ 处可微。此外，若 $l$ 由矩阵 $bold(J)$ 表示，即 $l \[ bold(v) \] = bold(J) bold(v)$，则 $bold(J) = bold(partial) f \( bold(w) \)$。

举一个简单的例子，任何线性函数 $f \( bold(w) \) = bold(A) bold(w)$（其中 $bold(A) in bb(R)^(M times P)$）都是可微的，因为它的所有逐坐标分量都是单输出线性函数，且 $f$ 在任意 $bold(w)$ 处的雅可比为 $bold(partial) f \( bold(w) \) = bold(A)$。

#thmbox("注", "2.4")[
#strong[雅可比的特殊情形]#h(0.5em) 对于单输出函数 $f : bb(R)^P arrow.r bb(R)$，即 $M = 1$，雅可比矩阵退化为一个行向量，即#strong[梯度的转置]， $ bold(partial) f \( bold(w) \) = nabla f \( bold(w) \)^top in bb(R)^(1 times P) . $ 对于单输入函数 $f : bb(R) arrow.r bb(R)^M$，雅可比退化为一个由方向导数组成的列向量，记作 $ bold(partial) f \( w \) = f' \( w \) colon.eq vec(f'_1 \( w \), dots.v, f'_M \( w \)) in bb(R)^(M times 1) . $ 对于单输入单输出函数 $f : bb(R) arrow.r bb(R)$，雅可比退化为 $f$ 的导数，即 $ bold(partial) f \( w \) = f' \( w \) in bb(R) . $
] <diff:remark:jac_scalar_case>
下一个例子展示了将可微函数 $sigma$（例如 softplus 激活函数，激活函数的回顾参见 #link(<neural_nets:sec:activations>)[第 4.4 节]）逐元素作用时的雅可比矩阵的形式。此时，雅可比具有简单的对角矩阵形式。因此，与该函数相关的方向导数可以简单地由逐元素乘积给出：无需像 #link(<diff:def:jac>)[定义 2.9] 所暗示的那样进行完整的矩阵-向量乘积。我们将在 #link(<diff:sec:jvp_vjp>)[第 2.3 节] 中重新讨论这一点。

#thmbox("例", "2.4")[
#strong[softplus 激活函数的雅可比矩阵]#h(0.5em) 考虑对 $bold(w) in bb(R)^P$ 逐元素作用的 softplus 函数，其定义为 $ f \( bold(w) \) colon.eq vec(sigma \( w_1 \), dots.v, sigma \( w_P \)) in bb(R)^P quad upright("其中") quad sigma \( w \) colon.eq log \( 1 + e^w \) . $ 由于 $sigma$ 可微，该函数的每个坐标都可微，因此整体函数可微。$f$ 的第 $j$#super[th] 个坐标与 $bold(w)$ 的第 $i$#super[th] 个坐标（$i eq.not j$）无关，故当 $i eq.not j$ 时 $partial_i f_j \( bold(w) \) = 0$。当 $i = j$ 时，结果归结为 $sigma$ 在 $w_j$ 处的导数，即 $partial_j f_j \( bold(w) \) = sigma' \( w_j \)$， 其中 $sigma' \( w \) = e^w \/ \( 1 + e^w \)$。因此 $f$ 的雅可比是一个对角矩阵 $ bold(partial) f \( bold(w) \) = "diag" \( sigma' \( w_1 \) \, dots.h \, sigma' \( w_P \) \) colon.eq mat(delim: "(", sigma' \( w_1 \), 0, dots.h, 0; 0, dots.down, dots.down, dots.v; dots.v, dots.down, dots.down, 0; 0, dots.h, 0, sigma' \( w_P \)) . $
] <diff:exm:softplus>
#heading(level: 4, numbering: none)[链式法则]
<链式法则>
在掌握了可微性的一般定义以及相关的对象------梯度与雅可比之后，我们现在可以推广此前针对单输入单输出函数引入的链式法则。

#thmbox("命题", "2.2")[
#strong[链式法则]#h(0.5em) 考虑 $f : bb(R)^P arrow.r bb(R)^M$ 与 $g : bb(R)^M arrow.r bb(R)^R$。若 $f$ 在 $bold(w) in bb(R)^P$ 处可微，且 $g$ 在 $f \( bold(w) \) in bb(R)^M$ 处可微，则复合函数 $g compose f : bb(R)^P arrow.r bb(R)^R$ 在 $bold(w) in bb(R)^P$ 处可微，且其雅可比为 $ underbrace(bold(partial) \( g compose f \) \( bold(w) \), R times P) = underbrace(bold(partial) g \( f \( bold(w) \) \), R times M) underbrace(bold(partial) f \( bold(w) \), M times P) . $
] <diff:thm:chain_rule>
#block[
#strong[证明.] 我们利用 $f$ 在 $bold(w)$ 处以及 $g$ 在 $f \( bold(w) \)$ 处的可微性，逐步逼近 $g compose f \( bold(w) + bold(v) \)$： $ g \( f \( bold(w) + bold(v) \) \) & = g \( f \( bold(w) \) + bold(partial) f \( bold(w) \) bold(v) + o \( parallel bold(v) parallel \) \)\
 & = g \( f \( bold(w) \) \) + bold(partial) g \( f \( bold(w) \) \) bold(partial) f \( bold(w) \) bold(v) + o \( parallel bold(v) parallel \) . $ 因此，$g compose f$ 在 $bold(w)$ 处可微，其雅可比为 $bold(partial) g \( f \( bold(w) \) \) bold(partial) f \( bold(w) \)$。~◻

]
#link(<diff:thm:chain_rule>)[命题 2.2] 可以视为一切导数计算的基石。例如，它可以用来重新推导单输入单输出函数导数所满足的线性性与乘积法则。

当 $g$ 取标量值时，结合 #link(<diff:remark:jac_scalar_case>)[注 2.4]，我们可以得到 $nabla \( g compose f \)$ 的一个简洁表达式。

#thmbox("命题", "2.3")[
#strong[链式法则，标量值情形]#h(0.5em) 考虑 $f : bb(R)^P arrow.r bb(R)^M$ 与 $g : bb(R)^M arrow.r bb(R)$。 复合函数的梯度为 $ nabla \( g compose f \) \( bold(w) \) = bold(partial) f \( bold(w) \)^top nabla g \( f \( bold(w) \) \) . $
] <diff:thm:chain_rule_scalar>
这是机器学习中非常有用的一个恒等式，因为我们经常需要将一个向量值的模型函数与一个标量值的损失函数复合。下面以线性回归为例加以说明。

#thmbox("例", "2.5")[
#strong[线性回归]#h(0.5em) 考虑将 $N$ 个输入 $bold(x)_1 \, dots.h \, bold(x)_N in bb(R)^D$ 回归到 $N$ 个目标 $y_1 \, dots.h \, y_N in bb(R)$，使用参数向量 $bold(w) in bb(R)^D$。损失定义为残差平方和， $L \( bold(w) \) colon.eq parallel bold(X) bold(w) - bold(y) parallel_2^2 = sum_(i = 1)^N \( chevron.l bold(x)_i \, bold(w) chevron.r - y_i \)^2$， 其中 $bold(X) colon.eq \( bold(x)_1 \, dots.h \, bold(x)_N \)^top in bb(R)^(N times D)$， $bold(y) colon.eq \( y_1 \, dots.h \, y_N \)^top in bb(R)^N$。

函数 $L$ 可以分解为一个线性映射 $f \( bold(w) \) colon.eq bold(X) bold(w)$ 与一个平方误差 $ell \( bold(p) \) colon.eq parallel bold(p) - bold(y) parallel_2^2$， 即 $L = ell compose f$。于是我们可以应用 #link(<diff:thm:chain_rule_scalar>)[命题 2.3] 中的链式法则 得到 $ nabla L \( bold(w) \) = bold(partial) f \( bold(w) \)^top nabla ell \( f \( bold(w) \) \) $ 前提是 $f$ 与 $ell$ 分别在 $bold(w)$ 与 $f \( bold(w) \)$ 处可微。

函数 $f$ 是线性的，因此可微，其雅可比为 $bold(partial) f \( bold(w) \) = bold(X)$。另一方面，$ell$ 的偏导数为 $partial_j ell \( bold(p) \) = 2 \( p_j - y_j \)$（$j in { 1 \, dots.h \, N }$）。因此， $ell$ 在任意 $bold(p)$ 处可微，其梯度为 $nabla ell \( bold(p) \) = 2 \( bold(p) - bold(y) \)$。将二者结合，我们便得到 $L$ 的梯度 $ nabla L \( bold(w) \) = 2 bold(X)^top \( f \( bold(w) \) - bold(y) \) = 2 bold(X)^top \( bold(X) bold(w) - bold(y) \) . $
] <diff:exm:lin_reg>
== 线性映射
<diff:sec:jvp_vjp>
雅可比矩阵作为偏导数的一种表示十分有用。然而，可微函数定义背后的核心思想，以及它们在自动微分框架中的实现，关键在于对两个重要#strong[线性映射]的访问。这两个映射分别编码沿#strong[输入]方向或#strong[输出]方向的无穷小变化，分别被称为#strong[雅可比-向量积]（JVP）与#strong[向量-雅可比积]（VJP）。本节将在欧几里得空间的背景下形式化这些概念。

=== 对线性映射的需求
<diff:sec:need_linear_maps>
到目前为止，我们一直关注形如 $f : bb(R)^P arrow.r bb(R)^M$ 的函数，即以向量为输入、以向量为输出的函数。然而，在神经网络中，以矩阵甚至张量作为输入/输出的函数十分常见。例如，考虑形如 $f \( bold(W) \) colon.eq bold(W) bold(x)$ 的矩阵函数，其中 $bold(x) in bb(R)^D$，$bold(W) in bb(R)^(M times D)$。这个函数以矩阵而非向量为输入。当然，矩阵 $bold(W) in bb(R)^(M times D)$ 总可以通过堆叠 $bold(W)$ 的各列而"展平"为向量 $bold(w) in bb(R)^(M D)$。我们将这一操作记为 $bold(w) = "vec" \( bold(W) \)$，其逆操作记为 $bold(W) = "vec"^(- 1) \( bold(w) \)$。于是我们可以等价地把 $f \( bold(W) \)$ 写成 $tilde(f) \( bold(w) \) = f \( "vec"^(- 1) \( bold(w) \) \) = "vec"^(- 1) \( bold(w) \) bold(x)$，从而先前的框架仍然适用。然而，我们接下来会看到，这样做是低效的。

事实上，由此得到的 $tilde(f)$ 在任意 $bold(w)$ 处的雅可比矩阵是一个大小为 $bb(R)^(M times M D)$ 的矩阵，经过一些计算可以观察到它大部分元素都是零。要得到 $f$ 在 $bold(W) in bb(R)^(M times D)$ 处沿方向 $bold(V) in bb(R)^(M times D)$ 的方向导数，需要：(i) 将 $bold(V)$ 向量化为 $bold(v) = "vec" \( bold(V) \)$；(ii) 以 $M^3 D^2$ 的计算代价计算矩阵-向量积 $bold(partial) tilde(f) \( bold(w) \) bold(v)$（忽略雅可比矩阵含有大量零元素这一事实）；(iii) 将结果重新整形为矩阵。

另一方面，由于 $f$ 对其矩阵输入是线性的，我们可以推断 $f$ 在任意 $bold(W) in bb(R)^(M times D)$ 处沿任意方向 $bold(V) in bb(R)^(M times D)$ 的方向导数就是将函数本身作用于 $bold(V)$。也就是说，我们有 $partial f \( bold(W) \) \[ bold(V) \] = f \( bold(V) \) = bold(V) bold(x)$，这实现起来很简单，且显然只需要 $M D$ 次运算。注意，即便我们利用了 $bold(partial) tilde(f) \( bold(w) \)$ 的非零元素，代价也不会更低。这里的要点在于：把与函数求微分相关的运算视为线性映射，而不是使用其作为雅可比矩阵的表示，我们就能高效地利用底层输入或输出空间的结构。为此，我们现在回顾在欧几里得空间背景下扩展先前定义所需的主要抽象概念。

=== 欧几里得空间
<diff:sec:euc_spaces>
#strong[线性空间]，又称#strong[向量空间]，是配备了一种加法运算、且在该运算下封闭、并与标量乘法相容的空间（我们仅限于实数域）。也就是说，在线性空间 $cal(E)$ 中，存在运算 $+$ 和 $dot.op$，使得对任意 $bold(u)$、$bold(v) in cal(E)$ 以及 $a in bb(R)$，都有 $bold(u) + bold(v) in cal(E)$ 且 $a dot.op bold(u) in cal(E)$。

#strong[欧几里得空间]是配备了一组基 $bold(e)_1 \, dots.h \, bold(e)_P in cal(E)$ 的线性空间。任意元素 $bold(v) in cal(E)$ 都可以分解为 $bold(v) = sum_(i = 1)^P v_i bold(e)_i$，其中标量 $v_1 \, dots.h \, v_P in bb(R)$ 是唯一的。欧几里得空间的一个典型例子是我们已经讨论过的所有大小为 $P$ 的向量构成的集合 $bb(R)^P$。大小为 $P_1 times P_2$ 的矩阵集合 $bb(R)^(P_1 times P_2)$ 也自然是一个欧几里得空间，它由典范矩阵集合 $bold(E)_(i j) in { 0 \, 1 }^(P_1 times P_2)$（$i in \[ P_1 \]$，$j in \[ P_2 \]$）生成，这些矩阵除第 $\( i \, j \)$#super[th] 个元素为 1 外其余均为零。例如，$bold(W) in bb(R)^(P_1 times P_2)$ 可以写成 $bold(W) = sum_(i \, j = 1)^(P_1 \, P_2) W_(i j) bold(E)_(i j)$。欧几里得空间自然地配备了内积的概念。

#thmbox("定义", "2.10")[
#strong[内积]#h(0.5em) 线性空间 $cal(E)$ 上的#strong[内积]是一个函数 $chevron.l dot.op \, dot.op chevron.r : cal(E) times cal(E) arrow.r bb(R)$，它满足：

- 双线性：对任意 $bold(w) \, bold(v) in cal(E)$，$bold(x) mapsto chevron.l bold(x) \, bold(w) chevron.r$ 与 $bold(y) mapsto chevron.l bold(v) \, bold(y) chevron.r$ 都是线性的；

- 对称性：对任意 $bold(w) \, bold(v) in cal(E)$，$chevron.l bold(w) \, bold(v) chevron.r = chevron.l bold(v) \, bold(w) chevron.r$；

- 正定性：对任意 $bold(w) in cal(E)$，$chevron.l bold(w) \, bold(w) chevron.r gt.eq 0$，且 $chevron.l bold(w) \, bold(w) chevron.r = 0$ 当且仅当 $bold(w) = 0$。

内积定义了一个范数 $parallel bold(w) parallel colon.eq sqrt(chevron.l bold(w) \, bold(w) chevron.r)$。
] <diff:def:inner_product>
由内积诱导的范数定义了 $bold(w) \, bold(v) in cal(E)$ 之间的距离 $parallel bold(w) - bold(v) parallel$，从而定义了收敛的概念。

对于向量，即 $cal(E) = bb(R)^P$ 的情形，内积就是通常的内积 $chevron.l bold(w) \, bold(v) chevron.r = sum_(i = 1)^P w_i v_i .$ 对于矩阵，即 $cal(E) = bb(R)^(P_1 times P_2)$ 的情形，内积是所谓的 Frobenius 内积。它对任意 $bold(W) \, bold(V) in bb(R)^(P_1 times P_2)$ 定义为 $ chevron.l bold(W) \, bold(V) chevron.r colon.eq chevron.l "vec" \( bold(W) \) \, "vec" \( bold(V) \) chevron.r = sum_(i \, j = 1)^(P_1 \, P_2) W_(i j) V_(i j) = "tr" \( bold(W)^top bold(V) \) \, $ 其中 $"tr" \( bold(Z) \) colon.eq sum_(i = 1)^P Z_(i i)$ 是定义在方阵 $bold(Z) in bb(R)^(P times P)$ 上的迹算子。对于 $R$ 阶张量，即矩阵在 $cal(E) = bb(R)^(P_1 times dots.h times P_R)$ 上的推广，内积对 $bold(sans(W)) \, bold(sans(V)) in bb(R)^(P_1 times dots.h times P_R)$ 类似地定义为 $ chevron.l bold(sans(W)) \, bold(sans(V)) chevron.r colon.eq chevron.l "vec" \( bold(sans(W)) \) \, "vec" \( bold(sans(V)) \) chevron.r = sum_(i_1 \, dots.h \, i_R = 1)^(P_1 \, dots.h \, P_R) bold(sans(W))_(i_1 dots.h i_R) bold(sans(V))_(i_1 dots.h i_R) \, $ 其中 $bold(sans(W))_(i_1 dots.h i_R)$ 是 $bold(sans(W))$ 的第 $\( i_1 \, dots.h \, i_R \)$#super[th] 个元素。

=== 线性映射及其伴随
<线性映射及其伴随>
#link(<diff:def:linear>)[定义 2.5] 中线性映射的概念可以自然地推广到欧几里得空间。也就是说，从欧几里得空间 $cal(E)$ 到欧几里得空间 $cal(F)$ 的函数 $l : cal(E) arrow.r cal(F)$ 是一个#strong[线性映射]，如果对任意 $bold(w) \, bold(v) in cal(E)$ 和 $a \, b in bb(R)$，都有 $l \[ a bold(w) + b bold(v) \] = a dot.op l \[ bold(w) \] + b dot.op l \[ bold(v) \]$。当 $cal(E) = bb(R)^P$ 且 $cal(F) = bb(R)^M$ 时，总存在矩阵 $bold(A) in bb(R)^(M times P)$ 使得 $l \[ bold(v) \] = bold(A) bold(v)$。因此，我们可以把 $bold(A)$ 视为 $l$ 的矩阵"实体化"。

#thmbox("例", "2.6")[
#strong[线性映射]#h(0.5em) 考虑线性映射 $l \[ bold(v) \] colon.eq \( bold(a) bold(b)^top \) bold(v)$，其中 $bold(a) in bb(R)^M$，$bold(b) in bb(R)^P$，$bold(v) in bb(R)^P$。这是一个从 $bb(R)^P$ 到 $bb(R)^M$ 的函数。我们总可以把该线性映射实体化为矩阵 $bold(A) colon.eq bold(a) bold(b)^top in bb(R)^(M times P)$ 并写成 $l \[ bold(v) \] = bold(A) bold(v)$。然而，将线性映射作用于向量 $bold(v)$ 往往并不需要实体化相应的矩阵。在本例中，我们可以直接写成 $l \[ bold(v) \] = \( bold(b)^top bold(v) \) bold(a)$，因为 $\( bold(b)^top bold(v) \)$ 是一个标量。这只需要一次内积和一次逐元素乘法，比先实体化 $bold(A)$ 再计算 $bold(A) bold(v)$（需要一次外积和一次矩阵-向量乘法）更高效。
] <diff:exm:linear_map>
我们可以定义线性映射的伴随算子。

#thmbox("定义", "2.11")[
#strong[伴随算子]#h(0.5em) 给定两个配备内积 $chevron.l dot.op \, dot.op chevron.r_(cal(E))$ 与 $chevron.l dot.op \, dot.op chevron.r_(cal(F))$ 的欧几里得空间 $cal(E)$ 和 $cal(F)$，线性映射 $l : cal(E) arrow.r cal(F)$ 的#strong[伴随]是唯一的线性映射 $l^(*) : cal(F) arrow.r cal(E)$，使得对任意 $bold(v) in cal(E)$ 和 $bold(u) in cal(F)$， $ chevron.l l \[ bold(v) \] \, bold(u) chevron.r_(cal(F)) = chevron.l bold(v) \, l^(*) \[ bold(u) \] chevron.r_(cal(E)) . $
]
伴随可以被视为线性映射中与矩阵转置对应的概念。当 $l \[ bold(v) \] = bold(A) bold(v)$ 时，我们有 $l^(*) \[ bold(u) \] = bold(A)^top bold(u)$，因为 $ chevron.l l \[ bold(v) \] \, bold(u) chevron.r_(cal(F)) = chevron.l bold(A) bold(v) \, bold(u) chevron.r_(cal(F)) = chevron.l bold(v) \, bold(A)^top bold(u) chevron.r_(cal(E)) = chevron.l bold(v) \, l^(*) \[ bold(u) \] chevron.r_(cal(E)) . $

#thmbox("例", "2.7")[
#strong[伴随线性映射]#h(0.5em) 利用上一个例子中的线性映射 $l \[ bold(v) \]$， 对任意 $bold(u) in bb(R)^M$ 和 $bold(v) in bb(R)^P$，我们有 $ chevron.l bold(a) bold(b)^top bold(v) \, bold(u) chevron.r = chevron.l bold(v) \, bold(b) bold(a)^top bold(u) chevron.r . $ 因此，伴随线性映射为 $l^(*) \[ bold(u) \] = \( bold(b) bold(a)^top \) bold(u)$。 这是一个从 $bb(R)^M$ 到 $bb(R)^P$ 的函数。 它可以具体化为矩阵 $bold(A)^top = bold(b) bold(a)^top in bb(R)^(P times M)$。 应用 $l^(*) \[ bold(u) \]$ 可以高效地按 $l^(*) \[ bold(u) \] = \( bold(a)^top bold(u) \) bold(b)$ 来完成。
] <diff:exm:adjoint_map>
=== 雅可比-向量积
<雅可比-向量积>
我们现在用线性映射来定义方向导数，从而引出雅可比-向量积（JVP）的概念。这可以用来简化对张量上函数的处理，或进一步推广到无穷维空间。在下文中，$cal(E)$ 和 $cal(F)$ 表示两个装备了内积 $chevron.l dot.op \, dot.op chevron.r_(cal(E))$ 和 $chevron.l dot.op \, dot.op chevron.r_(cal(F))$ 的 欧几里得空间。 我们首先在一般欧几里得空间中定义可微性。

#thmbox("定义", "2.12")[
#strong[欧几里得空间中的可微性]#h(0.5em) 函数 $f : cal(E) arrow.r cal(F)$ 在点 $bold(w) in cal(E)$ 处是#strong[可微的]，如果沿 $bold(v) in cal(E)$ 的#strong[方向导数] $ partial f \( bold(w) \) \[ bold(v) \] colon.eq lim_(delta arrow.r 0) frac(f \( bold(w) + delta bold(v) \) - f \( bold(w) \), delta) $ 对任意 $bold(v) in cal(E)$ 都有良好定义、关于 $bold(v)$ 是线性的，并且 $ lim_(parallel bold(v) parallel_(cal(E)) arrow.r 0) frac(parallel f \( bold(w) + bold(v) \) - f \( bold(w) \) - partial f \( bold(w) \) \[ bold(v) \] parallel_(cal(F)), parallel bold(v) parallel_(cal(E))) = 0 . $
] <diff:def:differentiability_euclidean>
现在我们可以正式定义雅可比-向量积。

#thmbox("定义", "2.13")[
#strong[雅可比-向量积]#h(0.5em) 对于可微函数 $f : cal(E) arrow.r cal(F)$，把 $bold(v)$ 映到 $partial f \( bold(w) \) \[ bold(v) \]$ 的#strong[线性映射] $partial f \( bold(w) \) : cal(E) arrow.r cal(F)$ 称为#strong[雅可比-向量积]（JVP）。 从这一视角看，函数 $partial f$ 是一个从 $cal(E)$ 到"从 $cal(E)$ 到 $cal(F)$ 的线性映射"的函数。 也就是说，我们有 $ partial f : cal(E) arrow.r \( cal(E) arrow.r cal(F) \) . $
] <diff:def:jvp>
我们再次强调，方向导数 $partial f \( bold(w) \) \[ bold(v) \] in cal(F)$ 是一个值，而 JVP $bold(v) mapsto partial f \( bold(w) \) \[ bold(v) \]$ 是一个函数。 严格来说，$bold(v)$ 可以属于任意欧几里得空间 $cal(E)$，并不需要像 JVP 这个缩写所暗示的那样局限于向量。 我们沿用 JVP 这一名称，因为它现已成为标准。

#heading(level: 4, numbering: none)[恢复梯度]
<恢复梯度>
前面我们看到，对于输入为向量、输出为标量的可微函数，方向导数等于方向与梯度之间的内积。当考虑从欧几里得空间到单一输出的可微函数时，同样的结论也成立，只是此时梯度是输入空间中的一个元素，而内积是与输入空间相关联的内积。

#thmbox("命题", "2.4")[
#strong[梯度]#h(0.5em) 如果函数 $f : cal(E) arrow.r bb(R)$ 在 $bold(w) in cal(E)$ 处可微，那么存在 $nabla f \( bold(w) \) in cal(E)$，称为 $f$ 在 $bold(w)$ 处的#strong[梯度]，使得 $f$ 在 $bold(w)$ 处沿任意输入方向 $bold(v) in cal(E)$ 的方向导数为 $ partial f \( bold(w) \) \[ bold(v) \] = chevron.l nabla f \( bold(w) \) \, bold(v) chevron.r_(cal(E)) . $
] <diff:prop:grad_euclidean>
在欧几里得空间中，梯度的存在性只需通过把偏导数沿 $cal(E)$ 的一组基分解即可证明。这样的定义可以推广到无穷维空间（例如希尔伯特空间），如 #link(<diff:sec:extension_non_euc>)[第 2.3.9 小节] 所讨论的。

=== 向量-雅可比积
<向量-雅可比积>
考虑函数 $f : bb(R)^P arrow.r bb(R)^M$。 除了 $f$ 沿#strong[输入]方向 $bold(v) in bb(R)^P$ 的变化之外，我们也可以考虑 $f$ 沿#strong[输出]方向 $bold(u) in bb(R)^M$ 的变化，即计算标量值函数 $ chevron.l bold(u) \, f chevron.r \( bold(w) \) colon.eq chevron.l bold(u) \, f \( bold(w) \) chevron.r in bb(R) . $ 的梯度 $nabla chevron.l bold(u) \, f chevron.r \( bold(w) \)$。 等价地，我们可以计算每个坐标函数 $f_j colon.eq chevron.l bold(e)_j \, f chevron.r$ 在 $bold(w)$ 处的梯度 $nabla f_j \( bold(w) \)$， 其中 $bold(e)_j$ 是 $bb(R)^M$ 中的第 $j$#super[th] 个标准向量。 $f$ 在 $bold(w)$ 处沿任意输出方向 $bold(u) = sum_(j = 1)^M u_j bold(e)_j in bb(R)^M$ 的无穷小变化由下式给出： $ nabla chevron.l bold(u) \, f chevron.r \( bold(w) \) = sum_(j = 1)^M u_j nabla f_j \( bold(w) \) = bold(partial) f \( bold(w) \)^top bold(u) in bb(R)^P \, $ 其中 $bold(partial) f \( bold(w) \)^top in bb(R)^(P times M)$ 是雅可比矩阵的转置。 利用导数作为极限的定义，对 $i in \[ P \]$ 我们也可以写成 $ nabla_i chevron.l bold(u) \, f chevron.r \( bold(w) \) = \[ bold(partial) f \( bold(w) \)^top bold(u) \]_i = lim_(delta arrow.r 0) frac(chevron.l bold(u) \, f \( bold(w) + delta bold(e)_i \) - f \( bold(w) \) chevron.r, delta) \, $ 其中 $bold(e)_i$ 是 $bb(R)^P$ 中的第 $i$#super[th] 个标准向量。

对于一般的欧几里得空间 $cal(E)$ 和 $cal(F)$，转置的对应物是伴随算子，由此引出向量-雅可比积的概念。

#thmbox("命题", "2.5")[
#strong[向量-雅可比积]#h(0.5em) 如果函数 $f : cal(E) arrow.r cal(F)$ 在 $bold(w) in cal(E)$ 处可微，那么它沿#strong[输出]方向 $bold(u) in cal(F)$ 的无穷小变化由 JVP 的#strong[伴随映射] $partial f \( bold(w) \)^(*) : cal(F) arrow.r cal(E)$ 给出，该映射称为#strong[向量-雅可比积]（VJP）。它满足 $ nabla chevron.l bold(u) \, f chevron.r_(cal(F)) \( bold(w) \) = partial f \( bold(w) \)^(*) \[ bold(u) \] \, $ 其中我们记 $chevron.l bold(u) \, f chevron.r_(cal(F)) \( bold(w) \) colon.eq chevron.l bold(u) \, f \( bold(w) \) chevron.r_(cal(F))$。 函数 $partial f \( dot.op \)^(*)$ 是一个从 $cal(E)$ 到"从 $cal(F)$ 到 $cal(E)$ 的线性映射"的函数。也就是说，我们有 $ partial f \( dot.op \)^(*) : cal(E) arrow.r \( cal(F) arrow.r cal(E) \) . $
] <diff:prop:vjp>
#block[
#strong[证明.] #link(<diff:thm:chain_rule>)[命题 2.2] 中给出的链式法则可以自然地推广到欧几里得空间（见 #link(<diff:thm:chain_rule_jvp_vjp>)[命题 2.6]）。由于 $chevron.l bold(u) \, dot.op chevron.r_(cal(F))$ 是线性的，其方向导数就是它自身。因此， $chevron.l bold(u) \, f chevron.r_(cal(F))$ 的方向导数为 $ partial \( chevron.l bold(u) \, f chevron.r_(cal(F)) \) \( bold(w) \) \[ bold(v) \] & = chevron.l bold(u) \, partial f \( bold(w) \) \[ bold(v) \] chevron.r_(cal(F))\
 & = chevron.l partial f \( bold(w) \)^(*) \[ bold(u) \] \, bold(v) chevron.r_(cal(E)) . $ 由于这对任意 $bold(v) in cal(E)$ 都成立，根据 #link(<diff:prop:grad_euclidean>)[命题 2.4]，$partial f \( bold(w) \)^(*) \[ bold(u) \]$ 就是 $chevron.l bold(u) \, f chevron.r_(cal(F))$ 的梯度。~◻

]
我们在 #link(<diff:fig:jvp_vjp_recap>)[图 2.5] 中示意了 JVP 与 VJP 这两种线性映射。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/diff/fig/jvp_vjp_recap.pdf", width: 70%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 2.5* #h(0.4em) 作为线性映射看待的雅可比-向量积（JVP）$bold(v) mapsto partial f \( bold(w) \) \[ bold(v) \]$ 与 向量-雅可比积（VJP）$bold(u) mapsto partial f \( bold(w) \)^(*) \[ bold(u) \]$。]]
] <diff:fig:jvp_vjp_recap>

=== 基于线性映射的链式法则
<基于线性映射的链式法则>
前面以雅可比矩阵形式给出的链式法则，可以很容易地重新表述，以利用以线性映射实现的 JVP 与 VJP。

#thmbox("命题", "2.6")[
#strong[链式法则，一般情形]#h(0.5em) 考虑 $f : cal(E) arrow.r cal(F)$ 与 $g : cal(F) arrow.r cal(G)$，其中 $cal(E)$、$cal(F)$ 与 $cal(G)$ 均为欧几里得空间。 若 $f$ 在 $bold(w) in cal(E)$ 处可微，且 $g$ 在 $f \( bold(w) \) in cal(F)$ 处可微，则复合函数 $g compose f$ 在 $bold(w) in cal(E)$ 处可微。其 JVP 对所有 $bold(v) in cal(E)$ 由下式给出： $ partial \( g compose f \) \( bold(w) \) \[ bold(v) \] = partial g \( f \( bold(w) \) \) \[ partial f \( bold(w) \) \[ bold(v) \] \] $ 其 VJP 对所有 $bold(u) in cal(G)$ 由下式给出： $ partial \( g compose f \) \( bold(w) \)^(*) \[ bold(u) \] = partial f \( bold(w) \)^(*) \[ partial g \( f \( bold(w) \) \)^(*) \[ bold(u) \] \] . $
] <diff:thm:chain_rule_jvp_vjp>
证明与~#link(<diff:thm:chain_rule>)[命题 2.2] 的证明类似。 #link(<diff:fig:chain_rule_recap>)[图 2.6] 对此进行了示意。 当最后一个函数是标量值函数时------这在机器学习中很常见------我们得到如下简化结果。

#thmbox("命题", "2.7")[
#strong[链式法则，标量情形]#h(0.5em) 考虑 $f : cal(E) arrow.r cal(F)$ 与 $g : cal(F) arrow.r bb(R)$， 复合函数的梯度由下式给出： $ nabla \( g compose f \) \( bold(w) \) = partial f \( bold(w) \)^(*) \[ nabla g \( f \( bold(w) \) \) \] . $
] <diff:thm:chain_rule_grad_vjp>
#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/diff/fig/chain_rule_recap.pdf", width: 90%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 2.6* #h(0.4em) 基于 JVP 与 VJP 线性映射的链式法则。]]
] <diff:fig:chain_rule_recap>

=== 多输入函数（扇入）
<多输入函数扇入>
通常，函数的输入并不只属于单个欧几里得空间， 而是属于多个欧几里得空间的乘积空间。 一个例子是 $f \( bold(x) \, bold(W) \) colon.eq bold(W) bold(x)$，它定义在 $cal(E) colon.eq bb(R)^D times bb(R)^(M times D)$ 上。在这种情况下，将偏导数的概念推广到能够处理输入块是很方便的。

考虑定义在 $cal(E) colon.eq cal(E)_1 times dots.h times cal(E)_S$ 上的函数 $f \( bold(w)_1 \, dots.h \, bold(w)_S \)$， 其中 $bold(w)_i in cal(E)_i$。 我们把沿 $bold(v)_i in cal(E)_i$ 方向关于第 $i$#super[th] 个输入 $bold(w)_i$ 的偏导数记为 $partial_i f \( bold(w)_1 \, dots.h \, bold(w)_S \) \[ bold(v)_i \]$。 借助这一记号，我们可以分析 JVP 或 VJP 如何沿多个输入进行分解。

#thmbox("命题", "2.8")[
#strong[多输入]#h(0.5em) 考虑形如 $f \( bold(w) \) = f \( bold(w)_1 \, dots.h \, bold(w)_S \)$ 的可微函数， 其签名为 $f : cal(E) arrow.r cal(F)$， 其中 $bold(w) colon.eq \( bold(w)_1 \, dots.h \, bold(w)_S \) in cal(E)$， $cal(E) colon.eq cal(E)_1 times dots.h times cal(E)_S$。 那么，取输入方向 $bold(v) = \( bold(v)_1 \, dots.h \, bold(v)_S \) in cal(E)$ 的 JVP 由下式给出： $ partial f \( bold(w) \) \[ bold(v) \] & = partial f \( bold(w)_1 \, dots.h \, bold(w)_S \) \[ bold(v)_1 \, dots.h \, bold(v)_S \] in cal(F)\
 & = sum_(i = 1)^S partial_i f \( bold(w)_1 \, dots.h \, bold(w)_S \) \[ bold(v)_i \] . $ 取输出方向 $bold(u) in cal(F)$ 的 VJP 由下式给出： $ partial f \( bold(w) \)^(*) \[ bold(u) \] & = partial f \( bold(w)_1 \, dots.h \, bold(w)_S \)^(*) \[ bold(u) \] in cal(E)\
 & = \( partial_1 f \( bold(w)_1 \, dots.h \, bold(w)_S \)^(*) \[ bold(u) \] \, dots.h \, partial_S f \( bold(w)_1 \, dots.h \, bold(w)_S \)^(*) \[ bold(u) \] \) . $
] <diff:prop:multiple_inputs>
#thmbox("例", "2.8")[
#strong[矩阵-向量乘积]#h(0.5em) 考虑 $f \( bold(x) \, bold(W) \) colon.eq bold(W) bold(x)$，其中 $bold(W) in bb(R)^(M times D)$，$bold(x) in bb(R)^D$。这对应于取 $cal(E) colon.eq cal(E)_1 times cal(E)_2 colon.eq bb(R)^D times bb(R)^(M times D)$ 与 $cal(F) colon.eq bb(R)^M$。对于 JVP，令 $bold(v) in cal(E)_1$，$bold(V) in cal(E)_2$，我们得到 $ partial f \( bold(x) \, bold(W) \) \[ bold(v) \, bold(V) \] = bold(W) bold(v) + bold(V) bold(x) in cal(F) . $ 我们也可以得到各个单独的 JVP： $ partial_1 f \( bold(x) \, bold(W) \) \[ bold(v) \] & = bold(W) bold(v) in cal(F) \,\
partial_2 f \( bold(x) \, bold(W) \) \[ bold(V) \] & = bold(V) bold(x) in cal(F) . $ 对于 VJP，令 $bold(u) in cal(F)$，我们得到 $ partial f \( bold(x) \, bold(W) \)^(*) \[ bold(u) \] = \( bold(W)^top bold(u) \, bold(u) bold(x)^top \) in cal(E) . $ 我们可以通过下式得到各个单独的 VJP： $ partial_1 f \( bold(x) \, bold(W) \)^(*) \[ bold(u) \] & = bold(W)^top bold(u) in cal(E)_1 \,\
partial_2 f \( bold(x) \, bold(W) \)^(*) \[ bold(u) \] & = bold(u) bold(x)^top in cal(E)_2 . $
] <diff:exm:multiple_inputs>
#thmbox("注", "2.5")[
#strong[嵌套输入]#h(0.5em) 有时把输入按有意义的部分进行分组是很方便的。 例如，若输入自然地分为两部分 $bold(x) = \( bold(x)_1 \, bold(x)_2 \)$，其中 $bold(x)_1$ 是文本部分，$bold(x)_2$ 是图像部分，而网络参数自然地分为三层 $bold(w) = \( bold(w)_1 \, bold(w)_2 \, bold(w)_3 \)$，则我们可以写成 $f \( bold(x) \, bold(w) \) = f \( \( bold(x)_1 \, bold(x)_2 \) \, \( bold(w)_1 \, bold(w)_2 \, bold(w)_3 \) \)$。 这主要只是一种便利；得益于欧几里得空间中的线性映射视角，我们仍然可以把它化归为单输入函数。
]
#thmbox("注", "2.6")[
#strong[隐去输入]#h(0.5em) 在求微分时，忽略某些输入往往很方便。为此我们使用分号。例如，形如 $L \( bold(w) \; bold(x) \, bold(y) \)$ 的函数 （注意其中的分号）的签名为 $L : cal(W) arrow.r bb(R)$，因为我们把 $bold(x)$ 与 $bold(y)$ 视为常数。因此，其梯度为 $nabla L \( bold(w) \; bold(x) \, bold(y) \) in cal(W)$。另一方面，函数 $L \( bold(w) \, bold(x) \, bold(y) \)$（注意其中的逗号）的 签名为 $L : cal(W) times cal(X) times cal(Y) arrow.r bb(R)$，故其梯度为 $nabla L \( bold(w) \, bold(x) \, bold(y) \) in cal(W) times cal(X) times cal(Y)$。如果需要访问偏梯度，我们使用下标索引，例如 $nabla_1 L \( bold(w) \, bold(x) \, bold(y) \) in cal(W)$，或在无歧义时使用 $nabla_(bold(w)) L \( bold(w) \, bold(x) \, bold(y) \) in cal(W)$。
]
=== 多输出函数（扇出）
<多输出函数扇出>
类似地，处理具有多个输出的函数通常也很方便。

#thmbox("命题", "2.9")[
#strong[多输出]#h(0.5em) 考虑形如 $f \( bold(w) \) colon.eq \( f_1 \( bold(w) \) \, dots.h \, f_T \( bold(w) \) \)$ 的可微函数， 其签名为 $f : cal(E) arrow.r cal(F)$ 与 $f_i : cal(E) arrow.r cal(F)_i$， 其中 $cal(F) colon.eq cal(F)_1 times dots.h times cal(F)_T$。 那么，取输入方向 $bold(v) in cal(E)$ 的 JVP 由下式给出： $ partial f \( bold(w) \) \[ bold(v) \] = \( partial f_1 \( bold(w) \) \[ bold(v) \] \, dots.h \, partial f_T \( bold(w) \) \[ bold(v) \] \) in cal(F) . $ 取输出方向 $bold(u) = \( bold(u)_1 \, dots.h \, bold(u)_T \) in cal(F)$ 的 VJP 为 $ partial f \( bold(w) \)^(*) \[ bold(u) \] & = partial f \( bold(w) \)^(*) \[ bold(u)_1 \, dots.h \, bold(u)_T \] in cal(E)\
 & = sum_(i = 1)^T partial f_i \( bold(w) \)^(*) \[ bold(u)_i \] . $
] <diff:prop:multiple_outputs>
结合链式法则，我们得到 $ h \( bold(w) \) colon.eq g \( f \( bold(w) \) \) = g \( f_1 \( bold(w) \) \, dots.h \, f_T \( bold(w) \) \) $ 的雅可比为 $partial h \( bold(w) \) = sum_(i = 1)^T partial_i g \( f \( bold(w) \) \) compose partial f_i \( bold(w) \)$，因此其 JVP 为 $ partial h \( bold(w) \) \[ bold(v) \] = sum_(i = 1)^T partial_i g \( f \( bold(w) \) \) \[ partial f_i \( bold(w) \) \[ bold(v) \] \] . $

=== 向非欧几里得线性空间的推广
<diff:sec:extension_non_euc>
到目前为止，我们关注的是欧几里得空间，即具有有限基的线性空间。 然而，前面研究的概念可以推广到更一般的空间。

例如，#strong[方向导数]（见 #link(<diff:def:differentiability_euclidean>)[定义 2.12]）可以在任何装备了范数且关于该范数完备的线性空间中定义。这类空间称为#strong[巴拿赫空间]。完备性是一个技术性假设，它要求任何柯西序列都收敛（柯西序列是指随着序列推进，其元素彼此任意接近的序列）。定义在巴拿赫空间 $cal(E)$ 上并取值于巴拿赫空间 $cal(F)$ 的函数 $f : cal(E) arrow.r cal(F)$ 称为#strong[Gateaux 可微的]，如果其方向导数沿任意方向都有定义（其中极限是关于 $cal(F)$ 中的范数定义的）。一些作者还要求方向导数是线性的，以此定义 Gateaux 可微函数。

#strong[Fréchet 可微性]也可以自然地推广到巴拿赫空间。唯一的区别是，在一般的巴拿赫空间中，满足 #link(<diff:def:differentiability_euclidean>)[定义 2.12] 的线性映射 $l$ 必须是连续的，即必须存在 $C > 0$，使得 $l \[ bold(v) \] lt.eq C parallel bold(v) parallel$，其中 $parallel dot.op parallel$ 是巴拿赫空间 $cal(E)$ 中的范数。

梯度与向量-雅可比积（VJP）的定义还需要内积的概念。它们可以在#strong[希尔伯特空间]中定义，即装备了内积且关于由内积诱导的范数完备的线性空间（也可以通过考虑对偶空间中的运算在巴拿赫空间中定义，参见例如~@clarke2008nonsmooth）。梯度的存在性由#strong[Riesz 表示定理]保证，该定理指出希尔伯特空间中的任何连续线性形式都可以由与某个向量的内积表示。由于对于可微函数 $f : cal(E) arrow.r bb(R)$，雅可比-向量积（JVP）$partial f \( bold(w) \) : cal(E) arrow.r bb(R)$ 是一个线性形式，Riesz 表示定理保证了梯度的存在性，即存在元素 $g in cal(E)$，使得对任意 $bold(v) in cal(E)$ 有 $partial f \( bold(w) \) bold(v) = chevron.l g \, bold(v) chevron.r$。向量-雅可比积（VJP）也有良定义，它是雅可比-向量积（JVP）关于希尔伯特空间内积的伴随。

作为一个例子，$bb(R)$ 上平方可积函数构成的空间是一个希尔伯特空间，其内积为 $chevron.l a \, b chevron.r colon.eq integral a \( x \) b \( x \) d x .$ 这里，我们无法找到有限个函数来表达 $bb(R)$ 上所有可能的函数。因此，这个空间并非单纯的欧几里得空间。尽管如此，我们可以考虑这个希尔伯特空间上的函数（称为#strong[泛函]，以区别于空间的元素）。相应的方向导数与梯度可以定义，分别称为#strong[泛函导数]与#strong[泛函梯度]，参见例如 #cite(<frigyik2008introduction>, form: "prose") 及其中的参考文献。

== 二阶微分
<diff:sec:second_derivative>
=== 二阶导数
<二阶导数>
对于单输入、单输出的可微函数 $f : bb(R) arrow.r bb(R)$，其在任意点处的导数本身就是一个函数 $f' : bb(R) arrow.r bb(R)$。于是我们可以进一步考虑导数的导数：即#strong[二阶导数]。

#thmbox("定义", "2.14")[
#strong[二阶导数]#h(0.5em) 可微函数 $f : bb(R) arrow.r bb(R)$ 在 $w in bb(R)$ 处的#strong[二阶导数] $f^(\( 2 \)) \( w \)$ 定义为 $f'$ 在 $w$ 处的导数，即 $ f^(\( 2 \)) \( w \) colon.eq lim_(delta arrow.r 0) frac(f' \( w + delta \) - f' \( w \), delta) \, $ 前提是该极限是良定义的。如果函数 $f$ 的二阶导数在 $w$ 处是良定义的，则称该函数在 $w$ 处#strong[二阶可微]。 二阶导数也记作 $f''$。
]
如果 $f$ 在某个给定的 $w$ 处的二阶导数很小，那么 $w$ 附近的导数几乎是常数。也就是说，函数在 $w$ 附近表现得像一条直线，如 #link(<higher:fig:second_der>)[图 2.7] 所示。因此，二阶导数通常被解释为函数在给定点处的#strong[曲率]。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/higher_order/fig/second_der.pdf", width: 88%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 2.7* #h(0.4em) 二阶导数较小的点，是函数能被其切线很好地近似的点。相反，二阶导数较大的点往往不能被切线很好地近似。]]
] <higher:fig:second_der>

=== 二阶方向导数
<二阶方向导数>
对于多输入函数 $f : bb(R)^P arrow.r bb(R)$，我们已经看到方向导数刻画了 $f$ 沿给定方向的无穷小变化。为了分析二阶导数，即函数在给定点 $bold(w)$ 处的曲率，我们可以考虑沿一对方向的变化，定义如下。

#thmbox("定义", "2.15")[
#strong[二阶方向导数]#h(0.5em) $f : bb(R)^P arrow.r bb(R)$ 在 $bold(w) in bb(R)^P$ 处沿 $bold(v) \, bold(v)' in bb(R)^P$ 的#strong[二阶方向导数]定义为 $bold(w) mapsto partial f \( bold(w) \) \[ bold(v) \]$ 沿 $bold(v)'$ 的方向导数，即 $ partial^2 f \( bold(w) \) \[ bold(v) \, bold(v)' \] colon.eq lim_(delta arrow.r 0) frac(partial f \( bold(w) + delta bold(v)' \) \[ bold(v) \] - partial f \( bold(w) \) \[ bold(v) \], delta) \, $ 前提是 $partial f \( bold(w) \) \[ bold(v) \]$ 在 $bold(w)$ 附近是良定义的，且该极限存在。
]
特别值得关注的是函数沿规范方向的变化：即#strong[二阶偏导数]，定义为 $ partial_(i j)^2 f \( bold(w) \) colon.eq partial^2 f \( bold(w) \) \[ bold(e)_i \, bold(e)_j \] $ 其中 $bold(e)_i$、$bold(e)_j$ 分别是 $bb(R)^P$ 中的第 $i$#super[th] 和第 $j$#super[th] 个规范方向。在莱布尼茨记号下，二阶偏导数记为 $ partial_(i j)^2 f \( bold(w) \) = frac(partial^2 f \( bold(w) \), partial w_i partial w_j) . $

=== 海森矩阵
<海森矩阵>
对于多输入函数，二阶可微性简单地定义为任意方向导数 $partial f \( bold(w) \) \[ bold(v) \]$ 关于 $bold(w)$ 的可微性。

#thmbox("定义", "2.16")[
#strong[二阶可微性]#h(0.5em) 函数 $f : bb(R)^P arrow.r bb(R)$ 在 $bold(w) in bb(R)^P$ 处是二阶可微的，如果它是可微的，且 $partial f : bb(R)^P arrow.r \( bb(R)^P arrow.r bb(R) \)$ 在 $bold(w)$ 处也可微。
] <diff:def:twice_differentiability>
因此，二阶方向导数是一个双线性形式。

#thmbox("定义", "2.17")[
#strong[双线性映射、双线性形式]#h(0.5em) 函数 $b : bb(R)^P times bb(R)^P arrow.r bb(R)^M$ 是一个#strong[双线性映射]，如果对任意 $bold(v)$，$b \[ bold(v) \, dot.op \] : bb(R)^P arrow.r bb(R)$ 是线性的，且对任意 $bold(v)'$，$b \[ dot.op \, bold(v)' \]$ 是线性的。也就是说， $ b \[ bold(v) \, bold(v)' \] = sum_(i = 1)^P v_i b \[ bold(e)_i \, bold(v)' \] = sum_(i = 1)^P sum_(j = 1)^P v_i v'_j b \[ bold(e)_i \, bold(e)_j \] \, $ 其中 $bold(v) = sum_(i = 1)^P v_i bold(e)_i$，$bold(v)' = sum_(i = 1)^P v'_i bold(e)_i$。取值于 $bb(R)$ 的双线性映射 $b : bb(R)^P times bb(R)^P arrow.r bb(R)$ 称为#strong[双线性形式]。
] <diff:def:bilinear>
二阶偏导数被汇集在#strong[海森矩阵]中，二阶方向导数可以由它计算得到。

#thmbox("定义", "2.18")[
#strong[海森矩阵]#h(0.5em) 二阶可微函数 $f : bb(R)^P arrow.r bb(R)$ 在 $bold(w)$ 处的#strong[海森矩阵]是汇集所有二阶偏导数的 $P times P$ 矩阵， $ nabla^2 f \( bold(w) \) colon.eq mat(delim: "(", partial_11 f \( bold(w) \), dots.h, partial_(1 P) f \( bold(w) \); dots.v, dots.down, dots.v; partial_(P 1) f \( bold(w) \), dots.h, partial_(P P) f \( bold(w) \)) in bb(R)^(P times P) \, $ 前提是所有二阶偏导数都是良定义的。

在 $bold(w)$ 处沿任意方向 $bold(v) = sum_(i = 1)^P v_i bold(e)_i$ 和 $bold(v)' = sum_(i = 1)^P v'_i bold(e)_i$ 的二阶方向导数是双线性的。因此， $ partial^2 f \( bold(w) \) \[ bold(v) \, bold(v)' \] = sum_(i \, j = 1)^P v_i v'_j partial^2 f \( bold(w) \) \[ bold(e)_i \, bold(e)_j \] = chevron.l bold(v) \, nabla^2 f \( bold(w) \) bold(v)' chevron.r . $
]
给定 $f$ 的梯度，海森矩阵等价于梯度的雅可比矩阵的转置。通过将记号 $nabla$ 稍作推广，用它表示一个函数的雅可比矩阵的转置（这与它在单输出函数情形下的定义一致），我们便有海森矩阵可以表示为 $nabla^2 f \( bold(w) \) = nabla \( nabla f \) \( bold(w) \)$，这也说明了其记号的合理性。

与函数 $f$ 的可微性类似，$f$ 在 $bold(w)$ 处的二阶可微等价于其二阶偏导数不仅在 $bold(w)$ 的某个邻域内有定义，而且在该邻域内连续。值得注意的是，通过要求二阶可微性，即连续的二阶偏导数，可以保证海森矩阵是对称的 @schwarz1873communication。

#thmbox("命题", "2.10")[
#strong[海森矩阵的对称性]#h(0.5em) 若函数 $f : bb(R)^P arrow.r bb(R)$ 在 $bold(w)$ 处二阶可微，则其海森矩阵 $nabla^2 f \( bold(w) \)$ 是对称的，即对任意 $i \, j in { 1 \, dots.h P }$，有 $partial_(i j)^2 f \( bold(w) \) = partial_(j i)^2 f \( bold(w) \)$。
] <diff:thm:symmetry_hessian>
#box(width: 0pt)[] <diff:prop:symmetry_hessian>
海森矩阵的对称性意味着它也可以等价地写为 $nabla^2 f \( bold(w) \) = \( partial_(j i)^2 f \( bold(w) \) \)_(i \, j = 1)^P = bold(partial) \( nabla f \) \( bold(w) \)$，即 $f$ 的梯度的雅可比矩阵。

=== 海森-向量积
<海森-向量积>
与雅可比矩阵类似，我们可以利用海森矩阵作为双线性形式的形式化定义，将其定义推广到欧几里得空间。特别地，我们可以定义海森-向量积的概念。

#thmbox("定义", "2.19")[
#strong[海森-向量积]#h(0.5em) 若定义在具有内积 $chevron.l dot.op \, dot.op chevron.r$ 的欧几里得空间 $cal(E)$ 上的函数 $f : cal(E) arrow.r bb(R)$ 在 $bold(w) in cal(E)$ 处二阶可微，则对任意 $bold(v) in cal(E)$，存在 $bold(v) mapsto nabla^2 f \( bold(w) \) \[ bold(v) \]$，称为 $f$ 在 $bold(w)$ 处沿 $bold(v)$ 的#strong[海森-向量积]（HVP），使得对任意 $bold(v)' in cal(E)$， $ partial^2 f \( bold(w) \) \[ bold(v) \, bold(v)' \] = chevron.l bold(v)' \, nabla^2 f \( bold(w) \) \[ bold(v) \] chevron.r . $ 特别地，当 $cal(E) = bb(R)^P$ 时，HVP 为 $nabla^2 f \( bold(w) \) \[ bold(v) \] = \( partial^2 f \( bold(w) \) \[ bold(v) \, bold(e)_i \] \)_(i = 1)^P$。
] <diff:def:hvp>
从自动微分的观点来看，HVP 可以用四种不同的方式实现，如 #link(<higher:sec:hvp>)[第 9.1 节] 所述。

=== 二阶雅可比矩阵
<二阶雅可比矩阵>
前面的定义可以自然地推广到多输出函数 $f : cal(E) arrow.r cal(F)$，其中 $f colon.eq \( f_1 \, dots.h \, f_M \)$，$f_j : cal(E) arrow.r cal(F)_j$ 且 $cal(F) colon.eq cal(F)_1 times dots.h times cal(F)_M$。 二阶方向导数通过汇集每个坐标函数的二阶导数来定义。 也就是说，对 $bold(w) \, bold(v) \, bold(v)' in cal(E)$， $ partial^2 f \( bold(w) \) \[ bold(v) \, bold(v)' \] = \( partial^2 f_j \( bold(w) \) \[ bold(v) \, bold(v)' \] \)_(j = 1)^M in cal(F) . $ 函数 $f$ 二阶可微当且仅当其所有坐标函数都二阶可微。此时二阶方向导数是一个#strong[线性映射]（双线性映射）。于是我们可以如下计算二阶方向导数： $ partial^2 f \( bold(w) \) \[ bold(v) \, bold(v)' \] = sum_(i \, j = 1)^P v_i v'_j partial^2 f \( bold(w) \) \[ bold(e)_i \, bold(e)_j \] = \( chevron.l bold(v) \, nabla^2 f_j \( bold(w) \) bold(v)' chevron.r \)_(j = 1)^M . $ 当 $cal(E) = bb(R)^P$ 且 $cal(F)_j = bb(R)$（从而 $cal(F) = bb(R)^M$）时， 该双线性映射可以具体化为一个张量 $ partial^2 f \( bold(w) \) = \( partial^2 f \( bold(w) \) \[ bold(e)_i \, bold(e)_j \] \)_(i \, j = 1)^P in bb(R)^(M times P times P) \, $ 即 $f$ 的"二阶雅可比张量"。然而，与海森矩阵类似，通常更方便的做法是将该双线性映射作用于给定的向量 $bold(v)$ 和 $bold(v)'$，而不是把二阶偏导数具体化为一个张量。

== 高阶微分
<diff:sec:higher>
=== 高阶导数
<高阶导数>
导数可以推广到任意阶。形式上，对于单输入、单输出函数，$n$#super[th] 阶导数可以归纳地定义如下。

#thmbox("定义", "2.20")[
#strong[$n$#super[th] 阶导数]#h(0.5em) 函数 $f : bb(R) arrow.r bb(R)$ 在 $w in bb(R)$ 处的 $n$#super[th] 阶导数 $f^(\( n \))$ 定义为 $ f^(\( n \)) \( w \) colon.eq \( f^(\( n - 1 \)) \)' \( w \) = lim_(delta arrow.r 0) frac(f^(\( n - 1 \)) \( w + delta \) - f^(\( n - 1 \)) \( w \), delta) $ 前提是 $f^(\( n - 1 \))$ 在 $w$ 附近可微且该极限存在。此时称该函数在 $w$ 处 $n$ 阶可微。
]
=== 高阶方向导数
<高阶方向导数>
对于多输入函数 $f$，我们可以自然地将方向导数的概念推广如下。

#thmbox("定义", "2.21")[
#strong[$n$#super[th] 阶方向导数]#h(0.5em) $f : bb(R)^P arrow.r bb(R)$ 在 $bold(w) in bb(R)^P$ 处沿 $bold(v)_1 \, dots.h \, bold(v)_n$ 的 $n$#super[th] 阶方向导数定义为 $  & partial^n f \( bold(w) \) \[ bold(v)_1 \, dots.h \, bold(v)_n \]\
 & = partial \( partial^(n - 1) f \( bold(w) \) \[ bold(v)_1 \, dots.h \, bold(v)_(n - 1) \] \) \[ bold(v)_n \]\
 & = lim_(delta arrow.r 0) frac(partial f \( bold(w) + delta bold(v)_n \) \[ bold(v)_1 \, dots.h \, bold(v)_(n - 1) \] - partial f \( bold(w) \) \[ bold(v)_1 \, dots.h \, bold(v)_(n - 1) \], delta) $
]
若多输入函数 $f$ 是 $n - 1$ 阶可微的，且其沿任意方向的 $n - 1$ 阶方向导数都可微，则 $f$ 是 $n$ 阶可微的。因此，$n$#super[th] 阶方向导数是一个#strong[多重线性形式]。

#thmbox("定义", "2.22")[
#strong[多重线性映射、多重线性形式]#h(0.5em) 函数 $c : times.o_(i = 1)^n bb(R)^P arrow.r bb(R)^M$ 是一个#strong[多重线性映射]，如果在其余坐标固定的情况下它对每个坐标都是线性的，即对任意 $j in \[ n \]$，$bold(v)_j mapsto c \[ bold(v)_1 \, dots.h \, bold(v)_j \, dots.h \, bold(v)_n \]$ 关于 $bold(v)_j$ 是线性的。 若其取值在 $bb(R)$ 中，则称其为#strong[多重线性形式]。
]
于是，$n$#super[th] 阶方向导数由下式给出： $ partial^n f \( bold(w) \) \[ bold(v)_1 \, dots.h \, bold(v)_n \] = sum_(i_1 \, dots.h \, i_n = 1)^P v_(1 \, i_1) dots.h v_(n \, i_n) partial^n f \( bold(w) \) \[ bold(e)_(i_1) \, dots.h \, bold(e)_(i_n) \] . $ $n$#super[th] 阶偏导数可以具体化为一个 $n$#super[th] 阶张量 $ nabla^n f \( bold(w) \) = \( partial^n f \( bold(w) \) \[ bold(e)_(i_1) \, dots.h \, bold(e)_(i_n) \] \)_(i_1 \, dots.h \, i_n = 1)^P in bb(R)^(P times dots.h times P) . $

=== 高阶雅可比矩阵
<高阶雅可比矩阵>
上述所有定义都可以直接推广到多输出函数 $f : cal(E) arrow.r cal(F)$ 的情形，其中 $cal(F) colon.eq cal(F)_1 times dots.h times cal(F)_M$。 此时 $n$#super[th] 阶方向导数为 $ partial^n f \( bold(w) \) \[ bold(v)_1 \, dots.h \, bold(v)_n \] = \( partial^n f_j \( bold(w) \) \[ bold(v)_1 \, dots.h \, bold(v)_n \] \)_(j = 1)^M . $ 若函数 $f$ 是 $n - 1$ 阶可微的，且其沿任意方向的 $n - 1$ 阶方向导数都可微，则 $f$ 是 $n$ 阶可微的。因此，$n$#super[th] 阶方向导数是一个#strong[多重线性映射]。 $n$#super[th] 阶方向导数可以分解为偏导数： $ partial^n f \( bold(w) \) \[ bold(v)_1 \, dots.h \, bold(v)_n \] = sum_(i_1 \, dots.h \, i_n = 1)^P v_(1 \, i_1) dots.h v_(n \, i_n) partial^n f \( bold(w) \) \[ bold(e)_(i_1) \, dots.h \, bold(e)_(i_n) \] . $ 当 $cal(E) = bb(R)^P$ 且 $cal(F) = bb(R)^M$ 时， $n$#super[th] 阶偏导数 可以具体化为一个 $\( n + 1 \)$#super[th] 阶张量 $ partial^n f \( bold(w) \) = \( partial^n f_j \( bold(w) \) \[ bold(e)_(i_1) \, dots.h \, bold(e)_(i_n) \] \)_(j = 1 \, i_1 \, dots.h \, i_n = 1)^(M \, P \, dots.h \, P) in bb(R)^(M times P times dots.h times P) . $

=== 泰勒展开
<diff:sec:taylor_exp>
利用朗道（Landau）的小 $o$ 记号，我们已经看到，如果一个函数是可微的，那么它在 $bold(v)$ 方向上可被一个线性函数近似， $ f \( bold(w) + bold(v) \) = f \( bold(w) \) + chevron.l nabla f \( bold(w) \) \, bold(v) chevron.r + o \( parallel bold(v) parallel_2 \) . $ 这种保留到一阶导数的函数展开称为 $f$ 在 $bold(w)$ 处的#strong[一阶泰勒展开]。

如果函数 $f$ 是二阶可微的，我们可以用 $bold(v)$ 的二次函数来近似它，从而得到 $f$ 在 $bold(w)$ 处的#strong[二阶泰勒展开]， $ f \( bold(w) + bold(v) \) = f \( bold(w) \) + chevron.l nabla f \( bold(w) \) \, bold(v) chevron.r + 1 / 2 chevron.l bold(v) \, nabla^2 f \( bold(w) \) bold(v) chevron.r + o \( parallel bold(v) parallel_2^2 \) . $ 与一阶泰勒近似相比，它在 $bold(w)$ 附近自然更加精确，这体现在当 $parallel bold(v) parallel_2 lt.eq 1$ 时有 $parallel bold(v) parallel_2^3 lt.eq parallel bold(v) parallel_2^2$。

更一般地，对于 $n$ 阶可微函数 $f : bb(R)^P arrow.r bb(R)^M$，我们可以构造它在 $bold(w) in bb(R)^P$ 处的#strong[$bold(n)$#super[th] 阶泰勒展开]： $ f \( bold(w) + bold(v) \) & = f \( bold(w) \) + partial f \( bold(w) \) \[ bold(v) \] + 1 / 2 partial^2 f \( bold(w) \) \[ bold(v) \, bold(v) \] + dots.h\
 & + frac(1, n !) partial^n f \( bold(w) \) \[ underbrace(bold(v) \, dots.h \, bold(v), n thin upright(t i m e s)) \] + o \( parallel bold(v) parallel_2^n \) . $ 注意，利用变量替换 $bold(w)' = bold(w) + bold(v) arrow.l.r.double bold(v) = bold(w)' - bold(w)$，把 $f \( bold(w)' \)$ 在 $bold(w)$ 处的 $n$#super[th] 阶泰勒展开写成如下形式往往更为方便： $ f \( bold(w)' \) = f \( bold(w) \) + sum_(j = 1)^n frac(1, j !) partial^j f \( bold(w) \) \[ underbrace(bold(w)' - bold(w) \, dots.h \, bold(w)' - bold(w), j thin upright(t i m e s)) \] + o \( parallel bold(w)' - bold(w) parallel_2^n \) . $ 泰勒展开将在 #link(<chap:finite_diff>)[第 7 章] 中用于通过有限差分计算导数。

== 微分几何
<微分几何>
在本章中，我们逐步把导数的概念从实数推广到向量以及生活在线性空间（即向量空间）中的变量，无论其维数是有限的还是无限的。我们可以通过考虑局部线性性的概念进一步推广这些概念。这在#strong[微分几何]中由光滑流形形式化，其术语在自动微分的文献和软件中被普遍采用。在本节中，我们简要概述光滑流形（简称流形）上的导数，完整的介绍可参见 #cite(<boumal2023introduction>, form: "prose")。

=== 流形上的可微性
<流形上的可微性>
本质上，流形是一个可以局部地被欧几里得空间近似的集合。最常见的例子是像地球这样的球面。从月球上看，地球并不是一个平面，但在人类的尺度上局部地看，它可以被视为一个平坦的表面。欧几里得空间本身也是流形的平凡例子。将球面形式化刻画为流形的例子见 #link(<diff:exm:embedded_manifolds>)[例 2.9]。目前，我们可以把"流形"想象成包含在某个环境欧几里得空间中的某个集合（例如球面）；但要注意，流形也可以一般地定义而不必包含在欧几里得空间中 @boumal2023introduction[Chapter 8]。流形上的可微性直接继承自环境欧几里得空间中可微性的概念。

#thmbox("定义", "2.23")[
#strong[受限函数的可微性]#h(0.5em) 设 $cal(M)$ 和 $cal(N)$ 为流形。定义在 $cal(M) subset.eq cal(E)$ 到 $cal(N) subset.eq cal(F)$ 上的函数 $f : cal(M) arrow.r cal(N)$，其中 $cal(E)$ 和 $cal(F)$ 为欧几里得空间，若 $f$ 是某个可微函数 $macron(f) : cal(E) arrow.r cal(F)$ 的限制，即 $f$ 在 $cal(M)$ 上与 $macron(f)$ 重合，则称 $f$ 是可微的。
]
我们的目标是为定义在流形上的函数形式化方向导数与梯度。这一形式化引出了切空间与余切空间的定义，以及 JVP 与 VJP 算子相应的推广，即分别作为推前算子与拉回算子。

=== 切空间与推前算子
<切空间与推前算子>
为了推广函数 $f$ 的方向导数的概念，我们想要保持的性质是链式法则。与其从 $f$ 在给定点沿某个方向的变化出发，不如从 $f$ 沿曲线的变化出发。也就是说，在 $bb(R)^P$ 中像球面 $cal(S)^P$ 这样的流形上，我们可以考察在时刻 $0$ 经过 $bold(w) in cal(S)^P$ 的曲线 $alpha : bb(R) arrow.r cal(S)^P$，即 $alpha \( 0 \) = bold(w)$。 对于像 $alpha$ 这样的单输入函数，为简便起见，我们记 $alpha' \( 0 \) colon.eq \( alpha'_1 \( 0 \) \, dots.h \, alpha'_P \( 0 \) \)$。 函数 $f$ 的方向导数通常用于定义 $f compose alpha$ 在 $0$ 处的导数，使得 $\( f compose alpha \)' \( 0 \) = partial f \( bold(w) \) \[ alpha' \( 0 \) \]$。 以球面为例，如 #link(<diff:fig:sphere>)[图 2.8] 所示，经过点 $bold(w)$ 的曲线 $alpha$ 的导数 $alpha' \( 0 \)$ 总是在 $bold(w)$ 处与球面#strong[相切]。球面在 $bold(w)$ 处的切平面于是涵盖了传递到我们正在构造的 JVP 的所有可能相关的向量。因此，为了定义流形上函数 $f$ 的方向导数，我们把注意力限制在定义于#strong[切空间] $cal(T)_(bold(w)) cal(M)$ 上的算子上，其下述定义是为我们的目的而简化的版本。

#thmbox("定义", "2.24")[
#strong[切空间]#h(0.5em) 流形 $cal(M)$ 在 $bold(w) in cal(M)$ 处的#strong[切空间]定义为 $ cal(T)_(bold(w)) cal(M) colon.eq { bold(v) = alpha' \( 0 \) med upright("for any") med alpha : bb(R) arrow.r cal(M) med upright("differentiable s.t.") med alpha \( 0 \) = bold(w) } . $
] <diff:def:tangent>
在~#link(<diff:fig:sphere>)[图 2.8] 中球面的情形下，切空间是一个平面，即一个欧几里得空间。这一性质一般成立：切空间都是欧几里得空间，这使我们能够把方向导数定义为线性映射。现在，如果 $f$ 是可微的，且从流形 $cal(M)$ 映到流形 $cal(N)$，那么 $f compose alpha$ 是 $cal(N)$ 中的一条可微曲线。因此，$\( f compose alpha \)' \( 0 \)$ 是一条在 $0$ 处经过 $f \( bold(w) \)$ 的曲线的导数，并且在 $f \( bold(w) \)$ 处与 $cal(N)$ 相切。于是，$f : cal(M) arrow.r cal(N)$ 在 $bold(w)$ 处的方向导数可以定义为从 $cal(M)$ 在 $bold(w)$ 处的切空间 $cal(T)_(bold(w)) cal(M)$ 到 $cal(N)$ 在 $f \( bold(w) \)$ 处的切空间 $cal(T)_(f \( bold(w) \)) cal(N)$ 的函数。总体而言，我们通过考察 $f$ 与任意曲线 $alpha$ 的复合如何把 $alpha$ 的导数推前为 $f compose alpha$ 的导数，构造出了方向导数（JVP）。所得的 JVP 在微分几何中被称为#strong[推前算子]。

#thmbox("定义", "2.25")[
#strong[推前算子]#h(0.5em) 给定两个流形 $cal(M)$ 和 $cal(N)$，可微函数 $f : cal(M) arrow.r cal(N)$ 在 $bold(w) in cal(M)$ 处的#strong[推前算子]是线性映射 $partial f \( bold(w) \) : cal(T)_(bold(w)) cal(M) arrow.r cal(T)_(f \( bold(w) \)) cal(N)$，定义为 $ partial f \( bold(w) \) \[ bold(v) \] colon.eq \( f compose alpha \)' \( 0 \) \, $ 其中 $bold(v) in cal(T)_(bold(w)) cal(M)$ 满足 $bold(v) = alpha' \( 0 \)$， 而 $alpha : bb(R) arrow.r cal(M)$ 是在 $0$ 处经过 $bold(w)$ 的可微曲线，即 $alpha \( 0 \) = bold(w)$。
] <diff:def:push-forward>
#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/diff/fig/diff_geo.pdf", width: 70%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 2.8* #h(0.4em) 一个从球面 $cal(M)$ 到球面 $cal(N)$ 的可微函数 $f$ 定义了一个推前算子，它把切空间 $cal(T)_(bold(w)) cal(M)$ 中的切向量（穿过 $bold(w)$ 的球面上函数的导数）映射为 $cal(N)$ 在 $f \( bold(w) \)$ 处 切空间 $cal(T)_(f \( bold(w) \)) cal(N)$ 中的切向量。]]
] <diff:fig:sphere>

=== 余切空间与拉回算子
<余切空间与拉回算子>
为了推广 JVP，我们将 $f : cal(M) arrow.r cal(N)$ 与任意取值在流形上的单输入函数 $alpha : bb(R) arrow.r cal(M)$ 复合。于是任何这样的 $alpha$ 的导数都会在 $f$ 的作用下从 $cal(T)_(bold(w)) cal(M)$ 被推前到 $cal(T)_(f \( bold(w) \)) cal(N)$。 为了定义 VJP，我们采取一种对称的做法。我们考虑所有定义在 $bold(y) in cal(N)$（其中 $bold(y) = f \( bold(w) \)$，$bold(w) in cal(M)$）上的单输出可微函数 $beta : cal(N) arrow.r bb(R)$。我们希望把 $beta$ 在与 $f$ 预复合时的导数拉回。因此，VJP 所作用的空间是任意 $beta : cal(N) arrow.r bb(R)$ 在 $bold(y)$ 处的方向导数所构成的空间，这就定义了#strong[余切空间]。

#thmbox("定义", "2.26")[
#strong[余切空间]#h(0.5em) 流形 $cal(N)$ 在 $bold(y) in cal(N)$ 处的#strong[余切空间]定义为 $ cal(T)_(bold(y))^(*) cal(N) & = { u = partial beta \( bold(y) \) med upright("for any") med beta : cal(N) arrow.r bb(R) med upright("differentiable") }\
 & = { u : cal(T)_(bold(y)) cal(N) arrow.r bb(R) med upright("for any linear map") med u } \, $
] <diff:def:cotangent>
注意，余切空间中的元素是线性映射，而不是向量。这一区别对于把拉回算子定义为测度论中所做的那种作用在函数上的算子非常重要。从线性代数的视角看，余切空间正是 $cal(T)_(bold(y)) cal(N)$ 的#strong[对偶空间]，即从 $cal(T)_(bold(y)) cal(N)$ 到 $bb(R)$ 的线性映射的集合，称为#strong[线性形式]。由于 $cal(T)_(bold(y)) cal(N)$ 是欧几里得空间，其对偶空间 $cal(T)_(bold(y))^(*) cal(N)$ 也是欧几里得空间。#strong[拉回]算子则定义为：给定 $beta$ 在 $f \( bold(w) \)$ 处的方向导数，给出 $beta compose f$ 的方向导数的算子。

#thmbox("定义", "2.27")[
#strong[拉回算子]#h(0.5em) 给定两个流形 $cal(M)$ 和 $cal(N)$，可微函数 $f : cal(M) arrow.r cal(N)$ 在 $bold(w) in cal(M)$ 处的#strong[拉回算子]是线性映射 $partial f \( bold(w) \)^star.op : cal(T)_(f \( bold(w) \))^(*) cal(N) arrow.r cal(T)_(bold(w))^(*) cal(M)$，其定义为 $ partial f \( bold(w) \)^star.op u colon.eq partial \( beta compose f \) \( bold(w) \) \, $ 其中 $u in cal(T)_(f \( bold(w) \)) cal(N)^(*)$ 满足 $partial beta \( f \( bold(w) \) \) = u$，$beta : cal(N) arrow.r bb(R)$ 为可微函数。
] <diff:def:pull-back>
与作用在向量上的推前算子相反，拉回算子作用在线性形式上。因此，$partial f \( bold(w) \)^star.op$ 与 $partial f \( bold(w) \)^(*)$（$partial f \( bold(w) \)$ 的伴随算子）在记号上略有差别。为了正确定义伴随算子 $partial f \( bold(w) \)^(*)$，我们需要内积的概念。由于切空间是欧几里得空间，我们可以为每个 $cal(T)_(bold(w)) cal(M)$ 与 $bold(w) in cal(M)$ 定义内积 $chevron.l dot.op \, dot.op chevron.r_(bold(w))$，从而使 $cal(M)$ 成为一个#strong[黎曼流形]。配备了这些内积之后，余切空间可以与切空间等同起来，我们便可以定义梯度。

#thmbox("定义", "2.28")[
#strong[黎曼流形中的梯度]#h(0.5em) 设 $cal(M)$ 是配备了内积 $chevron.l dot.op \, dot.op chevron.r_(bold(w))$ 的黎曼流形。对任意#strong[余切向量] $u in cal(T)_(bold(w))^(*) cal(M)$，其中 $bold(w) in cal(M)$，存在唯一的#strong[切向量] $bold(u) in cal(T)_(bold(w)) cal(M)$ 使得 $ forall bold(v) in cal(T)_(bold(w)) cal(M) \, med u \[ bold(v) \] = chevron.l bold(u) \, bold(v) chevron.r_(bold(w)) . $ 特别地，对任意可微函数 $f : cal(M) arrow.r bb(R)$，我们可以把 $f$ 的#strong[梯度]定义为唯一的切向量 $nabla f \( bold(w) \) in cal(T)_(bold(w)) cal(M)$，使得 $ forall bold(v) in cal(T)_(bold(w)) cal(M) \, med partial f \( bold(w) \) \[ bold(v) \] = chevron.l nabla f \( bold(w) \) \, bold(v) chevron.r . $
]
因此，我们可以不拉回方向导数，而是拉回梯度。相应的算子自然就是推前算子的伴随 $partial f \( bold(w) \)^(*)$。也就是说，给定两个黎曼流形 $cal(M)$ 和 $cal(N)$，以及可微函数 $f : cal(M) arrow.r cal(N)$，我们有 $ (partial f \( bold(w) \)^star.op u) \[ bold(v) \] = chevron.l partial f \( bold(w) \)^(*) \[ bold(u) \] \, bold(v) chevron.r med upright("for any") med bold(v) in cal(T)_(bold(w)) cal(M) $ 其中 $u = chevron.l dot.op \, bold(u) chevron.r in cal(T)_(f \( bold(w) \))^(*) cal(N)$ 由 $bold(u) in cal(T)_(f \( bold(w) \)) cal(N)$ 表示。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#text(size: 9.5pt)[*表 2.1* #h(0.4em) 对于从流形 $cal(M)$ 到流形 $cal(N)$ 的可微函数 $f$，JVP 通过推前 $partial f \( bold(w) \)$ 的概念得到推广。推前的对应物是拉回运算 $partial f \( bold(w) \)^star.op$，它作用在切空间中的线性形式上。对于黎曼流形，由于任何线性形式都可由一个向量表示，拉回运算可以与推前算子的伴随算子 $partial f \( bold(w) \)^(*)$ 等同起来。]]
#v(0.4em)
#align(center)[#align(center)[#table(
    columns: 3,
    align: (center,center,center,),
    table.header([函数], [$f$], [$cal(M) arrow.r cal(N)$],),
    table.hline(),
    [推前], [$partial f \( bold(w) \)$], [$cal(T)_(bold(w)) cal(M) arrow.r cal(T)_(f \( bold(w) \)) cal(N)$],
    [拉回], [$partial f \( bold(w) \)^star.op$], [$cal(T)_(f \( bold(w) \))^(*) cal(N) arrow.r cal(T)_(bold(w))^(*) cal(M)$],
    [推前的伴随], [$partial f \( bold(w) \)^(*)$], [$cal(T)_(f \( bold(w) \)) cal(N) arrow.r cal(T)_(bold(w)) cal(M)$],
  )]]
] 

#thmbox("例", "2.9")[
#strong[作为流形的球面]#h(0.5em) $bb(R)^P$ 中的球面 $cal(S)^P$ 定义为满足 $c \( bold(w) \) colon.eq chevron.l bold(w) \, bold(w) chevron.r - 1 = 0$ 的点 $bold(w) in bb(R)^P$ 的集合，其 JVP 为 $partial c \( bold(w) \) \[ bold(v) \] = 2 chevron.l bold(w) \, bold(v) chevron.r$。

我们先来理解为什么可以在局部把球面 $cal(S)^P$ 看作一个维数为 $P - 1$ 的空间。取半球 $cal(H) = { bold(w) in cal(S)^P : w_P gt.eq 0 }$，它可以完全由每个点的前 $P - 1$ 个坐标来描述，最后一个坐标简单地由 $w_P = sqrt(1 - sum_(i = 1)^(P - 1) w_i^2)$ 给出。形式化地，对任意由 $P - 1$ 个坐标组成的、满足 $sum_(i = 1)^(P - 1) v_i^2 lt.eq 1$ 的向量 $bold(v) = \( v_1 \, dots.h \, v_(P - 1) \)$，我们可以定义 $psi_1 \( bold(v) \) colon.eq sqrt(1 - sum_(i = 1)^(P - 1) v_i^2)$ 以及 $bold(psi) \( bold(v) \) colon.eq \( v_1 \, dots.h \, v_(P - 1) \, psi_1 \( bold(v) \) \)$。于是我们有 $chevron.l bold(psi) \( bold(v) \) \, bold(psi) \( bold(v) \) chevron.r = 1$，即 $c \( bold(psi) \( bold(v) \) \) = 0$。这样我们就可以把半球 $cal(H)$ 描述为维数 $P - 1$ 中的单位球 $B = { bold(v) = \( v_1 \, dots.h \, v_(P - 1) \) : sum_(i = 1)^(P - 1) v_i^2 lt.eq 1 }$ 在映射 $psi$ 下的像，即 $cal(H) = psi \( B \)$。特别地，半球上的任意开集都可以描述为 $bb(R)^(P - 1)$ 中某个开集的映射。同样的论证适用于不同的映射下的所有半球，因此这一视角只具有局部性。

切空间可以用约束函数 $c$ 自然地刻画。也就是说，满足 $alpha \( 0 \) = bold(w)$ 的曲线 $alpha : bb(R) arrow.r cal(S)^P$ 对任意 $delta in bb(R)$ 满足 $c \( alpha \( delta \) \) = upright(bold(0))$。 因此，对该隐式方程求微分，我们得到 $ \( c compose alpha \)' \( 0 \) = partial c \( bold(w) \) \[ alpha' \( 0 \) \] . $ 也就是说，$alpha' \( 0 \)$ 位于 $partial c \( bold(w) \)$ 的零空间中，记作 $ upright(N u l l) \( partial c \( bold(w) \) \) colon.eq { bold(v) in bb(R)^P : partial c \( bold(w) \) \[ bold(v) \] = 0 } . $ 于是 $cal(S)^P$ 在 $bold(w)$ 处的切空间为 $ cal(T)_(bold(w)) cal(M) & = upright(N u l l) \( 2 chevron.l bold(w) \, dot.op chevron.r \)\
 & = { bold(v) in bb(R)^P : chevron.l bold(w) \, bold(v) chevron.r = 0 } $ 我们自然地重新得到：切空间是一个维数为 $P - 1$ 的欧几里得空间，定义为与 $bold(w)$ 正交的点的集合。
] <diff:exm:embedded_manifolds>
== 广义导数
<广义导数>
虽然本书主要关注可微函数，但刻画不可微函数也很重要。我们在这里区分两种情形：连续函数与非连续函数。对于前一种情形，方向导数、梯度和雅可比矩阵的概念存在若干推广，将在下文介绍。对于非连续函数，即使导数几乎处处存在，它们也可能不提供有用信息。例如，在控制流（#link(<chap:cf>)[第 5 章]）等场景中遇到的分段常数函数几乎处处可微，但其导数为零。在这种情况下，可以定义替代函数来保证程序的可微性（#link(<part:smoothing>)[第四部分]）。

=== Rademacher 定理
<diff:sec:rademacher>
我们首先回顾（局部）Lipschitz 连续函数的定义。

#thmbox("定义", "2.29")[
#strong[（局部）Lipschitz 连续函数]#h(0.5em) 若存在 $C gt.eq 0$ 使得对任意 $bold(x) \, bold(y) in cal(E)$ 都有 $ parallel f \( bold(x) \) - f \( bold(y) \) parallel lt.eq C parallel bold(x) - bold(y) parallel \, $ 则函数 $f : cal(E) arrow.r cal(F)$ 是 Lipschitz 连续的。若对任意 $bold(x) in cal(E)$，都存在 $bold(x)$ 的一个邻域 $cal(U)$ 使得 $f$ 限制在 $cal(U)$ 上是 Lipschitz 连续的，则函数 $f : cal(E) arrow.r cal(F)$ 是局部 Lipschitz 连续的。
] <diff:def:local_lip>
Rademacher 定理~@rademacher1919partielle 进而保证 $f$ 几乎处处可微。

#thmbox("命题", "2.11")[
#strong[Rademacher 定理]#h(0.5em) 设 $cal(E)$ 与 $cal(F)$ 为欧几里得空间。 若 $f : cal(E) arrow.r cal(F)$ 是局部 Lipschitz 连续的，则 $f$ 几乎处处可微，也就是说，$cal(E)$ 中 $f$ 不可微的点集的（勒贝格）测度为零。
] <diff:thm:rademacher>
标准证明可参见~#cite(<morrey2009multiple>, form: "prose")。

=== Clarke 导数
<clarke-导数>
Rademacher 定理提示我们，方向导数、梯度和雅可比矩阵的定义可以推广到局部 Lipschitz 连续函数。#cite(<clarke1975generalized>, form: "prose") 在其开创性工作中正是这样做的，该工作奠定了#strong[非光滑分析]的基础。 第一个基石是广义方向导数的概念。

#thmbox("定义", "2.30")[
#strong[Clarke 广义方向导数]#h(0.5em) 局部 Lipschitz 连续函数 $f : cal(E) arrow.r bb(R)$ 在 $bold(w) in cal(E)$ 处沿方向 $bold(v) in cal(E)$ 的#strong[Clarke 广义方向导数]定义为 $ partial_C f \( bold(w) \) \[ bold(v) \] colon.eq limsup_(bold(u) arrow.r bold(w)\
delta arrow.br 0) frac(f \( bold(u) + delta bold(v) \) - f \( bold(u) \), delta) \, $ 前提是该极限存在，其中 $delta arrow.br 0$ 表示 $delta$ 以非负值趋近于 $0$，而上极限定义为 $ limsup_(bold(x) arrow.r bold(a)) f \( bold(x) \) colon.eq lim_(epsilon arrow.r 0) sup { f \( bold(x) \) : bold(x) in B \( bold(a) \, epsilon \) \\ { bold(a) } } $ 其中 $B \( bold(a) \, epsilon \) colon.eq { bold(x) in cal(E) : parallel bold(x) - bold(a) parallel lt.eq epsilon }$ 是以 $bold(a)$ 为中心、半径为 $epsilon$ 的球。
] <diff:def:clarke_diff>
它与通常的方向导数定义有两点不同：(i) 我们考虑的是函数在该点邻域内的斜率，而不是在给定点处的斜率；(ii) 我们取的是上极限而非通常的极限。结合 Rademacher 定理来看，第一点是相当自然的：我们可以在函数可微的点上恰当地刻画变化，因此可以把这些斜率的极限作为所关注点处斜率的候选。第二点则更具技术性但至关重要：它使我们能够把方向导数刻画为某些线性形式的 supremum~@clarke2008nonsmooth。这些线性形式进而定义了一组广义梯度~@clarke2008nonsmooth[Chapter 2]。

#thmbox("定义", "2.31")[
#strong[Clarke 广义梯度]#h(0.5em) 局部 Lipschitz 函数 $f : cal(E) arrow.r bb(R)$ 在 $bold(w) in cal(E)$ 处的一个#strong[Clarke 广义梯度]是满足如下条件的点 $bold(g) in cal(E)$：$forall bold(v) in cal(E)$ $ partial_C f \( bold(w) \) \[ bold(v) \] gt.eq chevron.l bold(g) \, bold(v) chevron.r . $ Clarke 广义梯度构成的集合称为 $f$ 在 $bold(w)$ 处的 #strong[Clarke 次微分]。
] <diff:def:clarke_gradient>
#link(<diff:def:clarke_diff>)[定义 2.30] 与~#link(<diff:def:clarke_gradient>)[定义 2.31] 可以在非欧几里得空间中使用，例如 Banach 空间或希尔伯特空间~@clarke2008nonsmooth。在欧几里得空间中，借助 Rademacher 定理，Clarke 广义梯度可以得到更简单的刻画~@clarke2008nonsmooth[Theorem 8.1]。具体而言，如下所示，它们可以定义为 $f$ 在 $cal(E) \\ Omega$ 中收敛到 $bold(w)$ 的序列上求值的梯度的极限的凸组合。

#thmbox("命题", "2.12")[
#strong[Clarke 广义梯度的刻画]#h(0.5em) 设 $f : cal(E) arrow.r bb(R)$ 是局部 Lipschitz 连续的，并记 $Omega$ 为 $f$ 不可微的点集（#link(<diff:thm:rademacher>)[命题 2.11]）。元素 $bold(g) in cal(E)$ 是 $f$ 在 $bold(w) in cal(E)$ 处的 Clarke 广义梯度，当且仅当 $ bold(g) & in "conv" ({lim_(n arrow.r + oo) nabla f \( bold(v)_n \) : \( bold(v)_n \)_(n = 1)^(+ oo) med upright("s.t.") med bold(v)_n in cal(E) \\ Omega \, med bold(v)_n arrow.r_(n arrow.r + oo) bold(w)}) . $
] <diff:prop:clarke_gradient>
在上式中，集合 $S subset.eq cal(E)$ 的凸包，即 $S$ 中元素的凸组合构成的集合，记为 $ "conv" \( S \) colon.eq { lambda_1 bold(s)_1 + dots.h + lambda_m bold(s)_m med : m in bb(N) \, med lambda_i gt.eq 0 \, sum_(i = 1)^m lambda_i = 1 \, bold(s)_i in S } . $

两个欧几里得空间之间的函数 $f : cal(E) arrow.r cal(F)$ 的雅可比矩阵也可以类似地推广~@clarke2008nonsmooth[Section 3.3]。

#thmbox("定义", "2.32")[
#strong[Clarke 广义雅可比矩阵]#h(0.5em) 设 $f : cal(E) arrow.r cal(F)$ 是局部 Lipschitz 连续的，并记 $Omega$ 为 $f$ 不可微的点集（#link(<diff:thm:rademacher>)[命题 2.11]）。$f$ 在 $bold(w) in cal(E)$ 处的一个#strong[Clarke 广义雅可比矩阵]是如下集合中的元素 $upright(bold(J))$： $ "conv" ({lim_(n arrow.r + oo) bold(partial) f \( bold(v)_n \) : \( bold(v)_n \)_(n = 1)^(+ oo) med upright("s.t.") med bold(v)_n in cal(E) \\ Omega \, med bold(v)_n arrow.r_(n arrow.r + oo) bold(w)}) . $
]
对于连续可微函数 $f : cal(E) arrow.r cal(F)$ 或 $f : cal(E) arrow.r bb(R)$，广义梯度是唯一的，从而恢复通常的梯度~@clarke2008nonsmooth[Proposition 3.1, page 78]。链式法则可以推广到这些对象上~@clarke2008nonsmooth。 最近，#cite(<bolte2020mathematical>, form: "prose")@bolte2022complexity 通过定义保守梯度进一步推广了 Clarke 梯度，以定义针对非光滑函数的自动微分方案。

== 总结
<总结>
- 实值一元函数的#strong[导数]的通常定义，可以通过#strong[方向导数]的概念推广到多元函数 $f : bb(R)^P arrow.r bb(R)$，即在 $bold(w) in bb(R)^P$ 处沿方向 $bold(v) in bb(R)^P$ 的方向导数 $partial f \( bold(w) \) \[ bold(v) \]$。

- 为了利用 $bold(w) = sum_(j = 1)^P w_j bold(e)_j$ 在典范基 ${ bold(e)_1 \, dots.h \, bold(e)_P }$ 下的表示，#strong[可微的]函数的定义要求方向导数关于方向 $bold(v)$ 具有#strong[线性性]。

- 这一要求引出了#strong[梯度] $nabla f \( bold(w) \) in bb(R)^P$ 的概念，即汇集所有偏导数的向量，并且进一步定义了在 $bold(w)$ 处的#strong[最陡上升方向]。

- 对于向量输入、向量输出的函数 $f : bb(R)^P arrow.r bb(R)^M$，方向导数引出了#strong[雅可比矩阵] $bold(partial) f \( bold(w) \) in bb(R)^(M times P)$ 的定义，即汇集所有偏导数的矩阵（注意我们使用粗体的 $bold(partial)$）。于是#strong[链式法则]就是雅可比矩阵的#strong[乘积]。

- 这些概念可以推广到一般的欧几里得空间，例如矩阵空间或张量空间。对于形如 $f : cal(E) arrow.r bb(R)$ 的函数，梯度为 $nabla f \( bold(w) \) in cal(E)$。更一般地，对于形如 $f : cal(E) arrow.r cal(F)$ 的函数，雅可比 $partial f \( bold(w) \)$ 可以看作一个#strong[线性映射]（注意非粗体的 $partial$）。在 $bold(w) in cal(E)$ 处的方向导数自然地定义了一个线性映射 $l \[ bold(v) \] = partial f \( bold(w) \) \[ bold(v) \]$，其中 $partial f \( bold(w) \) : cal(E) arrow.r cal(F)$ 被称为#strong[雅可比-向量积]（JVP），它刻画了在 $bold(w) in cal(E)$ 处沿#strong[输入]方向 $bold(v) in cal(E)$ 的无穷小变化。

- 其#strong[伴随] $partial f \( bold(w) \)^(*) : cal(F) arrow.r cal(E)$ 定义了另一个线性映射 $l \[ bold(u) \] = partial f \( bold(w) \)^(*) \[ bold(u) \]$，称为#strong[向量-雅可比积]（VJP），它刻画了在 $bold(w) in cal(E)$ 处沿#strong[输出]方向 $bold(u) in cal(F)$ 的无穷小变化。于是#strong[链式法则]就是这些线性映射的#strong[复合]。

- 对于标量值函数 $ell$（例如损失函数）与向量值函数 $f$（例如网络函数）复合这一特殊情形，梯度由 $nabla \( ell compose f \) \( bold(w) \) = partial f \( bold(w) \)^(*) nabla ell \( f \( bold(w) \) \)$ 给出。这就是为什么能够把伴随算子作用于梯度------正如我们将看到的，这可以通过反向模式自动微分实现------在机器学习中如此普遍。

- JVP 与 VJP 算子的定义还可以在可微几何的框架下进一步推广。在该框架中，JVP 对应于作用于#strong[切向量]的#strong[推前]算子。VJP 对应于作用于#strong[余切向量]的#strong[拉回]算子。

- 我们还看到，从 $bb(R)^P$ 到 $bb(R)$ 的函数 $f \( bold(w) \)$ 的#strong[海森矩阵]记为 $nabla^2 f \( bold(w) \) in bb(R)^(P times P)$。当二阶偏导数连续时，它是对称的。把海森矩阵看作线性映射，就引出了#strong[海森-向量积]（HVP）的概念，我们已看到它可以归结为 $nabla f \( bold(w) \)$ 的 JVP 或 VJP。

- 本章的主要要点是：计算函数复合的方向导数或梯度#strong[并不]需要计算中间的雅可比矩阵，而只需对这些中间函数所对应的线性映射（JVP 或 VJP）进行求值。第~#link(<chap:auto_diff>)[第 8 章] 章介绍的自动微分，其目标正是为#strong[计算链]或更一般地为#strong[计算图]提供这些映射的高效实现。
