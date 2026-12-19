#import "../template.typ": *

= 二阶自动微分
<chap:higher>

本章我们回顾如何对二阶导数执行自动微分。

== 海森矩阵-向量积
<higher:sec:hvp>
本节我们考虑函数 $f : cal(E) arrow.r bb(R)$。 与雅可比矩阵类似，在大多数情况下，我们并不需要访问完整的海森矩阵，而只需要在 $bold(w) in cal(E)$ 处、沿方向 $bold(v) in cal(E)$ 的海森矩阵-向量积（HVP）$nabla^2 f \( bold(w) \) \[ bold(v) \]$，其定义见~#link(<diff:def:hvp>)[定义 2.19]。 根据组合自动微分两种主要模式的方式不同，后者可以用四种不同的方法计算。

=== 四种可能的方法
<higher:ssec:formulas>
HVP 可以用四种不同的方式计算。

+ #strong[反向套反向：] 海森矩阵可以看作梯度的转置雅可比矩阵，因此 HVP 可以作为#strong[梯度的 VJP] 来计算， $ nabla^2 f \( bold(w) \) \[ bold(v) \] = partial \( nabla f \) \( bold(w) \)^(*) \[ bold(v) \] . $

+ #strong[前向套反向：] 由于海森矩阵的对称性（见 #link(<diff:prop:symmetry_hessian>)[命题 2.10]），它也可以看作梯度的雅可比矩阵，因此 HVP 可以作为#strong[梯度的 JVP] 来计算， $ nabla^2 f \( bold(w) \) \[ bold(v) \] = partial \( nabla f \) \( bold(w) \) \[ bold(v) \] . $

+ #strong[反向套前向：] 回顾一下，对任意函数 $g : cal(E) arrow.r cal(E)$， VJP 也可以等价地定义为沿输出方向 $bold(v) in cal(E)$ 的梯度，即 $ partial g \( bold(w) \)^(*) \[ bold(v) \] = nabla chevron.l g \, bold(v) chevron.r \( bold(w) \) \, $ 其中我们回顾简写记号 $chevron.l g \, bold(v) chevron.r \( bold(w) \) colon.eq chevron.l bold(v) \, g \( bold(w) \) chevron.r$， 因此 $chevron.l g \, bold(v) chevron.r$ 是 $bold(w)$ 的函数。 在我们的情形中，于是可以把反向套反向的方法改写为 $ partial \( nabla f \) \( bold(w) \)^(*) \[ bold(v) \] = nabla chevron.l nabla f \, bold(v) chevron.r \( bold(w) \) . $ 我们知道 $chevron.l nabla f \, bold(v) chevron.r \( bold(w) \) = chevron.l nabla f \( bold(w) \) \, bold(v) chevron.r = partial f \( bold(w) \) \[ bold(v) \]$ 是 $f$ 在 $bold(w)$ 处沿 $bold(v)$ 的 JVP。 因此，我们也可以把 HVP 作为 $f$ 在 $bold(w)$ 处沿 $bold(v)$ 的 #strong[JVP 的梯度]来计算， $ nabla^2 f \( bold(w) \) \[ bold(v) \] = nabla \( partial f \( dot.op \) \[ bold(v) \] \) \( bold(w) \) \, $ 其中我们使用记号 $\( partial f \( dot.op \) \[ bold(v) \] \) \( bold(w) \) colon.eq partial f \( bold(w) \) \[ bold(v) \]$ 以强调它是 $bold(w)$ 的函数。

+ #strong[前向套前向：] 最后，我们可以使用~#link(<diff:def:hvp>)[定义 2.19] 中 HVP 的定义，即沿 $bold(v)$ 与每个典范方向的二阶偏导数构成的向量。也就是说，假设 $cal(E) = bb(R)^P$， 我们可以把#strong[JVP 的 JVP] 计算 $P$ 次： $ nabla^2 f \( bold(w) \) \[ bold(v) \] = \( partial^2 f \( bold(w) \) \[ bold(v) \, bold(e)_i \] \)_(i = 1)^P . $

计算 HVP 的这四种不同方式总结于 #link(<higher:tab:hvp>)[表 9.1] 中。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#text(size: 9.5pt)[*表 9.1* #h(0.4em) 计算 HVP $nabla^2 f \( bold(w) \) \[ bold(v) \]$ 的四种不同方式。]]
#v(0.4em)
#align(center)[#align(center)[#table(
    columns: 2,
    align: (center,center,),
    table.header([方法], [计算],),
    table.hline(),
    [反向套反向（梯度的 VJP）], [$partial \( nabla f \) \( bold(w) \)^(*) \[ bold(v) \]$],
    [前向套反向（梯度的 JVP）], [$partial \( nabla f \) \( bold(w) \) \[ bold(v) \]$],
    [反向套前向（JVP 的梯度）], [$nabla \( partial f \( dot.op \) \[ bold(v) \] \) \( bold(w) \)$],
    [前向套前向（JVP 的 JVP）], [$\( partial^2 f \( bold(w) \) \[ bold(v) \, bold(e)_i \] \)_(i = 1)^P$],
  )]]
] <higher:tab:hvp>

=== 复杂度
<复杂度>
为了了解这四种方法在计算与内存方面的复杂度，我们考虑如 #link(<auto_diff:sec:chains>)[第 8.1 节] 中那样的函数链 $f colon.eq f_K compose dots.h compose f_1$。为简化分析，我们假设 $f_k : bb(R)^P arrow.r bb(R)^P$，其中 $k in { 1 \, dots.h \, K - 1 }$，且 $f_K : bb(R)^P arrow.r bb(R)$。

反向模式的计算图如 #link(<higher:fig:rev>)[图 9.1] 所示。虽然 $f = f_K compose dots.h compose f_1$ 可以表示为一条简单的链，但 $nabla f$ 的计算图不再是链：它是一个 DAG。 这是由于要计算 $partial f_k \( bold(s)_(k - 1) \)^(*) \[ bold(r)_k \]$，而 $bold(s)_(k - 1)$ 与 $bold(r)_k$ 都依赖于 $bold(s)_0$。

我们在 #link(<higher:fig:rev_on_rev>)[图 9.2] 与 #link(<higher:fig:for_on_rev>)[图 9.3] 中分别展示了反向套反向与前向套反向的计算图。在反向模式之上再应用反向模式时，在每个扇入操作 $bold(s)_(k - 1) \, bold(r)_k mapsto partial f_k \( bold(s)_(k - 1) \)^(*) \[ bold(r)_k \]$ 处， $nabla f$ 上的反向模式会分叉成两条路径，随后由求和重新汇合。而在反向模式之上应用前向模式时，计算流只是简单地沿着 $nabla f$ 的计算流进行。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/higher_order/fig/rev.pdf", width: 88%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 9.1* #h(0.4em) 为求 $f = f_K compose dots.h compose f_1$ 的梯度而使用反向模式自动微分的计算图。虽然 $f$ 是一条简单的链，但 $nabla f$ 是一个 DAG。]]
] <higher:fig:rev>

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/higher_order/fig/rev_on_rev.pdf", width: 88%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 9.2* #h(0.4em) 在反向模式之上再使用反向模式来计算 HVP $nabla^2 f \( bold(w) \) \[ bold(v) \]$ 的计算图。 由于 $nabla f$ 的计算图包含扇入操作 $bold(s)_(k - 1) \, bold(r)_k mapsto partial f_k \( bold(s)_(k - 1) \)^(*) \[ bold(r)_k \]$，作用在 $nabla f$ 上的反向模式会在每个这样的节点处引起计算的分叉。]]
] <higher:fig:rev_on_rev>

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/higher_order/fig/for_on_rev.pdf", width: 88%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 9.3* #h(0.4em) 在反向模式之上再使用前向模式来计算 HVP $nabla^2 f \( bold(w) \) \[ bold(v) \]$ 的计算图。 前向模式自然地沿着为求梯度所做的计算进行，只是它要经过中间操作的导数。]]
] <higher:fig:for_on_rev>

有了这些认识，按照与 #link(<autodiff:tab:chain_complexity>)[表 8.1] 类似的计算，我们得到如下结果。我们假设每个 $partial f_k \( bold(s)_(k - 1) \)$ 都是稠密线性算子，从而其应用的成本与矩阵-向量乘法相同。对于内存复杂度，我们考虑保存每个操作的输入，以便在反向传播中计算所需的导数。

+ #strong[反向套反向：] 时间 $O \( K P^2 \)$，空间 $O \( K P \)$。

+ #strong[前向套反向：] 时间 $O \( K P^2 \)$，空间 $O \( K P \)$。

+ #strong[反向套前向：] 时间 $O \( K P^2 \)$，空间 $O \( K P \)$。

+ #strong[前向套前向：] 对 $bold(e)_1 \, dots.h \, bold(e)_P$ 的 $P$ 个 JVP，时间 $O \( K P^3 \)$，空间 $O \( 3 P \)$。

我们看到，对于函数链，"反向套反向"、"前向套反向"和"反向套前向"在时间复杂度上相差不超过常数因子，彼此相近。在反向模式之上再使用反向模式，需要存储反向传播的信息，即 $bold(r)_k$（或在 #link(<auto_diff:fig:chain_jvp>)[图 8.1] 中前向传递的信息，即 $bold(t)_k$），以执行最终的反向传播。而在反向模式之上使用前向模式，则不会产生这一额外开销，因此内存开销略低。此外，反向套反向模式由于 #link(<higher:fig:rev_on_rev>)[图 9.2] 中所示的分支与合并操作，还会引入一些额外的求和运算。反向套前向模式也是如此，因为我们无法避免扇入操作（此时形如 $bold(s)_(k - 1) \, bold(t)_(k - 1) mapsto partial f_k \( bold(s)_(k - 1) \) \[ bold(t)_(k - 1) \]$）。 遗憾的是，"前向套前向"的代价高得令人望而却步。

总结一下，在计算 HVP 的四种方法中，前向套反向模式在计算与内存复杂度方面先验地是最可取的。 然而需要注意，高阶导数的计算可以受益于专门的自动微分实现，例如 Taylor 模式自动微分， 它们并非仅仅组合前向模式与反向模式。 对于一般的函数 $f$，合理的做法是对前三种方法进行基准测试，以确定哪种方法最适合手头的函数。

== Gauss–Newton 矩阵
<higher:sec:gnvp>
=== Hessian 的一种近似
<an-approximation-of-the-hessian>
函数 $L : cal(W) arrow.r bb(R)$ 的海森矩阵 $nabla^2 L \( bold(w) \)$ 常被用来构造 $L \( bold(w) \)$ 的二次近似， $ L \( bold(w) + bold(v) \) approx L \( bold(w) \) + chevron.l nabla L \( bold(w) \) \, bold(v) chevron.r + 1 / 2 chevron.l bold(v) \, nabla^2 L \( bold(w) \) \[ bold(v) \] chevron.r . $ 遗憾的是，当 $L$ 非凸时，$nabla^2 L \( bold(w) \)$ 通常是#strong[不定矩阵]，这意味着上述近似是关于 $bold(v)$ 的#strong[非凸二次型]。 例如，若 $L = ell compose f$ 且 $ell$ 为凸函数，则当 $f$ 是线性时 $L$ 是凸的，但当 $f$ 是非线性时 $L$ 通常是非凸的。 （广义）高斯-牛顿矩阵是海森矩阵的一种有原则的替代品，它针对 $L colon.eq ell compose f$ 定义。

#thmbox("定义", "9.1")[
#strong[Gauss-Newton matrix]#h(0.5em) 给定可微函数 $f : cal(W) arrow.r cal(M)$ 与二阶可微函数 $ell : cal(M) arrow.r bb(R)$，复合 $L = ell compose f$ 在点 $bold(w) in cal(W)$ 处的（广义）高斯-牛顿矩阵定义为 $ nabla_(upright(G N))^2 \( ell compose f \) \( bold(w) \) colon.eq partial f \( bold(w) \)^(*) nabla^2 ell \( f \( bold(w) \) \) partial f \( bold(w) \) . $
]
如 #link(<optim:sec:gauss_newton>)[第 18.2 节] 中所研究的，高斯-牛顿矩阵是高斯-牛顿方法的关键要素。 高斯-牛顿矩阵的一个优点是：只要 $ell$ 是凸函数，它就是半正定的。

#thmbox("命题", "9.1")[
#strong[GN 矩阵的半正定性]#h(0.5em) 若 $ell$ 是凸函数，则对所有的 $f$，$nabla_(upright(G N))^2 \( ell compose f \) \( bold(w) \)$ 都是半正定的。
]
这意味着近似 $ L \( bold(w) + bold(v) \) approx L \( bold(w) \) + chevron.l nabla L \( bold(w) \) \, bold(v) chevron.r + 1 / 2 chevron.l bold(v) \, nabla_(upright(G N))^2 L \( bold(w) \) \[ bold(v) \] chevron.r $ 是关于 $bold(v)$ 的#strong[凸二次型]。

利用链式法则，我们发现 $L = ell compose f$ 的海森矩阵可分解为两项之和 （另见 #link(<higher:thm:hessian_chain_rule>)[命题 9.7]）。

#thmbox("命题", "9.2")[
#strong[海森矩阵的近似]#h(0.5em) 当 $f$ 与 $ell$ 二阶可微时，我们有 $ nabla^2 \( ell compose f \) \( bold(w) \) & = partial f \( bold(w) \)^(*) nabla^2 ell \( f \( bold(w) \) \) partial f \( bold(w) \) + partial^2 f \( bold(w) \)^(*) \[ nabla ell \( f \( bold(w) \) \) \]\
 & = nabla_(upright(G N))^2 \( ell compose f \) \( bold(w) \) + sum_(j = 1)^M nabla_j ell \( f \( bold(w) \) \) nabla^2 f_j \( bold(w) \) . $ 若 $f$ 是线性的，则海森矩阵与高斯-牛顿矩阵重合， $ nabla^2 \( ell compose f \) \( bold(w) \) = nabla_(upright(G N))^2 \( ell compose f \) \( bold(w) \) . $
]
因此，高斯-牛顿算子 $nabla_(upright(G N))^2 \( ell compose f \)$ 可以看作海森矩阵 $nabla^2 \( ell compose f \)$ 的一个近似，当 $f$ 是线性时二者相等。

=== Gauss–Newton 链式法则
<gauss-newton-chain-rule>
#link(<higher:thm:hessian_chain_rule>)[命题 9.7] 给出了计算两个函数复合的海森矩阵的链式法则，但由于交叉项的存在，该公式相当复杂。相比之下，高斯-牛顿链式法则则十分直接。

#thmbox("命题", "9.3")[
#strong[高斯-牛顿链式法则]#h(0.5em) $ nabla_(upright(G N))^2 \( ell compose f compose g \) \( bold(w) \) = partial g \( bold(w) \)^(*) nabla_(upright(G N))^2 \( ell compose f \) \( g \( bold(w) \) \) partial g \( bold(w) \) . $
]
=== Gauss–Newton 向量积
<gauss-newton-vector-product>
与海森矩阵一样，我们很少需要在内存中显式构造完整的高斯-牛顿矩阵。事实上，我们可以定义高斯-牛顿向量积（GNVP），即对方向 $bold(v) in cal(W)$ 的一个线性映射，

#eqblock("(9.1)", $ nabla_(upright(G N))^2 \( ell compose f \) \( bold(w) \) \[ bold(v) \] colon.eq partial f \( bold(w) \)^(*) \[ nabla^2 ell \( f \( bold(w) \) \) \[ partial f \( bold(w) \) \[ bold(v) \] \] \] \, $) <higher:eq:gnvp>

其中 $nabla^2 ell \( f \( bold(w) \) \) \[ bold(u) \]$ 是 $ell$ 的 HVP，一个从 $cal(M)$ 到 $cal(M)$ 的线性映射。 GNVP 可以利用 $f$ 的 JVP、$ell$ 的 HVP 以及 $f$ 的 VJP 来计算。实例化 VJP 需要对 $f$ 进行 $1$ 次前向传播，由此我们同时得到函数值 $f \( bold(w) \)$ 和伴随线性映射 $bold(u) mapsto partial f \( bold(w) \)^(*) \[ bold(u) \]$。求值 VJP 需要对 $f$ 进行 $1$ 次反向传播。求值 JVP 需要对 $f$ 进行 $1$ 次前向传播。因此，求值 $bold(v) mapsto nabla_(upright(G N))^2 \( ell compose f \) \( bold(w) \) \[ bold(v) \]$ 总共需要对 $f$ 进行 $2$ 次前向传播和 $1$ 次反向传播。

=== Gauss–Newton 矩阵 factorization
<gauss-newton-matrix-factorization>
在本节中，我们假设 $cal(W) subset.eq bb(R)^P$ 且 $cal(M) subset.eq bb(R)^M$。 当 $ell$ 是凸函数时，我们知道高斯-牛顿矩阵是半正定的，因此它可以分解为 $nabla_(upright(G N))^2 \( ell compose f \) \( bold(w) \) = V V^top$，其中 $V in bb(R)^(P times R)$，$R lt.eq min { P \, M }$ 是该矩阵的秩。 这样的分解实际上可以很容易地从 $ell$ 的海森矩阵的分解计算得到。 例如，假设我们知道 $ell$ 的海森矩阵的特征分解 $nabla^2 ell \( f \( bold(w) \) \) = sum_(i = 1)^M lambda_i bold(u)_i bold(u)_i^top$， 其中 $bold(u)_i$ 是特征向量，$lambda_i gt.eq 0$ 是特征值（由半正定性可知它们是非负的）。 那么，高斯-牛顿矩阵可以分解为 $ nabla_(upright(G N))^2 \( ell compose f \) \( bold(w) \) & = sum_(i = 1)^M lambda_i partial f \( bold(w) \)^(*) \[ bold(u)_i \] bold(u)_i^top partial f \( bold(w) \)\
 & = sum_(i = 1)^M (sqrt(lambda_i) partial f \( bold(w) \)^(*) \[ bold(u)_i \]) (sqrt(lambda_i) partial f \( bold(w) \)^(*) \[ bold(u)_i \])^top\
 & = sum_(i = 1)^M bold(v)_i bold(v)_i^top quad upright("其中") med bold(v)_i colon.eq sqrt(lambda_i) partial f \( bold(w) \)^(*) \[ bold(u)_i \] . $ 将向量 $bold(v)_i$ 堆叠成矩阵 $V = \( bold(v)_1 \, dots.h \, bold(v)_M \)$，我们便得到分解 $nabla_(upright(G N))^2 \( ell compose f \) \( bold(w) \) = V V^top$。 要构造这一分解，我们需要对 $nabla^2 ell \( f \( bold(w) \) \) in bb(R)^(M times M)$ 进行特征分解，这需要 $O \( M^3 \)$ 的时间。 我们还需要在 $bold(w)$ 处调用 $M$ 次 $f$ 的 VJP。与 #link(<higher:eq:gnvp>)[式 (9.1)] 中的直接实现相比，该分解一旦计算完成， 就可以按 $nabla_(upright(G N))^2 \( ell compose f \) \( bold(w) \) \[ bold(v) \] = V V^top bold(v)$ 计算高斯-牛顿向量积（GNVP）。 该分解只需要 $P times M$ 的内存，而 #link(<higher:eq:gnvp>)[式 (9.1)] 中的直接实现 则需要我们维护 $f$ 的中间计算结果。因此，计算与内存之间的权衡取决于所考虑的函数。

=== 随机情形
<随机情形>
假设目标函数具有如下形式 $ L \( bold(w) \; bold(x) \, bold(y) \) colon.eq ell \( f \( bold(w) \; bold(x) \) \; bold(y) \) . $ 在记号上稍作滥用，与一对 $\( bold(x) \, bold(y) \)$ 相关联的高斯-牛顿矩阵为 $ nabla_(upright(G N))^2 L \( bold(w) \; bold(x) \, bold(y) \) colon.eq partial f \( bold(w) \; bold(x) \)^(*) nabla^2 ell \( bold(theta) \; bold(y) \) partial f \( bold(w) \; bold(x) \) \, $ 其中 $bold(theta) colon.eq f \( bold(w) \; bold(x) \)$。 给定 $\( bold(x) \, bold(y) \)$ 数据对上的一个分布 $rho$，与平均损失 $ L \( bold(w) \) colon.eq bb(E)_(X \, Y tilde.op rho) [L \( bold(w) \; X \, Y \)] $ 相关联的高斯-牛顿矩阵即为 $ nabla_(upright(G N))^2 L \( bold(w) \) = bb(E)_(X \, Y tilde.op rho) [nabla_(upright(G N))^2 L \( bold(w) \; X \, Y \)] . $

== 费舍尔信息矩阵
<higher:sec:fisher>
=== 利用得分函数的定义
<利用得分函数的定义>
费舍尔信息是度量随机变量 $S$ 所含信息量的一种方式。

#thmbox("定义", "9.2")[
#strong[费舍尔信息矩阵]#h(0.5em) 与参数为 $bold(w)$ 的概率分布 $q_(bold(w))$ 的负对数似然 $L \( bold(w) \; S \) = - log q_(bold(w)) \( S \)$ 相关联的 #strong[费舍尔信息矩阵]（简称 Fisher），是当 $S$ 服从 $q_(bold(w))$ 分布时 $L$ 在 $bold(w)$ 处梯度的协方差， $ nabla_(upright(F))^2 L \( bold(w) \) & colon.eq bb(E)_(S tilde.op q_(bold(w))) \[ nabla L \( bold(w) \; S \) times.o nabla L \( bold(w) \; S \) \]\
 & = bb(E)_(S tilde.op q_(bold(w))) \[ nabla_(bold(w)) log q_(bold(w)) \( S \) times.o nabla_(bold(w)) log q_(bold(w)) \( S \) \] . $ 梯度 $nabla_(bold(w)) log q_(bold(w)) \( S \)$ 被称为#strong[得分函数]。
] <optim:def:fisher>
如 #link(<optim:sec:nat_grad>)[第 18.3 节] 中所研究的，费舍尔信息矩阵是自然梯度下降方法的关键要素。

=== 与海森矩阵的联系
<与海森矩阵的联系>
只要概率分布关于 $bold(w)$ 二次可微且二阶导数可积，费舍尔信息矩阵也可以表示为负对数似然的海森矩阵~@amari1998natural@martens2020new。

#thmbox("命题", "9.4")[
#strong[与海森矩阵的联系]#h(0.5em) 负对数似然 $L \( bold(w) \; S \) = - log q_(bold(w)) \( S \)$ 的费舍尔信息矩阵满足 $ nabla_(upright(F))^2 L \( bold(w) \) & = bb(E)_(S tilde.op q_(bold(w))) \[ nabla^2 L \( bold(w) \; S \) \] = bb(E)_(S tilde.op q_(bold(w))) \[ - nabla_(bold(w))^2 log q_(bold(w)) \( S \) \] . $
] <optim:lem:fisher_hess>
#thmbox("注", "9.1")[
#strong[经验 Fisher]#h(0.5em) 我们强调，在上述定义中，$S$ 是从模型分布 $q_(bold(w))$ 中采样的，而不是从数据分布 $rho$ 中采样的。 也就是说，我们有 $ nabla_(upright(F))^2 L \( bold(w) \) & = bb(E)_(S tilde.op q_(bold(w))) \[ nabla_(bold(w)) log q_(bold(w)) \( S \) nabla_(bold(w)) log q_(bold(w)) \( S \)^top \]\
 & eq.not bb(E)_(S tilde.op rho) \[ nabla_(bold(w)) log q_(bold(w)) \( S \) nabla_(bold(w)) log q_(bold(w)) \( S \)^top \] $ 后者有时被含糊地称为"经验"Fisher，不过这一名称已引起了一些混淆~@kunstner2019limitations。
]
=== 与高斯-牛顿矩阵的等价性
<与高斯-牛顿矩阵的等价性>
到目前为止，我们讨论的是一般随机变量 $S tilde.op q_(bold(w))$ 的费舍尔信息。 现在我们讨论监督概率学习情形，其中 $S = \( X \, Y \)$，并且利用概率的乘积法则，我们定义概率密度函数 $q_(bold(w)) \( X \, Y \) colon.eq rho_X \( X \) p_(bold(theta)) \( Y \)$， 简记 $bold(theta) colon.eq f \( bold(w) \; X \)$。

#thmbox("命题", "9.5")[
#strong[监督情形下的 Fisher 矩阵]#h(0.5em) 假设 $\( X \, Y \) tilde.op q_(bold(w))$，其中 $q_(bold(w))$ 的概率密度函数为 $q_(bold(w)) \( X \, Y \) colon.eq rho_X \( X \) p_(bold(theta)) \( Y \)$。 此时，负对数似然 $L \( bold(w) \; bold(x) \, bold(y) \) = - log q_(bold(w)) \( bold(x) \, bold(y) \)$ 的费舍尔信息矩阵可分解为： $ nabla_(upright(F))^2 L \( bold(w) \) & = bb(E)_(\( X \, Y \) tilde.op q_(bold(w))) \[ nabla_(bold(w)) log q_(bold(w)) \( X \, Y \) times.o nabla_(bold(w)) log q_(bold(w)) \( X \, Y \) \]\
 & = bb(E)_(X tilde.op rho_X) [bb(E)_(Y tilde.op p_(bold(theta))) [nabla_(bold(w)) log p_(bold(theta)) \( Y \) times.o nabla_(bold(w)) log p_(bold(theta)) \( Y \)]]\
 & = bb(E)_(X tilde.op rho_X) [partial f \( bold(w) \; X \)^(*) nabla_(upright(F))^2 ell \( bold(theta) \) partial f \( bold(w) \; X \)] \, $ 其中我们定义了简记 $bold(theta) colon.eq f \( bold(w) \; X \)$， 并定义了负对数似然损失 $ell \( bold(theta) \; Y \) colon.eq - log p_(bold(theta)) \( Y \)$。
] <optim:exm:fisher_supervised>
当 $p_(bold(theta))$ 是指数族分布时，我们可以证明费舍尔信息矩阵与高斯-牛顿矩阵是等价的。

#thmbox("命题", "9.6")[
#strong[Fisher 与高斯-牛顿之间的等价性]#h(0.5em) 如果 $p_(bold(theta))$ 是指数族分布，那么 $ nabla_(upright(F))^2 L \( bold(w) \) & = bb(E)_(X tilde.op rho_X) bb(E)_(Y tilde.op p_(bold(theta))) \[ nabla L \( bold(w) \; X \, Y \) times.o nabla L \( bold(w) \; X \, Y \) \]\
 & = bb(E)_(X tilde.op rho_X) bb(E)_(Y tilde.op p_(bold(theta))) \[ partial f \( bold(w) \; X \)^(*) \( nabla ell \( bold(theta) \; Y \) times.o nabla ell \( bold(theta) \; Y \) \) partial f \( bold(w) \; X \) \]\
 & = bb(E)_(X tilde.op rho_X) bb(E)_(Y tilde.op p_(bold(theta))) \[ partial f \( bold(w) \; X \)^(*) nabla^2 ell \( bold(theta) \; Y \) partial f \( bold(w) \; X \) \]\
 & = bb(E)_(X \, Y tilde.op rho) [nabla_(upright(G N))^2 L \( bold(w) \; X \, Y \)] \, $ 其中 $rho_X \( bold(x) \) colon.eq integral rho \( bold(x) \, bold(y) \) d bold(y)$。
] <higher:prop:equiv_fisher_gn>
#block[
#strong[证明.] 由 #link(<proba_learn:prop:negative_ll_exp_family>)[命题 3.3]， 如果 $p_(bold(theta))$ 是指数族分布，则 $nabla^2 ell \( bold(theta) \; bold(y) \)$ 实际上与 $bold(y)$ 无关。 利用 Bartlett 第二恒等式 #link(<grad_est:eq:bartlett_second>)[式 (12.3)]，我们得到 $ nabla^2 ell \( bold(theta) \; dot.op \) & = bb(E)_(Y tilde.op p_(bold(theta))) \[ nabla^2 ell \( bold(theta) \; Y \) \]\
 & = bb(E)_(Y tilde.op p_(bold(theta))) \[ - nabla_(bold(theta))^2 log p_(bold(theta)) \( Y \) \]\
 & = bb(E)_(Y tilde.op p_(bold(theta))) \[ nabla_(bold(theta)) log p_(bold(theta)) \( Y \) times.o nabla_(bold(theta)) log p_(bold(theta)) \( Y \) \]\
 & = bb(E)_(Y tilde.op p_(bold(theta))) \[ nabla ell \( bold(theta) \; Y \) times.o nabla ell \( bold(theta) \; Y \) \] \, $ 其中我们用 $dot.op$ 表示该结果对所有 $bold(y)$ 都成立。 将此结果代回费舍尔信息矩阵即完成证明。~◻

]
== 海森矩阵逆-向量积
<higher:sec:ihvp>
=== 作为线性映射的定义
<作为线性映射的定义>
我们将在 #link(<optim:sec:newton>)[第 18.1 节] 中看到，牛顿法使用如下迭代： $ bold(w)^(t + 1) & = bold(w)^t - nabla^2 L \( bold(w)^t \)^(- 1) nabla L \( bold(w)^t \) . $ 例如当 $L$ 严格凸时，该逆是良定义的。 否则，可以加入一些额外的正则化。 因此，牛顿法需要能够计算#strong[海森矩阵逆-向量积]（IHVP），其定义如下。

#thmbox("定义", "9.3")[
#strong[海森矩阵逆-向量积]#h(0.5em) 对于二次可微的函数 $L : bb(R)^P arrow.r bb(R)$，我们将 $L$ 在 $bold(w) in bb(R)^P$ 处的 #strong[海森矩阵逆-向量积]（IHVP）定义为线性映射 $ bold(u) mapsto nabla^2 L \( bold(w) \)^(- 1) bold(u) \, $ 前提是该映射存在。换言之，它是把 $bold(u)$ 映到满足 $nabla^2 L \( bold(w) \) bold(v) = bold(u)$ 的 $bold(v)$ 的线性映射。
] <higher:def:ihvp>
=== 基于无矩阵线性求解器的实现
<基于无矩阵线性求解器的实现>
存在许多计算矩阵逆的直接方法，例如 Cholesky 分解、QR 分解和高斯消元法。然而，这些算法需要访问矩阵的元素级条目，而自动微分框架只能通过 HVP 来访问海森矩阵。幸运的是，存在所谓的#strong[无矩阵]算法，它们仅通过访问线性映射 $bold(v) mapsto H \[ bold(v) \]$（对任意 $bold(v)$）就能求解线性方程组 $ H \[ bold(v) \] = bold(u) $ 。在此类算法中，有适用于 $H$ 为正定（即对所有 $bold(v) eq.not 0$ 满足 $chevron.l bold(v) \, H \[ bold(v) \] chevron.r > 0$）情形的#strong[共轭梯度]（CG）方法，以及适用于任意可逆 $H$ 的#strong[广义最小残差]（GMRES）方法。更完整的求解器列表可在 SciPy~@scipy2020 等公开软件中找到。因此，严格凸函数（保证海森矩阵正定）的 IHVP 可以通过在 HVP 上实例化 CG 来计算： $ nabla^2 L \( bold(w) \)^(- 1) bold(u) approx upright(C G) \( nabla^2 L \( bold(w) \) \[ dot.op \] \, bold(u) \) . $ 例如，海森矩阵的正定性对严格凸函数确实是有保证的；而对于一般的非凸函数，该性质可能在极小值点附近成立，但并非普遍成立。共轭梯度法以其最简形式在#link(<higher:algo:cg>)[算法 9.1]中给出。理论上，CG 至多经过 $T = P$ 次迭代即可求得线性系统的精确解，但在实践中，数值误差可能使人无法得到精确解。

#block(breakable: false, width: 100%, stroke: (bottom: 0.6pt + rgb("#888")), inset: (x: 0.4em, y: 0.6em), above: 1.0em, below: 1.1em)[
#grid(columns: (1.8em, 1fr), column-gutter: 0.7em, row-gutter: 0.42em,
    [], [*算法 9.1* #h(0.8em) 共轭梯度法],
    grid.hline(stroke: 0.4pt + rgb("#aaa")),
    [], [#pad(left: 0.0em)[#strong[输入：]线性映射 $H \[ dot.op \] : bb(R)^P arrow.r bb(R)^P$，目标 $bold(u) in bb(R)^P$，初始化 $bold(v)_0$（默认 $upright(bold(0))$），迭代次数 $T$（默认 $P$），目标精度 $epsilon$（默认机器精度）]],
    [1], [#pad(left: 0.0em)[$bold(r)_0 = bold(u) - H \[ bold(v)_0 \]$]],
    [2], [#pad(left: 0.0em)[$bold(p)_0 = bold(r)_0$]],
    [3], [#pad(left: 0.0em)[*对于* $t = 0 \, dots.h \, T - 1$ *执行：*]],
    [4], [#pad(left: 1.25em)[$alpha_t = frac(chevron.l bold(r)_t \, bold(r)_t chevron.r, chevron.l bold(p)_t \, H \[ bold(p)_t \] chevron.r)$]],
    [5], [#pad(left: 1.25em)[$bold(v)_(t + 1) = bold(v)_t + alpha_t bold(p)_t$]],
    [6], [#pad(left: 1.25em)[$bold(r)_(t + 1) = bold(r)_t - alpha_t H \[ bold(p)_t \]$]],
    [7], [#pad(left: 1.25em)[~$chevron.l bold(r)_(t + 1) \, bold(r)_(t + 1) chevron.r lt.eq epsilon$ ~#strong[break]]],
    [8], [#pad(left: 1.25em)[$beta_t = frac(chevron.l bold(r)_(t + 1) \, bold(r)_(t + 1) chevron.r, chevron.l bold(r)_t \, bold(r)_t chevron.r)$]],
    [9], [#pad(left: 1.25em)[$bold(p)_(t + 1) = bold(r)_(t + 1) + beta_t bold(p)_t$]],
    [], [#pad(left: 0.0em)[#strong[输出：]$bold(v)_T$，满足 $H \[ bold(v)_T \] approx bold(u)$]],
)
] <higher:algo:cg>

=== 复杂度
<复杂度-1>
对于给定的矩阵 $H in bb(R)^(P times P)$，使用分解方法（LU、QR、Cholesky）求解 $H bold(v) = bold(u)$ 需要 $O \( P^3 \)$ 时间。对于 CG 或 GMRES 等无矩阵方法，每次迭代的代价为 $O \( P^2 \)$。由于它们理论上在 $O \( P \)$ 次迭代内求解线性系统，因此获得精确解的代价在理论上相同，即 $O \( P^3 \)$。

然而，CG 或 GMRES 与分解方法的不同之处在于它们是迭代方法，也就是说，在每次迭代中它们都会更接近一个解。与分解方法不同，这意味着我们可以在找到精确解之前停止它们。在实践中，找到一个好的近似解所需的迭代次数取决于矩阵。良态矩阵只需很少的迭代次数。病态矩阵会给 CG 带来一些数值不稳定性，因此可能需要超过 $P$ 次迭代才能得到好的解。相比之下，分解方法分两步进行：首先以 $O \( P^3 \)$ 的代价构建 $H$ 的分解，其次利用该结构以 $O \( P^2 \)$ 的代价求解线性系统。众所周知，LU 分解和 QR 分解通常更稳定，因此当我们能够无代价地访问 $H$ 的条目时，实践中通常更倾向于使用它们。

如果我们无法访问海森矩阵 $H$，而只能访问其 HVP，那么访问 $H$ 的条目的代价将高得令人望而却步。事实上，$H$ 的条目仍然可以从 HVP 中恢复，因为 $bold(e)_i^top H bold(e)_j = H_(i \, j)$，但访问 $H$ 的每一行或每一列都需要一次 HVP（矩阵-向量乘积）。因此，为了获得使用分解方法所需的信息，我们需要 $P$ 次 HVP 调用，然后才能真正计算解。而在相同的调用次数下，CG 或 GMRES 已经找到了一个近似解。此外，CG 方法不需要在内存中存储矩阵。

== 二阶反向传播
<higher:sec:hbp>
=== 二阶雅可比链式法则
<二阶雅可比链式法则>
发展前向模式与反向模式自动微分的关键要素是复合函数 $h = g compose f$ 的链式法则。对于二阶导数，可以得到一个类似的法则。为此，我们稍微滥用记号，记 $ partial^2 h \( bold(w) \)^(*) \[ bold(u) \] colon.eq nabla^2 chevron.l h \, bold(u) chevron.r \( bold(w) \) in bb(R)^(P times P) \, $ 其中 $h : bb(R)^P arrow.r bb(R)^Q$，$bold(w) in bb(R)^P$，$bold(u) in bb(R)^Q$， 并且我们回顾简写记号 $chevron.l bold(u) \, h chevron.r \( bold(w) \) colon.eq chevron.l bold(u) \, h \( bold(w) \) chevron.r$。 此外，我们把上述量视为一个线性映射。严格来说，上标 $zws^(*)$ 不再是线性伴随，因为 $bold(v)_1 \, bold(v)_2 mapsto partial^2 h \( bold(w) \) \[ bold(v)_1 \, bold(v)_2 \]$ 不再是线性映射而是双线性映射。然而，这个上标扮演着与 VJP 相同的角色，因为它接受一个输出向量，并返回对应于沿该输出向量的无穷小变差的输入导数。

#thmbox("命题", "9.7")[
#strong[海森矩阵链式法则]#h(0.5em) 对于两个二阶可微函数 $f : bb(R)^P arrow.r bb(R)^M$ 和 $g : bb(R)^M arrow.r bb(R)^Q$，复合 $g compose f$ 沿输入方向 $bold(v)_1 \, bold(v)_2 in bb(R)^P$ 的二阶方向导数是一个从 $bb(R)^P times bb(R)^P$ 到 $bb(R)^Q$ 的双线性映射，其形式为 $ partial^2 \( g compose f \) \( bold(w) \) \[ bold(v)_1 \, bold(v)_2 \] & = partial g \( f \( bold(w) \) \) \[ partial^2 f \( bold(w) \) \[ bold(v)_1 \, bold(v)_2 \] \]\
 & quad + partial^2 g \( f \( bold(w) \) \) \[ partial f \( bold(w) \) \[ bold(v)_1 \] \, partial f \( bold(w) \) \[ bold(v)_2 \] \] . $ 复合 $g compose f$ 沿输出方向 $bold(u) in bb(R)^Q$ 的海森矩阵，视为线性映射，为

#eqblock("(9.2)", $ partial^2 \( g compose f \) \( bold(w) \)^(*) \[ bold(u) \] & = partial^2 f \( bold(w) \)^(*) \[ partial g \( f \( bold(w) \) \)^(*) \[ bold(u) \] \]\
 & quad + partial f \( bold(w) \)^(*) partial^2 g \( f \( bold(w) \) \)^(*) \[ bold(u) \] partial f \( bold(w) \) . $) <higher:eq:hbp>

对于 $f : bb(R)^P arrow.r bb(R)^M$ 与标量值函数 $ell : bb(R)^M arrow.r bb(R)$ 的复合， 我们有矩阵形式 $ nabla^2 \( ell compose f \) \( bold(w) \) & = sum_(j = 1)^M \( nabla ell \( f \( bold(w) \) \) \)_j nabla^2 f_j \( bold(w) \)\
 & quad + bold(partial) f \( bold(w) \)^top nabla^2 ell \( f \( bold(w) \) \) bold(partial) f \( bold(w) \) . $
] <higher:thm:hessian_chain_rule>
注意，虽然海森矩阵通常是为标量值函数 $h : bb(R)^P arrow.r bb(R)$ 定义的， 但上述定义针对的是海森矩阵的广义概念， 它适用于任意函数 $h : bb(R)^P arrow.r bb(R)^Q$。

#link(<higher:eq:hbp>)[式 (9.2)] 中的海森矩阵反向传播法则揭示了两个项。第一项 $partial^2 f \( bold(w) \)^(*) \[ partial g \( f \( bold(w) \) \)^(*) \[ bold(u) \] \]$ 只是沿着通常由向量-雅可比积（VJP）反向传播的输出方向计算中间函数的海森矩阵。第二项 $partial f \( bold(w) \)^(*) partial^2 g \( f \( bold(w) \) \)^(*) \[ bold(u) \] partial f \( bold(w) \)$ 表明中间的一阶变分如何影响输出的二阶导数。

#thmbox("例", "9.1")[
#strong[与逐元素非线性函数的复合]#h(0.5em) 考虑一个二阶可微的标量值函数 $f \( bold(x) \) = \( f \( x_i \) \)_(i = 1)^M$ 的逐元素应用，随后接某个二阶可微的函数 $ell$。注意 $nabla^2 f_i \( bold(x) \) = f'' \( x_i \) bold(e)_i bold(e)_i^top$。 因此，该复合函数的海森矩阵为 $ nabla^2 \( ell compose f \) \( bold(x) \) & = sum_(i = 1)^M \( nabla ell \( f \( bold(x) \) \) \)_i f'' \( x_i \) bold(e)_i bold(e)_i^top\
 & quad + "Diag" \( f' \( bold(x) \) \) nabla^2 ell \( f \( bold(x) \) \) "Diag" \( f' \( bold(x) \) \)\
 & = "Diag" \( nabla ell \( f \( bold(x) \) \) dot.c f'' \( bold(x) \) \)\
 & quad + nabla^2 ell \( f \( bold(x) \) \) dot.c \( f' \( bold(x) \) f' \( bold(x) \)^top \) \, $ 其中 $f' \( bold(x) \) colon.eq \( f' \( x_i \) \)_(i = 1)^M$， 且 $f'' \( bold(x) \) colon.eq \( f'' \( x_i \) \)_(i = 1)^M$。
] <higher:exm:elementwise_hbp>
#thmbox("例", "9.2")[
#strong[与线性函数复合的海森矩阵]#h(0.5em) 考虑线性函数 $f \( bold(W) \) = bold(W) bold(x)$，其中 $bold(W) in bb(R)^(M times D)$，与某个二阶可微的函数 $ell : bb(R)^M arrow.r bb(R)$ 复合。 由~#link(<higher:thm:hessian_chain_rule>)[命题 9.7]，用线性映射表示，我们得到 $ nabla^2 \( ell compose f \) \( bold(W) \) = partial f \( bold(W) \)^(*) nabla^2 ell \( f \( bold(W) \) \) partial f \( bold(W) \) . $ 正如 #link(<diff:sec:jvp_vjp>)[第 2.3 节] 中已经指出的，我们有 $partial f \( bold(W) \) \[ bold(V) \] = bold(V) bold(x)$ 以及 $partial f \( bold(W) \)^(*) \[ bold(u) \] = bold(u) bold(x)^top$。因此，视为线性映射的海森矩阵为 $ nabla^2 \( ell compose f \) \( bold(W) \) \[ bold(V) \] & = partial f \( bold(W) \)^(*) \[ nabla^2 ell \( f \( bold(W) \) \) \[ partial f \( bold(W) \) \[ bold(V) \] \] \] & = bold(H) bold(V) bold(x) bold(x)^top \, $ 其中 $bold(H) colon.eq nabla^2 ell \( f \( bold(W) \) \)$。
] <higher:exm:linear_hbp>
=== 计算链
<计算链>
对于如~#link(<auto_diff:sec:chains>)[第 8.1 节] 中那样的简单计算链 $f = f_K compose dots.h compose f_1$，在~#link(<higher:thm:hessian_chain_rule>)[命题 9.7] 中推导出的公式足以开发一个反向传播海森矩阵的算法，如 #link(<higher:algo:hessian_backprop>)[算法 9.2] 所示。与 #link(<auto_diff:algo:reverse_chain>)[算法 8.2] 相比，我们只是利用中间的一阶和二阶导数同时反向传播向量 $bold(r)_k$ 和矩阵 $bold(R)_k$。

#block(breakable: false, width: 100%, stroke: (bottom: 0.6pt + rgb("#888")), inset: (x: 0.4em, y: 0.6em), above: 1.0em, below: 1.1em)[
#grid(columns: (1.8em, 1fr), column-gutter: 0.7em, row-gutter: 0.42em,
    [], [*算法 9.2* #h(0.8em) 计算链的海森矩阵反向传播],
    grid.hline(stroke: 0.4pt + rgb("#aaa")),
    [], [#pad(left: 0.0em)[#strong[函数：] $ell compose f$，其中 $f colon.eq f_K compose dots.h compose f_1$，]],
    [], [#pad(left: 0.0em)[#strong[输入：] 输入 $bold(x)$]],
    [1], [#pad(left: 0.0em)[初始化并存储 $bold(s)_0 colon.eq bold(x)$ #h(0.8em) #text(size: 9pt)[▷ 前向传播]]],
    [2], [#pad(left: 0.0em)[*对于* $k colon.eq 1 \, dots.h \, K$ *执行：*]],
    [3], [#pad(left: 1.25em)[计算并存储 $bold(s)_k colon.eq f_k \( bold(s)_(k - 1) \)$]],
    [4], [#pad(left: 0.0em)[初始化 $bold(r)_K colon.eq nabla ell \( bold(s)_K \) \, med bold(R)_K colon.eq nabla^2 ell \( bold(s)_K \)$ #h(0.8em) #text(size: 9pt)[▷ 反向传播]]],
    [5], [#pad(left: 0.0em)[*对于* $k colon.eq K \, dots.h \, 1$ *执行：*]],
    [6], [#pad(left: 1.25em)[计算 $bold(r)_(k - 1) colon.eq partial f_k \( bold(s)_(k - 1) \)^(*) \[ bold(r)_k \]$]],
    [7], [#pad(left: 1.25em)[计算 $bold(R)_(k - 1) colon.eq partial^2 f_k \( bold(s)_(k - 1) \)^(*) \[ bold(r)_k \] + partial f_k \( bold(s)_(k - 1) \)^(*) bold(R)_k partial f_k \( bold(s)_(k - 1) \)$]],
    [8], [#pad(left: 1.25em)[从内存中释放 $bold(s)_(k - 1)$]],
    [], [#pad(left: 0.0em)[#strong[输出：] $ell \( f \( bold(x) \) \) = ell \( bold(s)_K \)$， $nabla \( ell compose f \) \( bold(x) \) = bold(r)_0$， $nabla^2 \( ell compose f \) \( bold(x) \) = bold(R)_0$]],
)
] <higher:algo:hessian_backprop>

=== 扇入与扇出
<扇入与扇出>
对于一般的计算图（见 #link(<auto_diff:sec:graphs>)[第 8.3 节]），我们看到多输入函数（扇入）至关重要。 因此，对于计算图中的海森矩阵反向传播，我们需要开发一个类似的公式。

#thmbox("命题", "9.8")[
#strong[扇入的海森矩阵链式法则]#h(0.5em) 考虑 $n + 1$ 个二阶可微的函数 $f_1 \, dots.h \, f_n$ 和 $g$，其中 $f_i : bb(R)^P arrow.r bb(R)^(M_i)$，$g : bb(R)^(M_1) times dots.h times bb(R)^(M_n) arrow.r bb(R)^Q$。对于 $f \( bold(w) \) = \( f_1 \( bold(w) \) \, dots.h \, f_n \( bold(w) \) \)$，复合函数 $g compose f$ 沿输出方向 $bold(u) in bb(R)^Q$ 的海森矩阵为 $ partial^2 \( g compose f \) \( bold(w) \)^(*) \[ bold(u) \] & = sum_(i = 1)^n partial^2 f_i \( bold(w) \)^(*) \[ partial_i g \( f \( bold(w) \) \)^(*) \[ bold(u) \] \]\
 & quad + sum_(i \, j = 1)^n partial f_i \( bold(w) \)^(*) partial_(i \, j)^2 g \( f \( bold(w) \) \)^(*) \[ bold(u) \] partial f_j \( bold(w) \) . $
] <higher:thm:fan_in>
扇入的梯度反向传播表达式之所以简单，是因为各函数 $f_i$ 之间没有任何路径相连。 相比之下，海森矩阵反向传播涉及交叉乘积项 \
$partial f_i \( bold(w) \)^(*) partial_(i \, j)^2 g \( f \( bold(w) \) \)^(*) \[ bold(u) \] partial f_j \( bold(w) \)$ （当 $i eq.not j$ 时）。 与各 $f_i$ 计算相关联的节点不能再被独立处理了。

另一方面，为扇出开发反向传播法则不会带来任何问题，因为每个输出函数都可以被独立处理。

#thmbox("命题", "9.9")[
#strong[扇出的海森矩阵链式法则]#h(0.5em) 考虑 $n + 1$ 个二阶可微的函数 $g_1 \, dots.h \, g_n$ 和 $f$，其中 $g_i : bb(R)^M arrow.r bb(R)^(Q_i)$，$f : bb(R)^P arrow.r bb(R)^M$。对于 $g \( bold(y) \) = \( g_1 \( bold(y) \) \, dots.h \, g_n \( bold(y) \) \)$，复合函数 $g compose f$ 沿方向 $bold(u) = \( bold(u)_1 \, dots.h \, bold(u)_n \) in bb(R)^(Q_1) times dots.h times bb(R)^(Q_n)$ 的海森矩阵为 $ partial^2 \( g compose f \) \( bold(w) \)^(*) \[ bold(u) \] & = sum_(i = 1)^n partial^2 f \( bold(w) \)^(*) \[ partial g_i \( f \( bold(w) \) \)^(*) \[ bold(u)_i \] \]\
 & quad + sum_(i = 1)^n partial f \( bold(w) \)^(*) partial^2 g_i \( f \( bold(w) \) \)^(*) \[ bold(u)_i \] partial f \( bold(w) \) . $
]
== 块对角近似
<higher:sec:block_diagonal>
与其计算整个海森矩阵或高斯-牛顿矩阵，我们可以考虑计算块对角或对角近似，它们更容易求逆。本节介绍的近似法则建立在 #link(<higher:sec:hbp>)[第 9.5 节] 中研究的海森矩阵链式法则之上。

=== 前馈网络
<前馈网络>
回顾前馈网络的定义： $ bold(s)_0 & colon.eq bold(x)\
bold(s)_k & colon.eq f_k \( bold(s)_(k - 1) \, bold(w)_k \) med forall k in { 1 \, dots.h \, K }\
f \( bold(x) \, bold(w) \) & colon.eq bold(s)_K \, $ 其中 $bold(w) colon.eq \( bold(w)_1 \, dots.h \, bold(w)_K \)$。 与其计算 $ell compose f$ 关于 $bold(w)$ 的整个海森矩阵， 我们可以计算关于每组参数 $bold(w)_k$ 的海森矩阵。 对于计算链的情形， 我们在 #link(<higher:algo:hessian_backprop>)[算法 9.2] 中使用的海森矩阵反向传播递推式为 $ bold(R)_(k - 1) colon.eq partial^2 f_k \( bold(s)_(k - 1) \)^(*) \[ bold(r)_k \] + partial f_k \( bold(s)_(k - 1) \)^(*) bold(R)_k partial f_k \( bold(s)_(k - 1) \) . $ 将这一递推式扩展到前馈网络的情形， 从 $bold(r)_K colon.eq nabla ell \( bold(s)_K \)$ 和 $bold(R)_K colon.eq nabla^2 ell \( bold(s)_K \)$ 出发，我们得到 $ bold(r)_(k - 1) & colon.eq partial f_k \( bold(s)_(k - 1) \, bold(w)_k \)^(*) \[ bold(r)_k \]\
mat(delim: "(", bold(R)_(k - 1), tilde.op; tilde.op, bold(H)_k) & colon.eq partial^2 f_k \( bold(s)_(k - 1) \, bold(w)_k \)^(*) \[ bold(r)_k \]\
 & quad + partial f_k \( bold(s)_(k - 1) \, bold(w)_k \)^(*) bold(R)_k partial f_k \( bold(s)_(k - 1) \, bold(w)_k \) \, $ 其中我们用 $tilde.op$ 表示这些块不被使用。 关于每组参数的海森矩阵即为 $ bold(R)_0 & = nabla_(bold(x) bold(x))^2 \( ell compose f \) \( bold(x) \, bold(w) \)\
bold(H)_1 & = nabla_(bold(w)_1 bold(w)_1)^2 \( ell compose f \) \( bold(x) \, bold(w) \)\
 & dots.v\
bold(H)_K & = nabla_(bold(w)_K bold(w)_K)^2 \( ell compose f \) \( bold(x) \, bold(w) \) . $ 这一结果的正确性源于如下事实：我们可以把关于 $bold(w)_k$ 的海森矩阵视为计算 $ tilde(f)_K compose dots.h compose tilde(f)_(k + 1) compose f_k \( bold(s)_(k - 1) \, bold(w)_k \) $ 关于 $bold(w)_k$ 的海森矩阵， 其中 $tilde(f)_i colon.eq f_i \( dot.op \, bold(w)_i \)$， $i in { k + 1 \, dots.h \, K }$。 由于各块海森矩阵的计算共享大部分计算，它们可以像梯度一样在单次反向传播中求值。

#thmbox("例", "9.3")[
#strong[高斯-牛顿矩阵的分块计算]#h(0.5em) 我们的分块反向传播方案可以很容易地适配到高斯-牛顿矩阵： $ mat(delim: "(", bold(R)_(k - 1), tilde.op; tilde.op, bold(G)_k) & colon.eq partial f_k \( bold(s)_(k - 1) \, bold(w)_k \)^(*) bold(R)_k partial f_k \( bold(s)_(k - 1) \, bold(w)_k \) \, $ 从 $bold(R)_K colon.eq nabla^2 ell \( bold(s)_K \)$ 出发。输出 $bold(R)_0 \, bold(G)_1 \, dots.h \, bold(G)_K$ 给出了高斯-牛顿矩阵的一个分块近似。

现在，考虑一个简单的多层感知机，使得 $ f_k \( bold(s)_(k - 1) \, bold(w)_k \) colon.eq bold(a) \( bold(W)_k bold(s)_(k - 1) \) quad upright("其中") quad bold(w)_k colon.eq "vec" \( bold(W)_k \) $ 利用~#link(<higher:exm:linear_hbp>)[例 9.2] 和~#link(<higher:exm:elementwise_hbp>)[例 9.1] 并适配到高斯-牛顿矩阵，我们可以计算高斯-牛顿矩阵的分块分解：对于 $k = K \, dots.h \, 1$， $ bold(R)_(k - 1) & colon.eq bold(W)_k^top bold(J)_k bold(W)_k\
bold(J)_k & colon.eq bold(R)_k dot.c \( bold(a)' \( bold(W)_k bold(s)_(k - 1) \) bold(a)' \( bold(W)_k bold(s)_(k - 1) \)^top \)\
bold(G)_k & colon.eq bold(J)_k times.o bold(s)_(k - 1) bold(s)_(k - 1)^top $ 从 $bold(R)_K colon.eq nabla^2 ell \( bold(s)_K \)$ 出发。输出 $bold(G)_1 \, dots.h \, bold(G)_K$ 对应于 $f$ 关于向量化权重 $bold(w)_1 \, dots.h \, bold(w)_K$ 的高斯-牛顿矩阵的分块元素。 类似的计算在 KFRA~@botev2017practical 和 BackPack~@dangel2019backpack 中已有实现。
]
=== 计算图
<计算图>
对于一般的计算图， 考虑由下式定义的函数 $f \( bold(x) \, bold(w) \)$， 记 $i_1 \, dots.h \, i_(p_k) colon.eq "pa" \( k \)$， $ bold(s)_k colon.eq f_k \( bold(s)_(i_1) \, dots.h \, bold(s)_(i_(p_k)) \) quad forall k in { 1 \, dots.h \, K } $ 其中 $f \( bold(x) \, bold(w) \) = bold(s)_K$，且 $k$ 按照图的拓扑序排列（见~#link(<auto_diff:sec:graphs>)[第 8.3 节]）。我们可以考虑如下的反向传播格式，对 $k = K \, dots.h \, 1$ 与 $j in "pa" \( k \)$

#eqblock("(9.3)", $ bold(r)_(i_j) & arrow.l bold(r)_(i_j) + partial_j f_k \( bold(s)_(i_1) \, dots.h \, bold(s)_(i_(p_k)) \)^(*) \[ bold(r)_k \]\
bold(R)_(i_j) & arrow.l bold(R)_(i_j) + partial_(j j)^2 f_k \( bold(s)_(i_1) \, dots.h \, bold(s)_(i_(p_k)) \)^(*) \[ bold(r)_k \]\
 & quad + partial_j f_k \( bold(s)_(i_1) \, dots.h \, bold(s)_(i_(p_k)) \)^(*) bold(R)_k partial_j f_k \( bold(s)_(i_1) \, dots.h \, bold(s)_(i_(p_k)) \) \, $) <higher:eq:hbp_graphs>

从 $bold(R)_K colon.eq nabla^2 ell \( bold(s)_K \)$ 与 $bold(r)_K colon.eq nabla ell \( bold(s)_K \)$ 开始。回顾一下，对于多输入的情形，#link(<higher:thm:fan_in>)[命题 9.8] 中给出的链式法则涉及交叉导数。因此，#link(<higher:eq:hbp_graphs>)[式 (9.3)] 中的反向传播格式只能计算出一个近似值。例如，可以验证，使用~#link(<higher:eq:hbp_graphs>)[式 (9.3)] 计算 $ell \( f_1 \( bold(w) \) \, f_2 \( bold(w) \) \)$ 的海森矩阵 并不能给出 $f$ 的海森矩阵的精确表达式。 这一格式易于实现，并且可以为海森矩阵提供一个相关的代理。

== 对角近似
<higher:sec:diag_approx>
与设计近似海森矩阵块的反向传播格式的思路类似，我们可以设计一种近似海森矩阵对角线的反向传播格式。该方法最初由 #cite(<becker_1988>, form: "prose") 针对前馈网络提出，但据我们所知，我们这里的阐述是新的，其优点在于它可以自然地推广到计算图，正如我们将要看到的。

=== 计算链
<计算链-1>
这一想法源于对~#link(<higher:thm:hessian_chain_rule>)[命题 9.7] 中的海森矩阵反向传播规则加以修改，只保留海森矩阵的对角线。形式化地，给定矩阵 $bold(M) in bb(R)^(D times D)$，我们记 $"diag" \( bold(M) \) = \( bold(M)_(i i) \)_(i = 1)^D in bb(R)^D$ 为 $bold(M)$ 的对角元素构成的向量， 而对于向量 $bold(m) in bb(R)^D$，我们记 $"Diag" \( bold(m) \) = sum_(i = 1)^D m_i bold(e)_i bold(e)_i^top$ 为以 $m_i$ 为元素的对角矩阵。对于 $ell compose f_K compose dots.h compose f_1$ 的海森矩阵的反向传播， 从~#link(<higher:algo:hessian_backprop>)[算法 9.2] 可以看出，$"diag" \( bold(H)_(k - 1) \)$ 可以用 $bold(H)_k$ 表示为 $ "diag" \( bold(H)_(k - 1) \) = & "diag" \( partial^2 f_k \( bold(s)_(k - 1) \)^(*) bold(r)_k \)\
 & + "diag" \( bold(partial) f_k \( bold(s)_(k - 1) \)^(*) bold(H)_k bold(partial) f_k \( bold(s)_(k - 1) \) \) . $ 遗憾的是，该递推需要访问整个海森矩阵 $bold(H)_k$， 因此代价过高。一个自然的想法是修改该递推，通过反向传播#strong[向量]来近似 $"diag" \( bold(H)_k \)$： $ bold(d)_(k - 1) colon.eq & "diag" \( partial^2 f_k \( bold(s)_(k - 1) \)^(*) bold(r)_k \)\
 & + "diag" \( bold(partial) f_k \( bold(s)_(k - 1) \)^(*) "Diag" \( bold(d)_k \) bold(partial) f_k \( bold(s)_(k - 1) \) \) . $ 对角矩阵 $"Diag" \( bold(d)_k \)$ 充当 $bold(H)_k$ 的替代品。由于 $ d_(k - 1 \, i) = & sum_(j = 1)^(D_k) r_(k \, j) dot.op partial_(i \, i)^2 f_(k \, j) \( bold(s)_(k - 1) \) + sum_(j = 1)^(D_k) d_(k \, j) \( partial_i f_(k \, j) \( bold(s)_(k - 1) \) \)^2 . $ 该递推的每次迭代可以在输出维数 $D_k$ 的线性时间内计算。为初始化该递推，我们可以设 $bold(d)_K colon.eq "diag" \( nabla^2 ell \( bold(s)_K \) \)$。作为替代方案，如 #cite(<elsayed_2022>, form: "prose") 所提出的，若 $bold(H)_K$ 具有简单的形式，我们可以在第一次迭代时使用 $nabla^2 ell \( bold(s)_K \)$ 代替 $"Diag" \( bold(d)_K \)$。例如，当 $f_K$ 是交叉熵损失时就是这种情况。该递推不断重复，直到我们得到近似的海森矩阵对角线 $bold(d)_0 approx "diag" \( nabla^2 \( ell compose f \) \( bold(x) \) \)$。计算 $bold(d)_k$ 所需的梯度 $bold(r)_k$ 会在过程中一并计算，因此该算法 也可以返回 $bold(r)_0 = nabla \( ell compose f \) \( bold(x) \)$。

=== 计算图
<计算图-1>
尽管这一对角近似最初由 #cite(<becker_1988>, form: "prose") 针对前馈网络推导得出， 但将其推广到计算图是很直接的。 也就是说，对于沿计算图分解的函数 $f \( bold(x) \, bold(w) \)$， 我们可以按逆拓扑序反向传播对角 近似：

#eqblock("(9.4)", $ bold(r)_(i_j) & arrow.l bold(r)_(i_j) + partial_j f_k \( bold(s)_(i_1) \, dots.h \, bold(s)_(i_(p_k)) \)^(*) \[ bold(r)_k \]\
bold(d)_(i_j) & arrow.l bold(d)_(i_j) + "diag" \( partial_(j j)^2 f_k \( bold(s)_(i_1) \, dots.h \, bold(s)_(i_(p_k)) \)^(*) \[ bold(r)_k \] \)\
 & quad + "diag" \( partial_j f_k \( bold(s)_(i_1) \, dots.h \, bold(s)_(i_(p_k)) \)^(*) "Diag" \( bold(d)_k \) partial_j f_k \( bold(s)_(i_1) \, dots.h \, bold(s)_(i_(p_k)) \) \) \, $) <higher:eq:diag_approx_graphs>

其中 $j in "pa" \( k \)$，从 $bold(r)_K = nabla ell \( bold(s)_K \)$ 与 $bold(d)_K = "diag" \( nabla^2 ell \( bold(s)_K \) \)$ 或 $"Diag" \( bold(d)_K \) = nabla^2 ell \( bold(s)_K \)$ 开始。 为实现这样的算法， 计算图中的每个初等函数 都需要配备一个预言机（oracle），在给定之前的近似的情况下，计算当前函数的海森矩阵对角近似。 一个关于多层感知机的例子见~#link(<higher:exm:diag_mlp>)[例 9.4]。

#thmbox("例", "9.4")[
#strong[多层感知机的海森矩阵对角近似]#h(0.5em) 考虑一个多层感知机 $ bold(s)_k & colon.eq bold(a)_k \( bold(W)_k bold(s)_(k - 1) \) quad forall k in { 1 \, dots.h \, K }\
f \( bold(w) \, bold(x) \) & colon.eq bold(s)_K $ 从 $bold(s)_0 = bold(x)$ 开始。这里 $bold(a)_k$ 是逐元素激活函数 （可以是恒等函数），$bold(w)$ 封装了权重矩阵 $bold(W)_1 \, dots.h \, bold(W)_K$。我们考虑，使得 梯度与 都是向量。于是反向传播格式~#link(<higher:eq:diag_approx_graphs>)[(9.4)] 化简为，记 $bold(t)_k = bold(W)_k bold(s)_(k - 1)$， $ bold(r)_(k - 1) & colon.eq bold(W)_k^top \( bold(a)' \( bold(t)_k \) dot.c bold(r)_k \)\
bold(g)_k & colon.eq "vec" \( \( bold(a)' \( bold(t)_k \) dot.c bold(r)_k \) bold(s)_(k - 1)^top \)\
bold(delta)_k & colon.eq bold(r)_k dot.c bold(a)'' \( bold(t)_k \) + bold(d)_k dot.c bold(a)' \( bold(t)_k \)^2\
bold(d)_(k - 1) & colon.eq (sum_(j = 1)^(D_k) bold(W)_(k \, j i)^2 delta_(k \, j))_(i = 1)^(D_(k - 1))\
bold(h)_k & colon.eq "vec" \( bold(delta)_k \( bold(s)_(k - 1)^2 \)^top \) $ 从 $bold(r)_K = nabla ell \( bold(s)_K \)$ 以及例如 $bold(d)_K = "diag" \( nabla^2 ell \( bold(s)_K \) \)$ 开始。该算法返回 $bold(g)_1 \, dots.h \, bold(g)_K$ 作为 $f$ w.r.t.~$bold(w)_1 \, dots.h \, bold(w)_K$ 的梯度，其中 $bold(w)_i = "vec" \( bold(W)_i \)$，并返回 $bold(h)_1 \, dots.h \, bold(h)_K$ 作为海森矩阵w.r.t.~$bold(w)_1 \, dots.h \, bold(w)_K$ 的对角近似。
] <higher:exm:diag_mlp>
== 随机化估计器
<随机化估计器>
在本节中，我们介绍海森矩阵或高斯-牛顿矩阵对角线的随机化估计器。

=== Girard-Hutchinson 估计器
<girard-hutchinson-估计器>
我们从一个通用估计器开始，它最初由 #cite(<girard_1989>, form: "prose") 为迹估计提出，并由 #cite(<hutchinson_1989>, form: "prose") 扩展。设 $bold(A) in bb(R)^(P times P)$ 为任意方阵，其矩阵-向量乘积（matvec）可用。假设 $bold(omega) in bb(R)^P$ 是一个各向同性随机向量，即满足 $bb(E)_(bold(omega) tilde.op p) \[ bold(omega) bold(omega)^top \] = I$。例如，两种常见的选择是 Rademacher 分布 $p = upright(U n i f o r m) \( { - 1 \, 1 }^P \)$ 和标准正态分布 $p = upright(N o r m a l) \( upright(bold(0)) \, I_P \)$。于是我们有 $ bb(E)_(bold(omega) tilde.op p) \[ chevron.l bold(omega) \, bold(A) bold(omega) chevron.r \] = "tr" \( bold(A) \) . $ 其应用包括广义交叉验证、计算两个高斯分布之间的 KL 散度，以及计算行列式的对数的导数。

该方法可以扩展 @bekas_2007@baston_2022@hallman_2023 以得到 $bold(A)$ 的对角线的估计器， $ bb(E)_(bold(omega) tilde.op p) \[ bold(omega) dot.c bold(A) bold(omega) \] = "diag" \( bold(A) \) \, $ 其中 $dot.c$ 表示 Hadamard 积（逐元素乘法）。这表明我们可以用蒙特卡洛方法估计 $bold(A)$ 的对角线， $ "diag" \( bold(A) \) approx 1 / S sum_(i = 1)^S bold(omega)_i dot.c bold(A) bold(omega)_i \, $ 当 $S arrow.r oo$ 时取等号，因为该估计器是无偏的。由于如 #link(<higher:sec:hvp>)[第 9.1 节] 和 #link(<higher:sec:gnvp>)[第 9.2 节] 中所回顾的，我们知道如何高效地与海森矩阵和高斯-牛顿矩阵相乘，因此可以将该技术应用于这些矩阵。方差由抽取的样本数 $S$ 决定，因而由执行的 matvec 次数决定。已有更精细的方法被提出以进一步降低方差 @meyer_2021@xtrace。

=== 用于因子分解的 Bartlett 估计器
<用于因子分解的-bartlett-估计器>
假设目标函数形如 $L \( bold(w) \; bold(x) \, bold(y) \) colon.eq ell \( f \( bold(w) \; bold(x) \) \; bold(y) \)$ 其中 $ell$ 是某个指数族分布的负对数似然 $ell \( bold(theta) \; bold(y) \) colon.eq - log p_(bold(theta)) \( bold(y) \)$， 且 $bold(theta) colon.eq f \( bold(w) \; bold(x) \)$，$f$ 为某个网络。由 #link(<higher:prop:equiv_fisher_gn>)[命题 9.6] 中费舍尔矩阵与高斯-牛顿矩阵的等价性（它由 Bartlett 恒等式推出）可知 $ nabla_(upright(G N))^2 L \( bold(w) \; bold(x) \, dot.op \) & = bb(E)_(Y tilde.op p_(bold(theta))) \[ partial f \( bold(w) \; bold(x) \)^(*) nabla ell \( bold(theta) \; Y \) times.o nabla ell \( bold(theta) \; Y \) partial f \( bold(w) \; bold(x) \) \]\
 & = bb(E)_(Y tilde.op p_(bold(theta))) \[ nabla L \( bold(w) \; bold(x) \, Y \) times.o nabla L \( bold(w) \; bold(x) \, Y \) \] \, $ 其中 $dot.op$ 表示该结果对第二个变元的任意取值都成立。这提示了一种蒙特卡洛方案 $ nabla_(upright(G N))^2 L \( bold(w) \; bold(x) \, dot.op \) approx 1 / S sum_(j = 1)^S \[ nabla L \( bold(w) \; bold(x) \, bold(y)_(i_j) \) times.o nabla L \( bold(w) \; bold(x) \, bold(y)_(i_j) \) \] $ 其中 $bold(y)_(i_1) \, dots.h \, bold(y)_(i_S) tilde.op p_(bold(theta))$ 且 $bold(theta) = f \( bold(w) \, bold(x) \)$。换言之，我们可以用 $S$ 次梯度计算来近似高斯-牛顿矩阵。该因子分解也可用于近似 #link(<higher:eq:gnvp>)[式 (9.1)] 中的 GNVP。

=== 用于对角线的 Bartlett 估计器
<用于对角线的-bartlett-估计器>
遵循类似的方法，我们得到 $ "diag" \( nabla_(upright(G N))^2 L \( bold(w) \; bold(x) \, dot.op \) \) = bb(E)_(Y tilde.op p_(bold(theta))) \[ nabla L \( bold(w) \; bold(x) \, Y \) dot.c nabla L \( bold(w) \; bold(x) \, Y \) \] \, $ 其中 $dot.c$ 表示逐元素（Hadamard）乘积。采用蒙特卡洛方案，从 $p_(bold(theta))$ 中采样 $bold(y)_(i_1) \, dots.h \, bold(y)_(i_S)$，我们因此得到 $ "diag" \( nabla_(upright(G N))^2 L \( bold(w) \; bold(x) \, dot.op \) \) approx 1 / S sum_(j = 1)^S nabla L \( bold(w) \; bold(x) \, bold(y)_(i_j) \) dot.c nabla L \( bold(w) \; bold(x) \, bold(y)_(i_j) \) \, $ 当 $p_(bold(theta))$ 支撑集中的所有标签都已被采样时取等号。该估计器（例如在 @wei_2020[Appendix C.1.] 中使用）需要访问在采样标签处求值的#strong[单个梯度]。对角线的另一个可能估计器由下式给出 $  & 1 / S "diag" \( nabla_(upright(G N))^2 L \( bold(w) \; bold(x) \, dot.op \) \)\
== & bb(E)_(Y_1 \, dots.h \, Y_S tilde.op p_(bold(theta))) [nabla 1 / S sum_(i = 1)^S L \( bold(w) \; bold(x) \, Y_i \) dot.c nabla 1 / S sum_(i = 1)^S L \( bold(w) \; bold(x) \, Y_i \)] . $ 令 $gamma_i colon.eq nabla L \( bold(w) \; bold(x) \, Y_i \)$，这可由下式推出 $ bb(E) [(sum_i gamma_i) dot.c (sum_j gamma_j)] & = bb(E) [sum_i gamma_i dot.c gamma_i + sum_(i eq.not j) gamma_i dot.c gamma_j]\
 & = bb(E) [sum_i gamma_i dot.c gamma_i] $ 其中我们用到了 $bb(E) \[ gamma_i dot.c gamma_j \] = bb(E) \[ gamma_i \] dot.c bb(E) \[ gamma_j \] = upright(bold(0))$，因为当 $i eq.not j$ 时 $gamma_i$ 与 $gamma_j$ 是相互独立的变量，且由 Bartlett 第一恒等式 #link(<grad_est:eq:bartlett_first>)[式 (12.2)] 知其均值为零。于是我们可以用蒙特卡洛方法得到 $ 1 / S "diag" \( nabla_(upright(G N))^2 L \( bold(w) \; bold(x) \, dot.op \) \) approx (nabla 1 / S sum_(j = 1)^S L \( bold(w) \; bold(x) \, bold(y)_(i_j) \)) dot.c (nabla 1 / S sum_(j = 1)^S L \( bold(w) \; bold(x) \, bold(y)_(i_j) \)) \, $ 当 $p_(bold(theta))$ 支撑集中的所有标签都已被采样时取等号。该估计器实现起来可能更方便，因为它只需要访问#strong[平均后]损失的梯度。然而，它可能具有较高的方差。#cite(<liu_2023>, form: "prose") 使用了该估计器的一个特例，其中他们对每个 $bold(x)$ 只抽取一个 $bold(y)$。

== 总结
<总结>
- 通过使用海森链式法则，我们可以发展一种"海森反向传播"。对于计算链而言它相当简单，但对于计算图，由于扇入产生的交叉乘积项，其计算代价会变得难以承受。

- 更好的方法是使用海森-向量积（HVP）。我们看到有四种可能的方法来计算 HVP，但其中前向作用于反向的方法（forward-on-reverse）先验地最为高效。与计算梯度类似，计算 HVP 的代价仅是求值函数本身的一个常数倍。

- 与复合 $ell compose f$ 相关联的高斯-牛顿矩阵可以看作海森矩阵的一种近似。当 $ell$ 为凸函数时它是半正定矩阵，可用于构造函数的一个有原则的二次近似。在指数族情形下，它与费舍尔信息矩阵等价。与 HVP 类似，高斯-牛顿-向量积可以被高效计算。

- 我们还介绍了其他近似方法，例如（块）对角近似，以及随机化估计器。
