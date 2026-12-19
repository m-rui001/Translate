#import "../template.typ": *

= 对偶
<chap:duality>

在本章中，我们回顾优化中的对偶原理。

== 对偶范数
<duality:sec:dual_norms>
本节介绍对偶范数，因为它们在本书中很有用。

#thmbox("定义", "19.1")[
#strong[对偶范数]#h(0.5em) 给定一个范数 $parallel bold(u) parallel$，其对偶范数为 $ parallel bold(v) parallel_(*) colon.eq max_(parallel bold(u) parallel lt.eq 1) chevron.l bold(u) \, bold(v) chevron.r . $
]
因此，$parallel dot.op parallel$ 的对偶范数是由范数 $parallel dot.op parallel$ 诱导的单位球的#strong[支撑函数]， $ B_(parallel dot.op parallel) colon.eq { bold(u) in bb(R)^D : parallel bold(u) parallel lt.eq 1 } . $ 下面我们给出一些对偶范数对的例子。

#thmbox("例", "19.1")[
#strong[$p$-范数的对偶范数]#h(0.5em) $p$-范数定义为 $ parallel bold(u) parallel_p colon.eq (sum_(j = 1)^D \| u_j \|^p)^(1 \/ p) . $ 其对偶范数为 $parallel bold(v) parallel_q$，其中 $q$ 满足 $1 / p + 1 / q = 1$。 例如，$2$-范数的对偶范数是它自身，因为 $1 / 2 + 1 / 2 = 1$。$1$-范数与 $oo$-范数互为对偶，因为 $1 / 1 + 1 / oo = 1$。
]
对偶范数的定义蕴含了#strong[Cauchy--Schwarz 不等式]的一个推广：对所有 $bold(u) \, bold(v) in bb(R)^D$， $ \| chevron.l bold(u) \, bold(v) chevron.r \| lt.eq parallel bold(u) parallel_(*) parallel bold(v) parallel . $ 参见例如 #cite(<beck_2017>, form: "prose", supplement: [Lemma 1.4])。

#thmbox("命题", "19.1")[
#strong[范数与平方范数的共轭]#h(0.5em) 我们知道支撑函数的共轭是指示函数。因此，若 $f \( bold(u) \) = parallel bold(u) parallel$，则 $ f^(*) \( bold(v) \) = iota_(B_(parallel dot.op parallel)) \( bold(v) \) = cases(delim: "{", 0 & upright("若 ") parallel bold(v) parallel_(*) lt.eq 1, oo & upright("否则 ")) . $ 另一方面，若 $f \( bold(u) \) = 1 / 2 parallel bold(u) parallel^2$，则 $ f^(*) \( bold(v) \) = 1 / 2 parallel bold(v) parallel_(*)^2 . $
]
== Fenchel 对偶
<fenchel-对偶>
本节考虑如下形式的标准目标函数： $ min_(bold(w) in cal(W)) L \( bold(w) \) colon.eq min_(bold(w) in cal(W)) ell \( f \( bold(w) \) \) + R \( bold(w) \) \, $ 其中 $f : cal(W) arrow.r cal(M)$， $ell : cal(M) arrow.r bb(R)$ 且 $R : cal(W) arrow.r bb(R)$。 我们首先证明，这个目标函数（称为#strong[原始问题]）的最小化可以被一个#strong[凹的]最大化目标（称为#strong[对偶问题]）下界，即使原始问题是非凸的。

#thmbox("命题", "19.2")[
#strong[弱对偶]#h(0.5em) 设 $f : cal(W) arrow.r cal(M)$（可能非线性）、 $ell : cal(M) arrow.r bb(R)$（可能非凸） 以及 $R : cal(W) arrow.r bb(R)$（可能非凸）。 则 $ min_(bold(w) in cal(W)) ell \( f \( bold(w) \) \) + R \( bold(w) \) gt.eq max_(bold(alpha) in cal(M)) - R^f \( bold(alpha) \) - ell^(*) \( - bold(alpha) \) \, $ 其中我们使用了共轭 $ ell^(*) \( - bold(alpha) \) colon.eq max_(bold(theta) in cal(M)) chevron.l - bold(alpha) \, bold(theta) chevron.r - ell \( bold(theta) \) $ 以及"广义共轭" $ R^f \( bold(alpha) \) colon.eq max_(bold(w) in cal(W)) chevron.l bold(alpha) \, f \( bold(w) \) chevron.r - R \( bold(w) \) . $ 此外，$ell^(*)$ 和 $R^f$ 都是凸函数。
] <duality:prop:weak_duality>
我们强调，#link(<duality:prop:weak_duality>)[命题 19.2] 中的结果是完全一般的，即它不假设 $f$ 的线性性，也不假设 $ell$ 和 $R$ 的凸性。当然，其代价是：当 $f$ 非线性、$ell$ 和 $R$ 非凸时，$R^f$ 和 $ell^(*)$ 通常难以计算。

#block[
#strong[证明.] $  & min_(bold(w) in cal(W)) ell \( f \( bold(w) \) \) + R \( bold(w) \)\
== & min_(bold(w) in cal(W)\
bold(theta) in cal(M)) ell \( bold(theta) \) + R \( bold(w) \) quad upright("约束为") quad bold(theta) = f \( bold(w) \)\
== & min_(bold(w) in cal(W)\
bold(theta) in cal(M)) max_(bold(alpha) in cal(M)) ell \( bold(theta) \) + R \( bold(w) \) + chevron.l bold(alpha) \, bold(theta) - f \( bold(w) \) chevron.r\
gt.eq & max_(bold(alpha) in cal(M)) min_(bold(w) in cal(W)\
bold(theta) in cal(M)) ell \( bold(theta) \) + R \( bold(w) \) + chevron.l bold(alpha) \, bold(theta) - f \( bold(w) \) chevron.r\
== & max_(bold(alpha) in cal(M)) min_(bold(w) in cal(W)) chevron.l bold(alpha) \, - f \( bold(w) \) chevron.r + R \( bold(w) \) + min_(bold(theta) in cal(M)) ell \( bold(theta) \) + chevron.l bold(alpha) \, bold(theta) chevron.r\
== & max_(bold(alpha) in cal(M)) - max_(bold(w) in cal(W)) chevron.l bold(alpha) \, f \( bold(w) \) chevron.r - R \( bold(w) \) - max_(bold(theta) in cal(M)) chevron.l - bold(alpha) \, bold(theta) chevron.r - ell \( bold(theta) \)\
== & max_(bold(alpha) in cal(M)) - R^f \( bold(alpha) \) - ell^(*) \( - bold(alpha) \) . $~◻

]
当 $f \( bold(w) \) = A bold(w)$（其中 $A$ 是线性映射），且 $ell$ 与 $R$ 均为凸函数时，我们可以陈述一个强得多的结果。

#thmbox("命题", "19.3")[
#strong[强对偶]#h(0.5em) 设 $A$ 是从 $cal(W)$ 到 $cal(M)$ 的线性映射。 设 $ell : cal(M) arrow.r bb(R)$ 与 $R : cal(W) arrow.r bb(R)$ 为凸函数。 设 $A^(*)$ 表示 $A$ 的伴随（#link(<diff:sec:jvp_vjp>)[第 2.3 节]）。 则 $ min_(bold(w) in cal(W)) ell \( A bold(w) \) + R \( bold(w) \) = max_(bold(alpha) in cal(M)) - R^(*) \( A^(*) bold(alpha) \) - ell^(*) \( - bold(alpha) \) . $ 此外，原始问题的解满足 $ bold(w)^star.op in "arg max"_(bold(w) in cal(W)) chevron.l A bold(alpha)^star.op \, bold(w) chevron.r - R \( bold(w) \) . $ 当 $R$ 严格凸时，原始问题的解由下式唯一确定： $ bold(w)^star.op = nabla R^(*) \( A^(*) bold(alpha)^star.op \) . $
] <duality:prop:strong_duality>
#block[
#strong[证明.] 由于 $f \( bold(w) \) = A bold(w)$，我们有 $ R^f \( bold(alpha) \) & colon.eq max_(bold(w) in cal(W)) chevron.l bold(alpha) \, f \( bold(w) \) chevron.r - R \( bold(w) \)\
 & = max_(bold(w) in cal(W)) chevron.l bold(alpha) \, A bold(w) chevron.r - R \( bold(w) \)\
 & = max_(bold(w) in cal(W)) chevron.l A^(*) bold(alpha) \, bold(w) chevron.r - R \( bold(w) \)\
 & = R^(*) \( A^(*) bold(alpha) \) . $ 此外，#link(<duality:prop:weak_duality>)[命题 19.2] 证明中的不等式在此处成为等式，因为该 $min max$ 是针对一个凸-凹函数的。~◻

]
#link(<duality:prop:strong_duality>)[命题 19.3] 中的最大化问题称为 #strong[Fenchel 对偶]。由强对偶性，最大值与最小值相等。因此我们可以选择等价地求解对偶问题而非原始问题。当空间 $cal(M)$ 小于 $cal(W)$ 时，这可能是有利的。

现在我们应用 Fenchel 对偶来得到正则化多分类线性分类的对偶。

#thmbox("例", "19.2")[
#strong[可分离损失函数之和]#h(0.5em) 当损失为 $ell \( bold(theta) \) colon.eq sum_(i = 1)^N ell_i \( bold(theta)_i \)$， 其中 $bold(theta) = A bold(w) = \( A_1 bold(w) \, dots.h \, A_N bold(w) \) in cal(M)^N$ 且 $A_i$ 是从 $cal(W)$ 到 $cal(M)$ 的线性映射时， 我们得到 $ min_(bold(w) in cal(W)) sum_(i = 1)^N ell_i \( A_i bold(w) \) + R \( bold(w) \) = max_(bold(alpha) in cal(M)^N) - R^(*) \( A^(*) bold(alpha) \) - sum_(i = 1)^N ell_i^(*) \( - bold(alpha)_i \) \, $ 其中 $A^(*) bold(alpha) = \( A_1^(*) bold(alpha)_1 \, dots.h \, A_N^(*) bold(alpha)_N \)$。 通常，我们定义 $ A_i bold(w) colon.eq bold(W) bold(x)_i \, $ 其中 $bold(W) in bb(R)^(M times D)$ 是 $bold(w) in cal(W)$ 的重排版本， $bold(x)_i in bb(R)^D$ 是一个训练样本，$M$ 是类别数。 此时，我们有 $ A_i^(*) bold(alpha)_i = bold(alpha)_i bold(x)_i^top . $
]
损失函数共轭的例子见 #link(<duality:tab:loss_conjugates>)[表 19.1]。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#text(size: 9.5pt)[*表 19.1* #h(0.4em) 损失函数共轭的例子。 对于回归损失（平方损失、绝对值损失），其中 $bold(y)_i in bb(R)^M$， 我们定义 $bold(t)_i = phi.alt \( bold(y)_i \) = bold(y)_i$。 对于分类损失（logistic 损失、感知机损失、合页损失），其中 $y_i in \[ M \]$， 我们定义 $bold(t)_i = phi.alt \( y_i \) = bold(e)_(y_i)$。 为了简化某些表达式，我们定义了变量替换 $bold(mu)_i colon.eq bold(y)_i - bold(alpha)_i$。]]
#v(0.4em)
#align(center)[#align(center)[#table(
    columns: 3,
    align: (left,center,center,),
    table.header([~], [$ell_i \( bold(theta)_i \)$], [$ell_i^(*) \( - bold(alpha)_i \)$],),
    table.hline(),
    [平方损失], [$1 / 2 parallel bold(theta)_i - bold(t)_i parallel_2^2$], [$1 / 2 parallel bold(alpha)_i parallel_2^2 - chevron.l bold(t)_i \, bold(alpha)_i chevron.r$],
    [绝对值损失], [$parallel bold(theta)_i - bold(t)_i parallel_1$], [$iota_(\[ - 1 \, 1 \]^M) \( bold(alpha)_i \) - chevron.l bold(t)_i \, bold(alpha)_i chevron.r$],
    [Logistic 损失], [$upright(L S E) \( bold(theta)_i \) - chevron.l bold(theta)_i \, bold(t)_i chevron.r$], [$chevron.l bold(mu)_i \, log bold(mu)_i chevron.r + iota_(triangle.stroked.t^M) \( bold(mu)_i \)$],
    [感知机损失], [$max_(j in \[ M \]) theta_(i \, j) - theta_(i \, y_i)$], [$iota_(triangle.stroked.t^M) \( bold(mu)_i \)$],
    [合页损失], [$max_(j in \[ M \]) \[ j eq.not y_i \] + theta_(i \, j) - theta_(i \, y_i)$], [$iota_(triangle.stroked.t^M) \( bold(mu)_i \) - chevron.l "𝟏" - bold(t)_i \, bold(mu)_i chevron.r$],
  )]]
] <duality:tab:loss_conjugates>

== Bregman 散度
<bregman-散度>
Bregman 散度是衡量两点之间差异的一种度量。

#thmbox("定义", "19.2")[
#strong[Bregman 散度]#h(0.5em) 由可微凸函数 $f : bb(R)^D arrow.r bb(R)$ 生成的 Bregman 散度为 $ B_f \( bold(u) \, bold(v) \) & colon.eq f \( bold(u) \) - f \( bold(v) \) - chevron.l nabla f \( bold(v) \) \, bold(u) - bold(v) chevron.r\
 & = chevron.l nabla f \( bold(v) \) \, bold(v) chevron.r - f \( bold(v) \) - [chevron.l nabla f \( bold(v) \) \, bold(u) chevron.r - f \( bold(u) \)] \, $ 其中 $bold(u) \, bold(v) in "dom" \( f \)$。
] <duality:def:bregman_div>
直观地说，Bregman 散度是 $f \( bold(u) \)$ 与其在 $bold(v)$ 附近的线性化 $bold(u) mapsto f \( bold(v) \) + chevron.l nabla f \( bold(v) \) \, bold(u) - bold(v) chevron.r$ 之间的差。 如#link(<duality:fig:bregman>)[图 19.1] 所示。

#thmbox("例", "19.3")[
#strong[Bregman 散度的例子]#h(0.5em) 若 $f \( bold(u) \) = 1 / 2 parallel bold(u) parallel_2^2$， 其中 $"dom" \( f \) = bb(R)^D$，则 $ B_f \( bold(u) \, bold(v) \) = 1 / 2 parallel bold(u) - bold(v) parallel_2^2 \, $ 即#strong[平方欧几里得距离]。 若 $f \( bold(u) \) = chevron.l bold(u) \, log bold(u) chevron.r$， 其中 $"dom" \( f \) = bb(R)_(+)^D$，则 $ B_f \( bold(u) \, bold(v) \) = sum_(j = 1)^D u_j log u_j / v_j - sum_(j = 1)^D u_j + sum_(j = 1)^D v_j \, $ 即（广义）#strong[Kullback-Leibler 散度]。
]
#heading(level: 4, numbering: none)[性质]
<性质>
Bregman 散度具有若干有用的性质。

#thmbox("命题", "19.4")[
#strong[Bregman 散度的性质]#h(0.5em) 设 $f : bb(R)^D arrow.r bb(R)$ 为可微凸函数。

+ #strong[非负性：] 对任意 $bold(u) \, bold(v) in "dom" \( f \)$，有 $B_f \( bold(u) \, bold(v) \) gt.eq 0$。

+ #strong[正性：] $B_f \( bold(u) \, bold(v) \) = 0$ 当且仅当 $bold(u) = bold(v)$ （当 $f$ 严格凸时）。

+ #strong[凸性：] $B_f \( bold(u) \, bold(v) \)$ 关于 $bold(u)$ 是凸的。

+ #strong[对偶空间形式：] $B_f \( bold(u) \, bold(v) \) = B_(f^(*)) \( bold(b) \, bold(a) \)$， 其中 $bold(b) = nabla f \( bold(v) \) in "dom" \( f^(*) \)$，$bold(a) = nabla f \( bold(u) \) in "dom" \( f^(*) \)$。
]
#block[
#strong[证明.] 这些性质可直接由 $f \( bold(u) \)$ 的凸性得到。

+ 由#link(<optim:def:convex_differentiable>)[定义 16.6] 可得。

+ 由极小化子的唯一性可得。

+ 由 $bold(u) mapsto B_f \( bold(u) \, bold(v) \)$ 是 $f \( bold(u) \)$ 与 $bold(u)$ 的一个线性函数之和这一事实可得。

~◻

]
#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/duality/fig/bregman.pdf", width: 88%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 19.1* #h(0.4em) 由 $f$ 生成的 Bregman 散度 是 $f \( bold(u) \)$ 与其在 $bold(v)$ 附近的线性化之间的差。]]
] <duality:fig:bregman>

Bregman 散度可用于定义欧几里得投影算子与近端算子的自然推广，这两者分别在#link(<optim:sec:proj_grad>)[第 17.3 节] 与#link(<optim:sec:prox_grad>)[第 17.4 节] 中回顾过。

#thmbox("定义", "19.3")[
#strong[Bregman 近端算子与投影算子]#h(0.5em) 设 $bold(v) in "dom" \( f \)$。 Bregman 近端算子为 $ upright(b p r o x)_(f \, g) \( bold(v) \) colon.eq "arg min"_(bold(u) in "dom" \( f \) inter "dom" \( g \)) B_f \( bold(u) \, bold(v) \) + g \( bold(u) \) . $ 特别地，到 $cal(C) subset.eq "dom" \( f \)$ 上的 Bregman 投影为 $ upright(b p r o j)_(f \, cal(C)) \( bold(v) \) colon.eq "arg min"_(bold(u) in cal(C)) B_f \( bold(u) \, bold(v) \) . $
]
事实证明，这些算子与凸共轭的梯度映射密切相关。

#thmbox("命题", "19.5")[
#strong[与共轭函数梯度的联系]#h(0.5em) 若 $Omega = f + g$， 则对任意 $bold(theta) in "dom" \( f^(*) \)$ $ nabla Omega^(*) \( bold(theta) \) = upright(b p r o x)_(f \, g) \( nabla f^(*) \( bold(theta) \) \) . $ 特别地，若 $Omega = f + iota_(cal(C))$， 则对任意 $bold(theta) in "dom" \( f^(*) \)$ $ nabla Omega^(*) \( bold(theta) \) = upright(b p r o j)_(f \, cal(C)) \( nabla f^(*) \( bold(theta) \) \) . $
]
下面给出两个例子。

#thmbox("例", "19.4")[
#strong[单纯形上的 Bregman 投影]#h(0.5em) 若 $f \( bold(u) \) = 1 / 2 parallel bold(u) parallel_2^2$，则 $ upright(b p r o j)_(f \, triangle.stroked.t^D) \( bold(v) \) = "arg min"_(bold(u) in triangle.stroked.t^D) 1 / 2 parallel bold(u) - bold(v) parallel_2^2 . $ 若 $f \( bold(u) \) = chevron.l bold(u) \, log bold(u) - "𝟏" chevron.r$，则 $ upright(b p r o j)_(f \, triangle.stroked.t^D) \( bold(v) \) = "arg min"_(bold(u) in triangle.stroked.t^D) upright(K L) \( bold(u) \, bold(v) \) = upright(s o f t a r g m a x) \( bold(theta) \) \, $ 其中 $bold(v) = nabla f^(*) \( bold(theta) \) = exp \( bold(theta) \)$。
]
因此，softmax 可以被看作是在 Kullback-Leibler 散度意义下到概率单纯形上的投影！

== Fenchel-Young 损失函数
<fenchel-young-损失函数>
本章最后简要回顾 Fenchel-Young 损失函数族 @blondel_2020，它包含了#link(<duality:tab:loss_conjugates>)[表 19.1] 中的所有损失函数。

#thmbox("定义", "19.4")[
#strong[Fenchel-Young 损失]#h(0.5em) 由 $Omega$ 生成的 Fenchel-Young 损失函数为 $ ell_Omega \( bold(theta) \, bold(t) \) colon.eq Omega^(*) \( bold(theta) \) + Omega \( bold(t) \) - chevron.l bold(theta) \, bold(t) chevron.r $ 其中 $bold(theta) in "dom" \( Omega^(*) \)$ 且 $bold(t) in "dom" \( Omega \)$。
]
通常，我们取 $bold(theta) = f \( bold(x) \, bold(w) \)$， 其中 $f$ 是带参数 $bold(w)$ 的模型预测函数， 并取 $bold(t) = phi.alt \( bold(y) \)$，其中 $phi.alt : cal(Y) arrow.r "dom" \( Omega \)$。 例如，假设我们处理分类输出 $y in \[ M \]$。 那么，我们可以取 $phi.alt \( y \) = bold(e)_y$，其中 $bold(e)_y$ 是 $y$ 的独热编码。

需要注意的重要一点是，Fenchel-Young 损失定义在#strong[混合空间]中的变量上：$bold(theta)$ 属于对偶空间，而 $bold(t)$ 属于原始空间。事实上，Fenchel-Young 损失与 Bregman 散度密切相关，因为若取 $bold(theta) = nabla Omega \( bold(v) \)$，则有 $B_Omega \( bold(t) \, bold(v) \) = Omega^(*) \( bold(theta) \) + Omega \( bold(t) \) - chevron.l bold(theta) \, bold(t) chevron.r$。 Fenchel-Young 损失函数的关键性质总结如下。

#thmbox("命题", "19.6")[
#strong[Fenchel-Young 损失函数的性质]#h(0.5em) ~

+ #strong[非负性：] 对任意 $bold(theta) in "dom" \( Omega^(*) \)$ 与 $bold(t) in "dom" \( Omega \)$， 有 $ell_Omega \( bold(theta) \, bold(t) \) gt.eq 0$。

+ #strong[正性：] $ell_Omega \( bold(theta) \, bold(t) \) = 0$ 当且仅当 $nabla Omega^(*) \( bold(theta) \) = bold(t)$， 假设 $Omega$ 严格凸。

+ #strong[凸性：] $ell_Omega \( bold(theta) \, bold(t) \)$ 关于 $bold(theta)$ 是凸的（无论 $Omega$ 如何）， 关于 $bold(t)$ 也是凸的（若 $Omega$ 为凸函数）。

+ #strong[与复合 Bregman 散度的关系：] $ 0 lt.eq underbrace(B_Omega \( bold(t) \, nabla Omega^(*) \( bold(theta) \) \), upright("关于 ") bold(theta) upright(" 可能非凸")) lt.eq underbrace(ell_Omega \( bold(theta) \, bold(t) \), upright("关于 ") bold(theta) upright(" 凸")) 。 $
]
关于更多性质的深入研究，参见 #cite(<blondel_2020>, form: "prose")。

== 本章小结
<本章小结>
- 凸共轭是#strong[Fenchel 对偶]中的一个强大抽象，它将对偶表达式与函数相关的项解耦。

- 凸共轭还与#strong[Bregman 散度]紧密相关，并可用于推导#strong[Fenchel-Young 损失]函数族，后者可被看作原始-对偶形式的 Bregman 散度。
