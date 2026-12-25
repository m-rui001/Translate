// 第 1 章 引言与预备知识
#import "style.typ": *
#import "figures.typ": *

#counter(math.equation).update(0)
#counter("example").update(0)

= 引言与预备知识

单调算子理论是分析一阶凸优化方法的一种优雅而有力的工具，因此在凸分析与凸优化理论中处于核心地位。本书借助这一工具，对众多经典与现代的凸优化方法给出统一的分析。

本书分为两部分。第一部分通过单调算子分析凸优化方法，这是全书的核心内容。第一部分的内容具有顺序依赖性，因此各章应按线性顺序阅读。第二部分给出若干附加的辅助专题，各章可以相互独立地阅读。前言中的插图展示了各章之间的依赖关系。

== 现代的一阶方法

许多凸优化方法可以归入一阶方法或二阶方法。一阶方法可以用梯度与次梯度来描述和分析，而二阶方法则使用二阶导数或其近似。

在凸优化的早期，即 20 世纪 70 年代至 90 年代，研究者主要关注二阶方法，因为它们在求解当时规模相对较小的问题时更为有效。然而在过去的十年里，求解越来越大规模问题的需求不断增长，一阶方法的流行程度也随之上升。

二阶方法求解优化问题到高精度（甚至达到机器精度）所需的迭代次数相对较少。但是，随着问题规模的增长，每次迭代的计算代价迅速变得昂贵。相比之下，一阶方法每次迭代的计算代价要低得多。对于某些大规模优化问题，即使只执行二阶方法的一次迭代也不可行，而一阶方法能够将此类问题求解到可接受的精度。

一阶方法的另一个优点是它们极其简单：通常只需两三行方程就能描述整个方法。这在实践中是一项显著优势，因为更简单的方法便于从业者实现和快速尝试，而且简单性往往使高效并行化更加容易。

这两类方法通常并不是相互竞争的。当需要高精度解时，应当使用二阶方法；在大规模问题中，应当使用一阶方法并容忍不精确性——毕竟，大多数工程应用只要求解具有几位有效数字的精度。若问题规模较小，则应使用二阶方法，因为没有什么理由放弃高精度。

一个方法的总代价为

#align(center, math.equation(block: true, numbering: none, $("每次迭代的代价") × ("迭代次数")$))

我们可以通过考察方法各组成部分的计算代价来分析每次迭代的代价，通过分析收敛速率来分析收敛所需的迭代次数。

在凸优化中，推崇某种方法而贬低另一种方法的论证常常基于每次迭代的代价。事实上，我们在比较一阶方法与二阶方法时刚刚就用了这种论证。然而要记住，这类论证是不完整的，因为每次迭代的代价字面上只占了等式的一半。每次迭代代价低的方法只是“有潜力”高效，而非“保证”高效。

尽管如此，主要关注方法的每次迭代代价仍是一种有用的简化，因此本书采用这一视角。除 §12 与 §13 外，本书几乎完全聚焦于建立收敛性，而不太关注收敛速率。我们确实会证明收敛速率，但很少讨论它们。

== 单调算子理论的局限

本书的主要目标之一是给出简洁明了的收敛性证明，因此我们只讨论符合这一进路的结果。这类结果简单，但往往不是最强的。凸优化中最强的结果通常涉及超出单调算子理论的论证。

基于单调算子理论的证明把单调性（而非凸性）作为关键性质。这条分析路线不会导出涉及函数值的结果。例如，梯度法 $x^(k+1) = x^k - alpha nabla f(x^k)$ 在适当假设下以速率 $norm(nabla f(x^k))^2 <= O(1/k)$ 收敛，并且 $f(x^k) - f(x^?) <= O(1/k)$。我们可以用单调算子的性质证明第一个结果，但第二个结果需要凸函数的性质。此外，线搜索、Frank–Wolfe 方法以及二阶方法等主题无法用单调算子理论很好地解释。单调算子确实扮演着核心角色，但凸优化理论确实超越了单调算子。

== 预备知识

本节快速回顾预备知识。对于许多基于凸分析的结果，我们不加证明地直接陈述，并建议感兴趣的读者参考标准文献，如 [361, 363, 190, 191, 75, 288, 50, 297, 36, 76, 23]。

=== 集合

不包含任何元素的集合称为空集，记作 $emptyset$。只包含一个元素的集合称为单点集。

若 $x, y in S$ 蕴涵对一切 $theta in [0, 1]$ 都有 $theta x + (1 - theta)y in S$，则称集合 $S$ 是凸的。空集、单点集以及 $RR^n$ 也都是凸集。

在本书中，我们对定义在点上的标准记号作重载，将其推广到集合。特别地，当 $alpha in RR$、$x in RR^n$、$A, B subset.eq RR^n$ 且 $M in RR^(m times n)$ 时，记

#align(center, math.equation(block: true, numbering: none, $alpha A = {alpha a | a in A};\
  x + A = {x + a | a in A};\
  M A = {M a | a in A};\
  A + B = {a + b | a in A, b in B}.$))

这些运算保持凸性：若 $A$ 与 $B$ 是凸集，则上述集合都是凸集。和 $A + B$ 称为 Minkowski 和。

=== 线性代数

用 $RR^n$ 表示 $n$ 维欧几里得空间。对任意 $x, y in RR^n$，记

#align(center, math.equation(block: true, numbering: none, $⟨x, y⟩ = x^top y = sum_(i=1)^n x_i y_i$))

为标准内积。

给定矩阵 $A in RR^(m times n)$，用 $R(A)$ 表示 $A$ 的值域，用 $N(A)$ 表示 $A$ 的零空间。若 $A in RR^(n times n)$，则称 $A$ 为方阵。若 $A^top = A$（这蕴涵 $A$ 是方阵），则称 $A$ 是对称的。若 $A$ 是对称的，则 $A$ 的特征值都是实数。当 $A$ 对称时，分别用 $lambda_max(A)$ 与 $lambda_min(A)$ 表示 $A$ 的最大与最小特征值。

若对称矩阵 $A$ 的所有特征值均非负，则称 $A$ 为对称半正定的，记作 $A succ.eq 0$。若对称矩阵 $A$ 的所有特征值均严格为正，则称 $A$ 为对称正定的，记作 $A succ 0$。若 $A - B succ.eq 0$ 与 $A - B succ 0$，则分别记作 $A succ.eq B$ 与 $A succ B$。

给定 $M succ.eq 0$，用 $M^(1\/2)$ 表示矩阵平方根，即满足 $(M^(1\/2))^2 = M$ 的唯一对称半正定矩阵。若 $M succ 0$，则 $M^(1\/2) succ 0$，并记 $M^(-1\/2) = (M^(1\/2))^(-1)$。

考虑分块对称矩阵

#align(center, math.equation(block: true, numbering: none, $X = mat(A, B; B^top, C) in RR^((m+n) times (m+n)),$))

其中 $A = A^top in RR^(m times m)$、$B in RR^(m times n)$、$C = C^top in RR^(n times n)$。当 $A$ 可逆时，称矩阵

#align(center, math.equation(block: true, numbering: none, $S = C - B^top A^(-1) B$))

为 $A$ 在 $X$ 中的 Schur 补。注意 $S in RR^(n times n)$ 是对称的。给定 $A succ 0$，$X$ 是正（半）定的当且仅当 $S$ 是正（半）定的。类似地，当 $C$ 可逆时，

#align(center, math.equation(block: true, numbering: none, $T = A - B C^(-1) B^top$))

是 $C$ 在 $X$ 中的 Schur 补；给定 $C succ 0$，$X$ 是正（半）定的当且仅当 $T$ 是正（半）定的。我们用 Schur 补来判断一个对称矩阵是否正（半）定。

2-范数（即欧几里得范数）为

#align(center, math.equation(block: true, numbering: none, $norm(x) = norm(x)_2 = sqrt(⟨x, x⟩).$))

在某些情形下，我们还会使用 1-范数与 $infinity$-范数，分别定义为

#align(center, math.equation(block: true, numbering: none, $norm(x)_1 = sum_(i=1)^n abs(x_i), quad norm(x)_infinity = max_(i=1,...,n) abs(x_i).$))

给定 $A succ 0$，定义 $A$-范数为

#align(center, math.equation(block: true, numbering: none, $norm(x)_A = sqrt(x^top A x).$))

给定 $A succ.eq 0$，定义 $A$-半范数为

#align(center, math.equation(block: true, numbering: none, $norm(x)_A = sqrt(x^top A x).$))

由于它是半范数，三角不等式 $norm(x+y)_A <= norm(x)_A + norm(y)_A$ 与绝对齐次性 $norm(alpha x)_A = abs(alpha) norm(x)_A$ 成立，但当 $x != 0$ 时可能出现 $norm(x)_A = 0$。

给定矩阵 $A in RR^(m times n)$，记

#align(center, math.equation(block: true, numbering: none, $sigma_max(A) = sqrt(lambda_max(A^top A)) = max_(x != 0) (norm(A x)) / norm(x)$))

为 $A$ 的最大奇异值，并记

#align(center, math.equation(block: true, numbering: none, $sigma_min(A) = sqrt(lambda_min(A^top A)) = min_(x != 0) (norm(A x)) / norm(x)$))

为 $A$ 的最小奇异值。实特征值可以为负，而所有奇异值均非负。

若 $0 in V$，$x, y in V$ 蕴涵 $x + y in V$，且 $x in V$ 蕴涵对任意 $alpha in RR$ 有 $alpha x in V$，则称 $V subset.eq RR^n$ 是（线性）子空间。按此定义，${0}$ 与 $RR^n$ 也是子空间。对任意 $A in RR^(m times n)$，$R(A)$ 与 $N(A)$ 都是子空间。

=== 分析

对 $L > 0$，若

#align(center, math.equation(block: true, numbering: none, $norm(bb(T)(x) - bb(T)(y)) <= L norm(x - y) quad forall x, y in RR^n,$))

则称映射 $bb(T) : RR^n -> RR^m$ 是 $L$-Lipschitz（连续）的。若存在某个未指定的 $L in (0, infinity)$ 使 $bb(T)$ 是 $L$-Lipschitz 的，则称 $bb(T)$ 是 Lipschitz（连续）的。（常数函数可以称为 0-Lipschitz，但我们将这一退化情形排除在定义之外，因为后文会遇到诸如 $2\/L$ 这样的量。）

若映射是 Lipschitz 的，则它是连续映射。若 $bb(T)_1$ 与 $bb(T)_2$ 分别是 $L_1$- 与 $L_2$-Lipschitz 的，则 $bb(T)_1 compose bb(T)_2$ 是 $L_1 L_2$-Lipschitz 的，因为

#align(center, math.equation(block: true, numbering: none, $norm(bb(T)_1(bb(T)_2(x)) - bb(T)_1(bb(T)_2(y))) <= L_1 norm(bb(T)_2(x) - bb(T)_2(y)) <= L_1 L_2 norm(x - y).$))

若 $bb(T)_1$ 与 $bb(T)_2$ 分别是 $L_1$- 与 $L_2$-Lipschitz 的，则 $alpha_1 bb(T)_1 + alpha_2 bb(T)_2$ 是 $(abs(alpha_1) L_1 + abs(alpha_2) L_2)$-Lipschitz 的。

矩阵 $A in RR^(m times n)$ 可以看作从 $x$ 到 $A x$ 的映射。由于 $norm(A x) <= sigma_max(A) norm(x)$，我们可以把 $A$ 视为 $sigma_max(A)$-Lipschitz 映射。

记

#align(center, math.equation(block: true, numbering: none, $B(x, r) = {y in RR^n | norm(y - x) <= r}$))

为以 $x$ 为中心、半径为 $r$ 的闭球。定义集合 $C$ 的内部为

#align(center, math.equation(block: true, numbering: none, $op("int") C = {x in C | B(x, r) subset.eq C "对某个" r > 0}.$))

用 $cl C$ 表示集合 $C$ 的闭包。定义 $C$ 的边界为 $cl C without op("int") C$。

仿射集 $A$ 可以表示为 $A = x_0 + V$，其中 $x_0 in RR^n$ 且 $V subset.eq RR^n$ 是子空间。$C$ 的仿射包定义为

#align(center, math.equation(block: true, numbering: none, $aff C = {theta_1 x_1 + dots.c + theta_k x_k | x_1, dots, x_k in C, theta_1 + dots.c + theta_k = 1, k >= 1}.$))

仿射包是包含 $C$ 的最小仿射集：若 $C subset.eq A$ 且 $A$ 是仿射的，则 $aff cl C subset.eq A$。

定义集合 $C$ 的相对内部为

#align(center, math.equation(block: true, numbering: none, $ri C = {x in C | B(x, r) inter aff C subset.eq C "对某个" r > 0}.$))

非空凸集的相对内部非空。按此定义，单点集的相对内部就是该单点集本身。定义 $C$ 的相对边界为 $cl C without ri C$。当我们处理嵌入高维空间中的低维集合时，相对内部的概念十分有用。

#example[
  考虑线段

  #align(center, math.equation(block: true, numbering: none, $S = {(x, y) in RR^2 | x in [0.5, 1], y = 4x - 3}.$))

  其相对内部是去掉两个端点后的线段。

  #align(center, fig-ex11())
]

定义点 $x in RR^n$ 到非空集合 $X subset.eq RR^n$ 的距离为

#align(center, math.equation(block: true, numbering: none, $dist(x, X) = inf_(z in X) norm(z - x).$))

当 $X$ 非空且闭时，下确界可以达到，并且 $dist(x, X) = 0$ 当且仅当 $x in X$。为记号方便，记 $dist^2(x, X) = (dist(x, X))^2$。

=== 函数

扩展实值函数是指取值于扩展实直线 $RR union {plus.minus infinity}$ 的函数。除非特别说明，本书中的函数都是扩展实值的。记

#align(center, math.equation(block: true, numbering: none, $dom f = {x in RR^n | f(x) < infinity}$))

为 $f$ 的（有效）定义域。我们按通常方式对扩展实直线的元素使用 $<=$、$<$、$>=$ 与 $>$：对任意有限 $alpha$，有 $-infinity < alpha < infinity$。我们允许 $infinity <= infinity$ 与 $-infinity <= -infinity$，但不允许 $infinity < infinity$ 或 $-infinity < -infinity$。

若 $dom f$ 是凸集且

$ f(theta x + (1 - theta) y) <= theta f(x) + (1 - theta) f(y), quad forall x, y in dom f, theta in (0, 1), $ <eq-convex>

则称函数 $f$ 是凸的。若当 $x != y$ 时不等式 (1.1) 是严格的，则称 $f$ 是严格凸的。若 $-f$ 是（严格）凸的，则称 $f$ 是（严格）凹的。

定义函数的图像上方区域（上图）为

#align(center, math.equation(block: true, numbering: none, $epi f = {(x, alpha) in RR^n times RR | f(x) <= alpha}.$))

函数 $f$ 是凸的当且仅当 $epi f$ 是凸的。若函数的值从不为 $-infinity$ 且在某处有限，则称它是真的（proper）。若真函数的上图是 $RR^(n+1)$ 中的闭集，则称它是闭的。真函数是闭的当且仅当它是下半连续的。若函数是闭的、凸的且真的，则称它是 CCP 函数。由于大多数感兴趣的凸函数都是闭的且真的，本书专门聚焦于 CCP 函数。函数是 CCP 的当且仅当其上图是非空闭凸集且不包含“竖直线”——即形如 ${(x_0, t) | t in RR}$ 的直线（对某个 $x_0 in RR^n$）。

#example[
  凸函数 $f$ 是否为闭，取决于 $f$ 在 $dom f$ 边界上的行为。

  #align(center, fig-ex12())
]

#example[
  互补函数 $-log$ 是 CCP 函数，其上图是非空闭凸集。

  #align(center, fig-ex13())
]

若 $f$ 是 CCP 函数且 $alpha > 0$，则 $alpha f$ 是 CCP 函数。若 $f$ 与 $g$ 是 CCP 函数且存在 $x$ 使 $f(x) + g(x) < infinity$，则 $f + g$ 是 CCP 函数。若 $f$ 是 $RR^n$ 上的 CCP 函数，$A in RR^(n times m)$，且存在 $x in RR^m$ 使 $f(A x) < infinity$，则 $g(x) = f(A x)$ 是 CCP 函数。

若 $f : RR^n -> RR$（即 $f$ 不是扩展实值的），对所有 $x in RR^n$ 梯度 $nabla f(x) = [(partial f)/(partial x_1) (x), dots, (partial f)/(partial x_n) (x)]^top$ 存在，且对所有 $x in RR^n$ 有

#align(center, math.equation(block: true, numbering: none, $lim_(h -> 0) (f(x + h) - f(x) - ⟨nabla f(x), h⟩) / norm(h) = 0,$))

则称 $f : RR^n -> RR union {plus.minus infinity}$ 是可微的。可微函数 $f$ 是凸的当且仅当

#align(center, math.equation(block: true, numbering: none, $f(y) >= f(x) + ⟨nabla f(x), y - x⟩ quad forall x, y in RR^n.$))

换言之，$f$ 是凸的，当且仅当它的一阶 Taylor 展开是 $f$ 的全局下界。二次连续可微函数 $f$ 是凸的当且仅当对所有 $x in RR^n$ 有 $nabla^2 f(x) succ.eq 0$。（由经典的 Schwarz 定理，当 $f$ 二次连续可微时，$nabla^2 f(x) in RR^(n times n)$ 是对称的。）直观地说，$nabla^2 f$ 度量曲率，而 $f$ 是凸的意味着 $f$ 处处平坦或向上弯曲。若 $f$ 是一维可微函数，则 $f$ 是凸的当且仅当 $f'(x)$ 单调不减。进一步的讨论见文献注记。

记

#align(center, math.equation(block: true, numbering: none, $argmin f = {x in RR^n | f(x) = inf_(z in RR^n) f(z)}$))

为 $f$ 的极小点集合。当 $f$ 是 CCP 函数时，$argmin f$ 是闭凸集（可能为空）。当 $f$ 严格凸时，$argmin f$ 至多含有一个点。

对 $S subset.eq RR^n$，定义指示函数

#align(center, math.equation(block: true, numbering: none, $delta_S (x) = cases(0 & "若" x in S, infinity & "否则".)$))

若 $S$ 是凸的、闭的且非空的，则 $delta_S$ 是 CCP 函数。

=== 凸优化问题

无约束优化问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) f(x)$))

在 $f$ 是凸函数时称为凸优化问题。称 $f$ 为目标函数。约束优化问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) f(x) quad "s.t." quad x in C$))

在 $f$ 是凸函数且 $C$ 是凸集时称为凸优化问题。称 $x in C$ 为约束。当 $C$ 是形如 ${x | A x = b}$ 的仿射集时，我们也写作

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) f(x) quad "s.t." quad A x = b.$))

在这些问题中，$x in RR^n$ 是优化变量。若优化问题存在解，则用上标 $?$ 表示一个解。因此，若 $x$ 是优化变量，则 $x^?$ 表示一个解；若 $u$ 是优化变量，则 $u^?$ 表示一个解。

指示函数使我们能够把约束移到目标函数中，从而把约束问题当作无约束问题处理：

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) f(x) + delta_C (x).$))

这种使用指示函数与扩展值函数的方式极大地简化了记号。

=== 次梯度

若

$ f(y) >= f(x) + ⟨g, y - x⟩ quad forall y in RR^n, $ <eq-subgrad>

则称 $g in RR^n$ 是凸函数 $f$ 在 $x$ 处的次梯度。换言之，次梯度给出了 $f$ 的一个全局仿射下界。称 (1.2) 为次梯度不等式。凸函数 $f$ 在 $x$ 处的次微分（次微分集合）为

#align(center, math.equation(block: true, numbering: none, $partial f(x) = {g in RR^n | f(y) >= f(x) + ⟨g, y - x⟩, forall y in RR^n}.$))

换言之，$partial f(x)$ 是 $f$ 在 $x$ 处的次梯度集合。容易看出 $partial f(x)$ 是闭凸集（可能为空）。凸函数 $f$ 在 $x$ 处可微当且仅当 $partial f(x)$ 是单点集。

按定义，$x^? in argmin f$ 当且仅当 $0 in partial f(x^?)$。这一事实称为 Fermat 规则，它说明了为什么次梯度在凸优化中处于核心地位。

#example[
  绝对值函数除 $0$ 外处处可微。

  #align(center, fig-ex14())
]

#example[
  在 $x_1$ 处，凸函数 $f$ 可微，且 $partial f(x_1) = {nabla f(x_1)}$。在 $x_2$ 处，$f$ 不可微，并且有许多次梯度。

  #align(center, fig-ex15())
]

#example[
  设 $C subset.eq RR^n$ 是闭凸集。则 $partial delta_C (x) = NN_C (x)$，其中

  #align(center, math.equation(block: true, numbering: none, $NN_C (x) = cases(emptyset & "若" x in.not C, {y | ⟨y, z - x⟩ <= 0 quad forall z in C} & "若" x in C,)$))

  是法锥算子。对 $x in op("int") C$ 有 $NN_C(x) = {0}$；对 $x in.not C$ 有 $NN_C(x) = emptyset$；仅当 $x$ 位于 $C$ 的边界上时 $NN_C(x)$ 才非平凡。

  #align(center, fig-ex16())
]

在本书中，我们不会过分关注 $NN_C$ 的含义，而是把 $NN_C$ 用作 $partial delta_C$ 的记号简写。

若 $partial f(x) != emptyset$，则称凸函数 $f$ 在 $x$ 处是次可微的。当 $f$ 是凸且真的函数时，在 $f(x) = infinity$ 处有 $partial f(x) = emptyset$。当 $f$ 是凸且真的函数时，对任意 $x in ri dom f$ 都有 $partial f(x) != emptyset$。因此，凸的真函数在其定义域之外不是次可微的，在其定义域的相对内部内是次可微的，而在其定义域的相对边界上可能次可微也可能不是。

#example[
  由下式定义的 CCP 函数

  #align(center, math.equation(block: true, numbering: none, $f(x) = cases(-sqrt(x) &"若" x >= 0, infinity &"若" x < 0,)$))

  在 $x = 0$ 处不是次可微的。其斜率为 $-infinity$，但我们不允许无穷大的梯度。

  #align(center, fig-ex17())
]

若干关于梯度的标准恒等式对次微分同样成立。设 $f$ 是 CCP 函数且 $alpha > 0$，则

#align(center, math.equation(block: true, numbering: none, $partial (alpha f)(x) = alpha partial f(x).$))

设 $f$ 是 CCP 函数且 $R(A) inter ri dom f != emptyset$。若 $g(x) = f(A x)$，则

$ partial g(x) = A^top partial f(A x). $ <eq-subgrad-chain>

设 $f$ 与 $g$ 是 CCP 函数且 $dom f inter op("int") dom g != emptyset$，则

$ partial (f + g)(x) = partial f(x) + partial g(x). $ <eq-subgrad-sum>

需要说明，$partial f(x) + partial g(x)$ 是集合 $partial f(x)$ 与 $partial g(x)$ 的 Minkowski 和。若没有涉及内部的正则性条件，我们只能说

#align(center, math.equation(block: true, numbering: none, $partial g(x) supset.eq A^top partial f(A x), quad partial (f + g)(x) supset.eq partial f(x) + partial g(x).$))

利用我们在 §2 中定义的算子记号，只要涉及内部的正则性条件成立，就可以更简洁地写成

#align(center, math.equation(block: true, numbering: none, $partial (alpha f) = alpha partial f, quad partial g = A^top partial f A, quad partial (f + g) = partial f + partial g.$))

=== 正则性条件

设有数学命题“若 $P$ 则 $Q$”。如果 $P$ “通常”成立，那么 $Q$ 也“通常”成立。这种情况下，称 $P$ 是一个正则性条件，因为 $P$ 在通常的“正则”情形下得到满足。我们刚刚看到了一个例子：若正则性条件 $dom f inter op("int") dom g != emptyset$ 成立，则恒等式 $partial (f + g) = partial f + partial g$ 成立。

本书中涉及内部与相对内部的命题都可以看作正则性条件。我们始终记录这些条件，因为要对本学科作严格处理，它们是必需的；不过我们并不重点讨论它们。

=== 共轭函数、强凸性与光滑性

定义 $f$ 的共轭函数为

#align(center, math.equation(block: true, numbering: none, $f^*(y) = sup_(x in RR^n) {⟨y, x⟩ - f(x)},$))

它也称为 Fenchel 共轭或 Legendre–Fenchel 变换。当 $f$ 是 CCP 函数时，$f^*$ 是 CCP 函数且 $f^(**) = f$；即共轭函数是 CCP 的，且共轭函数的共轭就是原函数。称 $f^(**)$ 为 $f$ 的二次共轭。注意我们用符号 $*$ 表示共轭或对偶的概念，而用符号 $?$ 表示最优性的概念。

共轭函数经常出现在优化中，因为若 $f$ 是 CCP 函数，则按照我们在 §2.1 中的定义，$partial f$ 是 $partial f^*$ 的“逆”。当 $f$ 与 $f^*$ 都可微时，作为从 $RR^n$ 到 $RR^n$ 的函数有 $(nabla f)^(-1) = nabla f^*$。

若下列等价条件之一成立，则称 CCP 函数 $f$ 是 $mu$-强凸的：

- $f(x) - (mu\/2) norm(x)^2$ 是凸的。
- 对所有 $x, y$ 有 $⟨partial f(x) - partial f(y), x - y⟩ >= mu norm(x - y)^2$。
- 若 $f$ 二次连续可微，则对所有 $x$ 有 $nabla^2 f(x) succ.eq mu I$。

第二个条件用集值记号书写：左端是 $RR$ 的子集，因此不等式意指该子集包含于 $[mu norm(x - y)^2, infinity)$。第三个条件中，$I in RR^(n times n)$ 表示单位矩阵。

强凸的 CCP 函数具有唯一的极小点。若 $f$ 是 $mu$-强凸的且 $g$ 是凸的，则 $f + g$ 是 $mu$-强凸的。非正式地说，若一个函数具有至少为 $mu$ 的向上曲率，则称它是 $mu$-强凸的；我们可以把不可微点看作具有无穷曲率的点。需要说明，强凸性并不蕴涵可微性。

#example[
  非正式地说，$mu$-强凸函数具有至少为 $mu$ 的向上曲率，而 $L$-光滑凸函数的向上曲率至多为 $L$。

  #align(center, fig-ex18())
]

若下列等价条件之一成立，则称 CCP 函数 $f$ 是 $L$-光滑的：

- $f(x) - (L\/2) norm(x)^2$ 是凹的。
- $f$ 可微，且对所有 $x, y$ 有 $⟨nabla f(x) - nabla f(y), x - y⟩ >= (1\/L) norm(nabla f(x) - nabla f(y))^2$。
- $f$ 可微，且 $nabla f$ 是 $L$-Lipschitz 的。
- 若 $f$ 二次连续可微，则对所有 $x$ 有 $nabla^2 f(x) prec.eq L I$。

（记住，函数 $g$ 是凹的当且仅当 $-g$ 是凸的。）“$L$-光滑”这一术语多少有些不标准；在数学的其他领域，“光滑”通常指无穷次可微。按我们的定义，$L$-光滑函数只需是一次连续可微的。

非正式地说，凸函数是 $L$-光滑的，意味着它的向上曲率至多为 $L$。由于凸函数的不可微点可以视为具有无穷向上曲率的点，光滑函数可微也就很自然了。

若 $f$ 是 $mu$-强凸且 $L$-光滑的，则 $mu <= L$。这可由

#align(center, math.equation(block: true, numbering: none, $mu norm(x - y)^2 <= ⟨nabla f(x) - nabla f(y), x - y⟩ <= norm(nabla f(x) - nabla f(y)) norm(x - y) <= L norm(x - y)^2$))

推出，其中使用了 Cauchy–Schwarz 不等式以及 $nabla f$ 的 Lipschitz 连续性。

强凸性与光滑性是对偶的性质：CCP 函数 $f$ 是 $mu$-强凸的当且仅当 $f^*$ 是 $(1\/mu)$-光滑的。这可由 $partial f$ 与 $partial f^*$ 互为逆算子这一事实推出，我们将在 §2.1 中证明这一点。

=== 凸对偶

在许多凸优化入门教材中，人们从原优化问题出发，找出相应的对偶问题。本书采取略有不同的视角：我们把原问题与对偶问题看作一个更大的鞍点问题的两半。

设 $L : RR^n times RR^m -> RR union {plus.minus infinity}$。若当 $u$ 固定时 $L$ 关于 $x$ 是凸的，当 $x$ 固定时 $L$ 关于 $u$ 是凹的，则称 $L(x, u)$ 是凸–凹的。若

#align(center, math.equation(block: true, numbering: none, $L(x^?, u) <= L(x^?, u^?) <= L(x, u^?) quad forall x in RR^n, u in RR^m,$))

则称 $(x^?, u^?)$ 是 $L$ 的鞍点。

称

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) sup_(u in RR^m) L(x, u)$))

为由 $L$ 生成的原问题，并记 $p^? = inf_x sup_u L(x, u)$ 为原最优值。称

#align(center, math.equation(block: true, numbering: none, $argmax_(u in RR^m) inf_(x in RR^n) L(x, u)$))

为由 $L$ 生成的对偶问题，并记 $d^? = sup_u inf_x L(x, u)$ 为对偶最优值。在大多数工程背景中，人们从一个优化问题出发，而不是从一个凸–凹鞍函数出发。在这种对偶观下，诀窍在于找到一个能生成所关心的原问题的凸–凹鞍函数。

#example[
  设 $f$ 是 $RR^n$ 上的 CCP 函数，$A in RR^(m times n)$，$b in RR^m$。考虑 Lagrangian

  $ L(x, u) = f(x) + ⟨u, A x - b⟩, $ <eq-lag1>

  它生成原问题

  $ argmin_(x in RR^n) f(x) quad "s.t." quad A x = b $ <eq-primal1>

  以及对偶问题

  $ argmax_(u in RR^m) -f^*(-A^top u) - b^top u. $ <eq-dual1>

  对偶变量 $u$ 也称为 Lagrange 乘子。若约束规范

  #align(center, math.equation(block: true, numbering: none, ${x | A x = b} inter op("int") dom f != emptyset$))

  成立，则 $d^? = p^?$。
]

#example[
  考虑 Lagrangian

  $ L(x, u) = f(x) + ⟨u, A x⟩ - g^*(u), $ <eq-lag2>

  它生成原问题

  $ argmin_(x in RR^n) f(x) + g(A x) $ <eq-primal2>

  以及对偶问题

  $ argmax_(u in RR^m) -f^*(-A^top u) - g^*(u). $ <eq-dual2>

  若约束规范

  #align(center, math.equation(block: true, numbering: none, $A dom f inter op("int") dom g != emptyset$))

  成立，则 $d^? = p^?$。这对原–对偶问题有时称为 Fenchel–Rockafellar 对偶。
]

弱对偶，即 $d^? <= p^?$，总是成立。为证明这一点，注意对任意 $x, u$ 有 $inf_x L(x, u) <= L(x, u)$，于是

#align(center, math.equation(block: true, numbering: none, $d^? = sup_u inf_x L(x, u) <= inf_x sup_u L(x, u) = p^?.$))

强对偶，即 $d^? = p^?$，在凸优化中经常成立但并非总是成立。确保强对偶成立的正则性条件有时称为约束规范。强对偶的约束规范类似于次微分恒等式的正则性条件。感兴趣的读者同样可以参考 [363, 36, 61] 等标准文献中关于这一主题的细致讨论。

完全对偶是指原问题解存在、对偶问题解存在且强对偶成立。完全对偶成立当且仅当 $L$ 有鞍点。在完全对偶成立的前提下，求解原问题与对偶优化问题等价于寻找生成原问题与对偶问题的鞍函数的鞍点。我们将在 §2 与 §3 中看到，完全对偶是确保原–对偶方法收敛的正则性条件。

下面证明这一等价性。假设 $L$ 有鞍点 $(x^?, u^?)$，则

#align(center, math.equation(block: true, numbering: none, $L(x^?, u^?) = inf_x L(x, u^?) <= sup_u inf_x L(x, u) = d^? <= inf_x sup_u L(x, u) = p^? <= sup_u L(x^?, u) = L(x^?, u^?),$))

且处处取等号。由于 $inf_x sup_u L(x, u) = sup_u L(x^?, u)$，$x^?$ 是原问题的解；由于 $inf_x L(x, u^?) = sup_u inf_x L(x, u)$，$u^?$ 是对偶问题的解；由于 $d^? = sup_u inf_x L(x, u) = inf_x sup_u L(x, u) = p^?$，强对偶成立。

反之，假设完全对偶成立，且 $x^?$ 与 $u^?$ 分别是原问题与对偶问题的解。则

#align(center, math.equation(block: true, numbering: none, $inf_x L(x, u^?) = sup_u inf_x L(x, u) = d^? = inf_x sup_u L(x, u) = p^? = sup_u L(x^?, u).$))

由于

#align(center, math.equation(block: true, numbering: none, $L(x^?, u^?) <= sup_u L(x^?, u) = inf_x L(x, u^?) <= L(x^?, u^?),$))

处处取等号，从而得到

#align(center, math.equation(block: true, numbering: none, $sup_u L(x^?, u) = L(x^?, u^?) = inf_x L(x, u^?),$))

即 $(x^?, u^?)$ 是鞍点。

增广 Lagrangian 是一个鞍函数，它在与未增广的对应物共享相同鞍点的同时，还带有额外的项。

#example[
  考虑 Lagrangian $L(x, u) = f(x) + ⟨u, A x - b⟩$ 及其关联的原问题 $argmin_(x in RR^n) f(x)$，s.t. $A x = b$。我们经常使用增广 Lagrangian

  $ L_rho (x, u) = f(x) + ⟨u, A x - b⟩ + rho/2 norm(A x - b)^2 $ <eq-auglag>

  其中 $rho > 0$。容易证明，$(x, u)$ 是 $L$ 的鞍点当且仅当它是 $L_rho$ 的鞍点（对任意 $rho > 0$）。
]

某些增广 Lagrangian 自然地出现在单调算子理论中。本书只是直接使用这些增广 Lagrangian，而不赋予它们额外含义。

=== Slater 约束规范

在凸对偶的语境下，确保强对偶成立的正则性条件有时称为约束规范。所谓的 Slater 约束规范被广泛使用，尽管并非所有约束规范都归功于 Slater。

考虑原问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) f_0 (x) quad "s.t." quad f_i (x) <= 0 quad (i = 1, dots, m), quad A x = b,$))

其中 $f_0, f_1, dots, f_m$ 是 CCP 函数，$A in RR^(p times n)$，$b in RR^p$，它由 Lagrangian

#align(center, math.equation(block: true, numbering: none, $L(x, lambda, nu) = f_0 (x) + sum_(i=1)^m lambda_i f_i (x) + ⟨nu, A x - b⟩ - delta_(RR_+^m)(lambda)$))

生成，其中 $lambda in RR^m$、$nu in RR^p$，而 $RR_+^m = {(lambda_1, dots, lambda_m) | lambda_i >= 0 "对" i = 1, dots, m}$ 是非负象限。

Slater 约束规范指出：若存在 $x$ 使得

#align(center, math.equation(block: true, numbering: none, $x in ri (inter.big_(i=0)^m dom f_i), quad f_i (x) < 0 quad (i = 1, dots, m), quad A x = b,$))

则强对偶成立（即 $d^? = p^?$）；更进一步，若最优值有限（即 $d^? = p^? > -infinity$），则对偶解存在。

=== 邻近算子

设 $f$ 是 $RR^n$ 上的 CCP 函数，$alpha > 0$。定义关于 $alpha f$ 的邻近算子为

#align(center, math.equation(block: true, numbering: none, $Prox_(alpha f)(y) = argmin_(x in RR^n) (alpha f(x) + 1/2 norm(x - y)^2).$))

当 $alpha = 1$ 时，记作 $Prox_f$。若 $f$ 是 CCP 函数，则 $Prox_(alpha f)$ 是良定义的，即 argmin 唯一存在。

我们来证明 $Prox_(alpha f)$ 的良定义性。设 $x_0 in ri dom f$，$g in partial f(x_0)$。（CCP 函数 $f$ 有非空定义域，该定义域是凸的，非空凸集的相对内部非空，而 CCP 函数在其定义域的相对内部上次可微。）于是 $f(x) >= f(x_0) + ⟨g, x - x_0⟩$，且

#align(center, math.equation(block: true, numbering: none, $underbrace(alpha f(x) + 1/2 norm(x - y)^2, = tilde(f)(x)) >= underbrace(alpha f(x_0) + alpha ⟨g, x - x_0⟩ + 1/2 norm(x - y)^2, = h(x)).$))

由于 $lim_(norm(x) -> infinity) h(x) = infinity$ 且 $tilde(f) >= h$，我们有 $lim_(norm(x) -> infinity) tilde(f)(x) = infinity$。因此，由 $tilde(f)(x^k) -> inf_x tilde(f)(x)$ 可推出序列 $x^0, x^1, dots$ 有界。对任意收敛子列 $x^(k_j) -> overline(x)$，$tilde(f)$ 的下半连续性蕴涵 $tilde(f)(overline(x)) <= inf_x tilde(f)(x)$，从而 $tilde(f)(overline(x)) = inf_x tilde(f)(x)$，即解存在。最后，$tilde(f)$ 严格凸，因此极小点唯一。

#example[
  对 $x in RR^n$ 与 $kappa >= 0$，软阈值算子 $S(x; kappa)$ 定义为

  #align(center, math.equation(block: true, numbering: none, $(S(x; kappa))_i = cases(x_i - kappa &"若" kappa < x_i, 0 &"若" -kappa <= x_i <= kappa, x_i + kappa &"若" x_i < -kappa,) quad i = 1, dots, n.$))

  这是关于 $ell_1$ 范数的邻近算子，即 $S(x; kappa) = Prox_(kappa norm(dot)_1)(x)$。

  #align(center, fig-ex112())
]

#example[
  设 $C$ 是非空闭凸集。定义到 $C$ 的投影为

  #align(center, math.equation(block: true, numbering: none, $Pi_C (y) = argmin_(x in C) norm(x - y).$))

  容易验证对任意 $alpha > 0$ 有 $Prox_(alpha delta_C) = Prox_(delta_C) = Pi_C$。在这个意义上，邻近算子推广了投影。
]

一般地，计算一个邻近算子本身就是一个优化问题。然而，对许多有趣的凸函数，邻近算子具有闭式解；若如此，它就适合作为子程序使用。若一个函数的邻近算子计算起来高效，我们就笼统地称该函数是可邻近化的（proximable）。[101]、[310, 第 6 节]、[71, 第 3 节] 以及网站 [79] 等文献收录了可邻近化函数的清单。

单调算子与分裂方法这一领域围绕着如下思想展开：把给定的优化问题（作为整体想必并不简单）分解为更小、更简单的片段，并分别对它们进行操作。这些简单片段就是那些我们可以轻松计算其梯度或邻近算子的函数。

=== 渐近记号

若

#align(center, math.equation(block: true, numbering: none, $limsup_(x_1, dots, x_r -> infinity) (f(x_1, dots, x_r)) / (g(x_1, dots, x_r)) < infinity,$))

则记 $f(x_1, dots, x_r) = O(g(x_1, dots, x_r))$。称其为 $O$-记号（读作“大 O 记号”）。例如 $6 n^2 m + n^(3\/2) m = O(n^2 m)$。

若

#align(center, math.equation(block: true, numbering: none, $limsup_(x_1, dots, x_r -> infinity) (f(x_1, dots, x_r)) / (g(x_1, dots, x_r)) = 0,$))

则记 $f(x_1, dots, x_r) = o(g(x_1, dots, x_r))$。称其为 $o$-记号（读作“小 o 记号”）。例如 $1\/(k log k) = o(1\/k)$。

若

#align(center, math.equation(block: true, numbering: none, $limsup_(x_1, dots, x_r -> infinity) (f(x_1, dots, x_r)) / (g(x_1, dots, x_r)) = 1,$))

则记 $f(x_1, dots, x_r) tilde.op g(x_1, dots, x_r)$，并称 $f$ 与 $g$ 渐近等价。例如 $2 n^2 m^3 + 3 n m^3 tilde.op 2 n^2 m^3$。

以上是渐近记号的例子。渐近记号有助于刻画当输入趋于某个感兴趣的区间时函数的极限行为。在讨论方法的收敛性时，感兴趣的区间通常是 $k -> infinity$（$k$ 为迭代计数），因为我们想知道方法最终如何表现。在讨论问题规模时，感兴趣的区间是 $m, n -> infinity$（$m, n$ 描述问题规模），因为评价一个方法，看的是它求解大型（困难）问题的能力，而不是小型（简单）问题。这并不是说非渐近的信息无关紧要；有时我们应当追问：渐近记号所描述的行为要到多大的迭代次数或问题规模才会显现。尽管如此，渐近记号仍是一种有用的简化。

#unnumhead[文献注记]

Boyd、Duchi 与 Vandenberghe 撰写的 10 页次梯度讲义 [30] 是学习次梯度的极佳资源。Rockafellar 教材 [361] 的第 23 章同样是认真处理次梯度凸分析的优秀资料。

共轭函数在凸分析中的应用由 Fenchel 开创，其成果最早见于他未发表的讲义，后来以油印本形式流传 [154]。特别地，当 $f$ 是 CCP 函数时 $f = f^(**)$ 这一结果称为 Fenchel–Moreau 定理，最早出现在 [153] 与 [154, 定理 37] 中。

在严谨的微积分与分析处理中，偏导数的存在性、可微性与连续可微性被仔细区分。然而对凸函数而言，这些概念是一致的。由 [361, 定理 25.2]，若 $f$ 是凸函数且 $x in RR^n$ 满足 $f(x) < infinity$，则 $f$ 在 $x$ 处可微当且仅当

#align(center, math.equation(block: true, numbering: none, $(partial f) / (partial x_i)(x) = lim_(h -> 0) (f(x + h e_i)) / h$))

对所有 $i = 1, dots, n$ 存在且有限（其中 $e_i$ 是第 $i$ 个单位向量，且极限为双侧极限）。由 [361, 推论 25.5.1]，若 $f : RR -> RR$ 是凸且可微的，则 $f$ 必连续可微；也就是说，当 $f$ 是凸函数时，对一切 $x in RR^n$ 存在 $nabla f(x)$ 蕴涵 $nabla f(x)$ 连续。

当函数二次连续可微时，证明强凸性与光滑性的等价定义确实等价，是向量微积分中相对直接的练习。一般情形的证明可参见 [288] 等文献。光滑性定义的等价性称为 Baillon–Haddad 定理 [43, 推论 10] [22]。

凸对偶有多种相关但不同的观点。把原–对偶问题对视为一个更大鞍点问题的两半，这一观点由 Dantzig、Eisenberg 与 Cottle [126]、Stoer [409, 410] 以及 Mangasarian 与 Ponstein [281] 在 20 世纪 60 年代中期发展起来。本书的表述紧贴 Rockafellar 1974 年的著作 [363]。这本 74 页的书至今仍是凸对偶领域最好的参考之一。

确保优化中强对偶成立的正则性条件是一个研究丰富的领域。最广泛使用的此类条件——Slater 约束规范——可以追溯到 1950 年 [393]。Rockafellar 的著作 [363] 对此主题有详尽讨论。

为补充 §1.2 的讨论：事实上，利用凸函数的性质，可以为梯度法建立改进的速率 $norm(nabla f(x^k))^2 <= O(1\/k^2)$ [423, 定理 3]；但这一结果无法仅用单调算子的性质建立。

#unnumhead[习题]

#exer("1.1")[设 $bb(T)_1 : RR^n -> RR^m$ 是 $L_1$-Lipschitz 的，$bb(T)_2 : RR^n -> RR^m$ 是 $L_2$-Lipschitz 的。证明 $alpha_1 bb(T)_1 + alpha_2 bb(T)_2$ 是 $(abs(alpha_1) L_1 + abs(alpha_2) L_2)$-Lipschitz 的。]

#exer("1.2")[设 $f$ 是 $RR^n$ 上的凸函数。证明对任意 $x in RR^n$，$partial f(x)$ 是闭凸集。
  *提示。* 把 $partial f(x)$ 写成闭半空间的交。
  *注记。* 记住 $partial f(x)$ 可以是空集，但空集是闭凸集。]

#exer("1.3")[证明：若 $f$ 是 $RR^m$ 上的 CCP 函数，$A in RR^(m times n)$，且 $g(x) = f(A x)$，则对所有 $x in RR^n$ 有 $partial g(x) supset.eq A^top partial f(A x)$。再证明：若 $f$ 与 $g$ 是 $RR^n$ 上的 CCP 函数，则对所有 $x in RR^n$ 有 $partial (f + g)(x) supset.eq partial f(x) + partial g(x)$。]

#exer("1.4")[考虑函数 $f : RR^2 -> RR union {plus.minus infinity}$，定义为

  #align(center, math.equation(block: true, numbering: none, $f(x, y) = cases(x^2\/y &"若" y > 0, 0 &"若" x = y = 0, infinity &"否则".)$))

  显然 $f$ 是真的，并且可以证明 $f$ 是凸的。证明：
  (a) $f$ 是闭的；
  (b) $f|_(dom f) : dom f -> RR$ 在 $(0, 0)$ 处不连续，即证明 $f$ 限制在其有限处不连续。
  *注记。* 这个例子说明 CCP 函数不必在其定义域上连续。在凸优化中，下半连续性而非连续性才是受关注的正则性条件。不过，真凸函数在其定义域的相对内部上是连续的。]

#exer("1.5")[带 Slater 条件的极小点存在性。设 $f$ 是 $RR^m$ 上的 CCP 函数，$y in RR^m$，$A in RR^(m times n)$。假设 $R(A^top) inter ri dom f^* != emptyset$。考虑由 Lagrangian

  #align(center, math.equation(block: true, numbering: none, $L(mu, nu, x) = f^*(nu) - mu^top y + 1/2 norm(mu)^2 + ⟨x, A^top mu - nu⟩$))

  生成的优化问题

  #align(center, math.equation(block: true, numbering: none, $argmin_(mu in RR^m, nu in RR^n) f^*(nu) - mu^top y + 1/2 norm(mu)^2 quad "s.t." quad A^top mu - nu = 0.$))

  利用 Slater 约束规范证明

  #align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) f(x) + (1\/2) norm(A x - y)^2 != emptyset.$))]

#exer("1.6")[增广 Lagrangian 的鞍点。设 $f$ 是 $RR^n$ 上的 CCP 函数，$A in RR^(m times n)$，$b in RR^m$。证明 Lagrangian

  #align(center, math.equation(block: true, numbering: none, $L(x, u) = f(x) + ⟨u, A x - b⟩$))

  与增广 Lagrangian

  #align(center, math.equation(block: true, numbering: none, $L_alpha (x, u) = f(x) + ⟨u, A x - b⟩ + alpha/2 norm(A x - b)^2, quad alpha > 0$))

  共享相同的鞍点集合。]

#exer("1.7")[假设 CCP 函数 $f : RR^n -> RR union {plus.minus infinity}$ 可邻近化。定义 $g : RR^n times RR^n -> RR union {plus.minus infinity}$ 为 $g(x_1, x_2) = f(x_1 + x_2)$。证明

  #align(center, math.equation(block: true, numbering: none, $Prox_g (x_1, x_2) = 1/2 vec(x_1 - x_2 + Prox_(2f)(x_1 + x_2), x_2 - x_1 + Prox_(2f)(x_1 + x_2)).$))

  类似地，证明若 $h(x_1, x_2) = f(x_1 - x_2)$，则

  #align(center, math.equation(block: true, numbering: none, $Prox_h (x_1, x_2) = 1/2 vec(x_1 + x_2 + Prox_(2f)(x_1 - x_2), x_1 + x_2 - Prox_(2f)(x_1 - x_2)).$))

  *提示。* 注意 $g = f compose mat(I, I)$，并证明 $(y_1, y_2) = Prox_g (x_1, x_2)$ 当且仅当存在 $v in partial f(y_1 + y_2)$ 使得 $0 = v + (y_1 - x_1)$ 且 $0 = v + (y_2 - x_2)$。]

#exer("1.8")[假设 CCP 函数 $f : RR^n -> RR union {plus.minus infinity}$ 可邻近化。设 $a = (a_1, dots, a_m) in RR^m$ 满足 $a != 0$。定义 $g : RR^(m n) -> RR union {plus.minus infinity}$ 为

  #align(center, math.equation(block: true, numbering: none, $g(x_1, dots, x_m) = f(a_1 x_1 + dots.c + a_m x_m).$))

  证明

  #align(center, math.equation(block: true, numbering: none, $v = 1 / norm(a)^2 (a_1 x_1 + dots.c + a_m x_m - Prox_(norm(a)^2 f)(a_1 x_1 + dots.c + a_m x_m)),$))

  #align(center, math.equation(block: true, numbering: none, $Prox_g (x_1, dots, x_m) = vec(x_1 - a_1 v, dots.v, x_m - a_m v).$))]

#exer("1.9")[基本的法锥例子。设 $RR_+^n = {(x_1, dots, x_n) | x_i >= 0 "对" i = 1, dots, n}$ 为非负象限。
  (a) 刻画 $NN_(RR_+^n)$，即对所有 $x in RR_+^n$ 描述集合 $NN_(RR_+^n)(x)$。
  (b) 设 $f : RR^n -> RR^n$ 是 CCP 且可微的。不使用次微分恒等式 $partial (f + g) = partial f + partial g$，直接证明 $x$ 是问题 $argmin_(x in RR^n) f(x)$，s.t. $x >= 0$ 的解当且仅当 $-nabla f(x) in NN_(RR_+^n)(x)$。]

#exer("1.10")[线性规划对偶。考虑凸–凹鞍函数

  #align(center, math.equation(block: true, numbering: none, $L(x, nu, mu) = ⟨c, x⟩ + ⟨A x + b, nu⟩ - ⟨x, mu⟩ - delta_(RR_+^m)(nu) - delta_(RR_+^n)(mu),$))

  它关于 $x in RR^n$ 是凸的，关于 $(nu, mu) in RR^m times RR^n$ 是凹的。这里 $RR_+^m$ 与 $RR_+^n$ 分别表示 $m$ 维与 $n$ 维非负象限。记住 $delta_C$ 表示关于集合 $C$ 的指示函数。

  证明鞍函数 $L$ 生成原问题

  #align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) c^top x quad "s.t." quad A x + b <= 0, quad x >= 0,$))

  其中不等式表示逐元素非负。证明 $L$ 生成一个等价于

  #align(center, math.equation(block: true, numbering: none, $argmax_(nu in RR^m) b^top nu quad "s.t." quad c + A^top nu >= 0, quad nu >= 0$))

  的对偶问题。]
