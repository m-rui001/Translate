#import "../template.typ": *

= 图模型推断即微分
<chap:gm>

图模型规定了随机变量之间如何相互依赖，从而决定了它们的联合概率分布如何分解。 在本章中，我们回顾图模型中的关键概念及其与微分的关系，并在此过程中与计算链和计算图进行类比。

== 概率的链式法则
<gm:sec:chain_rule_proba>
概率的链式法则是概率论中计算事件#strong[联合概率]的基本定律。 在只有两个事件 $A_1$ 和 $A_2$ 的情形下， 它退化为#strong[乘积法则] $ bb(P) \( A_1 inter A_2 \) = bb(P) \( A_2 \| A_1 \) bb(P) \( A_1 \) . $ 对于两个离散随机变量 $S_1$ 和 $S_2$， 取事件 $A_1 colon.eq { S_1 = bold(s)_1 }$ 和 $A_2 colon.eq { S_2 = bold(s)_2 }$， 乘积法则变为 $ bb(P) \( S_1 = bold(s)_1 \, S_2 = bold(s)_2 \) = bb(P) \( S_2 = bold(s)_2 \| S_1 = bold(s)_1 \) bb(P) \( S_1 = bold(s)_1 \) . $ 更一般地，利用乘积法则，对于 $K$ 个事件我们有 $ bb(P) (A_1 inter dots.h inter A_K) = bb(P) (A_K divides A_1 inter dots.h inter A_(K - 1)) bb(P) (A_1 inter dots.h inter A_(K - 1)) . $ 再应用一次乘积法则，我们有 $ bb(P) (A_1 inter dots.h inter A_(K - 1)) = bb(P) (A_(K - 1) divides A_1 inter dots.h inter A_(K - 2)) bb(P) (A_1 inter dots.h inter A_(K - 2)) . $ 递归地重复这一过程，我们得到#strong[概率的链式法则] $ bb(P) (A_1 inter dots.h inter A_K) & = product_(j = 1)^K bb(P) \( A_j divides A_1 inter dots.h inter A_(j - 1) \)\
 & = product_(j = 1)^K bb(P) (A_j thin #scale(x: 300%, y: 300%)[\|] thin inter.big_(i = 1)^(j - 1) A_i) . $ 对于 $K$ 个离散随机变量 $S_j$， 取事件 $A_j colon.eq { S_j = bold(s)_j }$， 概率的链式法则变为 $ bb(P) (S_1 = bold(s)_1 \, dots.h \, S_K = bold(s)_K) = product_(j = 1)^K bb(P) \( S_j = bold(s)_j divides S_1 = bold(s)_1 \, dots.h \, S_(j - 1) = bold(s)_(j - 1) \) . $ 重要的是，这一分解#strong[无需]对变量 $S_1 \, dots.h \, S_K$ 作任何独立性假设。 换言之，由左边的联合概率所刻画的概率分布空间，与由右边的条件概率乘积所刻画的概率分布空间，是同一个空间。 如果我们再作额外的条件独立性假设，还可以进一步简化该分解。

== 条件独立
<条件独立>
我们知道，若两个事件 $A$ 和 $B$ 相互独立，则 $ bb(P) \( A \| B \) = bb(P) \( A \) . $ 类似地，若两个随机变量 $S_1$ 和 $S_2$ 相互独立，则 $ bb(P) \( S_2 = bold(s)_2 \| S_1 = bold(s)_1 \) = bb(P) \( S_2 = bold(s)_2 \) . $ 更一般地，当我们处理 $K$ 个变量 $S_1 \, dots.h \, S_K$ 时， 某些变量之间可能相互依赖，而另一些则不然。 为简化记号，给定一个集合 $cal(C)$，我们定义如下简写 $ S_(cal(C)) & colon.eq \( S_i : i in cal(C) \)\
bold(s)_(cal(C)) & colon.eq \( bold(s)_i : i in cal(C) \) . $ 我们称变量 $S_j$ 在给定 $S_(cal(C))$ 的条件下#strong[条件独立]于 $S_(cal(D))$， 其中 $cal(C) inter cal(D) = nothing$，如果对任意 $bold(s)_j \, bold(s)_(cal(C)) \, bold(s)_(cal(D))$ 有 $ bb(P) \( S_j = bold(s)_j divides S_(cal(C)) = bold(s)_(cal(C)) \, S_(cal(D)) = bold(s)_(cal(D)) \) = bb(P) \( S_j = bold(s)_j divides S_(cal(C)) = bold(s)_(cal(C)) \) . $

== 推断问题
<推断问题>
=== 联合概率分布
<联合概率分布>
我们考虑由 $K$ 个变量组成的集合 $bold(s) colon.eq \( bold(s)_1 \, dots.h \, bold(s)_K \)$， 它可以是#strong[有序的]或#strong[无序的]。 每个 $bold(s)$ 属于#strong[笛卡尔积] $cal(S) colon.eq cal(S)_1 times dots.h times cal(S)_K$。 为具体起见，在本章中我们假设集合 $cal(S)_k$ 是离散的，即 $cal(S)_k colon.eq { bold(v)_1 \, dots.h \, bold(v)_(M_k) }$。 注意，由于 $cal(S)_k$ 是离散的，我们总可以将其等同于 ${ 1 \, dots.h \, M_k }$。 图模型规定了一个#strong[联合概率分布] $ bb(P) \( S = bold(s) \) & = bb(P) \( S_1 = bold(s)_1 \, dots.h \, S_K = bold(s)_K \)\
 & = p \( bold(s) \)\
 & = p \( bold(s)_1 \, dots.h \, bold(s)_K \) \, $ 其中 $p$ 是联合概率分布的概率质量函数。对所有可能配置的笛卡尔积求和，我们得到 $ sum_(bold(s) in cal(S)) p \( bold(s) \) = sum_(bold(s)_1 \, dots.h \, bold(s)_K in cal(S)) p \( bold(s)_1 \, dots.h \, bold(s)_K \) = 1 . $ 正如我们将看到的，图模型的图编码了变量 $\( S_1 \, dots.h \, S_K \)$ 之间的#strong[依赖关系]，从而决定了它们的联合分布如何#strong[分解]。 给定一个联合概率分布，通常需要求解若干#strong[推断]问题。

=== 似然
<似然>
一个简单的任务是计算某些观测 $bold(s) = \( bold(s)_1 \, dots.h \, bold(s)_K \)$ 的#strong[似然]， $ bb(P) \( S_1 = bold(s)_1 \, dots.h \, S_K = bold(s)_K \) = p \( bold(s)_1 \, dots.h \, bold(s)_K \) . $ 计算#strong[对数似然]也很常见， $ log bb(P) \( S_1 = bold(s)_1 \, dots.h \, S_K = bold(s)_K \) = log p \( bold(s)_1 \, dots.h \, bold(s)_K \) . $

=== 最大后验推断
<最大后验推断>
另一个常见的任务是计算最可能的配置， $ "arg max"_(bold(s)_1 in cal(S)_1 \, dots.h \, bold(s)_K in cal(S)_K) p \( bold(s)_1 \, dots.h \, bold(s)_K \) . $ 这是联合概率分布的#strong[众数]。 在文献中，这也被称为最大后验（MAP）推断 @wainwright_2008。

=== 边缘推断
<边缘推断>
#strong[边缘化]这一操作是指对联合概率分布中某个给定变量的所有可能取值求和（或积分）。 这使我们能够计算其余变量的#strong[边缘概率]。 例如，我们可能希望对除 $S_k = bold(s)_k$ 之外的所有变量进行边缘化。为此，我们定义笛卡尔积

#eqblock("(10.1)", $ cal(C)_k \( bold(s)_k \) colon.eq underbrace(cal(S)_1 times dots.h times cal(S)_(k - 1), cal(A)_(k - 1)) times { bold(s)_k } times underbrace(cal(S)_(k + 1) times dots.h times cal(S)_K, cal(B)_(k + 1)) . $) <gm:eq:marginal_set_ck>

对除 $S_k$ 之外的所有变量求和， 我们得到 $S_k = bold(s)_k$ 的边缘概率为 $ bb(P) \( S_k = bold(s)_k \) & = sum_(bold(s)_1 \, dots.h \, bold(s)_K in cal(C)_k \( bold(s)_k \)) p \( bold(s)_1 \, dots.h \, bold(s)_K \)\
 & = sum_(bold(s)_1 \, dots.h \, bold(s)_(k - 1) in cal(A)_(k - 1)) sum_(bold(s)_(k + 1) \, dots.h \, bold(s)_K in cal(B)_(k + 1)) p \( bold(s)_1 \, dots.h \, bold(s)_K \) . $ 类似地定义 $ cal(C)_(k \, l) \( bold(s)_k \, bold(s)_l \) colon.eq cal(S)_1 times dots.h times { bold(s)_k } times dots.h times { bold(s)_l } times dots.h times cal(S)_K \, $ 我们得到 $ bb(P) \( S_k = bold(s)_k \, S_l = bold(s)_l \) = sum_(bold(s)_1 \, dots.h \, bold(s)_K in cal(C)_(k \, l) \( bold(s)_k \, bold(s)_l \)) p \( bold(s)_1 \, dots.h \, bold(s)_K \) . $ 特别地，我们可能希望计算两个相邻变量的边缘概率，即 $bb(P) \( S_(k - 1) = bold(s)_(k - 1) \, S_k = bold(s)_k \)$。

=== 期望、凸包、边缘多胞形
<期望凸包边缘多胞形>
另一个常见运算是计算 $phi.alt \( S \)$ 在分布 $p$ 下的期望。其定义为 $ bold(mu) colon.eq bb(E)_(S tilde.op p) \[ phi.alt \( S \) \] = sum_(bold(s) in cal(S)) p \( bold(s) \) phi.alt \( bold(s) \) in cal(M) . $ 对于 $p_(bold(theta))$ 下的期望，我们记作 $ mu \( bold(theta) \) colon.eq bb(E)_(S tilde.op p_(bold(theta))) \[ phi.alt \( S \) \] = sum_(bold(s) in cal(S)) p_(bold(theta)) \( bold(s) \) phi.alt \( bold(s) \) in cal(M) . $ 在指数族分布中（#link(<proba_learn:sec:exp_family>)[第 3.4 节]），函数 $phi.alt$ 被称为#strong[充分统计量]。它分解为 $ phi.alt \( bold(s) \) colon.eq \( phi.alt_(cal(C)) \( bold(s)_(cal(C)) \) \)_(cal(C) in C) \, $ 其中 $cal(C) subset.eq \[ K \]$。直观上，可以把 $phi.alt \( bold(s) \)$ 看作 $bold(s)$（一个可能离散的对象，例如整数序列）在向量空间中的一种#strong[编码]或#strong[嵌入]。在这一分解下，我们还可以计算 $ bold(mu)_(cal(C)) colon.eq bb(E)_S \[ phi.alt_(cal(C)) \( S_(cal(C)) \) \] = sum_(bold(s) in cal(S)) p \( bold(s) \) phi.alt_(cal(C)) \( bold(s)_(cal(C)) \) . $

#heading(level: 4, numbering: none)[凸包]
<凸包>
均值 $bold(mu)$ 属于 $phi.alt \( cal(S) \) colon.eq { phi.alt \( bold(s) \) : bold(s) in cal(S) }$ 的#strong[凸包]， $ cal(M) colon.eq "conv" \( phi.alt \( cal(S) \) \) colon.eq {sum_(bold(s) in cal(S)) p \( bold(s) \) phi.alt \( bold(s) \) : p in cal(P) \( cal(S) \)} \, $ 其中 $cal(P) \( cal(S) \)$ 是 $cal(S)$ 上所有可能的概率分布构成的集合。换言之，$cal(M)$ 是 $phi.alt \( bold(s) \)$（$bold(s) in cal(S)$）的所有可能凸组合构成的集合。$cal(M)$ 的顶点正是所有的 $bold(s) in cal(S)$。

#heading(level: 4, numbering: none)[二值编码的情形：边缘多胞形]
<二值编码的情形边缘多胞形>
在离散集合 $cal(S)_k = { bold(v)_1 \, dots.h \, bold(v)_M }$ 且 $phi.alt \( bold(s) \)$ 为#strong[二值编码]（指示函数）的特殊情形下，集合 $cal(M)$ 被称为#strong[边缘多胞形] @wainwright_2008，因为其中每个点 $bold(mu) in cal(M)$ 都包含边缘概率。为说明原因，考虑#strong[一元]势函数

#eqblock("(10.2)", $ \[ phi.alt \( bold(s) \) \]_(k \, i) = \[ phi.alt_k \( bold(s)_k \) \]_i = bb(I) \( bold(s)_k = bold(v)_i \) $) <gm:eq:unary_encoding>

其中当 $p$ 为真时 $bb(I) \( p \) colon.eq 1$，否则为 $0$。于是我们得到 $S_k = bold(v)_i$ 的边缘概率， $ \[ bold(mu) \]_(k \, i) & = bb(E)_S \[ phi.alt \( S \)_(k \, i) \]\
 & = bb(E)_(S_k) \[ phi.alt_k \( S_k \)_i \]\
 & = bb(E)_(S_k) \[ bb(I) \( S_k = bold(v)_i \) \]\
 & = sum_(bold(s)_k in cal(S)_k) bb(P) \( S_k = bold(s)_k \) bb(I) \( bold(s)_k = bold(v)_i \)\
 & = bb(P) \( S_k = bold(v)_i \) . $ 类似地，考虑#strong[成对]势函数

#eqblock("(10.3)", $ \[ phi.alt \( bold(s) \) \]_(k \, l \, i \, j) = \[ phi.alt_(k \, l) \( bold(s)_k \, bold(s)_l \) \]_(i \, j) = bb(I) \( bold(s)_k = bold(v)_i \, bold(s)_l = bold(v)_j \) . $) <gm:eq:pairwise_encoding>

于是我们得到 $S_k = bold(v)_i$ 且 $S_l = bold(v)_j$ 的边缘概率， $ \[ bold(mu) \]_(k \, l \, i \, j) & = bb(E)_S \[ phi.alt \( S \)_(k \, l \, i \, j) \]\
 & = bb(E)_(S_k \, S_l) \[ phi.alt_(k \, l) \( S_k \, S_l \)_(i \, j) \]\
 & = bb(E)_(S_k \, S_l) \[ bb(I) \( S_k = bold(v)_i \, S_l = bold(v)_j \) \]\
 & = sum_(bold(s)_k in cal(S)_k) sum_(bold(s)_l in cal(S)_l) bb(P) \( S_k = bold(s)_k \, S_l = bold(s)_l \) bb(I) \( bold(s)_k = bold(v)_i \, bold(s)_l = bold(v)_j \)\
 & = bb(P) \( S_k = bold(v)_i \, S_l = bold(v)_j \) . $ 对于更高阶的势函数，我们也可以做同样的处理。

=== 暴力法的复杂度
<暴力法的复杂度>
除了计算似然（这是平凡的）之外，用暴力法计算边缘、众数和期望需要 $O \( product_(k = 1)^K \| cal(S)_k \| \)$ 的时间。特别地，若 $\| cal(S)_k \| = M med forall k in \[ K \]$，则暴力法需要 $O \( M^K \)$ 的时间。

== 马尔可夫链
<马尔可夫链>
本节简要回顾马尔可夫链。我们选取的记号旨在强调其与计算链的类比关系。

=== 马尔可夫性质
<马尔可夫性质>
当随机变量按#strong[顺序]组织为 $S_1 \, dots.h \, S_K$ 时，条件独立的一个简单例子是：每个变量 $S_k in cal(S)_k$ 只依赖于前一个变量 $S_(k - 1) in cal(S)_(k - 1)$，即 $ bb(P) \( S_k = bold(s)_k divides S_(k - 1) = bold(s)_(k - 1) \, dots.h \, S_1 = bold(s)_1 \) & = bb(P) \( S_k = bold(s)_k divides S_(k - 1) = bold(s)_(k - 1) \)\
 & colon.eq p_k \( bold(s)_k divides bold(s)_(k - 1) \) . $ 满足上式的概率分布被称为满足#strong[马尔可夫性质]，并被称为#strong[马尔可夫链]。计算链由函数 $f_k$ 刻画，这些函数以 $bold(s)_(k - 1)$ 为输入并输出 $bold(s)_k$。类似地，马尔可夫链由给定 $S_(k - 1)$ 时 $S_k$ 的#strong[条件]概率分布 $p_k$ 刻画。于是我们可以定义#strong[生成过程] $ S_0 & colon.eq bold(s)_0\
S_1 & tilde.op p_1 \( dot.op divides S_0 \)\
S_2 & tilde.op p_2 \( dot.op divides S_1 \)\
 & dots.v\
S_K & tilde.op p_K \( dot.op divides S_(K - 1) \) . $ 严格来说，我们应写作 $S_k divides S_(k - 1) tilde.op p_k \( dot.op divides S_(k - 1) \)$。我们选择这种记号既是为了简洁，也是为了与计算链保持类比。此外，为简化记号，我们不失一般性地假设 $S_0$ 是确定性的（若非如此，我们总可以把 $S_0$ 移到 $S_1$，并添加一个虚拟变量作为 $S_0$）。也就是说，$bb(P) \( S_0 = bold(s)_0 \) = p_0 \( bold(s)_0 \) colon.eq 1$ 且 $cal(S)_0 colon.eq { bold(s)_0 }$。这相当于把 $S_1$ 的#strong[初始分布]设为 $ bb(P) \( S_1 = bold(s)_1 \) colon.eq bb(P) \( S_0 = bold(s)_0 \) bb(P) \( S_1 = bold(s)_1 \| S_0 = bold(s)_0 \) = bb(P) \( S_1 = bold(s)_1 \| S_0 = bold(s)_0 \) . $ 于是我们可以如下计算马尔可夫链的联合概率： $ bb(P) \( S_1 = bold(s)_1 \, dots.h \, S_K = bold(s)_K \) & = p \( bold(s)_1 \, dots.h \, bold(s)_K \)\
 & = product_(k = 1)^K bb(P) \( S_k = bold(s)_k divides S_(k - 1) = bold(s)_(k - 1) \)\
 & = product_(k = 1)^K p_k \( bold(s)_k divides bold(s)_(k - 1) \) \, $ 其中我们对 $bold(s)_0$ 的依赖保持隐式，因为 $p_0 \( bold(s)_0 \) = 1$。$cal(S)_k = { 1 \, 2 \, 3 }$ 的马尔可夫链如~#link(<gm:fig:markov_viterbi>)[图 10.1] 所示。一条链定义了一个#strong[全序集] ${ 1 \, dots.h \, K }$，因为图中任意两个节点之间必然由一条路径相连。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#grid(columns: 2, align: center, column-gutter: 1em, row-gutter: 0.8em, [#align(center)[#image("/images/graphical_models/fig/markov.pdf", width: 100%)]
#align(center)[#text(size: 9pt)[(a) ]] ], [#align(center)[#image("/images/graphical_models/fig/viterbi.pdf", width: 100%)]
#align(center)[#text(size: 9pt)[(b) ]] ])
#v(0.45em)
#align(center)[#text(size: 10pt)[*图 10.1* #h(0.4em) #strong[左：]马尔可夫链。#strong[右：]前向-后向算法与维特比算法的计算图：一个格状图。]]
] <gm:fig:markov_viterbi>

#thmbox("例", "10.1")[
#strong[分类分布链]#h(0.5em) 假设我们的目标是从 $bold(x) in cal(X)$ 预测一个长度为 $K$ 的序列，其中每个 $S_k$ 属于 $cal(S)_k = { 1 \, dots.h \, M }$。在自然语言处理中，这一任务被称为序列标注。我们可以定义 $ S_k tilde.op upright(C a t e g o r i c a l) \( bold(pi)_(k - 1 \, k \, S_(k - 1)) \) $ 其中 $ bold(pi)_(k - 1 \, k \, i) & colon.eq upright(s o f t a r g m a x) \( bold(theta)_(k - 1 \, k \, i) \) in triangle.stroked.t^M\
 & = \( pi_(k - 1 \, k \, i \, j) \)_(j = 1)^M\
bold(theta)_(k - 1 \, k \, i) & colon.eq \( theta_(k - 1 \, k \, i \, j) \)_(j = 1)^M in bb(R)^M\
theta_(k - 1 \, k \, i \, j) & colon.eq f_(k - 1 \, k) \( bold(x) \, i \, j \, bold(w)_k \) in bb(R) . $ 因此我们有 $ bb(P) \( S_k = j divides S_(k - 1) = i \) & = p_k \( j divides i \)\
 & = pi_(k - 1 \, k \, i \, j)\
 & = [upright(s o f t a r g m a x) \( bold(theta)_(k - 1 \, k \, i) \)]_j\
 & = frac(exp \( theta_(k - 1 \, k \, i \, j) \), sum_(j') exp \( theta_(k - 1 \, k \, i \, j') \)) $ 以及 $ log bb(P) \( S_k = j divides S_(k - 1) = i \) & = log p_k \( j divides i \)\
 & = theta_(k - 1 \, k \, i \, j) - upright(l o g s u m e x p) \( bold(theta)_(k - 1 \, k \, i) \)\
 & = theta_(k - 1 \, k \, i \, j) - log sum_(j') exp \( theta_(k - 1 \, k \, i \, j') \) . $ 我们强调，由于 $k - 1$ 与 $k$ 总是相邻的，表示 $theta_(k - 1 \, k \, i \, j)$ 是低效的；我们可以改用 $theta_(k \, i \, j)$。我们的记号是为了与马尔可夫随机场保持一致而设计的。
]
=== 时齐马尔可夫链
<时齐马尔可夫链>
#strong[时齐]离散时间马尔可夫链对应于 $S_k$ 在给定 $S_(k - 1)$ 时的分布与 $k$ 无关的情形： $ p_1 = dots.h = p_K = p . $ #strong[有限状态空间]的情形对应于每个 $S_k in cal(S)$ 只能取有限个值 $cal(S) = { bold(v)_1 \, dots.h \, bold(v)_M }$，且 $ bb(P) \( S_k = bold(v)_j divides S_(k - 1) = bold(v)_i \) = p \( bold(v)_j \| bold(v)_i \) = pi_(i \, j) \, $ 其中 $pi_(i \, j) in \[ 0 \, 1 \]$ 是从 $bold(v)_i$ 到 $bold(v)_j$ 的#strong[转移概率]。 由于集合 $cal(S) = { bold(v)_1 \, dots.h \, bold(v)_M }$ 是离散的， 我们总可以把它等同于 ${ 1 \, dots.h \, M }$。 也就是说，我们可以改写为 $ bb(P) \( S_k = j divides S_(k - 1) = i \) = p \( j \| i \) = pi_(i \, j) . $

=== 高阶马尔可夫链
<gm:sec:higher_order_Markov_chain>
更一般地，$n^(upright("阶"))$马尔可夫链不仅可以依赖于最后一个变量，还可以依赖于最后 $n$ 个变量， $  & bb(P) \( S_k = bold(s)_k divides S_(k - 1) = bold(s)_(k - 1) \, dots.h \, S_1 = bold(s)_1 \)\
== & bb(P) \( S_k = bold(s)_k divides S_(k - 1) = bold(s)_(k - 1) \, dots.h \, S_(k - n) = bold(s)_(k - n) \)\
== & p_k \( bold(s)_k \| bold(s)_(k - 1) \, dots.h \, bold(s)_(k - n) \) . $ 自回归模型，例如 Transformer （#link(<neural_nets:sec:transformers>)[第 4.8 节]）， 可以看作是规定了上下文窗口大小为 $n$ 的高阶马尔可夫链。 更大的上下文使得基于动态规划的精确推断在计算上不可行。 这就是为什么实践者转而使用#strong[束搜索]或#strong[祖先采样] （#link(<gm:sec:ancestral_sampling>)[第 10.5.3 小节]）。

== 贝叶斯网络
<gm:sec:bayesian_net>
在本节中，我们简要回顾贝叶斯网络。我们选取的记号旨在强调其与计算图的类比。

=== 用有向无环图表达变量依赖关系
<用有向无环图表达变量依赖关系>
马尔可夫链以及更一般的高阶马尔可夫链是贝叶斯网络的特例。与 #link(<auto_diff:sec:graphs>)[第 8.3 节] 中回顾的计算图类似，变量依赖关系可以用有向无环图（DAG） $cal(G) = \( cal(V) \, cal(E) \)$ 来表达，其中顶点 $cal(V) = { 1 \, dots.h \, K }$ 表示 变量，边 $cal(E)$ 表示变量依赖关系。集合 ${ i_1 \, dots.h \, i_(n_k) } = "pa" \( k \) subset.eq cal(V)$，其中 $n_k colon.eq \| "pa" \( k \) \|$， 表示 $S_k$ 所依赖的变量 $S_(i_1) \, dots.h \, S_(i_(n_k))$。 这定义了一个#strong[偏序集]（poset）。 为记号简便起见，我们再次不失一般性地假设 $S_0$ 是确定性的。 计算图由按拓扑序排列的函数 $f_1 \, dots.h \, f_K$ 规定。类似地，#strong[贝叶斯网络]由给定 $S_("pa" \( k \))$ 时 $S_k$ 的#strong[条件]概率分布 $p_k$ 规定。于是我们可以定义#strong[生成过程] $ S_0 & colon.eq bold(s)_0\
S_1 & tilde.op p_1 \( dot.op divides S_0 \)\
S_2 & tilde.op p_2 \( dot.op divides S_("pa" \( 2 \)) \)\
 & dots.v\
S_K & tilde.op p_K \( dot.op divides S_("pa" \( K \)) \) . $ 利用概率的链式法则以及由 DAG 表达的变量独立性，#strong[联合概率分布]为（假设 $S_0 \, S_1 \, dots.h \, S_K$ 按拓扑序排列） $ bb(P) \( S = bold(s) \) & colon.eq bb(P) \( S_1 = bold(s)_1 \, dots.h \, S_K = bold(s)_K \)\
 & = product_(k = 1)^K bb(P) \( S_k = bold(s)_k \| S_("pa" \( k \)) = bold(s)_("pa" \( k \)) \)\
 & colon.eq product_(k = 1)^K p_k \( bold(s)_k \| bold(s)_("pa" \( k \)) \) . $ 这种表示非常适合表达随机变量之间的#strong[因果]关系。

=== 贝叶斯网络的参数化
<贝叶斯网络的参数化>
在贝叶斯框架中，观测数据、潜变量、参数和噪声变量都被视为随机变量。 如果与节点 $k$ 相关联的条件分布 $p_k$ 依赖于某些参数，那么这些参数可以通过父节点作为条件提供给 $p_k$。

贝叶斯网络由条件分布 $p_k$ 规定。 因此，与计算图不同， 贝叶斯网络中没有函数 $f_k$ 的概念。 不过，贝叶斯网络的根节点可以是神经网络的输出。 例如，自回归模型，如 RNN 或 Transformer， 规定给定过去词元时某个词元的条件概率分布， 并利用概率的链式法则得到整个序列上的概率分布。

=== 祖先采样
<gm:sec:ancestral_sampling>
贝叶斯网络的一个主要优点是， 只要每个条件分布 $p_k$ 都是归一化的， $S = \( S_1 \, dots.h \, S_K \)$ 的联合分布 就自动归一化。 这意味着我们可以非常容易地从联合分布中抽取 i.i.d.~样本，只需按照生成 过程进行：我们按拓扑序 $k = 1 \, dots.h \, K$ 进行， 在第 $k$ 次迭代时，在先前值 $bold(s)_("pa" \( k \))$ 的条件下抽取一个值 $bold(s)_k tilde.op p_k \( dot.op \| bold(s)_("pa" \( k \)) \)$。 这就是所谓的#strong[祖先采样]。

== 马尔可夫随机场
<gm:sec:mrf>
=== 用无向图表达因子
<用无向图表达因子>
马尔可夫随机场（MRF），又称无向图模型， 规定了一个按如下方式因子化的分布： $ bb(P) \( S = bold(s) \) = p \( bold(s) \) colon.eq 1 / Z product_(cal(C) in C) psi_(cal(C)) \( bold(s)_(cal(C)) \) \, $ 其中 $C$ 是 $cal(G)$ 的极大#strong[团]的集合， 即完全连通的 $cal(V)$ 的子集，$Z$ 是由下式定义的归一化常数 $ Z colon.eq sum_(bold(s) in cal(S)) product_(cal(C) in C) psi_(cal(C)) \( bold(s)_(cal(C)) \) \, $ 而 $psi_(cal(C)) : cal(S)_(cal(C)) arrow.r bb(R)_(+)$ 是一个#strong[势函数]（又称相容函数），其中 $cal(S)_(cal(C)) colon.eq \( cal(S)_j \)_(j in cal(C))$。 根据 Hammersley-Clifford 定理， MRF 也可以等价地用马尔可夫性质来定义； 有兴趣的读者可参阅 #cite(<wainwright_2008>, form: "prose")。 就本章而言，上面的定义已足以满足我们的目的。

#thmbox("例", "10.2")[
#strong[作为马尔可夫随机场的马尔可夫链]#h(0.5em) 对于链，令 $S = \( S_1 \, dots.h \, S_K \)$ 且 $bold(s) = \( bold(s)_1 \, dots.h \, bold(s)_K \)$， 回顾 $ bb(P) \( S = bold(s) \) = product_(k = 1)^K p_k \( bold(s)_k divides bold(s)_(k - 1) \) . $ 这等价于一个 $Z = 1$ 的 MRF（因为链自动归一化）， $ C colon.eq { { 0 \, 1 } \, { 1 \, 2 } \, dots.h \, { K - 1 \, K } } $ 且势函数为 $ psi_({ k - 1 \, k }) \( bold(s)_(k - 1) \, bold(s)_k \) colon.eq p_k \( bold(s)_k \| bold(s)_(k - 1) \) . $ 更一般地，贝叶斯网络也可以类似地写成 MRF，只需为每个节点的父节点创建相应的势函数即可。
] <gm:exm:mrf_chain>
=== 作为指数族分布的 MRF
<作为指数族分布的-mrf>
让我们定义势函数 $ psi_(cal(C)) \( bold(s)_(cal(C)) \; bold(theta)_(cal(C)) \) colon.eq exp \( chevron.l bold(theta)_(cal(C)) \, phi.alt_(cal(C)) \( bold(s)_(cal(C)) \) chevron.r \) $ 其中 $phi.alt_(cal(C)) : cal(S)_(cal(C)) arrow.r Theta_(cal(C))$ 为某个充分统计量函数， 参数为 $bold(theta)_(cal(C)) in Theta_(cal(C))$。 于是， $ p_(bold(theta)) \( bold(s) \) & colon.eq frac(1, Z \( bold(theta) \)) product_(cal(C) in C) psi_(cal(C)) \( bold(s)_(cal(C)) \; bold(theta)_(cal(C)) \)\
 & = frac(1, Z \( bold(theta) \)) product_(cal(C) in C) exp \( chevron.l bold(theta)_(cal(C)) \, phi.alt_(cal(C)) \( bold(s)_(cal(C)) \) chevron.r \)\
 & = frac(1, Z \( bold(theta) \)) exp (sum_(cal(C) in C) chevron.l bold(theta)_(cal(C)) \, phi.alt_(cal(C)) \( bold(s)_(cal(C)) \) chevron.r)\
 & = frac(1, Z \( bold(theta) \)) exp (chevron.l bold(theta) \, phi.alt \( bold(s) \) chevron.r)\
 & = exp (chevron.l bold(theta) \, phi.alt \( bold(s) \) chevron.r - A \( bold(theta) \)) $ 其中 $ phi.alt \( bold(s) \) & colon.eq \( phi.alt_(cal(C)) \( bold(s)_(cal(C)) \) \)_(cal(C) in C)\
bold(theta) & colon.eq \( bold(theta)_(cal(C)) \)_(cal(C) in C)\
Z \( bold(theta) \) & colon.eq sum_(bold(s) in cal(S)) product_(cal(C) in C) psi_(cal(C)) \( bold(s)_(cal(C)) \; bold(theta)_(cal(C)) \)\
 & = sum_(bold(s) in cal(S)) exp (chevron.l bold(theta) \, phi.alt \( bold(s) \) chevron.r)\
A \( bold(theta) \) & colon.eq log Z \( bold(theta) \) . $ 因此，对于这一势函数的选择， 我们可以将 MRF 视为一个指数族分布 （#link(<proba_learn:sec:exp_family>)[第 3.4 节]）， 其#strong[自然参数]为 $bold(theta)$， #strong[充分统计量]为 $phi.alt$， #strong[对数配分]函数为 $A \( bold(theta) \)$。

#thmbox("例", "10.3")[
#strong[Ising 模型]#h(0.5em) Ising 模型是 MRF 的一个经典例子。 设 $Y = \( Y_1 \, dots.h \, Y_M \) in { 0 \, 1 }^M$ 为二值变量 $Y_i in { 0 \, 1 }$ 的一个无序集合。 这构成一个图 $cal(G) = \( cal(V) \, cal(E) \)$，其中 $cal(V) = \[ M \]$ 且 $cal(E) subset.eq V^2$，$\( i \, j \) in cal(E)$ 表示 $Y_i$ 与 $Y_j$ 相互作用。 在统计物理中，$Y_i$ 可以表示粒子的存在与否，或磁体的取向。在图像处理中，$Y_i$ 可以 表示一个黑白像素。在多标签分类中，$Y_i$ 可以表示某个标签的存在与否。 $bold(y) = \( y_1 \, dots.h \, y_M \) in { 0 \, 1 }^M$ 的概率为 $ bb(P) \( Y = bold(y) \) & = p_(bold(theta)) \( bold(y) \)\
 & = exp (sum_(i in cal(V)) theta_i y_i + sum_(\( i \, j \) in cal(E)) theta_(i \, j) y_i y_j - A \( bold(theta) \))\
 & = exp (sum_(cal(C) in C) chevron.l bold(theta)_(cal(C)) \, phi.alt_(cal(C)) \( bold(y) \) chevron.r - A \( bold(theta) \)) \, $ 其中 $C colon.eq cal(V) union cal(E)$， $bold(theta) in bb(R)^(\| cal(V) \| + \| cal(E) \|)$ 是 $\( theta_i \)_(i in cal(V))$ 与 $\( theta_(i \, j) \)_(\( i \, j \) in cal(E))$ 的拼接。 在神经网络背景下，这类模型也被称为#strong[玻尔兹曼机]。 众所周知，一般 Ising 模型中的 MAP 推断是 NP 难的，但当交互权重 $theta_(i \, j)$ 非负时， MAP 推断可以归约为图割算法 @greig_1989。 上式有两种扩展方式。 第一，我们可以使用更高阶的交互，例如当 $\( i \, j \, k \) in cal(V)^3$ 时的 $y_i y_j y_k$。第二，我们可能想使用分类变量， 这就引出了 #strong[Potts 模型]。
]
=== 条件随机场
<条件随机场>
条件随机场 @lafferty_2001@sutton_2012 是马尔可夫随机场的一种特例， 其中条件变量被#strong[显式地]纳入。 例如，当目标是在给定变量 $bold(x)$ 的条件下预测变量 $bold(y)$ 时，CRF 定义为 $ bb(P) \( Y = bold(y) divides X = bold(x) \) = p \( bold(y) divides bold(x) \) = frac(1, Z \( bold(x) \)) product_(cal(C) in C) psi_(cal(C)) \( bold(y)_(cal(C)) \, bold(x) \) . $ 注意，势函数 $psi_(cal(C))$ 允许依赖于整个 $bold(x)$，因为 $bold(x)$ 只是一个条件变量。

=== 采样
<采样>
与贝叶斯网络不同，MRF 需要一个显式的归一化 常数 $Z$。因此，从一般 MRF 表示的分布中采样通常比贝叶斯网络更为复杂。一种常用的 技术是#strong[吉布斯采样]（Gibbs sampling）。

== 链上的推断
<链上的推断>
在本节中，我们回顾如何对如下形式的联合分布执行边缘推断和最大后验推断： $ p \( bold(s)_1 \, dots.h \, bold(s)_K \) = 1 / Z product_(k = 1)^K psi_k \( bold(s)_(k - 1) \, bold(s)_k \) \, $ 其中 $ Z colon.eq sum_(bold(s) in cal(S)) product_(k = 1)^K psi_k \( bold(s)_(k - 1) \, bold(s)_k \) $ 并且我们用 $psi_k$ 作为 $psi_(k - 1 \, k)$ 的简写， 因为 $k - 1$ 和 $k$ 是相邻的。 如 #link(<gm:exm:mrf_chain>)[例 10.2] 中所解释的，通过设置 $ psi_k \( bold(s)_(k - 1) \, bold(s)_k \) colon.eq p_k \( bold(s)_k divides bold(s)_(k - 1) \) \, $ 此时 $Z = 1$，这也包括了马尔可夫链。

=== 前向-后向算法
<gm:sec:forward_backward_chain>
前向-后向算法的关键思想是利用乘法对加法的#strong[分配律]，将 $ Z = sum_(bold(s)_1 in cal(S)_1) psi_1 \( bold(s)_0 \, bold(s)_1 \) sum_(bold(s)_2 in cal(S)_2) psi_2 \( bold(s)_1 \, bold(s)_2 \) dots.h sum_(bold(s)_K in cal(S)_K) psi_K \( bold(s)_(K - 1) \, bold(s)_K \) . $ 我们可以递归地计算这些和，既可以#strong[前向]也可以 #strong[后向]。 回顾 #link(<gm:eq:marginal_set_ck>)[式 (10.1)] 中 $cal(A)_(k - 1)$ 和 $cal(B)_(k + 1)$ 的定义，我们定义 #strong[直到]（up to）$k$ 与#strong[下至]（down to）$k$ 的求和： $ alpha_k \( bold(s)_k \) & colon.eq sum_(bold(s)_1 \, dots.h \, bold(s)_(k - 1) in cal(A)_(k - 1)) product_(j = 1)^k psi_j \( bold(s)_(j - 1) \, bold(s)_j \)\
 & = sum_(bold(s)_(k - 1) in cal(S)_(k - 1)) psi_k \( bold(s)_(k - 1) \, bold(s)_k \) dots.h sum_(bold(s)_1 in cal(S)_1) psi_2 \( bold(s)_1 \, bold(s)_2 \) psi_1 \( bold(s)_0 \, bold(s)_1 \)\
beta_k \( bold(s)_k \) & colon.eq sum_(bold(s)_(k + 1) \, dots.h \, bold(s)_K in cal(B)_(k + 1)) product_(j = k + 1)^K psi_j \( bold(s)_(j - 1) \, bold(s)_j \)\
 & = sum_(bold(s)_(k + 1) in cal(S)_(k + 1)) psi_(k + 1) \( bold(s)_k \, bold(s)_(k + 1) \) dots.h sum_(bold(s)_K in cal(S)_K) psi_K \( bold(s)_(K - 1) \, bold(s)_K \) . $ 我们可以通过前向和后向递归来计算这两个量： $ alpha_k \( bold(s)_k \) & = sum_(bold(s)_(k - 1) in cal(S)_(k - 1)) psi_k \( bold(s)_(k - 1) \, bold(s)_k \) alpha_(k - 1) \( bold(s)_(k - 1) \)\
beta_k \( bold(s)_k \) & = sum_(bold(s)_(k + 1) in cal(S)_(k + 1)) psi_(k + 1) \( bold(s)_k \, bold(s)_(k + 1) \) beta_(k + 1) \( bold(s)_(k + 1) \) $ 其中我们定义了初始化 $ alpha_1 \( bold(s)_1 \) & colon.eq psi_1 \( bold(s)_0 \, bold(s)_1 \) quad forall bold(s)_1 in cal(S)_1\
beta_K \( bold(s)_K \) & colon.eq 1 quad forall bold(s)_K in cal(S)_K . $ 于是，#strong[归一化]项可以通过 $ Z = sum_(bold(s)_K in cal(S)_K) alpha_K \( bold(s)_K \) beta_K \( bold(s)_K \) = sum_(bold(s)_1 in cal(S)_1) alpha_1 \( bold(s)_1 \) beta_1 \( bold(s)_1 \) $ 计算，而#strong[边缘概率]可以通过 $ bb(P) \( S_k = bold(s)_k \) & = 1 / Z alpha_k \( bold(s)_k \) beta_k \( bold(s)_k \)\
bb(P) \( S_(k - 1) = bold(s)_(k - 1) \, S_k = bold(s)_k \) & = 1 / Z alpha_(k - 1) \( bold(s)_(k - 1) \) psi_k \( bold(s)_(k - 1) \, bold(s)_k \) beta_k \( bold(s)_k \) . $ 计算。我们还可以通过 $ bb(P) \( S_k = bold(s)_k divides S_(k - 1) = bold(s)_(k - 1) \) & = frac(bb(P) \( S_(k - 1) = bold(s)_(k - 1) \, S_k = bold(s)_k \), bb(P) \( S_(k - 1) = bold(s)_(k - 1) \))\
 & = frac(alpha_(k - 1) \( bold(s)_(k - 1) \) psi_k \( bold(s)_(k - 1) \, bold(s)_k \) beta_k \( bold(s)_k \), alpha_(k - 1) \( bold(s)_(k - 1) \) beta_(k - 1) \( bold(s)_(k - 1) \))\
 & = frac(psi_k \( bold(s)_(k - 1) \, bold(s)_k \) beta_k \( bold(s)_k \), beta_(k - 1) \( bold(s)_(k - 1) \)) . $ 计算条件概率。 在实践中，为了数值稳定性，这两个递归通常在#strong[对数域]中实现： $ log alpha_k \( bold(s)_k \) & = log sum_(bold(s)_(k - 1) in cal(S)_(k - 1)) exp \( log psi_k \( bold(s)_(k - 1) \, bold(s)_k \) + log alpha_(k - 1) \( bold(s)_(k - 1) \) \)\
log beta_k \( bold(s)_k \) & = log sum_(bold(s)_(k + 1) in cal(S)_(k + 1)) exp \( log psi_(k + 1) \( bold(s)_k \, bold(s)_(k + 1) \) + log beta_(k + 1) \( bold(s)_(k + 1) \) \) . $ 我们识别出了 #strong[log-sum-exp] 算子，它可以以数值稳定的方式实现 （#link(<neural_nets:sec:vector_to_scalar>)[第 4.4.2 小节]）。 整体的#strong[动态规划]流程， 亦称#strong[前向-后向]算法 @baum1966statistical@rabiner_1989，总结于 #link(<gm:algo:marginal_chain>)[算法 10.1]。 我们注意到，前向传播和反向传播实际上是相互独立的，因此可以并行执行。

#block(breakable: false, width: 100%, stroke: (bottom: 0.6pt + rgb("#888")), inset: (x: 0.4em, y: 0.6em), above: 1.0em, below: 1.1em)[
#grid(columns: (1.8em, 1fr), column-gutter: 0.7em, row-gutter: 0.42em,
    [], [*算法 10.1* #h(0.8em) 链上的边缘推断],
    grid.hline(stroke: 0.4pt + rgb("#aaa")),
    [], [#pad(left: 0.0em)[#strong[势函数：] $psi_1 \, dots.h \, psi_K$]],
    [], [#pad(left: 0.0em)[#strong[输入：] $bold(s)_0$]],
    [1], [#pad(left: 0.0em)[初始化 $alpha_1 \( bold(s)_1 \) colon.eq psi_1 \( bold(s)_0 \, bold(s)_1 \) med forall bold(s)_1 in cal(S)_1$]],
    [2], [#pad(left: 0.0em)[*对于* $k colon.eq 2 \, dots.h \, K$ *执行：* #h(0.8em) #text(size: 9pt)[▷ 前向传播]]],
    [3], [#pad(left: 1.25em)[*对于* $bold(s)_k in cal(S)_k$ *执行：*]],
    [4], [#pad(left: 2.5em)[$alpha_k \( bold(s)_k \) colon.eq sum_(bold(s)_(k - 1) in cal(S)_(k - 1)) psi_k \( bold(s)_(k - 1) \, bold(s)_k \) alpha_(k - 1) \( bold(s)_(k - 1) \)$]],
    [5], [#pad(left: 0.0em)[初始化 $beta_K \( bold(s)_K \) colon.eq 1 med forall bold(s)_K in cal(S)_K$]],
    [6], [#pad(left: 0.0em)[*对于* $k colon.eq K - 1 \, dots.h \, 1$ *执行：* #h(0.8em) #text(size: 9pt)[▷ 反向传播]]],
    [7], [#pad(left: 1.25em)[*对于* $bold(s)_k in cal(S)_k$ *执行：*]],
    [8], [#pad(left: 2.5em)[$beta_k \( bold(s)_k \) colon.eq sum_(bold(s)_(k + 1) in cal(S)_(k + 1)) psi_(k + 1) \( bold(s)_k \, bold(s)_(k + 1) \) beta_(k + 1) \( bold(s)_(k + 1) \)$]],
    [9], [#pad(left: 0.0em)[计算 $Z = sum_(bold(s)_K in cal(S)_K) alpha_K \( bold(s)_K \) beta_K \( bold(s)_K \) = sum_(bold(s)_K in cal(S)_K) alpha_K \( bold(s)_K \)$]],
    [], [#pad(left: 0.0em)[#strong[输出：] $forall k in \[ K \]$：]],
    [], [#pad(left: 0.0em)[$bb(P) \( S_k = bold(s)_k \) = 1 / Z alpha_k \( bold(s)_k \) beta_k \( bold(s)_k \)$]],
    [], [#pad(left: 0.0em)[$bb(P) \( S_(k - 1) = bold(s)_(k - 1) \, S_k = bold(s)_k \) = 1 / Z alpha_(k - 1) \( bold(s)_(k - 1) \) psi_k \( bold(s)_(k - 1) \, bold(s)_k \) beta_k \( bold(s)_k \)$]],
)
] <gm:algo:marginal_chain>

=== 维特比算法
<维特比算法>
类似地，利用乘法对最大化运算的分配律， $  & max_(bold(s)_1 in cal(S)_1 \, dots.h \, bold(s)_K in cal(S)_K) product_(k = 1)^K psi_k \( bold(s)_(k - 1) \, bold(s)_k \)\
== & max_(bold(s)_K in cal(S)_K) max_(bold(s)_(K - 1) in cal(S)_(K - 1)) psi_K \( bold(s)_(K - 1) \, bold(s)_K \) dots.h max_(bold(s)_1 in cal(S)_1) psi_2 \( bold(s)_1 \, bold(s)_2 \) psi_1 \( bold(s)_0 \, bold(s)_1 \) . $ 我们对 $k in \[ K \]$ 定义 $ delta_k \( bold(s)_k \) colon.eq max_(bold(s)_(k - 1) in cal(S)_(k - 1)) psi_k \( bold(s)_(k - 1) \, bold(s)_k \) dots.h max_(bold(s)_1 in cal(S)_1) psi_2 \( bold(s)_1 \, bold(s)_2 \) psi_1 \( bold(s)_0 \, bold(s)_1 \) . $ 这些量可以递归地计算，因为对 $k in \[ K \]$ $ delta_k \( bold(s)_k \) = max_(bold(s)_(k - 1) in cal(S)_(k - 1)) psi_k \( bold(s)_(k - 1) \, bold(s)_k \) delta_(k - 1) \( bold(s)_(k - 1) \) \, $ 其中 $delta_1 \( bold(s)_1 \) colon.eq psi_1 \( bold(s)_0 \, bold(s)_1 \)$。 最终我们有 $ max_(bold(s)_1 in cal(S)_1 \, dots.h \, bold(s)_K in cal(S)_K) p \( bold(s)_1 \, dots.h \, bold(s)_K \) = 1 / Z max_(bold(s)_K in cal(S)_K) delta_K \( bold(s)_K \) . $ 在实际中，为了数值稳定性， 我们通常在#strong[对数域]中实现前向递推。 利用对数函数的单调性，我们确实有：对任意 $k in \[ K \]$ $ log delta_k \( bold(s)_k \) = max_(bold(s)_(k - 1) in cal(S)_(k - 1)) log psi_k \( bold(s)_(k - 1) \, bold(s)_k \) + log delta_(k - 1) \( bold(s)_(k - 1) \) . $ 为了实现高效的#strong[回溯]， 在前向传播过程中，我们计算 $ q_k \( bold(s)_k \) colon.eq "arg max"_(bold(s)_(k - 1) in cal(S)_(k - 1)) psi_k \( bold(s)_(k - 1) \, bold(s)_k \) delta_(k - 1) \( bold(s)_(k - 1) \) $ 它可以被看作从 $bold(s)_k^star.op$ 指向 $bold(s)_(k - 1)^star.op$ 的#strong[回溯指针]。

由此得到的动态规划流程， 即#strong[维特比算法] @viterbi1967error@forney1973viterbi， 总结于#link(<gm:algo:map_chain>)[算法 10.2]。

#block(breakable: false, width: 100%, stroke: (bottom: 0.6pt + rgb("#888")), inset: (x: 0.4em, y: 0.6em), above: 1.0em, below: 1.1em)[
#grid(columns: (1.8em, 1fr), column-gutter: 0.7em, row-gutter: 0.42em,
    [], [*算法 10.2* #h(0.8em) 链上的最大后验推断],
    grid.hline(stroke: 0.4pt + rgb("#aaa")),
    [], [#pad(left: 0.0em)[#strong[势函数：] $psi_1 \, dots.h \, psi_K$]],
    [], [#pad(left: 0.0em)[#strong[输入：] $bold(s)_0$]],
    [1], [#pad(left: 0.0em)[初始化 $delta_1 \( bold(s)_1 \) colon.eq psi_1 \( bold(s)_0 \, bold(s)_1 \) med forall bold(s)_1 in cal(S)_1$]],
    [2], [#pad(left: 0.0em)[*对于* $k colon.eq 2 \, dots.h \, K$ *执行：* #h(0.8em) #text(size: 9pt)[▷ 前向传播]]],
    [3], [#pad(left: 1.25em)[*对于* $bold(s)_k in cal(S)_k$ *执行：*]],
    [4], [#pad(left: 2.5em)[$delta_k \( bold(s)_k \) colon.eq max_(bold(s)_(k - 1) in cal(S)_(k - 1)) psi_k \( bold(s)_(k - 1) \, bold(s)_k \) delta_(k - 1) \( bold(s)_(k - 1) \)$]],
    [5], [#pad(left: 2.5em)[$q_k \( bold(s)_k \) colon.eq "arg max"_(bold(s)_(k - 1) in cal(S)_(k - 1)) psi_k \( bold(s)_(k - 1) \, bold(s)_k \) delta_(k - 1) \( bold(s)_(k - 1) \)$]],
    [6], [#pad(left: 0.0em)[$delta^star.op colon.eq max_(bold(s)_K in cal(S)_K) delta_K \( bold(s)_K \)$]],
    [7], [#pad(left: 0.0em)[$bold(s)_K^star.op colon.eq "arg max"_(bold(s)_K in cal(S)_K) delta_K \( bold(s)_K \)$]],
    [8], [#pad(left: 0.0em)[*对于* $k colon.eq K - 1 \, dots.h \, 1$ *执行：* #h(0.8em) #text(size: 9pt)[▷ 回溯]]],
    [9], [#pad(left: 1.25em)[$bold(s)_k^star.op colon.eq q_(k + 1) \( bold(s)_(k + 1)^star.op \)$]],
    [], [#pad(left: 0.0em)[#strong[输出：] $max_(bold(s)_1 in cal(S)_1 \, dots.h \, bold(s)_K in cal(S)_K) p \( bold(s)_1 \, dots.h \, bold(s)_K \) prop delta^star.op$]],
    [], [#pad(left: 0.0em)[$"arg max"_(bold(s)_1 in cal(S)_1 \, dots.h \, bold(s)_K in cal(S)_K) p \( bold(s)_1 \, dots.h \, bold(s)_K \) = \( bold(s)_1^star.op \, dots.h \, bold(s)_K^star.op \)$]],
)
] <gm:algo:map_chain>

== 树上的推断
<树上的推断>
更一般地，当变量之间的依赖关系可以用#strong[树]或#strong[多树]表示时， 同样可以基于动态规划进行高效推断。 由此得到的边缘推断与最大后验推断算法通常分别称为 #strong[和积]算法与#strong[最大和]算法。 和积算法也被称为#strong[置信传播]或#strong[消息传递]， 因为它可以被解释为在图中传播"局部消息"。 更多细节可参见例如 @wainwright_2008[Section 2.5.1]。

== 作为微分的推断
<作为微分的推断>
在本节中，我们回顾两方面之间的深刻联系： 一方面是对指数族分布的对数配分函数求微分， 另一方面是执行边缘推断（以及在零温度极限下的最大后验推断）。

=== 作为对数配分函数梯度的推断
<作为对数配分函数梯度的推断>
我们首先讨论图模型文献中一个众所周知的事实： 当在指数族分布中使用二值编码作为充分统计量 $phi.alt$ 时， 对数配分函数 $A \( bold(theta) \)$ 的梯度 $nabla A \( bold(theta) \)$ 汇集了所有的边缘分布 @wainwright_2008。

为了理解原因，回顾#link(<proba_learn:sec:exp_family>)[第 3.4 节]中 指数族分布的定义 $ p_(bold(theta)) \( bold(s) \) & = h \( bold(s) \) exp [chevron.l bold(theta) \, phi.alt \( bold(s) \) chevron.r - A \( bold(theta) \)] $ 及其对数配分函数的定义 $ A \( bold(theta) \) colon.eq log sum_(bold(s) in cal(S)) h \( bold(s) \) exp [chevron.l bold(theta) \, phi.alt \( bold(s) \) chevron.r] . $ 由#link(<proba_learn:prop:grad_A>)[命题 3.2]， $ mu \( bold(theta) \) colon.eq nabla A \( bold(theta) \) = bb(E)_(Y tilde.op p_(bold(theta))) \[ phi.alt \( Y \) \] in cal(M) . $ 因此，采用#link(<gm:eq:unary_encoding>)[式 (10.2)] 和#link(<gm:eq:pairwise_encoding>)[式 (10.3)]中的#strong[二值编码]， $ bb(P) \( S_k = bold(v)_i \) & = \[ nabla A \( bold(theta) \) \]_(k \, i)\
bb(P) \( S_k = bold(v)_i \, S_l = bold(v)_j \) & = \[ nabla A \( bold(theta) \) \]_(k \, l \, i \, j) . $ 换言之，如果我们拥有一个计算 $A \( bold(theta) \)$ 的高效算法， 就可以对 $A \( bold(theta) \)$ 执行#strong[反向模式自动微分]以得到 $nabla A \( bold(theta) \)$，从而获得边缘概率。 根据#link(<auto_diff:sec:complexity_dag>)[第 8.3.3 小节]， 计算所有边缘概率的复杂度因此大致与计算 $A \( bold(theta) \)$ 的复杂度相同。

在链这一特殊情形下，我们得到 $ bb(P) \( S_k = bold(v)_i \) & = \[ nabla A \( bold(theta) \) \]_(k \, i) = 1 / Z alpha_k \( bold(v)_i \) beta_k \( bold(v)_i \)\
bb(P) \( S_(k - 1) = bold(v)_i \, S_k = bold(v)_j \) & = \[ nabla A \( bold(theta) \) \]_(k - 1 \, k \, i \, j) = 1 / Z alpha_(k - 1) \( bold(v)_i \) psi_k \( bold(v)_i \, bold(v)_j \) beta_k \( bold(v)_j \) \, $ 其中我们隐去了 $Z$、$alpha$ 和 $beta$ 对 $bold(theta)$ 的依赖。

如果我们定义 $A_epsilon \( bold(theta) \) colon.eq epsilon A \( bold(theta) \/ epsilon \)$， 在零温度极限 $epsilon arrow.r 0$ 下， 我们得到 $bold(mu) \( bold(theta) \)$ 是众数（即最大后验推断解）的一个二进制编码。

下面我们展示：i) 如何利用半环与 softmax 算子统一前向-后向算法和维特比算法的前向传播；ii) 如何利用反向传播计算对数配分函数的梯度。

=== 半环与 softmax 算子
<半环与-softmax-算子>
前向-后向算法和维特比算法中的前向传播显然是相似的。事实上，它们可以通过#strong[半环]（semiring）形式化地相互关联起来。

#thmbox("定义", "10.1")[
#strong[半环]#h(0.5em) 半环是一个集合 $bb(K)$，其上装备了两个二元运算 $\( xor \, times.o \)$，满足

- $xor$ 是结合的且交换的，

- $times.o$ 是结合的且对 $xor$ 满足分配律，

- $xor$ 和 $times.o$ 分别拥有单位元 $macron(0)$ 和 $macron(1)$。
]
我们使用记号 $xor$、$times.o$、$macron(0)$ 和 $macron(1)$，以便将它们与经典的加法、乘法、$0$ 和 $1$ 清楚地区分开来。

我们回顾二元运算的如下运算律：

- $xor$ 的#strong[交换律]： $a xor b = b xor a$，

- $xor$ 的#strong[结合律]： $a xor \( b xor c \) = \( a xor b \) xor c$，

- $times.o$ 对 $xor$ 的#strong[分配律]： $a times.o \( b xor c \) = \( a times.o b \) xor \( a times.o c \)$。

装备了一个具有结合律和单位元的二元运算的集合称为#strong[幺半群]（monoid）。若幺半群中每个元素都存在逆元素，则称为#strong[群]（group）。环与半环的区别在于，后者只要求 $\( bb(K) \, xor \)$ 和 $\( bb(K) \, times.o \)$ 是幺半群，而不要求是群。

有了这些定义，我们可以将维特比算法和前向-后向算法中的前向传播解释如下：

- 指数域中的前向-后向算法使用装备了 $\( + \, times \)$、单位元为 $\( 0 \, 1 \)$ 的半环 $bb(R)_(+)$；

- 对数域中的维特比算法使用装备了 $\( max \, + \)$、单位元为 $\( - oo \, 0 \)$ 的半环 $bb(R)$；

- 对数域中的前向-后向算法使用装备了 $\( max_epsilon \, + \)$、单位元为 $\( - oo \, 0 \)$ 的半环 $bb(R)$，其中我们定义了 soft max 算子（log-add-exp） $ upright("max")_epsilon \( a \, b \) colon.eq epsilon log \( exp \( a \/ epsilon \) + exp \( b \/ epsilon \) \) \, $ 默认取 $epsilon colon.eq 1$。

可以验证 $upright("max")_epsilon$ 确实是交换的、结合的，且加法对 $upright("max")_epsilon$ 满足分配律。其单位元为 $- oo$。 由结合律， $ upright("max")_epsilon \( a_1 \, upright("max")_epsilon \( a_2 \, a_3 \) \) & = upright(l o g s u m e x p)_epsilon \( a_1 \, a_2 \, a_3 \)\
 & = epsilon log sum_i exp \( a_i \/ epsilon \) . $ 相比之下，请注意 #link(<smoothing:sec:max_argmax>)[第 14.5 节] 中的 sparsemax 不是结合的。

得益于结合律，我们可以引入如下简写记号 $ upright("max")_epsilon_(bold(v) in cal(V)) med f \( bold(v) \) colon.eq epsilon log sum_(bold(v) in cal(V)) exp \( f \( bold(v) \) \/ epsilon \) in bb(R) . $ 以及 $ upright("argmax")_epsilon_(bold(v) in cal(V)) med f \( bold(v) \) colon.eq (exp \( f \( bold(v)' \) \/ epsilon \) \/ sum_(bold(v) in cal(V)) exp \( f \( bold(v) \) \/ epsilon \))_(bold(v)' in cal(V)) in cal(P) \( cal(V) \) . $

得益于半环的使用，许多算法都可以被推广； 参见 #cite(<aji2000generalized>, form: "prose")@mohri2008speech 等。 分配性与结合性在将大问题分解为小问题方面起着关键作用 @verdu1987abstract。

=== 作为反向传播的推断
<作为反向传播的推断>
在本节中，我们证明，从算法角度看，回溯可以作为反向传播的一种特殊情形得到。另见 @eisner2016inside@mensch_2018。

为记号简便起见，我们假设 $cal(S)_0 = { 1 }$ 且对所有 $k in \[ K \]$ 有 $cal(S)_k = { 1 \, dots.h \, M }$。 我们关注如下情形 $ log psi_k \( i \, j \) = chevron.l bold(theta)_k \, phi.alt_k \( i \, j \) chevron.r = theta_(k \, i \, j) . $ 我们还引入简写 $ a_(1 \, j) & colon.eq log alpha_1 \( j \) = theta_(1 \, 1 \, j)\
a_(k \, j) & colon.eq log alpha_k \( j \) = upright("max")_epsilon_(i in \[ M \]) med theta_(k \, i \, j) + a_(k - 1 \, i) $ 以及 $ q_(k \, j) colon.eq upright("argmax")_epsilon_(i in \[ M \]) med theta_(k \, i \, j) + a_(k - 1 \, i) . $

我们的目标是计算 $ log Z = A = upright("max")_epsilon_(j in \[ M \]) med a_(K \, j) . $ 关于 $bold(theta) in bb(R)^(K times M times M)$ 的梯度。 该量的 soft argmax 对应物为 $ Q colon.eq upright("argmax")_epsilon_(j in \[ M \]) med a_(K \, j) in triangle.stroked.t^M \, $ 其中我们利用了 $cal(P) \( \[ M \] \) = triangle.stroked.t^M$。

计算 $A$ 的梯度类似于计算前馈网络的梯度，因为 $bold(theta)_k$ 不仅影响 $a_k$， 还影响 $a_(k + 1) \, dots.h \, a_K$。 让我们引入伴随变量 $ r_(k \, i) colon.eq frac(partial A, partial a_(k \, i)) \, $ 并将其初始化为 $ r_(K \, i) = frac(partial A, partial a_(K \, i)) = Q_i . $ 由于 $theta_(k \, i \, j)$ 直接影响 $a_(k \, j)$， 故对 $k in \[ K \]$、$i in \[ M \]$ 和 $j in \[ M \]$，我们有 $ mu_(k \, i \, j) & colon.eq frac(partial A, partial theta_(k \, i \, j))\
 & = frac(partial A, partial a_(k \, j)) dot.op frac(partial a_(k \, j), partial theta_(k \, i \, j))\
 & = r_(k \, j) dot.op q_(k \, j \, i) . $ 由于 $a_(k \, i)$ 对所有 $j in \[ M \]$ 直接影响 $a_(k + 1 \, j)$，故对 $k in { 1 \, dots.h \, K - 1 }$ 和 $i in \[ M \]$，我们有 $ r_(k \, i) = frac(partial A, partial a_(k \, i)) & = sum_(j in \[ M \]) frac(partial A, partial a_(k + 1 \, j)) frac(partial a_(k + 1 \, j), partial a_(k \, i))\
 & = sum_(j in \[ M \]) r_(k + 1 \, j) q_(k + 1 \, j \, i)\
 & = sum_(j in \[ M \]) mu_(k + 1 \, i \, j) . $

我们在#link(<gm:algo:chain_maxop>)[算法 10.3]中总结该过程。 前向传播使用 softmax 算子 $upright("max")_epsilon$ 和 softargmax 算子 $upright("argmax")_epsilon$。 在硬 max 情形（#link(<gm:algo:map_chain>)[算法 10.2]）中， 我们用 $q$ 存储从整数到整数的回溯指针。 在软 max 情形（#link(<gm:algo:chain_maxop>)[算法 10.3]）中， 我们用 $bold(q)$ 存储#strong[软回溯指针]，即 离散概率分布。 在零温度极限下，反向传播输出回溯解的二进制编码。

#block(breakable: false, width: 100%, stroke: (bottom: 0.6pt + rgb("#888")), inset: (x: 0.4em, y: 0.6em), above: 1.0em, below: 1.1em)[
#grid(columns: (1.8em, 1fr), column-gutter: 0.7em, row-gutter: 0.42em,
    [], [*算法 10.3* #h(0.8em) 将链上的推断视为带 max 算子的反向传播],
    grid.hline(stroke: 0.4pt + rgb("#aaa")),
    [], [#pad(left: 0.0em)[#strong[输入：] $bold(theta) in bb(R)^(K times M times M)$]],
    [], [#pad(left: 0.0em)[#strong[Max 算子：] $max_epsilon$]],
    [1], [#pad(left: 0.0em)[初始化 $a_(1 \, j) colon.eq theta_(1 \, 1 \, j) med forall j in \[ M \]$]],
    [2], [#pad(left: 0.0em)[*对于* $k colon.eq 2 \, dots.h \, K$ *执行：* #h(0.8em) #text(size: 9pt)[▷ 前向传播]]],
    [3], [#pad(left: 1.25em)[*对于* $j in \[ M \]$ *执行：*]],
    [4], [#pad(left: 2.5em)[$a_(k \, j) colon.eq upright("max")_epsilon_(i in \[ M \]) med theta_(k \, i \, j) + a_(k - 1 \, i) in bb(R)$]],
    [5], [#pad(left: 2.5em)[$bold(q)_(k \, j) colon.eq upright("argmax")_epsilon_(i in \[ M \]) med theta_(k \, i \, j) + a_(k - 1 \, i) in triangle.stroked.t^M$]],
    [6], [#pad(left: 0.0em)[$A colon.eq upright("max")_epsilon_(i in \[ M \]) med a_(K \, i) in bb(R)$]],
    [7], [#pad(left: 0.0em)[$bold(Q) colon.eq upright("argmax")_epsilon_(i in \[ M \]) med a_(K \, i) in triangle.stroked.t^M$]],
    [8], [#pad(left: 0.0em)[初始化 $r_(K \, j) = Q_j$ ~ $forall j in \[ K \]$]],
    [9], [#pad(left: 0.0em)[*对于* $k colon.eq K - 1 \, dots.h \, 1$ *执行：* #h(0.8em) #text(size: 9pt)[▷ 反向传播]]],
    [10], [#pad(left: 1.25em)[*对于* $i in \[ M \]$ *执行：*]],
    [11], [#pad(left: 2.5em)[*对于* $j in \[ M \]$ *执行：*]],
    [12], [#pad(left: 3.75em)[$mu_(k + 1 \, i \, j) = r_(k + 1 \, j) dot.op q_(k + 1 \, j \, i)$]],
    [13], [#pad(left: 3.75em)[$r_(k \, i) arrow.l r_(k \, i) + mu_(k + 1 \, i \, j)$]],
    [], [#pad(left: 0.0em)[#strong[输出：] $max_epsilon_(i_1 \, dots.h \, i_K in \[ M \]^K) theta_(1 \, 1 \, i_1) + sum_(k = 2)^K theta_(k \, i_(k - 1) \, i_k) = A$, $nabla A \( bold(theta) \) = mu$]],
)
] <gm:algo:chain_maxop>

== 总结
<总结>
- 图模型表示变量之间的条件依赖关系，从而指明它们的联合分布如何分解。

- 函数的世界与分布的世界之间存在清晰的类比： 计算链和计算图的对应物分别是马尔可夫链和贝叶斯网络。

- 对于指数族分布，链上以及更一般地树上的推断，在统计上和算法上都等价于对对数配分函数求微分。

- 前向-后向算法可以看作使用和-积代数，而维特比算法可以看作使用 max-plus 代数。 等价地，在对数域中，我们可以把前者看作使用软 max，把后者看作使用硬 max。
