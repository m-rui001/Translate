#import "../template.typ": *

= 通过优化求微分
<chap:imp_diff>

在本章中，我们研究如何对优化问题求微分，以及更一般地，如何对非线性方程组求微分。

== 隐函数
<隐函数>
隐函数是指不具有到初等函数的显式分解的函数，因此#link(<chap:auto_diff>)[第 8 章]中所研究的自动微分无法直接应用于它们。我们在本章中描述对这类函数求微分的技术，以及如何将它们集成到自动微分框架中。

形式上，我们将用 $bold(w)^star.op \( bold(lambda) \)$ 表示一个隐函数， 其中 $bold(w)^star.op : Lambda arrow.r cal(W)$。 那么一个问题就是如何计算雅可比矩阵 $partial bold(w)^star.op \( bold(lambda) \)$。 作为第一个应用，可以考虑一个系统的#strong[敏感性分析]。 例如，$bold(w)^star.op \( bold(lambda) \)$ 可以对应于一个物理系统的平衡状态，此时 $partial bold(w)^star.op \( bold(lambda) \)$ 会告诉我们该系统对某些参数 $bold(lambda) in Lambda$ 的敏感性。

=== 优化问题
<优化问题>
另一个例子是由某个优化问题的（假设唯一的）解隐式定义的函数 $ bold(w)^star.op \( bold(lambda) \) colon.eq "arg max"_(bold(w) in cal(W)) f \( bold(w) \, bold(lambda) \) \, $ 其中 $f : cal(W) times Lambda arrow.r bb(R)$， $cal(W)$ 表示约束集。注意，我们为了方便使用 $"arg max"$，但使用 $"arg min"$ 时同样适用。

=== 非线性方程
<非线性方程>
更一般地， $bold(w)^star.op \( bold(lambda) \)$ 可以定义为某个函数 $F : cal(W) times Lambda arrow.r cal(W)$ 的根，即 $bold(w)^star.op \( bold(lambda) \)$ 被隐式定义为满足（可能是非线性的）方程组 $ F \( bold(w) \, bold(lambda) \) = upright(bold(0)) $ 对所有 $bold(lambda) in Lambda$ 成立的值。

=== 在双层优化中的应用
<在双层优化中的应用>
除了敏感性分析之外， 另一个应用例子是#strong[双层优化]。 很多时候，我们希望最小化一个函数，它被定义为一个固定函数与某个优化问题的解的复合。 形式上，设 $f \, g : cal(W) times Lambda arrow.r bb(R)$。 我们考虑定义为

#eqblock("(11.1)", $ h \( bold(lambda) \) colon.eq g \( bold(w)^star.op \( bold(lambda) \) \, bold(lambda) \) \, quad upright("其中") quad bold(w)^star.op \( bold(lambda) \) colon.eq "arg max"_(bold(w) in cal(W)) f \( bold(w) \, bold(lambda) \) . $) <implicit:eq:bilevel>

的复合函数 $h \( bold(lambda) \)$。这包括例如超参数优化，其中 $f$ 是内层的对数似然目标函数，$g$ 是外层的验证损失，$bold(w) in cal(W)$ 是模型参数，$bold(lambda) in Lambda$ 是模型超参数，例如正则化强度，如#link(<imp_diff:fig:bilevel>)[图 11.1]所示。为了最小化 $h \( bold(lambda) \)$，通常需要对 $bold(lambda)$ 采用梯度下降方案，这需要计算 $nabla h \( bold(lambda) \)$。假设 $bold(w)^star.op \( bold(lambda) \)$ 在 $bold(lambda)$ 处可微，由链式法则，我们得到雅可比矩阵 $ partial h \( bold(lambda) \) = partial_1 g \( bold(w)^star.op \( bold(lambda) \) \, bold(lambda) \) partial bold(w)^star.op \( bold(lambda) \) + partial_2 g \( bold(w)^star.op \( bold(lambda) \) \, bold(lambda) \) . $ 利用 $partial h \( bold(lambda) \)^top = nabla h \( bold(lambda) \)$（见 #link(<diff:remark:jac_scalar_case>)[注 2.4]），我们得到梯度 $ nabla h \( bold(lambda) \) = partial bold(w)^star.op \( bold(lambda) \)^top nabla_1 g \( bold(w)^star.op \( bold(lambda) \) \, bold(lambda) \) + nabla_2 g \( bold(w)^star.op \( bold(lambda) \) \, bold(lambda) \) . $ 唯一有问题的项是 $partial bold(w)^star.op \( bold(lambda) \)$， 因为它需要对 #strong[argmax] 求微分。 事实上，大多数时候，$bold(w)^star.op \( bold(lambda) \)$ 没有显式公式，并且它不能分解为初等函数。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/diff_thru_opt/fig/bilevel_illustration.pdf", width: 80%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 11.1* #h(0.4em) 非线性回归中的超参数优化可以表述为一个双层优化问题。每条线 对应于使用不同超参数 $lambda$ 拟合某些训练数据（蓝色圆圈）所得到的估计器。 形式上，记 $f$ 为训练目标函数，估计器为 $w^star.op \( lambda \) colon.eq "arg min"_w f \( w \; lambda \)$。 目标是找到最拟合某些验证数据（此处为青色菱形）的最优超参数，即最小化 $h \( lambda \) colon.eq g \( w^star.op \( lambda \) \, lambda \)$，其中 $g$ 是 验证目标函数。过小的 $lambda_1$ 会导致对训练目标过拟合，在验证目标上表现很差。 相反，较大的 $lambda_2$ 则对训练目标和验证目标都欠拟合。最优参数 $lambda^star.op$ 最小化验证 目标，并且可以通过对 $lambda$ 迭代梯度 下降来获得。这需要 $h \( lambda \) = g \( w^star.op \( lambda \) \, lambda \)$ 关于 $lambda$ 的梯度。]]
] <imp_diff:fig:bilevel>

== 包络定理
<implicit:sec:danskin>
在 $g = f$ 这一特殊情形下，#link(<implicit:eq:bilevel>)[式 (11.1)] 中定义的复合函数 $h$ 简单地由 $ h \( bold(lambda) \) = f \( bold(w)^star.op \( bold(lambda) \) \, bold(lambda) \) = max_(bold(w) in cal(W)) f \( bold(w) \, bold(lambda) \) . $ 给出。也就是说，我们不再需要对 #strong[argmax] 求微分，而只需要对 #strong[max] 求微分，正如我们即将看到的，这要容易得多。函数 $h$ 通常被称为#strong[值函数]~@fleming2012deterministic。 "包络"这一名称的由来在 #link(<imp_diff:fig:envelope_thm>)[图 11.2] 中得到说明。 我们强调，包络定理不止一个，而是有多个，具体取决于对 $f$ 的假设。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#grid(columns: 2, align: center, column-gutter: 0.6em, [#image("/images/diff_thru_opt/fig/envelope_theorem.pdf", width: 100%)], [#image("/images/diff_thru_opt/fig/envelope_theorem_legend.pdf", width: 100%)])
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 11.2* #h(0.4em) $h \( bold(lambda) \) = max_(bold(w) in cal(W)) f \( bold(w) \, bold(lambda) \)$ 的图像 是所有 $bold(w) in cal(W)$ 的函数 $bold(lambda) mapsto f \( bold(w) \, bold(lambda) \)$ 的图像的上包络。]]
] <imp_diff:fig:envelope_thm>

=== Bertsekas 定理
<bertsekas-定理>
下面的定理来自 #cite(<bertsekas1997nonlinear>, form: "prose", supplement: [Proposition B.25])。

#thmbox("定理", "11.1")[
#strong[Bertsekas 定理]#h(0.5em) 设 $ h \( bold(lambda) \) colon.eq max_(bold(w) in cal(W)) f \( bold(w) \, bold(lambda) \) $ 以及 $ bold(w)^star.op \( bold(lambda) \) colon.eq "arg max"_(bold(w) in cal(W)) f \( bold(w) \, bold(lambda) \) \, $ 其中 $f : cal(W) times Lambda arrow.r bb(R)$ 关于 $bold(w)$ 是#strong[凹]的， $cal(W)$ 是紧凸集。 如果最大值点 $bold(w)^star.op \( bold(lambda) \)$ 唯一，则函数 $h$ 可微，且其梯度为 $ nabla h \( bold(lambda) \) = nabla_2 f \( bold(w)^star.op \( bold(lambda) \) \, bold(lambda) \) . $ 此外，如果 $f$ 关于 $bold(lambda)$ 是凸的，则 $h \( bold(lambda) \)$ 是凸的。
] <thm:bertsekas_env_theorem>
当 $cal(W) = bb(R)^P$ 时，可以陈述该定理的一个变体。

#thmbox("定理", "11.2")[
#strong[无界情形]#h(0.5em) 假设 $cal(W) = bb(R)^P$。 如果 $f$ 关于 $bold(w)$ 是#strong[强凹]的， 则函数 $h$ 可微，且其梯度为 $ nabla h \( bold(lambda) \) = nabla_2 f \( bold(w)^star.op \( bold(lambda) \) \, bold(lambda) \) . $ 此外，如果 $f$ 关于 $bold(lambda)$ 是凸的，则 $h \( bold(lambda) \)$ 是凸的。
] <thm:unbounded_env_theorem>
非正式地说，#link(<thm:bertsekas_env_theorem>)[定理 11.1] 与 #link(<thm:unbounded_env_theorem>)[定理 11.2] 意味着我们可以把 $bold(w)^star.op \( bold(lambda) \)$ 当作 $bold(lambda)$ 的常数来处理。换言之，尽管 $bold(w)^star.op \( bold(lambda) \)$ 依赖于 $bold(lambda)$，我们也不需要对它求微分。

#thmbox("注", "11.1")[
#strong[历史注记]#h(0.5em) Bertsekas 定理或其无界变体在机器学习文献中常被错误地引用为 Danskin 定理， 因为 Bertsekas 本人在 @bertsekas1997nonlinear[命题 B.25] 中就是这样称呼它的。然而，由于 两者的假设不同，它们更应被视为 Danskin 原始定理的变体或推论。 更多细节参见 #link(<imp_diff:sec:danskin>)[第 11.2.3 小节]。
]
我们现在通过一个例子来阐释 #link(<thm:unbounded_env_theorem>)[定理 11.2]， 对最小值求微分： $h \( bold(lambda) \) = min_(bold(w) in cal(W)) f \( bold(w) \, bold(lambda) \)$， 并假设 $f \( bold(w) \, bold(lambda) \)$ 关于 $bold(w)$ 是强凸的。

#thmbox("例", "11.1")[
#strong[对凸二次函数的最小值求微分]#h(0.5em) 定义 $h \( lambda \) colon.eq min_(w in bb(R)) f \( w \, lambda \)$， 其中 $f \( w \, lambda \) colon.eq lambda / 2 w^2 + b w + c$ 且 $lambda > 0$。 $f$ 关于 $w$ 的导数为 $nabla_1 f \( w \, lambda \) = lambda w + b$。 $f$ 关于 $w$ 的二阶导数为 $nabla_1^2 f \( w \, lambda \) = lambda$。 因此 $f$ 关于 $w$ 是强凸的。 设 $w^star.op \( lambda \)$ 为 $f$ 在 $w$ 上的最小值点。 令 $nabla_1 f \( w \, lambda \)$ 为零， 可得 $w^star.op \( lambda \) = - b / lambda$。 $f$ 关于 $lambda$ 的导数为 $nabla_2 f \( w \, lambda \) = 1 / 2 w^2$。 由 #link(<thm:unbounded_env_theorem>)[定理 11.2]，我们有 $h' \( lambda \) = nabla_2 f \( w^star.op \( lambda \) \, lambda \) = 1 / 2 \( w^star.op \( lambda \) \)^2 = 1 / 2 b^2 / lambda^2$。 我们来验证该导数确实正确。 将 $w^star.op \( lambda \)$ 代回 $f \( w \, lambda \)$，得到解析 公式 $h \( lambda \) = - 1 / 2 b^2 / lambda + c$。 利用 $\( 1 / lambda \)' = - 1 / lambda^2$， 我们确实得到与 $h' \( lambda \)$ 相同的表达式。
]
对于在 $bold(lambda)$ 上为仿射的函数，#link(<thm:bertsekas_env_theorem>)[定理 11.1] 有如下所示的简单解释。

#thmbox("例", "11.2")[
#strong[凸共轭]#h(0.5em) 设 $f \( bold(w) \, bold(lambda) \) colon.eq chevron.l bold(w) \, bold(lambda) chevron.r - Omega \( bold(w) \)$，其中 $Omega$ 为凸函数。 于是我们有 $h \( bold(lambda) \) = max_(bold(w) in cal(W)) med chevron.l bold(w) \, bold(lambda) chevron.r - Omega \( bold(w) \) eq.colon Omega^(*) \( bold(lambda) \)$，其中 $Omega^(*)$ 表示 $Omega$ 的凸 共轭。由于 $f$ 是凸的，且假设 $cal(W)$ 是凸紧集， #link(<thm:bertsekas_env_theorem>)[定理 11.1] 的条件得到满足。 由于 $nabla_2 f \( bold(w) \, bold(lambda) \) = bold(w)$， 我们得到 $nabla h \( bold(lambda) \) = nabla Omega^(*) \( bold(lambda) \) = bold(w)^star.op \( bold(lambda) \)$。换言之，在这一特殊情形中， 最大值的梯度等于 argmax。这是因为 $f \( bold(w) \, bold(lambda) \)$ 关于 $bold(lambda)$ 是仿射的。
] <diff_opt:exm:conjugate_danskin>
另一个应用是鞍点优化。

#thmbox("例", "11.3")[
#strong[鞍点问题]#h(0.5em) 考虑鞍点问题 $min_(bold(lambda) in Lambda) max_(bold(w) in cal(W)) f \( bold(w) \, bold(lambda) \)$。 如果关于 $bold(lambda)$ 求最小化很困难，但关于 $bold(w)$ 求最大化很容易，我们可以把该问题改写为 $min_(bold(lambda) in Lambda) h \( bold(lambda) \)$， 其中 $h \( bold(lambda) \) colon.eq max_(bold(w) in cal(W)) f \( bold(w) \, bold(lambda) \)$， 并利用 $nabla h \( bold(lambda) \)$ 关于 $bold(lambda)$ 执行 （投影）梯度下降。
]
=== Rockafellar 定理
<rockafellar-定理>
一个相关的定理 @rockafellar_2009[定理 10.31] 可以在对 $f$ 的不同假设下得到证明。

#thmbox("定理", "11.3")[
#strong[Rockafellar 包络定理]#h(0.5em) 设 $f : cal(W) times Lambda arrow.r bb(R)$，且 $cal(W)$ 为紧凸集。 令 $ h \( bold(lambda) \) colon.eq max_(bold(w) in cal(W)) f \( bold(w) \, bold(lambda) \) $ 以及 $ bold(w)^star.op \( bold(lambda) \) colon.eq "arg max"_(bold(w) in cal(W)) f \( bold(w) \, bold(lambda) \) . $ 如果 $f$ 对所有 $bold(w) in cal(W)$ 关于 $bold(lambda)$ 连续可微，$nabla_1 f$ 连续，且 最大值点 $bold(w)^star.op \( bold(lambda) \)$ 唯一， 则函数 $h$ 可微，其梯度为 $ nabla h \( bold(lambda) \) = nabla_2 f \( bold(w)^star.op \( bold(lambda) \) \, bold(lambda) \) . $
] <imp_diff:thm:envelope>
与 Bertsekas 定理相比，Rockafellar 定理不要求 $f$ 关于 $bold(w)$ 是凹的，但它对 $f$ 的可微性要求更强的假设。

=== Danskin 定理
<imp_diff:sec:danskin>
最后，我们陈述 Danskin 的原始定理 @danskin1966theory。

#thmbox("定理", "11.4")[
#strong[Danskin 定理]#h(0.5em) 设 $cal(W)$ 为紧拓扑空间。设 $f : cal(W) times Lambda arrow.r bb(R)$ 连续，且关于 $bold(lambda) in Lambda$ 连续可微。 设值函数与最大化点集合定义为 $ h \( bold(lambda) \) colon.eq max_(bold(w) in cal(W)) f \( bold(w) \, bold(lambda) \) quad upright("以及") quad cal(W)^star.op \( bold(lambda) \) colon.eq "arg max"_(bold(w) in cal(W)) f \( bold(w) \, bold(lambda) \) . $ 那么，$h$ 在 $bold(lambda) in Lambda$ 处沿方向 $bold(d) in Lambda$ 的方向导数， 记作 $h' \( bold(lambda) \; bold(d) \)$，存在且由下式给出： $ h' \( bold(lambda) \; bold(d) \) = max_(bold(w) in cal(W)^star.op \( bold(lambda) \)) chevron.l nabla_2 f \( bold(w) \, bold(lambda) \) \, bold(d) chevron.r . $
] <thm:danskin_original>
我们在 #link(<tab:danskin_comparison>)[表 11.1] 中总结了各包络定理及其假设。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#text(size: 9.5pt)[*表 11.1* #h(0.4em) 不同包络定理的比较。]]
#v(0.4em)
#align(center)[#align(center)[#table(
    columns: 5,
    align: (left,center,center,center,center,),
    table.header([定理], [$bold(w)^star.op$ 唯一？], [关于 $bold(w)$ 凹？], [关于 $bold(w)$ 光滑？], [结果],),
    table.hline(),
    [Danskin], [否], [否], [否], [方向导数],
    [Bertsekas], [是], [是], [否], [梯度],
    [Rockafellar], [是], [否], [是], [梯度],
  )]]
] <tab:danskin_comparison>

== 隐函数定理
<imp_diff:sec:ift>
=== 一元函数
<一元函数>
隐函数定理（implicit function theorem，IFT）给出了形如 $F \( w \, lambda \) = 0$ 的隐式关系 在何种条件下可以局部地改写为函数 $w = w^star.op \( lambda \)$，并提供了一种计算其 关于 $lambda$ 的导数的方法。

#thmbox("定理", "11.5")[
#strong[隐函数定理，一元情形]#h(0.5em) 设 \
$F : bb(R) times bb(R) arrow.r bb(R)$。 假设 $F \( w \, lambda \)$ 在 $\( w_0 \, lambda_0 \)$ 的邻域 $cal(U)$ 内连续可微，且 $F \( w_0 \, lambda_0 \) = 0$， $partial_1 F \( w_0 \, lambda_0 \) eq.not 0$。 那么存在 $\( w_0 \, lambda_0 \)$ 的邻域 $cal(V) subset.eq cal(U)$，在该邻域内存在函数 $w^star.op \( lambda \)$，使得

- $w^star.op \( lambda_0 \) = w_0$，

- 对邻域 $cal(V)$ 内的所有 $lambda$，都有 $F \( w^star.op \( lambda \) \, lambda \) = 0$，

- $partial w^star.op \( lambda \) = - frac(partial_2 F \( w^star.op \( lambda \) \, lambda \), partial_1 F \( w^star.op \( lambda \) \, lambda \))$。
]
我们把证明推迟到多元情形，先从一个应用该定理的经典例子开始。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/diff_thru_opt/fig/ift_circle.pdf", width: 50%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 11.3* #h(0.4em) 圆的方程 $F \( x \, y \) colon.eq x^2 + y^2 - 1 = 0$ 不是从 $y in \[ - 1 \, 1 \]$ 到 $x in \[ - 1 \, 1 \]$ 的函数，因为总有两个可能的 $x$ 值： $x = sqrt(1 - y^2)$ 或 $x = - sqrt(1 - y^2)$。 然而，在某个点 $\( x_0 \, y_0 \)$ 的局部邻域内，例如满足 $x_0 > 0$ 且 $y_0 > 0$（右上 象限）的点，函数 $x = x^star.op \( y \) = sqrt(1 - y^2)$ 是良定义的。 隐函数定理给出了这类函数局部存在的条件，并提供了一种计算其导数的方法。]]
] <imp_diff:fig:ift_circle>

#thmbox("例", "11.4")[
#strong[单位圆的方程]#h(0.5em) 为清晰起见，我们使用 $w equiv x$ 和 $lambda equiv y$。 设 $F \( x \, y \) colon.eq x^2 + y^2 - 1$。一般而言，我们无法把单位圆方程 $F \( x \, y \) = 0$ 改写为从 $y$ 到 $x$ 的函数，因为对每个 $y in \[ - 1 \, 1 \]$，总有两个可能的 $x$ 值，即 $x = sqrt(1 - y^2)$ 或 $x = - sqrt(1 - y^2)$。 然而，在某个点 $\( x_0 \, y_0 \)$ 的局部邻域内，例如满足 $x_0 > 0$ 且 $y_0 > 0$（右上 象限）的点，函数 $x = x^star.op \( y \) = sqrt(1 - y^2)$ 是良定义的。 利用 $partial_1 F \( x \, y \) = 2 x$ 和 $partial_2 F \( x \, y \) = 2 y$， 我们得到 $partial x^star.op \( y \) = - frac(partial_2 F \( x^star.op \( y \) \, y \), partial_1 F \( x^star.op \( y \) \, y \)) = - frac(2 y, 2 x^star.op \( y \)) = - y / sqrt(1 - y^2)$ （在该邻域内，即此处的右上象限）。 这与我们对 $sqrt(1 - y^2)$ 使用链式法则得到的导数表达式确实相同，并且在 $y in \[ 0 \, 1 \)$ 上是良定义的。
]
在上面这个简单的例子中，我们可以很容易地在给定邻域内推导出联系 $y$ 与 $x$ 的显式函数，但情况并非总是如此。 IFT 给出了保证此类函数#strong[存在]的条件，以及对其#strong[求微分]的方法，但并没有给出#strong[构造]此类函数的方法。事实上，求满足 $F \( w^star.op \( lambda \) \, lambda \) = 0$ 的 $w^star.op \( lambda \)$ 通常需要借助求根算法、优化 算法、非线性方程组求解器等。

#thmbox("例", "11.5")[
#strong[多项式]#h(0.5em) 设 $F \( w \, lambda \) = w^5 + w^3 + w - lambda$。 根据 Abel-Ruffini 定理~@tignol2015galois，五次多项式（次数为 $5$ 的多项式）不存在根式解，必须 诉诸数值求根。 此外，奇数次多项式必有实根。而且，$partial_1 F \( w \, lambda \) = 5 w^4 + 3 w^2 + 1$ 严格为正。因此，由介值 定理，必然只存在唯一的根 $w^star.op \( lambda \)$ 使得 $F \( w^star.op \( lambda \) \, lambda \) = 0$。例如，这一唯一根可以通过 二分法求得。利用 IFT，其导数为 $partial w^star.op \( lambda \) = \( 5 w^star.op \( lambda \)^4 + 3 w^star.op \( lambda \)^2 + 1 \)^(- 1)$。
]
虽然当 IFT 的假设在某点的邻域内成立时，隐函数在该点可微，但反之不成立： IFT 假设的失效并不一定意味着隐函数不可微，如下例所示。

#thmbox("例", "11.6")[
#strong[IFT 条件并非可微性的必要条件]#h(0.5em) 考虑 $F \( w \, lambda \) = \( w - lambda \)^2$。 显然，如果我们定义 $w^star.op \( lambda \) = lambda$（恒等函数），则有 $F \( w^star.op \( lambda \) \, lambda \) = 0$。 它显然对所有 $lambda$ 都可微，然而 IFT 的假设不成立，因为我们有 $partial_1 F \( w \, lambda \) = 2 \( w - lambda \)$，从而 $partial_1 F \( 0 \, 0 \) = 0$。
]
=== 多元函数
<多元函数>
现在我们在一般的多元情形下介绍隐函数定理（IFT）。 非正式地说，若 $F \( bold(w)^star.op \( bold(lambda) \) \, bold(lambda) \) = upright(bold(0))$， 则由链式法则可得 $ partial_1 F \( bold(w)^star.op \( bold(lambda) \) \, bold(lambda) \) partial bold(w)^star.op \( bold(lambda) \) + partial_2 F \( bold(w)^star.op \( bold(lambda) \) \, bold(lambda) \) = upright(bold(0)) \, $ 也就是说，雅可比 $partial bold(w)^star.op \( bold(lambda) \)$（假设其存在）满足 $ - partial_1 F \( bold(w)^star.op \( bold(lambda) \) \, bold(lambda) \) partial bold(w)^star.op \( bold(lambda) \) = partial_2 F \( bold(w)^star.op \( bold(lambda) \) \, bold(lambda) \) . $ 隐函数定理给出了 $partial bold(w)^star.op \( bold(lambda) \)$ 存在的条件。

#thmbox("定理", "11.6")[
#strong[隐函数定理，多元情形]#h(0.5em) 设 $F : cal(W) times Lambda arrow.r cal(W)$。 假设 $F \( bold(w) \, bold(lambda) \)$ 在 $\( bold(w)_0 \, bold(lambda)_0 \)$ 的某个邻域内是连续可微的函数，且 $F \( bold(w)_0 \, bold(lambda)_0 \) = upright(bold(0))$， 并且 $partial_1 F \( bold(w)_0 \, bold(lambda)_0 \)$ 可逆，即 其行列式非零。 那么存在 $bold(lambda)_0$ 的一个邻域，在该邻域内存在函数 $bold(w)^star.op \( bold(lambda) \)$，使得

- $bold(w)^star.op \( bold(lambda)_0 \) = bold(w)_0$，

- 对该邻域内的所有 $bold(lambda)$，都有 $F \( bold(w)^star.op \( bold(lambda) \) \, bold(lambda) \) = upright(bold(0))$，

- $- partial_1 F \( bold(w)^star.op \( bold(lambda) \) \, bold(lambda) \) partial bold(w)^star.op \( bold(lambda) \) = partial_2 F \( bold(w)^star.op \( bold(lambda) \) \, bold(lambda) \)$

  $arrow.l.r.double partial bold(w)^star.op \( bold(lambda) \) = - partial_1 F \( bold(w)^star.op \( bold(lambda) \) \, bold(lambda) \)^(- 1) partial_2 F \( bold(w)^star.op \( bold(lambda) \) \, bold(lambda) \) .$
] <implicit:thm:imp_diff>
#box(width: 0pt)[] <implicit:thm:ift_multivariate>
我们从一个简单的无约束优化算法开始。

#thmbox("例", "11.7")[
#strong[无约束优化]#h(0.5em) 假设我们想对 $bold(w)^star.op \( bold(lambda) \) = "arg min"_(bold(w) in bb(R)^P) f \( bold(w) \, bold(lambda) \)$ 求微分，其中 $f$ 关于 $bold(w)$ 严格凸，这保证了解的唯一性。 由驻点条件可知，若定义 $F \( bold(w) \, bold(lambda) \) colon.eq nabla_1 f \( bold(w) \, bold(lambda) \)$， 则 $bold(w)^star.op \( bold(lambda) \)$ 被唯一刻画为 $F$ 在第一个变量上的根，即 $F \( bold(w)^star.op \( bold(lambda) \) \, bold(lambda) \) = upright(bold(0))$。 我们有 $partial_1 F \( bold(w) \, bold(lambda) \) = nabla_1^2 f \( bold(w) \, bold(lambda) \)$，即 $f$ 关于 $bold(w)$ 的海森矩阵， 以及 $partial_2 F \( bold(w) \, bold(lambda) \) = partial_2 nabla_1 f \( bold(w) \, bold(lambda) \)$， 即 $f$ 关于 $bold(w)$ 和 $bold(lambda)$ 的交叉导数。 因此，假设海森矩阵在 $\( bold(w)^star.op \( bold(lambda) \) \, bold(lambda) \)$ 处良定义且可逆， 我们就可以利用隐函数定理对 $bold(w)^star.op \( bold(lambda) \)$ 求微分，得到 $partial bold(w)^star.op \( bold(lambda) \) = - \( nabla_1^2 f \( bold(w)^star.op \( bold(lambda) \) \, bold(lambda) \) \)^(- 1) partial_2 nabla_1 f \( bold(w)^star.op \( bold(lambda) \) \, bold(lambda) \)$。
]
接下来，我们通过在优化问题中允许约束来推广前一个例子。

#thmbox("例", "11.8")[
#strong[约束优化]#h(0.5em) 现在，假设我们想对 $bold(w)^star.op \( bold(lambda) \) = "arg min"_(bold(w) in cal(C)) f \( bold(w) \, bold(lambda) \)$ 求微分，其中 $f$ 关于 $bold(w)$ 严格凸，且 $cal(C) subset.eq cal(W)$ 是一个 凸集。解由不动点方程刻画： $bold(w)^star.op \( bold(lambda) \) = P_(cal(C)) \( bold(w)^star.op \( bold(lambda) \) - eta nabla_1 f \( bold(w)^star.op \( bold(lambda) \) \, bold(lambda) \) \)$，对任意 $eta > 0$，其中 $P \( bold(y) \) colon.eq "arg min"_(bold(x) in cal(C)) parallel bold(x) - bold(y) parallel_2^2$ 是 $bold(y)$ 到 $cal(C)$ 的欧几里得投影。因此，$bold(w)^star.op \( bold(lambda) \)$ 是 $F \( bold(w) \, bold(lambda) \) = bold(w) - P_(cal(C)) \( bold(w) - eta nabla_1 f \( bold(w) \, bold(lambda) \) \)$ 的根（见 #link(<chap:optim>)[第 17 章]）。 在定理条件成立的前提下，我们可以利用隐函数定理对 $bold(w)^star.op \( bold(lambda) \)$ 求微分。注意，$partial_1 F \( bold(w) \, bold(lambda) \)$ 需要雅可比 $partial P_(cal(C)) \( bold(y) \)$ 的表达式。幸运的是， 对许多集合 $cal(C)$ 而言，$P_(cal(C)) \( bold(y) \)$ 及其雅可比都易于计算 @blondel_implicit_diff。
]
=== 隐函数的 JVP 与 VJP
<隐函数的-jvp-与-vjp>
为了将隐函数 $bold(w)^star.op \( bold(lambda) \)$ 集成到自动微分框架中， 我们需要能够计算其 JVP 或 VJP。这正是下述命题的目的。

#thmbox("命题", "11.1")[
#strong[隐函数的 JVP 与 VJP]#h(0.5em) 设 $bold(w)^star.op : Lambda arrow.r cal(W)$ 是一个隐式定义的函数，它是 $F \( bold(w)^star.op \( bold(lambda) \) \, bold(lambda) \) = upright(bold(0))$ 的解，其中 $F : cal(W) times Lambda arrow.r cal(W)$ 为某个函数。 定义 $ A & colon.eq - partial_1 F \( bold(w)^star.op \( bold(lambda) \) \, bold(lambda) \)\
B & colon.eq partial_2 F \( bold(w)^star.op \( bold(lambda) \) \, bold(lambda) \) . $ 假设隐函数定理的条件成立。 在输入方向 $bold(v) in Lambda$ 上的 JVP $bold(t) colon.eq partial bold(w)^star.op \( bold(lambda) \) bold(v)$ 通过求解线性方程组 $ A bold(t) = B bold(v) . $ 得到。在输出方向 $bold(u) in cal(W)$ 上的 VJP $partial bold(w)^star.op \( bold(lambda) \)^(*) bold(u)$ 通过求解线性方程组 $ A^(*) bold(r) = bold(u) . $ 得到。利用解 $bold(r)$，我们得到 $ partial bold(w)^star.op \( bold(lambda) \)^(*) bold(u) = partial bold(w)^star.op \( bold(lambda) \)^(*) A^(*) bold(r) = B^(*) bold(r) . $
] <imp_diff:prop:jvp_vjp_implicit_function>
注意，在上述线性方程组中， 我们可以将 $A$ 和 $B$ 作为线性映射（即 $F$ 的 JVP）来访问。 它们的伴随 $A^(*)$ 和 $B^(*)$ 对应于 $F$ 的 VJP。 因此，我们可以使用 #link(<higher:sec:ihvp>)[第 9.4 节] 中详述的#strong[无矩阵]求解器来求解这些方程组。例如， 当 $A$ 对称半正定时，我们可以使用共轭梯度法 @conjugate_gradient。当 $A$ 不是对称正定时， 我们可以使用 GMRES @saad_1986 或 BiCGSTAB @Vorst1992-bicgstab。

=== 隐函数定理的证明
<隐函数定理的证明>
我们利用 #link(<implicit:thm:inv_diff>)[定理 11.7] 中介绍的反函数定理来证明该定理。定义 $ f \( bold(lambda) \, bold(w) \) = \( bold(lambda) \, F \( bold(w) \, bold(lambda) \) \) $ 它是从 $bb(R)^Q times bb(R)^P$ 到 $bb(R)^Q times bb(R)^P$ 的映射。$f$ 的雅可比为 $ bold(partial) f \( bold(lambda) \, bold(w) \) = mat(delim: "(", "I", 0; bold(partial)_2 F \( bold(w) \, bold(lambda) \), bold(partial)_1 F \( bold(w) \, bold(lambda) \)) . $ 因此在 $bold(w)_0 \, bold(lambda)_0$ 处，我们有 $det \( bold(partial) f \( bold(lambda)_0 \, bold(w)_0 \) \) = det \( "I" \) det \( bold(partial)_1 F \( bold(w)_0 \, bold(lambda)_0 \) \) eq.not 0$，因为我们假设了 $partial_1 F \( bold(w)_0 \, bold(lambda)_0 \)$ 可逆。由反函数定理， 函数 $f$ 在 $f \( bold(lambda)_0 \, bold(w)_0 \) = \( bold(lambda)_0 \, upright(bold(0)) \)$ 的某个邻域 $N$ 内可逆。特别地， 它在 $N inter { \( bold(lambda) \, upright(bold(0)) \) \, bold(lambda) in bb(R)^Q }$ 上可逆。于是，在 $bold(lambda)_0$ 的某个邻域内，隐式方程的解为 $\( bold(lambda) \, bold(w)^(*) \( bold(lambda) \) \) = f^(- 1) \( bold(lambda) \, upright(bold(0)) \)$。由反函数定理， $f^(- 1)$ 是连续可微的逆映射，因此 $bold(w)^(*) \( bold(lambda) \)$ 也是连续可微的。 导数 $partial bold(w)^(*) \( bold(lambda) \)$ 可由逆映射的微分得到： $ mat(delim: "(", tilde.op, tilde.op; partial bold(w)^(*) \( bold(lambda) \), tilde.op) = partial f^(- 1) \( bold(lambda) \, upright(bold(0)) \) \, $ 并且由反函数定理，我们有 $ partial f^(- 1) \( bold(lambda) \, upright(bold(0)) \) = \( partial f \( bold(lambda) \, bold(w)^(*) \( bold(lambda) \) \) \)^(- 1) . $ 利用分块矩阵求逆公式，我们因此得到 $ mat(delim: "(", bold(A), bold(B); bold(C), bold(D))^(- 1) = mat(delim: "(", tilde.op, tilde.op; - \( bold(D) - bold(C) bold(A)^(- 1) bold(B) \)^(- 1) bold(C) bold(A)^(- 1), tilde.op) \, $ 由此便得到所声称的表达式。虽然我们用雅可比和矩阵来表述证明， 但该结果对相应的线性算子、JVP、VJP 及其逆自然同样成立。

== 伴随状态法
<imp_diff:sec:adjoint_method>
=== 对非线性方程求微分
<对非线性方程求微分>
我们在本节中介绍伴随状态法（a.k.a.~伴随方法、伴随变量法、伴随灵敏度方法）。 该方法可用于计算一个显式函数与一个#strong[隐函数]的复合的梯度，其中隐函数通过一个#strong[等式约束]（例如一个#strong[非线性方程]）定义。 该方法可追溯至 #cite(<cea_1986>, form: "prose")。

假设变量 $bold(s) in cal(S)$（在最优控制中对应于一个#strong[状态]）在给定某些参数 $bold(w) in cal(W)$ 时通过（可能非线性的）方程 $c \( bold(s) \, bold(w) \) = upright(bold(0))$ 隐式定义，其中 $c : cal(S) times cal(W) arrow.r cal(S)$。 假设 $bold(s)$ 对所有 $bold(w) in cal(W)$ 都是#strong[唯一]确定的，这就定义了一个从 $cal(W)$ 到 $cal(S)$ 的#strong[隐函数] $bold(s)^star.op \( bold(w) \)$，满足 $c \( bold(s)^star.op \( bold(w) \) \, bold(w) \) = upright(bold(0))$。 给定目标函数 $L : cal(S) times cal(W) arrow.r bb(R)$， 伴随状态法的目标就是计算 $ L \( bold(w) \) colon.eq L \( bold(s)^star.op \( bold(w) \) \, bold(w) \) $ 的梯度。然而，这并非易事，因为 $bold(s)^star.op \( bold(w) \)$ 是一个隐函数。 例如，这可用于把#strong[带等式约束的]问题 $ min_(bold(w) in cal(W)) L \( bold(s) \, bold(w) \) quad upright("s.t.") quad c \( bold(s) \, bold(w) \) = upright(bold(0)) . $ 转化为#strong[无约束]问题 $ min_(bold(w) in cal(W)) L \( bold(s)^star.op \( bold(w) \) \, bold(w) \) . $ 有了 $nabla L \( bold(w) \)$，我们就可以用梯度下降求解该问题。

#thmbox("命题", "11.2")[
#strong[伴随状态法]#h(0.5em) 设 $c : cal(S) times cal(W) arrow.r cal(S)$ 为定义形如 $c \( bold(s) \, bold(w) \)$ 的约束的映射。假设对每个 $bold(w) in cal(W)$，都存在唯一的 $bold(s)^star.op \( bold(w) \)$ 满足 $c \( bold(s)^star.op \( bold(w) \) \, bold(w) \) = upright(bold(0))$，且 $bold(s)^star.op \( bold(w) \)$ 是可微的。对于某个可微函数 $L : cal(S) times cal(W) arrow.r bb(R)$， $ L \( bold(w) \) colon.eq L \( bold(s)^star.op \( bold(w) \) \, bold(w) \) \, $ 的梯度为 $ nabla L \( bold(w) \) = nabla_2 L \( bold(s)^star.op \( bold(w) \) \, bold(w) \) + partial_2 c \( bold(s)^star.op \( bold(w) \) \, bold(w) \)^(*) bold(r)^star.op \( bold(w) \) \, $ 其中 $bold(r)^star.op \( bold(w) \)$ 是线性方程组 $ partial_1 c \( bold(s)^star.op \( bold(w) \) \, bold(w) \)^(*) bold(r) = - nabla_1 L \( bold(s)^star.op \( bold(w) \) \, bold(w) \) $ 的解。
]
如下方证明所示，$bold(r)^star.op \( bold(w) \)$ 对应于一个#strong[拉格朗日乘子]。该线性方程组可以用无矩阵求解器求解。

=== 与包络定理的关系
<与包络定理的关系>
由于对任意 $bold(w) in cal(W)$，$bold(s)$ 都由 $c \( bold(s) \, bold(w) \) = upright(bold(0))$ 唯一确定，我们也可以把 $L \( bold(w) \)$ 改写为平凡的极小化或极大化， $ L \( bold(w) \) & = min_(bold(s) in cal(S)) L \( bold(s) \, bold(w) \) quad upright("s.t.") quad c \( bold(s) \, bold(w) \) = upright(bold(0))\
 & = max_(bold(s) in cal(S)) L \( bold(s) \, bold(w) \) quad upright("s.t.") quad c \( bold(s) \, bold(w) \) = upright(bold(0)) . $ 因此，伴随状态法可以看作是一个用于计算 $nabla L \( bold(w) \)$ 的包络定理，适用于 $bold(w)$ #strong[同时]出现在目标函数和#strong[等式约束]中的情形。

=== 使用拉格朗日乘子法的证明
<implicit:sec:proof_adjoint_lagrange>
经典地，伴随状态法是利用拉格朗日乘子法推导出来的。 让我们引入与 $L$ 和 $c$ 相关联的#strong[拉格朗日函数]， $ cal(L) \( bold(s) \, bold(w) \, bold(r) \) colon.eq L \( bold(s) \, bold(w) \) + chevron.l bold(r) \, c \( bold(s) \, bold(w) \) chevron.r \, $ 其中 $bold(r) in cal(S)$ 是与等式约束 $c \( bold(s) \, bold(w) \) = upright(bold(0))$ 相关联的#strong[拉格朗日乘子]。在最优控制文献中， $bold(r)$ 通常被称为#strong[伴随变量]或#strong[伴随状态]。 拉格朗日函数的梯度为 $ nabla_(bold(s)) cal(L) \( bold(s) \, bold(w) \, bold(r) \) & = nabla_1 L \( bold(s) \, bold(w) \) + partial_1 c \( bold(s) \, bold(w) \)^(*) bold(r)\
nabla_(bold(w)) cal(L) \( bold(s) \, bold(w) \, bold(r) \) & = nabla_2 L \( bold(s) \, bold(w) \) + partial_2 c \( bold(s) \, bold(w) \)^(*) bold(r)\
nabla_(bold(r)) cal(L) \( bold(s) \, bold(w) \, bold(r) \) & = c \( bold(s) \, bold(w) \) \, $ 其中 $partial_i c \( bold(s) \, bold(w) \)^(*)$ 是#strong[伴随算子]。 令 $nabla_(bold(r)) cal(L) \( bold(s) \, bold(w) \, bold(r) \)$ 为零即得到约束 $c \( bold(s) \, bold(w) \) = upright(bold(0))$。 令 $nabla_(bold(s)) cal(L) \( bold(s) \, bold(w) \, bold(r) \)$ 为零即得到所谓的#strong[伴随状态方程] $ partial_1 c \( bold(s) \, bold(w) \)^(*) bold(r) = - nabla_1 L \( bold(s) \, bold(w) \) . $ 在 $bold(s) = bold(s)^star.op \( bold(w) \)$ 处关于 $bold(r)$ 求解该线性方程组，即得到伴随变量 $bold(r)^star.op \( bold(w) \)$。于是我们得到 $ nabla L \( bold(w) \) & = nabla_2 cal(L) \( bold(s)^star.op \( bold(w) \) \, bold(w) \, bold(r)^star.op \( bold(w) \) \)\
 & = nabla_2 L \( bold(s)^star.op \( bold(w) \) \, bold(w) \) + partial_2 c \( bold(s)^star.op \( bold(w) \) \, bold(w) \)^(*) bold(r)^star.op \( bold(w) \) \, $ 证明完毕。

=== 使用隐函数定理的证明
<implicit:sec:proof_adjoint_ift>
借助隐函数定理（#link(<imp_diff:sec:ift>)[第 11.3 节]），可以得到一个更直接的证明。 利用链式法则，我们得到 $ nabla L \( bold(w) \) = nabla_2 L \( bold(s)^star.op \( bold(w) \) \, bold(w) \) + partial bold(s)^star.op \( bold(w) \)^(*) nabla_1 L \( bold(s)^star.op \( bold(w) \) \, bold(w) \) \, $ 其中 $partial bold(s)^star.op \( bold(w) \)^(*)$ 是 $bold(s)^star.op$ 的向量-雅可比积（VJP）， 是一个从 $cal(S)$ 到 $cal(W)$ 的线性映射。

在计算上，主要的困难在于把 $partial bold(s)^star.op \( bold(w) \)^(*)$ 作用到向量 $bold(u) = nabla_1 L \( bold(s)^star.op \( bold(w) \) \, bold(w) \) in cal(S)$ 上。 对隐函数 $c \( bold(s)^star.op \( bold(w) \) \, bold(w) \) = upright(bold(0))$ 使用隐函数定理（#link(<imp_diff:sec:ift>)[第 11.3 节]）， 并结合 #link(<imp_diff:prop:jvp_vjp_implicit_function>)[命题 11.1]， 我们得到线性方程组 $A^(*) bold(r) = bold(u)$， 其中 $A^(*) colon.eq partial_1 c \( bold(s)^star.op \( bold(w) \) \, bold(w) \)^(*)$ 是一个从 $cal(S)$ 到 $cal(S)$ 的线性映射。解出 $bold(r)$ 后， 我们得到 $partial bold(s)^star.op \( bold(w) \)^(*) bold(u) = B^(*) bold(r)$， 其中 $B^(*) colon.eq partial_2 c \( bold(s)^star.op \( bold(w) \) \, bold(w) \)^(*)$ 是一个从 $cal(S)$ 到 $cal(W)$ 的线性映射。 把所有结果合在一起，我们得到 $ nabla L \( bold(w) \) = nabla_2 L \( bold(s)^star.op \( bold(w) \) \, bold(w) \) + partial_2 c \( bold(s)^star.op \( bold(w) \) \, bold(w) \)^(*) bold(r) . $

=== 作为带回代伴随方法的反向模式
<作为带回代伴随方法的反向模式>
在本节中，我们从伴随状态法的视角重新审视反向模式自动微分。为清晰起见，我们将论述聚焦于输入为 $bold(x) in cal(X)$、网络权重为 $bold(w) = \( bold(w)_1 \, dots.h \, bold(w)_k \) in cal(W)_1 times dots.h times cal(W)_K$ 的前馈网络，其定义为

#eqblock("(11.2)", $ bold(s)_0 & colon.eq bold(x) in cal(X)\
bold(s)_1 & colon.eq f_1 \( bold(s)_0 \, bold(w)_1 \) in cal(S)_1\
 & quad dots.v\
bold(s)_K & colon.eq f_K \( bold(s)_(K - 1) \, bold(w)_K \) in cal(S)_K\
f \( bold(w) \) & colon.eq bold(s)_K . $) <auto_diff:eq:feedforward_autodiff_viewpoints>

这里我们关注关于参数 $bold(w)$ 的梯度，因此采用记号 $f \( bold(w) \)$。我们可以利用伴随状态法 来重新导出反向模式自动微分，并在此过程中证明其#strong[正确性]。 虽然为简单起见我们聚焦于前馈网络，但我们的论述可以推广到计算图。

#heading(level: 4, numbering: none)[前馈网络作为非线性方程的解]
<前馈网络作为非线性方程的解>
虽然我们把中间计算的集合 $bold(s) = \( bold(s)_1 \, dots.h \, bold(s)_K \) in cal(S)_1 times dots.h times cal(S)_K$ 定义为一系列运算，但它们也可以被定义为 #strong[非线性方程] $c \( bold(s) \, bold(w) \) = upright(bold(0))$ 的唯一解， 其中 $ c \( bold(s) \, bold(w) \) colon.eq vec(bold(s)_1 - f_1 \( bold(x) \, bold(w)_1 \), bold(s)_2 - f_2 \( bold(s)_1 \, bold(w)_2 \), dots.v, bold(s)_K - f_K \( bold(s)_(K - 1) \, bold(w)_K \)) . $ 这定义了一个#strong[隐函数] $bold(s)^star.op \( bold(w) \) = \( bold(s)_1^star.op \( bold(w) \) \, dots.h \, bold(s)_K^star.op \( bold(w) \) \)$， 即该非线性系统的解，它由~#link(<auto_diff:eq:feedforward_autodiff_viewpoints>)[式 (11.2)] 中定义的变量 $bold(s)_1 \, dots.h \, bold(s)_K$ 给出。前馈网络的输出即为 $f \( bold(w) \) = bold(s)_K^star.op \( bold(w) \)$。

在机器学习中，最后一层 $bold(s)_K^star.op \( bold(w) \)$ 通常被输入一个损失 $ell$，从而定义 $ L \( bold(w) \) colon.eq ell \( bold(s)_K^star.op \( bold(w) \) \; bold(y) \) . $ 注意，另一种写法是把 $L \( bold(w) \)$ 写成 $ L \( bold(w) \) = min_(bold(s) in cal(S)) ell \( bold(s) \; bold(y) \) quad upright("s.t.") quad c \( bold(s) \, bold(w) \) = upright(bold(0)) . $

更一般地，如果我们只想计算 $bold(s)_K^star.op \( bold(w) \)$ 在某个方向 $bold(u)_K in cal(S)_K$ 上的 VJP，我们可以定义标量值函数 $ L \( bold(w) \) colon.eq ell \( bold(s)_K^star.op \( bold(w) \) \; bold(u)_K \) colon.eq chevron.l bold(s)_K^star.op \( bold(w) \) \, bold(u)_K chevron.r $ 使得 $ partial f \( bold(w) \)^(*) bold(u)_K = nabla L \( bold(w) \) . $ 设 $bold(u) in cal(S)_1 times dots.h times cal(S)_(K - 1) times cal(S)_K$ 为 $bold(u) colon.eq \( upright(bold(0)) \, dots.h \, upright(bold(0)) \, nabla_1 ell \( f \( bold(w) \) \; bold(y) \) \)$ （损失 $ell$ 的梯度情形） 或 $bold(u) colon.eq \( upright(bold(0)) \, dots.h \, upright(bold(0)) \, bold(u)_K \)$ （$f$ 在方向 $bold(u)_K$ 上的 VJP 情形）。 利用伴随状态法，我们知道该目标函数的梯度可由 $ nabla L \( bold(w) \) = partial_2 c \( bold(s) \( bold(w) \) \, bold(w) \)^(*) bold(r)^star.op \( bold(w) \) \, $ 得到，其中 $bold(r)^star.op \( bold(w) \)$ 是线性系统 $ partial_1 c \( bold(s) \( bold(w) \) \, bold(w) \)^(*) bold(r) = - bold(u) . $ 的解。

#heading(level: 4, numbering: none)[用回代法求解线性系统]
<用回代法求解线性系统>
约束函数 $c$ 在 $bold(s)^star.op \( bold(w) \)$ 处的 JVP，以矩阵形式表示，是一个#strong[块下三角矩阵] $ bold(partial)_1 c \( bold(s)^star.op \( bold(w) \) \, bold(w) \) = mat(delim: "(", "I", 0, dots.h, dots.h, 0; - A_1, "I", dots.down, , dots.v; 0, - A_2, "I", dots.down, dots.v; dots.v, dots.down, dots.down, dots.down, 0; 0, dots.h, 0, - A_K, "I") \, $ 其中 $A_k colon.eq bold(partial)_1 f_k \( bold(s)_(k - 1) \, bold(w)_k \)$。 关键在于，JVP 的三角结构源于每个中间激活只依赖于过去的中间激活这一事实。因此，对应于雅可比矩阵各行的约束，不可能在对角线之外引入非零值。VJP 则是一个#strong[块上三角矩阵] $ bold(partial)_1 c \( bold(s)^star.op \( bold(w) \) \, bold(w) \)^(*) = mat(delim: "(", "I", - A_1^(*), 0, dots.h, 0; 0, "I", - A_2^(*), dots.down, dots.v; dots.v, dots.down, "I", dots.down, 0; dots.v, , dots.down, dots.down, - A_K^(*); 0, dots.h, dots.h, 0, "I") . $ 于是，像 $partial_1 c \( bold(s) \( bold(w) \) \, bold(w) \)^(*) bold(r) = bold(u)$ 这样的上三角系统可以通过#strong[回代法]高效求解。从最后一个伴随状态 $bold(r)_K = bold(u)$ 出发，我们可以由在 $k + 1$ 处计算得到的伴随状态计算每个伴随状态 $bold(r)_k$。也就是说，对于 $k in \( K - 1 \, dots.h \, 1 \)$，我们有 $ bold(r)_k - A_(k + 1)^(*) bold(r)_(k + 1) = upright(bold(0)) arrow.l.r.double bold(r)_k = partial f_(k + 1) \( bold(s)_k \, bold(w)_(k + 1) \)^(*) bold(r)_(k + 1) . $ 关于参数的 VJP 则由 $ partial_2 c \( bold(s) \( bold(w) \) \, bold(w) \)^(*) bold(r) = vec(partial_2 f_1 \( bold(x) \, bold(w)_1 \)^(*) bold(r)_1, partial_2 f_2 \( bold(s)_1 \( bold(w) \) \, bold(w)_2 \)^(*) bold(r)_2, dots.v, partial_2 f_K \( bold(s)_(K - 1) \( bold(w) \) \, bold(w)_K \)^(*) bold(r)_K) \, $ 得到，从而重新得到了反向模式自动微分。

对于参数分离的网络 $bold(w) = \( bold(w)_1 \, dots.h \, bold(w)_K \)$，反向传播的拉格朗日函数视角是众所周知的； 例如参见 #cite(<lecun_1988_lagrangian>, form: "prose") 或 #cite(<mates_of_costate>, form: "prose")。 对于参数共享的网络 $bold(w)$，通过时间反向传播 @werbos_1990 的拉格朗日函数视角例如在 #cite(<franceschi_2017>, form: "prose") 中有讨论。 我们的阐述使用伴随状态法， 它本身既可以用拉格朗日乘子法 （#link(<implicit:sec:proof_adjoint_lagrange>)[第 11.4.3 小节]）证明，也可以用 隐函数定理（#link(<implicit:sec:proof_adjoint_ift>)[第 11.4.4 小节]）证明， 并结合回代法求解该 上三角线性系统。 以往的工作通常会对 $bold(w)$ 求最小化，但我们并不需要这样做，因为梯度不一定用于优化。 我们的阐述还支持计算任意向量值函数 $f$ 的 VJP，而现有工作只推导标量值损失函数的梯度。

== 反函数定理
<implicit:sec:inverse_function>
=== 对反函数求微分
<对反函数求微分>
在某些情况下（例如参见 #link(<grad_est:sec:push_forward>)[第 12.4.4 小节]）， 计算反函数 $f^(- 1)$ 的雅可比矩阵是有用的。 下面的反函数定理使我们能够把 $f^(- 1)$ 的雅可比矩阵 与 $f$ 的雅可比矩阵联系起来。

#thmbox("定理", "11.7")[
#strong[反函数定理]#h(0.5em) 假设 $f : cal(W) arrow.r cal(W)$ 连续可微，且其雅可比矩阵 $partial f \( bold(w)_0 \)$ 在 $bold(w)_0$ 处可逆。那么 $f$ 是从 $bold(w)_0$ 的一个邻域到 $f \( bold(w)_0 \)$ 的一个邻域的双射。此外，反函数 $f^(- 1)$ 在 $bold(omega)_0 = f \( bold(w)_0 \)$ 附近连续可微，且反函数的雅可比矩阵 $partial f^(- 1) \( bold(omega) \)$ 满足 $ partial f \( bold(w) \) partial f^(- 1) \( bold(omega) \) = I arrow.l.r.double partial f^(- 1) \( bold(omega) \) = \( partial f \( bold(w) \) \)^(- 1) \, $ 其中 $bold(w) = f^(- 1) \( bold(omega) \)$。
] <implicit:thm:inv_diff>
=== 与隐函数定理的联系
<与隐函数定理的联系>
反函数定理可以用来证明隐函数定理； 参见 #link(<implicit:thm:ift_multivariate>)[定理 11.6] 的证明。 反过来，回顾一下，为了使用隐函数定理， 我们需要选取一个求根目标 $F : cal(W) times Lambda arrow.r cal(W)$。 如果我们取 $cal(W) = Lambda = bb(R)^Q$ 且 $F \( bold(w) \, bold(omega) \) = f \( bold(w) \) - bold(omega)$， 其中 $f : bb(R)^Q arrow.r bb(R)^Q$，那么 满足 $F \( bold(w)^star.op \( bold(omega) \) \, bold(omega) \) = upright(bold(0))$ 的根 $bold(w)^star.op \( bold(omega) \)$ 恰好是 $bold(w)^star.op \( bold(omega) \) = f^(- 1) \( bold(omega) \)$。此外， $partial_1 F \( bold(w) \, bold(omega) \) = partial f \( bold(w) \)$ 且 $partial_2 F \( bold(w) \, bold(omega) \) = - I$。 对这个 $F$ 应用隐函数定理， 我们确实重新得到了反函数定理。

=== 反函数定理的证明
<反函数定理的证明>
我们首先在假设 $f^(- 1)$ 在 $f \( bold(w)_0 \)$ 的某个邻域内良定义且连续可微的条件下证明该公式。此时，对 $f \( bold(w)_0 \)$ 邻域内的任意 $bold(omega)$，我们有 $ f compose f^(- 1) \( bold(omega) \) = bold(omega) . $ 对两边关于 $bold(omega)$ 求微分，得到 $ partial f \( f^(- 1) \( bold(omega) \) \) partial f^(- 1) \( bold(omega) \) = "I" \, $ 其中 $"I"$ 是 $bb(R)^Q$ 中的恒等函数。特别地，取 $bold(w) = f^(- 1) \( bold(omega) \)$，我们就得到了定理陈述中所给出的公式。

现在，还需证明 JVP 的可逆性保证该函数在 $f \( bold(w)_0 \)$ 的某个邻域内可逆，且其逆函数连续可微。为此，记 $bold(l) = partial f \( bold(w)_0 \)$，由定义 $bold(l)^(- 1)$ 是良定义的。$f$ 可逆且逆函数连续可微，当且仅当 $bold(l)^(- 1) \( f \( bold(w) \) \) - f \( bold(w)_0 \)$ 可逆且逆函数连续可微。因此不失一般性，我们考虑 $partial f \( bold(w)_0 \) = "I"$、$f \( bold(w)_0 \) = upright(bold(0))$、$bold(w)_0 = upright(bold(0))$ 的情形。

由于 $f$ 连续可微，存在邻域 $cal(N) colon.eq { bold(w) : parallel bold(w) - bold(w)_0 parallel_2 lt.eq delta }$，在其上 $parallel partial f \( bold(w) \) - "I" parallel_2 lt.eq 1 \/ 2$。在该邻域内，由中值定理可知函数 $g \( bold(w) \) = f \( bold(w) \) - bold(w)$ 是压缩的，压缩因子为 $1 \/ 2$。对任意满足 $parallel bold(omega) - f \( bold(w)_0 \) parallel_2 lt.eq delta \/ 2$ 的 $bold(omega)$，序列 $bold(w)_(k + 1) = bold(w)_k - f \( bold(w)_k \) - bold(omega)'$ 始终留在 $cal(N)$ 内，并（由于由 $g$ 的压缩性它是柯西序列）收敛到唯一的不动点 $bold(w)_oo$，满足 $bold(w)_oo = bold(w)_oo - f \( bold(w)_oo \) - bold(omega) arrow.l.r.double f \( bold(w)_oo \) = bold(omega)$。这证明了逆函数在 $bold(omega)_0 = f \( bold(w)_0 \)$ 的邻域 $cal(M) colon.eq { bold(omega) : parallel bold(omega) - bold(omega)_0 parallel_2 lt.eq delta \/ 2 }$ 上到 $cal(N)$ 的存在性。

接下来我们处理 $f^(- 1)$ 的可微性（从而是连续性）。对 $bold(omega)_0$ 邻域内任意 $bold(omega)$，其逆为 $bold(w) colon.eq f^(- 1) \( bold(omega) \) in N$，由假设 $f$ 在 $bold(w)$ 处的 JVP 满足 $parallel partial f \( bold(w) \) - "I" parallel_2 lt.eq 1 \/ 2$。因此，$bold(a) = partial f \( bold(w) \) - "I"$ 定义了一个收敛级数 $bold(b) = sum_(k = 0)^(+ oo) bold(a)^k$，且容易验证 $bold(b) = partial f \( bold(w) \)^(- 1)$，即 $partial f \( bold(w) \)$ 可逆且 $parallel partial f \( bold(w) \)^(- 1) parallel lt.eq 2$。为计算逆函数的 JVP，我们取 $partial f \( bold(w) \)^(- 1)$ 作为候选 JVP，并考察 $ frac(parallel f^(- 1) \( bold(omega) + bold(eta) \) - f \( bold(omega) \) - \( partial f \( bold(w) \) \)^(- 1) bold(eta) parallel_2, parallel bold(eta) parallel_2) . $ 记 $bold(v)$ 满足 $f^(- 1) \( bold(omega) + bold(eta) \) = bold(w) + bold(v)$。由于 $g \( bold(w) \) = f \( bold(w) \) - bold(w)$ 在 $cal(N)$ 中是 $1 \/ 2$-压缩的，我们有 $parallel bold(v) - bold(eta) parallel_2 = parallel g \( bold(w) + bold(v) \) - g \( bold(w) \) parallel_2 lt.eq 1 \/ 2 parallel bold(v) parallel_2$。于是 $parallel bold(v) parallel_2 gt.eq parallel bold(eta) parallel \/ 2$。进而得到 $  & frac(parallel f^(- 1) \( bold(omega) + bold(eta) \) - f \( bold(omega) \) - \( partial f \( bold(w) \) \)^(- 1) bold(eta) parallel_2, parallel bold(eta) parallel_2)\
 & = frac(parallel bold(v) - \( partial f \( bold(w) \) \)^(- 1) \( f \( bold(w) + bold(v) \) - f \( bold(w) \) \) parallel_2, parallel bold(eta) parallel_2)\
 & lt.eq 4 frac(parallel f \( bold(w) + bold(v) \) - f \( bold(w) \) - partial f \( bold(w) \) bold(v) parallel_2, parallel bold(v) parallel_2) $ 当 $parallel bold(eta) parallel_2 arrow.r 0$ 时，有 $parallel bold(v) parallel_2 arrow.r 0$，从而 $parallel f \( bold(w) + bold(v) \) - f \( bold(w) \) - partial f \( bold(w) \) bold(v) parallel_2 \/ parallel bold(v) parallel_2 arrow.r 0$。因此，$f^(- 1)$ 可微，其 JVP 为 $partial f^(- 1) \( bold(omega) \) = \( partial f \( bold(w) \) \)^(- 1) = \( partial f \( f^(- 1) \( bold(omega) \) \) \)^(- 1)$。这表明 $f^(- 1)$ 连续，于是 $partial f^(- 1) \( bold(omega) \)$ 作为连续函数的复合也是连续的。

== 本章小结
<本章小结>
- 隐函数是无法分解为初等运算的函数，因此自动微分无法直接应用于其上。例子包括优化问题和非线性方程。

- 包络定理可用于对函数的最小值或最大值（而非解）求微分。

- 更一般地，隐函数定理使我们能够对隐函数求微分。它给出了导数存在的条件以及如何求得这些导数。

- 伴随状态法可用于求显式函数与由等式约束指定的隐函数的复合的梯度。它也可用于证明反向模式自动微分的正确性。

- 反函数定理可用于对函数的逆求微分。

- 从某种意义上说，隐函数定理可以被视为"母定理"，因为它可用于证明包络定理、伴随状态法和反函数定理。
