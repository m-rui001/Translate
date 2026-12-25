#import "../template.typ": *

= 基于优化的平滑
<chap:smoothing>

当一个函数不可微（甚至更糟，不连续）时，一种合理的做法是用一个可微的近似（或至少是一个连续松弛）来替换它。我们把把不可微函数变换为可微函数的过程称为对原函数进行"平滑"。在本章中，我们首先回顾一种基于#strong[下确卷积]的平滑技术。然后我们回顾一种等价的对偶方法，它基于 #strong[Legendre-Fenchel 变换]。我们将说明如何应用这些技术来计算平滑的 ReLU 与平滑的 max 算子，以及阶跃函数和 argmax 算子的连续松弛。

== 原始方法
<smoothing:sec:primal>
我们首先回顾如何在函数原本的原始空间中平滑函数，所用的工具是下确卷积，尤其是 Moreau 包络，a.k.a.~Moreau-Yoshida 正则化。在本章中，我们考虑可能取正无穷值的函数，即取值于半扩展实直线 $bb(R) union { oo }$ 的函数。对于函数 $f : bb(R)^M arrow.r bb(R) union { oo }$，我们将其定义域定义为 $ upright(d o m) \( f \) = { bold(u) in bb(R)^M : f \( bold(u) \) < oo } . $

=== 下确卷积
<下确卷积>
下确卷积有时缩写为 inf-conv，它在两个函数 $f$ 和 $g$ 之间创建一个新函数 $f square.stroked.tiny g$。其定义如下。

#thmbox("定义", "14.1")[
#strong[下确卷积]#h(0.5em) 两个函数 $f : bb(R)^M arrow.r bb(R) union { oo }$ 与 $g : bb(R)^M arrow.r bb(R) union { oo }$ 之间的下确卷积定义为 $ \( f square.stroked.tiny g \) \( bold(mu) \) & colon.eq inf_(bold(u) in bb(R)^M) f \( bold(u) \) + g \( bold(mu) - bold(u) \)\
 & = inf_(bold(z) in bb(R)^M) f \( bold(mu) + bold(z) \) + g \( - bold(z) \)\
 & = inf_(bold(u) \, bold(z) in bb(R)^M) f \( bold(u) \) + g \( - bold(z) \) upright(" s.t. ") bold(u) = bold(mu) + bold(z) . $
]
利用变量替换 $bold(u) colon.eq bold(mu) + bold(z)$（这是一个位置-尺度变换；参见 #link(<grad_est:sec:location_scale_transform>)[第 12.4.1 小节]），容易验证这三个定义确实是等价的。

下确卷积可以看作通常卷积的对应物，只是把积分换成了最小化（这也是其名称的由来）。与经典卷积类似，它是#strong[可交换的]，即对所有 $bold(mu) in bb(R)^M$，我们有 $ \( f square.stroked.tiny g \) \( bold(mu) \) = \( g square.stroked.tiny f \) \( bold(mu) \) . $

计算下确卷积需要求解一个最小化问题，该问题可能有也可能没有解析解。#link(<smoothing:tab:inf_conv>)[表 14.1] 给出了一些例子。

#heading(level: 4, numbering: none)[存在性]
<存在性>
下确卷积 $\( f square.stroked.tiny g \) \( bold(mu) \)$ 存在，当且仅当下确界 $inf_(bold(u) in bb(R)^M) f \( bold(u) \) + g \( bold(mu) - bold(u) \)$ 是有限的 @bauschke2011convex[Proposition 12.6]。实现这一点的一个充分条件是：对所有 $bold(mu) in bb(R)^M$，$bold(u) mapsto f \( bold(u) \) + g \( bold(mu) - bold(u) \)$ 是凸的。然而，这并不是必要条件。例如，即使 $f$ 或 $g$ 是非凸的，下确界也可能是有限的，比如当它们的定义域是紧集时。

#heading(level: 4, numbering: none)[与正则化函数的下确卷积]
<与正则化函数的下确卷积>
当函数 $f$ 不可微时，一种常用技术是用其下确卷积 $f square.stroked.tiny R$ 替换它，其中 $R$ 是某个正则化。最常用的正则化是平方 $2$-范数，由此得到 Moreau 包络，我们接下来回顾。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#text(size: 9.5pt)[*表 14.1* #h(0.4em) 下确卷积的例子。 我们用 $iota_(cal(C))$ 表示集合 $cal(C)$ 的示性函数。]]
#v(0.4em)
#align(center)[#align(center)[#table(
    columns: 3,
    align: (left,center,center,),
    table.header([$f \( bold(u) \)$], [$g \( bold(z) \)$], [$\( f square.stroked.tiny g \) \( bold(mu) \)$],),
    table.hline(),
    [$f \( bold(u) \)$], [$0$], [$inf_(bold(u) in bb(R)^M) f \( bold(u) \)$],
    [$f \( bold(u) \)$], [$iota_({ bold(v) }) \( bold(z) \)$], [$f \( bold(mu) - bold(v) \)$],
    [$iota_(cal(C)) \( bold(u) \)$], [$iota_(cal(D)) \( bold(z) \)$], [$iota_(cal(C) + cal(D)) \( bold(mu) \)$],
    [$iota_(cal(C)) \( bold(u) \)$], [$parallel bold(z) parallel_2$], [$d_(cal(C)) \( bold(mu) \) = inf_(bold(u) in cal(C)) parallel bold(mu) - bold(u) parallel_2$],
    [$f \( bold(u) \)$], [$1 / 2 parallel bold(z) parallel_2^2$], [$upright(e n v)_f \( bold(mu) \) = inf_(bold(u) in bb(R)^M) 1 / 2 parallel bold(mu) - bold(u) parallel_2^2 + f \( bold(u) \)$],
  )]]
] <smoothing:tab:inf_conv>

=== Moreau 包络
<smoothing:sec:moreau_env>
当 $R \( bold(z) \) colon.eq 1 / 2 parallel bold(z) parallel_2^2$ 时， 下确卷积 $f square.stroked.tiny R$ 给出所谓的 $f$ 的 #strong[Moreau 包络]， 它也被称为 $f$ 的 Moreau-Yoshida 正则化。

#thmbox("定义", "14.2")[
#strong[Moreau 包络]#h(0.5em) 给定函数 $f : bb(R)^M arrow.r bb(R) union { oo }$，其 Moreau 包络定义为 $ upright(e n v)_f \( bold(mu) \) & colon.eq (f square.stroked.tiny 1 / 2 parallel dot.op parallel_2^2) \( bold(mu) \)\
 & = inf_(bold(u) in bb(R)^M) f \( bold(u) \) + 1 / 2 parallel bold(mu) - bold(u) parallel_2^2\
 & = inf_(bold(z) in bb(R)^M) f \( bold(mu) + bold(z) \) + 1 / 2 parallel bold(z) parallel_2^2 . $
] <smoothing:def:moreau_env>
直观上，Moreau 包络是在"按#strong[邻近项] $1 / 2 parallel bold(mu) - bold(u) parallel_2^2$ 保持接近输入 $bold(mu)$"与"最小化 $f \( bold(u) \)$"这两者之间的权衡上，关于 $bold(u) in bb(R)^M$ 取得的最小值。只要最小化子存在且唯一，我们就可以定义 $f$ 相关联的#strong[近端算子]为 $ upright(p r o x)_f \( bold(mu) \) colon.eq "arg min"_(bold(u) in bb(R)^M) 1 / 2 parallel bold(mu) - bold(u) parallel_2^2 + f \( bold(u) \) . $ 换言之，当 $upright(p r o x)_f \( bold(mu) \)$ 良定义时，我们有

#eqblock("(14.1)", $ upright(e n v)_f \( bold(mu) \) = f \( upright(p r o x)_f \( bold(mu) \) \) + 1 / 2 parallel bold(mu) - upright(p r o x)_f \( bold(mu) \) parallel_2^2 . $) <smoothing:eq:env_from_prox>

#heading(level: 4, numbering: none)[性质]
<性质>
Moreau 包络 $upright(e n v)_f$ 的一个关键性质是：对任意凸函数 $f$，它总是一个光滑函数，即使 $f$ 本身并不光滑。这里所说的光滑，形式上是指所得函数 $upright(e n v)_f$ 处处可微且梯度具有 Lipschitz 连续性。如果梯度是 $L$-Lipschitz 连续的，我们就称其为 $L$-光滑。这样的性质可以决定优化算法的效率，如 #link(<optim:sec:function_classes>)[第 16.4 节] 中所回顾的。我们在下面总结 Moreau 包络的有用性质。

#thmbox("命题", "14.1")[
#strong[Moreau 包络的性质]#h(0.5em) 设 $f : bb(R)^M arrow.r bb(R) union { oo }$。

+ #strong[光滑性]：若 $f$ 是凸的，则函数 $upright(e n v)_f$ 是 $1$-光滑的。

+ #strong[梯度]：只要 $upright(p r o x)_f \( bold(mu) \)$ 在 $bold(mu) in bb(R)^M$ 上良定义，Moreau 包络的梯度就可以用近端算子表示为 $ nabla upright(e n v)_f \( bold(mu) \) = bold(mu) - upright(p r o x)_f \( bold(mu) \) . $

+ #strong[Moreau 分解]：若 $f$ 是凸的，则对任意 $bold(mu) in bb(R)^M$，我们有如下恒等式 $ upright(p r o x)_f \( bold(mu) \) + upright(p r o x)_(f^(*)) \( bold(mu) \) = bold(mu) \, $ 其中 $f^(*)$ 是 $f$ 的凸共轭，详见 #link(<duality:sec:conjugates>)[第 14.2 节]。特别地，我们得到 $ nabla upright(e n v)_(f^(*)) \( bold(mu) \) = upright(p r o x)_f \( bold(mu) \) . $

+ #strong[凸性]：若 $f$ 是凸的，则 $upright(e n v)_f$ 是凸的。

+ #strong[下确界一致：] $upright(e n v)_f$ 与原函数 $f$ 具有相同的下确界： $ min_(bold(mu) in bb(R)^M) upright(e n v)_f \( bold(mu) \) = min_(bold(u) in bb(R)^M) f \( bold(u) \) . $
] <smoothing:prop:moreau_properties>
#block[
#strong[证明.]

+ 利用 #link(<smoothing:sec:dual_approach>)[第 14.3 节] 中详述的对偶方法最容易看出这一点。

+ 这可由 Danskin 定理得到，见 #link(<implicit:sec:danskin>)[第 11.2 节]。

+ 参见例如 #cite(<bauschke2011convex>, form: "prose", supplement: [Theorem 14.3])。

+ 这源于联合凸函数的下确界是凸的这一事实。

+ 我们有 $ inf_(bold(mu) in bb(R)^M) upright(e n v)_f \( bold(mu) \) & = inf_(bold(mu) in bb(R)^M) inf_(bold(u) in bb(R)^M) 1 / 2 parallel bold(mu) - bold(u) parallel_2^2 + f \( bold(u) \)\
   & = inf_(bold(u) in bb(R)^M) inf_(bold(mu) in bb(R)^M) 1 / 2 parallel bold(mu) - bold(u) parallel_2^2 + f \( bold(u) \)\
   & = inf_(bold(u) in bb(R)^M) f \( bold(u) \) . $

~◻

]
#heading(level: 4, numbering: none)[示例]
<示例>
#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/smoothing/fig/huber.pdf", width: 172.0pt)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 14.1* #h(0.4em) Huber 损失是绝对值损失的 Moreau 包络。]]
] <smoothing:fig:huber>

为了从 Moreau 包络的角度说明平滑，我们展示如何对 $1$-范数进行平滑。在这种情况下，我们能够得到 Moreau 包络的解析表达式。

#thmbox("例", "14.1")[
#strong[通过下确卷积平滑 $1$-范数]#h(0.5em) 我们希望平滑 $f \( bold(u) \) colon.eq parallel bold(u) parallel_1 = sum_(j = 1)^M \| u_j \|$。 其对应的近端算子是软阈值算子（见 #link(<optim:sec:prox_grad>)[第 17.4 节]）， $ upright(p r o x)_f \( bold(mu) \) & = "arg min"_(bold(u) in bb(R)^M) 1 / 2 parallel bold(mu) - bold(u) parallel_2^2 + parallel bold(u) parallel_1\
 & = upright(s i g n) \( bold(mu) \) dot.op max \( \| bold(mu) \| - 1 \, 0 \) . $ 利用 #link(<smoothing:eq:env_from_prox>)[式 (14.1)] 并经过一些代数运算，我们得到 $ upright(e n v)_f \( bold(mu) \) = sum_(j = 1)^M upright(h u b e r) \( mu_j \) approx sum_(j = 1)^M \| mu_j \| \, $ 其中我们定义了 #strong[Huber 损失] $ upright(h u b e r) \( mu_j \) colon.eq cases(delim: "{", mu_j^2 / 2 & upright(" 若 ") \| mu_j \| lt.eq 1, \| mu_j \| - 1 / 2 & upright(" 若 ") \| mu_j \| > 1) . $ 在 $M = 1$ 时的情形如 #link(<smoothing:fig:huber>)[图 14.1] 所示。
] <smoothing:exm:huber_primal>
我们还在 #link(<smoothing:fig:moreau>)[图 14.2] 中说明，非凸函数的 Moreau 包络可以通过数值方法近似计算。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/smoothing/fig/moreau_env.pdf", width: 150.5pt)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 14.2* #h(0.4em) Moreau 包络并不限于凸函数。 例如，斜坡函数是连续的但非凸， 而阶跃函数不仅非凸而且不连续。 在此图中，我们通过把 #link(<smoothing:def:moreau_env>)[定义 14.2] 中对 $u in bb(R)$ 的下确界的搜索限制在一个闭区间内的有限网格上，来近似计算它。]]
] <smoothing:fig:moreau>

=== 向量值函数
<向量值函数>
Moreau 包络由 $upright(e n v)_f \( bold(mu) \) colon.eq inf_(bold(u) in bb(R)^M) f \( bold(u) \) + 1 / 2 parallel bold(mu) - bold(u) parallel_2^2$ 定义。 因此，它仅限于标量值函数 $f : bb(R)^M arrow.r bb(R)$。 为了把 Moreau 包络推广到向量值函数 $f : bb(R)^M arrow.r bb(R)^T$，其中 $f \( bold(u) \) = \( f_1 \( bold(u) \) \, dots.h \, f_T \( bold(u) \) \)$ 且对 $i in \[ T \]$ 有 $f_i : bb(R)^M arrow.r bb(R)$， 我们可以选择对每个 $f_j$ 分别进行平滑，从而定义 $ upright(upright(bold(e n v)))_f \( bold(mu) \) colon.eq \( upright(e n v)_(f_1) \( bold(mu) \) \, dots.h \, upright(e n v)_(f_T) \( bold(mu) \) \) \, $ 其中 $ upright(e n v)_(f_i) \( bold(mu) \) = inf_(bold(u)_i in bb(R)^M) f_i \( bold(u)_i \) + 1 / 2 parallel bold(mu) - bold(u)_i parallel_2^2 . $ 这种方法需要求解 $T$ 个独立的极小化问题， 并对每个输出坐标 $i in \[ T \]$ 独立地进行平滑。 由 #link(<diff:prop:multiple_outputs>)[命题 2.9]， 我们可知 $upright(upright(bold(e n v)))_f \( bold(mu) \)$ 沿任意方向 $bold(d) = \( d_1 \, dots.h \, d_T \) in bb(R)^T$ 的向量-雅可比积（VJP）为 $ partial upright(upright(bold(e n v)))_f \( bold(mu) \)^(*) \[ bold(d) \] & = sum_(i = 1)^T partial upright(e n v)_(f_i) \( bold(mu) \)^(*) \[ d_i \]\
 & = sum_(i = 1)^T d_i nabla upright(e n v)_(f_i) \( bold(mu) \) . $ 在 $f \( bold(u) \) = \( f_1 \( u_1 \) \, dots.h \, f_T \( u_T \) \)$ 的特殊情形下，我们得到 $ partial upright(upright(bold(e n v)))_f \( bold(mu) \)^(*) \[ bold(d) \] = sum_(i = 1)^T d_i nabla upright(e n v)_(f_i) \( mu_i \) . $

#cite(<roulet_2022>, form: "prose") 提出了一种替代方法。 对于可微函数 $f : bb(R)^M arrow.r bb(R)^T$， 我们回顾 $f$ 沿方向 $bold(d) in bb(R)^T$ 的向量-雅可比积（VJP）为 $ partial f \( bold(u) \)^(*) \[ bold(d) \] = nabla chevron.l f \, bold(d) chevron.r \( bold(u) \) \, $ 其中我们定义了标量值函数 $chevron.l f \, bold(d) chevron.r \( bold(u) \) colon.eq chevron.l f \( bold(u) \) \, bold(d) chevron.r$。 因此，如果 $f$ 不可微，一个自然的想法是用 Moreau 包络

#eqblock("(14.2)", $ upright(e n v)_(chevron.l f \, bold(d) chevron.r) \( bold(mu) \) = inf_(bold(u) in bb(R)^M) chevron.l f \( bold(u) \) \, bold(d) chevron.r + 1 / 2 parallel bold(mu) - bold(u) parallel_2^2 . $) <smoothing:eq:moreau_vjp>

的梯度 $nabla upright(e n v)_(chevron.l f \, bold(d) chevron.r) \( bold(mu) \)$ 来近似其向量-雅可比积 $partial f \( bold(u) \)^(*) \[ bold(d) \]$（假如它存在）。 这只需求解单个优化问题，与输出个数 $T$ 无关。 此外，当 $bold(d) = bold(e)_i$ 时，这作为特例恢复了 $upright(e n v)_(f_i) \( bold(mu) \)$。

原则上，这种方法允许对一个使用 Moreau 包络的层的神经网络执行反向模式自动微分（梯度反向传播）。 事实上，根据 #link(<smoothing:prop:moreau_properties>)[命题 14.1]， $f$ 沿方向 $bold(d)$ 的近似向量-雅可比积为 $ partial f \( bold(mu) \)^(*) \[ bold(d) \] approx nabla upright(e n v)_(chevron.l f \, bold(d) chevron.r) \( bold(mu) \) = bold(mu) - bold(u)^star.op \, $ 其中 $bold(u)^star.op$ 是 #link(<smoothing:eq:moreau_vjp>)[式 (14.2)] 中极小化问题的解。 然而，我们要强调，这个极小化问题在一般情况下可能难以求解。 事实上，在执行梯度反向传播时， 方向 $bold(d)$ 不一定是非负的， 因此即使每个 $f_i$ 都是凸的，#link(<smoothing:eq:moreau_vjp>)[式 (14.2)] 中被极小化的函数也可能是非凸的。 另一个潜在的缺陷是，方向 $bold(d)$ 会影响平滑强度， 而原则上我们应该能够独立于是否计算其向量-雅可比积来平滑一个函数。 为说明这一点，例如在 $f \( bold(u) \) = \( f_1 \( u_1 \) \, dots.h \, f_T \( u_T \) \)$ 的特殊情形下， 容易验证对于 $bold(d) = \( d_1 \, dots.h \, d_T \)$，我们得到 $ upright(e n v)_(chevron.l f \, bold(d) chevron.r) \( bold(mu) \) = sum_(i = 1)^T upright(e n v)_(d_i f_i) \( mu_i \) . $ 用 Moreau 包络（或更一般地，用下确卷积）平滑向量值函数仍然是一个开放的研究领域。 我们将在 #link(<chap:conv>)[第 15 章] 中看到，通过卷积进行平滑更自然地支持向量值函数。

== Legendre--Fenchel 变换、凸共轭
<duality:sec:conjugates>
Legendre-Fenchel 变换， 又称凸共轭， 是把一个函数 $f$ 变换为一个新函数（记作 $f^(*)$）的一种方式。 我们现在详细回顾它，因为它在平滑的对偶方法中起着重要作用。

=== 定义
<定义>
考虑形如 $ bold(u) mapsto chevron.l bold(u) \, bold(v) chevron.r - b . $ 的仿射函数类。 这些函数由其斜率 $bold(v) in bb(R)^M$ 和截距 $- b in bb(R)$ 参数化。 现在，假设我们固定 $bold(v)$。 给定函数 $f \( bold(u) \)$，$f \( bold(u) \)$ 的仿射下界是所有满足如下条件的关于 $bold(u)$ 的函数：$b$ 对所有 $bold(u) in bb(R)^M$ 满足 $ chevron.l bold(u) \, bold(v) chevron.r - b lt.eq f \( bold(u) \) arrow.l.r.double chevron.l bold(u) \, bold(v) chevron.r - f \( bold(u) \) lt.eq b . $ 于是，#strong[最紧的]下界由满足下式的 $b$ 定义： $ b colon.eq sup_(bold(u) in "dom" \( f \)) chevron.l bold(u) \, bold(v) chevron.r - f \( bold(u) \) \, $ 其中我们回顾 $f$ 的定义域为 $ "dom" \( f \) colon.eq { bold(u) in bb(R)^M : f \( bold(u) \) < oo } . $ 由此引出 #strong[Legendre-Fenchel 变换]的定义， 又称 #strong[凸共轭]。

#thmbox("定义", "14.3")[
#strong[Legendre-Fenchel 变换、凸共轭]#h(0.5em) 给定函数 $f : bb(R)^M arrow.r bb(R) union { oo }$， 其凸共轭定义为 $ f^(*) \( bold(v) \) colon.eq sup_(bold(u) in "dom" \( f \)) chevron.l bold(u) \, bold(v) chevron.r - f \( bold(u) \) . $
] <duality:def:conjugate>
我们使用 $sup$ 而非 $max$，以表明 $f^(*) \( bold(v) \)$ 可能取值为 $oo$。 根据前面的讨论，$- f^(*) \( bold(v) \)$ 是 $f \( bold(u) \)$ 的斜率为 $bold(v)$ 的最紧仿射下界的截距。 这如 #link(<duality:fig:conjugate>)[图 14.3] 所示。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/smoothing/fig/tightest_affine_lower_bound.pdf", width: 80%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 14.3* #h(0.4em) 对于固定的斜率 $v$，函数 $u mapsto u v - f^(*) \( v \)$ 是 $f$ 的斜率为 $v$ 的最紧仿射下界。]]
] <duality:fig:conjugate>

勒让德-芬切尔（Legendre-Fenchel）变换是一种函数变换，因为它产生一个新函数 $f^(*)$。它可以看作是函数的一种对偶表示：我们可以不用图像 $\( bold(u) \, f \( bold(u) \) \)$（$bold(u) in "dom" \( f \)$）来表示凸函数 $f$，而是用斜率为 $bold(v)$、截距为 $- f^(*) \( bold(v) \)$ 的切线集合（$bold(v) in "dom" \( f^(*) \)$）来表示它，如~#link(<smoothing:fig:convex_conjugate>)[图 14.4] 所示。正如"凸共轭"这一名称所暗示的，即使原函数不是凸函数，$f^(*)$ 也是凸的。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/smoothing/fig/convex_conjugate.pdf", width: 88%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 14.4* #h(0.4em) #strong[左：] 我们可以不用图像 $\( bold(u) \, f \( bold(u) \) \)$（$bold(u) in "dom" \( f \)$）来表示凸函数 $f$，而是用斜率为 $bold(v)$、截距为 $- f^(*) \( bold(v) \)$ 的切线集合（$bold(v) in "dom" \( f^(*) \)$）来表示它。 #strong[右：] 通过改变所有可能切线的斜率 $v$，我们得到一个以斜率 $v$ 而非原始输入 $u$ 为自变量的函数。左侧切线的颜色与右侧竖直线的颜色相匹配。]]
] <smoothing:fig:convex_conjugate>

=== 闭式解示例
<闭式解示例>
计算 $f^(*) \( bold(v) \)$ 需要求解一个最大化问题，在对 $f$ 没有假设的情况下，这一般可能很困难。 然而，在某些情况下，我们可以计算出解析表达式，下面我们对此加以说明。

#thmbox("例", "14.2")[
#strong[解析共轭示例]#h(0.5em) 当 $f \( bold(u) \) = 1 / 2 parallel bold(u) parallel_2^2$， 且 $"dom" \( f \) = bb(R)^M$ 时， 其共轭为 $ f^(*) \( bold(v) \) = max_(bold(u) in bb(R)^M) chevron.l bold(u) \, bold(v) chevron.r - 1 / 2 parallel bold(u) parallel_2^2 . $ 令 $bold(u) mapsto chevron.l bold(u) \, bold(v) chevron.r - 1 / 2 parallel bold(u) parallel_2^2$ 的梯度 为零，我们得到 $bold(u)^star.op = bold(v)$。 将 $bold(u)^star.op$ 代回，我们因此得到 $ f^(*) \( bold(v) \) = chevron.l bold(u)^star.op \, bold(v) chevron.r - 1 / 2 parallel bold(u)^star.op parallel_2^2 = 1 / 2 parallel bold(v) parallel_2^2 . $ 因此，在这种情况下 $f = f^(*)$。

当 $f \( bold(u) \) = chevron.l bold(u) \, log bold(u) chevron.r$，且 $"dom" \( f \) = bb(R)_(+)^M$ 时， $bold(u) mapsto chevron.l bold(u) \, bold(v) chevron.r - chevron.l bold(u) \, log bold(u) chevron.r$ 的 最小化子为 $bold(u)^star.op = exp \( bold(v) - "𝟏" \)$，其共轭为 $ f^(*) \( bold(v) \) = sum_(j = 1)^M exp \( v_j - 1 \) . $
] <duality:ex:conjugates>
更多示例可参见例如 #cite(<boyd_2004>, form: "prose") 或 #cite(<beck_2017>, form: "prose")。

#heading(level: 4, numbering: none)[对定义域施加约束]
<对定义域施加约束>
我们可以使用取值于扩展实数轴 $bb(R) union { oo }$ 的#strong[示性函数]来引入约束， $ iota_(cal(C)) \( bold(u) \) colon.eq cases(delim: "{", 0 & upright(" 若 ") bold(u) in cal(C), + oo & upright(" 否则 ")) . $

#thmbox("例", "14.3")[
#strong[引入约束]#h(0.5em) 若 $f \( bold(u) \) = iota_(cal(C)) \( bold(u) \)$， 其中 $cal(C)$ 是一个凸集，则 $ f^(*) \( bold(v) \) = sup_(bold(u) in "dom" \( f \)) med chevron.l bold(u) \, bold(v) chevron.r - f \( bold(u) \) = sup_(bold(u) in cal(C)) med chevron.l bold(u) \, bold(v) chevron.r colon.eq sigma_(cal(C)) \( bold(v) \) \, $ 这被称为 $cal(C)$ 的#strong[支撑函数]。 相应的 argmax（假设其存在）， $ bold(v) mapsto "arg max"_(bold(u) in cal(C)) chevron.l bold(u) \, bold(v) chevron.r \, $ 被称为 $cal(C)$ 的#strong[线性最大化预言机]（LMO）。作为另一个例子，若 $f \( bold(u) \) = chevron.l bold(u) \, log bold(u) chevron.r + iota_(triangle.stroked.t^M) \( bold(u) \)$， 则 $ f^(*) \( bold(v) \) = upright(l o g s u m e x p) \( bold(v) \) = log sum_(i = 1)^M exp \( v_i \) . $ 证明推迟到 #link(<smoothing:prop:softmax_analytical_expression>)[命题 14.9]。
]
=== 性质
<性质-1>
共轭具有若干有用的性质，我们在此加以总结。

#thmbox("命题", "14.2")[
#strong[凸共轭的性质]#h(0.5em) ~

+ #strong[凸性：] 对#strong[任意] $f : bb(R)^M arrow.r bb(R) union { oo }$（即使 $f$ 非凸），$f^(*) \( bold(v) \)$ 都是#strong[凸]函数。

+ #strong[Fenchel-Young 不等式：] 对所有 $bold(u) \, bold(v) in bb(R)^M$， $ f \( bold(u) \) + f^(*) \( bold(v) \) - chevron.l bold(u) \, bold(v) chevron.r gt.eq 0 . $

+ #strong[梯度：] 若 #link(<duality:def:conjugate>)[定义 14.3] 中的上确界被唯一取得， 则 $f^(*) \( bold(v) \)$ 在 $bold(v)$ 处可微，且其梯度为 $ nabla f^(*) \( bold(v) \) = "arg max"_(bold(u) in "dom" \( f \)) chevron.l bold(u) \, bold(v) chevron.r - f \( bold(u) \) . $ 否则，$f^(*) \( bold(v) \)$ 在 $bold(v)$ 处是次可微的，我们得到的是次梯度。

+ #strong[映射：]若 $f$ 与 $f^(*)$ 均可微，则 $ bold(v) = nabla f \( bold(u) \) arrow.l.r.double bold(u) = nabla f^(*) \( bold(v) \) arrow.l.r.double f^(*) \( bold(v) \) + f \( bold(u) \) - chevron.l bold(u) \, bold(v) chevron.r = 0 . $

+ #strong[二次共轭：]当且仅当 $f$ 是凸且闭的（即其下水平集构成闭集）时，$f = f^(* *)$；否则 $f^(* *) lt.eq f$。
] <duality:prop:conjugate_properties>
#block[
#strong[证明.]

+ 这基于如下事实：若 $g$ 关于 $bold(v)$ 是凸的，则 $bold(v) mapsto sup_(bold(u) in cal(C)) g \( bold(u) \, bold(v) \)$ 是凸的。 注意，即使 $g$ 关于 $bold(u)$ 非凸，这一结论仍然成立。 此处 $g \( bold(u) \, bold(v) \) = chevron.l bold(u) \, bold(v) chevron.r - f \( bold(u) \)$， 它关于 $bold(v)$ 是仿射的，因此关于 $bold(v)$ 是凸的。

+ 这可直接由 #link(<duality:def:conjugate>)[定义 14.3] 得到。

+ 这可由 #link(<implicit:sec:danskin>)[第 11.2 节] 中回顾的 Danskin 定理得到。另一种理解方式是观察到 $ f^(*) \( bold(v) \) & = chevron.l bold(g) \, bold(v) chevron.r - f \( bold(g) \)\
  f^(*) \( bold(v)' \) & gt.eq chevron.l bold(g) \, bold(v)' chevron.r - f \( bold(g) \) \, $ 其中 $bold(g) colon.eq "arg max"_(bold(u) in "dom" \( f \)) chevron.l bold(u) \, bold(v) chevron.r - f \( bold(u) \)$。将两式相减，我们得到 $ f^(*) \( bold(v)' \) gt.eq f^(*) \( bold(v) \) + chevron.l bold(g) \, bold(v)' - bold(v) chevron.r . $ 再利用 $f^(*)$ 的凸性以及 #link(<optim:def:convex_differentiable>)[定义 16.6]， 我们得到 $bold(g) = nabla f^(*) \( bold(v) \)$。

+ 参见例如 #cite(<bauschke2011convex>, form: "prose", supplement: [Proposition 16.10])。

+ 参见 #cite(<boyd_2004>, form: "prose", supplement: [Section 3.3])。

~◻

]
=== 共轭运算
<共轭运算>
虽然一般情况下推导凸共轭的表达式可能很困难，但在某些情况下，可以利用简单的规则借助其他共轭来推导共轭。

#thmbox("命题", "14.3")[
#strong[共轭运算规则]#h(0.5em) ~

+ #strong[函数的可分离和：] 若 $f \( bold(u) \) = sum_(j = 1)^M f_j \( u_j \)$，则 $ f^(*) \( bold(v) \) = sum_(j = 1)^M f_j^(*) \( v_j \) . $

+ #strong[标量乘法：] 若 $f \( bold(u) \) = c dot.op g \( bold(u) \)$，其中 $c > 0$，则 $ f^(*) \( bold(v) \) = c dot.op g^(*) \( bold(v) \/ c \) . $

+ #strong[加仿射函数与平移：] 若 $f \( bold(u) \) = g \( bold(u) \) + chevron.l bold(alpha) \, bold(u) chevron.r + beta$，则 $ f^(*) \( bold(v) \) = g^(*) \( bold(v) - bold(alpha) \) - beta . $

+ #strong[与可逆线性映射的复合：] 若 $f \( bold(u) \) = g \( M bold(u) \)$， 其中 $x mapsto M bold(x)$ 是可逆线性映射， 则 $ f^(*) \( bold(v) \) = g^(*) \( M^(- T) bold(v) \) . $

+ #strong[函数的非可分离和：] 若 $h_1$ 与 $h_2$ 是凸函数，则 $\( h_1 + h_2 \)^(*) = h_1^(*) square.stroked.tiny h_2^(*)$，其中 $square.stroked.tiny$ 是下确卷积算子。
] <duality:prop:conjugate_calculus>
=== 快速 Legendre 变换
<快速-legendre-变换>
当没有解析表达式可用时， 我们可以借助数值格式 来近似计算该变换 / 共轭。 当 $f$ 是凸函数时，由于 $- f$ 是凹函数，#link(<duality:def:conjugate>)[定义 14.3] 中的最大化 是对一个凹函数进行的最大化。 因此，可以使用约束优化的经典迭代算法（例如 投影梯度下降（#link(<optim:sec:proj_grad>)[第 17.3 节]） 或条件梯度 a.k.a.~Frank-Wolfe @jaggi_2013）以任意精度在多项式时间内计算该共轭。 在对 $f$ 没有凸性假设的情况下， $f^(*) \( bold(v) \)$ 可以用 $ f^(*) \( bold(v) \) approx sup_(bold(u) in cal(U)) chevron.l bold(u) \, bold(v) chevron.r - f \( bold(u) \) \, $ 来近似，其中 $cal(U) subset.eq "dom" \( f \)$ 是一个离散的取值网格。 然后，我们可以对若干输入 $bold(v) in cal(V)$ 计算 $f^(*) \( bold(v) \)$， 使用线性时间的 Legendre 变换算法 @lucet_1997，其中 $cal(V) subset.eq "dom" \( f^(*) \)$ 是另一个离散网格。 其复杂度为 $O \( \| cal(U) \| dot.op \| cal(V) \| \)$，关于网格大小是线性的。 然而，网格大小通常为 $\| cal(U) \| = \| cal(V) \| = O \( N^M \)$，即在 $M$ 个维度中的每一维上取 $N$ 个均匀分布的点。因此，这一方法仅限于低维情形，例如 $M in { 1 \, 2 \, 3 }$。

== 对偶方法
<smoothing:sec:dual_approach>
在前文中，我们介绍了如何通过将函数与原始空间中的正则化项 $R$ 做下确卷积来平滑该函数。 现在我们介绍如何转而对函数的 Legendre-Fenchel 变换（凸共轭）进行正则化来平滑该函数。 这种对偶的、等价的方法在数学上往往更为便利。

=== 强凸性与平滑性之间的对偶性
<强凸性与平滑性之间的对偶性>
我们首先陈述一个众所周知的结果，它将支撑本节的全部内容： 平滑性与强凸性互为对偶 @hiriart_1993@kakade_2009@beck_2017@zhou_2018。

#thmbox("命题", "14.4")[
#strong[强凸性与平滑性之间的对偶性]#h(0.5em) $f$ 在 $"dom" \( f \)$ 上 w.r.t.~范数 $parallel dot.op parallel$ 是 $1 / mu$-强凸的 当且仅当 $f^(*)$ 在 $"dom" \( f^(*) \)$ 上 w.r.t.~对偶范数 $parallel dot.op parallel_(*)$ 是 $mu$-平滑的。
] <smoothing:prop:duality_smoothness>
关于平滑性与强凸性概念的回顾，参见 #link(<optim:sec:function_classes>)[第 16.4 节]。 我们在 #link(<smoothing:tab:conjugates>)[表 14.2] 中给出两个强凸且平滑的共轭对的例子。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#text(size: 9.5pt)[*表 14.2* #h(0.4em) 强凸且平滑的共轭对的例子。]]
#v(0.4em)
#align(center)[#align(center)[#table(
    columns: 6,
    inset: (x: 6pt, y: 9pt),
    align: (left,center,center,center,center,center,),
    table.header([函数], [范数], [定义域], [共轭], [对偶范数], [对偶定义域],),
    table.hline(),
    [$1 / 2 parallel bold(u) parallel_2^2$], [$parallel dot.op parallel_2$], [$bb(R)^M$], [$1 / 2 parallel bold(v) parallel_2^2$], [$parallel dot.op parallel_2$], [$bb(R)^M$],
    [$chevron.l bold(u) \, log bold(u) chevron.r$], [$parallel dot.op parallel_1$], [$triangle.stroked.t^M$], [$upright(l o g s u m e x p) \( bold(v) \)$], [$parallel dot.op parallel_oo$], [$bb(R)^M$],
  )]]
] <smoothing:tab:conjugates>

=== 通过对偶正则化进行平滑
<通过对偶正则化进行平滑>
平滑性与强凸性之间的对偶性提示了一种通用方法， 可以通过进入#strong[对偶]空间来平滑函数 $f : bb(R)^M arrow.r bb(R)$。

+ 计算共轭 $f^(*)$： $ f^(*) \( bold(v) \) colon.eq sup_(bold(u) in "dom" \( f \)) chevron.l bold(u) \, bold(v) chevron.r - f \( bold(u) \) . $

+ 在共轭上添加强凸正则化 $Omega$：

  #eqblock("(14.3)", $ f_Omega^(*) \( bold(v) \) colon.eq f^(*) \( bold(v) \) + Omega \( bold(v) \) . $) <smoothing:eq:regularized_conjugate>

+ 通过计算 $f_Omega^(*)$ 的共轭回到原始空间： $ f_Omega \( bold(u) \) colon.eq f_Omega^(* *) \( bold(u) \) = max_(bold(v) in bb(R)^M) chevron.l bold(u) \, bold(v) chevron.r - f_Omega^(*) \( bold(v) \) . $

注意 $bold(u)$ 和 $bold(v)$ 属于不同的空间，即 $bold(u) in "dom" \( f \)$ 而 $bold(v) in "dom" \( f^(*) \)$。 根据 #link(<smoothing:prop:duality_smoothness>)[命题 14.4]， 如果 $Omega$ 是 $mu$-强凸的，那么 $f_Omega \( bold(u) \)$ 是 $1 / mu$-平滑的。 此外，根据 #link(<duality:prop:conjugate_properties>)[命题 14.2]， 即使 $f$ 是非凸的，$f_Omega \( bold(u) \)$ 也是凸的。 因此，$f_Omega \( bold(u) \)$ 是 $f \( bold(u) \)$ 的一个#strong[平滑且凸的松弛]。

第 $1$ 步和第 $3$ 步最具挑战性，因为它们都要求推导一个共轭。 虽然一般情况下可能不存在解析解， 但在某些简单情形下是存在的，正如我们现在所示。

#thmbox("例", "14.4")[
#strong[通过对偶正则化平滑 $1$-范数]#h(0.5em) 我们重新审视 #link(<smoothing:exm:huber_primal>)[例 14.1]， 这次从对偶的视角出发。 我们希望平滑 $1$-范数 $f \( bold(u) \) colon.eq parallel bold(u) parallel_1 = sum_(j = 1)^M \| u_j \|$。

+ #strong[计算共轭。] 任意范数 $parallel dot.op parallel$ 的共轭是对偶范数单位球 ${ bold(v) in bb(R)^M : parallel bold(v) parallel_(*) lt.eq 1 }$ 的指示函数（参见例如 #cite(<boyd_2004>, form: "prose", supplement: [例 3.26])）。$parallel bold(u) parallel_1$ 的对偶范数 是 $parallel bold(v) parallel_oo$。此外， $ { bold(v) in bb(R)^M : parallel bold(v) parallel_oo lt.eq 1 } = \[ - 1 \, 1 \]^M . $ 回忆 $iota_(cal(C))$ 是 $cal(C)$ 的指示函数， 我们得到 $ f^(*) \( bold(v) \) = iota_(\[ - 1 \, 1 \]^M) \( bold(v) \) . $

+ #strong[添加强凸正则化。] 我们添加二次正则化 $Omega \( bold(v) \) colon.eq 1 / 2 parallel bold(v) parallel_2^2$， 定义 $ f_Omega^(*) \( bold(v) \) colon.eq iota_(\[ - 1 \, 1 \]^M) \( bold(v) \) + Omega \( bold(v) \) . $

+ #strong[回到原始空间。] $ f_Omega \( bold(u) \) = f_Omega^(* *) \( bold(u) \) = chevron.l bold(u) \, bold(v)^star.op chevron.r - Omega \( bold(v)^star.op \) = sum_(i = 1)^M upright(h u b e r) \( u_i \) \, $ 其中 $bold(v)^star.op = upright(c l i p) (bold(u)) colon.eq max (min (bold(u) \, 1) \, - 1)$。

因此我们确实重新得到了 #link(<smoothing:exm:huber_primal>)[例 14.1] 中的 Huber 损失。
] <smoothing:ex:1_norm>
ReLU 函数也可以用类似的方式平滑，我们将在 #link(<smoothing:sec:relu>)[第 14.4 节] 中更详细地讨论。

对偶方法使我们能够轻松地用原函数来界定平滑后的函数。

#thmbox("命题", "14.5")[
#strong[界定平滑后的函数]#h(0.5em) 设 $f$ 是一个闭凸函数。 设 $Omega$ 是一个凸函数。 如果 $Omega$ 满足：对所有 $bold(v) in "dom" \( Omega \)$， $cal(L)_Omega lt.eq Omega \( bold(v) \) lt.eq cal(U)_Omega$， 那么对所有 $bold(u) in bb(R)^M$， $ f \( bold(u) \) - cal(U)_Omega lt.eq f_Omega \( bold(u) \) lt.eq f \( bold(u) \) - cal(L)_Omega . $
] <smoothing:prop:bounds>
#block[
#strong[证明.] 定义 $ bold(v)^star.op & colon.eq "arg max"_(bold(v) in bb(R)^M) chevron.l bold(u) \, bold(v) chevron.r - f^(*) \( bold(v) \)\
bold(v)_Omega^star.op & colon.eq "arg max"_(bold(v) in bb(R)^M) chevron.l bold(u) \, bold(v) chevron.r - f_Omega^(*) \( bold(v) \) \, $ 其中我们回忆 $f_Omega^(*) colon.eq f^(*) + Omega$。 于是对所有 $bold(u) in bb(R)^M$，我们有 $ f_Omega \( bold(u) \) & = chevron.l bold(u) \, bold(v)_Omega^star.op chevron.r - f_Omega^(*) \( bold(v)_Omega^star.op \)\
 & gt.eq chevron.l bold(u) \, bold(v)^star.op chevron.r - f_Omega^(*) \( bold(v)^star.op \)\
 & = chevron.l bold(u) \, bold(v)^star.op chevron.r - f^(*) \( bold(v)^star.op \) - Omega \( bold(v)^star.op \)\
 & = f^(* *) \( bold(u) \) - Omega \( bold(v)^star.op \)\
 & = f \( bold(u) \) - Omega \( bold(v)^star.op \) \, $ 类似地， $ f \( bold(u) \) - Omega \( bold(v)_Omega^star.op \) & = chevron.l bold(u) \, bold(v)^star.op chevron.r - f^(*) \( bold(v)^star.op \) - Omega \( bold(v)_Omega^star.op \)\
 & gt.eq chevron.l bold(u) \, bold(v)_Omega^star.op chevron.r - f_Omega^(*) \( bold(v)_Omega^star.op \)\
 & = f_Omega^(* *) \( bold(u) \)\
 & = f_Omega \( bold(u) \) . $ 结合上述两式以及 对所有 $bold(v) in "dom" \( Omega \)$ 的 $cal(L)_Omega lt.eq Omega \( bold(v) \) lt.eq cal(U)_Omega$， 我们得到 $ f \( bold(u) \) - cal(U)_Omega & lt.eq f \( bold(u) \) - Omega \( bold(v)^star.op \)\
 & lt.eq f_Omega \( bold(u) \)\
 & lt.eq f \( bold(u) \) - Omega \( bold(v)_Omega^star.op \)\
 & lt.eq f \( bold(u) \) - cal(L)_Omega . $~◻

]
#thmbox("注", "14.1")[
#strong[梯度几乎处处可微]#h(0.5em) 由 #link(<duality:prop:conjugate_properties>)[命题 14.2] 可知，$f_Omega \( bold(u) \)$ 的梯度等于 $ nabla f_Omega \( bold(u) \) = "arg max"_(bold(v) in bb(R)^M) chevron.l bold(u) \, bold(v) chevron.r - f_Omega^(*) \( bold(v) \) . $ 若 $Omega$ 是强凸的，则 $f_Omega$ 是光滑的，即 $nabla f_Omega$ 是 Lipschitz 连续的。 由 #link(<diff:sec:rademacher>)[第 2.7.1 小节] 中回顾的 Rademacher 定理， $nabla f_Omega$ 便几乎处处可微（也就是说，$f_Omega$ 几乎处处二阶可微）。 我们将在后文利用这一性质来定义阶跃函数与 argmax 算子的几乎处处可微的连续松弛。
] <smoothing:rem:grad_diff_ae>
=== 原始正则化与对偶正则化的等价性
<原始正则化与对偶正则化的等价性>
到目前为止，我们介绍了获得函数 $f$ 的光滑近似的两种方法。 第一种方法基于下确卷积 $f square.stroked.tiny R$，其中 $R : "dom" \( f \) arrow.r bb(R)$ 表示原始正则化。 第二种方法基于用某个对偶正则化 $Omega$ 对 $f$ 的勒让德-芬切尔变换（凸共轭）$f^(*)$ 进行正则化， 从而定义 $f_Omega = \( f^(*) + Omega \)^(*)$。 事实证明，这两种方法是等价的。

#thmbox("命题", "14.6")[
#strong[原始正则化与对偶正则化的等价性]#h(0.5em) 设 $f : bb(R)^M arrow.r bb(R) union { oo }$ 与 $R : bb(R)^M arrow.r bb(R) union { oo }$ 均为凸的且是闭的。 那么， $f_Omega = \( f^(*) + Omega \)^(*) = f square.stroked.tiny R$， 其中 $Omega = R^(*)$。
]
#block[
#strong[证明.] 我们有 $ f_Omega \( bold(u) \) = \( f^(*) + Omega \)^(*) \( bold(u) \) = sup_(bold(v) in "dom" \( f^(*) \)) chevron.l bold(u) \, bold(v) chevron.r - f^(*) \( bold(v) \) - Omega \( bold(v) \) . $ 若 $h_1$ 与 $h_2$ 是凸的，则有 $\( h_1 + h_2 \)^(*) = h_1^(*) square.stroked.tiny h_2^(*)$ @beck_2017[Theorem 4.17]。取 $h_1 = f^(*)$ 与 $h_2 = Omega = R^(*)$， 并利用 $f^(* *) = f$ 与 $R^(* *) = R$（因为二者均为凸且闭，见 #link(<duality:prop:conjugate_properties>)[命题 14.2]）， 即得所需结论。~◻

]
特别地，当 $Omega = 1 / 2 parallel dot.op parallel_2^2 = Omega^(*)$ 时， 这表明 Moreau 包络可以等价地写为 $ upright(e n v)_f = f_Omega = f_(Omega^(*)) . $ 鉴于原始方法与对偶方法之间的等价性， 采用哪一种方法主要取决于具体情形下数学上或算法上的便利性。

在本书中，我们关注平滑技术在可微编程中的应用。 关于在非光滑优化中的应用， 参见 #cite(<nesterov_2005_smooth>, form: "prose")@beck_2012_smoothing。

=== 正则化的尺度
<正则化的尺度>
#heading(level: 4, numbering: none)[对偶方法]
<对偶方法>
若 $Omega$ 是 $1$-强凸的，则 $f_Omega$ 是原函数 $f$ 的 $1$-光滑 近似。为了控制近似的平滑程度，我们用 $epsilon Omega$（其中 $epsilon > 0$）进行正则化，定义 $ f_(epsilon Omega) \( bold(u) \) colon.eq \( f^(*) + epsilon Omega \)^(*) \( bold(u) \) = sup_(bold(v) in "dom" \( f^(*) \)) chevron.l bold(u) \, bold(v) chevron.r - f^(*) \( bold(v) \) - epsilon Omega \( bold(v) \) . $ 因此，梯度由下式给出： $ nabla f_(epsilon Omega) \( bold(u) \) = "arg max"_(bold(v) in "dom" \( f^(*) \)) chevron.l bold(u) \, bold(v) chevron.r - f^(*) \( bold(v) \) - epsilon Omega \( bold(v) \) . $ 这一表述对任意闭凸的 $f$ 都成立。 平滑所引入的近似误差可利用 #link(<smoothing:prop:bounds>)[命题 14.5] 来量化。若 $cal(L)_Omega lt.eq Omega \( bold(v) \) lt.eq cal(U)_Omega$ 对所有 $bold(v) in "dom" \( Omega \)$ 成立， 则有 $ f \( bold(u) \) - epsilon cal(U)_Omega lt.eq f_(epsilon Omega) \( bold(u) \) lt.eq f \( bold(u) \) - epsilon cal(L)_Omega . $

#thmbox("注", "14.2")[
#strong[齐次情形]#h(0.5em) 在 $f$ 是 $1$ 次正齐次函数（例如某个范数）的特殊情形下， 其共轭 $f^(*)$ 是满足 $f^(*) = epsilon f^(*)$ 的示性函数。在这一特定情形下，我们得到如下尺度关系： $ f_(epsilon Omega) \( bold(u) \) & = epsilon f_Omega \( bold(u) \/ epsilon \)\
nabla f_(epsilon Omega) \( bold(u) \) & = nabla f_Omega \( bold(u) \/ epsilon \) . $
]
#heading(level: 4, numbering: none)[原始方法]
<原始方法>
按照 #link(<smoothing:def:moreau_env>)[定义 14.2]， 如果我们使用对偶正则化 $epsilon Omega$，其中 $epsilon > 0$ 控制正则化强度， 并假设 $f$ 是凸的，那么相应的原始正则化为 $R = epsilon Omega^(*) \( dot.op \/ epsilon \)$， 且有 $ f_(epsilon Omega) = f square.stroked.tiny epsilon Omega^(*) \( dot.op \/ epsilon \) . $ 在 $Omega \( bold(v) \) = 1 / 2 parallel bold(v) parallel_2^2$ 的特殊情形下， 我们有 $ R \( bold(u) \) = epsilon / 2 parallel bold(u) \/ epsilon parallel_2^2 = frac(1, 2 epsilon) parallel bold(u) parallel_2^2 = 1 / epsilon Omega \( bold(u) \) . $ 因此我们得到 $ f_(epsilon Omega) = f square.stroked.tiny 1 / epsilon Omega = 1 / epsilon \( epsilon f square.stroked.tiny Omega \) = 1 / epsilon upright(e n v)_(epsilon f) . $

=== 广义熵
<smoothing:sec:entropies>
当 $bold(pi) in triangle.stroked.t^M$ 是离散概率分布时， 对偶正则化 $Omega \( bold(pi) \)$ 的一个自然选择是负熵函数， 也称为 #strong[negentropy]（负熵）。 由于负熵在平滑 max 算子中扮演着重要角色， 我们在此对它们进行详细讨论。

#heading(level: 4, numbering: none)[信息量与熵]
<信息量与熵>
熵函数度量一个随机变量（等价地，一个分布）的"惊讶"程度。 要定义熵，我们必须首先定义事件 $E$ 的#strong[信息量] $I \( E \)$。 这类函数返回的值在事件概率为 $1$ 时应为 $0$，因为此时毫无惊讶。 反之，当事件概率为 $0$ 时，信息量应达到其最大值，因为这是最令人惊讶的。 此外，事件 $E$ 发生的概率越大，它就越不令人惊讶。 因此，当 $p \( E \)$ 增大时，$I \( E \)$ 应当减小。 通过重载记号，我们也把随机变量 $Y$ 的取值 $y$ 的信息量写成事件 ${ Y = y }$ 的信息量， $ I \( y \) colon.eq I \( { Y = y } \) . $

给定一个信息量函数，我们便可以把随机变量 $Y in cal(Y)$ 的#strong[熵] $H \( Y \)$ 定义为期望信息量， $ H \( Y \) colon.eq bb(E) \[ I \( Y \) \] . $ 信息量的不同定义会导致熵的不同定义。

#heading(level: 4, numbering: none)[香农熵]
<香农熵>
满足上述准则的信息量定义是 $ I \( E \) colon.eq log (frac(1, p \( E \))) = - log p \( E \) . $ 事实上，$- log 1 = 0$，$- log 0 = oo$，且 $- log$ 在 $\( 0 \, 1 \]$ 上是递减函数。 采用这一信息量定义便得到#strong[香农熵]（Shannon's entropy）@shannon_1948 $ H \( Y \) = bb(E) \[ I \( Y \) \] = - sum_(y in cal(Y)) p \( y \) log p \( y \) . $ 因此，我们可以将离散概率分布 $bold(pi) in triangle.stroked.t^M$ 的香农熵定义为 $ H \( bold(pi) \) = - sum_(i = 1)^M pi_i log pi_i = - chevron.l bold(pi) \, log bold(pi) chevron.r $ 并使用相应的负熵作为正则化 $ Omega \( bold(pi) \) = - H \( bold(pi) \) = chevron.l bold(pi) \, log bold(pi) chevron.r . $ 该函数在 $triangle.stroked.t^M$ 上 w.r.t.~$parallel dot.op parallel_1$ 是强凸的。 然而，它在 $bb(R)_(+)^M$ 上不是强凸的，因为这不是一个有界集；例如参见 @blondel_2019[Proposition 2]。 由于 $Omega$ 在 #link(<smoothing:eq:regularized_conjugate>)[式 (14.3)] 中被加到 $f^(*)$ 上， 因此当 $"dom" \( f^(*) \) subset.eq triangle.stroked.t^M$ 时，我们可以用这一 $Omega$ 的选择来平滑函数 $f$。

#heading(level: 4, numbering: none)[基尼熵]
<基尼熵>
作为替代方案，我们可以将信息量定义为 $ I \( E \) = 1 / 2 \( 1 - p \( E \) \) . $ $1 / 2$ 这个因子是为了后面数学上的方便。 这同样满足信息量函数的准则。事实上， i) 当 $p \( E \) = 1$ 时，$I \( E \) = 0$； ii) 当 $p \( E \) = 0$ 时，$I \( E \)$ 取得最大值 $1 / 2$； iii) 该函数 w.r.t.~$p \( E \)$ 是递减的。 采用这一信息量定义便得到#strong[基尼熵]（Gini's entropy），又称基尼指数（Gini index）@gini_index $ H \( Y \) = bb(E) \[ I \( Y \) \] = 1 / 2 sum_(y in cal(Y)) p \( y \) \( 1 - p \( y \) \) . $ 我们可以用基尼负熵为所有 $bold(pi) in triangle.stroked.t^M$ 定义 $ Omega \( bold(pi) \) = 1 / 2 chevron.l bold(pi) \, bold(pi) - "𝟏" chevron.r = 1 / 2 \( parallel bold(pi) parallel_2^2 - 1 \) . $ 该函数在 $bb(R)^M$ 上 w.r.t.~$parallel dot.op parallel_2$ 是强凸的。 因此，当 $"dom" \( f^(*) \) subset.eq bb(R)^M$ 时，我们可以用这一 $Omega$ 的选择来平滑函数 $f$。 这意味着用基尼熵可以平滑的函数集合比用香农熵可以平滑的函数集合更大。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/smoothing/fig/entropies.pdf", width: 172.0pt)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 14.5* #h(0.4em) 分布 $bold(pi) = \( pi \, 1 - pi \) in triangle.stroked.t^2$（$pi in \[ 0 \, 1 \]$）的 Tsallis 熵。 熵是一个非负的凹函数，在均匀分布（此处为 $\( 0.5 \, 0.5 \)$）处取得最大值。 负熵（negentropy）可以用作对偶正则化函数 $Omega$，当 $"dom" \( f^(*) \) subset.eq triangle.stroked.t^M$ 时用来平滑函数 $f$。]]
] <smoothing:fig:entropies>

#heading(level: 4, numbering: none)[Tsallis 熵]
<tsallis-熵>
给定 $alpha gt.eq 1$，一个更一般的信息量定义是 $ I \( E \) = frac(1, alpha \( alpha - 1 \)) \( 1 - p \( E \)^(alpha - 1) \) . $ 采用这一定义便得到 #strong[Tsallis 熵]（Tsallis entropy）@tsallis_1988 $ H \( Y \) = bb(E) \[ I \( Y \) \] = frac(1, alpha \( alpha - 1 \)) sum_(y in cal(Y)) p \( y \) \( 1 - p^(alpha - 1) \( y \) \) . $ Tsallis 熵在极限 $alpha arrow.r 1$ 时退化为香农熵，在 $alpha = 2$ 时退化为基尼熵。 我们可以用 Tsallis 负熵为所有 $bold(pi) in triangle.stroked.t^M$ 定义 $ Omega \( bold(pi) \) = frac(1, alpha \( alpha - 1 \)) chevron.l bold(pi) \, bold(pi)^(alpha - 1) - "𝟏" chevron.r = frac(1, alpha \( alpha - 1 \)) \( parallel bold(pi) parallel_alpha^alpha - 1 \) \, $ 其中 $parallel bold(v) parallel_p$ 是 $p$-范数（$p gt.eq 1$） $ parallel bold(v) parallel_p colon.eq (sum_(i = 1)^M v_i^p)^(1 / p) \, $ 于是 $ parallel bold(v) parallel_p^p = sum_(i = 1)^M v_i^p . $ $alpha arrow.r 1$（香农熵）、$alpha = 1.5$ 以及 $alpha = 2$（基尼熵）的 Tsallis 熵 示于 #link(<smoothing:fig:entropies>)[图 14.5] 和 #link(<smoothing:fig:entropies_contours>)[图 14.6]。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/smoothing/fig/entropies_contours.pdf", width: 172.0pt)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 14.6* #h(0.4em) 概率单纯形上 Tsallis 熵的等高线图。]]
] <smoothing:fig:entropies_contours>

#heading(level: 4, numbering: none)[广义熵的定义与性质]
<广义熵的定义与性质>
到目前为止，我们看到了如何将熵定义为期望信息量。 然而，广义熵 @degroot_1962@grunwald2004game 并不一定需要采取这种形式。 我们遵循 #cite(<blondel_2020>, form: "prose") 的定义。

#thmbox("定义", "14.4")[
#strong[熵函数]#h(0.5em) 函数 $H : triangle.stroked.t^M arrow.r bb(R)_(+)$ 是一个熵，如果

+ $H \( bold(pi) \) = 0$ 若 $bold(pi) in { bold(e)_1 \, dots.h \, bold(e)_M }$，

+ $H$ 是严格凹的，

+ $H \( P bold(pi) \) = H \( bold(pi) \)$ 对任意置换矩阵 $P$ 成立。
]
这一定义蕴含 $H$ 是非负的，且被均匀分布唯一最大化 @blondel_2020[Proposition 4]。 这正是我们对熵函数的期望。 一个例子是平方 $p$-范数熵 @blondel_2020 $ H \( bold(pi) \) = 1 / 2 - 1 / 2 parallel bold(pi) parallel_p^2 . $ 由于平方 $p$-范数在 $p in \( 1 \, 2 \]$ 时是强凸的 @ball2002sharp， 该熵在 $p in \( 1 \, 2 \]$ 时是强凹的， 因此可以用来平滑函数。

现在我们说明如何应用这些技术来计算平滑的 ReLU 与平滑的 max 算子， 以及阶跃函数和 argmax 算子的连续松弛。

== 平滑的 ReLU 函数
<smoothing:sec:relu>
为了展示本章所讨论的平滑技术的应用，我们首先解释如何平滑 ReLU 函数。 ReLU 函数定义为 $ upright(r e l u) \( u \) colon.eq cases(delim: "{", u & upright(" 若 ") u gt.eq 0, 0 & upright(" 否则 ")) = max \( u \, 0 \) . $ 我们回顾一下，为了用对偶方法平滑函数 $f$， 我们先计算其共轭 $f^(*)$，向其加入正则化 $Omega$ 得到 $f_Omega^(*) colon.eq f^(*) + Omega$， 然后通过计算 $f_Omega^(* *)$ 得到 $f_Omega$。

这里，我们希望平滑 $f = upright(r e l u)$。 其凸共轭为 $ upright(r e l u)^(*) \( pi \) = iota_(\[ 0 \, 1 \]) \( pi \) = cases(delim: "{", 0 & upright(" 若 ") pi in \[ 0 \, 1 \], oo & upright(" 若 ") pi in.not \[ 0 \, 1 \]) . $ 为了理解原因，我们观察到

#eqblock("(14.4)", $ upright(r e l u) \( u \) = max_(pi in \[ 0 \, 1 \]) u dot.op pi = max_(pi in { 0 \, 1 }) u dot.op pi = cases(delim: "{", u & upright(" 若 ") u gt.eq 0, 0 & upright(" 否则")) . $) <smoothing:eq:relu_variational_form>

事实上，由于目标函数关于 $pi$ 是线性的， 最大值在 $\[ 0 \, 1 \]$ 的某个极点处取得， 因此我们可以把约束 $pi in \[ 0 \, 1 \]$ 替换为 $pi in { 0 \, 1 }$。 这表明 ReLU 恰好是 $\[ 0 \, 1 \]$ 的支撑函数。 由于支撑函数的共轭是指示函数， 我们确实得到 $upright(r e l u)^(*) = iota_(\[ 0 \, 1 \])$。 于是我们有 $ upright(r e l u)_Omega^(*) \( pi \) = upright(r e l u)^(*) \( pi \) + Omega \( pi \) = iota_(\[ 0 \, 1 \]) \( pi \) + Omega \( pi \) $ 并且对于某种 $Omega$ 的选择，我们需要能够计算 $ upright(r e l u)_Omega \( u \) & = max_(pi in bb(R)) u dot.op pi - \( iota_(\[ 0 \, 1 \]) \( pi \) + Omega \( pi \) \)\
 & = max_(pi in \[ 0 \, 1 \]) u dot.op pi - Omega \( pi \) . $

#heading(level: 4, numbering: none)[softplus 函数]
<softplus-函数>
如果我们使用正则项 $Omega \( pi \) = pi log pi + \( 1 - pi \) log \( 1 - pi \)$， 它来自使用香农负熵 $chevron.l bold(pi) \, log bold(pi) chevron.r$，其中 $bold(pi) = \( pi \, 1 - pi \)$， 我们得到 $ upright(r e l u)_Omega \( u \) = upright(s o f t p l u s) \( u \) = log \( 1 + exp \( u \) \) . $ 这一结果是 #link(<smoothing:prop:softmax_analytical_expression>)[命题 14.9] 的特例。

#heading(level: 4, numbering: none)[sparseplus 函数]
<sparseplus-函数>
如果我们使用正则项 $Omega \( bold(pi) \) = pi \( pi - 1 \)$， 它来自使用基尼负熵 $1 / 2 chevron.l bold(pi) \, bold(pi) - "𝟏" chevron.r$， 其中 $bold(pi) = \( pi \, 1 - pi \)$， 我们得到 $ upright(r e l u)_Omega \( u \) = upright(s p a r s e p l u s) \( u \) = cases(delim: "{", 0 \, & u lt.eq - 1, 1 / 4 \( u + 1 \)^2 \, & - 1 < u < 1, u \, & u gt.eq 1) . $ softplus 与 sparseplus 的比较见 #link(<smoothing:fig:activ_sig>)[图 14.8]（左图）。

== 平滑的 max 算子
<smoothing:sec:max_argmax>
作为本章所讨论的平滑技术的一个更精细的应用，我们解释如何对 max 算子进行平滑。 平滑的 max 算子将平滑的 ReLU 函数作为特例包含在内。

=== 定义与性质
<定义与性质>
稍微重载一下记号， 给定向量 $bold(u) = \( u_1 \, dots.h \, u_M \) in bb(R)^M$， 我们将其最大值定义为 $ upright(m a x) \( bold(u) \) colon.eq max_(j in \[ M \]) u_j . $ 为了得到 $max$ 的平滑近似 $max_Omega$， 我们再次应用对偶方法。 $max$ 的共轭为 $ upright(m a x)^(*) \( bold(pi) \) = iota_(triangle.stroked.t^M) \( bold(pi) \) . $ 要理解原因，我们注意到概率单纯形 $triangle.stroked.t^M$ 的顶点是 标准基向量 $bold(e)_1 \, dots.h \, bold(e)_M$。 由于目标函数是线性的， 于是我们有 $ max \( bold(u) \) = max_(bold(pi) in triangle.stroked.t^M) chevron.l bold(u) \, bold(pi) chevron.r = max_(bold(pi) in { bold(e)_1 \, dots.h \, bold(e)_M }) chevron.l bold(u) \, bold(pi) chevron.r . $ 换言之，max 算子正是 $triangle.stroked.t^M$ 的支撑函数。 由于支撑函数的共轭是指示函数，我们确实得到 $upright(m a x)^(*) = iota_(triangle.stroked.t^M)$。 因此我们可以写成 $ upright("max")_Omega^(*) \( bold(pi) \) = upright("max")^(*) \( bold(pi) \) + Omega \( bold(pi) \) = Omega \( bold(pi) \) + iota_(triangle.stroked.t^M) \( bold(pi) \) $ 以及 $ upright(m a x)_Omega \( bold(u) \) & = \( Omega + iota_(triangle.stroked.t^M) \)^(*) \( bold(u) \)\
 & = max_(bold(pi) in bb(R)^M) chevron.l bold(u) \, bold(pi) chevron.r - \( Omega \( bold(pi) \) + iota_(triangle.stroked.t^M) \( bold(pi) \) \)\
 & = max_(bold(pi) in triangle.stroked.t^M) chevron.l bold(u) \, bold(pi) chevron.r - Omega \( bold(pi) \) . $ 平滑的 max 算子 $max_Omega$ 在神经网络中很有用，例如作为平滑的最大池化层。 其性质已在 @mensch_2018[Lemma 1] 中研究过，为方便起见我们在此回顾。

#thmbox("命题", "14.7")[
#strong[$max_Omega$ 的性质]#h(0.5em) 以下性质成立。

+ #strong[界：] 若对所有 $bold(pi) in triangle.stroked.t^M$ 都有 $cal(L)_Omega lt.eq Omega \( bold(pi) \) lt.eq cal(U)_Omega$， 则对所有 $bold(u) in bb(R)^M$ 都有 $max \( bold(u) \) - cal(U)_Omega lt.eq upright("max")_Omega \( bold(u) \) lt.eq max \( bold(u) \) - cal(L)_Omega$。

+ #strong[单调性：]若 $bold(u) lt.eq bold(v)$（逐元素）， 则 $upright("max")_Omega \( bold(u) \) lt.eq upright("max")_Omega \( bold(v) \)$。

+ #strong[交换性：] 若对任意置换矩阵 $P$ 和任意 $bold(pi) in triangle.stroked.t^M$ 都有 $Omega \( P bold(pi) \) = Omega \( bold(pi) \)$， 则对任意置换矩阵 $P$ 都有 $upright("max")_Omega \( P bold(u) \) = upright("max")_Omega \( bold(u) \)$。

+ #strong[$+$ 的分配性：] 对所有 $bold(u) in bb(R)^M$ 和所有 $c in bb(R)$， $upright("max")_Omega \( bold(u) + c "𝟏" \) = upright("max")_Omega \( bold(u) \) + c$。
] <smoothing:prop:properties_max_Omega>
这些性质在 @mensch_2018 中被用于构造可微动态规划。 下面我们考虑 $Omega$ 的两种可能选择，它们分别导出 #link(<smoothing:fig:max>)[图 14.7] 所示的 softmax 与 sparsemax 算子。

#heading(level: 4, numbering: none)[平滑的 min 算子]
<平滑的-min-算子>
最小值算子可以用最大值算子表示， 因为对所有 $bold(u) in bb(R)^M$， $ min \( bold(u) \) = - max \( - bold(u) \) . $ 给定一个平滑的 max 算子 $upright(m a x)_Omega$， 我们因此可以方便地定义平滑的 min 算子为 $ upright(m i n)_Omega \( bold(u) \) & colon.eq - upright(m a x)_Omega \( - bold(u) \) . $

=== 归约为求根问题
<归约为求根问题>
对于一般的强凸正则项 $Omega$，计算 $max_Omega \( bold(u) \)$ 需要求解一个带概率单纯形约束的最大化问题。为方便起见，我们定义记号 $ delta_Omega \( bold(u) \) colon.eq \( Omega + iota_(bb(R)_(+)^M) \)^(*) \( bold(u) \) = max_(bold(v) in bb(R)_(+)^M) chevron.l bold(u) \, bold(v) chevron.r - Omega \( bold(v) \) . $ 下面的命题表明，我们可以把计算 $max_Omega$ 归约为求解一个涉及 $delta_Omega$ 的根方程。

#thmbox("命题", "14.8")[
#strong[将 $max_Omega$ 的计算归约为求根问题]#h(0.5em) 假设 $Omega$ 是强凸的。 对所有 $bold(u) in bb(R)^M$， $ upright("max")_Omega \( bold(u) \) & = min_(tau in bb(R)) tau + delta_Omega \( bold(u) - tau "𝟏" \)\
 & = tau^star.op + delta_Omega \( bold(u) - tau^star.op "𝟏" \) $ 且 $ nabla upright("max")_Omega \( bold(u) \) = nabla delta_Omega \( bold(u) - tau^star.op "𝟏" \) \, $ 其中 $tau^star.op$ 是上式 $min$ 关于 $tau$ 的解， 它满足根方程 $ chevron.l nabla delta_Omega \( bold(u) - tau^star.op "𝟏" \) \, "𝟏" chevron.r = 1 . $
] <smoothing:prop:reduction_root_finding>
#block[
#strong[证明.] 其思路是保持非负性约束显式不变，而对概率单纯形的等式约束使用拉格朗日乘子。 于是我们有 $ upright("max")_Omega \( bold(u) \) & = max_(bold(v) in triangle.stroked.t^M) chevron.l bold(u) \, bold(v) chevron.r - Omega \( bold(v) \)\
 & = max_(bold(v) in bb(R)_(+)^M) min_(tau in bb(R)) chevron.l bold(u) \, bold(v) chevron.r - Omega \( bold(v) \) - tau \( chevron.l bold(v) \, "𝟏" chevron.r - 1 \)\
 & = min_(tau in bb(R)) tau + max_(bold(v) in bb(R)_(+)^M) chevron.l bold(u) - tau "𝟏" \, bold(v) chevron.r - Omega \( bold(v) \)\
 & = min_(tau in bb(R)) tau + delta_Omega \( bold(u) - tau "𝟏" \) \, $ 其中我们用到了可以交换 $min$ 与 $max$， 因为 $\( bold(u) \, bold(v) \) mapsto chevron.l bold(u) \, bold(v) chevron.r - Omega \( bold(v) \)$ 是凸凹的，且 $bold(v) in triangle.stroked.t^M$ 是仿射约束。 梯度 $nabla delta_Omega \( bold(u) \)$ 由 Danskin 定理得到。 根方程来自计算 $tau mapsto tau + delta_Omega \( bold(u) - tau "𝟏" \)$ 的导数并令其为零。~◻

]
=== softmax 函数
<softmax>
当 $Omega$ 为香农负熵时，我们得到 $max_Omega$ 即 softmax，它已在 #link(<neural_nets:sec:vector_to_scalar>)[第 4.4.2 小节] 中简要讨论过。

#thmbox("命题", "14.9")[
#strong[softmax 的解析表达式]#h(0.5em) 当 $Omega \( bold(pi) \) = chevron.l bold(pi) \, log bold(pi) chevron.r$ 时，我们得到 $ upright(s o f t m a x) \( bold(u) \) & colon.eq upright(m a x)_Omega \( bold(u) \)\
 & = max_(bold(pi) in triangle.stroked.t^M) chevron.l bold(u) \, bold(pi) chevron.r - Omega \( bold(pi) \)\
 & = upright(l o g s u m e x p) \( bold(u) \)\
 & = log sum_(j = 1)^M e^(u_j) . $
] <smoothing:prop:softmax_analytical_expression>
#block[
#strong[证明.] 由于 $"dom" \( Omega \) = bb(R)_(+)^M$， 我们有 $delta_Omega = Omega^(*)$（即非负性约束是冗余的）。 由 #link(<duality:ex:conjugates>)[例 14.2]， 因此有 $delta_Omega \( bold(u) \) = sum_(j = 1)^M exp \( u_j - 1 \)$。 由 #link(<smoothing:prop:reduction_root_finding>)[命题 14.8]， $max_Omega \( bold(u) \) = tau^star.op + delta_Omega \( bold(u) - tau^star.op "𝟏" \)$， 其中 $tau^star.op$ 满足 $chevron.l nabla delta_Omega \( bold(u) - tau^star.op "𝟏" \) \, "𝟏" chevron.r = 1 .$ 由于 $nabla delta_Omega \( bold(u) \) = exp \( bold(u) - "𝟏" \)$， 我们需要求解 $sum_(j = 1)^M exp \( u_j - 1 - tau \) = 1$。 因此我们得到 $tau^star.op + 1 = upright(l o g s u m e x p) \( bold(u) \)$， 从而 $max_Omega \( bold(u) \) = upright(l o g s u m e x p) \( bold(u) \) - 1 + sum_(j = 1)^M exp \( u_j - upright(l o g s u m e x p) \( bold(u) \) \) = upright(l o g s u m e x p) \( bold(u) \)$。~◻

]
由于对所有 $bold(pi) in triangle.stroked.t^M$ 都有 $- log M lt.eq Omega \( bold(pi) \) lt.eq 0$， 根据 #link(<smoothing:prop:properties_max_Omega>)[命题 14.7]，我们得到 对所有 $bold(u) in bb(R)^M$ $ max \( bold(u) \) lt.eq upright(s o f t m a x) \( bold(u) \) lt.eq max \( bold(u) \) + log M . $ softmax 的一个独特性质（并非所有 $max_Omega$ 算子都具备）是它支持#strong[结合律]。

#thmbox("命题", "14.10")[
#strong[softmax 的结合律]#h(0.5em) 对所有 $a \, b \, c in bb(R)$， $ upright("softmax") \( upright("softmax") \( a \, b \) \, c \) = upright("softmax") \( a \, upright("softmax") \( b \, c \) \) . $
]
=== sparsemax 函数
<sparsemax>
另一种选择是，取 $Omega$ 为基尼负熵，便得到 sparsemax @martins_2016@mensch_2018。

#thmbox("命题", "14.11")[
#strong[sparsemax 的变分形式]#h(0.5em) 当 $Omega \( bold(pi) \) = 1 / 2 chevron.l bold(pi) \, bold(pi) - "𝟏" chevron.r$ 时，我们有 $ upright(s p a r s e m a x) \( bold(u) \) & colon.eq upright("max")_Omega \( bold(u) \)\
 & = max_(bold(pi) in triangle.stroked.t^M) chevron.l bold(u) \, bold(pi) chevron.r - Omega \( bold(pi) \)\
 & = chevron.l bold(u) \, bold(pi)^star.op chevron.r - Omega \( bold(pi)^star.op \) $ 其中 $ bold(pi)^star.op = upright(s p a r s e a r g m a x) \( bold(u) \) colon.eq "arg min"_(bold(pi) in triangle.stroked.t^M) parallel bold(u) - bold(pi) parallel_2^2 . $
]
#block[
#strong[证明.] 这源于如下事实：$Omega \( bold(pi) \)$ 在相差一个常数的意义下等于 $1 / 2 parallel bold(pi) parallel_2^2$，再通过配方即可得到。~◻

]
因此，计算 sparsemax 可以使用 sparseargmax（到概率单纯形上的欧几里得投影）作为基本构件。 我们将在 #link(<inf_conv:sec:relaxed_argmax>)[第 14.7 节] 中更详细地讨论如何计算它。 应用 #link(<smoothing:prop:reduction_root_finding>)[命题 14.8] 可给出另一种形式。

#thmbox("命题", "14.12")[
#strong[作为求根问题的 sparsemax]#h(0.5em) 当 $Omega \( bold(pi) \) = 1 / 2 chevron.l bold(pi) \, bold(pi) - "𝟏" chevron.r$ 时，我们有 $ upright(s p a r s e m a x) \( bold(u) \) = upright("max")_Omega \( bold(u) \) = min_(tau in bb(R)) tau + 1 / 2 sum_(i = 1)^M \[ u_i - tau \]_(+)^2 $ 且 $tau^star.op$ 满足 $ sum_(i = 1)^M \[ u_i - tau \]_(+) = 1 . $
]
#block[
#strong[证明.] 首先，我们计算 $delta_Omega \( bold(u) \) = max_(bold(v) in bb(R)_(+)^M) chevron.l bold(u) \, bold(v) chevron.r - Omega \( bold(v) \)$ 的表达式。 将 $bold(v) mapsto chevron.l bold(u) \, bold(v) chevron.r - Omega \( bold(v) \)$ 的梯度置零并做截断，我们 得到 $bold(v)^star.op = \[ bold(u) \]_(+)$。 将 $bold(v)^star.op$ 代回，我们得到 $delta_Omega \( bold(u) \) = 1 / 2 sum_(i = 1)^M \[ u_i \]_(+)^2$。 利用 #link(<smoothing:prop:reduction_root_finding>)[命题 14.8] 即证明了命题的 第一部分。将关于 $tau$ 的导数置零即得到第二部分。~◻

]
可以证明 @duchi@Condat2016，精确解 $tau^star.op$ 由下式得到：

#eqblock("(14.5)", $ tau^star.op = 1 / j^star.op (sum_(i = 1)^(j^star.op) u_(\[ i \]) - 1) \, $) <smoothing:eq:sparsemax_optimal_threshold>

其中 $j^star.op$ 是满足下式的最大 $j in \[ M \]$： $ u_j - 1 / j (sum_(i = 1)^j u_(\[ i \]) - 1) > 0 \, $ 并且我们采用了记号 $u_(\[ 1 \]) gt.eq u_(\[ 2 \]) gt.eq dots.h gt.eq u_(\[ M \])$。 作为替代方案，我们也可以通过二分法或关于 $tau$ 的梯度下降来近似计算 $tau^star.op$。

对于 $bold(pi) in triangle.stroked.t^M$，由于 $1 / M lt.eq lr(bar.v.double bold(pi) bar.v.double)_2^2 lt.eq 1$，我们有 $- frac(M - 1, 2 M) lt.eq Omega \( bold(pi) \) lt.eq 0 .$ 根据 #link(<smoothing:prop:properties_max_Omega>)[命题 14.7]，我们因此得到 对所有 $bold(u) in bb(R)^M$ $ max \( bold(u) \) lt.eq upright(s p a r s e m a x) \( bold(u) \) lt.eq max \( bold(u) \) + frac(M - 1, 2 M) . $

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#grid(columns: 3, align: center, column-gutter: 0.6em, [#image("/images/smoothing/fig/max.pdf", width: 100%)], [#image("/images/smoothing/fig/softmax.pdf", width: 100%)], [#image("/images/smoothing/fig/sparsemax.pdf", width: 100%)])
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 14.7* #h(0.4em) max、softmax 与 sparsemax 函数。max 函数的等高线（对某个常数 $c$，点集 ${ bold(u) in bb(R)^3 : f \( bold(u) \) = c }$，以灰色虚线表示）不光滑。 梯度沿这些等高线在等高线的角点处发生突变。这表明 max 函数并非处处可微，即在点集 ${ bold(u) in bb(R)^3 : u_i = u_j med upright("for any") med i eq.not j }$ 上不可微。而 softmax 与 sparsemax 函数的等高线则是光滑的， 说明它们是 max 函数的光滑对应物。]]
] <smoothing:fig:max>

=== 恢复出平滑的 ReLU 函数
<恢复出平滑的-relu-函数>
以向量 $bold(u) = \( u \, 0 \) in bb(R)^2$ 作为输入， 平滑 max 算子便恢复出平滑的 ReLU： $ upright(m a x)_Omega \( \( u \, 0 \) \) = upright(r e l u)_Psi \( u \) \, $ 其中我们定义了 $Psi \( pi \) colon.eq Omega \( \( pi \, 1 - pi \) \)$。 当 $Omega$ 为香农负熵时， 我们恢复出 $Psi \( pi \) = pi log pi + \( 1 - pi \) log \( 1 - pi \)$； 当 $Omega$ 为基尼负熵时，我们恢复出 $Psi \( pi \) = pi \( pi - 1 \)$，这正是我们用来平滑 ReLU 的函数。

== 松弛的阶跃函数（sigmoid 函数）
<inf_conv:sec:sigmoid>
我们现在转向构造阶跃函数的连续松弛。 二值阶跃函数，又称 Heaviside 阶跃函数，定义为 $ upright(s t e p) \( u \) colon.eq cases(delim: "{", 1 & upright(" if ") u gt.eq 0, 0 & upright(" otherwise")) . $ 由 #link(<smoothing:eq:relu_variational_form>)[式 (14.4)]，其变分形式为 $ upright(s t e p) \( u \) = "arg max"_(pi in \[ 0 \, 1 \]) u dot.op pi . $ 因此我们可以定义松弛 $ upright(s t e p)_Omega \( u \) colon.eq "arg max"_(pi in \[ 0 \, 1 \]) u dot.op pi - Omega \( pi \) . $ 注意，与平滑 ReLU 的情形不同， 这里是正则化的 argmax，而不是正则化的 max。 根据 #link(<smoothing:rem:grad_diff_ae>)[注 14.1]， 强凸的正则化 $Omega$ 保证 $upright(s t e p)_Omega \( u \)$ 是 $u$ 的 Lipschitz 连续函数， 因此至少几乎处处可微， 这与 $upright(s t e p) \( u \)$ 不同。

#heading(level: 4, numbering: none)[logistic 函数]
<logistic-函数>
如果我们使用正则项 $Omega \( pi \) = pi log pi + \( 1 - pi \) log \( 1 - pi \)$， 便可得到闭式解 $ upright(s t e p)_Omega \( u \) = upright(l o g i s t i c) \( u \) colon.eq frac(1, 1 + e^(- u)) = frac(e^u, 1 + e^u) . $ 该函数处处可微。

#heading(level: 4, numbering: none)[稀疏 sigmoid]
<稀疏-sigmoid>
作为另一种选择， 如果我们使用 $Omega \( pi \) = pi \( pi - 1 \)$， 便可得到一个分段线性的 sigmoid， $ upright(s t e p)_Omega \( u \) = upright(s p a r s e s i g m o i d) \( u \) colon.eq cases(delim: "{", 0 \, & u lt.eq - 1, 1 / 2 \( u + 1 \) \, & - 1 < u < 1, 1 \, & u gt.eq 1) . $ 与 logistic 函数不同，它可以精确地取到 $0$ 或 $1$。 然而，该函数有两个不可微的折点。

#heading(level: 4, numbering: none)[平滑 ReLU 函数与 sigmoid 之间的联系]
<平滑-relu-函数与-sigmoid-之间的联系>
事实证明，我们上面介绍的三种 sigmoid（step、logistic、 sparsesigmoid）都等于其对应平滑 ReLU 函数的导数： $ upright(s t e p) \( u \) & = upright(r e l u)' \( u \)\
upright(l o g i s t i c) \( u \) & = upright(s o f t p l u s)' \( u \)\
upright(s p a r s e s i g m o i d) \( u \) & = upright(s p a r s e p l u s)' \( u \) $ 更一般地， $ upright(r e l u)'_Omega \( u \) = upright(s t e p)_Omega \( u \) . $ 这是 Danskin 定理的一个推论； 参见 #link(<diff_opt:exm:conjugate_danskin>)[例 11.2]。 我们在 #link(<smoothing:fig:activ_sig>)[图 14.8] 中展示了平滑 ReLU 函数与松弛阶跃函数（sigmoid）。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/neural_nets/fig/activ_sigmoids.pdf", width: 88%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 14.8* #h(0.4em) 平滑 ReLU 函数与松弛阶跃函数（sigmoid）。对左边的函数求微分 即得到右边的函数。]]
] <smoothing:fig:activ_sig>

== 松弛的 argmax 算子
<inf_conv:sec:relaxed_argmax>
我们现在转向 argmax 算子，它是阶跃函数的推广。 稍微重载一下记号，现在定义 $ upright(a r g m a x) \( bold(u) \) colon.eq phi.alt \( "arg max"_(j in \[ M \]) u_j \) \, $ 其中 $phi.alt \( j \) = upright(o n e h o t) \( j \) = bold(e)_j$ 用于把任意整数 $j in \[ M \]$ 嵌入到 $bb(R)^M$ 中。 按照前面的讨论，我们有变分形式 $ upright(a r g m a x) \( bold(u) \) = "arg max"_(bold(pi) in triangle.stroked.t^M) chevron.l bold(u) \, bold(pi) chevron.r = "arg max"_(bold(pi) in { bold(e)_1 \, dots.h \, bold(e)_M }) chevron.l bold(u) \, bold(pi) chevron.r \, $ 其中第二个等号利用了线性函数在单纯形的某个顶点处取最大值这一事实。这一变分形式启发我们定义如下松弛 $ upright(a r g m a x)_Omega \( bold(u) \) colon.eq "arg max"_(bold(pi) in triangle.stroked.t^M) chevron.l bold(u) \, bold(pi) chevron.r - Omega \( bold(pi) \) . $ 同样，根据 #link(<smoothing:rem:grad_diff_ae>)[注 14.1]， 如果 $Omega$ 是强凸的，那么 $upright(a r g m a x)_Omega \( bold(u) \)$ 至少保证是 $bold(u)$ 的一个几乎处处可微的函数。

与 sigmoid 类似，事实证明这些映射等于其对应平滑 max 算子的梯度： $ upright(a r g m a x)_Omega \( bold(u) \) = nabla upright(m a x)_Omega \( bold(u) \) . $ 这同样是 Danskin 定理的一个推论。

#heading(level: 4, numbering: none)[softargmax 算子]
<softargmax>
当使用香农负熵 $Omega \( bold(pi) \) = chevron.l bold(pi) \, log bold(pi) chevron.r$ 时， 我们得到 $ upright(a r g m a x)_Omega \( bold(u) \) = upright(s o f t a r g m a x) \( bold(u) \) = frac(exp \( bold(u) \), sum_(j = 1)^M exp \( u_j \)) \, $ 它处处可微。

#block[
#strong[证明.] 我们知道 $max_Omega \( bold(u) \) = upright(l o g s u m e x p) \( bold(u) \)$，并且 $nabla max_Omega \( bold(u) \) = upright(a r g m a x)_Omega \( bold(u) \)$。 对 $upright(l o g s u m e x p) \( bold(u) \)$ 求微分即得 $upright(s o f t a r g m a x) \( bold(u) \)$。~◻

]
#heading(level: 4, numbering: none)[sparseargmax 算子]
<sparseargmax>
当使用 Gini 熵 $Omega \( bold(pi) \) = 1 / 2 chevron.l bold(pi) \, bold(pi) - "𝟏" chevron.r$------ 它在相差一个常数的意义下等于 $1 / 2 parallel bold(pi) parallel_2^2$------时， 我们得到 sparseargmax @martins_2016 $ upright(a r g m a x)_Omega \( bold(u) \) & = upright(s p a r s e a r g m a x) \( bold(u) \)\
 & colon.eq "arg max"_(bold(pi) in triangle.stroked.t^M) chevron.l bold(u) \, bold(pi) chevron.r - 1 / 2 chevron.l bold(pi) \, bold(pi) - "𝟏" chevron.r\
 & = "arg max"_(bold(pi) in triangle.stroked.t^M) chevron.l bold(u) \, bold(pi) chevron.r - 1 / 2 parallel bold(pi) parallel_2^2\
 & = "arg min"_(bold(pi) in triangle.stroked.t^M) parallel bold(u) - bold(pi) parallel_2^2 \, $ 这正是到概率单纯形上的欧几里得投影 （另见 #link(<optim:sec:proj_grad>)[第 17.3 节]）。 到概率单纯形 $triangle.stroked.t^M$ 上的欧几里得投影 可以用一个类似于寻找中位数的算法精确计算。 其复杂度为期望时间 $O \( M \)$、最坏情况时间 $O \( M log M \)$ @Brucker1984@michelot@duchi@Condat2016。 计算到概率单纯形上的欧几里得投影 归结为计算 #link(<smoothing:eq:sparsemax_optimal_threshold>)[式 (14.5)] 中给出的 $tau^star.op$。 一旦计算出它，我们便有 $ upright(s p a r s e a r g m a x) \( bold(u) \) = \[ bold(u) - tau^star.op \]_(+) \, $ 正如其名称所示，也如上式所示，sparseargmax 是#strong[稀疏的]，但它只是几乎处处可微。注意该 算子最初被称为 sparsemax @martins_2016，但这是一个 名不副实的称呼，因为它实际上是 argmax 的一个近似。因此，类比 softargmax，我们使用 sparseargmax 这个名称。我们在 #link(<smoothing:fig:argmax_heatmap>)[图 14.9] 和 #link(<smoothing:fig:argmax_3d>)[图 14.10] 中比较了 argmax、 softmax 与 sparseargmax。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#grid(columns: 3, align: center, column-gutter: 0.6em, [#image("/images/smoothing/fig/argmax.pdf", width: 100%)], [#image("/images/smoothing/fig/softargmax.pdf", width: 100%)], [#image("/images/smoothing/fig/sparseargmax.pdf", width: 100%)])
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 14.9* #h(0.4em) 当 $u_1$ 和 $u_2$ 变化时，$upright(a r g m a x) \( bold(u) \)$、$upright(s o f t a r g m a x) \( bold(u) \)$ 和 $upright(s p a r s e a r g m a x) \( bold(u) \)$ 在 $bold(u) = \( u_1 \, u_2 \, 0 \)$ 处的取值。 argmax 是一个分段常数的不连续函数。 softargmax 是一个处处连续且可微的函数，但它总是严格为正，因此是稠密的。 sparseargmax 是一个连续函数，其输出可以是稀疏的， 但它只是一个几乎处处可微的函数。]]
] <smoothing:fig:argmax_heatmap>

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#grid(columns: 3, align: center, column-gutter: 0.6em, [#image("/images/smoothing/fig/3dplot_argmax.png", width: 100%)], [#image("/images/smoothing/fig/3dplot_softargmax.png", width: 100%)], [#image("/images/smoothing/fig/3dplot_sparseargmax.png", width: 100%)])
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 14.10* #h(0.4em) 与 #link(<smoothing:fig:argmax_heatmap>)[图 14.9] 相同，但使用三维图。]]
] <smoothing:fig:argmax_3d>

#heading(level: 4, numbering: none)[松弛的 argmin 算子]
<松弛的-argmin-算子>
argmin 算子可以用 argmax 算子表示为 $ "arg min" \( bold(u) \) = "arg max" \( - bold(u) \) . $ 因此，给定一个松弛的 argmax 算子 $upright(a r g m a x)_Omega$，我们可以通过 $ upright(a r g m i n)_Omega \( bold(u) \) colon.eq upright(a r g m a x)_Omega \( - bold(u) \) . $ 定义一个松弛的 argmin。于是，对所有的 $bold(u) in bb(R)^M$，我们有 $ upright(a r g m i n)_Omega \( bold(u) \) = nabla upright("min")_Omega \( bold(u) \) . $

== 本章小结
<本章小结>
- 当函数 $f$ 不可微（甚至更糟，不连续）时，一种合理的做法是用其平滑近似（或连续松弛）来替代它。

- 我们回顾的第一种方法是 $f$ 与原始正则化 $R$ 之间的下确卷积。 Moreau 包络是其特例，通过取 $R = 1 / 2 parallel dot.op parallel_2^2$ 得到。

- 我们回顾的第二种方法是用某个对偶正则化 $Omega$ 对 $f$ 的凸共轭 $f^(*)$ 进行正则化。 我们看到，当 $R = Omega^(*)$ 时，原始方法与对偶方法是等价的。

- 勒让德-芬切尔变换，又称凸共轭，可以看作函数的一种对偶表示：与其用图 $\( bold(u) \, f \( bold(u) \) \)$（其中 $bold(u) in "dom" \( f \)$）来表示 $f$，我们可以用斜率为 $bold(v)$、截距为 $- f^(*) \( bold(v) \)$ 的切线集合（其中 $bold(v) in "dom" \( f^(*) \)$）来表示它。顾名思义，即使原函数不是凸的，它也是凸的。

- 我们展示了如何应用平滑技术来构造平滑的 ReLU 函数和平滑的 max 算子。我们还证明了，对它们求梯度可以得到广义 sigmoid 函数和 argmax 算子。
