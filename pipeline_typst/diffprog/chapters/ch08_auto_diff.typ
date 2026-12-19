#import "../template.typ": *

= 自动微分
<chap:auto_diff>

在#link(<chap:diff>)[第 2 章]中，我们回顾了微分的基础知识，并强调了两类线性映射的重要性：雅可比-向量积（JVP）及其伴随，即向量-雅可比积（VJP）。 在本章中，我们利用这两类线性映射来回顾#strong[前向模式]与#strong[反向模式]自动微分。我们从#strong[计算链]开始，然后推广到前馈网络与一般的#strong[计算图]。我们还将回顾检查点、可逆层以及随机化估计器。

== 计算链
<auto_diff:sec:chains>
首先，考虑一个表示函数 $f : cal(S)_0 arrow.r cal(S)_K$ 的#strong[计算链] （#link(<neural_nets:sec:comput_chains>)[第 4.1.1 小节]），它表示为复合序列 $f colon.eq f_K compose dots.h compose f_1$，其中 $f_k : cal(S)_(k - 1) arrow.r cal(S)_k$。$f$ 的计算可以展开为如下操作序列：

#eqblock("(8.1)", $ bold(s)_0 & in cal(S)_0\
bold(s)_1 & colon.eq f_1 \( bold(s)_0 \) in cal(S)_1\
 & quad dots.v\
bold(s)_K & colon.eq f_K \( bold(s)_(K - 1) \) in cal(S)_K\
f \( bold(s)_0 \) & colon.eq bold(s)_K . $) <auto_diff:eq:chain>

我们的目标是计算 $f$ 在给定输入 $bold(s)_0$ 附近的变分。在前馈网络中，这相当于在参数固定的条件下估计给定输入 $bold(s)_0$ 的影响（我们将在后文说明如何估计关于参数 $bold(w)$ 的变分）。

===== 雅可比矩阵
<雅可比矩阵>
我们首先考虑完整雅可比矩阵 $bold(partial) f \( bold(s)_0 \)$ 的计算， 正如记号 $bold(partial)$ 所示，将其视为一个#strong[矩阵]。 根据#link(<diff:thm:chain_rule>)[命题 2.2]，我们有

#eqblock("(8.2)", $ bold(partial) f \( bold(s)_0 \) = bold(partial) f_K \( bold(s)_(K - 1) \) dots.h bold(partial) f_1 \( bold(s)_0 \) \, $) <auto_diff:eq:chain_full_jac>

其中 $bold(partial) f_k \( bold(s)_(k - 1) \)$ 是在#link(<auto_diff:eq:chain>)[式 (8.1)]所定义的 $bold(s)_0 \, dots.h \, bold(s)_K$ 处计算的中间函数的雅可比矩阵。 我们也可能想计算雅可比矩阵的转置： $ bold(partial) f \( bold(s)_0 \)^top = bold(partial) f_1 \( bold(s)_0 \)^top dots.h bold(partial) f_K \( bold(s)_(K - 1) \)^top . $ 在这两种情况下，这种方法的主要缺点在于计算代价：计算完整的 $bold(partial) f \( bold(s)_0 \)$ 需要在内存中显式地构造中间雅可比矩阵，并进行矩阵-矩阵乘法。然而在实践中，很少需要计算完整的雅可比矩阵。事实上，很多时候我们只需要与 $bold(partial) f \( bold(s)_0 \)$ 做右乘或左乘。这分别引出了前向模式与反向模式自动微分。

=== 前向模式
<前向模式>
现在我们将雅可比 $partial f \( bold(s)_0 \)$ 解释为一个#strong[线性映射]，正如非加粗的 $partial$ 所示。 根据#link(<diff:thm:chain_rule_jvp_vjp>)[命题 2.6]，$partial f \( bold(s)_0 \)$ 是各中间线性映射的复合： $ partial f \( bold(s)_0 \) = partial f_K \( bold(s)_(K - 1) \) compose dots.h compose partial f_1 \( bold(s)_0 \) . $ 将 $partial f \( bold(s)_0 \)$ 作用于一个#strong[输入方向] $bold(v) in cal(S)_0$ 的求值，可以像#link(<auto_diff:eq:chain>)[式 (8.1)]中的函数本身一样，分解为若干中间计算： $ bold(t)_0 & colon.eq bold(v)\
bold(t)_1 & colon.eq partial f_1 \( bold(s)_0 \) \[ bold(t)_0 \]\
 & quad dots.v\
bold(t)_K & colon.eq partial f_K \( bold(s)_(K - 1) \) \[ bold(t)_(K - 1) \]\
partial f \( bold(s)_0 \) \[ bold(v) \] & colon.eq bold(t)_K . $ 每个中间量 $partial f_k \( bold(s)_(k - 1) \) \[ bold(t)_(k - 1) \]$ 都是一个雅可比-向量积（JVP），并且可以以#strong[前向]的方式、与中间状态 $bold(s)_k$ 的计算同步进行。 这也可以看作是将#link(<auto_diff:eq:chain_full_jac>)[式 (8.2)]中定义的矩阵与一个向量相乘，方向是#strong[从右到左]。这在#link(<auto_diff:fig:chain_jvp>)[图 8.1]中进行了说明，整个流程总结于#link(<auto_diff:algo:forward_chain>)[算法 8.1]中。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/auto_diff/fig/chain_jvp.pdf", width: 88%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 8.1* #h(0.4em) 计算链的前向模式自动微分。为了便于阅读，我们将中间的 JVP 记为二元函数 $partial f_k : bold(s)_(k - 1) \, bold(t)_(k - 1) mapsto partial f_k \( bold(s)_(k - 1) \) \[ bold(t)_(k - 1) \]$ 且 $partial f_k \( bold(s)_(k - 1) \) \[ bold(t)_(k - 1) \] = bold(t)_k$。]]
] <auto_diff:fig:chain_jvp>

#block(breakable: false, width: 100%, stroke: (bottom: 0.6pt + rgb("#888")), inset: (x: 0.4em, y: 0.6em), above: 1.0em, below: 1.1em)[
#grid(columns: (1.8em, 1fr), column-gutter: 0.7em, row-gutter: 0.42em,
    [], [*算法 8.1* #h(0.8em) 计算链的前向模式自动微分],
    grid.hline(stroke: 0.4pt + rgb("#aaa")),
    [], [#pad(left: 0.0em)[#strong[函数：] $f colon.eq f_K compose dots.h compose f_1$]],
    [], [#pad(left: 0.0em)[#strong[输入：]输入 $bold(s)_0 in cal(S)_0$，输入方向 $bold(v) in cal(S)_0$]],
    [1], [#pad(left: 0.0em)[初始化 $bold(t)_0 colon.eq bold(v)$]],
    [2], [#pad(left: 0.0em)[*对于* $k colon.eq 1 \, dots.h \, K$ *执行：*]],
    [3], [#pad(left: 1.25em)[计算 $bold(s)_k colon.eq f_k \( bold(s)_(k - 1) \) in cal(S)_k$ <auto_diff:line:forward_computations>]],
    [4], [#pad(left: 1.25em)[计算 $bold(t)_k colon.eq partial f_k \( bold(s)_(k - 1) \) \[ bold(t)_(k - 1) \] in cal(S)_k$]],
    [], [#pad(left: 0.0em)[#strong[输出：] $f \( bold(s)_0 \) colon.eq bold(s)_K$，$partial f \( bold(s)_0 \) \[ bold(v) \] = bold(t)_K$]],
)
] <auto_diff:algo:forward_chain>

===== 计算复杂度
<计算复杂度>
JVP 完全跟随 $f$ 的计算过程，只是额外传播一个变量 $bold(t)_k$。如果我们认为计算 $partial f_k$ 的代价与计算 $f_k$ 大致相当，那么计算一个 JVP 的计算代价大约是 $f$ 的两倍。更一般、更正式的论述见#link(<auto_diff:sec:complexity_dag>)[第 8.3.3 小节]。

===== 内存使用
<内存使用>
程序在某一求值步骤的内存使用，是指为保证其余所有步骤的执行而需要存储在内存中的变量数量。程序的内存代价则是所有求值步骤上的最大内存使用。就我们的目的而言，我们通过考察给定的程序来分析内存使用与内存代价。关于读取、写入、删除等内存操作的形式化定义及相关内存代价，可参见 #cite(<griewank2008evaluating>, form: "prose", supplement: [第 4 章])。

例如，要执行链 $f = f_K compose dots.h compose f_1$， 在每一步 $k$，我们只需要访问 $bold(s)_(k - 1)$ 即可执行程序的其余部分。在计算 $bold(s)_k$ 时，我们可以从内存中删除 $bold(s)_(k - 1)$ 并用 $bold(s)_k$ 替换它。因此，与 $f$ 的求值相关的内存代价就是各 $bold(s)_k$ 变量的最大维数。

对于前向模式自动微分，由于我们跟随 $f$ 的计算过程，在每一步 $k$，我们只需要访问 $bold(s)_(k - 1)$ 和 $bold(t)_(k - 1)$ 即可执行程序的其余部分。$bold(s)_(k - 1)$ 和 $bold(t)_(k - 1)$ 所占用的内存，在 $bold(s)_k \, bold(t)_k$ 计算出来之后可以直接复用。JVP 相关的内存使用总结于#link(<auto_diff:fig:chain_jvp_memory>)[图 8.2]中。总体而言，JVP 的内存代价恰好是函数本身内存代价的两倍。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/auto_diff/fig/chain_jvp_memory.pdf", width: 50%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 8.2* #h(0.4em) 计算链上前向模式自动微分的内存使用情况。 此处 $bold(t)_0 = bold(v)$，$bold(s)_K = f \( bold(s)_0 \)$，$bold(t)_K = partial f \( bold(s)_0 \) \[ bold(v) \]$。]]
] <auto_diff:fig:chain_jvp_memory>

=== 反向模式
<反向模式>
在机器学习中，大多数我们需要计算梯度的函数都形如 $ell compose f$，其中 $ell$ 是一个标量值损失函数，$f$ 是一个网络。如 #link(<diff:thm:chain_rule_scalar>)[命题 2.3] 所示，梯度具有如下形式 $ nabla \( ell compose f \) \( bold(s)_0 \) = partial f \( bold(s)_0 \)^(*) \[ nabla ell \( f \( bold(s)_0 \) \) \] . $ 这促使我们需要将#strong[伴随] $partial f \( bold(s)_0 \)^(*)$ 作用于 $nabla ell \( f \( bold(s)_0 \) \) in cal(S)_K$，以及更一般地作用于任意#strong[输出方向] $bold(u) in cal(S)_K$。 由 #link(<diff:thm:chain_rule_grad_vjp>)[命题 2.7]，我们有 $ partial f \( bold(s)_0 \)^(*) = partial f_1 \( bold(s)_0 \)^(*) compose dots.h compose partial f_K \( bold(s)_(K - 1) \)^(*) . $ 将 $partial f \( bold(s)_0 \)^(*)$ 作用于输出方向 $bold(u) in cal(S)_K$ 的求值可分解为 $ bold(r)_K & colon.eq bold(u)\
bold(r)_(K - 1) & colon.eq partial f_K \( bold(s)_(K - 1) \)^(*) \[ bold(r)_K \]\
 & quad dots.v\
bold(r)_0 & colon.eq partial f_1 \( bold(s)_0 \)^(*) \[ bold(r)_1 \]\
partial f \( bold(s)_0 \)^(*) \[ bold(u) \] & colon.eq bold(r)_0 . $ 每个中间伴随 $partial f_k \( bold(s)_(k - 1) \)^(*)$ 都对应一个向量-雅可比积（VJP）。与前向模式的关键区别在于，该过程沿计算链#strong[反向]进行，因此得名#strong[反向模式]自动微分。这也可以看作是从#strong[左到右]地乘以 #link(<auto_diff:eq:chain_full_jac>)[式 (8.2)]。该过程在 #link(<auto_diff:fig:chain_vjp>)[图 8.3] 中给出图示，并在 #link(<auto_diff:algo:reverse_chain>)[算法 8.2] 中加以总结。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/auto_diff/fig/chain_vjp.pdf", width: 88%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 8.3* #h(0.4em) 计算链上自动微分的反向模式。 为便于阅读，我们将中间 VJP 记为二元函数 $partial f_k^(*) : \( bold(s)_(k - 1) \, bold(r)_k \) mapsto partial f_k \( bold(s)_(k - 1) \)^(*) \[ bold(r)_k \]$， 其中 $partial f_k \( bold(s)_(k - 1) \)^(*) \[ bold(r)_k \] = bold(r)_(k - 1)$。]]
] <auto_diff:fig:chain_vjp>

#block(breakable: false, width: 100%, stroke: (bottom: 0.6pt + rgb("#888")), inset: (x: 0.4em, y: 0.6em), above: 1.0em, below: 1.1em)[
#grid(columns: (1.8em, 1fr), column-gutter: 0.7em, row-gutter: 0.42em,
    [], [*算法 8.2* #h(0.8em) 计算链的反向模式自动微分],
    grid.hline(stroke: 0.4pt + rgb("#aaa")),
    [], [#pad(left: 0.0em)[#strong[函数：] $f colon.eq f_K compose dots.h compose f_1$，]],
    [], [#pad(left: 0.0em)[#strong[输入：]输入 $bold(s)_0 in cal(S)_0$，输出方向 $bold(u) in cal(S)_K$]],
    [1], [#pad(left: 0.0em)[*对于* $k colon.eq 1 \, dots.h \, K$ *执行：* #h(0.8em) #text(size: 9pt)[▷ 前向传播] <auto_diff:line:reverse_mode_forward_start>]],
    [2], [#pad(left: 1.25em)[计算 $bold(s)_k colon.eq f_k \( bold(s)_(k - 1) \) in cal(S)_k$]],
    [3], [#pad(left: 0.0em)[初始化 $bold(r)_K colon.eq bold(u)$。]],
    [4], [#pad(left: 0.0em)[*对于* $k colon.eq K \, dots.h \, 1$ *执行：* #h(0.8em) #text(size: 9pt)[▷ 反向传播] <auto_diff:line:reverse_mode_backward_start>]],
    [5], [#pad(left: 1.25em)[计算 $bold(r)_(k - 1) colon.eq partial f_k \( bold(s)_(k - 1) \)^(*) \[ bold(r)_k \] in cal(S)_(k - 1)$]],
    [], [#pad(left: 0.0em)[#strong[输出：] $f \( bold(s)_0 \) colon.eq bold(s)_K$， $partial f \( bold(s)_0 \)^(*) \[ bold(u) \] = bold(r)_0$]],
)
] <auto_diff:algo:reverse_chain>

===== 计算复杂度
<计算复杂度-1>
就运算次数而言，VJP 只是沿计算链经过两次：先前向，再反向。如果我们认为中间 VJP 的代价与中间函数本身大致相当，那么 VJP 的代价仅为原函数的两倍，与 JVP 一样。更一般且更形式化的论述见 #link(<auto_diff:sec:complexity_dag>)[第 8.3.3 小节]。

===== 内存使用
<内存使用-1>
回顾一下，程序在某一求值步骤的内存使用量是指为保证剩余步骤的执行而需要存储在内存中的变量数目。如果我们检查 #link(<auto_diff:algo:backprop>)[算法 8.3]，要执行所有反向步骤，即第~#link(<auto_diff:line:reverse_mode_backward_start>)[第 4 行] 行中的循环，我们需要能够访问所有中间输入 $bold(s)_0 \, dots.h \, bold(s)_(K - 1)$。因此，反向模式自动微分的内存代价与计算链的长度 $K$ 成正比。#link(<auto_diff:fig:chain_vjp_memory>)[图 8.4] 展示了反向模式自动微分过程中的内存使用情况：它在前向传播结束前线性增长，随后逐渐下降，直到输出函数值与 VJP。这一内存代价可以通过 #link(<auto_diff:sec:checkpointing>)[第 8.5 节] 中介绍的检查点技术来缓解。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/auto_diff/fig/chain_vjp_memory.pdf", width: 88%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 8.4* #h(0.4em) 计算链上反向模式自动微分的内存使用情况。]]
] <auto_diff:fig:chain_vjp_memory>

===== 函数求值与 VJP 求值的解耦
<函数求值与-vjp-求值的解耦>
反向模式自动微分的额外内存代价也带来了一些好处。如果我们需要针对 $n$ 个不同的输出方向 $bold(u)_i$ 计算 $partial f \( bold(s)_0 \)^(*) \[ bold(u)_i \]$，我们只需计算并存储一次中间计算结果 $bold(s)_k$，然后调用 $n$ 次反向传播即可。换言之，通过在内存中存储中间计算结果 $bold(s)_k$，我们可以实例化一个#strong[VJP 算子]，并通过反向传播将其作用于任意 $bold(u)$。形式上，前向传播与反向传播可以解耦为 $ upright(f o r w a r d) \( f \, bold(s)_0 \) colon.eq \( f \( bold(s)_0 \) \, partial f \( bold(s)_0 \)^(*) \) $ 其中 $ partial f \( bold(s)_0 \)^(*) \[ bold(u) \] colon.eq upright(b a c k w a r d) \( bold(u) \; bold(s)_0 \, dots.h \, bold(s)_(K - 1) \) . $ 用函数式编程的术语来说，VJP $partial f \( bold(s)_0 \)^(*)$ 是一个#strong[闭包]，因为它包含了中间计算结果 $bold(s)_0 \, dots.h \, bold(s)_(K - 1)$。如果我们想把 JVP $partial f \( bold(s)_0 \)$ 作用于多个方向 $bold(v)_i$，也可以对它做同样的事情。

#thmbox("例", "8.1")[
#strong[参数固定的多层感知机]#h(0.5em) 作为贯穿全书的运行示例，考虑一个具有一个隐藏层且（目前）权重给定的多层感知机（MLP）。 如 #link(<chap:neural_nets>)[第 4 章] 所述，一个 MLP 可以分解为 $ bold(s)_0 & = bold(x)\
bold(s)_1 & = f_1 \( bold(s)_0 \) = sigma \( bold(A)_1 bold(s)_0 + bold(b)_1 \)\
bold(s)_2 & = f_2 \( bold(s)_1 \) = bold(A)_2 bold(s)_1 + bold(b)_2\
f \( bold(x) \) & = bold(s)_2 \, $ 其中 $bold(A)_1 \, bold(A)_2 \, bold(b)_1 \, bold(b)_2$ 为某些固定参数，$sigma$ 为某个激活函数，例如 softplus 激活函数 $sigma \( x \) = log \( 1 + e^x \)$，其导数为 $sigma' \( x \) = e^x \/ \( 1 + e^x \)$。

于是，$f$ 在输入 $bold(x)$ 处沿方向 $bold(v)$ 的 JVP 求值可以分解为 $ bold(t)_0 & = bold(v)\
bold(t)_1 & = sigma' \( bold(A)_1 bold(s)_0 + bold(b)_1 \) dot.c \( bold(A)_1 bold(t)_0 \)\
bold(t)_2 & = bold(A)_2 bold(t)_1\
partial f \( bold(x) \) \[ bold(v) \] & = bold(t)_2 \, $ 其中第二行用到了逐元素函数的 JVP，如 #link(<diff:exm:jvp_vjp_sep_func>)[例 8.4] 所示。

计算 $f$ 在 $bold(x)$ 处的 VJP 则需要在存储的激活值处计算各中间 VJP： $ bold(r)_2 & = bold(u)\
bold(r)_1 & = partial f_2 \( bold(s)_1 \)^(*) \[ bold(r)_2 \] = bold(A)_2^top bold(r)_2\
bold(r)_0 & = partial f_1 \( bold(s)_0 \)^(*) \[ bold(r)_1 \] = bold(A)_1^top \( sigma' \( bold(A)_1 bold(s)_0 + bold(b)_1 \) dot.c bold(r)_1 \)\
partial f \( bold(x) \)^(*) \[ bold(u) \] & = bold(r)_0 . $
] <auto_diff:exm:mlp>
=== 计算完整雅可比矩阵的复杂度
<计算完整雅可比矩阵的复杂度>
在本节中，我们分析前向模式与反向模式自动微分在计算计算链 $f = f_K compose dots.h compose f_1$（其中 $f_k : cal(S)_(k - 1) arrow.r cal(S)_k$）的#strong[完整]雅可比矩阵 $bold(partial) f \( bold(s)_0 \)$ 时的时间与空间复杂度。 我们假设 $cal(S)_k subset.eq bb(R)^(D_k)$，$D_K = M$ 且 $D_0 = D$。 因此，我们有 $f : bb(R)^D arrow.r bb(R)^M$ 以及 $bold(partial) f \( bold(s)_0 \) in bb(R)^(M times D)$。

#heading(level: 4, numbering: none)[前向模式自动微分的复杂度]
<前向模式自动微分的复杂度>
利用 #link(<diff:def:jac>)[定义 2.9]，我们发现可以通过与标准基向量 $bold(e)_j in bb(R)^D$ 相乘来提取雅可比矩阵的每一#strong[列] $\[ bold(partial) f \( bold(s)_0 \) \]_(: \, j) in bb(R)^M$，其中 $j in \[ D \]$： $ \[ bold(partial) f \( bold(s)_0 \) \]_(: \, 1) & = partial f \( bold(s)_0 \) \[ bold(e)_1 \]\
 & dots.v\
\[ bold(partial) f \( bold(s)_0 \) \]_(: \, D) & = partial f \( bold(s)_0 \) \[ bold(e)_D \] . $ 因此，计算完整的雅可比矩阵需要 $D$ 次与 $bb(R)^D$ 中向量的雅可比-向量积（JVP）。 假设链式复合中的每个 $f_k$ 都具有形式 $f_k : bb(R)^(D_(k - 1)) arrow.r bb(R)^(D_k)$， 将其视为矩阵，$bold(partial) f_k \( bold(s)_(k - 1) \)$ 的大小为 $D_k times D_(k - 1)$。因此，$D$ 次 JVP 的计算代价为 $O (D sum_(k = 1)^K D_k D_(k - 1))$。 内存代价为 $O \( max_(k in \[ K \]) D_k \)$，因为我们可以在每一层处理完毕后释放中间计算结果。 为简单起见，设 $D_1 = dots.h = D_(K - 1) = D$ 并利用 $D_K = M$，我们得到：计算 $D$ 次 JVP、从而用前向模式自动微分计算完整雅可比矩阵的计算代价为 $O \( M D^2 + K D^3 \)$。 内存代价为 $O \( max { D \, M } \)$。若函数只有一个输入（$D = 1$），则前向模式可以一次性计算出整个雅可比矩阵，此时退化为单个方向导数。

#heading(level: 4, numbering: none)[反向模式自动微分的复杂度]
<反向模式自动微分的复杂度>
利用 #link(<diff:def:jac>)[定义 2.9]，我们发现可以通过与标准基向量 $bold(e)_i in bb(R)^M$ 相乘来提取雅可比矩阵的每一#strong[行] $\[ bold(partial) f \( bold(s)_0 \) \]_i in bb(R)^D$，其中 $i in \[ M \]$： $ \[ bold(partial) f \( bold(s)_0 \) \]_1 & = partial f \( bold(s)_0 \)^(*) \[ bold(e)_1 \]\
 & dots.v\
\[ bold(partial) f \( bold(s)_0 \) \]_M & = partial f \( bold(s)_0 \)^(*) \[ bold(e)_M \] . $ 因此，计算完整的雅可比矩阵需要 $M$ 次与 $bb(R)^M$ 中向量的向量-雅可比积（VJP）。与前面一样，假设链式复合中的每个 $f_k$ 都具有形式 $f_k : bb(R)^(D_(k - 1)) arrow.r bb(R)^(D_k)$，则 $M$ 次 VJP 的计算代价为 $O (M sum_(k = 1)^K D_k D_(k - 1))$。 然而，内存代价为 $O \( sum_(k = 1)^K D_k \)$，因为我们需要为 $K$ 层中的每一层存储中间计算结果。为简单起见，设 $D_0 = dots.h = D_(K - 1) = D$ 并利用 $D_K = M$，我们得到：计算 $M$ 次 VJP、从而用反向模式自动微分计算完整雅可比矩阵的计算代价为 $O \( M^2 D + K M D^2 \)$。内存代价为 $O \( K D + M \)$。 若函数只有一个输出（$M = 1$），反向模式自动微分可以一次性计算出整个雅可比矩阵，此时退化为梯度。

#heading(level: 4, numbering: none)[何时使用前向模式与反向模式自动微分？]
<何时使用前向模式与反向模式自动微分>
我们在 #link(<autodiff:tab:chain_complexity>)[表 8.1] 中总结了时间与空间复杂度。一般而言，若 $M < D$，反向模式更具优势，但需要付出一定的内存代价。若 $M gt.eq D$，则前向模式更具优势。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#text(size: 9.5pt)[*表 8.1* #h(0.4em) 前向模式与反向模式自动微分在计算函数链 $f = f_K compose dots.h compose f_1$（其中当 $k = 1 \, dots.h \, K - 1$ 时 $f_k : bb(R)^D arrow.r bb(R)^D$，且 $f_K : bb(R)^D arrow.r bb(R)^M$）的完整雅可比矩阵时的时间与空间复杂度。 我们假设 $partial f_k$ 是稠密线性算子。 前向模式需要 $D$ 次 JVP。反向模式需要 $M$ 次 VJP。]]
#v(0.4em)
#align(center)[#align(center)[#table(
    columns: 3,
    align: (center,center,center,),
    table.header([], [前向模式], [反向模式],),
    table.hline(),
    [时间], [$O \( M D^2 + K D^3 \)$], [$O \( M^2 D + K M D^2 \)$],
    [空间], [$O \( max { M \, D } \)$], [$O \( K D + M \)$],
  )]]
] <autodiff:tab:chain_complexity>

== 前馈网络
<前馈网络>
在上一节中，我们针对输入为 $bold(s)_0 in cal(S)_0$ 的计算链推导了前向模式自动微分与反向模式自动微分。 在本节中，我们针对前馈网络推导反向模式自动微分，其中每一层 $f_k$ 现在允许显式地依赖于某些附加参数 $bold(w)_k in cal(W)_k$。递推式为 $ bold(s)_0 & colon.eq bold(x) in cal(S)_0\
bold(s)_1 & colon.eq f_1 \( bold(s)_0 \, bold(w)_1 \) in cal(S)_1\
 & quad dots.v\
bold(s)_K & colon.eq f_K \( bold(s)_(K - 1) \, bold(w)_K \) in cal(S)_K\
f \( bold(x) \, bold(w) \) & colon.eq bold(s)_K \, $ 其中 $cal(S)_0 = cal(X)$ 且 $bold(w) = \( bold(w)_1 \, dots.h \, bold(w)_K \) in cal(W)_1 times dots.h times cal(W)_K$。现在每个 $f_k$ 都是两个参数的函数。第一个参数依赖于上一层，而第二个参数不依赖。这在 #link(<auto_diff:fig:mlp_graph>)[图 8.5] 中进行了说明。 下面我们解释如何对前馈网络求微分。

=== 计算伴随量
<计算伴随量>
该函数的形式为 $f : cal(E) arrow.r cal(F)$，其中 $cal(E) colon.eq cal(X) times \( cal(W)_1 times dots.h times cal(W)_K \)$ 且 $cal(F) colon.eq cal(S)_K$。 由 #link(<diff:sec:jvp_vjp>)[第 2.3 节] 可知，VJP 的形式为 $partial f \( bold(x) \, bold(w) \)^(*) : cal(F) arrow.r cal(E)$。 因此，我们希望能够对任意 $bold(u) in cal(F)$ 计算 $partial f \( bold(x) \, bold(w) \)^(*) \[ bold(u) \] in cal(E)$。

幸运的是，反向递推只是对计算链情形的轻微修改。事实上，由于 $f_k : cal(E)_k arrow.r cal(F)_k$，其中 $cal(E)_k colon.eq cal(S)_(k - 1) times cal(W)_k$ 且 $cal(F)_k colon.eq cal(S)_k$， 中间的 VJP 具有形式 $partial f_k \( bold(s)_(k - 1) \, bold(w)_k \)^(*) : cal(F)_k arrow.r cal(E)_k$。 于是我们得到递推式 $ bold(r)_K & = bold(u) in cal(S)_K\
\( bold(r)_(K - 1) \, bold(g)_K \) & = partial f_K \( bold(s)_(K - 1) \, bold(w)_K \)^(*) \[ bold(r)_K \] in cal(S)_(K - 1) times cal(W)_K\
 & quad dots.v\
\( bold(r)_0 \, bold(g)_1 \) & = partial f_1 \( bold(s)_0 \, bold(w)_1 \)^(*) \[ bold(r)_1 \] in cal(S)_0 times cal(W)_1 . $ 最终输出为 $ partial f \( bold(x) \, bold(w) \)^(*) \[ bold(u) \] = \( bold(r)_0 \, \( bold(g)_1 \, dots.h \, bold(g)_K \) \) . $

=== 计算梯度
<计算梯度>
我们常常将网络与一个损失函数复合： $ L \( bold(w) \; bold(x) \, bold(y) \) colon.eq ell \( f \( bold(x) \, bold(w) \) \; bold(y) \) in bb(R) . $ 由 #link(<diff:thm:chain_rule_grad_vjp>)[命题 2.7] 可知，梯度由下式给出： $ nabla L \( bold(w) \; bold(x) \, bold(y) \) = \( bold(g)_1 \, dots.h \, bold(g)_K \) in cal(W)_1 times dots.h times cal(W)_K $ 其中 $ partial f \( bold(x) \, bold(w) \)^(*) \[ bold(u) \] = \( bold(r)_0 \, \( bold(g)_1 \, dots.h \, bold(g)_K \) \) \, $ 且 $bold(u) = nabla ell \( f \( bold(x) \, bold(w) \) \; bold(y) \) in cal(S)_K$。 输出 $bold(r)_0 in cal(S)_0$（其中 $cal(S)_0 = cal(X)$）对应于关于 $bold(x) in cal(X)$ 的梯度，通常并不需要，除非在生成式建模场景中。 完整流程总结于 #link(<auto_diff:algo:backprop>)[算法 8.3]。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/auto_diff/fig/mlp_graph.pdf", width: 88%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 8.5* #h(0.4em) 作为其参数的函数的 MLP 计算图。]]
] <auto_diff:fig:mlp_graph>

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/auto_diff/fig/mlp_vjp.pdf", width: 88%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 8.6* #h(0.4em) 自动微分的反向模式，又称梯度反向传播，用于计算 MLP 在输入-标签对上的损失的梯度。为便于阅读，我们将中间的 VJP 记为三个变量的函数 $partial f_k^(*) : \( bold(s)_(k - 1) \, bold(w)_(k - 1) \, bold(r)_k \) mapsto partial f_k \( bold(s)_(k - 1) \, bold(w)_k \)^(*) \[ bold(r)_k \]$， 其中 $partial f_k \( bold(s)_(k - 1) \, bold(w)_k \)^(*) \[ bold(r)_k \] = \( bold(r)_(k - 1) \, bold(g)_k \)$。]]
] <auto_diff:fig:mlp_vjp>

#block(breakable: false, width: 100%, stroke: (bottom: 0.6pt + rgb("#888")), inset: (x: 0.4em, y: 0.6em), above: 1.0em, below: 1.1em)[
#grid(columns: (1.8em, 1fr), column-gutter: 0.7em, row-gutter: 0.42em,
    [], [*算法 8.3* #h(0.8em) 前馈网络的梯度反向传播],
    grid.hline(stroke: 0.4pt + rgb("#aaa")),
    [], [#pad(left: 0.0em)[#strong[函数：]按顺序排列的 $f_1 \, dots.h \, f_K$]],
    [], [#pad(left: 0.0em)[#strong[输入：]数据点 $\( bold(x) \, bold(y) \) in cal(X) times cal(Y)$]],
    [], [#pad(left: 0.0em)[参数 $bold(w) = \( bold(w)_1 \, dots.h \, bold(w)_K \) in cal(W)_1 times dots.h times cal(W)_K$]],
    [1], [#pad(left: 0.0em)[初始化 $bold(s)_0 colon.eq bold(x)$ #h(0.8em) #text(size: 9pt)[▷ 前向传播]]],
    [2], [#pad(left: 0.0em)[*对于* $k colon.eq 1 \, dots.h \, K$ *执行：*]],
    [3], [#pad(left: 1.25em)[计算并存储 $bold(s)_k colon.eq f_k \( bold(s)_(k - 1) \, bold(w)_k \) in cal(S)_k$]],
    [4], [#pad(left: 0.0em)[计算 $ell \( bold(s)_K \; bold(y) \)$ 与 $bold(u) colon.eq nabla ell \( bold(s)_K \; bold(y) \) in cal(S)_K$]],
    [5], [#pad(left: 0.0em)[初始化 $bold(r)_K colon.eq bold(u) in cal(S)_K$ #h(0.8em) #text(size: 9pt)[▷ 反向传播]]],
    [6], [#pad(left: 0.0em)[*对于* $k colon.eq K \, dots.h \, 1$ *执行：*]],
    [7], [#pad(left: 1.25em)[计算 $\( bold(r)_(k - 1) \, bold(g)_k \) colon.eq partial f_k \( bold(s)_(k - 1) \, bold(w)_k \)^(*) \[ bold(r)_k \] in cal(S)_(k - 1) times cal(W)_k$]],
    [8], [#pad(left: 0.0em)[#strong[输出：] $L \( bold(w) \; bold(x) \, bold(y) \) colon.eq ell \( bold(s)_K \; bold(y) \)$， $nabla L \( bold(w) \; bold(x) \, bold(y) \) = \( bold(g)_1 \, dots.h \, bold(g)_K \)$]],
)
] <auto_diff:algo:backprop>

== 计算图
<auto_diff:sec:graphs>
在前几节中，我们回顾了针对计算链的自动微分及其向前馈网络的扩展。在本节中，我们回顾其向计算图的推广， 该计算图在 #link(<neural_nets:sec:comput_graphs>)[第 4.1.3 小节] 中已有介绍。我们的形式化假设（不失一般性）函数可以接受多个输入但只产生单个输出，因为我们总可以把多个输出打包成一个元组。这使得输出变量 $bold(s)_k$ 与函数 $f_k$ 之间建立了一一对应关系。

=== 前向模式
<前向模式-1>
前向模式对应于在输入方向 $bold(v) in cal(S)_0$ 上计算程序 的 JVP。 在#strong[计算链] $f colon.eq f_K compose dots.h compose f_1$ 的情形中， 每个 $f_k$ 接受#strong[单个]输入 $bold(s)_(k - 1) in cal(S)_(k - 1)$， 并且 每个 $partial f_k \( bold(s)_(k - 1) \)$ 接受单个输入方向 $bold(t)_(k - 1) in cal(S)_(k - 1)$。 于是，从 $bold(t)_0 colon.eq bold(v)$ 出发，第 $k in \[ K \]$ 次迭代上的前向传播为 $ bold(s)_k & colon.eq f_k \( bold(s)_(k - 1) \) in cal(S)_k\
bold(t)_k & colon.eq partial f_k \( bold(s)_(k - 1) \) \[ bold(t)_(k - 1) \] in cal(S)_k . $ 在#strong[计算图]的情形中， 计算图由按拓扑序排列的函数 $f_1 \, dots.h \, f_K$ 指定， 此时每个 $f_k$ 可以接受#strong[多个]输入 $\( bold(s)_(i_1) \, dots.h \, bold(s)_(i_(p_k)) \) in cal(S)_(i_1) times dots.h times cal(S)_(i_(p_k))$， 而每个 $partial f_k \( bold(s)_(i_1) \, dots.h \, bold(s)_(i_(p_k)) \)$ 接受同样多的输入方向 $\( bold(t)_(i_1) \, dots.h \, bold(t)_(i_(p_k)) \) in cal(S)_(i_1) times dots.h times cal(S)_(i_(p_k))$， 其中 $\( i_1 \, dots.h \, i_(p_k) \) colon.eq "pa" \( k \)$ 是 $f_k$ 的父节点。 于是，第 $k in \[ K \]$ 步上的前向传播同时计算中间输入与方向： $ bold(s)_k & colon.eq f_k \( bold(s)_(i_1) \, dots.h \, bold(s)_(i_(p_k)) \) in cal(S)_k\
bold(t)_k & colon.eq partial f_k \( bold(s)_(i_1) \, dots.h \, bold(s)_(i_(p_k)) \) \[ bold(t)_(i_1) \, dots.h \, bold(t)_(i_(p_k)) \] in cal(S)_k . $ 回顾一下，$partial_i f_k$ 表示对 $f_k$ 关于其第 $i$#super[th] 个参数求微分。 利用 #link(<diff:prop:multiple_inputs>)[命题 2.8] 中的扇入法则， 我们得到导数按如下方式传播： $ bold(t)_k = sum_(j = 1)^(p_k) partial_j f_k \( bold(s)_(i_1) \, dots.h \, bold(s)_(i_(p_k)) \) \[ bold(t)_(i_j) \] in cal(S)_k . $ 最终输出为 $partial f \( bold(s)_0 \) \[ bold(v) \] = bold(t)_K$。 由此得到的一般前向模式流程总结于 #link(<auto_diff:fig:comp_graph_forward_mode>)[图 8.7] 与 #link(<auto_diff:algo:jvp_graph>)[算法 8.4] 中。 直观地说，该算法就是在前向传播过程中计算并累加中间的 JVP。虽然未明确提及，但当没有子节点再依赖节点 $k$ 时，我们可以从内存中释放 $bold(s)_k$ 与 $bold(t)_k$。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/auto_diff/fig/forward_mode_comput_graphs.pdf", width: 88%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 8.7* #h(0.4em) 计算图中的前向模式自动微分。]]
] <auto_diff:fig:comp_graph_forward_mode>

#block(breakable: false, width: 100%, stroke: (bottom: 0.6pt + rgb("#888")), inset: (x: 0.4em, y: 0.6em), above: 1.0em, below: 1.1em)[
#grid(columns: (1.8em, 1fr), column-gutter: 0.7em, row-gutter: 0.42em,
    [], [*算法 8.4* #h(0.8em) 计算图的前向模式自动微分],
    grid.hline(stroke: 0.4pt + rgb("#aaa")),
    [], [#pad(left: 0.0em)[#strong[函数：]按拓扑序排列的 $f_1 \, dots.h \, f_K$]],
    [], [#pad(left: 0.0em)[#strong[输入：]输入 $bold(s)_0 in cal(S)_0$，输入方向 $bold(v) in cal(S)_0$]],
    [1], [#pad(left: 0.0em)[初始化 $bold(t)_0 colon.eq bold(v)$]],
    [2], [#pad(left: 0.0em)[*对于* $k colon.eq 1 \, dots.h \, K$ *执行：* #h(0.8em) #text(size: 9pt)[▷ 前向传播]]],
    [3], [#pad(left: 1.25em)[取出父节点 $\( i_1 \, dots.h \, i_(p_k) \) colon.eq "pa" \( k \)$]],
    [4], [#pad(left: 1.25em)[计算 $bold(s)_k colon.eq f_k \( bold(s)_(i_1) \, dots.h \, bold(s)_(i_(p_k)) \) in cal(S)_k$]],
    [5], [#pad(left: 1.25em)[计算 $ bold(t)_k & colon.eq partial f_k \( bold(s)_(i_1) \, dots.h \, bold(s)_(i_(p_k)) \) \[ bold(t)_(i_1) \, dots.h \, bold(t)_(i_(p_k)) \]\
 & = sum_(j = 1)^(p_k) partial_j f_k \( bold(s)_(i_1) \, dots.h \, bold(s)_(i_(p_k)) \) \[ bold(t)_(i_j) \] in cal(S)_k . $]],
    [6], [#pad(left: 0.0em)[#strong[输出：]$f \( bold(s)_0 \) colon.eq bold(s)_K in cal(S)_K$， $partial f \( bold(s)_0 \) \[ bold(v) \] = bold(t)_K in cal(S)_K$]],
)
] <auto_diff:algo:jvp_graph>

=== 反向模式
<反向模式-1>
反向模式对应于在输出方向 $bold(u) in cal(S)_K$ 上计算程序 的 VJP。在#strong[计算链] $f colon.eq f_K compose dots.h compose f_1$ 的情形中，每个中间变量 $bold(s)_k$ 都#strong[只被使用一次]，用于计算下一个变量 $bold(s)_(k + 1) colon.eq f_(k + 1) \( bold(s)_k \)$。要计算链的 VJP，只需将操作的顺序反过来，并使用相应的 VJP 即可。 由于每个函数只接受单个输入，每个 VJP $partial f_k \( bold(s)_k \)^(*) \[ bold(r)_k \]$ 产生#strong[单个]输出方向 $bold(r)_(k - 1) in cal(S)_k$。 因此，反向传播从 $k colon.eq K$ 进行到 $k colon.eq 1$， 从 $bold(r)_K colon.eq bold(u)$ 出发， $ bold(r)_(k - 1) colon.eq partial f_k \( bold(s)_(k - 1) \)^(*) \[ bold(r)_k \] in cal(S)_(k - 1) . $ 最终输出为 $bold(r)_0 colon.eq partial f \( bold(s)_0 \)^(*) \[ bold(u) \]$。

在#strong[计算图]中，中间变量可能被使用不止一次，因为节点 $k$ 可能有多个子节点。这使计算图的反向过程变得复杂。 为了规避这一问题， 遵循 Roy Frostig 的形式化体系 @pml2_book[第 6.2.2.2 节]， 我们可以在形式上 区分 $f_k$ 的输出 $bold(s)_k$ 与 $f_j$ 的输入 $bold(s)_(k arrow.r j)$（其中 $j in "ch" \( k \)$，即 $f_k$ 的子节点）。 为此，我们引入一个简单地复制 $bold(s)_k$ 的操作， $ upright(d u p) \( bold(s)_k \) & colon.eq \( bold(s)_k \, dots.h \, bold(s)_k \) . $ $upright(d u p)$ 输出的元组长度为 $\| "ch" \( k \) \|$。 于是，前向传播在形式上可以改写为：对 $k in \[ K \]$， $ bold(s)_k colon.eq f_k \( bold(s)_(i_1 arrow.r k) \, dots.h \, bold(s)_(i_(p_k) arrow.r k) \) $ 其中 $\( i_1 \, dots.h \, i_(p_k) \) colon.eq "pa" \( k \)$， 随后执行 $ \( bold(s)_(k arrow.r j_1) \, dots.h \, bold(s)_(k arrow.r j_(c_k)) \) colon.eq upright(d u p) \( bold(s)_k \) \, $ 其中 $\( j_1 \, dots.h \, j_(c_k) \) colon.eq "ch" \( k \)$。这种做法的好处是，每个被复制的输出只作为输入传给后续的子函数一次。得益于此，我们现在可以在反向传播中为每个变量 $bold(s)_(i arrow.r j)$ 或 $bold(s)_k$ 关联唯一一个对应的中间变量 $bold(r)_(i arrow.r j)$ 或 $bold(r)_k$。于是，反向模式只需按相反顺序依次经过各函数 $f_k$ 的 VJP 以及 $upright(d u p)$ 的 VJP 即可写出。

对于 $upright(d u p)$ 操作的 VJP， 设反向传播中与 $bold(s)_(k arrow.r j_1) \, dots.h \, bold(s)_(k arrow.r j_(c_k))$ 相关联的中间变量为 $bold(r)_(k arrow.r j_1) \, dots.h \, bold(r)_(k arrow.r j_(c_k))$。 根据 #link(<diff:prop:multiple_outputs>)[命题 2.9] 中的扇出规则，第 $k$ 次迭代中 $upright(d u p)$ 操作的 VJP 为 $ bold(r)_k & = upright(d u p) \( bold(s)_k \)^(*) \[ bold(r)_(k arrow.r j_1) \, dots.h \, bold(r)_(k arrow.r j_(c_k)) \]\
 & = sum_(i = 1)^(c_k) upright(d u p)_i \( bold(s)_k \)^(*) \[ bold(r)_(k arrow.r j_i) \]\
 & = sum_(i = 1)^(c_k) bold(r)_(k arrow.r j_i) . $ 在最后一行中，我们利用了由复制操作的定义可知 $upright(d u p)_i \( bold(s) \) = bold(s)$，因此 $partial upright(d u p)_i \( bold(s) \) = "I"$ 且 $partial upright(d u p)_i \( bold(s) \)^(*) = "I"$。$upright(d u p)$ 的 VJP 说明了为什么当某个中间值 $bold(s)_k$ 被后续函数 $f_(j_1) \, dots.h \, f_(j_(c_k))$（其中 $\( j_1 \, dots.h \, j_(c_k) \) colon.eq "ch" \( k \)$）使用时，关于 $bold(s)_k$ 的导数需要把经由各 $f_j$ 函数的所有变化累加到变量 $bold(r)_k$ 中。

对于各函数 $f_k$ 的 VJP，根据 #link(<diff:prop:multiple_inputs>)[命题 2.8] 中的扇入规则，VJP 返回#strong[多个]输出变化量， $ bold(r)_(i_1 arrow.r k) \, dots.h \, bold(r)_(i_(p_k) arrow.r k) = partial f_k \( bold(s)_(i_1 arrow.r k) \, dots.h \, bold(s)_(i_(p_k) arrow.r k) \)^(*) \[ bold(r)_k \] \, $ 其中 $\( i_1 \, dots.h \, i_(p_k) \) colon.eq "pa" \( k \)$， 并且对 $j in { 1 \, dots.h \, p_k }$， $ bold(r)_(i_j arrow.r k) colon.eq partial_j f_k \( bold(s)_(i_1 arrow.r k) \, dots.h \, bold(s)_(i_(p_k) arrow.r k) \)^(*) \[ bold(r)_k \] in cal(S)_(i_j) . $ 整体形式化体系总结于 #link(<auto_diff:fig:comp_graph_reverse_mode>)[图 8.8]。

#heading(level: 4, numbering: none)[实现]
<实现>
复制操作 $upright(d u p)$ 只是一种用于在数学上推导反向模式的形式化手段。在实践中，变量 $bold(s)_k$ 并不会被复制，而是在反向传播过程中被多次访问。每当计算出变量 $bold(r)_(k arrow.r j)$ 时，就把它累加进 $bold(r)_k$，从而得到变量 $bold(r)_k$。因此，对每个 $k in \[ K \]$，我们可以计算 VJP 并执行就地更新， $ bold(r)_(i_1 arrow.r k) \, dots.h \, bold(r)_(i_(p_k) arrow.r k) & = partial f_k \( bold(s)_(i_1) \, dots.h \, bold(s)_(i_(p_k)) \)^(*) \[ bold(r)_k \]\
bold(r)_(i_j) & arrow.l bold(r)_(i_j) + bold(r)_(i_j arrow.r k) quad forall j in { 1 \, dots.h \, p_k } . $ 拓扑排序保证了当我们到达 $f_k$ 时，$bold(r)_k$ 已被完整计算。由此得到的通用反向模式流程见 #link(<auto_diff:algo:vjp_graph>)[算法 8.5]。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/auto_diff/fig/reverse_mode_comput_graphs.pdf", width: 88%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 8.8* #h(0.4em) 计算图中的反向模式自动微分。]]
] <auto_diff:fig:comp_graph_reverse_mode>

#block(breakable: false, width: 100%, stroke: (bottom: 0.6pt + rgb("#888")), inset: (x: 0.4em, y: 0.6em), above: 1.0em, below: 1.1em)[
#grid(columns: (1.8em, 1fr), column-gutter: 0.7em, row-gutter: 0.42em,
    [], [*算法 8.5* #h(0.8em) 计算图的反向模式自动微分],
    grid.hline(stroke: 0.4pt + rgb("#aaa")),
    [], [#pad(left: 0.0em)[#strong[函数：] 按拓扑序排列的 $f_1 \, dots.h \, f_K$]],
    [], [#pad(left: 0.0em)[#strong[输入：] 输入 $bold(s)_0 in cal(S)_0$，输出方向 $bold(u) in cal(S)_K$]],
    [1], [#pad(left: 0.0em)[*对于* $k colon.eq 1 \, dots.h \, K$ *执行：* #h(0.8em) #text(size: 9pt)[▷ 前向传播]]],
    [2], [#pad(left: 1.25em)[取出父节点 $\( i_1 \, dots.h \, i_(p_k) \) colon.eq "pa" \( k \)$]],
    [3], [#pad(left: 1.25em)[计算 $bold(s)_k colon.eq f_k \( bold(s)_(i_1) \, dots.h \, bold(s)_(i_(p_k)) \) in cal(S)_k$]],
    [4], [#pad(left: 1.25em)[实例化 VJP $l_k colon.eq partial f_k \( bold(s)_(i_1) \, dots.h \, bold(s)_(i_(p_k)) \)^(*)$]],
    [5], [#pad(left: 0.0em)[初始化 $bold(r)_K colon.eq bold(u)$， $bold(r)_k arrow.l 0 med forall k in { 0 \, dots.h \, K - 1 }$ #h(0.8em) #text(size: 9pt)[▷ 反向传播]]],
    [6], [#pad(left: 0.0em)[*对于* $k colon.eq K \, dots.h \, 1$ *执行：*]],
    [7], [#pad(left: 1.25em)[取出父节点 $\( i_1 \, dots.h \, i_(p_k) \) colon.eq "pa" \( k \)$]],
    [8], [#pad(left: 1.25em)[计算 $bold(r)_(i_1 arrow.r k) \, dots.h \, bold(r)_(i_(p_k) arrow.r k) colon.eq l_k \[ bold(r)_k \]$]],
    [9], [#pad(left: 1.25em)[计算 $bold(r)_(i_j) arrow.l bold(r)_(i_j) + bold(r)_(i_j arrow.r k) in cal(S)_(i_j) med forall j in { 1 \, dots.h \, p_k }$]],
    [10], [#pad(left: 0.0em)[#strong[输出：] $f \( bold(s)_0 \) colon.eq bold(s)_K in cal(S)_K$， $partial f \( bold(s)_0 \)^(*) \[ bold(u) \] = bold(r)_0 in cal(S)_0$]],
)
] <auto_diff:algo:vjp_graph>

#thmbox("例", "8.2")[
#strong[前向模式与反向模式的例子]#h(0.5em) 我们用 #link(<auto_diff:fig:graph_comput_simplified>)[图 8.9] 来说明计算图中的前向模式与 反向模式。假设中间变量 $bold(s)_1 \, dots.h \, bold(s)_7$ 已经计算完毕。 #strong[前向模式]对应于 $ bold(t)_0 & colon.eq bold(v)\
bold(t)_1 & colon.eq partial f_1 \( bold(s)_0 \) \[ bold(t)_0 \]\
bold(t)_2 & colon.eq partial f_2 \( bold(s)_0 \) \[ bold(t)_0 \]\
bold(t)_3 & colon.eq partial f_3 \( bold(s)_1 \) \[ bold(t)_1 \]\
bold(t)_4 & colon.eq partial f_4 \( bold(s)_2 \, bold(s)_3 \) \[ bold(t)_2 \, bold(t)_3 \] = partial_1 f_4 \( bold(s)_2 \, bold(s)_3 \) \[ bold(t)_2 \] + partial_2 f_4 \( bold(s)_2 \, bold(s)_3 \) \[ bold(t)_3 \]\
bold(t)_5 & colon.eq partial f_5 \( bold(s)_1 \, bold(s)_4 \) \[ bold(t)_1 \, bold(t)_4 \] = partial_1 f_5 \( bold(s)_1 \, bold(s)_4 \) \[ bold(t)_1 \] + partial_2 f_5 \( bold(s)_1 \, bold(s)_4 \) \[ bold(t)_4 \]\
bold(t)_6 & colon.eq partial f_6 \( bold(s)_5 \) \[ bold(t)_5 \]\
bold(t)_7 & colon.eq partial f_7 \( bold(s)_4 \, bold(s)_6 \) \[ bold(t)_4 \, bold(t)_6 \] = partial_1 f_7 \( bold(s)_4 \, bold(s)_6 \) \[ bold(t)_4 \] + partial_2 f_7 \( bold(s)_4 \, bold(s)_6 \) \[ bold(t)_6 \] . $ #strong[反向模式]对应于 $ \( bold(r)_(4 arrow.r 7) \, bold(r)_(6 arrow.r 7) \) & colon.eq partial f_7 \( bold(s)_4 \, bold(s)_6 \)^(*) \[ bold(r)_7 \] quad &  & bold(r)_7 colon.eq bold(u)\
bold(r)_(5 arrow.r 6) & colon.eq partial f_6 \( bold(s)_5 \)^(*) \[ bold(r)_6 \] quad &  & bold(r)_6 colon.eq bold(r)_(6 arrow.r 7)\
\( bold(r)_(1 arrow.r 5) \, bold(r)_(4 arrow.r 5) \) & colon.eq partial f_5 \( bold(s)_1 \, bold(s)_4 \)^(*) \[ bold(r)_5 \] quad &  & bold(r)_5 colon.eq bold(r)_(5 arrow.r 6)\
\( bold(r)_(2 arrow.r 4) \, bold(r)_(3 arrow.r 4) \) & colon.eq partial f_4 \( bold(s)_2 \, bold(s)_3 \)^(*) \[ bold(r)_4 \] quad &  & bold(r)_4 colon.eq bold(r)_(4 arrow.r 5) + bold(r)_(4 arrow.r 7)\
bold(r)_(1 arrow.r 3) & colon.eq partial f_3 \( bold(s)_1 \)^(*) \[ bold(r)_3 \] quad &  & bold(r)_3 colon.eq bold(r)_(3 arrow.r 4)\
bold(r)_(0 arrow.r 2) & colon.eq partial f_2 \( bold(s)_0 \)^(*) \[ bold(r)_2 \] quad &  & bold(r)_2 colon.eq bold(r)_(2 arrow.r 4)\
bold(r)_(0 arrow.r 1) & colon.eq partial f_1 \( bold(s)_0 \)^(*) \[ bold(r)_1 \] quad &  & bold(r)_1 colon.eq bold(r)_(1 arrow.r 3) + bold(r)_(1 arrow.r 5)\
 &  &  & bold(r)_0 colon.eq bold(r)_(0 arrow.r 1) + bold(r)_(0 arrow.r 2) . $
] <auto_diff:exm:forward_and_reverse_modes>
#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/auto_diff/fig/graph_comput_simplified.pdf", width: 88%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 8.9* #h(0.4em) 与 #link(<neural_nets:fig:simple_graph>)[图 4.3] 相同的计算图， 但为简洁起见省略了每个 $f_k$ 的具体定义。]]
] <auto_diff:fig:graph_comput_simplified>

=== 复杂度与 Baur-Strassen 定理
<auto_diff:sec:complexity_dag>
对于计算由计算图表示的函数 $f : cal(E) arrow.r bb(R)$ 的梯度，我们看到反向模式比前向模式更高效。如前所述，假设 DAG 中的初等函数 $f_k$ 及其 VJP 具有大致相同的计算复杂度，那么 $f$ 与 $nabla f$ 也具有大致相同的计算复杂度。这一事实至关重要，是现代机器学习所依赖的支柱：它使我们能够通过梯度下降来优化高维函数。

对于在 #link(<neural_nets:sec:arithmetic_circuits>)[第 4.1.4 小节] 中回顾过的算术电路，这一关键事实在著名的 Baur-Strassen 定理 @baur1983complexity 中得到了更精确的刻画。若 $f$ 是多项式，则其梯度 $nabla f$ 也是多项式。该定理给出了由计算 $f$ 的最优电路的规模来界定计算 $nabla f$ 的最优电路规模的上界。

#thmbox("命题", "8.1")[
#strong[Baur-Strassen 定理]#h(0.5em) 对任意多项式 \
$f : cal(E) arrow.r bb(R)$，我们有 $ S \( nabla f \) lt.eq 5 dot.op S \( f \) \, $ 其中多项式 $f$ 的规模 $S \( f \)$ 定义见 #link(<neural_nets:def:circuit_size>)[定义 4.1]。
]
#cite(<morgenstern_1985>, form: "prose") 给出了一个基于反向归纳的更简单的证明。另见 #cite(<chen_2011>, form: "prose") 中定理 9.10 的证明。对于包含 $+$ 和 $times$ 之外更多原始函数的一般计算图，也可以得到类似的结果；例如参见 @bolte2022complexity[Theorem 2]。

== 实现
<实现-1>
=== 原始函数
<原始函数>
自动微分系统实现了一组原始函数或初等函数 $cal(A)$，它们作为构建模块，通过函数复合来构造其他函数。例如，我们看到在算术电路中（#link(<neural_nets:sec:arithmetic_circuits>)[第 4.1.4 小节]），$cal(A) = { + \, times }$。更一般地，$cal(A)$ 可以包含表达程序所需的全部函数。然而我们要强调，$cal(A)$ 不一定局限于 log 和 exp 这类低层函数，也可以包含更高层的函数。例如，尽管 log-sum-exp 可以表示为初等运算（log、求和、exp）的复合，但它通常被单独作为一个原始函数纳入，这既因为它是一个非常常用的构建模块，也是出于数值稳定性的考虑。

=== 对函数复合的封闭性
<对函数复合的封闭性>
计算图中的每个函数 $f_k$ 都属于某个集合 $cal(F)$，即系统所支持的函数类。自动微分实现的一个理想性质是集合 $cal(F)$ 对函数复合是#strong[封闭]的，即若 $f in cal(F)$ 且 $g in cal(F)$，则 $f compose g in cal(F)$。这意味着复合后的函数本身又可以用于构造新的函数。这一性质对于支持高阶微分（#link(<chap:higher>)[第 9 章]）和自动线性转置（#link(<auto_diff:sec:auto_linear_transposition>)[第 8.4.4 小节]）也至关重要。当 $f_k$ 是 $cal(A)$ 中初等函数的复合时，$f_k$ 本身就是一个#strong[嵌套]的 DAG。然而，我们总可以对每个复合函数进行#strong[内联]，使得 DAG 中的所有函数都属于 $cal(A)$。

=== JVP 与 VJP 的例子
<jvp-与-vjp-的例子>
自动微分系统必须为每个 $f in cal(A)$ 实现其 JVP 以支持前向模式，并实现其 VJP 以支持反向模式。下面给出几个例子。我们从线性函数的 JVP 和 VJP 开始。

#thmbox("例", "8.3")[
#strong[线性函数的 JVP 与 VJP]#h(0.5em) 考虑矩阵-向量乘积 $f \( bold(W) \) = bold(W) bold(x) in bb(R)^M$，其中 $bold(x) in bb(R)^D$ 固定，$bold(W) in bb(R)^(M times D)$。正如 #link(<diff:sec:need_linear_maps>)[第 2.3.1 小节] 中已经提到的， $f$ 在 $bold(W) in bb(R)^(M times D)$ 处沿输入方向 $bold(V) in bb(R)^(M times D)$ 的 JVP 就是 $ partial f \( bold(W) \) \[ bold(V) \] = f \( bold(V) \) = bold(V) bold(x) in bb(R)^M . $ 为求相应的 VJP，我们注意到对任意 $bold(u) in bb(R)^M$ 和 $bold(V) in bb(R)^(M times D)$，必有 $chevron.l partial f \( bold(W) \) \[ bold(V) \] \, bold(u) chevron.r = chevron.l bold(V) \, partial f \( bold(W) \)^(*) \[ bold(u) \] chevron.r$。利用迹的性质，我们有 $ chevron.l partial f \( bold(W) \) \[ bold(V) \] \, bold(u) chevron.r = chevron.l bold(V) bold(x) \, bold(u) chevron.r = "tr" \( bold(x)^top bold(V)^top bold(u) \) = chevron.l bold(V) \, bold(u) bold(x)^top chevron.r . $ 因此，我们得到 VJP 为 $ partial f \( bold(W) \)^(*) \[ bold(u) \] = bold(u) bold(x)^top in bb(R)^(M times D) . $ 类似地，现在考虑矩阵-矩阵乘积 $f \( bold(W) \) = bold(W) bold(X)$，其中 $bold(W) in bb(R)^(M times D)$，$bold(X) in bb(R)^(D times N)$ 固定。 在 $bold(W) in bb(R)^(M times D)$ 处沿输入方向 $bold(V) in bb(R)^(M times D)$ 的 JVP 就是 $ partial f \( bold(W) \) \[ bold(V) \] = f \( bold(V) \) = bold(V) bold(X) in bb(R)^(M times N) . $ 沿输出方向 $bold(U) in bb(R)^(M times N)$ 的 VJP 为 $ partial f \( bold(W) \)^(*) \[ bold(U) \] = bold(U) bold(X)^top in bb(R)^(M times D) . $
] <diff:exm:vjp_lin_mat>
另一个简单的例子是逐元素可分函数。

#thmbox("例", "8.4")[
#strong[可分函数的 JVP 与 VJP]#h(0.5em) 考虑函数 $f \( bold(w) \) colon.eq \( g_1 \( w_1 \) \, dots.h \, g_P \( w_P \) \)$， 其中每个 $g_i : bb(R) arrow.r bb(R)$ 都有导数 $g'_i$。 此时雅可比矩阵是一个对角矩阵 $ bold(partial) f \( bold(w) \) = "diag" \( g'_1 \( w_1 \) \, dots.h \, g'_P \( w_P \) \) in bb(R)^(P times P) . $ 在这种情况下，JVP 与 VJP 实际上是相同的： $ partial f \( bold(w) \) \[ bold(v) \] = partial f \( bold(w) \)^(*) \[ bold(v) \] = \( g'_1 \( w_1 \) \, dots.h \, g'_P \( w_P \) \) dot.c bold(v) \, $ 其中 $dot.c$ 表示逐元素乘法。
] <diff:exm:jvp_vjp_sep_func>
=== 自动线性转置
<auto_diff:sec:auto_linear_transposition>
乍看之下，若想同时支持前向模式和反向模式，似乎需要对每个原始运算 $f in cal(A)$ 同时实现 JVP 和 VJP。幸运的是，存在一种方法可以从 JVP 恢复出 VJP，反之亦然。

我们在 #link(<diff:sec:jvp_vjp>)[第 2.3 节] 中看到，若 $l \( bold(w) \)$ 是线性映射，则其 JVP 为 $partial l \( bold(w) \) \[ bold(v) \] = l \( bold(v) \)$（与 $bold(w)$ 无关）。反之，其 VJP 为 $partial l \( bold(w) \)^(*) \[ bold(u) \] = l^(*) \( bold(u) \)$，其中 $l^(*)$ 是 $l$ 的伴随算子 （同样与 $bold(w)$ 无关）。

让我们定义 $l \( bold(u) \; bold(w) \) colon.eq partial f \( bold(w) \)^(*) \[ bold(u) \]$，即 $f$ 在输出方向 $bold(u)$ 上的 VJP。由于 $l \( bold(u) \; bold(w) \)$ 关于 $bold(u)$ 是线性的，我们可以应用上述推理来计算它的 VJP： $ partial l \( bold(u) \; bold(w) \)^(*) \[ bold(v) \] = l^(*) \( bold(v) \; bold(w) \) = partial f \( bold(w) \)^(* *) \[ bold(v) \] = partial f \( bold(w) \) \[ bold(v) \] \, $ 它与 $bold(u)$ 无关。换言之，VJP 的 VJP 就是相应的 JVP！这意味着，即使我们只能访问 VJP，也可以实现前向模式自动微分。作为说明和合理性检验，我们给出以下例子。

#thmbox("例", "8.5")[
#strong["点积"的自动转置]#h(0.5em) 如果我们定义 \
$f \( bold(x) \, bold(W) \) colon.eq bold(W) bold(x)$， 根据 #link(<diff:exm:vjp_lin_mat>)[例 8.3]，我们知道 $ partial f \( bold(x) \, bold(W) \)^(*) \[ bold(u) \] & = \( bold(W)^top bold(u) \, bold(u) bold(x)^top \)\
 & = \( f \( bold(u) \, bold(W)^top \) \, f \( bold(x)^top \, bold(u) \) \)\
 & eq.colon l \( bold(u) \; bold(x) \, bold(W) \) . $ 利用 #link(<diff:prop:multiple_outputs>)[命题 2.9]，我们得到 $ partial l \( bold(u) \; bold(x) \, bold(W) \)^(*) \[ bold(v) \, bold(V) \] & = f \( bold(v) \, bold(W) \) + f \( bold(x) \, bold(V) \)\
 & = bold(W) bold(v) + bold(V) bold(x)\
 & = partial f \( bold(x) \, bold(W) \) \[ bold(v) \, bold(V) \] . $
]
另一个方向，即从 JVP 自动构造 VJP，也是可行的，但技术上更为复杂，依赖于#strong[部分求值]（partial evaluation）的概念 @frostig_2021@radul_2022。

== 检查点
<auto_diff:sec:checkpointing>
我们看到，前向模式自动微分可以沿途从内存中释放中间计算结果，而反向模式自动微分则需要缓存所有中间结果。这意味着，标准形式的反向模式自动微分的内存复杂度随计算图中节点数线性增长。规避这一问题的一种常用技术是检查点（checkpointing），它以计算时间换取更好的内存使用。检查点的工作方式是：有选择地只存储一部分中间值（称为#strong[检查点]），其余的则在需要时即时重新计算。检查点在计算图中的具体位置选择决定了内存与计算之间的权衡。虽然可以在用户指定的位置启发式地设置检查点，但也可以通过算法来执行检查点策略，#cite(<griewank1992achieving>, form: "prose")@griewank2008evaluating 对此进行了深入研究。在本节中，我们回顾两种分治算法：递归折半与动态规划。为简单起见，我们的讨论聚焦于计算链 $f = f_K compose dots.h compose f_1$，其中 $f_k : bb(R)^D arrow.r bb(R)^D$。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/auto_diff/fig/checkpoint.pdf", width: 88%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 8.10* #h(0.4em) 检查点通过有选择地只存储一部分中间值（称为检查点），其余的即时重新计算，以计算时间换取更好的内存使用。递归折半与动态规划是选择检查点位置的两种分治策略。]]
] <auto_diff:fig:checkpointing>

===== 两个极端情形下的计算与内存复杂度
<两个极端情形下的计算与内存复杂度>
设 $cal(C) \( K \)$ 为对各个函数 $f_k$ 的调用次数（我们忽略计算中间 VJP 的开销），$cal(M) \( K \)$ 为在计算链 $f = f_K compose dots.h compose f_1$ 上执行反向模式自动微分时缓存的函数输入个数。在一个极端，如果我们存储所有中间计算结果，如 #link(<auto_diff:algo:reverse_chain>)[算法 8.2] 所做的那样，为了只计算 VJP $partial f \( bold(s)_0 \)^(*) \[ bold(u) \]$，我们有 $ cal(C) \( K \) = K - 1 quad upright("且") quad cal(M) \( K \) = K . $ 这在计算复杂度上是最优的，但在内存上是次优的。在另一个极端，如果我们只存储初始输入，如 #link(<auto_diff:algo:reverse_full_recompute>)[算法 8.6] 所做的那样，则有 $ cal(C) \( K \) = K \( K - 1 \) \/ 2 quad upright("且") quad cal(M) \( K \) = 1 . $ 这在内存上是最优的，但导致关于 $K$ 呈二次方的计算复杂度。

#block(breakable: false, width: 100%, stroke: (bottom: 0.6pt + rgb("#888")), inset: (x: 0.4em, y: 0.6em), above: 1.0em, below: 1.1em)[
#grid(columns: (1.8em, 1fr), column-gutter: 0.7em, row-gutter: 0.42em,
    [], [*算法 8.6* #h(0.8em) 常数内存的反向模式自动微分 \
$mono("vjp_full_recompute") \( f_K compose dots.h compose f_1 \, bold(s)_0 \, bold(u) \) colon.eq partial \( f_K compose dots.h compose f_1 \) \( bold(s)_0 \)^(*) \[ bold(u) \]$],
    grid.hline(stroke: 0.4pt + rgb("#aaa")),
    [], [#pad(left: 0.0em)[#strong[输入：] 计算链 $f_K compose dots.h compose f_1$，输入 $bold(s)_0 in cal(S)_0$，输出方向 $bold(u) in cal(S)_K$]],
    [1], [#pad(left: 0.0em)[*如果* $K = 1$ *则：*]],
    [2], [#pad(left: 1.25em)[#strong[返回] $partial f_1 \( bold(s)_0 \)^(*) \[ bold(u) \]$]],
    [], [#pad(left: 0.0em)[*否则：*]],
    [3], [#pad(left: 1.25em)[置 $bold(r)_K = bold(u)$]],
    [4], [#pad(left: 1.25em)[*对于* $k colon.eq K \, dots.h \, 1$ *执行：*]],
    [5], [#pad(left: 2.5em)[计算 $bold(s)_(k - 1) = \( f_(k - 1) compose dots.h compose f_1 \) \( bold(s)_0 \)$]],
    [6], [#pad(left: 2.5em)[计算 $bold(r)_(k - 1) = partial f_k \( bold(s)_(k - 1) \)^(*) \[ bold(r)_k \]$]],
    [7], [#pad(left: 1.25em)[#strong[返回：] $bold(r)_0$]],
)
] <auto_diff:algo:reverse_full_recompute>

=== 递归折半
<递归折半>
作为获得更好的计算-内存权衡的第一步，我们可以把计算链 $bold(s)_K = f_K compose dots.h compose f_1 \( bold(s)_0 \)$ 拆分为 $ bold(s)_(K \/ 2) & = f_(K \/ 2) compose dots.h compose f_1 \( bold(s)_0 \)\
bold(s)_K & = f_K compose dots.h compose f_(K \/ 2 + 1) \( bold(s)_(K \/ 2) \) \, $ 其中 $K$ 为偶数。然后，不再像 #link(<auto_diff:algo:reverse_full_recompute>)[算法 8.6] 那样从输入 $bold(s)_0$ 重新计算所有中间结果 $bold(s)_k$，我们可以存储 $bold(s)_(K \/ 2)$，并从 $bold(s)_(K \/ 2)$ 出发重新计算 $k > K \/ 2$ 的 $bold(s)_k$。形式上，这一策略相当于以下步骤。

+ 计算 $bold(s)_(K \/ 2) = f_(K \/ 2) compose dots.h compose f_1 \( bold(s)_0 \)$

+ 计算 $bold(r)_(K \/ 2) = upright("vjp_full_recompute") \( f_K compose dots.h compose f_(K \/ 2 + 1) \, bold(s)_(K \/ 2) \, bold(u) \)$

+ 计算 $bold(r)_0 = upright("vjp_full_recompute") \( f_(K \/ 2) compose dots.h compose f_1 \, bold(s)_0 \, bold(r)_(K \/ 2) \)$

以需要额外存储检查点 $bold(s)_(K \/ 2)$ 为代价，与~#link(<auto_diff:algo:reverse_full_recompute>)[算法 8.6] 相比，这已经使计算复杂度大致减半。

#block(breakable: false, width: 100%, stroke: (bottom: 0.6pt + rgb("#888")), inset: (x: 0.4em, y: 0.6em), above: 1.0em, below: 1.1em)[
#grid(columns: (1.8em, 1fr), column-gutter: 0.7em, row-gutter: 0.42em,
    [], [*算法 8.7* #h(0.8em) 采用递归折半的反向模式自动微分 \
$mono("vjp_halving") \( f_K compose dots.h compose f_1 \, bold(s)_0 \, bold(u) \) colon.eq partial \( f_K compose dots.h compose f_1 \) \( bold(s)_0 \)^(*) \[ bold(u) \]$],
    grid.hline(stroke: 0.4pt + rgb("#aaa")),
    [], [#pad(left: 0.0em)[#strong[函数：] 计算链 $f_K compose dots.h compose f_1$]],
    [], [#pad(left: 0.0em)[#strong[输入：] 输入 $bold(s)_0 in cal(S)_0$，输出方向 $bold(u) in cal(S)_K$]],
    [1], [#pad(left: 0.0em)[*如果* $K = 1$ *则：*]],
    [2], [#pad(left: 1.25em)[#strong[返回] $partial f_1 \( bold(s)_0 \)^(*) \[ bold(u) \]$]],
    [], [#pad(left: 0.0em)[*否则：*]],
    [3], [#pad(left: 1.25em)[计算 $bold(s)_(K \/ 2) = f_(K \/ 2) compose dots.h compose f_1 \( bold(s)_0 \)$ <auto_diff:line:binary_forward>]],
    [4], [#pad(left: 1.25em)[计算 $bold(r)_(K \/ 2) = upright("vjp_halving") \( f_K compose dots.h compose f_(K \/ 2 + 1) \, bold(s)_(K \/ 2) \, bold(u) \)$ <auto_diff:line:binary_second_half>]],
    [5], [#pad(left: 1.25em)[计算 $bold(r)_0 = upright("vjp_halving") \( f_(K \/ 2) compose dots.h compose f_1 \, bold(s)_0 \, bold(r)_(K \/ 2) \)$ <auto_diff:line:binary_first_half>]],
    [6], [#pad(left: 1.25em)[#strong[返回：] $bold(r)_0$]],
)
] <auto_diff:algo:binary_schedule>

我们可以递归地应用这一推理，如~#link(<auto_diff:algo:binary_schedule>)[算法 8.7] 所形式化的那样。该算法被称为#strong[递归二分调度]（recursive binary schedule）@griewank2003mathematical，并在~#link(<auto_diff:fig:recursive_halving>)[图 8.11] 中加以说明。就函数求值次数 $cal(C) \( K \)$ 而言，当 $K$ 为偶数时，我们进行 $K \/ 2$ 次函数调用，并递归地调用该过程两次，即 $ cal(C) \( K \) & = 2 cal(C) \( K \/ 2 \) + K \/ 2 . $ 若链的长度为 $1$，我们直接使用 VJP，因此 $cal(C) \( 1 \) = 0$。于是，当 $K$ 是 $2$ 的幂时，函数调用次数为 $ cal(C) \( K \) = K / 2 log_2 K . $ 就内存使用而言，#link(<auto_diff:algo:binary_schedule>)[算法 8.7] 不仅在第~#link(<auto_diff:line:binary_forward>)[第 3 行] 行使用 $bold(s)_0$，也在第~#link(<auto_diff:line:binary_first_half>)[第 5 行] 行使用它。因此，当算法在第~#link(<auto_diff:line:binary_second_half>)[第 4 行] 行对链的后半部分递归调用时，有一个内存槽被 $bold(s)_0$ 占用。这一行会一直递归调用，直到链被约化为单个函数。此时，所使用的内存槽总数等于我们把函数对半分割的次数，即当 $K$ 是 $2$ 的幂时为 $log_2 K$。另一方面，输入 $bold(s)_0$ 在 #link(<auto_diff:algo:binary_schedule>)[算法 8.7] 的第~#link(<auto_diff:line:binary_first_half>)[第 5 行] 行之后就不再被使用。在该行处，被 $bold(s)_0$ 占用的内存槽可以被对前半部分的递归调用所消耗。换言之，对前半部分递归调用该算法不会带来额外的内存开销。因此，当 $K$ 是 $2$ 的幂时，#link(<auto_diff:algo:binary_schedule>)[算法 8.7] 的内存开销为 $ cal(M) \( K \) = log_2 K . $

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/auto_diff/fig/binomial_checkpointing.pdf", width: 88%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 8.11* #h(0.4em) 递归折半检查点的示意图，针对长度为 $8$ 的函数链。首先完整求值整条链，同时将部分计算作为检查点存入内存。 然后，在反向传播过程中，我们从可用的最新检查点出发重新计算某些中间值。 相比之下，朴素反向模式自动微分（完整缓存中间计算）会呈现一个简单的三角形形状。]]
] <auto_diff:fig:recursive_halving>

=== 动态规划
<动态规划>
对于长度为 $K$ 的链，递归折半需要 $log_2 K$ 个内存槽。然而，如 #link(<auto_diff:fig:recursive_halving>)[图 8.11] 所示，在给定的时间步，并非所有内存槽都被利用。

为了优化这一方法，我们观察到递归折半只是这样一类程序的一个实例：该程序将链分割，并对每一部分递归地调用自身。换言之，它是一种#strong[分治]（divide-and-conquer）算法。我们可以不把链对半分割，而是考虑在某个下标 $l$ 处分割链。一次分割用于通过消耗一个内存槽的递归调用反转从 $l + 1$ 到 $K$ 的计算；另一次分割用于递归调用以反转从 $0$ 到 $l$ 的计算。第二次调用不需要额外的内存槽，因为它可以直接使用被原始输入 $bold(s)_0$ 占用的内存槽。要把链分割成这样两部分，我们需要 $l$ 次中间计算才能从 $bold(s)_0$ 到达 $bold(s)_l$。于是，以函数求值次数计的计算复杂度 $cal(C) \( k \, s \)$，对于长度为 $k$、拥有 $s$ 个内存槽的链，满足递推关系 $ cal(C) \( k \, s \) = cal(C) \( k - l \, s - 1 \) + cal(C) \( l \, s \) + l \, $ 对所有 $l in { 1 \, dots.h \, k - 1 }$ 成立。简单地取 $l = k \/ 2$，我们恰好恢复出递归折半的计算复杂度。为了改进后者，我们可以通过选择使复杂度最小的 $l$ 来分割链。最优方案必须满足递归方程

#eqblock("(8.3)", $ cal(C)^(*) \( k \, s \) colon.eq min_(1 lt.eq l lt.eq k - 1) { cal(C)^(*) \( k - l \, s - 1 \) + cal(C)^(*) \( l \, s \) + l } . $) <auto_diff:eq:checkpointing_dyn_prog>

注意，$cal(C)^(*) \( K \, S \)$ 可以由 $k = 1 \, dots.h \, K - 1$、$s = 1 \, dots.h \, S - 1$ 时的 $cal(C)^(*) \( k \, s \)$ 计算得到。这提示我们可以用#strong[动态规划]方法以算法方式找到最优方案。对于长度 $k = 1$ 的链，由于我们直接反转计算，开销为零，故 $cal(C)^(*) \( 1 \, s \) colon.eq 0$。另一方面，当内存 $s = 1$ 时，只有一种可能的方案，即如~#link(<auto_diff:algo:reverse_full_recompute>)[算法 8.6] 那样只保存初始输入，故 $cal(C)^(*) \( k \, 1 \) colon.eq \( k \( k - 1 \) \) \/ 2$。然后，$cal(C)^(*) \( k \, s \)$ 的值可以借助~#link(<auto_diff:eq:checkpointing_dyn_prog>)[式 (8.3)] 从 $k = 1$ 到 $K$、$s = 1$ 到 $S$ 增量地计算出来。最优分割点可以在此过程中记录为 $ l^(*) \( k \, s \) colon.eq "arg min"_(1 lt.eq l lt.eq k - 1) { cal(C)^(*) \( k - l \, s - 1 \) + cal(C)^(*) \( l \, s \) + l } . $ 随后，$K \, S$ 的最优分割可以通过沿对应于 $cal(C)^(*) \( k - l \, s - 1 \)$ 和 $cal(C)^(*) \( l \, s \)$ 的两个分支#strong[回溯]（backtracking）最优分割点来找到。由于最终输出是对一棵二叉树的遍历，该方法被称为 #strong[treeverse]~@griewank1992achieving。注意，这一动态规划过程是通用的，先验地可以为中间函数 $f_k$ 引入不同的计算开销。

#heading(level: 4, numbering: none)[解析公式]
<解析公式>
事实证明，我们还可以#emph[解析地]找到最优方案。该方案由~#cite(<griewank1992achieving>, form: "prose") 发现，其遵循了~#cite(<grimm1996optimal>, form: "prose") 对用分治算法最优反转顺序程序的分析；另见~#cite(<griewank2003mathematical>, form: "prose", supplement: [Section 6]) 中的一个简单证明。其主要思想是考虑求值步骤 $f_k$ 被重复的次数。由于我们在 $l$ 处分割链，从 $1$ 到 $l$ 的所有步骤将至少被重复一次。换言之，处理链的后半部分带来一份内存开销，而处理链的前半部分带来一份重复开销。#cite(<griewank1992achieving>, form: "prose") 证明，对于固定的 $K$、$S$，我们可以解析地求出最小重复次数，并用关于最优分割点的简单公式构建相应的方案。

与动态规划方法相比，这意味着我们无需计算指针 $l^(*) \( k \, s \)$，而可以用一个简单公式来设定 $l^(*) \( k \, s \)$。我们仍然需要在给定 $K \, S$ 和 $l^(*) \( k \, s \)$ 的情况下遍历相应的二叉树以得到调度。注意，这样的最优方案并未考虑函数 $f_k$ 的不同计算开销。

=== 在线检查点
<在线检查点>
前面介绍的最优方案需要预先知道计算图中节点的总数。然而，当对例如 while 循环（#link(<cf:sec:while_loops>)[第 5.10 节]）求微分时，情况并非如此。为了规避这一问题，研究者提出了在线检查点方案，并证明了其近乎最优~@stumm2010new@wang2009minimal。这些方案首先用前 $S$ 次计算定义一组 $S$ 个检查点，然后随着计算的继续进行，动态地重写这些检查点。一旦计算终止，就把上面介绍的针对固定长度的最优方法应用于所记录的检查点集合。

== 可逆层
<auto_diff:sec:reversible>
=== 一般情形
<一般情形>
当函数 $f_k$ 可逆（即 $f_k^(- 1)$ 存在）且 $f_k^(- 1)$ 易于获取时，反向模式自动微分的内存需求可以完全消除。 在这种情况下，无需存储计算 VJP $bold(r)_k mapsto partial f_k \( bold(s)_(k - 1) \)^(*) \[ bold(r)_k \]$ 所需的中间计算结果 $bold(s)_(k - 1)$， 而是可以在反向传播过程中，利用 $bold(s)_(k - 1) = f_k^(- 1) \( bold(s)_k \)$ 从 $bold(s)_k$ 即时计算它们。 我们在#link(<auto_diff:algo:reversible>)[算法 8.8]中总结了计算链情形下的这一过程。与#link(<auto_diff:algo:reverse_chain>)[算法 8.2]中的朴素反向模式自动微分相比，该算法具有最优的内存复杂度，因为我们可以边算边释放 $bold(s)_k$ 和 $bold(r)_k$。

#block(breakable: false, width: 100%, stroke: (bottom: 0.6pt + rgb("#888")), inset: (x: 0.4em, y: 0.6em), above: 1.0em, below: 1.1em)[
#grid(columns: (1.8em, 1fr), column-gutter: 0.7em, row-gutter: 0.42em,
    [], [*算法 8.8* #h(0.8em) 可逆链的反向模式自动微分。],
    grid.hline(stroke: 0.4pt + rgb("#aaa")),
    [], [#pad(left: 0.0em)[#strong[函数：] $f colon.eq f_K compose dots.h compose f_1$， 其中每个 $f_k$ 可逆]],
    [], [#pad(left: 0.0em)[#strong[输入：]输入 $bold(s)_0 in cal(S)_0$，输出方向 $bold(u) in cal(S)_K$]],
    [1], [#pad(left: 0.0em)[计算 $bold(s)_K = f_K compose dots.h compose f_1 \( bold(s)_0 \)$]],
    [2], [#pad(left: 0.0em)[*对于* $k colon.eq K \, dots.h \, 1$ *执行：*]],
    [3], [#pad(left: 1.25em)[计算 $bold(s)_(k - 1) = f_k^(- 1) \( bold(s)_k \)$]],
    [4], [#pad(left: 1.25em)[计算 $bold(r)_(k - 1) = partial f_k \( bold(s)_(k - 1) \)^(*) \[ bold(r)_k \]$]],
    [], [#pad(left: 0.0em)[#strong[输出：] $f \( bold(s)_0 \) colon.eq bold(s)_K$， $partial f \( bold(s)_0 \)^(*) \[ bold(u) \] = bold(r)_0$]],
)
] <auto_diff:algo:reversible>

在实践中，$f_k^(- 1)$ 往往不存在，或者可能不易获取。不过，可以通过设计使网络架构本身易于求逆。 例子包括 可逆残差网络 @gomez_2017、 正交 RNN @helfrich2018orthogonal、 神经常微分方程（#link(<chap:ode>)[第 13.1 节]） 以及动量残差神经网络 @sander_2021；另见其中的参考文献。

=== 正交 JVP 的情形
<正交-jvp-的情形>
当每个 $f_k$ 的 JVP 是正交线性映射时，即 $ partial f_k \( bold(s)_(k - 1) \)^(- 1) = partial f_k \( bold(s)_(k - 1) \)^(*) \, $ 容易验证，$f = f_K compose dots.h compose f_1$ 的 VJP 等于 $f^(- 1) = f_1^(- 1) compose dots.h compose f_K^(- 1)$ 的 JVP，即 $ partial f \( bold(s)_0 \)^(*) \[ bold(u) \] = partial f^(- 1) \( bold(s)_K \) \[ bold(u) \] . $ 换言之，在正交 JVP 的情形下，$f$ 的反向模式自动微分与 $f^(- 1)$ 的前向模式自动微分完全一致！

== 随机化前向模式梯度估计器
<auto_diff:sec:randomized_forward>
前向模式自动微分不需要存储中间激活值。然而，对于函数 $f : bb(R)^P arrow.r bb(R)$，使用前向模式自动微分计算梯度 $nabla f$ 需要 $P$ 个 JVP，当 $P$ 很大时这是不可行的。我们能否用更少的 JVP 来近似 $nabla f$？下面的命题给出了 $nabla f$ 的一个只涉及 JVP 的#strong[无偏估计器]。

#thmbox("命题", "8.2")[
#strong[梯度的无偏前向模式估计器]#h(0.5em) 设 $f : bb(R)^P arrow.r bb(R)$ 是可微函数。那么， $ nabla f \( bold(mu) \) & = bb(E)_(Z tilde.op p) [partial f \( bold(mu) \) \[ Z \] Z]\
 & = bb(E)_(Z tilde.op p) [chevron.l nabla f \( bold(mu) \) \, Z chevron.r Z] \, $ 其中 $p colon.eq upright(N o r m a l) \( 0 \, 1 \)^P$ 是各向同性高斯分布。
]
该估计器例如被 #cite(<baydin_2022>, form: "prose") 使用。 它可以看作是被扰动函数的梯度的#strong[零温度极限]，由得分函数估计器（SFE）估计；见#link(<pert:sec:zero_temp_limit>)[第 15.4.6 小节]。

在实践中，上述期望可以通过抽取 $M$ 个噪声向量 $bold(z)_1 \, dots.h \, bold(z)_M$，并对 $i in \[ M \]$ 上的 $chevron.l nabla f \( bold(mu) \) \, bold(z)_i chevron.r bold(z)_i$ 取平均来近似。

需要提醒的是：虽然该估计器在某些情况下很有用，例如出于内存原因我们不想存储中间激活值时，但这当然是以增大方差为代价的，而方差会影响 SGD 的收敛速率，如#link(<optim:sec:sgd>)[第 17.2 节]所示。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/optim/fig/gd_vs_fgd.pdf", width: 65%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 8.12* #h(0.4em) 随机化前向模式梯度估计器只需要前向传播，但它的方差很高，在高维情形下尤其如此。]]
] <auto_diff:fig:randomized_forward_mode>

== 总结
<总结>
- 计算机程序可以看作有向无环图，其中节点对应程序中中间操作的输出，边表示当前操作对过去操作的依赖关系。

- 对函数 $f : bb(R)^P arrow.r bb(R)^M$ 的自动微分（autodiff）有两种主要模式：前向模式和反向模式。

- 前向模式：i) 使用 JVP，ii) 每次构建雅可比矩阵的一列，iii) 对高瘦的雅可比矩阵（$M gt.eq P$）高效，iv) 无需存储中间计算结果。

- 反向模式：i) 使用 VJP，ii) 每次构建雅可比矩阵的一行， iii) 对宽扁的雅可比矩阵（$P gt.eq M$）高效，iv) 需要存储中间计算结果，以达到计算上的最优。

- 为了用计算效率换取更好的内存效率，我们可以使用检查点技术。

- 使用反向模式计算函数 $f : bb(R)^P arrow.r bb(R)$ 的梯度的复杂度至多是求值该函数本身的常数倍。这就是算术电路中的 Baur-Strassen 定理。这一惊人的结果是现代机器学习的支柱之一。
