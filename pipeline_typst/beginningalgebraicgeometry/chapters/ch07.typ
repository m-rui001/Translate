// 第 7 章 光滑性
#import "../style.typ": *
#import "../figures.typ": *

#chapter[第 7 章　光滑性]

#unnumhead[第 7 章学习目标]
#bullist((
  [通过线性化直观地定义仿射簇的切空间。],
  [在例子中计算仿射簇在某点的线性化。],
  [定义并使用向量空间的对偶。],
  [用坐标环内蕴地刻画切空间。],
  [描述仿射簇的维数与其切空间维数之间的关系。],
  [判断仿射簇的光滑点与奇异点。]
))

本书中描绘的仿射簇图像很有可能把你带回了学习微积分的美好时光。你大概记得在微积分课上计算导数与切空间，也可能记得导数与切空间提供了一种刻画图形何处具有“奇点”的方式。例如，绝对值函数 $f(x) = |x|$ 的导数在 $x = 0$ 处不存在，这对应于图像在 $x = 0$ 上方有一个“角”的几何观察。本章的目标是引入代数几何的“微积分”；特别地，我们旨在发展线性化与切空间的概念，并用它们精确地定义仿射簇的奇异点。

我们在第 7.1 节通过定义切空间开始本章。给定仿射簇 $X subset.eq AA^n$ 与点 $bold(a) in X$，切空间 $T_bold(a) X$ 是 $K^n$ 的向量子空间，其元素在几何上可以看作在 $bold(a)$ 处与 $X$ 相切的向量。然而这一视角是外蕴的：它依赖于把 $X$ 看作位于某个特定仿射空间内部。我们在第 7.2 与 7.3 节纠正这一情形，引入向量空间对偶的关键思想，然后用它建立切空间在坐标环 $K[X]$ 中的内蕴解释。特别地，这意味着同构的仿射簇在对应点处有同构的切空间。

切空间 $T_bold(a) X$ 作为向量空间的维数总以 $X$ 的维数为下界，正如我们在第 7.4 节证明的。簇中切空间维数与簇维数相同的点是簇的光滑点，而切空间维数变得大于簇维数的特殊点是奇异点。我们在第 7.5 节讨论光滑点与奇异点的性质，以此结束本章。

#section[7.1　线性化与切空间]

切线与切平面在大多数单变量和多变量微积分课程中扮演主角。在这些课程中，人们通常从用极限定义导数开始，然后用极限定义推导标准的求导法则。例如，标准求导法则之一指出，对任意 $k in NN$，$x^k$ 的导数是 $k x^(k-1)$。由于极限在一般基域 $K$ 上没有意义，我们在代数几何中讨论切触的起点不是极限，而是多项式的求导法则。

我们假定读者熟悉多变量多项式求导的标准法则，并把这些公式推广到任意环 $R$。换言之，若
$ f = a_m x^m + a_(m-1) x^(m-1) + dots.c + a_1 x + a_0 in R[x], $
则 $f$ 关于 $x$ 的导数定义为
$ (partial f)/(partial x) = m a_m x^(m-1) + (m - 1) a_(m-1) x^(m-2) + dots.c + a_1 in R[x], $
其中 $m a_m$ 指把 $a_m$ 自身相加 $m$ 次。若 $f in R[x_1, dots, x_n]$ 是多变量多项式，则可以对每个变量 $x_i$ 定义偏导数 $partial f \/ partial x_i$：把 $f$ 看作 $R'[x_i]$ 的元素求导，其中
$ R' = R[x_1, dots, x_(i-1), x_(i+1), dots, x_n]. $

用这些偏导数，我们发展切空间所需的关键定义如下。

#defn("7.1", title: [多项式在某点的线性化], [
  若 $f in K[x_1, dots, x_n]$ 且 $bold(a) = (a_1, dots, a_n) in AA^n$，则 $f$ 在 $bold(a)$ 处的*线性化*定义为
  $ L_bold(a) f = f(bold(a)) + sum_(i=1)^n (partial f)/(partial x_i)(bold(a)) dot (x_i - a_i) in K[x_1, dots, x_n]. $
])

我们注意 $(partial f)/(partial x_i) in K[x_1, dots, x_n]$ 是多项式，而 $(partial f)/(partial x_i)(bold(a)) in K$ 表示该多项式在 $bold(a)$ 处的求值，所以 $L_bold(a) f in K[x_1, dots, x_n]$ 是一次多项式。在多变量微积分中（即当 $K = RR$ 时），$f$ 在 $bold(a)$ 处的线性化被引入为最接近地逼近 $f$ 在 $bold(a)$ 附近行为的线性函数，有时称为 $f$ 在 $bold(a)$ 处的线性近似。

仿射簇在某点的线性化定义为零点理想中所有多项式的线性化的零点集。

#defn("7.2", title: [仿射簇在某点的线性化], [
  设 $X subset.eq AA^n$ 是仿射簇，$bold(a) in X$。$X$ 在 $bold(a)$ 处的*线性化*是
  $ L_bold(a) X = V({L_bold(a) f | f in I(X)}) subset.eq AA^n. $
])

鼓励读者验证（习题 7.1.1）：若 $I(X) = ⟨f_1, dots, f_m⟩$，则
$ L_bold(a) X = V(L_bold(a) f_1, dots, L_bold(a) f_m). $
由于每个零点理想都是有限生成的，这意味着线性化总可以由有限个一次多项式定义。我们还注意，每个 $L_bold(a) f_i$ 定义中的初始项 $f_i(bold(a))$ 为零，因为 $f_i in I(X)$ 且 $bold(a) in X$。

让我们考虑几个线性化的例子。

#ex("7.3", title: [抛物线的线性化], [
  考虑抛物线 $X = V(y - x^2) subset.eq AA^2$，其零点理想为 $I(X) = ⟨y - x^2⟩$。为计算原点处的线性化，必须计算生成元 $f = y - x^2$ 在 $bold(a) = (0, 0)$ 处的线性化。由定义，
  $ L_bold(a) f = 0(x - 0) + 1(y - 0) = y. $
  因此抛物线在原点处的线性化是 $x$-轴：$L_bold(a) X = V(y)$。

  另一方面，若考虑点 $bold(b) = (1, 1)$，则计算
  $ L_bold(b) f = -2(x - 1) + 1(y - 1) = -2 x + y + 1. $
  由此看到抛物线在 $(1, 1)$ 处的线性化是 $L_bold(b) X = V(-2 x + y + 1)$。我们在下图中描绘了这两个线性化，这与微积分的直觉一致。
])

#fig("7.1", [抛物线 $V(y-x^2)$ 在原点与在 $(1,1)$ 处的线性化], fig-7-1())

#ex("7.4", title: [球面的线性化], [
  考虑球面 $Y = V(x^2 + y^2 + z^2 - 1) subset.eq AA_CC^3$，其零点理想 $I(Y)$ 由 $g = x^2 + y^2 + z^2 - 1$ 生成。为计算 $bold(a) = (0, 0, -1) in Y$ 处的线性化，先计算生成元的线性化：
  $ L_bold(a) g = 0(x - 0) + 0(y - 0) + (-2)(z + 1) = -2(z + 1). $
  由此看到 $L_bold(a) Y = V(-2(z + 1)) = V(z + 1)$，即包含 $bold(a)$ 且平行于 $x y$-平面的平面。

  另一方面，若考虑点 $bold(b) = (1\/sqrt(3), 1\/sqrt(3), 1\/sqrt(3)) in Y$，则生成元的线性化为
  $ L_bold(b) g = 2/sqrt(3) (x + y + z - sqrt(3)). $
  因此有
  $ L_bold(b) Y = V(x + y + z - sqrt(3)). $
  这些线性化在实数上描绘于图中，同样与微积分的直觉一致。
])

#fig("7.2", [球面 $V(x^2+y^2+z^2-1)$ 在 $(0,0,-1)$ 与在 $(1\/sqrt(3), 1\/sqrt(3), 1\/sqrt(3))$ 处的切平面], image("../figures/fig-45.png", width: 34%))

#ex("7.5", title: [尖点的线性化], [
  考虑簇 $X = V(x^2 - y^3) subset.eq AA^2$，下图在 $RR$ 上描绘。如你所见，这条曲线在原点处有一个“尖点”，而在其他所有点看起来“光滑”。这一几何观察反映在线性化中：鼓励读者在习题 7.1.3 中验证，$X$ 在原点处的线性化是二维的（整个 $AA^2$），而在任何其他点处的线性化是一维的。我们将在第 7.5 节看到，线性化的维数是检测簇中“奇异”点的一种方式，例如 $X$ 中的尖点。
])

#fig("7.4", [尖点曲线 $V(x^2-y^3)$ 在原点处的线性化为整个平面 $AA^2$], image("../figures/fig-48.svg", width: 36%))

我们现在用线性化的概念定义切空间。

#defn("7.6", title: [某点的切向量与切空间], [
  设 $X subset.eq AA^n$ 是仿射簇，$bold(a) = (a_1, dots, a_n) in X$。对任意 $bold(b) = (b_1, dots, b_n) in L_bold(a) X$，与 $bold(b)$ 相伴的*切向量*定义为
  $ arrow(bold(a) bold(b)) = (b_1 - a_1, dots, b_n - a_n) in K^n. $
  $X$ 在 $bold(a)$ 处的*切空间*是切向量的集合：
  $ T_bold(a) X = {arrow(bold(a) bold(b)) | bold(b) in L_bold(a) X} subset.eq K^n. $
])

通常把切向量 $arrow(bold(a) bold(b))$ 在几何上看作线性化 $L_bold(a) X$ 内从 $bold(a)$ 指向 $bold(b)$ 的箭头。回到例 7.4 的单位球面并取 $bold(a) = (0, 0, -1)$，我们可以把一些切向量的例子想象为下图所画。

#fig("7.3", [单位球面在 $bold(a) = (0,0,-1)$ 处的切平面及切向量], image("../figures/fig-47.png", width: 34%))

此时读者可能（有理由地）对 $L_bold(a) X$ 与 $T_bold(a) X$ 的区别感到困惑——这两个对象感觉非常相似。事实上，自然函数
$ L_bold(a) X -> T_bold(a) X, quad bold(b) |-> arrow(bold(a) bold(b)), $
是双射，作为集合把 $L_bold(a) X$ 与 $T_bold(a) X$ 等同起来。那么为什么给这两个相似的对象不同名称与记号？原因是我们把 $L_bold(a) X$ 看作几何对象——由 $AA^n$ 中的点组成的仿射簇——而把 $T_bold(a) X$ 看作代数对象——由 $K^n$ 中的向量组成。事实上，正如我们将看到的，集合 $T_bold(a) X$ 是 $K^n$ 的向量子空间，这一关键事实使我们能用线性代数的标准工具研究切空间。

在讨论为什么切空间是 $K^n$ 的向量子空间之前，我们先讨论用梯度向量对 $T_bold(a) X$ 的一个有用重新解释。

#defn("7.7", title: [梯度向量], [
  对任意 $bold(a) in AA^n$ 与 $f in K[x_1, dots, x_n]$，$f$ 在 $bold(a)$ 处的*梯度*是向量
  $ nabla f(bold(a)) = ((partial f)/(partial x_1)(bold(a)), dots, (partial f)/(partial x_n)(bold(a))) in K^n. $
])

下一个结果用梯度向量刻画切空间，类似于多变量微积分中通常计算切平面的方式。

#prop("7.8", title: [切空间的梯度刻画], [
  设 $X subset.eq AA^n$ 是仿射簇，$bold(a) in X$。则
  $ T_bold(a) X = {bold(v) in K^n | nabla f(bold(a)) dot bold(v) = 0 "对所有" f in I(X)}. $
])

#proof[
  设 $bold(v) = (v_1, dots, v_n) in K^n$。由 $T_bold(a) X$ 的定义，我们看到 $bold(v) in T_bold(a) X$ 当且仅当对某个 $bold(b) in L_bold(a) X$ 有 $bold(v) = arrow(bold(a) bold(b))$。展开可知这等价于要求 $bold(b) = (v_1 + a_1, dots, v_n + a_n) in L_bold(a) X$。由 $L_bold(a) X$ 的定义，$bold(b) in L_bold(a) X$ 当且仅当对所有 $f in I(X)$，
  $ 0 = L_bold(a) f(bold(b)) = sum_(i=1)^n [(partial f)/(partial x_i)(bold(a))](b_i - a_i) = nabla f(bold(a)) dot bold(v). $
  因此 $bold(v) in T_bold(a) X$ 当且仅当对所有 $f in I(X)$ 有 $nabla f(bold(a)) dot bold(v) = 0$。
]

#sidenote[命题 7.8 中出现的“$dot$”是标准点积。]

如同 $L_bold(a) X$ 的情形，鼓励读者验证：若我们有有限生成集 $I(X) = ⟨f_1, dots, f_m⟩$，则命题 7.8 中的消失条件只需在生成元上检查：
$ T_bold(a) X = {bold(v) in K^n | nabla f_i(bold(a)) dot bold(v) = 0 "对所有" i = 1, dots, m}. $

作为命题 7.8 的推论，我们现在证明 $T_bold(a) X$ 是向量空间。

#cor("7.9", title: [切空间是向量空间], [
  设 $X subset.eq AA^n$ 是仿射簇，$bold(a) in X$。切空间 $T_bold(a) X$ 是 $K^n$ 的向量子空间。
])

#proof[
  首先注意 $bold(0) in T_bold(a) X$，所以检查 $T_bold(a) X$ 是子空间就归结为验证它对运算封闭。设 $bold(v), bold(w) in T_bold(a) X$，$r in K$；必须检查 $bold(v) - r bold(w) in T_bold(a) X$。对任意 $f in I(X)$，有
  $ nabla f(bold(a)) dot (bold(v) - r bold(w)) = nabla f(bold(a)) dot bold(v) - r nabla f(bold(a)) dot bold(w) = 0, $
  其中第一个等号来自点积的线性性，第二个等号来自命题 7.8 以及 $bold(v), bold(w) in T_bold(a) X$ 的假设。因此由命题 7.8，$bold(v) + r bold(w) in T_bold(a) X$，完成证明。
]

从仿射簇 $X subset.eq AA^n$ 与点 $bold(a) in X$ 开始，我们现在定义了向量空间 $T_bold(a) X subset.eq K^n$。然而我们给出的 $T_bold(a) X$ 的定义是外蕴的：它严重依赖于包含 $X subset.eq AA^n$。在第 7.3 节，我们的主要目标是给出 $T_bold(a) X$ 的内蕴刻画，它只依赖于 $K$-代数 $K[X]$ 以及在 $bold(a)$ 处消失的 $X$ 上多项式函数组成的极大理想 $I_bold(a) subset.eq K[X]$。这一刻画将用向量空间对偶的线性代数概念给出，所以我们必须先在下一节绕一小段路讨论向量空间对偶的概念。

#unnumhead[第 7.1 节习题]

#exer("7.1.1")[
  设 $X subset.eq AA^n$ 是仿射簇，$bold(a) in X$，$I(X) = ⟨f_1, dots, f_m⟩$。\
  (a) 证明 $L_bold(a) X = V(L_bold(a) f_1, dots, L_bold(a) f_m)$。\
  (b) 证明 $T_bold(a) X = {bold(v) in K^n | nabla f_i(bold(a)) dot bold(v) = 0 "对所有" i = 1, dots, m}$。
]
#exer("7.1.2")[
  给出一个仿射簇 $X = V(f) subset.eq AA^n$ 的例子，使得 $L_bold(a) X != V(L_bold(a) f)$。换言之，计算线性化时，仅使用定义多项式不够；需要零点理想的生成元。
]
#exer("7.1.3")[
  设 $X = V(x^2 - y^3) subset.eq AA^2$。证明在 $(0, 0)$ 处的线性化是二维的，而在任何其他点处的线性化是一维的。
]
#exer("7.1.4")[
  设 $X = V(x^2 + y^2 - z) subset.eq AA^3$。\
  (a) 在 $RR$ 上画出 $X$ 的图像。\
  (b) 证明在 $(0, 0, 0)$ 处的线性化是三维的，而在 $X$ 的任何其他点处的线性化是二维的。
]
#exer("7.1.5")[
  对任意仿射簇 $X subset.eq AA^n$ 与 $bold(a) in X$，证明
  $ dim(T_bold(a) X) = dim(L_bold(a) X), $
  其中左边是作为向量空间的维数，右边是作为仿射簇的维数。
]

#section[7.2　向量空间的对偶]

本节介绍关于向量空间对偶的关键概念，我们研究内蕴切空间需要它们；讨论的高潮是每个有限维向量空间典范同构于其双对偶。

我们从向量空间对偶的定义开始，它简单地收集从向量空间到基域的所有线性映射。

#defn("7.10", title: [向量空间的对偶], [
  设 $V$ 是向量空间。$V$ 的*对偶*，记作 $V^*$，是从 $V$ 到 $K$ 的所有线性函数 $phi: V -> K$ 的集合。
])

我们注意 $V^*$ 本身是向量空间，关于到基域 $K$ 的函数的通常加法与数乘（习题 7.2.1）。此外，给定 $V$ 的基，$V^*$ 上有自然的“对偶”基。下面给出的定义依赖于如下事实：任何线性函数 $V -> K$ 都由它在 $V$ 的基元素上的值唯一决定。

#defn("7.11", title: [基的对偶], [
  若 $V$ 是有限维向量空间，基为大小为 $n$ 的 ${bold(v)_1, dots, bold(v)_n}$，则 ${bold(v)_1, dots, bold(v)_n}$ 的*对偶*是由
  $ bold(v)_i^*(bold(v)_j) = cases(1 & i = j, 0 & i != j) $
  决定的函数集合 ${bold(v)_1^*, dots, bold(v)_n^*} subset.eq V^*$。
])

让我们考虑一个具体例子。

#ex("7.12", title: [$K^2$ 的基的对偶], [
  设 $V = K^2$，考虑由两个向量
  $ bold(v)_1 = (1, 1), quad bold(v)_2 = (1, -1) $
  构成的基。注意 $bold(v)_1^*: V -> K$ 把 $(1, 1)$ 送到 $1$、把 $(1, -1)$ 送到 $0$，而 $bold(v)_2^*$ 把 $(1, 1)$ 送到 $0$、把 $(1, -1)$ 送到 $1$。因此给定任意 $(a, b) in K^2$，写
  $ (a, b) = (a + b)/2 (1, 1) + (a - b)/2 (1, -1) $
  说明
  $ bold(v)_1^*(a, b) = (a + b)/2 quad "且" quad bold(v)_2^*(a, b) = (a - b)/2. $
])

正如人们可能预期的，$V$ 的基的对偶是 $V^*$ 的基，正如我们现在验证的。

#prop("7.13", title: [基的对偶是基], [
  若 $V$ 是基为大小为 $n$ 的 ${bold(v)_1, dots, bold(v)_n}$ 的向量空间，则 ${bold(v)_1^*, dots, bold(v)_n^*}$ 是 $V^*$ 的基。
])

#proof[
  我们证明 ${bold(v)_1^*, dots, bold(v)_n^*}$ 线性无关且张成 $V^*$。

  为证明线性无关，设 $a_1 bold(v)_1^* + dots.c + a_n bold(v)_n^* = 0$ 对某些 $a_1, dots, a_n in K$ 成立。在 $bold(v)_i$ 处求值，有
  $ 0 = (a_1 bold(v)_1^* + dots.c + a_n bold(v)_n^*)(bold(v)_i) = a_i. $
  因此 $a_1 = dots.c = a_n = 0$，说明 ${bold(v)_1^*, dots, bold(v)_n^*}$ 线性无关。

  为证明 ${bold(v)_1^*, dots, bold(v)_n^*}$ 张成 $V^*$，设 $phi in V^*$，即 $phi: V -> K$ 是线性函数。考虑线性组合 $phi(bold(v)_1) bold(v)_1^* + dots.c + phi(bold(v)_n) bold(v)_n^*$，注意对每个 $j = 1, dots, n$，$bold(v)_1^*, dots, bold(v)_n^*$ 的定义蕴含
  $ (phi(bold(v)_1) bold(v)_1^* + dots.c + phi(bold(v)_n) bold(v)_n^*)(bold(v)_j) = phi(bold(v)_j). $
  由于 ${bold(v)_1, dots, bold(v)_n}$ 是 $V$ 的基，而线性函数 $phi(bold(v)_1) bold(v)_1^* + dots.c + phi(bold(v)_n) bold(v)_n^*$ 与 $phi$ 在每个基元素上一致，可知 $phi = phi(bold(v)_1) bold(v)_1^* + dots.c + phi(bold(v)_n) bold(v)_n^*$。由于 $phi$ 任意，这说明 ${bold(v)_1^*, dots, bold(v)_n^*}$ 张成 $V^*$。
]

#sidenote[注意命题 7.13 对无限维向量空间失效；见习题 7.2.3。]

上一个结果蕴含有限维向量空间的对偶本身是相同维数的有限维向量空间。特别地，给定 $V$ 的基，存在同构 $V tilde.equiv V^*$，把基的每个元素送到对偶基的对应元素。这提出一个重要问题：这个同构是否与基无关？答案是否定的，如下一个例子所示。

#ex("7.14", title: [不同基定义不同的同构 $V tilde.equiv V^*$], [
  设 $V = K^2$，考虑由下列两对元素给出的两个基：
  $ bold(v)_1 = (1, 0), bold(v)_2 = (0, 1) quad "与" quad bold(w)_1 = (1, 0), bold(w)_2 = (1, 1). $
  可验证 ${bold(v)_1, bold(v)_2}$ 的对偶基由
  $ bold(v)_1^*(a, b) = a quad "与" quad bold(v)_2^*(a, b) = b $
  给出，而 ${bold(w)_1, bold(w)_2}$ 的对偶基由
  $ bold(w)_1^*(a, b) = a - b quad "与" quad bold(w)_2^*(a, b) = b $
  给出。特别地，由于 $bold(v)_1 = bold(w)_1$ 但 $bold(v)_1^* != bold(w)_1^*$，我们得出把 $bold(v)_1, bold(v)_2$ 送到 $bold(v)_1^*, bold(v)_2^*$ 的同构 $V -> V^*$ 与把 $bold(w)_1, bold(w)_2$ 送到 $bold(w)_1^*, bold(w)_2^*$ 的同构不同。
])

虽然我们现在看到了如何从基的选择构造 $V$ 与 $V^*$ 之间的同构，上一个例子表明这些同构对不同的基选择一般不同。事实上，无论如何尝试，都不可能在不作某种外在选择（如基的选择）的情况下构造非零向量空间与其对偶之间的同构。因此，取第二次对偶后我们发现 $V$ 与 $(V^*)^*$ 之间存在典范同构，可能有点令人惊讶。

#sidenote[我们通常把 $(V^*)^*$ 称为 $V$ 的“双对偶”。]

#thm("7.15", title: [$V = (V^*)^*$], [
  若 $V$ 是有限维向量空间，则 $V$ 与 $(V^*)^*$ 之间存在典范同构。
])

#proof[
  定义 $omega: V -> (V^*)^*$ 为把 $V$ 中向量 $bold(v)$ 送到 $V^*$ 上相应“求值函数”的函数，该函数由
  $ "ev"_bold(v): V^* -> K, quad phi |-> phi(bold(v)) $
  定义。稍加思考可知对每个 $a in K$ 与 $bold(v), bold(w) in V$ 有 $"ev"_(a bold(v) + bold(w)) = a "ev"_bold(v) + "ev"_bold(w)$；换言之，$omega$ 是线性映射。注意线性映射 $omega$ 确实是典范定义的，因为 $omega$ 的定义中不需要任何外在选择（如基的选择）。

  剩下证明 $omega$ 是同构，我们通过选择基来做。设 $V$ 的维数为 $n$，${bold(v)_1, dots, bold(v)_n} subset.eq V$ 是 $V$ 的基。求值函数 $"ev"_(bold(v)_i)$ 在对偶基元素 $bold(v)_j^* in V^*$ 上求值给出
  $ "ev"_(bold(v)_i)(bold(v)_j^*) = bold(v)_j^*(bold(v)_i) = cases(1 & i = j, 0 & i != j). $
  换言之，这说明 ${"ev"_(bold(v)_1), dots, "ev"_(bold(v)_n)}$ 是对偶基 ${bold(v)_1^*, dots, bold(v)_n^*}$ 的对偶基，因而由命题 7.13 是基。由于 $omega$ 是线性映射，把 $V$ 的基送到 $(V^*)^*$ 的基，标准的线性代数考虑于是蕴含 $omega$ 是同构。
]

#sidenote[我们注意 $omega: V -> (V^*)^*$ 对任何向量空间 $V$ 都是单射，但只有当 $dim(V) < infinity$ 时才是满射。]

现在我们已经熟悉向量空间的对偶（以及双对偶），在下一节回到切空间的主题，发展不依赖于仿射簇如何位于仿射空间中的切空间内蕴描述。

#unnumhead[第 7.2 节习题]

#exer("7.2.1")[
  设 $V$ 是向量空间。证明 $V^*$ 也是向量空间。
]
#exer("7.2.2")[
  给出 $K^2$ 的不同基 ${bold(v)_1, bold(v)_2}$ 与 ${bold(w)_1, bold(w)_2}$ 的例子，使得由 $bold(v)_i |-> bold(v)_i^*$ 与 $bold(w)_i |-> bold(w)_i^*$ 给出的同构 $V -> V^*$ 相同。
]
#exer("7.2.3")[
  考虑无限维向量空间 $K[x]$ 及基 ${1, x, x^2, x^3, dots}$。证明线性映射 $K[x] -> K$，$f |-> f(1)$ 不在 $1^*, x^*, (x^2)^*, (x^3)^*, dots$ 的张成中。
]
#exer("7.2.4")[
  设 $V$ 是向量空间，$W$ 是线性映射 $K -> V$ 的集合。证明 $V$ 与 $W$ 是典范同构的向量空间。
]
#exer("7.2.5")[
  设 $V$ 与 $W$ 是向量空间，$W$ 有限维且 ${bold(w)_1, dots, bold(w)_n}$ 是 $W$ 的基。构造 $(V^*)^n$ 与线性映射 $V -> W$ 的向量空间之间的同构。
]
#exer("7.2.6")[
  设 $V$ 与 $W$ 是向量空间。给定线性映射 $phi: V -> W$，定义 $phi$ 的对偶为
  $ phi^*: W^* -> V^*, quad psi |-> psi compose phi. $\
  (a) 解释为什么对任意线性映射 $phi: V -> W$ 与 $psi in W^*$ 有 $psi compose phi in V^*$。\
  (b) 证明 $phi^*$ 是线性映射。\
  (c) 设 $V$ 与 $W$ 有限维。证明 $(phi^*)^* = phi$。
]

#section[7.3　由坐标环刻画切空间]

在本节中，我们的目标是纯粹用坐标环 $K[X]$ 重新解释切空间 $T_bold(a) X$。这种内蕴描述的一个有用推论是它将推出切空间在同构下保持。换言之，若 $F: X -> Y$ 是同构且 $bold(a) in X$，则可以得出 $T_bold(a) X$ 与 $T_(F(bold(a))) Y$ 是同构向量空间。

为开始切空间的内蕴描述，我们首先需要一种内蕴地思考点 $bold(a) in X$ 的方式。给定 $bold(a) in X$，定义
$ I_bold(a) = {F in K[X] | F(bold(a)) = 0} subset.eq K[X]. $
由定义我们看到 $I_bold(a)$ 是 $K[X]$ 的子集。然而还有更多：$I_bold(a)$ 是 $K[X]$ 中的极大理想，鼓励读者在习题 7.3.1 中验证。注意 $I_bold(a)$ 是内蕴定义的，不涉及 $X$ 所位于的环境仿射空间。

为获得 $I_bold(a)$ 更具体的描述，考虑 $K[X]$ 的（外蕴）商描述。更具体地说，设 $X subset.eq AA^n$，从而可写 $K[X] = K[x_1, dots, x_n]\/I(X)$，$bold(a) = (a_1, dots, a_n) in X$；对任意 $F in K[X]$，可写 $F = [f]$ 对某个 $f in K[x_1, dots, x_n]$ 成立。则 $F in I_bold(a)$ 当且仅当 $f(bold(a)) = 0$。由于每个在 $bold(a)$ 处消失的多项式都可以写成
$ f = (x_1 - a_1) f_1 + dots.c + (x_n - a_n) f_n $
对某些 $f_1, dots, f_n in K[x_1, dots, x_n]$ 成立，可知
#eqn("7.16")[$ I_bold(a) = ⟨[x_1 - a_1], dots, [x_n - a_n]⟩ subset.eq frac(K[x_1, dots, x_n], I(X)). $]
注意 $I_bold(a)$ 自然可以看作向量空间：两个在 $bold(a)$ 处消失的函数之和仍在 $bold(a)$ 处消失，在 $bold(a)$ 处消失的函数乘以标量仍在 $bold(a)$ 处消失。

现在考虑理想 $I_bold(a)^2 = I_bold(a) dot I_bold(a)$，即 $I_bold(a)$ 与自身的理想积。利用 (7.16) 中 $I_bold(a)$ 的生成元，可知
#eqn("7.17")[$ I_bold(a)^2 = ⟨[(x_i - a_i)(x_j - a_j)] | 1 <= i, j <= n⟩ subset.eq I_bold(a). $]
注意 $I_bold(a)^2$ 是 $I_bold(a)$ 的向量子空间，所以可以考虑向量空间商 $I_bold(a) / I_bold(a)^2$。用 (7.16) 中的生成元表示，这个商是有限维的，由线性函数 $[x_i - a_i]$ 张成（习题 7.3.2）：
$ I_bold(a) / I_bold(a)^2 = K{[x_1 - a_1], dots, [x_n - a_n]}. $

本节的主要结果是下面的定理，它把有限维向量空间 $I_bold(a) / I_bold(a)^2$ 解释为切空间 $T_bold(a) X$ 的对偶。

#thm("7.18", title: [$I_bold(a) / I_bold(a)^2 = (T_bold(a) X)^*$], [
  设 $X subset.eq AA^n$ 是仿射簇，$bold(a) in X$。则存在典范的向量空间同构
  $ I_bold(a) / I_bold(a)^2 = (T_bold(a) X)^*. $
])

在给出证明之前，让我们探究几个熟悉的切空间例子，以帮助解析定理 7.18 中出现的新思想。

#ex("7.19", title: [抛物线的切空间], [
  考虑抛物线 $X = V(y - x^2) subset.eq AA^2$，令 $bold(a) = (0, 0)$。在例 7.3 中，我们计算出 $X$ 有一维线性化 $L_bold(a) X$，因而有一维切空间 $T_bold(a) X$。由定理 7.18，于是 $I_bold(a) / I_bold(a)^2$ 应当是一维向量空间。为显式确认这一点，注意
  $ I_bold(a) = ⟨[x], [y]⟩ = K{[x], [y], [x^2], [x y], [y^2], [x^3], [x^2 y], [x y^2], [y^3], dots} subset.eq K[X] $
  以及
  $ I_bold(a)^2 = ⟨[x^2], [x y], [y^2]⟩ = K{[x^2], [x y], [y^2], [x^3], [x^2 y], [x y^2], [y^3], dots} subset.eq K[X]. $
  观察到在 $K[X]$ 中 $[y] = [x^2]$，于是看到除 $[x]$ 外，$I_bold(a)$ 的每个生成元也出现在 $I_bold(a)^2$ 中。因此 $I_bold(a) / I_bold(a)^2 = K{[x]}$，它是 $K$ 上的一维向量空间，正如预期。此外注意函数 $[x] in K[X]$ 给出线性化 $L_bold(a) X = V(y) subset.eq AA^2$ 上的线性函数；把 $L_bold(a) X = {(a, 0) | a in K}$ 与 $T_bold(a) X = K$ 等同后，我们可以自然地把向量空间 $I_bold(a) / I_bold(a)^2 = K{[x]}$ 与对偶空间 $(T_bold(a) X)^*$ 等同。
])

#ex("7.20", title: [尖点的切空间], [
  如例 7.5，考虑尖点 $X = V(x^2 - y^3) subset.eq AA^2$，令 $bold(a) = (0, 0)$。在习题 7.1.3 中鼓励读者证明 $X$ 有二维线性化 $L_bold(a) X = AA^2$，因而有二维切空间 $T_bold(a) X = K^2$。由定理 7.18，于是 $I_bold(a) / I_bold(a)^2$ 应当是二维向量空间。

  为显式确认这一预期，我们完全如上一个例子计算 $I_bold(a)$ 与 $I_bold(a)^2$，但注意到与上一个例子不同，$[x]$ 与 $[y]$ 在商 $I_bold(a) / I_bold(a)^2$ 中保持线性无关。因此 $I_bold(a) / I_bold(a)^2 = K{[x], [y]}$ 是二维向量空间；把 $L_bold(a) X = AA^2$ 与 $T_bold(a) X = K^2$ 等同后，我们可以自然地把向量空间 $I_bold(a) / I_bold(a)^2 = K{[x], [y]}$ 看作对偶空间 $(T_bold(a) X)^*$。
])

#proofof([定理 7.18 的证明])[
  我们定义典范满射线性映射
  $ phi: I_bold(a) -> (T_bold(a) X)^* $
  并证明 $"ker"(phi) = I_bold(a)^2$。为定义 $phi$，设 $F in I_bold(a)$，写 $F = [f]$ 对某个 $f in K[x_1, dots, x_n]$ 成立。定义 $phi(F)$ 为线性映射
  $ phi(F): T_bold(a) X -> K, quad bold(v) |-> nabla f(bold(a)) dot bold(v). $
  当然，我们应当担心这个定义依赖于代表元 $f$ 的选择。然而由命题 7.8，可以推出（习题 7.3.3）
  $ [f] = [g] ==> nabla f(bold(a)) dot bold(v) = nabla g(bold(a)) dot bold(v) "对所有" bold(v) in T_bold(a) X, $
  所以 $phi(F) in (T_bold(a) X)^*$ 与代表元 $f$ 的选择无关。为检查 $phi$ 线性，需要对任意 $F, G in K[X]$ 与 $r in K$ 有 $phi(F + r G) = phi(F) + r phi(G)$；这来自导数的线性性（习题 7.3.4）。因此剩下证明 $phi$ 满射且 $"ker"(phi) = I_bold(a)^2$。

  为证明 $phi$ 满射，设 $rho: T_bold(a) X -> K$ 是线性映射，并把它延拓为线性映射 $rho: K^n -> K$。定义一次多项式
  $ f = rho(bold(e)_1)(x_1 - a_1) + dots.c + rho(bold(e)_n)(x_n - a_n) in K[x_1, dots, x_n], $
  其中 $bold(e)_1, dots, bold(e)_n$ 是 $K^n$ 的标准基向量；注意 $[f] in I_bold(a)$。我们断言 $phi([f]) = rho$。展开定义，我们看到对所有 $i = 1, dots, n$ 有 $nabla f(bold(a)) dot bold(e)_i = rho(bold(e)_i)$。由于 $T_bold(a) X subset.eq K^n$ 上的线性映射由任意延拓在标准基向量上的值唯一决定，对所有 $bold(v) in T_bold(a) X$ 有 $nabla f(bold(a)) dot bold(v) = rho(bold(v))$，于是 $phi([f]) = rho$。因此 $phi$ 满射。

  为证明 $"ker"(phi) = I_bold(a)^2$，首先设 $F in I_bold(a)^2$。由方程 (7.17)，$F = [f]$，其中 $f$ 形如
  $ f = sum_(i,j=1)^n (x_i - a_i)(x_j - a_j) f_(i,j) quad "对某些" f_(i,j) in K[x_1, dots, x_n]. $
  用乘积法则计算 $f$ 的导数，可算得 $nabla f(bold(a)) = 0$，从而 $F in "ker"(phi)$。因此 $I_bold(a)^2 subset.eq "ker"(phi)$。

  为证明另一个包含，设 $F in "ker"(phi)$，写 $F = [f]$ 对某个 $f in K[x_1, dots, x_n]$ 成立。$F in "ker"(phi)$ 的假设意味着
  $ nabla f(bold(a)) dot bold(v) = 0 quad "对所有" bold(v) in T_bold(a) X. $
  参照生成元 $I(X) = ⟨g_1, dots, g_m⟩$ 的选择，命题 7.8 与线性代数考虑（习题 7.3.5）于是蕴含
  $ nabla f(bold(a)) = sum_(i=1)^m a_i nabla g_i(bold(a)) $
  对某些 $a_1, dots, a_m in K$ 成立。由于梯度对多项式线性作用且 $I(X)$ 对取线性组合封闭，我们看到
  $ nabla f(bold(a)) = nabla g(bold(a)) quad "其中" quad g = sum_(i=1)^m a_i g_i in I(X). $
  利用 $F = [f]$ 在 $phi$ 的定义域中因而 $[f] in I_bold(a)$，可以写
  $ f = sum_(i=1)^n b_i(x_i - a_i) + sum_(i,j=1)^n f_(i,j)(x_i - a_i)(x_j - a_j). $
  对 $g$ 写类似表达式，等式 $nabla f(bold(a)) = (b_1, dots, b_n) = nabla g(bold(a))$ 蕴含
  $ f - g = sum_(i,j=1)^n (f_(i,j) - g_(i,j))(x_i - a_i)(x_j - a_j). $
  由于 $g in I(X)$，有 $[f] = [f - g]$，由上表达式得出
  $ F = [f - g] in ⟨[(x_i - a_i)(x_j - a_j)] | 1 <= i, j <= n⟩ = I_bold(a)^2, $
  完成证明。
]

取定理 7.18 两边的对偶并应用定理 7.15，我们得到切空间的如下内蕴刻画。

#cor("7.21", title: [$T_bold(a) X = (I_bold(a) / I_bold(a)^2)^*$], [
  设 $X subset.eq AA^n$ 是仿射簇，$bold(a) in X$。则存在典范的向量空间同构
  $ T_bold(a) X = (I_bold(a) / I_bold(a)^2)^*. $
])

定理 7.18 与推论 7.21 的主要收获是：我们现在可以研究仿射簇的切空间，而无需引用仿射簇所生活的仿射空间。更具体地说，我们已经看到 $X$ 中任意点 $bold(a)$ 对应于坐标环 $K[X]$ 中的极大理想 $I_bold(a)$，现在可以抽象地把切空间 $T_bold(a) X$ 作为向量空间 $(I_bold(a) / I_bold(a)^2)^*$ 来研究。你大概能猜到，切空间确实是内蕴的，即它在同构下保持。我们现在通过显式说明切空间的内蕴性质来结束本节。

#cor("7.22", title: [切空间是内蕴的], [
  设 $X$ 与 $Y$ 是仿射簇，$F: X -> Y$ 是同构，$bold(a) in X$。则 $F$ 诱导向量空间同构
  $ T_bold(a) X tilde.equiv T_(F(bold(a))) Y. $
])

#proof[
  如鼓励读者在习题 7.3.6 中验证的，拉回同构 $F^*: K[Y] -> K[X]$ 把极大理想 $I_(F(bold(a)))$ 与 $I_bold(a)$ 等同：
  $ F^*(I_(F(bold(a)))) = I_bold(a). $
  由此可得
  $ F^*(I_(F(bold(a)))^2) = I_bold(a)^2. $
  因此 $F^*$ 诱导向量空间同构 $I_(F(bold(a))) / I_(F(bold(a)))^2 tilde.equiv I_bold(a) / I_bold(a)^2$，取对偶即得同构 $T_bold(a) X tilde.equiv T_(F(bold(a))) Y$。
]

#unnumhead[第 7.3 节习题]

#exer("7.3.1")[
  设 $X$ 是仿射簇，$bold(a) in X$ 是点。证明 $I_bold(a) = {F in K[X] | F(bold(a)) = 0}$ 是 $K[X]$ 中的极大理想。
]
#exer("7.3.2")[
  设 $X subset.eq AA^n$ 是仿射簇，$bold(a) in X$。证明
  $ I_bold(a) / I_bold(a)^2 = K{[x_1 - a_1], dots, [x_n - a_n]}. $
]
#exer("7.3.3")[
  设 $X subset.eq AA^n$ 是仿射簇，$bold(a) in X$。证明若 $[f] = [g] in K[X]$，则对所有 $bold(v) in T_bold(a) X$ 有 $nabla f(bold(a)) dot bold(v) = nabla g(bold(a)) dot bold(v)$。
]
#exer("7.3.4")[
  设 $phi$ 如定理 7.18 的证明中定义。对任意 $F, G in K[X]$ 与 $r in K$，利用导数的线性性证明
  $ phi(F + r G) = phi(F) + r phi(G). $
]
#exer("7.3.5")[
  设 $bold(v)_1, dots, bold(v)_m in K^n$，$V subset.eq K^n$ 是由
  $ V = {bold(v) in K^n | bold(v)_i dot bold(v) = 0 "对所有" i = 1, dots, m} $
  定义的线性子空间。设 $bold(w) in K^n$ 满足对所有 $bold(v) in V$ 有 $bold(w) dot bold(v) = 0$。证明 $bold(w)$ 在 $bold(v)_1, dots, bold(v)_m$ 的张成中。（提示：考虑以 $bold(v)_1, dots, bold(v)_m$ 为行的矩阵 $M$ 以及向 $M$ 追加行 $bold(w)$ 所得矩阵 $M'$。用秩-零化度论证证明 $"rk"(M) = "rk"(M')$。）
]
#exer("7.3.6")[
  设 $X subset.eq AA^m$ 与 $Y subset.eq AA^n$ 是仿射簇，$F: X -> Y$ 是同构，$bold(a) in X$。证明 $F^*: K[Y] -> K[X]$ 把极大理想 $I_(F(bold(a)))$ 与 $I_bold(a)$ 等同：
  $ F^*(I_(F(bold(a)))) = I_bold(a). $
]

#section[7.4　切空间与维数]

在第 7.1 节中，我们看到若干线性化与切空间的例子。你可能观察到的一点是，切空间的维数有时比簇本身的维数大，但从不比它小。不可约簇的维数给出该簇上任意点处切空间维数的下界，这是本节的主要结果。

#prop("7.23", title: [切空间维数的下界], [
  设 $X subset.eq AA^n$ 是不可约仿射簇，$bold(a) in X$。则
  $ dim(T_bold(a) X) >= dim(X). $
])

我们注意不等式左边出现的维数是 $T_bold(a) X subset.eq K^n$ 作为向量空间的维数，而右边是 $X subset.eq AA^n$ 作为仿射簇的维数。如果愿意，可以通过注意（习题 7.1.5）$dim(T_bold(a) X) = dim(L_bold(a) X)$，把命题 7.23 中不等式的两边都解释为 $AA^n$ 中仿射簇的维数。

在证明命题 7.23 之前，我们首先证明零维设定中更强的双条件结果。

#lem("7.24", title: [零维切空间], [
  若 $X subset.eq AA^n$ 是不可约仿射簇，$bold(a) in X$，则 $dim(X) = 0$ 当且仅当 $dim(T_bold(a) X) = 0$。
])

#proof[
  若 $dim(X) = 0$，则 $X$ 由单点 $bold(a)$ 组成，由定义可验证 $T_bold(a) X = {bold(0)}$（习题 7.4.1）。

  为证明另一个方向，设 $dim(T_bold(a) X) = 0$，考虑由在 $bold(a)$ 处消失的多项式函数组成的极大理想 $I_bold(a) subset.eq K[X]$。我们的目标是证明 $I_bold(a)$ 是零理想。于是零理想在 $K[X]$ 中极大，所以 $K[X]$ 是域，零点定理蕴含 $X$ 是单点。

  由于有限维向量空间与其对偶有相同维数，定理 7.18 与 $dim(T_bold(a) X) = 0$ 的假设蕴含 $I_bold(a) = I_bold(a)^2$。选取生成元
  $ I_bold(a) = ⟨F_1, dots, F_m⟩. $
  由于 $I_bold(a) = I_bold(a)^2$，可以把每个 $F_i$ 看作 $I_bold(a)^2$ 的元素，从而找到形如
  $ F_i = G_(i,1) F_1 + dots.c + G_(i,m) F_m $
  的方程，其中对每个 $i, j = 1, dots, m$ 有 $G_(i,j) in I_bold(a)$。于是得到线性方程组
  $ (I - G) dot mat(F_1; dots.v; F_m) = mat(0; dots.v; 0), $
  其中 $I$ 是 $m times m$ 单位矩阵，$G$ 是元素为 $G_(i,j)$ 的矩阵。

  应用克拉默法则可得
  $ det(I - G) F_i = 0 in K[X] $
  对所有 $i = 1, dots, m$ 成立。注意 $det(I - G)$ 是 $X$ 上的多项式函数；因为对所有 $i, j$ 有 $G_(i,j)(bold(a)) = 0$，我们看到 $det(I - G)$ 在 $bold(a)$ 处取值 $1$。因此 $det(I - G)$ 不是 $X$ 上的零函数；又因为 $K[X]$ 是整环（这里用到 $X$ 不可约的假设），我们得出对所有 $i$ 有 $F_i = 0$。于是 $I_bold(a)$ 是零理想，完成证明。
]

我们现在证明命题 7.23。证明对 $dim(X)$ 进行归纳，其中归纳步骤（需要引理 7.24）通过用超平面——由单个线性方程定义的簇——切割 $X$ 与 $L_bold(a) X$，并应用维数理论基本定理来完成。

#proofof([命题 7.23 的证明])[
  给定不可约仿射簇 $X subset.eq AA^n$ 与点 $bold(a) in X$，我们对 $dim(X)$ 归纳证明 $dim(T_bold(a) X) >= dim(X)$。

  *基础情形。* 若 $dim(X) = 0$，则向量空间维数非负这一事实蕴含 $dim(T_bold(a) X) >= dim(X)$。（事实上由引理 7.24 我们知道更多：此时 $dim(T_bold(a) X) = dim(X)$。）

  *归纳步骤。* 设 $X subset.eq AA^n$ 是正维数的不可约仿射簇，并设命题的不等式对所有维数为 $dim(X) - 1$ 的不可约仿射簇成立。令 $bold(a) = (a_1, dots, a_n) in X$。

  由于我们假设了 $dim(X) > 0$，引理 7.24 的“当”方向蕴含 $T_bold(a) X ⊋ {bold(0)}$，这等价于 $L_bold(a) X ⊋ {bold(a)}$。因此可以选取点 $bold(b) in L_bold(a) X \\ {bold(a)}$。两个点 $bold(a), bold(b) in AA^n$ 必在至少一个坐标上不同；不失一般性设它们在第一坐标上不同，并定义超平面
  $ H = V(x_1 - a_1) subset.eq AA^n. $
  令 $Y = X inter H$。首先注意 $Y$ 不能是整个 $X$。确实，若 $Y = X$，则 $X subset.eq H$，这将蕴含 $L_bold(a) X subset.eq H$（习题 7.4.2 与 7.4.3）。但 $H$ 正是这样选取的：$bold(b) in L_bold(a) X$ 而 $bold(b) in.not H$，所以 $L_bold(a) X ⊈ H$。因此 $Y != X$。此外，由于 $bold(a) in Y$，我们得出
  #eqn("7.25")[$ emptyset ⊊ Y ⊊ X, $]
  由此维数理论基本定理的强形式蕴含 $Y$ 的每个不可约分支的维数为 $dim(X) - 1$。

  设 $Z$ 是包含 $bold(a)$ 的 $Y$ 的不可约分支。由于 $Z subset.eq X$ 且 $Z subset.eq H$，有 $L_bold(a) Z subset.eq L_bold(a) X$（习题 7.4.2）与 $L_bold(a) Z subset.eq H$（习题 7.4.3）。这蕴含
  #eqn("7.26")[$ L_bold(a) Z subset.eq L_bold(a) X inter H ⊊ L_bold(a) X, $]
  由此得出 $T_bold(a) Z ⊊ T_bold(a) X$，所以 $dim(T_bold(a) Z) < dim(T_bold(a) X)$。

  合并一切并对 $Z$ 使用归纳假设，我们有
  $ dim(X) - 1 = dim(Z) <= dim(T_bold(a) Z) <= dim(T_bold(a) X) - 1, $
  由此得出 $dim(X) <= dim(T_bold(a) X)$，完成证明。
]

虽然命题 7.23 给出了 $T_bold(a) X$ 维数的下界，但以 $dim(X)$ 表示并没有上界。为说明这一点，下一个例子描述一种构造仿射曲线的方法，使其包含切空间维数任意高的点。

#ex("7.27", title: [小簇与大切空间], [
  固定 $n >= 1$，考虑仿射簇
  $ X_n = V({x_i^(n+j-1) - x_n^(j+i-1) | 1 <= i < j <= n}) subset.eq AA^n. $
  注意 $X_2$ 是例 7.5 中的尖点。可以证明（习题 7.4.4）$X_n$ 是一维不可约仿射簇，其点形如
  $ X_n = {(b^n, b^(n+1), dots, b^(2n-1)) | b in AA^1}. $
  令 $bold(a) = (0, dots, 0) in X$；我们论证 $L_bold(a) X_n = AA^n$，这意味着 $T_bold(a) X_n = K^n$。

  回忆 $L_bold(a) X_n = V({L_bold(a) f | f in I(X)})$。考虑多项式 $f in I(X_n) subset.eq K[x_1, dots, x_n]$。由于 $f$ 在 $bold(a) = (0, dots, 0) in X_n$ 处消失，它有消失的常数项，可以写
  $ f = sum_(i=1)^n c_i x_i + g, $
  其中 $c_i in K$，$g$ 中的常数项与线性项全为零。在点 $(b^n, dots, b^(2n-1)) in X_n$ 处求值，有
  $ 0 = f(b^n, dots, b^(2n-1)) = sum_(i=1)^n c_i b^(n+i-1) + g(b^n, dots, b^(2n-1)). $
  由于这个关系对所有 $b in AA^1$ 成立，相应的多项式是零多项式：
  $ 0 = sum_(i=1)^n c_i y^(n+i-1) + g(y^n, dots, y^(2n-1)) in K[y]. $
  由于 $sum_(i=1)^n c_i y^(n+i-1)$ 中的项都具有小于 $2n$ 的不同 $y$ 的幂，而 $g(y^n, dots, y^(2n-1))$ 中的项次数都至少为 $2n$，可知对所有 $i$ 有 $c_i = 0$。因此 $f$ 中的线性项消失，所以 $L_bold(a) f = 0$。由于这对所有 $f in I(X_n)$ 成立，我们得出 $L_bold(a) X_n = V(0) = AA^n$ 且 $T_bold(a) X_n = K^n$。
])

#sidenote[惠特尼嵌入定理断言任何 $n$ 维光滑流形都可以看作 $RR^(2 n)$ 的子流形。]

上一个例子有一个有趣推论，关于仿射簇的嵌入，可以与光滑流形研究中的惠特尼嵌入定理形成对比。由于 $X_n$ 在原点处的切空间是 $n$ 维的，任何同构于 $X_n$ 的仿射簇也会有 $n$ 维切空间。特别地，对任何 $m < n$，曲线 $X_n$ 不能同构于 $AA^m$ 内的任何仿射簇。因此对任何 $m > 0$，这个例子说明存在不能嵌入 $AA^m$ 的一维仿射簇。

#unnumhead[第 7.4 节习题]

#exer("7.4.1")[
  若 $X = {bold(a)} subset.eq AA^n$ 是单点，证明 $T_bold(a) X = {bold(0)} subset.eq K^n$。
]
#exer("7.4.2")[
  设 $X subset.eq Y subset.eq AA^n$ 是仿射簇。对任意 $bold(a) in X$，证明
  $ L_bold(a) X subset.eq L_bold(a) Y. $
  并得出 $T_bold(a) X subset.eq T_bold(a) Y$。
]
#exer("7.4.3")[
  设 $X = V(ell_1, dots, ell_m) subset.eq AA^n$，其中 $ell_1, dots, ell_m in K[x_1, dots, x_n]$ 都是一次多项式。证明对任意 $bold(a) in X$ 有 $L_bold(a) X = X$。
]
#exer("7.4.4")[
  设 $X_n$ 是例 7.27 中定义的仿射簇。\
  (a) 证明 $X_n = {(b^n, b^(n+1), dots, b^(2n-1)) | b in AA^1}$。（提示：取 $b$ 为前两个坐标的商。）\
  (b) 证明 $dim(X_n) = 1$。（提示：证明 ${[x_1]}$ 是诺特基。）\
  (c) 证明 $X_n$ 不可约。（提示：(a) 可能有帮助。）
]
#exer("7.4.5")[
  本习题说明在实数上出现的一些切空间的奇怪行为。考虑不可约实仿射簇
  $ X = V(y^2 - x(x + 1)^2) subset.eq AA_R^2. $\
  (a) 证明 $(-1, 0)$ 是 $X$ 的孤立点。换言之，证明 $(-1, 0) in X$，并可以找到以 $(-1, 0)$ 为圆心、某个正半径的圆盘 $D$ 使得 $D inter X = {(-1, 0)}$。\
  (b) 已知 $(-1, 0)$ 是 $X$ 的孤立点，你可能期待 $dim(T_((-1,0)) X) = 0$。相反，证明 $dim(T_((-1,0)) X) = 2$。\
  (c) 如前面例子所示，多项式方程的实解通常看不到全貌；常常需要看复解。若考虑复簇 $X_CC = V(y^2 - x(x + 1)^2) subset.eq AA_CC^2$，你认为在点 $(-1, 0) in X_CC$ 处发生了什么，有助于解释你对 (b) 的答案？
]

#section[7.5　光滑点与奇异点]

切空间最重要的方面之一是它们检测仿射簇何时有“折角”或“尖点”。例如，我们在例 7.5 中看到，簇 $V(x^2 - y^3) subset.eq AA^2$ 中的“尖点”是特殊的：该点处的切空间是二维的，而其他所有点处的切空间是一维的。簇中切空间维数跳跃的特殊点称为*奇异点*，我们将在下一个定义中精确化。

#defn("7.28", title: [光滑点与奇异点], [
  设 $X$ 是不可约仿射簇，$bold(a) in X$。若 $dim(T_bold(a) X) = dim(X)$，则称 $X$ 在 $bold(a)$ 处*光滑*；否则称 $X$ 在 $bold(a)$ 处*奇异*。若 $X$ 在 $X$ 的每一点 $bold(a)$ 处都光滑，则称 $X$ 是*光滑的*；否则称 $X$ 是*奇异的*。
])

由命题 7.23，奇异点是满足 $dim(T_bold(a) X) > dim(X)$ 的点 $bold(a) in X$。

#sidenote[也可以定义可约簇的光滑性，但由于不同分支可能有不同维数，应把 $X$ 的维数替换为它在 $bold(a)$ 处的局部维数，即所有包含 $bold(a)$ 的不可约分支的最大维数。为简单起见，我们在光滑性的整个讨论中只关注不可约簇。]

#ex("7.29", title: [仿射空间是光滑的], [
  由于 $I(AA^n) = {0} subset.eq K[x_1, dots, x_n]$，可知对任意 $bold(a) in AA^n$，
  $ L_bold(a) AA^n = V(L_bold(a) 0) = V(0) = AA^n, $
  这意味着 $T_bold(a) AA^n = K^n$。因此
  $ dim(T_bold(a) AA^n) = dim(K^n) = n = dim(AA^n), $
  说明 $AA^n$ 在所有点处光滑。
])

#ex("7.30", title: [尖点在原点处奇异], [
  考虑例 7.5 与 7.20 中的簇 $X = V(x^2 - y^3) subset.eq AA^2$。切空间 $T_bold(a) X$ 在 $bold(a) = (0, 0)$ 处是二维的，而在 $X$ 的其他所有点处是一维的。由于 $X$ 本身是一维簇，这说明 $X$ 在原点处奇异，但在其他所有点处光滑。
])

#fig("7.5", [尖点曲线 $V(x^2 - y^3)$ 在原点处奇异], image("../figures/fig-50.png", width: 31%))

#ex("7.31", title: [锥面是奇异的], [
  设 $X = V(x^2 + y^2 - z^2) subset.eq AA_CC^3$，即下图描绘其实点的锥面。可以证明 $X$ 在原点处奇异——那里曲面被捏成一点——但在其他所有点处光滑（习题 7.5.5）。
])

鉴于仿射簇 $X subset.eq AA^n$ 的切空间是 $K^n$ 的向量子空间，人们有理由期待线性代数的工具可以用来判断簇的奇异点。我们引入线性代数工具研究切空间与奇异性的关键对象是*雅可比矩阵*，它简单地组织有限多个多项式的偏导数。

#defn("7.32", title: [雅可比矩阵], [
  给定多项式 $f_1, dots, f_m in K[x_1, dots, x_n]$，$f_1, dots, f_m$ 的*雅可比矩阵*是 $m times n$ 矩阵
  $ "Jac"_(f_1, dots, f_m) = mat((partial f_1)/(partial x_1), dots.c, (partial f_1)/(partial x_n); dots.v, dots.v, dots.v; (partial f_m)/(partial x_1), dots.c, (partial f_m)/(partial x_n)). $
])

注意矩阵 $"Jac"_(f_1, dots, f_m)$ 的条目都是 $K[x_1, dots, x_n]$ 的元素，所以在任意点 $bold(a) in AA^n$ 处求值有意义，得到 $m times n$ 矩阵 $"Jac"_(f_1, dots, f_m)(bold(a)) in K^(m times n)$。

下一个结果把点处的切空间解释为雅可比矩阵的核，从而引出簇奇异点的行列式刻画。

#prop("7.33", title: [光滑性的雅可比判别法], [
  若 $X subset.eq AA^n$ 是不可约仿射簇，$I(X) = ⟨f_1, dots, f_m⟩$，则
  $ T_bold(a) X = "ker"("Jac"_(f_1, dots, f_m)(bold(a))). $
  因此，$X$ 在 $bold(a) in X$ 处奇异当且仅当
  $ "rk"("Jac"_(f_1, dots, f_m)(bold(a))) < codim(X). $
])

#proof[
  注意 $"Jac"_(f_1, dots, f_m)(bold(a))$ 的行是函数 $f_1, dots, f_m$ 的梯度：
  $ "Jac"_(f_1, dots, f_m)(bold(a)) = mat(nabla f_1(bold(a)); dots.v; nabla f_m(bold(a))). $
  由矩阵乘法的定义，$bold(v) in "ker"("Jac"_(f_1, dots, f_m)(bold(a)))$ 当且仅当对所有 $i = 1, dots, m$ 有 $nabla f_i(bold(a)) dot bold(v) = 0$。因此由命题 7.8 及其证明后的评论，
  $ T_bold(a) X = "ker"("Jac"_(f_1, dots, f_m)(bold(a))). $
  由秩-零化度定理，
  $ dim(T_bold(a) X) = n - "rk"("Jac"_(f_1, dots, f_m)(bold(a))). $
  由命题 7.23，
  $ "rk"("Jac"_(f_1, dots, f_m)(bold(a))) <= codim(X), $
  而光滑点与奇异点的定义蕴含 $X$ 在 $bold(a)$ 处奇异当且仅当等号不成立。
]

雅可比判别法在超曲面的情形特别简单。

#ex("7.34", title: [超曲面的雅可比判别法], [
  设 $X = V(f)$，其中 $f in K[x_1, dots, x_n]$ 不可约，于是 $I(X) = ⟨f⟩$。则 $codim(X) = 1$，雅可比判别法说 $X$ 在 $bold(a)$ 处奇异当且仅当 $1 times n$ 矩阵
  $ mat((partial f)/(partial x_1)(bold(a)), dots.c, (partial f)/(partial x_n)(bold(a))) $
  的秩为零。因此 $X$ 在 $bold(a)$ 处奇异当且仅当
  $ (partial f)/(partial x_1)(bold(a)) = dots.c = (partial f)/(partial x_n)(bold(a)) = 0. $
])

由命题 7.33，簇的奇异点被刻画为雅可比矩阵降秩的点。这一刻画的一个方便属性是雅可比矩阵降秩的点本身就是一个多项式方程组的解。这导致下面的重要推论。

#cor("7.35", title: [奇异点是闭的], [
  若 $X subset.eq AA^n$ 是不可约仿射簇，$"Sing"(X) subset.eq X$ 是 $X$ 的奇异点集合，则 $"Sing"(X)$ 也是仿射簇。
])

在给出证明之前，我们首先回忆矩阵 $M$ 的 $r times r$ 子式是从 $M$ 中删除某些行与列所得 $r times r$ 矩阵的行列式，线性代数中的一个重要结果指出 $"rk"(M) < r$ 当且仅当 $M$ 的所有 $r times r$ 子式都为零。

#proofof([推论 7.35 的证明])[
  选取生成集 $I(X) = ⟨f_1, dots, f_m⟩$，为简单起见令 $r = codim(X)$。由命题 7.33，点 $bold(a) in AA^n$ 是 $X$ 的奇异点当且仅当对所有 $i = 1, dots, m$ 有 $f_i(bold(a)) = 0$ 且
  $ "rk"("Jac"_(f_1, dots, f_m)(bold(a))) < r. $
  因此 $"Sing"(X)$ 是多项式 $f_1, dots, f_m in K[x_1, dots, x_n]$ 连同 $"Jac"_(f_1, dots, f_m)$ 的所有 $r times r$ 子式的零点集，其中每个子式都是 $K[x_1, dots, x_n]$ 中的多项式。
]

知道 $"Sing"(X)$ 是仿射簇使我们能用仿射簇工具箱中的所有工具研究 $"Sing"(X)$。例如，可以计算 $"Sing"(X)$ 的维数；下一个例子论证不可约超曲面的“几乎所有点”（在维数论意义下）是光滑的。

#ex("7.36", title: [不可约超曲面的一般光滑性], [
  设 $X = V(f) subset.eq AA^n$，其中 $f in K[x_1, dots, x_n]$ 不可约。我们断言 $X$ 至少有一个光滑点。为论证这一点，反设 $X$ 的每个点都奇异。由雅可比判别法，这意味着
  $ (partial f)/(partial x_1), dots, (partial f)/(partial x_n) in K[x_1, dots, x_n] $
  都在 $X$ 上消失，所以它们是零点理想 $I(X) = ⟨f⟩$ 的元素。由于 $f$ 不可约，它不能是常数；不失一般性设 $f$ 关于 $x_1$ 有正次数。则 $partial f \/ partial x_1$ 不是零多项式，且关于 $x_1$ 的次数严格小于 $f$，与它属于 $⟨f⟩$ 矛盾。

  因此 $X$ 至少有一个光滑点，由此得出 $"Sing"(X) ⊊ X$。知道 $"Sing"(X)$ 与 $X$ 都是仿射簇且 $X$ 不可约，由命题 6.38 得 $dim("Sing"(X)) < dim(X)$。换言之，由于 $"Sing"(X)$ 的维数严格小于 $X$，这说明奇异点构成 $X$ 中一个非常特殊的子集：$X$ 的几乎所有点都是光滑的；这一性质常称为*一般光滑性*。
])

我们注意一般光滑性对一般仿射簇也成立，来自每个仿射簇至少有一个光滑点这一事实。这个一般事实的证明略超出当前讨论的范围。

#unnumhead[第 7.5 节习题]

#exer("7.5.1")[
  证明光滑性是仿射簇的内蕴性质。
]
#exer("7.5.2")[
  考虑仿射簇 $X = V(y^2 - x^3 - x^2) subset.eq AA_CC^2$。\
  (a) 画出 $X$ 的实点图像，并对 $X$ 可能在何处奇异作出猜想。\
  (b) 用雅可比判别法确定 $X$ 奇异的所有点。
]
#exer("7.5.3")[
  设 $f in K[x_1, dots, x_n]$ 是无平方因子多项式，考虑仿射簇 $X = V(x_(n+1)^2 - f) in AA^(n+1)$。\
  (a) 证明 $X$ 不可约。\
  (b) 证明 $X$ 光滑。
]
#exer("7.5.4")[
  证明复单位球面 $X = V(x_1^2 + dots.c + x_n^2 - 1) subset.eq AA_CC^n$ 是光滑的。
]
#exer("7.5.5")[
  证明复锥面 $V(x^2 + y^2 - z^2) subset.eq AA_CC^3$ 在原点处奇异，在其他所有点处光滑。
]
#exer("7.5.6")[
  找出惠特尼伞面 $V(x^2 + y^2 z) subset.eq AA^3$ 的所有奇异点。（惠特尼伞面实点的图像见例 1.4。）
]
#exer("7.5.7")[
  考虑仿射扭转三次曲线 $X = V(y - x^2, z - x^3) subset.eq AA^3$。我们知道 $X tilde.equiv AA^1$，因此 $X$ 光滑。用雅可比判别法给出光滑性的另一个证明。
]
