#import "../template.typ": *

= 参数化程序
<chap:neural_nets>

神经网络可以被看作参数化程序：即带有可学习参数的程序。在本章中，我们首先回顾如何用数学方式表示程序，然后回顾若干关键的神经网络架构与组件。

== 表示计算机程序
<表示计算机程序>
=== 计算链
<neural_nets:sec:comput_chains>
首先，我们考虑将一列函数 $f_1 \, dots.h \, f_K$ 依次作用于输入 $bold(s)_0 in cal(S)_0$ 的简单程序。我们把这类程序称为#strong[计算链]。 例如，一幅图像可以经过一系列变换，如裁剪、旋转、归一化等等。 在神经网络中，这些变换通常是参数化的，并且参数是通过学习得到的，由此产生了前馈网络，将在#link(<neural_nets:sec:ff>)[第 4.2 节]中介绍。 函数序列的另一个例子是 for 循环，将在~#link(<cf:sec:for_loops>)[第 5.8 节]中介绍。

形式上，一个计算链可以写为

#eqblock("(4.1)", $ bold(s)_0 & in cal(S)_0\
bold(s)_1 & colon.eq f_1 \( bold(s)_0 \) in cal(S)_1\
 & quad dots.v\
bold(s)_K & colon.eq f_K \( bold(s)_(K - 1) \) in cal(S)_K\
f \( bold(s)_0 \) & colon.eq bold(s)_K . $) <neural_nets:eq:chain>

这里，$bold(s)_0$ 是#strong[输入]，$bold(s)_k in cal(S)_k$ 是程序的中间#strong[状态]，而 $bold(s)_K in cal(S)_K$ 是最终的#strong[输出]。 当然，$f_k$ 的定义域（输入空间）必须与 $f_(k - 1)$ 的像（输出空间）相容。 也就是说，应有 $f_k : cal(S)_(k - 1) arrow.r cal(S)_k$。 我们可以把计算链等价地写为 $ f \( bold(s)_0 \) & = \( f_K compose dots.h compose f_2 compose f_1 \) \( bold(s)_0 \)\
 & = f_K \( dots.h f_2 \( f_1 \( bold(s)_0 \) \) \) . $ 计算链可以用有向图表示，如~#link(<neural_nets:fig:chain>)[图 4.1]所示。 链中的边定义了一个#strong[全序]。 之所以是全序，是因为任意两个节点之间必然由一条路径相连。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/auto_diff/fig/chain.pdf", width: 88%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 4.1* #h(0.4em) 计算链是函数复合的序列。在上图中，每个中间节点表示一个函数。第一个节点表示输入，最后一个节点表示输出。边表示各函数对先前输出或初始输入的依赖关系。]]
] <neural_nets:fig:chain>

=== 有向无环图
<有向无环图>
在一般的程序中，中间函数不仅可以依赖于前一个函数的输出，还可以依赖于多个不同函数的输出。这类依赖关系最好用图来表达。

#strong[有向图] $cal(G) = \( cal(V) \, cal(E) \)$ 由一组#strong[顶点]或#strong[节点] $cal(V)$ 以及一组定义顶点之间有向依赖关系的#strong[边] $cal(E)$ 构成。边 $\( i \, j \) in cal(E)$ 是顶点 $i in cal(V)$ 与 $j in cal(V)$ 的有序对。它也记作 $i arrow.r j$，表示 $j$ 依赖于 $i$。为了表示输入和输出，使用#strong[入半边] $arrow.r j$ 和#strong[出半边] $i arrow.r$ 会很方便。

在图 $cal(G) = \( cal(V) \, cal(E) \)$ 中，顶点 $j$ 的#strong[父节点]是指向 $j$ 的节点集合，记作 $"pa" \( j \) colon.eq { i : i arrow.r j }$。顶点 $i$ 的#strong[子节点]是 $i$ 所指向的节点集合，即 $"ch" \( i \) colon.eq { j : i arrow.r j }$。没有父节点的顶点称为#strong[根节点]，没有子节点的顶点称为#strong[叶节点]。

从 $i$ 到 $j$ 的#strong[路径]由顶点序列 $j_1 \, dots.h \, j_m$（可以为空）定义，使得 $i arrow.r j_1 arrow.r dots.h arrow.r j_m arrow.r j$。#strong[无环]图是指不存在某个顶点 $i$ 使得存在从 $i$ 到 $i$ 的路径的图。 #strong[有向无环图]（DAG）是既有向又无环的图。

DAG 的边定义了顶点上的一个#strong[偏序]，记作 $i prec.curly.eq j$，表示存在从 $i$ 到 $j$ 的路径。之所以是偏序，是因为两个顶点之间不一定有路径相连。不过，我们可以定义一种全序，称为#strong[拓扑序]：任意一种满足"$i lt.eq j$ 当且仅当不存在从 $j$ 到 $i$ 的路径"的顺序。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/neural_nets/fig/graph.pdf", width: 40%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 4.2* #h(0.4em) #strong[有向无环图]的例子。这里节点为 $cal(V) = { 0 \, 1 \, 2 \, 3 \, 4 }$，边为 $cal(E) = { \( 0 \, 1 \) \, \( 0 \, 2 \) \, \( 0 \, 3 \) \, \( 1 \, 3 \) \, \( 2 \, 3 \) \, \( 1 \, 4 \) \, \( 3 \, 4 \) }$。节点 $3$ 的父节点为 $"pa" \( 3 \) = { 0 \, 1 \, 2 }$。 节点 $1$ 的子节点为 $"ch" \( 1 \) = { 3 \, 4 }$。图中有一个唯一的根节点 $0$ 和一个唯一的叶节点 $4$；$0 arrow.r 3 arrow.r 4$ 是从 $0$ 到 $4$ 的一条路径。这是一个无环图，因为不存在环（即从某节点到其自身的路径）。我们可以将节点 $0$ 和 $3$ 排序为 $0 lt.eq 3$，因为不存在从 $3$ 到 $0$ 的路径。类似地，我们可以将 $1$ 和 $2$ 排序为 $1 lt.eq 2$，因为不存在从 $2$ 到 $1$ 的路径。节点的两个可能的拓扑序是 $\( 0 \, 1 \, 2 \, 3 \, 4 \)$ 和 $\( 0 \, 2 \, 1 \, 3 \, 4 \)$。]]
] <neural_nets:fig:graph>

=== 作为 DAG 的计算机程序
<neural_nets:sec:comput_graphs>
我们假设程序定义了一个数学上有效的函数（又称纯函数）：程序对相同的参数应返回相同的值，并且不应有任何副作用。 我们还假设程序会停机，即它在#strong[有限]步内终止。 由于这样的程序由有限个中间函数和中间变量组成，函数与变量之间的依赖关系可以用有向无环图（DAG）来表达。 不失一般性，我们作如下简化假设：

+ 存在单个输入 $bold(s)_0 in cal(S)_0$。

+ 存在单个输出 $bold(s)_K in cal(S)_K$。

+ 程序中的每个中间函数 $f_k$ 输出单个变量 $bold(s)_k in cal(S)_k$。

我们将节点编号为 $cal(V) colon.eq { 0 \, 1 \, dots.h \, K }$。 节点 $0$ 是根节点，对应于输入 $bold(s)_0 in cal(S)_0$。 节点 $K$ 是叶节点，对应于最终输出 $bold(s)_K in cal(S)_K$。 由于上述第三个假设，除 $bold(s)_0$ 之外，每个变量 $bold(s)_k$ 都与一个函数 $f_k$ #strong[一一对应]（双射）。因此，节点 $0$ 表示输入 $bold(s)_0$，而节点 $1 \, dots.h \, K$ 既表示函数 $f_k$，也表示输出变量 $bold(s)_k$。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/auto_diff/fig/graph_comput.pdf", width: 88%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 4.3* #h(0.4em) 将 $f \( x_1 \, x_2 \) = x_2 e^(x_1) sqrt(x_1 + x_2 e^(x_1))$ 表示为一个 DAG，其中函数和变量作为节点。边表示函数与变量之间的依赖关系。 函数 $f$ 按拓扑序被分解为 $8$ 个初等函数。]]
] <neural_nets:fig:simple_graph>

DAG 中的边表示依赖关系。 节点 $k$ 的父节点 $i_1 \, dots.h \, i_(p_k) colon.eq "pa" \( k \)$，其中 $p_k colon.eq \| "pa" \( k \) \|$，指出了函数 $f_k$ 完成其计算所需的变量 $bold(s)_("pa" \( k \)) colon.eq bold(s)_(i_1) \, dots.h \, bold(s)_(i_(p_k))$。 换言之，父节点 $i_1 \, dots.h \, i_(p_k)$ 指出了在求值 $f_k$ 之前需要先求值的函数 $f_(i_1) \, dots.h \, f_(i_(p_k))$。 在我们这一形式化体系下的计算图示例见~#link(<neural_nets:fig:simple_graph>)[图 4.3]。

#heading(level: 4, numbering: none)[执行程序]
<执行程序>
要执行一个程序，我们需要确保按正确的顺序对中间函数求值。 因此，我们假设节点 $0 \, 1 \, dots.h \, K$ 处于拓扑序（若不是这种情况，则需要先进行拓扑排序）。 然后，我们可以通过对 $k in \[ K \]$ 求值来执行程序： $ bold(s)_k colon.eq f_k \( bold(s)_("pa" \( k \)) \) colon.eq f_k \( bold(s)_(i_1) \, dots.h \, bold(s)_(i_(p_k)) \) in cal(S)_k . $ 注意，我们既可以把 $f_k$ 视为以 $bold(s)_("pa" \( k \))$（一个元素元组）为单一输入的函数， 也可以视为以 $bold(s)_(i_1) \, dots.h \, bold(s)_(i_(p_k))$ 为多个输入的函数。 这两种视角本质上是等价的。

执行程序的流程总结于#link(<neural_nets:algo:comp_graph>)[算法 4.1]。

#block(breakable: false, width: 100%, stroke: (bottom: 0.6pt + rgb("#888")), inset: (x: 0.4em, y: 0.6em), above: 1.0em, below: 1.1em)[
#grid(columns: (1.8em, 1fr), column-gutter: 0.7em, row-gutter: 0.42em,
    [], [*算法 4.1* #h(0.8em) 执行程序],
    grid.hline(stroke: 0.4pt + rgb("#aaa")),
    [], [#pad(left: 0.0em)[#strong[函数：]处于拓扑序的 $f_1 \, dots.h \, f_K$]],
    [], [#pad(left: 0.0em)[#strong[输入：]输入 $bold(s)_0 in cal(S)_0$]],
    [1], [#pad(left: 0.0em)[*对于* $k colon.eq 1 \, dots.h \, K$ *执行：*]],
    [2], [#pad(left: 1.25em)[取出父节点 $\( i_1 \, dots.h \, i_(p_k) \) colon.eq "pa" \( k \)$]],
    [3], [#pad(left: 1.25em)[计算 $bold(s)_k colon.eq f_k \( bold(s)_("pa" \( k \)) \) colon.eq f_k \( bold(s)_(i_1) \, dots.h \, bold(s)_(i_(p_k)) \)$]],
    [4], [#pad(left: 0.0em)[#strong[输出：]$f \( bold(s)_0 \) colon.eq bold(s)_K$]],
)
] <neural_nets:algo:comp_graph>

#heading(level: 4, numbering: none)[处理多个程序输入或输出]
<处理多个程序输入或输出>
当程序有多个输入时，我们总可以把它们归组为 $bold(s)_0 in cal(S)_0$， 即 $bold(s)_0 = \( bold(s)_(0 \, 1) \, dots.h \, bold(s)_(0 \, N_0) \)$， 其中 $cal(S)_0 = \( cal(S)_(0 \, 1) times dots.h times cal(S)_(0 \, N_0) \)$， 因为后续函数总可以筛选出它们所需的 $bold(s)_0$ 中的元素。 类似地，若某个中间函数 $f_k$ 有多个输出，我们总可以把它们归组为单一输出 $bold(s)_k = \( bold(s)_(k \, 1) \, dots.h \, bold(s)_(k \, N_k) \)$， 其中 $cal(S)_k = \( cal(S)_(k \, 1) times dots.h times cal(S)_(k \, N_k) \)$， 因为后续函数可以筛选出它们所需的 $bold(s)_k$ 中的元素。

#heading(level: 4, numbering: none)[另一种表示：二部图]
<另一种表示二部图>
在我们的形式化体系中，由于函数 $f_k$ 总是只有单一输出 $bold(s)_k$， 节点 $k$ 可以被看作同时表示变量 $bold(s)_k$ 和函数 $f_k$。 另一种做法是， 如#link(<neural_nets:fig:revisiting_chains>)[图 4.4] 所示， 我们可以把变量和函数表示为不同的节点，也就是使用#strong[二部图]（bipartite graph）。 这种形式化体系类似于概率建模中使用的#strong[因子图]（factor graph）~@frey1997factor@loeliger2004introduction，但边是有向的。 这种形式化体系的一个优点是允许函数显式地拥有多个输出。 为简单起见，我们专注于我们的形式化体系。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#grid(columns: 2, align: center, column-gutter: 0.6em, [#image("/images/neural_nets/fig/func_chains.pdf", width: 100%)], [#image("/images/neural_nets/fig/var_func_chains.pdf", width: 100%)])
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 4.4* #h(0.4em) 程序的两种可能表示。 #strong[左：]函数与输出变量由相同的节点表示。 #strong[右：]函数与变量由互不相交的节点集合表示。]]
] <neural_nets:fig:revisiting_chains>

=== 算术电路
<neural_nets:sec:arithmetic_circuits>
算术电路是计算图最简单的例子之一，起源于#strong[计算复杂性理论]。 形式上，域 $bb(F)$（例如实数域 $bb(R)$）上的算术电路是一个有向无环图（DAG）， 其根节点是 $bb(F)$ 中的元素，其函数 $f_k$ 要么是 $+$，要么是 $times$。后者通常被称为#strong[门]（gate）。 与一般计算图的情形不同，由于每个 $f_k$ 要么是 $+$ 要么是 $times$， 允许图中拥有多个根节点是很重要的。 根节点可以是变量或常数，并且应属于 $bb(F)$。

算术电路可用于计算#strong[多项式]。 表示同一个多项式的算术电路可能有多个。于是，一个重要的问题是找到计算给定多项式的最高效的算术电路。 为了比较表示同一多项式的算术电路，一个直观的复杂度概念是#strong[电路规模]，定义如下。

#thmbox("定义", "4.1")[
#strong[电路与多项式的规模]#h(0.5em) 电路 $cal(C)$ 的规模 $S \( cal(C) \)$ 是表示 $cal(C)$ 的有向无环图中的边数。 多项式 $f$ 的规模 $S \( f \)$ 是所有表示 $f$ 的 $cal(C)$ 中最小的 $S \( cal(C) \)$。
] <neural_nets:def:circuit_size>
关于算术电路的更多信息，读者可参阅 #cite(<chen_2011>, form: "prose") 的专著。

== 前馈网络
<neural_nets:sec:ff>
前馈网络可以看作一个由#strong[参数化]函数 $f_k$ 构成的计算链， $ bold(s)_0 & colon.eq bold(x)\
bold(s)_1 & colon.eq f_1 \( bold(s)_0 \, bold(w)_1 \)\
bold(s)_2 & colon.eq f_2 \( bold(s)_1 \, bold(w)_2 \)\
 & dots.v\
bold(s)_K & colon.eq f_K \( bold(s)_(K - 1) \, bold(w)_K \) \, $ 其中给定输入 $bold(x) in cal(X)$ 以及#strong[可学习参数] $bold(w)_1 \, dots.h \, bold(w)_K in cal(W)_1 times dots.h times cal(W)_K$。 每个函数 $f_k$ 被称为一个#strong[层]（layer）， 每个 $bold(s)_k in cal(S)_k$ 可以被看作输入 $bold(x)$ 的一个#strong[中间表示]。 $cal(S)_k$ 的维数被称为第 $k$ 层的#strong[宽度]（或隐藏单元数）。前馈网络定义了一个从 $cal(X) times cal(W)$ 到 $cal(S)_K$ 的函数 $bold(s)_K eq.colon f \( bold(x) \, bold(w) \)$，其中 $bold(w) colon.eq \( bold(w)_1 \, dots.h \, bold(w)_K \) in cal(W) colon.eq cal(W)_1 times dots.h times cal(W)_K$。

给定这样一个参数化程序，我们可以通过调整 $bold(w)$ 来拟合某些数据，从而学习参数。例如，给定一个由 $\( bold(x)_i \, bold(y)_i \)$ 数据对组成的数据集，我们可以关于 $bold(w)$ 最小化数据上的平均平方损失 $parallel bold(y)_i - f \( bold(x)_i \, bold(w) \) parallel_2^2$。最小化这样的损失函数需要获取其关于 $bold(w)$ 的梯度。

== 多层感知机
<neural_nets:sec:mlp>
=== 仿射层与激活函数的组合
<仿射层与激活函数的组合>
在上一节中，我们并未说明如何对前馈网络进行参数化。一种典型的参数化方式称为多层感知机（MLP），它使用如下形式的#strong[全连接]（也称为#strong[稠密]）层： $ bold(s)_k = f_k \( bold(s)_(k - 1) \, bold(w)_k \) colon.eq a_k \( bold(W)_k bold(s)_(k - 1) + bold(b)_k \) \, $ 其中我们定义了元组 $bold(w)_k colon.eq \( bold(W)_k \, bold(b)_k \)$，并假设 $bold(W)_k$ 和 $bold(b)_k$ 是尺寸合适的矩阵和向量。我们可以进一步将该层分解为两个函数。函数 $bold(s) mapsto bold(W)_k bold(s) + bold(b)_k$ 称为仿射层。函数 $bold(v) mapsto a_k \( bold(v) \)$ 是一个无参数的#strong[非线性函数]，通常称为#strong[激活函数]（见 #link(<neural_nets:sec:activations>)[第 4.4 节]）。 值 $bold(alpha)_k colon.eq bold(W)_k bold(s)_(k - 1) + bold(b)_k$ 通常称为#strong[预激活值]， 而值 $a_k \( bold(alpha)_k \)$ 称为#strong[激活值]。

更一般地，我们可以将矩阵-向量乘积 $bold(W)_k bold(s)_(k - 1)$ 替换为 $bold(s)_(k - 1)$ 的任意参数化线性函数。例如，#strong[卷积层]使用输入 $bold(s)_(k - 1)$ 与某些滤波器 $W_k$ 的卷积，可视为一种线性映射。

#thmbox("注", "4.1")[
#strong[处理多个输入]#h(0.5em) 有时，我们需要处理具有多个输入的网络。例如，假设我们想设计一个函数 $g \( bold(x)_1 \, bold(x)_2 \, bold(w)_g \)$，其中 $bold(x)_1 in cal(X)_1$ 且 $bold(x)_2 in cal(X)_2$。一种简单的方法是使用拼接 $bold(x) colon.eq bold(x)_1 xor bold(x)_2 in cal(X)_1 xor cal(X)_2$ 作为网络 $f \( bold(x) \, bold(w)_f \)$ 的输入。另一种做法是，不在输入层拼接 $bold(x)_1$ 和 $bold(x)_2$，而是在它们经过一个或多个隐藏层之后再进行拼接。
]
=== 与广义线性模型的联系
<与广义线性模型的联系>
当深度为 $K = 1$（只有一层）时，MLP 的输出为 $ bold(s)_1 = a_1 \( bold(W)_1 bold(x) + bold(b)_1 \) . $ 这称为#strong[广义线性模型]（GLM）； 见 #link(<proba_learn:sec:exp_family>)[第 3.4 节]。 因此，MLP 将 GLM 作为特例包含在内。 特别地，当 $a_1$ 为 softargmax（见 #link(<neural_nets:sec:activations>)[第 4.4 节]）时，我们得到（多分类）logistic 回归。对于一般的深度 $K$，MLP 的输出为 $ bold(s)_K = a_K \( bold(W)_K bold(s)_(K - 1) + bold(b)_K \) . $ 这可以看作是在输入 $bold(x)$ 的#strong[学习到的表示] $bold(s)_(K - 1)$ 之上的一个 GLM。这正是 MLP 的主要吸引力所在：它们同时学习特征表示和输出模型！我们将会看到，MLP 也可以用作其他架构中的子组件。

== 激活函数
<neural_nets:sec:activations>
正如我们在 #link(<neural_nets:sec:mlp>)[第 4.3 节] 中所见，前馈网络通常在每一层使用一个激活函数 $a_k$。在本节中，我们介绍各种从标量到标量或从向量到标量的非线性函数。我们还介绍可以用作此类激活的概率映射。

=== ReLU 与 softplus
<relu-与-softplus>
许多激活函数是#strong[标量到标量]的函数，但它们也可以按元素方式应用于向量。#strong[ReLU]（修正线性单元）是一种常用的非线性函数，定义为其输入的#strong[非负部分] $ upright(r e l u) \( u \) colon.eq max \( u \, 0 \) = cases(delim: "{", u \, & u gt.eq 0, 0 \, & u < 0) . $ 它是一个分段线性函数，在 $u = 0$ 处有一个折点。使用 ReLU 激活的多层感知机称为#strong[修正神经网络]。其层的形式为 $ bold(s)_k = upright(r e l u) \( bold(A)_k bold(s)_(k - 1) + bold(b)_k \) \, $ 其中 ReLU 按元素方式应用。ReLU 可以替换为一个光滑近似（即没有折点），称为 #strong[softplus] $ upright(s o f t p l u s) \( u \) colon.eq log \( 1 + e^u \) . $ 与 ReLU 不同，它总是严格为正的。 ReLU 的其他平滑变体也是可能的， 见 #link(<smoothing:sec:relu>)[第 14.4 节]。

=== 最大池化与 log-sum-exp
<neural_nets:sec:vector_to_scalar>
许多激活函数是#strong[向量到标量]的函数：它们将向量#strong[归约]为一个标量值。这个标量值可以看作是一个统计量，对向量进行"概括"。

#heading(level: 4, numbering: none)[最大池化]
<最大池化>
向量到标量归约的一个例子是最大值， 也称为#strong[最大池化]。 给定一个向量 $bold(u) in bb(R)^M$，其定义为 $ max \( bold(u) \) colon.eq max_(j in \[ M \]) u_j . $

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/smoothing/fig/max_softmax_3d.pdf", width: 193.5pt)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 4.5* #h(0.4em) 最大算子是一个分段线性函数。log-sum-exp（a.k.a.~softmax）是其平滑近似。]]
] <neural_net:fig:max_softmax_3d>

#heading(level: 4, numbering: none)[作为软最大值的 log-sum-exp]
<作为软最大值的-log-sum-exp>
向量到标量归约的另一个例子是 #strong[log-sum-exp]， $ upright(l o g s u m e x p) \( bold(u) \) colon.eq upright(s o f t m a x) \( bold(u) \) colon.eq log sum_(j = 1)^M e^(u_j) . $ 如 #link(<neural_net:fig:max_softmax_3d>)[图 4.5] 所示， 它被认为表现得像一个#strong[软最大值]。 log-sum-exp 可以看作是 softplus 的推广，因为对所有 $u in bb(R)$ 我们有 $ upright(l o g s u m e x p) \( \( u \, 0 \) \) = upright(s o f t p l u s) \( u \) . $ log-sum-exp 的一个数值稳定实现由下式给出： $ upright(l o g s u m e x p) \( bold(u) \) = upright(l o g s u m e x p) \( bold(u) - c "𝟏" \) + c \, $ 其中 $c colon.eq max_(j in \[ M \]) u_j$。

更一般地，我们可以引入一个温度参数 $gamma > 0$： $ upright(l o g s u m e x p)_gamma \( bold(u) \) = gamma dot.op upright(l o g s u m e x p) \( bold(u) \/ gamma \) . $ 可以证明，对所有 $bold(u) in bb(R)^M$， $ max \( bold(u) \) lt.eq upright(l o g s u m e x p)_gamma \( bold(u) \) lt.eq max \( bold(u) \) + gamma dot.op log \( M \) . $ 因此，当 $gamma arrow.r 0$ 时，$upright(l o g s u m e x p)_gamma \( bold(u) \) arrow.r max \( bold(u) \)$。 软最大值的其他定义也是可能的； 见 #link(<smoothing:sec:max_argmax>)[第 14.5 节]。

#heading(level: 4, numbering: none)[作为对数域求和的 log-sum-exp]
<作为对数域求和的-log-sum-exp>
除了用作软最大值之外，log-sum-exp 还经常出现在对数域中计算和的场合。事实上，假设我们想计算 $s colon.eq sum_(i = 1)^M u_i$，其中 $u_i > 0$。 如果我们定义 $tilde(u)_i colon.eq log u_i$ 和 $tilde(s) colon.eq log s$，那么我们有 $ tilde(s) = log sum_(i = 1)^M exp \( tilde(u)_i \) . $ 换言之，我们有恒等式 $ log (sum_(i = 1)^M u_i) = upright(l o g s u m e x p) \( log \( bold(u) \) \) . $ 因此，我们可以把 log-sum-exp 看作乘积恒等式 $ log (product_(i = 1)^M u_i) = sum_(i = 1)^M log \( u_i \) . $ 在求和情形下的对应物。 例如，我们在 #link(<gm:sec:forward_backward_chain>)[第 10.7.1 小节] 中使用 log-sum-exp 在对数域中执行前向-后向算法。

=== Sigmoid：二元阶跃函数与 logistic 函数
<neural_nets:sec:sigmoids>
很多时候，我们希望把一个实值映射为 $\[ 0 \, 1 \]$ 中的一个数，用以表示某个事件的概率。为此，我们通常使用#strong[sigmoid 函数]。sigmoid 是一种具有特征性"S"形曲线的函数。这类函数是#strong[标量到标量]的概率映射：它们用于把实值压缩到 $\[ 0 \, 1 \]$。

#heading(level: 4, numbering: none)[二元阶跃函数]
<二元阶跃函数>
一个例子是#strong[二元阶跃函数]（binary step function），也称为 #strong[Heaviside 阶跃函数]， $ upright(s t e p) \( u \) colon.eq cases(delim: "{", 1 \, & u gt.eq 0, 0 \, & u < 0) . $ 它是一个从 $bb(R)$ 到 ${ 0 \, 1 }$ 的映射。遗憾的是，它存在不连续性：其图像在 $u = 0$ 处有一个跳跃。此外，由于该函数在所有其他点处都是常数，它在这些点上的导数为零，这使得它难以作为用反向传播训练的神经网络的一部分来使用。

#heading(level: 4, numbering: none)[Logistic 函数]
<logistic-函数>
一个更好的 sigmoid 是 #strong[logistic 函数]，它是一个从 $bb(R)$ 到 $\( 0 \, 1 \)$ 的映射，定义为 $ upright(l o g i s t i c) \( u \) & colon.eq frac(1, 1 + e^(- u))\
 & = frac(e^u, 1 + e^u)\
 & = 1 / 2 + 1 / 2 tanh (u / 2) . $ 它把 $\( - oo \, 0 \)$ 映射到 $\( 0 \, 0.5 \)$，把 $\[ 0 \, + oo \)$ 映射到 $\[ 0.5 \, 1 \)$，并且满足 $upright(l o g i s t i c) \( 0 \) = 0.5$。因此，它可以被视为从实值到概率值的映射。logistic 函数可以看作不连续的二元阶跃函数 $upright(s t e p) \( u \)$ 的一个可微近似。可以证明 logistic 函数是 softplus 的导数，即对所有 $u in bb(R)$ $ upright(s o f t p l u s)' \( u \) = upright(l o g i s t i c) \( u \) . $ logistic 函数的两个重要性质是：对所有 $u in bb(R)$ $ upright(l o g i s t i c) \( - u \) = 1 - upright(l o g i s t i c) \( u \) $ 以及 $ upright(l o g i s t i c)' \( u \) & = upright(l o g i s t i c) \( u \) dot.op upright(l o g i s t i c) \( - u \)\
 & = upright(l o g i s t i c) \( u \) dot.op \( 1 - upright(l o g i s t i c) \( u \) \) . $ 其他 sigmoid 也是可能的；参见 #link(<inf_conv:sec:sigmoid>)[第 14.6 节]。

=== 概率映射：argmax 与 softargmax
<概率映射argmax-与-softargmax>
把一个实向量变换为概率向量往往很有用。这是一个从 $bb(R)^M$ 到概率单纯形的映射，概率单纯形定义为 $ triangle.stroked.t^M colon.eq {bold(pi) in bb(R)^M : forall j in \[ M \] \, med pi_j gt.eq 0 \, med sum_(j = 1)^M pi_j = 1} . $ 这类#strong[向量到向量]概率映射的两个例子是 argmax 和 softargmax。

#heading(level: 4, numbering: none)[Argmax 算子]
<argmax>
argmax 算子定义为 $ upright(a r g m a x) \( bold(u) \) colon.eq phi.alt ("arg max"_(j in \[ M \]) u_j) in { bold(e)_1 \, dots.h \, bold(e)_M } \, $ 其中 $phi.alt \( j \)$ 表示整数 $j in \[ M \]$ 的独热编码（one-hot encoding），即 $ phi.alt \( j \) colon.eq \( 0 \, dots.h \, 0 \, underbrace(1, j) \, 0 \, dots.h \, 0 \) = bold(e)_j in { 0 \, 1 }^M . $ 该映射把全部概率质量放到单个坐标上（若出现并列，则任意选取其中一个坐标）。遗憾的是，该映射是一个不连续函数。

#heading(level: 4, numbering: none)[Softargmax 算子]
<softargmax>
作为一种处处可微的松弛，我们可以使用定义如下的 #strong[softargmax]： $ upright(s o f t a r g m a x) \( bold(u) \) colon.eq frac(exp \( bold(u) \), sum_(j = 1)^M exp \( u_j \)) in upright(r e l i n t) \( triangle.stroked.t^M \) . $ 该算子在文献中通常被称为 #emph[softmax]，但这是一个误称：该算子实际上定义的是 argmax 的一个可微松弛。softargmax 的输出属于概率单纯形的相对内部 $upright(r e l i n t) \( triangle.stroked.t^M \) = { bold(pi) in triangle.stroked.t^M : bold(pi) > upright(bold(0)) }$，这意味着它永远无法到达单纯形的边界。若记 $bold(pi) = upright(s o f t a r g m a x) \( bold(u) \)$，则意味着 $pi_j in \( 0 \, 1 \)$，也就是说 $pi_j$ 永远不会恰好等于 $0$ 或 $1$。$upright(s o f t a r g m a x)$ 是 log-sum-exp 的梯度， $ nabla upright(l o g s u m e x p) \( bold(u) \) = upright(s o f t a r g m a x) \( bold(u) \) . $ $upright(s o f t a r g m a x)$ 可以看作 logistic 函数的推广，因为对所有 $u in bb(R)$ 我们有 $ \[ upright(s o f t a r g m a x) \( \( u \, 0 \) \) \]_1 = upright(l o g i s t i c) \( u \) . $

#thmbox("注", "4.2")[
#strong[softargmax 的自由度与可逆性]#h(0.5em) softargmax 算子满足如下性质：对所有 $bold(u) in bb(R)^M$ 和 $c in bb(R)$ $ bold(pi) colon.eq upright(s o f t a r g m a x) \( bold(u) \) = upright(s o f t a r g m a x) \( bold(u) + c "𝟏" \) . $ 这意味着 softargmax 算子具有 $M - 1$ 个自由度，是一个不可逆函数。然而，由于上述性质，不失一般性，我们可以施加约束 $bold(u)^top "𝟏" = sum_(i = 1)^M u_i = 0$（若不满足，只需做 $u_i arrow.l u_i - macron(u)$，其中 $macron(u) colon.eq 1 / M sum_(j = 1)^M u_j$）。将这一约束与 $ log pi_i = u_i - log sum_(j = 1)^M exp \( u_j \) \, $ 结合，我们便得到 $ sum_(i = 1)^M log pi_i = - M log sum_(j = 1)^M exp \( u_j \) $ 从而 $ u_i = \[ upright(s o f t a r g m a x)^(- 1) \( bold(pi) \) \]_i = log pi_i - 1 / M sum_(j = 1)^M log pi_j . $
]
#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/neural_nets/fig/simplex.pdf", width: 430.0pt)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 4.6* #h(0.4em) argmax、softargmax 与 sparseargmax（参见 #link(<inf_conv:sec:relaxed_argmax>)[第 14.7 节]）都是从 $bb(R)^M$ 到概率单纯形 $triangle.stroked.t^M colon.eq { bold(pi) in bb(R)_(+)^M : chevron.l bold(pi) \, "𝟏" chevron.r = 1 }$ 的映射。更准确地说，argmax 映射到概率单纯形的顶点，即独热向量集合 ${ bold(e)_1 \, dots.h \, bold(e)_M }$；softargmax 映射到相对内部 $upright(r e l i n t) \( triangle.stroked.t^M \) = { bold(pi) in triangle.stroked.t^M : bold(pi) > upright(bold(0)) }$；而 sparseargmax 映射到整个概率单纯形 $triangle.stroked.t^M$，包括稀疏概率向量。逐元素应用的 sigmoid 返回超立方体 $\[ 0 \, 1 \]^M$ 中的向量，其顶点是 ${ 0 \, 1 }^M$ 中的 $2^M$ 个向量。]]
] <neural_net:fig:simplex>

== 归一化层
<neural_nets:sec:normalization>
神经网络中的中间状态（例如激活值）往往可能取到范围很广的不同数值，这可能使梯度下降难以收敛。为了解决这一问题，我们可以在网络中合适的位置引入归一化层。本节介绍最常用的两种：批归一化与层归一化。

=== 批归一化
<批归一化>
假设我们给定一批中间变量（例如激活值或状态） $bold(s)_1 \, dots.h \, bold(s)_B in bb(R)^D$， 其中 $bold(s)_i colon.eq \( s_(i \, 1) \, dots.h \, s_(i \, D) \)$， 它们是通过对从训练集中抽取的 $B$ 个样本施加某个函数得到的（为清晰起见，我们省略对层索引 $k$ 的依赖）。 在批归一化 @ioffe2015batch 中， 我们通过跨批次样本计算#strong[标准分数]（又称 #strong[z-score]） 来对数值进行归一化， $ mu_j & colon.eq 1 / B sum_(i = 1)^B s_(i \, j) quad forall j in \[ D \]\
sigma_j^2 & colon.eq 1 / B sum_(i = 1)^B \( s_(i \, j) - mu_j \)^2 quad forall j in \[ D \]\
hat(s)_(i \, j) & colon.eq frac(s_(i \, j) - mu_j, sigma_j) quad i in \[ B \] \, j in \[ D \] . $ 这里，均值 $mu_j$ 和标准差 $sigma_j$ 是对批次中样本 $i in \[ B \]$ 的每个特征 $j in \[ D \]$ 计算的。 在实践中，我们通常在 $sigma_j$ 上加一个小值 $epsilon > 0$， 以避免除以零或数值不稳定。 此外，我们通常将数值重新缩放为 $ tilde(s)_(i \, j) colon.eq beta_j + gamma_j hat(s)_(i \, j) quad i in \[ B \] \, j in \[ D \] \, $ 其中均值 $bold(beta) colon.eq \( beta_1 \, dots.h \, beta_D \)$ 和标准差 $bold(gamma) colon.eq \( gamma_1 \, dots.h \, gamma_D \)$ 是可学习的参数。

批归一化的一个问题在于，均值 $mu_j$ 和标准差 $sigma_j$ 在推断时无法计算，因为此时没有训练批次的概念（单个样本会导致方差为 $0$）。 为解决这一问题，我们可以在训练过程中估计整个训练集上的均值 $hat(mu)_j$ 和标准差 $hat(sigma)_j$， 通常使用#strong[滑动平均]。 因此，一个实用的批归一化实现需要维护 $D$ 个均值和标准差统计量， 以便在推断时使用。

=== 层归一化
<neural_nets:sec:layer_norm>
作为一种替代方案，在层归一化 @ba2016layer 中， 我们改为通过跨特征求和来标准化数值， $ mu_i & colon.eq 1 / D sum_(j = 1)^D s_(i \, j) quad forall i in \[ B \]\
sigma_i^2 & colon.eq 1 / D sum_(j = 1)^D \( s_(i \, j) - mu_i \)^2 quad forall i in \[ B \]\
hat(s)_(i \, j) & colon.eq frac(s_(i \, j) - mu_i, sigma_i) quad i in \[ B \] \, j in \[ D \] . $ 这一次，均值 $mu_i$ 和标准差 $sigma_i$ 是对每个样本 $i in \[ B \]$ 跨特征 $j in \[ D \]$ 计算的 （与之前一样，我们通常在 $sigma_i$ 上加一个小值 $epsilon$）。 与批归一化类似，我们通常将数值重新缩放为 $ tilde(s)_(i \, j) colon.eq beta_j + gamma_j hat(s)_(i \, j) quad i in \[ B \] \, j in \[ D \] \, $ 其中均值 $bold(beta) colon.eq \( beta_1 \, dots.h \, beta_D \)$ 和标准差 $bold(gamma) colon.eq \( gamma_1 \, dots.h \, gamma_D \)$ 是可学习的参数。 与批归一化相比，层归一化的一个关键优势是它在推断时是良定义的， 因为它是逐样本应用的，不依赖于训练批次的概念。 因此，我们可以将层归一化视为一个函数，它对任意 $bold(s)_i in bb(R)^D$（无论其是否属于某个批次）都关联 $ tilde(bold(s)_i) colon.eq upright(L a y e r N o r m) \( bold(s)_i \) . $

== 残差神经网络
<neural_nets:sec:residual>
我们现在讨论另一种前馈网络参数化：残差神经网络。考虑一个具有 $K + 1$ 层 $f_1$、$dots.h$、 $f_K$、$f_(K + 1)$ 的前馈网络。显然，只要 $f_(K + 1)$ 能够精确表示恒等函数， 该前馈网络所能表达的函数集合就应当是 $f_1$、$dots.h$、$f_K$ 所能表达函数的超集。 换言之，深度在理论上不应损害前馈网络的表达能力。遗憾的是，每个 $f_k$ 都能精确表示恒等函数这一假设在实践中可能不成立。 这意味着更深的网络有时会比浅层网络更难训练，使得准确率随深度增加而饱和或下降。

残差神经网络 @he_2016 的关键思想 是设计被称为#strong[残差块]的层 $f_k$， 使其更容易表示恒等函数。形式上，残差块具有如下形式 $ bold(s)_k = f_k \( bold(s)_(k - 1) \, bold(w)_k \) colon.eq bold(s)_(k - 1) + h_k \( bold(s)_(k - 1) \, bold(w)_k \) . $ 函数 $h_k$ 被称为#strong[残差]，因为它建模的是差值 $bold(s)_k - bold(s)_(k - 1)$。与 $bold(s)_(k - 1)$ 的相加通常被称为 #strong[跳跃连接]。只要容易调整 $bold(w)_k$ 使得 $h_k \( bold(s)_(k - 1) \, bold(w)_k \) = upright(bold(0))$，$f_k$ 就可以自由地成为恒等函数。 例如，如果我们使用 $ h_k \( bold(s)_(k - 1) \, bold(w)_k \) colon.eq bold(C)_k a_k \( bold(W)_k bold(s)_(k - 1) + bold(b)_k \) + bold(d)_k \, $ 其中 $bold(w)_k colon.eq \( bold(W)_k \, bold(b)_k \, bold(C)_k \, bold(d)_k \)$， 那么只需将 $bold(C)_k$ 和 $bold(d)_k$ 设为零矩阵和零向量即可。众所周知，残差块可以缓解所谓的梯度消失问题。

许多论文和软件包还包含一个额外的激活函数，并将残差块定义为 $ bold(s)_k = f_k \( bold(s)_(k - 1) \, bold(w)_k \) colon.eq a_k \( bold(s)_(k - 1) + h_k \( bold(s)_(k - 1) \, bold(w)_k \) \) \, $ 其中 $a_k$ 通常选为 ReLU 激活。是否包含这个额外的激活函数本质上是一种建模选择。 在实践中，残差块还可能包含其他操作，例如批归一化和卷积层。

== 循环神经网络
<seq_net:sec:rnn>
循环神经网络（RNN）是一类作用于向量序列的神经网络，序列可以作为输入、输出或两者兼有。 它们的实际参数化取决于具体设置，但核心思想是维护一个#strong[状态向量]， 该状态向量由一个使用跨步骤#strong[共享参数]的递归函数逐步更新。 展开这一递归会定义一个有效的计算图，正如我们将在 #link(<chap:auto_diff>)[第 8 章] 中看到的那样。我们区分以下几种设置，如 #link(<neural_nets:fig:rnns>)[图 4.7] 所示：

- 向量到序列（一对多）： \
  $f^d : bb(R)^D times bb(R)^P arrow.r bb(R)^(L times M)$

- 序列到向量（多对一）： \
  $f^e : bb(R)^(L times D) times bb(R)^P arrow.r bb(R)^M$

- 序列到序列（多对多，对齐）： \
  $f^a : bb(R)^(L times D) times bb(R)^P arrow.r bb(R)^(L times M)$

- 序列到序列（多对多，不对齐）： \
  $f^u : bb(R)^(L times D) times bb(R)^P arrow.r bb(R)^(L' times M)$

其中 $L$ 表示长度。 注意，为记号方便起见，我们对每种设置使用相同数量的参数 $P$，但这当然并非必须。 在本节中， 我们使用记号 $bold(p)_(1 : L) colon.eq \( bold(p)_1 \, dots.h \, bold(p)_L \)$ 表示由 $L$ 个向量组成的序列。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#grid(columns: 2, align: center, column-gutter: 1em, row-gutter: 0.8em, [#align(center)[#image("/images/neural_nets/fig/one_to_many.pdf", width: 100%)]
#align(center)[#text(size: 9pt)[(a) 一对多（解码器）]] <neural_nets:fig:one_to_many>], [#align(center)[#image("/images/neural_nets/fig/many_to_one.pdf", width: 100%)]
#align(center)[#text(size: 9pt)[(b) 多对一（编码器）]] <neural_nets:fig:many_to_one>], [#align(center)[#image("/images/neural_nets/fig/seq_to_seq.pdf", width: 100%)]
#align(center)[#text(size: 9pt)[(c) 对齐的序列到序列]] <neural_nets:fig:seq_to_seq_aligned>], [#align(center)[#image("/images/neural_nets/fig/enco_deco.pdf", width: 100%)]
#align(center)[#text(size: 9pt)[(d) 不对齐的序列到序列]] <neural_nets:fig:seq_to_seq_unaligned>])
#v(0.45em)
#align(center)[#text(size: 10pt)[*图 4.7* #h(0.4em) 循环神经网络架构]]
] <neural_nets:fig:rnns>

=== 向量到序列
<向量到序列>
在这种设定下，我们定义一个#strong[解码器]（decoder）函数 $bold(p)_(1 : L) = f^d \( bold(x) \, bold(w) \)$，它将一个#strong[输入向量] $bold(x) in bb(R)^D$ 和参数 $bold(w) in bb(R)^P$ 映射到一个 #strong[输出序列] $bold(p)_(1 : L) in bb(R)^(L times M)$。 例如，这对于图像描述生成很有用，其中句子（词嵌入的序列）由图像（像素向量）生成。形式上，我们可以通过如下递归定义 $bold(p)_(1 : L) colon.eq f^d \( bold(x) \, bold(w) \)$： $ bold(z)_l & colon.eq g \( bold(x) \, bold(z)_(l - 1) \, bold(w)_g \) quad l in \[ L \]\
bold(p)_l & colon.eq h \( bold(z)_l \, bold(w)_h \) quad l in \[ L \] . $ 其中 $bold(w) colon.eq \( bold(w)_g \, bold(w)_h \, bold(z)_0 \)$。$g$ 的目标是根据输入 $bold(x)$ 和上一步的解码器状态 $bold(z)_(l - 1)$ 来更新当前的#strong[解码器状态] $bold(z)_l$。 $h$ 的目标是根据当前解码器状态 $bold(z)_l$ 生成输出 $bold(p)_l$。重要的是，$g$ 和 $h$ 的参数是 #strong[在各步之间共享的]。通常，$g$ 和 $h$ 用单隐层 MLP 来参数化。注意 $g$ 有多个输入；我们将在 #link(<neural_nets:sec:mlp>)[第 4.3 节] 中讨论如何处理这类情形。

=== 序列到向量
<序列到向量>
在这种设定下，我们定义一个#strong[编码器]（encoder）函数 $bold(p) = f^e \( bold(x)_(1 : L) \, bold(w) \)$，它将一个#strong[输入序列] $bold(x)_(1 : L) in bb(R)^(L times D)$ 和参数 $bold(w) in bb(R)^P$ 映射到一个#strong[输出向量] $bold(p) in bb(R)^M$。 例如，这对于序列分类很有用， 比如情感分析。形式上，我们可以用如下递归定义 $bold(p) colon.eq f^e \( bold(x)_(1 : L) \, bold(w) \)$： $ bold(s)_l & colon.eq gamma \( bold(x)_l \, bold(s)_(l - 1) \, bold(w)_gamma \) quad l in \[ L \]\
bold(p) & = upright(p o o l i n g) \( bold(s)_(1 : L) \) $ 其中 $bold(w) colon.eq \( bold(w)_gamma \, bold(s)_0 \)$。$gamma$ 的目标与 $g$ 类似， 区别在于它更新的是#strong[编码器状态]， 并且不把之前的预测作为输入。 #strong[池化]（pooling）函数通常没有参数。 它的目标是把一个序列约减为一个向量。 例子包括使用最后一个状态、各状态的平均值以及各状态的逐坐标最大值。

=== 序列到序列（对齐）
<序列到序列对齐>
在这种设定下，我们定义一个函数 $bold(p)_(1 : L) = f^a \( bold(x)_(1 : L) \, bold(w) \)$，它将一个 #strong[输入序列] $bold(x)_(1 : L) in bb(R)^(L times D)$ 和参数 $bold(w) in bb(R)^P$ 映射到一个#strong[输出序列] $bold(p)_(1 : L) in bb(R)^(L times M)$， 我们假设二者#strong[长度相同]。 一个应用示例是词性标注，其目标是为每个词 $bold(x)_l$ 分配一个词性（名词、动词、形容词等）。 形式上，我们可以把 $bold(p)_(1 : L) = f^a \( bold(x)_(1 : L) \, bold(w) \)$ 定义为 $ bold(s)_l & colon.eq gamma \( bold(x)_l \, bold(s)_(l - 1) \, bold(w)_gamma \) quad l in \[ L \]\
bold(p)_l & = h \( bold(s)_l \, bold(w)_h \) quad l in \[ L \]\
 $ 其中 $bold(w) colon.eq \( bold(w)_gamma \, bold(w)_h \, bold(s)_0 \)$。函数 $gamma$ 和 $h$ 与之前类似。

=== 序列到序列（不对齐）
<序列到序列不对齐>
在这种设定下，我们定义一个函数 $bold(p)_(1 : L') = f^u \( bold(x)_(1 : L) \, bold(w) \)$， 它将一个#strong[输入序列] $bold(x)_(1 : L) in bb(R)^(L times D)$ 和参数 $bold(w) in bb(R)^P$ 映射到一个输出序列 $bold(p)_(1 : L') in bb(R)^(L' times M)$，后者可能具有 #strong[不同的长度]。 一个应用示例是机器翻译，其中源语言和目标语言的句子不一定具有相同的 长度。通常， $bold(p)_(1 : L') = f^u \( bold(x)_(1 : L) \, bold(w) \)$ 被定义为以下两个步骤 $ bold(c) & colon.eq f^e \( bold(x)_(1 : L) \, bold(w)_e \)\
bold(p)_(1 : L') & colon.eq f^d \( bold(c) \, bold(w)_d \) $ 其中 $bold(w) colon.eq \( bold(w)_e \, bold(w)_d \)$，并且我们复用了之前定义的 编码器 $f^e$ 和解码器 $f^d$。 把两个步骤合在一起，我们得到 $ bold(s)_l & colon.eq gamma \( bold(x)_l \, bold(s)_(l - 1) \, bold(w)_gamma \) quad l in \[ L \]\
bold(c) & = upright(p o o l i n g) \( bold(s)_(1 : L) \)\
bold(z)_l & colon.eq g \( bold(c) \, bold(p)_(l - 1) \, bold(z)_(l - 1) \, bold(w)_g \) quad l in \[ L' \]\
bold(p)_l & colon.eq h \( bold(z)_l \, bold(w)_h \) quad l in \[ L' \] . $

这一架构被恰当地命名为#strong[编码器-解码器]（encoder-decoder）架构。注意 我们把目标序列的长度记为 $L'$。然而，在实践中， 目标长度可能依赖于输入，并且往往事先未知。 为了解决这个问题，词表（在我们的记号中大小为 $D$）通常会增补一个"序列结束"（EOS）词元，以便在 推断时知道何时停止生成输出序列。然而，这种编码器-解码器架构的一个 缺点是，关于输入序列的所有信息都包含在#strong[上下文 向量] $bold(c)$ 中， 因此它可能成为一个#strong[瓶颈]。

== Transformer 架构
<neural_nets:sec:transformers>
Transformer @vaswani2017attention 是深度学习近年来最成功的进展之一。在本节中，我们将逐个组件地介绍 Transformer。

=== 注意力
<注意力>
注意力层的目标是把一个输入序列 $bold(v)_1 \, dots.h \, bold(v)_L in bb(R)^(D_v)$ 映射到一个输出序列 $bold(u)_1 \, dots.h \, bold(u)_L in bb(R)^(D_v)$， 二者维数相同。 一个自然的想法是用输入元素的线性组合来定义每个输出元素 $bold(u)_i$： $ bold(u)_i colon.eq sum_(j = 1)^L a_(i \, j) bold(v)_j in bb(R)^(D_v) . $ 我们通常使用凸组合： 我们假设组合权重满足 $bold(a)_i colon.eq \( a_(i \, 1) \, dots.h \, a_(i \, L) \) in triangle.stroked.t^L$。 这保证了增大某个系数 $a_(i \, j)$ 必然以减小另一个系数 $a_(i \, j')$（$j eq.not j'$）为代价。 我们把 $bold(v)_1 \, dots.h \, bold(v)_L$ 和 $bold(u)_1 \, dots.h \, bold(u)_L$ 视为行向量并依次堆叠，构成矩阵 $bold(V) in bb(R)^(L times D_v)$ 和 $bold(U) in bb(R)^(L times D_v)$。 我们同样把元素 $a_(i \, j)$ 汇集起来构成#strong[注意力矩阵] $bold(A) in triangle.stroked.t^(L times L)$， 其中 $triangle.stroked.t^(L times L)$ 表示行随机的 $L times L$ 矩阵的集合。 于是，我们可以把注意力简洁地重写为 $ bold(U) = bold(A) bold(V) in bb(R)^(L times D_v) . $ 按照 #link(<ds:dict>)[第 6.2 节]， 我们可以把注意力看作一种#strong[软字典查询]。 从这个视角来看， 矩阵 $bold(V) in bb(R)^(L times D_v)$ 扮演字典的值（value）的角色， 而注意力矩阵可以定义为 $ bold(A) colon.eq upright(s o f t a r g m a x) \( bold(Q) bold(K)^top \) in triangle.stroked.t^(L times L) \, $ 其中 $bold(Q) in bb(R)^(L times D_k)$ 和 $bold(K) in bb(R)^(L times D_k)$ 分别扮演 查询（query）和字典键（key）的角色。 直观上，$bold(Q) bold(K)^top in bb(R)^(L times L)$ 可以看作一个相似度矩阵， 包含查询与字典键之间的相似度。 把所有内容合在一起，我们可以把注意力定义为 $ upright(A t t e n t i o n) \( bold(Q) \, bold(K) \, bold(V) \) colon.eq upright(s o f t a r g m a x) (bold(Q) bold(K)^top) bold(V) in bb(R)^(L times D_v) . $ 在#strong[掩码注意力]（masked attention）中，我们额外引入一个掩码 $bold(M) in bb(R)^(L times L)$： $ upright(A t t e n t i o n) \( bold(Q) \, bold(K) \, bold(V) \; bold(M) \) colon.eq upright(s o f t a r g m a x) (\( bold(Q) bold(K)^top \) compose bold(M)) bold(V) in bb(R)^(L times D_v) \, $ 其中 $compose$ 表示 Hadamard 积（逐元素乘法）。 通过把相应的掩码元素 $m_(i \, j)$ 设为 $- oo$， 掩码可以用来强制某些注意力权重 $a_(i \, j)$ 为零。 例如，在仅解码器架构中 （#link(<neural_nets:sec:decoder_only_transformer>)[第 4.8.8 小节]），掩码将有助于为自回归模型定义 #strong[因果注意力]（causal attention）。

#thmbox("注", "4.3")[
#strong[缩放注意力]#h(0.5em) 实际实现中常使用#strong[缩放注意力]（scaled attention），即在 soft-argmax 内使用因子 $1 / sqrt(D_k)$，以降低方差 @vaswani2017attention[Footnote 4]。 为清晰起见，我们省略这一细节。
]
=== 自注意力
<自注意力>
假设我们给定一个特征向量序列 $bold(x)_1 \, dots.h \, bold(x)_L in bb(R)^D$， 将其收集为矩阵 $bold(X) in bb(R)^(L times D)$。 为了定义注意力权重 $a_(i \, j)$， 一个自然的想法是考虑 $bold(x)_i$ 与 $bold(x)_j$ 之间的相似性，即 用内积 $chevron.l bold(x)_i \, bold(x)_j chevron.r$ 来度量。 为了确保 $bold(a)_i colon.eq \( a_(i \, 1) \, dots.h \, a_(i \, L) \) in triangle.stroked.t^L$， 我们可以定义 $ a_(i \, j) colon.eq frac(exp \( chevron.l bold(x)_i \, bold(x)_j chevron.r \), sum_(j' = 1)^L exp \( chevron.l bold(x)_i \, bold(x)_(j') chevron.r \)) in \( 0 \, 1 \) . $ 用矩阵记号，这可以写成 $ bold(A) colon.eq upright(s o f t a r g m a x) \( bold(X) bold(X)^top \) in triangle.stroked.t^(L times L) \, $ 其中 $upright(s o f t a r g m a x)$ 按行的方式应用。 矩阵 $bold(X) bold(X)^top in bb(R)^(L times L)$ 是与行向量 $bold(x)_1 \, dots.h \, bold(x)_L$ 相关联的#strong[Gram 矩阵]。 按照上一节的记号，这相当于使用 $upright(A t t e n t i o n) \( bold(Q) \, bold(K) \, bold(V) \)$，其中 $bold(Q) = bold(K) = bold(V) = bold(X)$。换言之， 序列中的各个元素相互"关注"。 这被称为#strong[自注意力]（self-attention）。

到目前为止，我们描述的公式是无参数的。 为了赋予自注意力层更强的表达能力， #cite(<vaswani2017attention>, form: "prose") 提出改为通过将 $bold(X)$ 投影来定义 $bold(Q)$、$bold(K)$ 和 $bold(V)$： $ bold(Q) & colon.eq bold(X) bold(W)^Q in bb(R)^(L times D_k)\
bold(K) & colon.eq bold(X) bold(W)^K in bb(R)^(L times D_k)\
bold(V) & colon.eq bold(X) bold(W)^V in bb(R)^(L times D_v) \, $ 其中使用了可学习的权重矩阵 $ bold(W)^Q & in bb(R)^(D times D_k)\
bold(W)^K & in bb(R)^(D times D_k)\
bold(W)^V & in bb(R)^(D times D_v) . $ 重要的是，权重矩阵的大小与序列的长度 $L$ 无关。这使得自注意力能够处理任意长度的序列。

=== 多头注意力
<neural_net:sec:multi_head_attention>
为了能够捕捉多种注意力模式， #cite(<vaswani2017attention>, form: "prose") 发现定义 $H$ 个注意力头是有益的： $ bold(Y)_i colon.eq upright(A t t e n t i o n) \( bold(Q)_i \, bold(K)_i \, bold(V)_i \; bold(M) \) in bb(R)^(L times D_v) \, $ 其中 $ bold(Q)_i & colon.eq bold(X) bold(W)_i^Q in bb(R)^(L times D_k)\
bold(K)_i & colon.eq bold(X) bold(W)_i^K in bb(R)^(L times D_k)\
bold(V)_i & colon.eq bold(X) bold(W)_i^V in bb(R)^(L times D_v) \, $ 使用了可学习的权重矩阵 $ bold(W)_i^Q & in bb(R)^(D times D_k)\
bold(W)_i^K & in bb(R)^(D times D_k)\
bold(W)_i^V & in bb(R)^(D times D_v) . $ 我们把这 $H$ 个注意力头的拼接记为 $ upright(C o n c a t) \( bold(Y)_1 \, dots.h \, bold(Y)_H \) in bb(R)^(L times H D_v) . $ #cite(<vaswani2017attention>, form: "prose") 随后将多头注意力定义为 $ upright(M u l t i h e a d A t t e n t i o n) \( bold(X) \; bold(M) \) & colon.eq upright(C o n c a t) \( bold(Y)_1 \, dots.h \, bold(Y)_H \) bold(W)^O\
 & = sum_(i = 1)^H upright(A t t e n t i o n) \( bold(X) bold(W)_i^Q \, bold(X) bold(W)_i^K \, bold(X) bold(W)_i^V \) bold(W)_i^O\
 & in bb(R)^(L times D) $ 其中 $bold(W)^O in bb(R)^(H D_v times D)$ 是一个可学习的矩阵。 我们在 #link(<net:algo:multihead_attention>)[算法 4.2] 中总结该过程。 为了清晰起见，我们使用了 for 循环；面向 GPU 的实现则应基于单次矩阵乘法。

#block(breakable: false, width: 100%, stroke: (bottom: 0.6pt + rgb("#888")), inset: (x: 0.4em, y: 0.6em), above: 1.0em, below: 1.1em)[
#grid(columns: (1.8em, 1fr), column-gutter: 0.7em, row-gutter: 0.42em,
    [], [*算法 4.2* #h(0.8em) 具有 $H$ 个注意力头的多头注意力],
    grid.hline(stroke: 0.4pt + rgb("#aaa")),
    [], [#pad(left: 0.0em)[#strong[输入：] $bold(X) in bb(R)^(L times D)$， 可选掩码 $bold(M) in bb(R)^(L times L)$]],
    [], [#pad(left: 0.0em)[#strong[参数：] ${ bold(W)_i^Q }_(i = 1)^H$、${ bold(W)_i^K }_(i = 1)^H$、 ${ bold(W)_i^V }_(i = 1)^H$、$bold(W)^O$]],
    [1], [#pad(left: 0.0em)[*对于* $i colon.eq 1 \, dots.h \, H$ *执行：*]],
    [2], [#pad(left: 1.25em)[$bold(Q)_i colon.eq bold(X) bold(W)_i^Q in bb(R)^(L times D_k)$]],
    [3], [#pad(left: 1.25em)[$bold(K)_i colon.eq bold(X) bold(W)_i^K in bb(R)^(L times D_k)$]],
    [4], [#pad(left: 1.25em)[$bold(V)_i colon.eq bold(X) bold(W)_i^V in bb(R)^(L times D_v)$]],
    [5], [#pad(left: 1.25em)[$bold(Y)_i colon.eq upright(A t t e n t i o n) \( bold(Q)_i \, bold(K)_i \, bold(V)_i \; bold(M) \) in bb(R)^(L times D_v)$]],
    [6], [#pad(left: 0.0em)[$bold(Y) colon.eq upright(C o n c a t) \( bold(Y)_1 \, dots.h \, bold(Y)_H \) bold(W)^O$]],
    [], [#pad(left: 0.0em)[#strong[输出：] $upright(M u l t i h e a d A t t e n t i o n) \( bold(X) \; bold(M) \) colon.eq bold(Y) in bb(R)^(L times D)$]],
)
] <net:algo:multihead_attention>

=== Transformer 架构 层
<transformer-层>
为了提高训练效率， 我们可以引入残差连接和第一个层归一化 （#link(<neural_nets:sec:layer_norm>)[第 4.5.2 小节]）， 定义 $ bold(Z) colon.eq upright(L a y e r N o r m)_1 \( upright(M u l t i h e a d A t t e n t i o n) \( bold(X) \; bold(M) \) + bold(X) \) in bb(R)^(L times D) . $ 为了提高表达能力，Transformer 层进一步使用一个 MLP 和第二个层归一化： $ bold(X) arrow.l upright(L a y e r N o r m)_2 \( upright(M L P) \( bold(Z) \) + bold(Z) \) in bb(R)^(L times D) . $ $upright(L a y e r N o r m)$ 中的下标用于强调这两个层各自使用自己的参数。此外，归一化是按元素（按词元）的方式应用的。 MLP 块通常使用单个隐藏层和一个激活函数 $sigma$，例如 GELU（高斯误差线性单元）； 见 #link(<net:algo:mlp_transformer>)[算法 4.3]。由于使用了残差连接， MLP 块的输入和输出维数必须相同。

#block(breakable: false, width: 100%, stroke: (bottom: 0.6pt + rgb("#888")), inset: (x: 0.4em, y: 0.6em), above: 1.0em, below: 1.1em)[
#grid(columns: (1.8em, 1fr), column-gutter: 0.7em, row-gutter: 0.42em,
    [], [*算法 4.3* #h(0.8em) Transformer 的 MLP 块],
    grid.hline(stroke: 0.4pt + rgb("#aaa")),
    [], [#pad(left: 0.0em)[#strong[输入：] $bold(Z) in bb(R)^(L times D)$]],
    [], [#pad(left: 0.0em)[#strong[参数：] $bold(W)_1 in bb(R)^(D times D_1) \, bold(W)_2 in bb(R)^(D_1 times D)$]],
    [1], [#pad(left: 0.0em)[$bold(Z) arrow.l bold(Z) bold(W)_1 in bb(R)^(L times D_1)$]],
    [2], [#pad(left: 0.0em)[$bold(Z) arrow.l sigma \( bold(Z) \) in bb(R)^(L times D_1)$]],
    [3], [#pad(left: 0.0em)[$bold(Z) arrow.l bold(Z) bold(W)_2 in bb(R)^(L times D)$]],
    [], [#pad(left: 0.0em)[#strong[输出：] $bold(Z) in bb(R)^(L times D)$]],
)
] <net:algo:mlp_transformer>

#thmbox("注", "4.4")[
#strong[后归一化与前归一化]#h(0.5em) 我们对 Transformer 层的描述遵循原始表述 @vaswani2017attention，它使用后归一化。一些 实现则采用前归一化，即 $ bold(Z) & colon.eq upright(M u l t i h e a d A t t e n t i o n) \( upright(L a y e r N o r m)_1 \( bold(X) \) \; bold(M) \) + bold(X) in bb(R)^(L times D)\
bold(X) & arrow.l upright(M L P) \( upright(L a y e r N o r m)_2 \( bold(Z) \) \) + bold(Z) in bb(R)^(L times D) . $
]
=== Transformer 架构 块
<neural_net:sec:transformer_block>
一个 Transformer 层可以迭代 $K$ 次（每次使用不同的参数），从而定义一个深度为 $K$ 的 Transformer 块。 将参数的依赖关系隐式保留， 我们可以把一个带有可选掩码 $bold(M) in bb(R)^(L times L)$ 的 Transformer 看作一个函数 $ bold(X) mapsto upright(T r a n s f o r m e r) \( bold(X) \; bold(M) \) = upright(T r a n s f o r m e r) \( bold(x)_1 \, dots.h \, bold(x)_L \; bold(M) \) $ 它从 $bb(R)^(L times D)$ 映射到 $bb(R)^(L times D)$。 Transformer 接收一个序列 $bold(X) in bb(R)^(L times D)$，并利用序列元素之间的相互依赖关系来产生该序列的表示。 我们在 #link(<net:algo:transformer>)[算法 4.4] 中总结该过程。 $upright(M u l t i h e a d A t t e n t i o n)$、$upright(L a y e r N o r m)$ 和 $upright(M L P)$ 块用 $k$ 加以索引，以强调它们的参数在每次迭代中各不相同。

#heading(level: 4, numbering: none)[参数量与计算复杂度]
<参数量与计算复杂度>
Transformer 层可以看作一个从 $bb(R)^(L times D)$ 到 $bb(R)^(L times D)$ 的函数。 为了提供相同的函数签名， 一个标准的多层感知机将需要 $O \( L^2 D^2 \)$ 个参数，且前向传播的时间复杂度同样为 $O \( L^2 D^2 \)$。相比之下，一个 Transformer 层只有 $O \( D^2 \)$ 个参数。自注意力的复杂度为 $O \( L^2 D \)$，而最后的 MLP 层的复杂度为 $O \( L D^2 \)$。

#block(breakable: false, width: 100%, stroke: (bottom: 0.6pt + rgb("#888")), inset: (x: 0.4em, y: 0.6em), above: 1.0em, below: 1.1em)[
#grid(columns: (1.8em, 1fr), column-gutter: 0.7em, row-gutter: 0.42em,
    [], [*算法 4.4* #h(0.8em) 深度为 $K$ 的 Transformer 块],
    grid.hline(stroke: 0.4pt + rgb("#aaa")),
    [], [#pad(left: 0.0em)[#strong[输入：] $bold(X) in bb(R)^(L times D)$， 可选的掩码 $bold(M) in bb(R)^(L times L)$]],
    [], [#pad(left: 0.0em)[#strong[参数：] 多头注意力参数、MLP 参数以及 层归一化参数（每个深度 $k$ 使用不同的参数）]],
    [1], [#pad(left: 0.0em)[*对于* $k colon.eq 1 \, dots.h \, K$ *执行：*]],
    [2], [#pad(left: 1.25em)[$bold(Y) colon.eq upright(M u l t i h e a d A t t e n t i o n)_k \( bold(X) \; bold(M) \) in bb(R)^(L times D)$]],
    [3], [#pad(left: 1.25em)[$bold(Z) colon.eq upright(L a y e r N o r m)_(k \, 1) \( bold(Y) + bold(X) \) in bb(R)^(L times D)$ #h(0.8em) #text(size: 9pt)[▷ 残差连接]]],
    [4], [#pad(left: 1.25em)[$bold(X) arrow.l upright(L a y e r N o r m)_(k \, 2) \( upright(M L P)_k \( bold(Z) \) + bold(Z) \) in bb(R)^(L times D)$ #h(0.8em) #text(size: 9pt)[▷ MLP 层]]],
    [], [#pad(left: 0.0em)[#strong[输出：] $bold(X) in bb(R)^(L times D)$]],
)
] <net:algo:transformer>

=== 词元编码
<neural_nets:sec:input_encoding>
文本可以表示为#strong[离散]符号的序列 $x_1 \, dots.h \, x_L$，这些符号通常称为词元。这里，每个词元 $x_i in \[ M \]$，其中 $M$ 是词表大小，可以对应于词、子词，甚至单个字符，具体取决于分词过程。 为了得到#strong[连续]向量序列 $bold(x)_1 \, dots.h \, bold(x)_L$， 其中 $bold(x)_i in bb(R)^D$， 通常的做法是使用一个#strong[嵌入层]。该层利用线性投影将 $x_i in \[ M \]$ 变换为 $bold(x)_i in bb(R)^D$： $ bold(x)_i colon.eq bold(W)^E bold(e)_(x_i) \, $ 其中 $bold(e)_j in bb(R)^M$ 是 $j in \[ M \]$ 的独热编码，$bold(W)^E in bb(R)^(D times M)$ 是可学习的嵌入矩阵。列 $bold(W)_(: \, j)^E in bb(R)^D$ 可以被解释为词元 $j in \[ V \]$ 的连续表示。 通常，词表中会包含特殊词元，例如"BOS" （序列开始）、"EOS"（序列结束）和"PAD"（填充词元， 用于保证序列长度为 $L$）。

=== 位置编码
<neural_net:sec:positional_encoding>
由于其参数化方式，Transformer 对于置换是#strong[等变的]：先置换输入序列再应用 Transformer，等价于先应用 Transformer 再置换输出序列。形式化地，对于任意大小为 $L times L$ 的置换矩阵 $cal(P)$ 以及被视为矩阵 $bold(X)$ 的输入序列 $bold(x)_1 \, dots.h \, bold(x)_L$， 我们有 $ upright(T r a n s f o r m e r) \( cal(P) bold(X) \) = cal(P) upright(T r a n s f o r m e r) \( bold(X) \) . $ 这意味着 Transformer 将有序序列视为一个#strong[多重集] （集合概念的一种推广，允许元素出现多次）。 为了在 Transformer 中利用顺序信息，可以采用多种方法 @dufter2022position：添加位置编码（绝对位置编码或相对位置编码）、修改注意力矩阵，以及用 RNN 对输入序列进行预处理。为了添加位置编码，通常的做法是将表示位置 $i in \[ L \]$ 的向量 $bold(p)_i in bb(R)^D$ 加到对应的元素 $bold(x)_i in bb(R)^D$ 上： $ bold(x)_i arrow.l bold(x)_i + bold(p)_i . $ 理想的位置编码应当适用于任意序列长度。

#heading(level: 4, numbering: none)[可学习的位置编码]
<可学习的位置编码>
与词元编码类似，定义位置编码的一种简单方式是使用嵌入层。 每个位置 $i in \[ L \]$ 通过 $ bold(p)_i colon.eq bold(W)^P bold(e)_i $ 被变换为位置向量 $bold(p)_i in bb(R)^D$， 其中 $bold(e)_i in bb(R)^L$ 是 $i in \[ L \]$ 的独热编码， $bold(W)^P in bb(R)^(D times L)$ 是可学习的嵌入矩阵。 列 $bold(W)_(: \, i)^P in bb(R)^D$ 可以被解释为位置 $i in \[ L \]$ 的连续表示。

#heading(level: 4, numbering: none)[正弦位置编码]
<正弦位置编码>
除了学习位置编码之外，我们还可以用启发式的方式定义它。例如， #cite(<vaswani2017attention>, form: "prose") 提出了#strong[正弦位置编码] $bold(p)_i colon.eq \( p_(i \, 1) \, dots.h \, bold(p)_(i \, D) \)$， 其定义为 $ p_(i \, j) colon.eq cases(delim: "{", sin \( omega_j dot.op i \) & upright(" if ") j upright(" 为偶数"), cos \( omega_(j - 1) dot.op i \) & upright(" if ") j upright(" 为奇数")) in \[ - 1 \, 1 \] \, $ 其中 $ omega_j colon.eq 1 / N^(j / D) = N^(- j / D) $ 而 $N$ 是一个常数，作者将其设为 $N colon.eq 10000$。 我们可以把这些值汇总为一个位置编码矩阵 $bold(P) in bb(R)^(L times D)$，如 #link(<neural_net:fig:positional_encoding_matrix>)[图 4.8] 所示。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/neural_nets/fig/positional_encoding_matrix.pdf", width: 172.0pt)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 4.8* #h(0.4em) 位置编码矩阵 $bold(P) in bb(R)^(L times D)$ 的热力图， 其中 $L = 100$、$D = 50$、$N = 30$。取值范围为 $\[ - 1 \, 1 \]$。]]
] <neural_net:fig:positional_encoding_matrix>

乍看之下，正弦位置编码似乎有些神秘。 为了获得一些直观理解，不妨将其与整数的离散 #strong[二进制编码]进行比较： $ 7 & arrow.l.r 111\
6 & arrow.l.r 110\
5 & arrow.l.r 101\
4 & arrow.l.r 100\
3 & arrow.l.r 011\
2 & arrow.l.r 010\
1 & arrow.l.r 001\
0 & arrow.l.r 000 . $ 可以看到，从右往左，比特在 $0$ 与 $1$ 之间的交替越来越频繁。 正弦位置编码实现了类似的行为，但它是连续的。 事实上，每个坐标 $j in \[ D \]$ 都对应一条正弦波（当 $j$ 为偶数时）或一条余弦波（当 $j$ 为奇数时）。 与 $j$ 相关联的波的#strong[波长]或#strong[周期]为 $frac(2 pi, omega_j)$，其#strong[频率]为 $frac(omega_j, 2 pi)$。由于 $omega_j$ 是 $j$ 的递减函数， 可以看到当 $j$ 较小时，波振荡得更加频繁。 这一行为如 #link(<neural_net:fig:positional_encoding_waves>)[图 4.9] 所示。

叠加正弦波和余弦波已被用于创建随机傅里叶特征 @rahimi2007random@sutherland2015error。 这些方法使用随机频率的波，而正弦位置编码则使用频率递增的波。因此，这些方法的主要区别在于我们选择波频率的方式。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/neural_nets/fig/waves.pdf", width: 172.0pt)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 4.9* #h(0.4em) 使用正弦位置编码时，每个坐标 $j in \[ D \]$ 都与一个正弦波或余弦波相关联。类比二进制编码中低位比特比高位比特更频繁地在 $0$ 和 $1$ 之间交替，当 $j$ 较小时，与 $j$ 关联的波振荡得更频繁。]]
] <neural_net:fig:positional_encoding_waves>

#heading(level: 4, numbering: none)[恢复相对位置信息]
<恢复相对位置信息>
正弦位置编码的一个重要性质是：对任意偏移量 $delta$，$bold(p)_(i + delta)$ 都可以表示为 $bold(p)_i$ 的线性函数 @vaswani2017attention@zhang2021dive。 因此，模型应当能够轻松学会按相对位置进行注意力计算。 事实上，利用角度和的三角恒等式 $ cos \( alpha + beta \) & = cos \( alpha \) cos \( beta \) - sin \( alpha \) sin \( beta \)\
sin \( alpha + beta \) & = sin \( alpha \) cos \( beta \) + cos \( alpha \) sin \( beta \) \, $ 对于偶数 $j$，我们有 $ vec(p_(i + delta \, j + 1), p_(i + delta \, j)) & = vec(cos \( omega_j \( i + delta \) \), sin \( omega_j \( i + delta \) \))\
 & = vec(cos \( omega_j dot.op i \) cos \( omega_j dot.op delta \) - sin \( omega_j dot.op i \) sin \( omega_j dot.op delta \), sin \( omega_j dot.op i \) cos \( omega_j dot.op delta \) + cos \( omega_j dot.op i \) sin \( omega_j dot.op delta \))\
 & = mat(delim: "(", cos \( omega_j dot.op delta \), - sin \( omega_j dot.op delta \); sin \( omega_j dot.op delta \), cos \( omega_j dot.op delta \)) vec(cos \( omega_j dot.op i \), sin \( omega_j dot.op i \))\
 & = mat(delim: "(", cos \( omega_j dot.op delta \), - sin \( omega_j dot.op delta \); sin \( omega_j dot.op delta \), cos \( omega_j dot.op delta \)) vec(p_(i \, j + 1), p_(i \, j)) $ 因此，$\( p_(i \, j + 1) \, p_(i \, j) \)$ 可以通过应用一个#strong[旋转矩阵]线性投影到 $\( p_(i + delta \, j + 1) \, p_(i + delta \, j) \)$。 这使得 Transformer 能够轻松学会按相对位置进行注意力计算。

#heading(level: 4, numbering: none)[旋转位置编码（RoPE）]
<旋转位置编码rope>
另一种在自注意力中考虑绝对位置信息的流行方法是 RoPE @su2024roformer， 即旋转位置编码（rotary positional encoding）。为简单起见，我们用单个注意力头和 $D_v = D_k = D$ 来简要说明这一思想。假设我们有一个已经用词元编码处理过的序列 $bold(x)_1 \, dots.h \, bold(x)_L in bb(R)^D$。 然后我们定义查询向量和键向量为 $ bold(q)_m & colon.eq bold(R)_D \( theta \, m \) bold(W)^Q bold(x)_m quad m in \[ L \]\
bold(k)_n & colon.eq bold(R)_D \( theta \, n \) bold(W)^K bold(x)_n quad n in \[ L \] \, $ 其中 $bold(R)_D \( theta \, m \) in bb(R)^(D times D)$ 是一个旋转矩阵。 其核心直觉是：我们以一个与位置 $m$ 成倍数关系的角度旋转这个 $D$ 维向量。 与可学习的位置编码和正弦位置编码不同， 权重矩阵 $bold(W)^Q$ 和 $bold(W)^K$ 是在应用 RoPE #strong[之前]应用的，而不是之后。

当 $D = 2$ 时，$bold(R)_D \( theta \, m \) = bold(R)_2 \( theta \, m \)$ 定义为旋转矩阵 $ bold(R)_2 \( theta \, m \) colon.eq mat(delim: "(", cos \( m theta \), - sin \( m theta \); sin \( m theta \), cos \( m theta \)) $ 其中 $theta in bb(R)$ 为某个角度，$m in \[ L \]$ 为位置。 利用欧拉公式 $ e^(i m theta) = cos \( m theta \) + i sin \( m theta \) \, $ 我们注意到，对于 $bold(v) = \( v_1 \, v_2 \) in bb(R)^2$ 与 $bold(v)' = \( v'_1 \, v'_2 \) in bb(R)^2$， $bold(v)' colon.eq bold(R)_2 \( theta \, m \) bold(v)$ 等价于：当 $z colon.eq v_1 + i v_2 in bb(C)$、$z' = v'_1 + i v'_2 in bb(C)$ 时，$z' colon.eq z e^(i m theta)$。 关于 RoPE 公式的详细推导，参见 #cite(<su2024roformer>, form: "prose")。

当 $D > 2$ 时，假设 $D$ 为偶数，$bold(R)_D \( theta \, m \)$ 定义为 $ bold(R)_D \( theta \, m \) colon.eq mat(delim: "(", bold(R)_2 \( theta_1 \, m \), , , ; #none, bold(R)_2 \( theta_2 \, m \), , ; #none, , dots.down, ; #none, , , bold(R)_2 \( theta_(D \/ 2) \, m \)) \, $ 其中 $theta_j colon.eq 10000^(- 2 \( j - 1 \) \/ D)$。 在实践中，我们从不把 $bold(R)_D \( theta \, m \)$ 显式构造为矩阵，因为它会非常稀疏，而是将其视为作用于任意向量 $bold(v) in bb(R)^D$ 的一个线性映射， $ bold(R)_D \( theta \, m \) bold(v) = vec(v_1, v_2, v_3, v_4, dots.v, v_(D - 1), v_D) times.o vec(cos \( m theta_1 \), cos \( m theta_1 \), cos \( m theta_2 \), cos \( m theta_2 \), dots.v, cos \( m theta_(D \/ 2) \), cos \( m theta_(D \/ 2) \)) + vec(- v_2, v_1, - v_4, v_3, dots.v, - v_D, v_(D - 1)) times.o vec(sin \( m theta_1 \), sin \( m theta_1 \), sin \( m theta_2 \), sin \( m theta_2 \), dots.v, sin \( m theta_(D \/ 2) \), sin \( m theta_(D \/ 2) \)) . $ 一旦计算出 $bold(Q)$ 和 $bold(K)$， 我们就可以照常使用 $upright(A t t e n t i o n) \( bold(Q) \, bold(K) \, bold(V) \; bold(M) \)$。 对于多头注意力，我们只需对每个注意力头应用同样的方法。

正如 #cite(<su2024roformer>, form: "prose") 所分析的，RoPE 满足若干有价值的性质。特别地，它对序列长度 $L$ 具有灵活性，并且尽管是一种绝对编码，它也能捕捉词元之间的相对距离。因此，它兼具绝对位置编码和相对位置编码两者的优点。

=== 仅解码器架构
<neural_nets:sec:decoder_only_transformer>
#heading(level: 4, numbering: none)[定义语言模型]
<定义语言模型>
Transformer 最初是为机器翻译构建编码器-解码器架构而开发的 @vaswani2017attention。然而，在语言建模的背景下，Transformer 现在通常用于仅解码器的#strong[自回归]架构。 假设我们给定一个离散符号序列 $x_1 \, dots.h \, x_L in \[ M \]$ （如果序列的元素少于 $L$ 个，我们可以使用填充符号）。 （无条件）语言模型的目标是构造一个产生联合概率的函数， $ \( x_1 \, dots.h \, x_L \) mapsto bb(P) \( X_1 = x_1 \, dots.h \, X_L = x_L \) . $ 利用概率的链式法则（#link(<gm:sec:chain_rule_proba>)[第 10.1 节]），不失一般性，我们可以写成 $ bb(P) (X_1 = x_1 \, dots.h \, X_L = x_L) = product_(k = 1)^L bb(P) \( X_k = x_k divides X_1 = x_1 \, dots.h \, X_(k - 1) = x_(k - 1) \) . $ 如果最大长度 $L$ 非常大，更实用的做法是只考虑大小为 $N$ 的上下文窗口， $ bb(P) (X_1 = x_1 \, dots.h \, X_L = x_L) colon.eq product_(k = 1)^L bb(P) \( X_k = x_k divides X_(k - N) = x_(k - N) \, dots.h \, X_(k - 1) = x_(k - 1) \) . $ 这相当于定义了一个#strong[高阶马尔可夫链] （#link(<gm:sec:higher_order_Markov_chain>)[第 10.4.3 小节]）。 采用这种方法，构建语言模型就归结为定义一个函数 $ \( x_(k - N) \, dots.h \, x_(k - 1) \, x_k \) mapsto bb(P) \( X_k = x_k divides X_(k - N) = x_(k - N) \, dots.h \, X_(k - 1) = x_(k - 1) \) . $ 假设离散符号序列 $x_1 \, dots.h \, x_L in \[ M \]$ 已经通过词元编码 （#link(<neural_nets:sec:input_encoding>)[第 4.8.6 小节]） 和位置编码 （#link(<neural_net:sec:positional_encoding>)[第 4.8.7 小节]） 被映射为连续向量序列 $bold(x)_1 \, dots.h \, bold(x)_L in bb(R)^D$。 使用因果 Transformer 块，我们可以得到当前上下文的一种表示， $ \( bold(x)_(k - N) \, dots.h \, bold(x)_(k - 1) \) arrow.l upright(T r a n s f o r m e r) \( bold(x)_(k - N) \, dots.h \, bold(x)_(k - 1) \; bold(M)_N \) . $ 为确保 Transformer 只依赖过去的词元来预测当前词元，掩码矩阵 $bold(M)_N$ 被设置为一个大小为 $N times N$ 的矩阵，其下部分元素设为 $1$，上部分元素设为 $- oo$。为了把它约化为 $bb(R)^M$ 中的 logits，我们通常取上下文的最后一个元素 $bold(x)_(k - 1) in bb(R)^D$ 并应用一个线性模型，得到 $ bold(theta)_k colon.eq bold(W)^D bold(x)_(k - 1) in bb(R)^M \, $ 其中 $bold(W)^D in bb(R)^(M times D)$ 是一个学习得到的"去嵌入"（disembedding）矩阵。 为了得到一个合法的概率分布，我们对 logits $bold(theta)_k$ 应用 soft-argmax， $ bold(pi)_k colon.eq upright(s o f t a r g m a x) \( bold(theta)_k \) in triangle.stroked.t^M . $ 最后，我们可以定义 $ bb(P) \( X_k = x_k divides X_(k - N) = x_(k - N) \, dots.h \, X_(k - 1) = x_(k - 1) \) colon.eq \[ bold(pi)_k \]_(x_k) . $

#thmbox("注", "4.5")[
#strong[权重绑定]#h(0.5em) 与其学习一个单独的去嵌入矩阵 $bold(W)^D in bb(R)^(M times D)$， 一种常用的技术是令 $bold(W)^D colon.eq \( bold(W)^E \)^top$，其中 $bold(W)^E in bb(R)^(D times M)$ 是 #link(<neural_nets:sec:input_encoding>)[第 4.8.6 小节] 中的嵌入矩阵。 这种权重绑定减少了需要学习的参数数量，并且已被证明在实践中效果良好 @press2016using。
]
#heading(level: 4, numbering: none)[训练]
<训练>
我们将 Transformer 的参数（多头注意力、MLP、层归一化）记为 $bold(w) in bb(R)^P$。于是，具有大小为 $N$ 的上下文窗口的仅解码器 Transformer 定义了一个参数化概率分布 $ p_(bold(w)) \( x_1 \, dots.h \, x_L \) colon.eq product_(k = 1)^L p_(bold(w)) \( x_k divides x_(k - N) \, dots.h \, x_(k - 1) \) . $ 给定一个序列语料库 $cal(D)$，我们通常通过最大化对数似然来求取参数 $bold(w) in bb(R)^P$， $ bb(E)_(x tilde.op cal(D)) [log p_(bold(w)) \( x_1 \, dots.h \, x_L \)] = bb(E)_(x tilde.op cal(D)) [sum_(k = 1)^L log p_(bold(w)) \( x_k divides x_(k - N) \, dots.h \, x_(k - 1) \)] . $ 这相当于逐词元地使用 logistic（交叉熵）损失。 重要的是，用于预测下一个词元 $x_k$ 的上下文 $x_(k - N) \, dots.h \, x_(k - 1)$ 总是来自数据，而不是来自模型生成的词元。 这被称为#strong[教师强制]（teacher forcing）， 它使 Transformer 的训练具有高度的可并行性。 该目标通常用随机梯度算法近似求解。为了最大化 GPU 利用率， 不同长度的序列通常被打包在一起以构成批次。

#heading(level: 4, numbering: none)[采样]
<采样>
具有大小为 $N$ 的上下文窗口的仅解码器 Transformer 可以看作 构成一个高阶马尔可夫链，它是贝叶斯网络的一种特殊情形。 因此，要从模型生成序列，我们可以使用#strong[祖先采样] （#link(<gm:sec:ancestral_sampling>)[第 10.5.3 小节]）， $ X_0 & colon.eq x_0\
X_1 & tilde.op p_(bold(w)) \( dot.op divides X_0 \)\
X_2 & tilde.op p_(bold(w)) \( dot.op divides X_0 \, X_1 \)\
 & dots.v\
X_k & tilde.op p_(bold(w)) \( dot.op divides X_(k - N) \, dots.h \, X_(k - 1) \) \, $ 其中 $x_0$ 表示序列开始（BOS）词元。 当生成序列结束（EOS）词元或达到最大长度时，采样停止。 生成的序列是 i.i.d.~的。

由于采样一次只进行一个词元，因此它是高度串行的。 Transformer 块被依次调用为 $  & upright(T r a n s f o r m e r) \( X_0 \; bold(M)_1 \)\
 & upright(T r a n s f o r m e r) \( X_0 \, X_1 \; bold(M)_2 \)\
 & dots.h\
 & upright(T r a n s f o r m e r) \( X_(k - 1) \, dots.h X_(k - N) \; bold(M)_N \) . $ 为了避免一次又一次地重复相同的计算， 在假设使用因果掩码的情况下， 多头注意力中使用的过去的键矩阵和值矩阵 （#link(<neural_net:sec:multi_head_attention>)[第 4.8.3 小节]）通常被存储在所谓的 #strong[KV 缓存]（KV cache）中。

=== 仅编码器架构
<仅编码器架构>
仅编码器 Transformer 可用于学习序列的表示。 最突出的例子是 BERT @devlin2019bert，其全称为 bidirectional encoder representations from transformers（来自 Transformer 的双向编码器表示）。 BERT 使用不带因果掩码的 #link(<net:algo:transformer>)[算法 4.4]（因此其缩写中有 "bidirectional"，即"双向"）。 离散的序列元素通过词元编码、位置编码以及可能的片段编码被转换为向量。 出于下文将会说明的原因， 每个序列的第一个词元总是一个特殊的分类词元 `[CLS]`。 训练分为两个阶段：预训练和微调。

#heading(level: 4, numbering: none)[预训练]
<预训练>
由于预训练是在无标注语料库上进行的，因此需要以合成的方式生成预测任务。

在掩码预测中，一定比例（通常为 15%）的输入词元被随机掩蔽。 然后训练模型在被掩蔽词元给定未掩蔽词元所提供的上下文的情况下， 预测被掩蔽词元的原始词表 ID。 这迫使模型学习一种丰富的、双向的语言表示。 掩蔽策略包括：

- 80% 的情况下，将选中的词元替换为 `[MASK]`，

- 10% 的情况下，将选中的词元替换为词表中的一个随机词元，

- 10% 的情况下，保持选中的词元不变。

在下一句预测中，模型被训练以理解两个句子之间的关系。 对于每个训练样本，BERT 被给定两个句子 $A$ 和 $B$。50% 的情况下， B 是原文档中紧跟 A 之后的实际下一句（标注为 IsNext）。 另外 50% 的情况下，$B$ 是语料库中的一个随机句子（标注为 NotNext）。 一个特殊的 `[CLS]` 词元被添加到输入序列的开头，其最终的 隐藏状态被用于预测句子 $B$ 是否紧跟句子 A。 `[SEP]` 词元用于分隔这两个句子。

#heading(level: 4, numbering: none)[微调]
<微调>
在大规模语料库上完成预训练之后，预训练的 BERT 模型可以通过在预训练的 Transformer 编码器之上添加一个小的、任务特定的输出层， 针对各种下游 NLP 任务（如文本分类、问答、命名实体识别）进行微调。 然后，包括预训练权重在内的整个模型在特定任务的标注数据上进行微调。 对于分类任务，使用对应于分类词元 `[CLS]` 的最终隐藏状态。 对于标注任务（词元级分类），如命名实体识别（NER）或词性（POS）标注， 使用每个词元的最终隐藏状态。 对于问答任务，通常需要在给定文本中找到一个片段（起始词元和结束词元）， 这被处理为两个词元级分类问题：一个针对起始词元，一个针对结束词元。

=== 编码器-解码器架构
<编码器-解码器架构>
编码器-解码器架构是开创性的 Transformer 论文 @vaswani2017attention 中提出的原始架构。 它可用于序列到序列任务，如机器翻译、摘要和问答。 我们将输入序列记为 $bold(X)$，输出序列记为 $bold(Y)$。

#heading(level: 4, numbering: none)[编码器]
<编码器>
编码器的作用是为输入序列 $bold(X)$ 产生一个丰富的表示 $bold(H)_(upright(e n c))$，它作为后续解码阶段的上下文。 与仅编码器架构一样，这是通过使用不带因果掩码的 #link(<net:algo:transformer>)[算法 4.4] 来实现的。 多头自注意力层使编码器能够衡量输入序列中不同词元彼此之间的相对重要性。 对于输入中的每个词元，它计算出一个融合了同一序列中所有其他词元信息的表示。 编码器块对每个子组件（多头注意力、层归一化、MLP）使用自己的参数。 特别地，多头注意力使用参数 ${ bold(W)_i^Q }_(i = 1)^H$、${ bold(W)_i^K }_(i = 1)^H$、${ bold(W)_i^V }_(i = 1)^H$ 和 $bold(W)^O$。

#heading(level: 4, numbering: none)[解码器]
<解码器>
解码器的作用是基于编码器得到的编码表示 $bold(H)_(upright(e n c))$ 以及先前已生成的词元 $bold(Y)_(1 : t - 1)$，逐个词元地生成输出序列 $bold(Y)$。解码器的不同之处在于注意力的应用方式。 首先，我们应用因果多头自注意力，得到对应于先前已生成词元 $bold(Y)_(1 : t - 1)$ 的表示 $bold(H)_(upright(d e c))$。其次，我们应用多头#strong[交叉注意力]（cross-attention）。它与多头自注意力的关键区别在于键、查询和值矩阵定义为 $ bold(Q)_i^(upright(d e c)) & colon.eq bold(H)_(upright(d e c)) bold(W)'_i^Q\
bold(K)_i^(upright(e n c)) & colon.eq bold(H)_(upright(e n c)) bold(W)'_i^K\
bold(V)_i^(upright(e n c)) & colon.eq bold(H)_(upright(e n c)) bold(W)'_i^V \, $ 其中 ${ bold(W)'_i^Q }_(i = 1)^H$、${ bold(W)'_i^K }_(i = 1)^H$ 和 ${ bold(W)'_i^V }_(i = 1)^H$ 是解码器所使用的权重矩阵。随后，与之前类似地应用 MLP 和层归一化层。

#heading(level: 4, numbering: none)[与仅解码器架构的区别]
<与仅解码器架构的区别>
编码器-解码器架构提供了一个专门用于理解输入的组件和另一个专门用于生成输出的组件。它允许对输入进行双向理解。因此，它最适合于输入序列和输出序列可能属于不同领域或模态的序列到序列（seq2seq）任务。

另一方面，仅解码器（decoder-only）模型通过持续预测下一个词元来生成文本，利用单一而强大的自回归机制，因而更为精简。尽管如此，由于其简单性，仅解码器架构如今越来越多地被用于 seq2seq 任务，做法是将输入（提示）前置到上下文中。这意味着输入会受到因果掩码的约束，但其性能仍然非常出色。

== 小结
<小结>
- 程序可以在数学上表示为有向无环图。

- 神经网络是参数化的程序。

- 前馈网络是参数化的计算链。

- 多层感知机（MLP）、残差神经网络（ResNet）和卷积神经网络（CNN）都是前馈网络的特定参数化形式。

- Transformer 块被设计用于处理变长序列，但它们对置换是等变的，因此需要位置编码，以便利用位置信息。
