// 第 8 章 乘积
#import "../style.typ": *

#chapter[第 8 章　乘积]

#unnumhead[第 8 章学习目标]
#bullist((
  [证明仿射簇的乘积是仿射簇。],
  [由 $I(X)$ 与 $I(Y)$ 确定消失理想 $I(X times Y)$。],
  [描述仿射簇乘积的不可约性、维数与光滑性如何与其因子相联系。],
  [描述 $R$-模张量积的元素，并利用张量积关系判断两个元素何时相等。],
  [在具体例子中，将 $R$-模与 $R$-代数的张量积识别为更熟悉的模与代数。],
  [将 $X times Y$ 的坐标环计算为张量积。]
))

从旧数学对象构造新对象的一种常见方式是取笛卡尔积。例如，两个加法群的乘积在装备逐分量加法后是一个群；两个拓扑空间的乘积在装备乘积拓扑后是一个拓扑空间。在本章中，我们试图理解两个仿射簇的笛卡尔积。

要说服从两个仿射簇的乘积本身是仿射簇，需要做一点工作；完成这一步之后，我们便可以研究乘积的几何属性，如不可约性、维数与光滑性；本章前两节致力于这一发展。这些努力的顶点是证明如下事实：两个光滑仿射簇 $X$ 与 $Y$ 的乘积是一个维数为 $dim(X) + dim(Y)$ 的光滑仿射簇。

熟悉了仿射簇乘积的几何属性之后，代数与几何的等价性引出一个自然的问题：在坐标环上，与笛卡尔积这一几何运算相对应的代数运算是什么？换言之，$K$-代数 $K[X times Y]$ 如何与 $K[X]$ 及 $K[Y]$ 相联系？

这个问题的答案是：$K[X times Y]$ 是 $K[X]$ 与 $K[Y]$ 的张量积。在 $X = Y = AA^1$ 的特殊情形，这就是断言 $K[x,y]$ 是 $K[x]$ 与 $K[y]$ 的张量积。由于张量积对许多读者而言可能并不熟悉——即便熟悉，也可能令人生畏——我们不假设任何关于它们的先备知识。相反，我们从如下目标出发：定义一个结合 $K[x]$ 与 $K[y]$ 以产生 $K[x,y]$ 的代数运算，并逐步构建定义以契合这一目标。本章最终证明：对任意仿射簇 $X$ 与 $Y$，都有 $K[X times Y] = K[X] times.o_K K[Y]$。

#section[8.1 仿射簇的乘积]

给定仿射簇 $X subset.eq AA^m$ 与 $Y subset.eq AA^n$，笛卡尔积 $X times Y$ 在集合论意义上简单地定义为有序对的集合：
$ X times Y = {(a,b) | a in X, b in Y} subset.eq AA^m times AA^n. $
另一方面，$AA^m times AA^n$ 可以典范地等同于 $AA^(m+n)$，因此我们可以直接视 $X times Y$ 为仿射空间的子集：
$ X times Y subset.eq AA^(m+n). $

#sidenote[在下文中，我们对 $AA^m$ 与 $AA^n$ 使用不同的变量，以避免混淆这两个仿射空间。]

我们的第一个目标是证明：在 $AA^(m+n)$ 中，集合 $X times Y$ 本身是仿射簇。

#prop("8.1", title: "仿射簇的乘积是仿射簇")[
  若 $X = V(f_1, dots, f_r) subset.eq AA^m$ 且 $Y = V(g_1, dots, g_s) subset.eq AA^n$，其中 $f_1, dots, f_r in K[x_1, dots, x_m]$，$g_1, dots, g_s in K[y_1, dots, y_n]$，则
  $ X times Y = V(f_1, dots, f_r, g_1, dots, g_s) subset.eq AA^(m+n), $
  这里我们把多项式 $f_1, dots, f_r$ 与 $g_1, dots, g_s$ 视为更大的多项式环 $K[x_1, dots, x_m, y_1, dots, y_n]$ 中的元素。
]

#sidenote[虽然我们把命题 8.1 叙述为两个仿射簇的乘积，但它自然地推广到有限笛卡尔积（练习 8.1.4）。]

#proof[
  按定义，$AA^(m+n)$ 的点 $(a,b) = (a_1, dots, a_m, b_1, dots, b_n)$ 属于 $X times Y$ 当且仅当 $a in X$ 且 $b in Y$。由 $X$ 与 $Y$ 的定义，这成立当且仅当
  $ f_1 (a) = dots = f_r (a) = 0 quad 且 quad g_1 (b) = dots = g_s (b) = 0. $
  现在若把 $f_1, dots, f_r$ 视为 $K[x_1, dots, x_m, y_1, dots, y_n]$ 中只涉及前 $m$ 个变量的元素，则 $f_i (a,b) = f_i (a)$。类似地，$g_j (a,b) = g_j (b)$。于是，$(a,b) in X times Y$ 当且仅当
  $ f_1 (a,b) = dots = f_r (a,b) = g_1 (a,b) = dots = g_s (a,b) = 0, $
  这恰好说明 $X times Y = V(f_1, dots, f_r, g_1, dots, g_s)$。
]

#ex("8.2", title: "$AA^3$ 中的平行抛物线")[
  设 $X = V(y - x^2) subset.eq AA^2$，$Y = V(z^2 - 1) subset.eq AA^1$，于是 $X$ 是 $AA^2$ 中的抛物线，而 $Y$ 是 $AA^1$ 中的两个点 ${plus.minus 1}$。则
  $ X times Y = V(y - x^2, z^2 - 1) subset.eq AA^3, $
  它可以直观地看作两条平行抛物线，分别位于高度为 $plus.minus 1$ 的、平行于 $x y$ 平面的平面内。
]

#ex("8.3", title: "圆柱面")[
  设 $X = V(x^2 + y^2 - 1) subset.eq AA^2$，$Y = AA^1$。则
  $ X times Y = V(x^2 + y^2 - 1) subset.eq AA^3, $
  在实数域上，这就是下图所描绘的圆柱面。
]

#fig("8.1", [圆柱面 $X times Y = V(x^2 + y^2 - 1)$，其中 $X = V(x^2 + y^2 - 1) subset.eq AA^2$，$Y = AA^1$], image("../figures/fig-52.svg", width: 26%))

知道仿射簇的乘积仍是仿射簇，是研究乘积的重要第一步；但为了研究坐标环、维数与切空间，我们需要理解它们的消失理想。

#prop("8.4", title: "乘积的消失理想")[
  设 $X subset.eq AA^m$ 与 $Y subset.eq AA^n$ 为仿射簇。则
  $ I(X times Y) = ⟨I(X)⟩ + ⟨I(Y)⟩, $
  这里我们把 $I(X) subset.eq K[x_1, dots, x_m]$ 与 $I(Y) subset.eq K[y_1, dots, y_n]$ 视为更大的多项式环 $K[x_1, dots, x_m, y_1, dots, y_n]$ 的子集。
]

#sidenote[注意，作为 $K[x_1, dots, x_m, y_1, dots, y_n]$ 的子集，$I(X)$ 与 $I(Y)$ 并不是理想，这就是为什么我们先考虑由它们生成的理想，再取理想和。回忆理想和定义为 $I + J = {a + b | a in I, b in J}$。]

给定生成元 $I(X) = ⟨f_1, dots, f_k⟩$ 与 $I(Y) = ⟨g_1, dots, g_ell⟩$，命题 8.4 蕴含（练习 8.1.5）
$ I(X times Y) = ⟨f_1, dots, f_k, g_1, dots, g_ell⟩ subset.eq K[x_1, dots, x_m, y_1, dots, y_n]. $

#proofof[命题 8.4 的证明][
  注意 $⟨I(X)⟩$ 的一般元素形如
  $ h_1 f_1 + dots + h_k f_k, $
  其中 $h_1, dots, h_k in K[x_1, dots, x_m, y_1, dots, y_n]$，$f_1, dots, f_k in I(X)$。在任意 $(a,b) in X times Y$ 处计算这样的多项式，得到
  $ h_1 (a,b) f_1 (a) + dots + h_k (a,b) f_k (a) = 0, $
  因为对所有 $a in X$ 都有 $f_1 (a) = dots = f_k (a) = 0$。类似的论证表明 $⟨I(Y)⟩$ 中任何多项式都在 $X times Y$ 的每一点处消失，于是 $⟨I(X)⟩ + ⟨I(Y)⟩$ 中每个多项式都在 $X times Y$ 上消失，这说明
  $ ⟨I(X)⟩ + ⟨I(Y)⟩ subset.eq I(X times Y). $

  为证明另一个包含关系，假设 $h in I(X times Y)$。总能找到如下形式的表达式
  #eqn("8.5")[
    $ h = f_1 g_1 + dots + f_k g_k $
  ]
  其中 $f_1, dots, f_k in K[x_1, dots, x_m]$，$g_1, dots, g_k in K[y_1, dots, y_n]$（例如，把 $h$ 写成单项式之和，然后在每个单项式中分离 $x$-变量与 $y$-变量）。在形如 (8.5) 的任何表达式中，经过重新排列，我们可以假设 $g_1, dots, g_j in.not I(Y)$ 且 $g_(j+1), dots, g_k in I(Y)$；固定一个使 $j$ 最小的这种形式的表达式。对于这个 $j$ 最小的特定表达式，我们断言 $f_1, dots, f_j in I(X)$，由此得到
  $ h = f_1 g_1 + dots + f_j g_j + f_(j+1) g_(j+1) + dots + f_k g_k in ⟨I(X)⟩ + ⟨I(Y)⟩, $
  于是结论成立。

  为证明该断言，反设 $f_1, dots, f_j$ 中有一个不属于 $I(X)$。不失一般性，设对某个 $a in X$ 有 $f_1 (a) != 0$。定义
  $ g = h(a,y) = f_1 (a) g_1 + f_2 (a) g_2 + dots + f_k (a) g_k in K[y_1, dots, y_n]. $
  由于 $h$ 在 $X times Y$ 上消失，故 $g in I(Y)$。解出 $g_1$，得
  $ g_1 = f_1 (a)^(-1) g - f_2 (a) g_2 - dots - f_k (a) g_k. $
  把上式代入 (8.5) 替换 $g_1$，我们得到 $h$ 的如下表达式：
  $ h = (f_2 - f_1 (a)^(-1) f_2 (a) f_1) g_2 + dots + (f_k - f_1 (a)^(-1) f_k (a) f_1) g_k + f_1 (a)^(-1) f_1 g. $
  在这个新表达式中，$g_2, dots, g_j in.not I(Y)$ 而 $g_(j+1), dots, g_k, g in I(Y)$，这与 $j$ 的最小性矛盾，从而完成证明。
]

命题 8.4 使我们能够计算乘积的坐标环：
$ K[X times Y] = (K[x_1, dots, x_m, y_1, dots, y_n]) / (⟨I(X)⟩ + ⟨I(Y)⟩). $
然而，这一描述有其不尽如人意之处，因为它要求把 $X$ 与 $Y$ 都外在地视为仿射空间的子集，而不仅仅视为仿射簇的同构类。于是，我们面对一个自然的问题：能否用两个坐标环 $K[X]$ 与 $K[Y]$ 内蕴地计算坐标环 $K[X times Y]$？

这个问题最理想的答案是：指定一个代数运算 $star$, 使得对所有仿射簇 $X$ 与 $Y$ 都有
$ K[X] star K[Y] = K[X times Y]. $
无论 $star$ 是什么，一个特殊情形必然是
$ K[x] star K[y] = K[x,y], $
这来自取 $X = Y = AA^1$，从而 $X times Y = AA^2$。

读者此时也许会在记忆中搜寻她目前所知的、结合两个 $K$-代数 $A$ 与 $B$ 以产生新 $K$-代数 $A star B$ 的方法。首先想到的这类运算可能是直和 $A plus.o B$。但这并非我们所求；$A plus.o B$ 上自然的环结构是逐分量的：
$ (a_1, b_1) + (a_2, b_2) = (a_1 + a_2, b_1 + b_2), $
$ (a_1, b_1) dot (a_2, b_2) = (a_1 a_2, b_1 b_2), $
而读者可以验证（练习 8.1.7），这永远不会产生整环。因此，$K[x,y]$ 不可能与 $K[x] plus.o K[y]$ 相同。

我们很快会看到，运算 $star$ 的正确选择原来是 $K$-代数的张量积。第 8.3 与 8.4 节发展张量积的代数基础，最终在第 8.5 节证明张量积确实刻画了仿射簇乘积的坐标环。不过在深入张量积之前，我们先把第 8.2 节用于研究乘积的关键几何属性，回答关于不可约性、维数与光滑性的自然问题。

#unnumhead[8.1 节习题]

#exer("8.1.1")[设 $X = V(x^2 - 1) subset.eq AA^1$，$Y = V(y - z) subset.eq AA^2$。在 $RR$ 上画出 $X times Y subset.eq AA^3$ 的图像。]

#exer("8.1.2")[在 $RR$ 上画出仿射簇
$ Z = V(x + z^2 - z, x) subset.eq AA^3 = AA^2 times AA^1 $
的图像。是否存在仿射簇 $X subset.eq AA^2$ 与 $Y subset.eq AA^1$ 使得 $Z = X times Y$？若是，给出这样的 $X$ 与 $Y$；若否，如何判断？]

#exer("8.1.3")[在 $RR$ 上画出仿射簇
$ Z = V(x y z) subset.eq AA^3 = AA^2 times AA^1 $
的图像。是否存在仿射簇 $X subset.eq AA^2$ 与 $Y subset.eq AA^1$ 使得 $Z = X times Y$？若是，给出这样的 $X$ 与 $Y$；若否，如何判断？]

#exer("8.1.4")[对仿射簇的有限乘积推广并证明命题 8.1。]

#exer("8.1.5")[设 $X subset.eq AA^m$ 与 $Y subset.eq AA^n$ 为仿射簇。若 $I(X) = ⟨f_1, dots, f_k⟩$ 且 $I(Y) = ⟨g_1, dots, g_ell⟩$，证明
$ I(X times Y) = ⟨f_1, dots, f_k, g_1, dots, g_ell⟩ subset.eq K[x_1, dots, x_m, y_1, dots, y_n]. $]

#exer("8.1.6")[设 $X, X', Y, Y'$ 为仿射簇，且 $X tilde.equiv X'$，$Y tilde.equiv Y'$。证明 $X times Y tilde.equiv X' times Y'$。换言之，仿射簇的乘积是内蕴的。]

#exer("8.1.7")[证明：若 $A$ 与 $B$ 是非零环，则带逐分量加法与乘法的环 $A plus.o B$ 不是整环。]

#section[8.2 乘积的属性]

让我们从关于不可约性的如下中心结果开始研究乘积的几何属性，它将在研究乘积的维数与光滑性时都有用。

#prop("8.6", title: "不可约簇的乘积不可约")[
  若 $X$ 与 $Y$ 是不可约仿射簇，则 $X times Y$ 不可约。
]

在开始证明之前，我们先停下来考察几个具体例子，以说明不可约性如何与乘积相互作用。

#ex("8.7", title: "不可约的乘积")[
  若 $X = V(y - x^2) subset.eq AA^2$ 且 $Y = V(z - 1) subset.eq AA^1$，则 $X$ 与 $Y$ 都不可约，且乘积
  $ X times Y = V(y - x^2, z - 1) subset.eq AA^3 $
  是 $AA^3$ 中的一条抛物线。$X times Y$ 的不可约性可由同构 $X times Y tilde.equiv X$ 看出，该同构只是竖直投影 $AA^3 -> AA^2$ 的限制。
]

#ex("8.8", title: "可约的乘积")[
  设 $X = V(x y) subset.eq AA^2$，$Y = AA^1$。则 $X = V(x) union V(y)$ 可约，其乘积也可约：
  $ X times Y = V(x) union V(y) subset.eq AA^3, $
  如下图所示。
]

#fig("8.2", [可约乘积 $X times Y = V(x) union V(y) subset.eq AA^3$，其中 $X = V(x y) subset.eq AA^2$，$Y = AA^1$], image("../figures/fig-54.svg", width: 28%))

虽然这个例子因 $Y$ 是整个仿射空间而显得相当简化，但它蕴含了命题 8.6 证明的核心：若 $Y$ 不可约，则 $X times Y$ 分解为两个仿射簇的并，只能来自 $X$ 的类似分解。

#proofof[命题 8.6 的证明][
  设 $X subset.eq AA^m$ 与 $Y subset.eq AA^n$ 是不可约仿射簇。为证明 $X times Y$ 不可约，我们必须证明：对仿射簇 $Z_1, Z_2 subset.eq X times Y subset.eq AA^(m+n)$，形如
  #eqn("8.9")[
    $ X times Y = Z_1 union Z_2 $
  ]
  的等式成立时，必有 $Z_1 = X times Y$ 或 $Z_2 = X times Y$。

  假设 (8.9) 成立，并对每个点 $a in X$ 考虑集合
  $ {a} times Y subset.eq X times Y. $
  例如，若 $X times Y$ 是例 8.3 的圆柱面或例 8.8 的相交平面，则集合 ${a} times Y$ 是乘积中的竖直线。每个集合 ${a} times Y$ 都是仿射簇（因为 ${a}$ 与 $Y$ 都是仿射簇），并且它们都同构于 $Y$；因此，由于 $Y$ 不可约，${a} times Y$ 对所有 $a in X$ 都不可约。把 (8.9) 两边与 ${a} times Y$ 相交，得到
  $ {a} times Y = (({a} times Y) ∩ Z_1) union (({a} times Y) ∩ Z_2). $
  由于 ${a} times Y$ 不可约，必有
  $ ({a} times Y) ∩ Z_1 = {a} times Y quad 或 quad ({a} times Y) ∩ Z_2 = {a} times Y. $
  换言之，对任意 $a in X$，或者 ${a} times Y subset.eq Z_1$，或者 ${a} times Y subset.eq Z_2$。于是，定义两个集合
  $ X_1 = {a in X | {a} times Y subset.eq Z_1}, quad X_2 = {a in X | {a} times Y subset.eq Z_2}, $
  我们有
  #eqn("8.10")[
    $ X_1 union X_2 = X. $
  ]

  到目前为止，我们只知道 $X_1$ 与 $X_2$ 是 $X$ 的子集，但实际上它们本身也是仿射簇。为看出这一点，回忆 $Z_1$ 是仿射簇，故有
  $ Z_1 = V(f_1, dots, f_r) $
  其中 $f_1, dots, f_r in K[x_1, dots, x_m, y_1, dots, y_n]$。对任意 $b in Y$，考虑仿射簇
  $ (X_1)_b = V(f_1 (x,b), dots, f_r (x,b)) subset.eq AA^m, $
  并注意到
  $ (X_1)_b = {a in AA^m | (a,b) in Z_1}. $
  此外，我们有
  $ X_1 = {a in X | (a,b) in Z_1 "对所有" b in Y} = X ∩ union.big_(b in Y) (X_1)_b, $
  所以 $X_1$ 是仿射簇的交，从而是仿射簇。同样的论证适用于 $X_2$。

  回忆等式 (8.10)，我们现在把 $X$ 表示成了两个仿射簇的并。由于 $X$ 不可约，这只有在 $X_1 = X$ 或 $X_2 = X$ 时才可能。$X_1 = X$ 的情形意味着对所有 $a in X$ 有 ${a} times Y subset.eq Z_1$，换言之 $X times Y subset.eq Z_1$，从而 $X times Y = Z_1$。类似地，$X_2 = X$ 的情形意味着 $X times Y = Z_2$。因此我们证明了 $X times Y = Z_1$ 或 $X times Y = Z_2$，这就完成了 $X times Y$ 不可约的证明。
]

命题 8.6 引出乘积的不可约分解的如下描述，读者被鼓励在练习 8.2.3 中证明它。

#cor("8.11", title: "乘积的不可约分解")[
  若 $X$ 与 $Y$ 是仿射簇，其不可约分支分别为 $X_1, dots, X_k$ 与 $Y_1, dots, Y_ell$，则 $X times Y$ 的不可约分支是所有仿射簇 $X_i times Y_j$，其中 $i = 1, dots, k$，$j = 1, dots, ell$。
]

现在转向维数。无论是通过与向量空间维数类比，还是凭直觉把维数看成点能独立移动的方向数，人们都会自然地期望 $dim(X times Y) = dim(X) + dim(Y)$。下一个结果说明这一期望确实成立。

#prop("8.12", title: "维数在乘积上可加")[
  若 $X$ 与 $Y$ 是非空仿射簇，则
  $ dim(X times Y) = dim(X) + dim(Y). $
]

#proof[
  我们对 $dim(X) + dim(Y)$ 进行归纳。

  （基础情形）若 $dim(X) + dim(Y) = 0$，则 $dim(X) = dim(Y) = 0$，故 $X$ 与 $Y$ 各自是有限点集。有限集的笛卡尔积仍是有限集，从而 $X times Y$ 是有限集，所以 $dim(X times Y) = 0 = dim(X) + dim(Y)$。

  （归纳步骤）设 $d > 0$，并假设当因子的维数之和小于 $d$ 时维数在乘积上可加。设 $X subset.eq AA^m$ 与 $Y subset.eq AA^n$ 是非空仿射簇，满足 $dim(X) + dim(Y) = d$；我们必须证明 $dim(X times Y) = dim(X) + dim(Y)$。

  把 $X$ 与 $Y$ 分解为不可约分支后，推论 8.11 蕴含 $X times Y$ 的维数是 $X_i times Y_j$ 的最大维数，其中 $X_i$ 与 $Y_j$ 分别是 $X$ 与 $Y$ 的不可约分支。因此，若归纳步骤的结论对 $X$ 与 $Y$ 的不可约分支成立，则它也对 $X$ 与 $Y$ 成立。所以，只需对不可约仿射簇证明归纳步骤，以下假设 $X$ 与 $Y$——从而 $X times Y$——不可约。

  由于 $dim(X) + dim(Y) > 0$，不妨假设 $dim(X) > 0$。于是 $X$ 多于一个点，从而可以找到多项式 $f in K[x_1, dots, x_m]$ 使得 $nothing ⊊ V(f) ∩ X ⊊ X$。把该多项式也视为 $K[x_1, dots, x_m, y_1, dots, y_n]$ 中的元素，我们有
  $ V(f) ∩ (X times Y) = (V(f) ∩ X) times Y. $
  对上述等式两边应用维数理论基本定理，便得到所需结论：
  $ dim(X times Y) &= dim(V(f) ∩ (X times Y)) + 1 \
    &= dim((V(f) ∩ X) times Y) + 1 \
    &= (dim(X) - 1) + dim(Y) + 1 = dim(X) + dim(Y), $
  其中第三个等号使用了归纳假设。
]

现在舞台已为本节最后一个主题——仿射簇乘积的光滑性——布置妥当。由于光滑性是用切空间定义的，而切空间又是用线性化定义的，如下描述乘积的线性化与切空间的结果是证明光滑仿射簇的乘积光滑的关键一步。（该陈述使用向量空间的直和 $V plus.o W$；我们提醒读者，它是维数为 $dim(V) + dim(W)$、由有序对 $(v,w)$（$v in V$，$w in W$）组成的向量空间。）

#prop("8.13", title: "乘积的切空间")[
  若 $X subset.eq AA^m$ 与 $Y subset.eq AA^n$ 是仿射簇，$a in X$，$b in Y$，则
  $ L_((a,b))(X times Y) = L_a X times L_b Y quad 且 quad T_((a,b))(X times Y) = T_a X plus.o T_b Y. $
]

#proof[
  设 $I(X) = ⟨f_1, dots, f_k⟩$，$I(Y) = ⟨g_1, dots, g_ell⟩$。由命题 8.4 及紧随其后的讨论，我们有
  $ I(X times Y) = ⟨f_1, dots, f_k, g_1, dots, g_ell⟩. $
  正如我们在第 7.1 节所见，线性化便可以计算为
  $ L_a X = V(L_a f_1, dots, L_a f_k), quad L_b Y = V(L_b g_1, dots, L_b g_ell), $
  $ L_((a,b))(X times Y) = V(L_a f_1, dots, L_a f_k, L_b g_1, dots, L_b g_ell), $
  这里我们使用了：因为 $f_i in K[x_1, dots, x_m]$，所以 $L_((a,b)) f_i = L_a f_i$，对 $g_j$ 类似。于是由命题 8.1，我们得到 $L_((a,b))(X times Y) = L_a X times L_b Y$。

  为证明关于切空间的陈述，回忆第 7.1 节：
  $ T_a X = {arrow(a a') | a' in L_a X} subset.eq K^m quad 且 quad T_b Y = {arrow(b b') | b' in L_b Y} subset.eq K^n. $
  因此，向量空间 $T_a X plus.o T_b Y subset.eq K^m plus.o K^n$ 由形如 $(arrow(a a'), arrow(b b'))$ 的向量组成，其中 $a' in L_a X$，$b' in L_b Y$。在等同 $K^m plus.o K^n = K^(m+n)$ 下，我们有
  $ (arrow(a a'), arrow(b b')) = arrow((a,b) (a',b')). $
  于是我们得到
  $ T_a X plus.o T_b Y = {arrow((a,b) (a',b')) | (a',b') in L_a X times L_b Y} = T_((a,b))(X times Y), $
  其中最后一个等号使用了 $L_a X times L_b Y = L_((a,b))(X times Y)$。
]

光滑仿射簇的乘积光滑，现在便可迅速推出。

#cor("8.14", title: "光滑簇的乘积光滑")[
  若 $X$ 与 $Y$ 是光滑仿射簇，则 $X times Y$ 也光滑。
]

#proof[
  设 $X$ 与 $Y$ 是光滑（不可约）仿射簇。对任意 $(a,b) in X times Y$，有
  $ dim(X times Y) = dim(X) + dim(Y) = dim(T_a X) + dim(T_b Y) = dim(T_a X plus.o T_b Y) = dim(T_((a,b))(X times Y)), $
  其中第一个等号是命题 8.12，第二个等号使用了 $X$ 与 $Y$ 都光滑的假设，第三个等号是向量空间维数在直和上可加的事实，第四个等号是命题 8.13 的第二个陈述。由光滑性的定义，这意味着 $X times Y$ 光滑。
]

现在我们已经熟悉了仿射簇的乘积及其属性，本章剩余部分致力于发展乘积坐标环的内蕴构造。正如上一节末尾提到的，我们所需的关键构造是张量积。接下来两节发展张量积的代数基础——着眼于多项式环的张量积——在本章最后一节，我们利用所发展的理论论证乘积的坐标环确实是各因子坐标环的张量积。

#unnumhead[8.2 节习题]

#exer("8.2.1")[命题 8.6 的逆命题成立吗？证明或给出反例。]

#exer("8.2.2")[设 $X = V(x y) subset.eq AA^2$，$Y = V(z^2 - 1) subset.eq AA^1$。描述 $X times Y$ 并计算其不可约分解。]

#exer("8.2.3")[证明推论 8.11。]

#exer("8.2.4")[推论 8.14 的逆命题成立吗？更具体地说，若 $X$ 与 $Y$ 不可约且 $X times Y$ 光滑，这是否蕴含 $X$ 与 $Y$ 都光滑？证明或给出反例。]

#exer("8.2.5")[从本节五个结果中任选一个，叙述它适用于仿射簇有限乘积的推广。用归纳论证从两因子乘积的特殊情形推出一般陈述。]

#section[8.3 模与代数的张量积]

本节的目的是定义张量积 $M times.o_R N$，一个由 $R$-模 $M$ 与 $N$ 构建的 $R$-模。此外，若 $M$ 与 $N$ 恰好是 $R$-代数，则张量积也将继承 $R$-代数的结构。典型情形是 $M = R[x]$ 且 $N = R[y]$，此时我们将有
$ R[x] times.o_R R[y] = R[x,y]. $
为了理解如何把这个例子推广到一般模，我们聚焦于 $R[x,y]$ 的一个关键性质，它已经在命题 8.4 的证明中遇到过：每个多项式 $h in R[x,y]$ 都可以（非唯一地）表示为和
$ h = f_1 g_1 + f_2 g_2 + dots + f_k g_k, $
其中 $f_1, dots, f_k in R[x]$，$g_1, dots, g_k in R[y]$。例如，$3x^2 y + 2x + 4x y^2$ 可以写成三项之和：
$ (3x^2) dot y + (2x) dot 1 + (4x) dot y^2. $

现在假设 $M$ 与 $N$ 是任意 $R$-模。一个“乘积” $f_i g_i$（其中 $f_i in M$，$g_i in N$）可以形式上理解为 $M times N$ 的元素，因此定义 $M times.o_R N$ 的第一步，是构造一个 $R$-模，在其中能够有意义地相加这样的乘积。我们的出发点是形式线性组合的概念。

#sidenote[回忆在（含幺的）环 $R$ 中，数 $3$ 表示 $1 + 1 + 1$。]

#defn("8.15", title: "形式线性组合")[
  设 $S$ 是一个集合。$S$ 的元素的形式 $R$-线性组合是指形如
  $ sum_(s in S) a_s dot s $
  的表达式，其中对所有 $s in S$ 有 $a_s in R$，且除有限多个 $s$ 之外 $a_s = 0$。我们称两个形式 $R$-线性组合相等，当且仅当它们的所有系数一致；即
  $ sum_(s in S) a_s dot s = sum_(s in S) b_s dot s quad <==> quad a_s = b_s quad "对所有" s in S. $
]

我们在此强调，$S$ 的元素只不过是记录其系数信息的符号，类似于单项式 $x_1^(alpha_1) dots x_n^(alpha_n)$ 中的变量 $x_1, dots, x_n$ 不过是记录指数 $alpha_1, dots, alpha_n$ 信息的符号。特别地，$S$ 的元素的形式线性组合的数据等价于函数
$ f: S -> R, quad f(s) = a_s $
的数据，其中除有限多个 $s in S$ 之外 $f(s) = 0$。我们选择把它表示为线性组合，只是为了记号上的方便。

#ex("8.16", title: "有限集元素的形式线性组合")[
  设 $S = {♢, ♡, ♣, ♠}$。则
  $ 3 ♢ - 2 ♡ + 1 ♣ + 7 ♠ $
  以及
  $ 0 ♢ + 4 ♡ - 30 ♣ + 0 ♠ $
  都是 $S$ 的元素的形式 $ZZ$-线性组合的例子。
]

#sidenote[我们故意在这里选取一个奇怪的集合 $S$，以强调 $S$ 的元素无需有任何结构，也无需具有超出其作为系数占位符之外的任何含义。]

#ex("8.17", title: "无限集元素的形式线性组合")[
  设 $S = {x_1, x_2, x_3, dots}$。采用当 $a_s = 0$ 时省略求和项 $a_s dot s$ 的标准惯例，$S$ 的元素的形式 $ZZ$-线性组合是如
  $ 7x_2 + 4x_5 - 2x_6 quad 或 quad 3x_1 + 5x_17 - 12x_100 - 9x_120 $
  这样的有限和。
]

尽管 $S$ 可能没有任何结构，$S$ 的元素的所有形式线性组合的集合仍以自然方式构成一个 $R$-模。

#defn("8.18", title: "自由模")[
  集合 $S$ 的所有形式 $R$-线性组合的集合称为 $S$ 上的自由 $R$-模，记作 $R S$。
]

在 $R S$ 中，加法简单地定义为对应系数相加；例如，例 8.16 中两个形式线性组合的和为
$ (3 ♢ - 2 ♡ + 1 ♣ + 7 ♠) + (0 ♢ + 4 ♡ - 30 ♣ + 0 ♠) = 3 ♢ + 2 ♡ - 29 ♣ + 7 ♠. $
类似地，标量乘法也如人们所期望的那样工作：
$ -2(3 ♢ - 2 ♡ + 1 ♣ + 7 ♠) = -6 ♢ + 4 ♡ - 2 ♣ - 14 ♠. $
在练习 8.3.1 中，读者被鼓励验证 $R S$ 中加法与标量乘法的一般规则满足 $R$-模的公理。

#sidenote[术语“自由”指的是 $S$ 的元素之间彼此无关。]

回到定义 $M times.o_R N$ 的目标，再次设 $M$ 与 $N$ 是 $R$-模，考虑它们笛卡尔积上的自由 $R$-模：
$ R(M times N) = {a_1 dot (m_1, n_1) + dots + a_k dot (m_k, n_k) | a_1, dots, a_k in R,\ m_1, dots, m_k in M,\ n_1, dots, n_k in N}. $
例如，集合 $R[x] times R[y]$ 上的自由 $R$-模的一个元素可能是
$ 3 dot (x^2, y) + 2 dot (x, 1) + 4 dot (x, y^2). $

从上述表达式中去掉逗号，我们得到的东西看起来很像多项式
$ 3x^2 y + 2x + 4x y^2 in R[x,y], $
于是读者可能会满怀希望地认为这个自由 $R$-模同构于 $R[x,y]$。

遗憾的是，这还不是事实。虽然由
$ a_1 dot (f_1, g_1) + dots + a_k dot (f_k, g_k) |-> a_1 f_1 g_1 + dots + a_k f_k g_k $
定义了从 $R[x] times R[y]$ 上的自由 $R$-模到 $R[x,y]$ 的一个 $R$-模同态，但这个映射不是单射。特别地，三个形式线性组合
$ 3 dot (x^2, y) + 2 dot (x, 1) + 4 dot (x, y^2), $
$ 1 dot (3x^2, y) + 1 dot (2x, 1) + 1 dot (4x, y^2), $
以及
$ 1 dot (x^2, 3y) + 1 dot (x, 2 + 4y^2) $
在定义域中都是不同的元素，却都映到 $R[x,y]$ 中的 $3x^2 y + 2x + 4x y^2$。

通过取自由 $R$-模关于某个子模——即上述同态的核——的商，我们可以把在 $R[x,y]$ 中像相同的元素等同起来。这终于给出了张量积的定义。我们回到 $R$-模的一般语境来叙述精确定义。

#defn("8.19", title: "$R$-模的张量积")[
  设 $M$ 与 $N$ 是 $R$-模。$M$ 与 $N$ 的张量积是商
  $ M times.o_R N = (R(M times N)) / H, $
  其中 $H$ 是由如下形式的元素生成的子模：
  #numlist((
    [$(m, n_1 + n_2) - (m, n_1) - (m, n_2)$，其中 $m in M$，$n_1, n_2 in N$；],
    [$(m_1 + m_2, n) - (m_1, n) - (m_2, n)$，其中 $m_1, m_2 in M$，$n in N$；],
    [$r(m,n) - (r m, n)$，其中 $r in R$，$m in M$，$n in N$；以及],
    [$r(m,n) - (m, r n)$，其中 $r in R$，$m in M$，$n in N$。]
  ))
]

$a_1 (m_1, n_1) + dots + a_k (m_k, n_k)$ 在 $M times.o_R N$ 中的陪集记作
#eqn("8.20")[
  $ a_1 (m_1 times.o n_1) + dots + a_k (m_k times.o n_k). $
]

定义 8.19 需要不少功夫来解读，但主要要点是：关于 $H$ 取商保证了以下等式对所有 $m, m_1, m_2 in M$，所有 $n, n_1, n_2 in N$ 以及所有 $r in R$ 成立：
$ m times.o (n_1 + n_2) = m times.o n_1 + m times.o n_2; $
$ (m_1 + m_2) times.o n = m_1 times.o n + m_2 times.o n; $
$ r(m times.o n) = (r m) times.o n = m times.o (r n). $
我们把这些等式称为“张量积关系”，并将在例子与习题中看到如何使用它们来操作张量积的元素。

#ex("8.21", title: "$R[x] times.o_R R[y]$ 的元素")[
  在张量积 $R[x] times.o_R R[y]$ 中，一个元素的例子是
  $ 3x times.o y + x times.o y^2 + 2x^2 times.o 1. $
  由张量积关系，这与元素
  $ x times.o (3y) + x times.o y^2 + 2x^2 times.o 1 quad 和 quad x times.o (3y + y^2) + 2x^2 times.o 1 $
  相同，并且还可以表达成许多其他等价方式。注意，若把 $times.o$ 换成 $R[x,y]$ 中的乘法，上述两个二元多项式都相等；这正是我们如此定义张量积关系的动机。
]

#ex("8.22", title: "$ZZ_2 times.o_ZZ ZZ_4$ 的元素")[
  考虑两个有限阿贝尔群 $ZZ_2 = ZZ slash 2 ZZ$ 与 $ZZ_4 = ZZ slash 4 ZZ$，我们把它们视为 $ZZ$-模。通过轻微的记号滥用，我们把 $ZZ_n$ 中的元素简单地写成整数，这里理解为每个整数代表一个模 $n$ 的同余类。$ZZ_2 times.o_ZZ ZZ_4$ 中一个元素的例子可以写成
  #eqn("8.23")[
    $ 1 times.o 2 + 1 times.o 3. $
  ]
  利用张量积关系，这可以用多种方式重写；例如，第一项等于
  $ 1 times.o (2 dot 1) = (2 dot 1) times.o 1 = 0 times.o 1, $
  第二项等于
  $ 1 times.o (3 dot 1) = (3 dot 1) times.o 1 = 1 times.o 1, $
  所以 (8.23) 中的元素与
  $ 0 times.o 1 + 1 times.o 1 = (0 + 1) times.o 1 = 1 times.o 1 $
  相同。在下一节的例 8.25 中，我们给出 $ZZ_2 times.o_ZZ ZZ_4$ 中元素的完整描述，但受到启发的读者现在就可以尝试描述它们全体。
]

注意 $M times.o_R N$ 的任意元素都可以表示为
$ m_1 times.o n_1 + dots + m_k times.o n_k $
其中 $m_1, dots, m_k in M$，$n_1, dots, n_k in N$。事实上，按定义，$M times.o_R N$ 的元素具有 (8.20) 的形式，其中 $a_1, dots, a_k in R$，但通过张量积关系，系数可以吸收到 $m_1, dots, m_k$ 中。我们把 $M times.o_R N$ 中形如 $m times.o n$ 的元素称为简单张量，因此上述断言的另一种说法是：$M times.o_R N$ 的每个元素都是简单张量之和。然而，正如前面的例子所示，简单张量之和的表达式远非唯一。

#sidenote[注意！一个常见错误是认为 $M times.o_R N$ 的每个元素都具有 $m times.o n$ 的形式，这是错误的。]

按定义，两个 $R$-模 $M$ 与 $N$ 的张量积是一个 $R$-模关于子模的商，因此是一个 $R$-模。然而，如果 $M$ 与 $N$ 恰好都是 $R$-代数——换言之，如果它们各自配备了与其 $R$-模结构相容的乘法——那么张量积也以自然方式继承 $R$-代数的结构。

#prop("8.24", title: "$R$-代数的张量积是 $R$-代数")[
  若 $M$ 与 $N$ 是 $R$-代数，则张量积 $M times.o_R N$ 是 $R$-代数，其乘法定义为
  $ (m times.o n)(m' times.o n') = (m m') times.o (n n') $
  并通过线性性延拓。
]

“通过线性性延拓”这一规定不过是乘法的标准分配律。例如，在 $R[x] times.o_R R[y]$ 中我们有
$ (x times.o y^2 + x^3 times.o y)(1 times.o y + 2x^2 times.o y^4) = x times.o y^3 + 2x^3 times.o y^6 + x^3 times.o y^2 + 2x^5 times.o y^5. $
鉴于 $M times.o_R N$ 的元素可以多种方式表达，命题 8.24 中的乘法是否良定义并非一目了然，而这是证明中解决的主要问题。

#proofof[命题 8.24 的证明][
  假设 $M$ 与 $N$ 都是 $R$-代数，首先注意到自由 $R$-模 $R(M times N)$ 自然地继承一个乘法，其定义为
  $ (m,n)(m',n') = (m m', n n') $
  并通过线性性延拓。由于 $R(M times N)$ 的元素可以唯一地写成有序对 $(m,n)$ 的形式 $R$-线性组合，这个乘法是良定义的；稍加思考便可令读者信服，它赋予 $R(M times N)$ 以 $R$-代数的结构。由于 $R$-代数关于理想的商仍是 $R$-代数（见命题 3.17），剩下的只需证明定义 8.19 中的子模 $H$ 是理想。我们把这一验证留给读者在练习 8.3.6 中完成。
]

现在有了张量积的定义，我们达到目标了吗？特别是，$R[x] times.o_R R[y] = R[x,y]$ 成立吗？我们至少有一个典范同构的自然候选：
$ phi: R[x] times.o_R R[y] -> R[x,y], $
$ phi(f_1 (x) times.o g_1 (y) + dots + f_k (x) times.o g_k (y)) = f_1 (x) g_1 (y) + dots + f_k (x) g_k (y). $
这与我们本节之前的直觉相符；例如，
$ phi(3x^2 times.o y + 2x times.o 1 + 4x times.o y^2) = 3x^2 y + 2x + 4x y^2. $
但由于定义域中的表达式不唯一，$phi$ 是否良定义仍不清楚。因此，我们仍然需要更好地理解如何构造从张量积出发的良定义映射，我们将在下一节通过讨论双线性来完成这一点。

#unnumhead[8.3 节习题]

#exer("8.3.1")[设 $S$ 是一个集合，在 $R S$ 中定义加法与标量乘法为
$ sum a_s dot s + sum b_s dot s = sum (a_s + b_s) dot s quad 和 quad r sum a_s dot s = sum (r a_s) dot s. $
证明带这些运算的 $R S$ 满足 $R$-模的公理。]

#exer("8.3.2")[证明函数
$ phi: ZZ{♢, ♡, ♣, ♠} -> ZZ_4, quad phi(a ♢ + b ♡ + c ♣ + d ♠) = (a,b,c,d) $
是 $ZZ$-模（或等价地，阿贝尔群）的同构。]

#exer("8.3.3")[设 $S$ 是一个集合，$M$ 是 $R$-模，$f_0: S -> M$ 是一个函数。证明存在唯一的 $R$-模同态 $f: R S -> M$ 使得对所有 $s in S$ 有 $f(1 dot s) = f_0 (s)$。]

#exer("8.3.4")[利用张量积关系把元素
$ x^2 times.o y^3 + x times.o (2y^3) in R[x] times.o_R R[y] $
用至少另外三种方式表达。]

#exer("8.3.5")[设 $M$ 与 $N$ 是 $R$-模。对任意 $m in M$ 与 $n in N$，证明
$ m times.o 0 = 0 = 0 times.o n. $
注意第一个 0 是 $N$ 中的加法单位元，中间的 0 是 $M times.o_R N$ 中的加法单位元，最后一个 0 是 $M$ 中的加法单位元。]

#exer("8.3.6")[设 $M$ 与 $N$ 是 $R$-代数，把 $R(M times N)$ 视为乘法由 $(m,n)(m',n') = (m m', n n')$ 定义并线性延拓的 $R$-代数。给定定义 8.19 中子模 $H$ 的任意生成元，证明它与 $(m', n')$ 的乘积也是生成元之一。利用这一点证明 $H$ 是 $R(M times N)$ 的理想。]

#exer("8.3.7")[设 $a, b >= 2$ 为整数。证明 $ZZ_a times.o_ZZ ZZ_b$ 的每个元素都可以表示为简单张量。]

#exer("8.3.8")[描述 $ZZ_2 times.o_ZZ ZZ_5$ 中的所有简单张量。哪些简单张量彼此相等？结合上一题，你能对群 $ZZ_2 times.o_ZZ ZZ_5$ 说些什么？你能推广到 $a$ 与 $b$ 互素时的 $ZZ_a times.o_ZZ ZZ_b$ 吗？]

#exer("8.3.9")[对任意 $n >= 1$，证明 $ZZ_n times.o_ZZ QQ = {0}$。]

#exer("8.3.10")[设 $V$ 与 $W$ 是域 $K$ 上的向量空间。证明 $V times.o_K W$ 的任意元素都可以表示为
$ m_1 times.o n_1 + dots + m_ell times.o n_ell, $
其中 $m_1, dots, m_ell$ 与 $n_1, dots, n_ell$ 各自在 $K$ 上线性无关。]

#section[8.4 张量积与双线性]

在上一节末尾，我们注意到从张量积构造良定义映射是一项微妙的任务，原因很简单：张量积的元素可以多种不同方式表达。特别地，如何确保一个提议的映射在每个元素的各种不同表达上取值一致？在本节中，我们的主要目的是描述一种从张量积轻松构造良定义映射的方法。

为进一步说明从张量积构造良定义同态的有用性，我们回到上一节的一个具体例子。

#ex("8.25", title: "$ZZ_2 times.o_ZZ ZZ_4$ 包含多少个元素？")[
  张量积 $ZZ_2 times.o_ZZ ZZ_4$ 的任意元素都可以表示为
  $ m_1 times.o n_1 + dots + m_k times.o n_k, $
  其中 $m_1, dots, m_k in ZZ_2$，$n_1, dots, n_k in ZZ_4$。由练习 8.3.5，任何 $m_i = 0$ 的求和项都为零，所以只需假设对所有 $i$ 有 $m_i = 1$。但
  $ 1 times.o n_1 + dots + 1 times.o n_k = 1 times.o (n_1 + dots + n_k), $
  所以事实上，$ZZ_2 times.o_ZZ ZZ_4$ 的每个元素都等于某个 $1 times.o n$（$n in ZZ_4$）。这留下四种可能：
  $ 1 times.o 0, quad 1 times.o 1, quad 1 times.o 2, quad 1 times.o 3. $
  其中第一个与第三个实际上相等，因为 $1 times.o 0 = 0$，且
  $ 1 times.o 2 = 1 times.o (2 dot 1) = (2 dot 1) times.o 1 = 0 times.o 1 = 0. $
  类似地，元素 $1 times.o 1$ 与 $1 times.o 3$ 相等，因为
  $ 1 times.o 3 = 1 times.o (3 dot 1) = (3 dot 1) times.o 1 = 1 times.o 1. $
  于是我们有
  $ ZZ_2 times.o_ZZ ZZ_4 = {0, 1 times.o 1}. $
  现在我们面临一个难题：剩下的两个元素究竟相等还是不同？解决这一难题并证明这两个元素实际上不同的一种方法，是构造一个良定义的同态
  $ ZZ_2 times.o_ZZ ZZ_4 -> ZZ_2 $
  把 $1 times.o 1$ 映到 1。如果能做到这一点，我们就能确定地得出 $1 times.o 1 != 0$，因为任何同态都必须把 0 映到 0。这又把我们带回了本节动机性的问题：如何构造这样的良定义映射？
]

允许我们从张量积构造良定义映射的主要工具是双线性函数的概念，现在我们引入它。

#defn("8.26", title: "$R$-双线性映射")[
  设 $M, N, L$ 是 $R$-模。映射
  $ phi: M times N -> L $
  称为 $R$-双线性的，如果下列条件成立：
  #bullist((
    [对所有 $m_1, m_2 in M$，$n in N$，有 $phi(m_1 + m_2, n) = phi(m_1, n) + phi(m_2, n)$；],
    [对所有 $m in M$，$n_1, n_2 in N$，有 $phi(m, n_1 + n_2) = phi(m, n_1) + phi(m, n_2)$；],
    [对所有 $r in R$，$m in M$，$n in N$，有 $r phi(m,n) = phi(r m, n) = phi(m, r n)$。]
  ))
]

换言之，$phi$ 是 $R$-双线性的，恰好当保持 $M times N$ 的另一个因子输入固定时，它在任一因子上诱导出 $R$-模同态。

#ex("8.27", title: "乘法映射是双线性的")[
  把环 $R$ 视为 $R$-模，其中标量乘法就是通常的乘法。乘法映射
  $ phi: R times R -> R, quad phi(m,n) = m n $
  由 $R$ 中乘法的分配律、结合律与交换律而是 $R$-双线性的。更一般地，若 $A$ 是 $R$-代数，则乘法映射
  $ phi: A times A -> A, quad phi(m,n) = m n $
  由代数公理而是 $R$-双线性的。
]

#ex("8.28", title: "线性映射的乘积是双线性的")[
  把 $RR^2$、$RR^3$ 与 $RR$ 视为 $RR$-模，映射
  $ phi: RR^2 times RR^3 -> RR, quad phi((x,y), (u,v,w)) = (2x + 3y) dot (5u - v + w) $
  是 $RR$-双线性的。更一般地，若 $M$ 与 $N$ 是 $R$-模，$A$ 是 $R$-代数，且 $phi_1: M -> A$ 与 $phi_2: N -> A$ 是 $R$-模同态，则
  $ phi: M times N -> A, quad phi(m,n) = phi_1 (m) phi_2 (n) $
  是 $R$-双线性的（练习 8.4.1）。
]

$R$-双线性的定义大概会让读者想起张量积关系，因此 $R$-双线性是构造从张量积出发的良定义映射的关键，也就不足为奇了。下述命题使这一联系精确化。

#prop("8.29", title: "从张量积出发的模同态")[
  设 $M, N, L$ 是 $R$-模。若 $phi: M times N -> L$ 是 $R$-双线性的，则存在唯一的 $R$-模同态 $hat(phi): M times.o_R N -> L$ 使得
  $ hat(phi)(m times.o n) = phi(m,n). $
]

在证明该命题之前，让我们用几个熟悉的例子说明它的用处。

#ex("8.30", title: "$ZZ_2 times.o_ZZ ZZ_4 = ZZ_2$")[
  为定义从 $ZZ_2 times.o_ZZ ZZ_4$ 到 $ZZ_2$ 的同态，从映射
  $ phi: ZZ_2 times ZZ_4 -> ZZ_2, quad phi(a,b) = a dot pi(b) $
  出发，其中 $pi: ZZ_4 -> ZZ_2$ 是把输入模 2 约化的映射。读者被鼓励直接验证 $phi$ 的双线性，不过它也可由例 8.28 推出，因为 $pi$ 是 $ZZ$-模同态。给定这一双线性，$phi$ 诱导同态
  $ hat(phi): ZZ_2 times.o_ZZ ZZ_4 -> ZZ_2, $
  $ hat(phi)(a_1 times.o b_1 + dots + a_k times.o b_k) = a_1 pi(b_1) + dots + a_k pi(b_k), $
  由命题 8.29，这是良定义的 $ZZ$-模同态。$hat(phi)$ 良定义这一事实可由以下事实说明：$ZZ_2 times.o_ZZ ZZ_4$ 中相等的元素被映到 $ZZ_2$ 中的同一元素；例如，我们在例 8.25 中看到
  $ 1 times.o 1 = 1 times.o 3 in ZZ_2 times.o_ZZ ZZ_4, $
  而由于 $pi(1) = pi(3) = 1 in ZZ_2$，我们现在由 $hat(phi)$ 的定义观察到
  $ hat(phi)(1 times.o 1) = hat(phi)(1 times.o 3) = 1 in ZZ_2, $
  正如所期望的。$hat(phi)(1 times.o 1) != 0$ 这一事实蕴含 $1 times.o 1 != 0$，于是我们解决了例 8.25 中提出的问题。事实上，由于 $ZZ_2$ 只有两个元素，可得 $hat(phi)$ 是 $ZZ$-模（或等价地，阿贝尔群）的同构。
]

#ex("8.31", title: "$R[x] times.o_R R[y] = R[x,y]$")[
  为考察一个对我们特别相关的例子，让我们从如下 $R$-双线性映射出发，定义从 $R[x] times.o_R R[y]$ 到 $R[x,y]$ 的同态：
  $ phi: R[x] times R[y] -> R[x,y], quad phi(f,g) = f dot g. $
  再次鼓励读者直接验证 $phi$ 的 $R$-双线性，不过它也是例 8.28 的特殊情形。命题 8.29 随即给出同态
  $ hat(phi): R[x] times.o_R R[y] -> R[x,y]. $
  更具体地，同态 $hat(phi)$ 定义为
  $ hat(phi)(f_1 times.o g_1 + dots + f_k times.o g_k) = f_1 g_1 + dots + f_k g_k. $
  例如，我们计算
  $ hat(phi)(x^2 times.o y + x^2 times.o 1) = x^2 y + x^2 quad 和 quad hat(phi)(x^2 times.o (y+1)) = x^2 (y+1). $
  注意到 $x^2 times.o y + x^2 times.o 1 = x^2 times.o (y+1) in R[x] times.o_R R[y]$，我们会预期 $hat(phi)$ 把这些元素映到 $R[x,y]$ 中的同一多项式，而确实有 $x^2 y + x^2 = x^2 (y+1) in R[x,y]$。

  现在考虑映射
  $ R[x,y] -> R[x] times.o_R R[y], quad sum_(i,j) r_(i j) x^i y^j |-> sum_(i,j) r_(i j) x^i times.o y^j. $
  在练习 8.4.2 中，读者被鼓励证明该映射是 $hat(phi)$ 的逆，由此我们得出 $hat(phi)$ 是 $R$-模同构。
]

有了这些例子，让我们转向命题的证明。

#proofof[命题 8.29 的证明][
  首先注意到，若 $hat(phi)$ 存在，则它必然唯一，因为它在任意简单张量上的取值连同线性性决定了它在 $M times.o_R N$ 任意元素上的取值。因此，只需证明 $hat(phi)$ 存在。

  为证明存在性，首先把映射 $phi: M times N -> L$ 通过线性性延拓为映射 $tilde(phi): R(M times N) -> L$。即定义
  $ tilde(phi): R(M times N) -> L, quad a_1 (m_1, n_1) + dots + a_k (m_k, n_k) |-> a_1 dot phi(m_1, n_1) + dots + a_k dot phi(m_k, n_k). $
  这个映射自动是良定义的（因为其定义域没有关系），稍加思考便可令读者信服它是 $R$-模同态。

  现在的断言是：$tilde(phi)$ 的核包含定义 8.19 中的子模 $H$。若如此，则 $tilde(phi)$ 诱导出良定义的 $R$-模同态
  $ hat(phi): (R(M times N)) / H -> L, $
  满足命题的条件。

  为证明该断言，只需证明 $tilde(phi)$ 的核包含 $H$ 的生成元，它们列在定义 8.19 中。确实如此；例如，
  $ tilde(phi)((m, n_1 + n_2) - (m, n_1) - (m, n_2)) = phi(m, n_1 + n_2) - phi(m, n_1) - phi(m, n_2), $
  由 $R$-双线性的定义它等于零，类似论证适用于其他三类生成元。由此可知 $tilde(phi)$ 把 $H$ 的每个生成元都映到零，所以 $H subset.eq ker(tilde(phi))$，从而完成证明。
]

到目前为止，我们已经从张量积 $M times.o_R N$ 构造了 $R$-模同态，但如果 $M$ 与 $N$ 恰好都是 $R$-代数，我们能否从它们的张量积构造 $R$-代数同态？把张量积的模同态延拓为代数同态的关键是如下定义。

#defn("8.32", title: "乘法映射")[
  设 $M, N, L$ 是 $R$-代数。映射
  $ phi: M times N -> L $
  称为乘法的，如果对所有 $m, m' in M$ 与 $n, n' in N$，有
  $ phi(m m', n n') = phi(m,n) phi(m', n'). $
]

例如，由 $phi(f,g) = f g$ 定义的函数 $phi: R[x] times R[y] -> R[x,y]$ 是乘法的，读者可以轻易验证。更一般地，若 $M, N, L$ 是 $R$-代数，$phi_1: M -> L$ 与 $phi_2: N -> L$ 是 $R$-代数同态，则由 $phi(m,n) = phi_1 (m) phi_2 (n)$ 定义的函数 $phi: M times N -> L$ 是乘法的（练习 8.4.1）。

下一个结果把命题 8.29 推广到代数情形。

#prop("8.33", title: "从张量积出发的代数同态")[
  设 $M, N, L$ 是 $R$-代数。若 $phi: M times N -> L$ 是 $R$-双线性且乘法的，则存在唯一的 $R$-代数同态 $hat(phi): M times.o_R N -> L$ 使得
  $ hat(phi)(m times.o n) = phi(m,n). $
]

#proof[
  我们已经知道存在唯一的 $R$-模同态 $hat(phi)$，所以只需证明 $hat(phi)$ 保持乘法。注意到
  $ hat(phi)((m times.o n)(m' times.o n')) = hat(phi)(m m' times.o n n') = phi(m m', n n') = phi(m,n) phi(m', n') = hat(phi)(m times.o n) hat(phi)(m' times.o n'), $
  其中第一个等号使用了 $M times.o_R N$ 中乘法的定义，第二个与第四个等号使用了 $hat(phi)$ 的定义，第三个等号使用了 $phi$ 的乘法性。这一论证证明 $R$-模同态 $hat(phi)$ 保持简单张量的乘法，然后我们可以利用 $hat(phi)$ 的 $R$-线性性延拓到 $M times.o_R N$ 的一般元素的乘法。
]

我们终于能够结束关于典范 $R$-代数同构 $R[x] times.o_R R[y] = R[x,y]$ 的故事了，这一同构为张量积的大部分发展提供了动机；我们在下一个例子中完成这一点。

#ex("8.34", title: "$R[x] times.o_R R[y] = R[x,y]$ 作为 $R$-代数")[
  观察到例 8.31 中的典范双线性映射 $phi: R[x] times R[y] -> R[x,y]$ 是乘法的之后，由命题 8.33 推出 $R$-模同态 $hat(phi)$ 实际上是 $R$-代数同态。此外，我们在例 8.31 中看到 $hat(phi)$ 有逆，因此是 $R$-代数的同构。
]

在 $R = K$ 的特殊情形，上一个例子给出典范 $K$-代数同构
$ K[AA^1] times.o_K K[AA^1] = K[AA^1 times AA^1]. $
因此，提出如下自然推广是否有意义便顺理成章：给定仿射簇 $X$ 与 $Y$，是否有典范的 $K$-代数同构
$ K[X] times.o_K K[Y] = K[X times Y]? $
下一节的目标就是证明情况确实如此。

#unnumhead[8.4 节习题]

#exer("8.4.1")[(a) 设 $M$ 与 $N$ 是 $R$-模，$A$ 是 $R$-代数，并设 $phi_1: M -> A$ 与 $phi_2: N -> A$ 是 $R$-模同态。证明映射
$ phi: M times N -> A, quad phi(m,n) = phi_1 (m) phi_2 (n) $
是 $R$-双线性的。
(b) 进一步假设 $M$ 与 $N$ 是 $R$-代数，且 $phi_1$ 与 $phi_2$ 是 $R$-代数同态。证明 $phi$ 是乘法的。]

#exer("8.4.2")[设 $hat(phi): R[x] times.o_R R[y] -> R[x,y]$ 为例 8.31 中定义的 $R$-模映射。证明映射
$ R[x,y] -> R[x] times.o_R R[y], quad sum_(i,j) r_(i j) x^i y^j |-> sum_(i,j) r_(i j) x^i times.o y^j $
是 $hat(phi)$ 的逆。]

#exer("8.4.3")[证明存在典范 $R$-代数同构
$ R[x_1, dots, x_m] times.o_R R[y_1, dots, y_n] = R[x_1, dots, x_m, y_1, dots, y_n]. $]

#exer("8.4.4")[证明对任意自然数 $a$ 与 $b$，存在典范 $ZZ$-代数同构
$ ZZ_a times.o_ZZ ZZ_b = ZZ_(gcd(a,b)). $
（你可能希望先解决练习 8.3.7。）]

#exer("8.4.5")[设 $V$ 是 $K$ 上基为 ${e_i}_(i in I)$ 的向量空间，$W$ 是 $K$ 上基为 ${f_j}_(j in J)$ 的向量空间。
(a) 证明集合 ${e_i times.o f_j | i in I, j in J}$ 是向量空间 $V times.o_K W$ 的一组基。
(b) 假设 $V$ 与 $W$ 有限维，(a) 部分告诉了你关于向量空间维数 $dim(V)$、$dim(W)$ 与 $dim(V times.o_K W)$ 之间的什么关系？]

#exer("8.4.6")[设 $M$ 与 $N$ 是 $R$-模。证明 $M times.o_R N = N times.o_R M$。]

#exer("8.4.7")[设 $M$ 是 $R$-模。证明 $R times.o_R M = M times.o_R R = M$。]

#exer("8.4.8")[设 $M, M', N$ 是 $R$-模。证明
$ (M plus.o M') times.o_R N = (M times.o_R N) plus.o (M' times.o_R N). $]

#exer("8.4.9")[(a) 证明 $CC times.o_RR RR^n = CC^n$。
(b) 证明 $CC times.o_RR RR[x] = CC[x]$。]

#exer("8.4.10")[设 $R$ 与 $S$ 是环，$R subset.eq S$，其中我们通过 $S$ 中的乘法把 $S$ 视为 $R$-模；设 $M$ 是 $R$-模。证明 $S times.o_R M$（按构造它是 $R$-模）实际上具有 $S$-模结构，其标量乘法由
$ s dot (s_1 times.o m_1 + dots + s_k times.o m_k) = (s s_1) times.o m_1 + dots + (s s_k) times.o m_k $
给出。从 $M$ 到 $S times.o_R M$ 的过渡称为标量扩张，练习 8.4.9 中的两个例子说明了这一点。]

#section[8.5 乘积的坐标环]

我们在第 8.1 节证明了仿射簇的乘积是仿射簇，现在准备用两个因子的坐标环计算这种乘积的坐标环。

#thm("8.35", title: "乘积的坐标环")[
  对任意仿射簇 $X$ 与 $Y$，存在典范的 $K$-代数同构
  $ K[X times Y] = K[X] times.o_K K[Y]. $
]

在证明一般定理之前，让我们回到一个具体例子以重新聚焦目标。

#ex("8.36", title: "$AA^3$ 中抛物线的坐标环")[
  设 $X = V(y - x^2) subset.eq AA^2$，$Y = V(z - 1) subset.eq AA^1$，于是
  $ X times Y = V(y - x^2, z - 1) subset.eq AA^3, $
  是 $AA^3$ 中 $z = 1$ 平面内的一条抛物线。可以直接地或借助零点定理证明
  $ K[X times Y] = (K[x,y,z]) / ⟨y - x^2, z - 1⟩, $
  利用关系 $[y] = [x^2]$ 与 $[z] = 1$ 消去 $y$ 与 $z$ 的所有出现后，我们得出
  $ K[X times Y] tilde.equiv K[x]. $
  另一方面，分别考虑 $X$ 与 $Y$ 的坐标环，我们有
  $ K[X] = (K[x,y]) / ⟨y - x^2⟩ tilde.equiv K[x] quad 和 quad K[Y] = (K[z]) / ⟨z - 1⟩ tilde.equiv K. $
  于是，由练习 8.4.3 或练习 8.4.7 的结果，我们有
  $ K[X] times.o_K K[Y] tilde.equiv K[x] times.o_K K tilde.equiv K[x], $
  因此 $K[X times Y]$ 与 $K[X] times.o_K K[Y]$ 确实同构。
]

#proofof[定理 8.35 的证明][
  设 $X$ 与 $Y$ 是仿射簇。为定义定理 8.35 中的典范同构，考虑函数
  $ phi: K[X] times K[Y] -> K[X times Y], quad phi(F,G) = F times G, $
  其中 $F times G$ 是 $X times Y$ 上由
  $ (F times G)(a,b) = F(a) G(b) $
  给出的函数。

  若 $F$ 与 $G$ 是多项式函数，则 $F times G$ 也是 $X times Y$ 上的多项式函数，读者被鼓励在练习 8.5.1 中验证这一点。此外，$phi$ 是 $K$-双线性且乘法的，因此它诱导 $K$-代数同态
  $ hat(phi): K[X] times.o_K K[Y] -> K[X times Y]. $
  注意 $hat(phi)$ 确实是典范的；特别地，它不依赖于为 $X$ 与 $Y$ 选取仿射空间中的表示。剩下的只需证明 $hat(phi)$ 是双射，由此可知它是同构。

  （满射性）设 $H in K[X times Y]$。选取表示 $X subset.eq AA^m$ 与 $Y subset.eq AA^n$，我们可以把 $H$ 视为多项式函数 $h in K[x_1, dots, x_m, y_1, dots, y_n]$ 在 $X times Y$ 上的限制。写成
  $ h(x,y) = sum_(i=1)^ell f_i (x) g_i (y) $
  其中 $f_1, dots, f_ell in K[x_1, dots, x_m]$，$g_1, dots, g_ell in K[y_1, dots, y_n]$。令 $F_1, dots, F_ell in K[X]$ 为限制 $f_1, dots, f_ell$ 所得的多项式函数，对 $G_1, dots, G_ell in K[Y]$ 类似。则
  $ hat(phi)(sum_(i=1)^ell F_i times.o G_i) = H, $
  只需在任意点 $(a,b) in X times Y$ 处对两边求值即可看出。

  （单射性）假设 $H in K[X] times.o_K K[Y]$ 且 $hat(phi)(H) = 0$；我们必须论证 $H = 0$。注意 $H$ 可以（以多种不同方式）写成简单张量之和：
  $ H = sum_(i=1)^ell F_i times.o G_i. $
  固定 $H$ 的一个使 $ell$ 最小的这种表达式。我们将证明 $ell = 0$，从而 $H = 0$。

  反设 $ell > 0$。这蕴含 $F_ell != 0$，否则我们可以省略 $H$ 表达式中的最后一项，与 $ell$ 的最小性矛盾。于是我们可以选取元素 $a in X$ 使得 $F_ell (a) != 0$。给定 $hat(phi)(H) = 0 in K[X times Y]$，可得对任意 $b in Y$ 有
  $ 0 = hat(phi)(H)(a,b) = sum_(i=1)^ell F_i (a) G_i (b) quad ==> quad 0 = sum_(i=1)^ell F_i (a) G_i in K[Y]. $
  由于 $F_ell (a) != 0$，我们于是可以把 $G_ell in K[Y]$ 重写为
  $ G_ell = - F_ell (a)^(-1) (F_1 (a) G_1 + dots + F_(ell-1) (a) G_(ell-1)). $
  把它代入 $H$ 的表达式并利用张量积关系化简，得到
  $ H = sum_(i=1)^(ell-1) (F_i - F_ell (a)^(-1) F_i (a) F_ell) times.o G_i, $
  与 $ell$ 的最小性矛盾。这一矛盾蕴含 $ell = 0$，完成证明。
]

最后用一个例子进一步说明定理 8.35。

#ex("8.37", title: "$AA^3$ 中抛物线上的多项式函数")[
  回到例 8.36 中的簇 $X times Y$，$K[X times Y]$ 中一个多项式函数的例子可以是
  $ H: X times Y -> K, quad H(a,b,c) = a c + b^2, $
  它是多项式 $h(x,y,z) = x z + y^2$ 的限制。若 $F_1, F_2 in K[X]$ 分别是多项式 $f_1 (x,y) = x$ 与 $f_2 (x,y) = y^2$ 的限制，$G_1, G_2 in K[Y]$ 分别是多项式 $g_1 (z) = z$ 与 $g_2 (z) = 1$ 的限制，则
  $ hat(phi)(F_1 times.o G_1 + F_2 times.o G_2) = H. $
  当然，回忆 $X times Y = V(y - x^2, z - 1)$，我们同样可以把 $H$ 表达为
  $ H(a,b,c) = a + a^4, $
  此时有
  $ hat(phi)((F_1 + F_1^4) times.o 1) = H. $
  这两个看似不同的 $K[X] times.o_K K[Y]$ 中的元素都映到 $H$，反映了它们实际上并无不同：
  $ F_1 times.o G_1 + F_2 times.o G_2 = (F_1 + F_1^4) times.o 1 in K[X] times.o_K K[Y], $
  这可以由 $X$ 与 $Y$ 的定义方程连同张量积关系来验证。
]

#unnumhead[8.5 节习题]

#exer("8.5.1")[设 $X$ 与 $Y$ 是仿射簇，$F in K[X]$ 与 $G in K[Y]$ 是多项式函数。证明函数
$ F times G: X times Y -> K, quad (a,b) |-> F(a) G(b) $
是 $X times Y$ 上的多项式函数。]

#exer("8.5.2")[圆柱面 $V(x^2 + y^2 - 1) subset.eq AA^3$ 的坐标环是什么？分别把它表示为张量积以及 $K[x,y,z]$ 的商。]

#exer("8.5.3")[设 $X subset.eq AA^m$ 是仿射簇，$Y subset.eq AA^n$ 是 $r$ 个点的集合。
(a) 几何地描述 $X times Y subset.eq AA^m times AA^n$。
(b) 证明 $K[Y] tilde.equiv K^r$，并利用练习 8.4.8 与 8.4.7 推出 $K[X times Y]$ 同构于 $r$ 个 $K[X]$ 的直和。
(c) 解释 (a) 中的几何陈述与 (b) 中的代数陈述之间的关系。]

#exer("8.5.4")[设 $X$ 与 $Y$ 是仿射簇，$P: X times Y -> X$ 是投影映射 $P(a,b) = a$。把 $P^*$ 显式地描述为同态
$ K[X] -> K[X] times.o_K K[Y]. $]

#exer("8.5.5")[设 $X, Y, Z$ 是仿射簇，$F: Z -> X$ 与 $G: Z -> Y$ 是多项式映射。定义函数
$ H: Z -> X times Y, quad c |-> (F(c), G(c)). $
(a) 证明 $H$ 是多项式映射。
(b) 把 $H^*$ 显式地描述为同态
$ K[X] times.o_K K[Y] -> K[Z]. $]

#exer("8.5.6")[证明 $K$-代数 $(K[x,y,z]) / ⟨x y, x z, y z⟩$ 不能表示为张量积 $A times.o_K B$，其中 $A$ 与 $B$ 是 $K$-代数且都不等于 $K$。]

#exer("8.5.7")[叙述定理 8.35 关于仿射簇有限乘积的推广，并用归纳法证明一般陈述。]

#exer("8.5.8")[假设 $K$ 代数闭，$A$ 与 $B$ 是有限生成约化 $K$-代数。
(a) 结合命题 8.6 与已学的其他结果，证明若 $A$ 与 $B$ 是整环，则 $A times.o_K B$ 是整环。
(b) 通过论证 $CC times.o_RR CC tilde.equiv CC plus.o CC$ 作为 $RR$-代数成立，且虽然 $CC$ 是整环但 $CC plus.o CC$ 不是，证明当 $K$ 非代数闭时 (a) 的结论可能失效。]

#exer("8.5.9")[通过论证 $K[X]$ 与 $K[Y]$ 的诺特基给出
$ K[X times Y] = K[X] times.o_K K[Y] $
的诺特基，写出命题 8.12 的另一个证明。]
