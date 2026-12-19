// 第 5 章 随机化坐标更新方法
#import "style.typ": *

#counter(math.equation).update(0)
#counter("example").update(0)

= 随机化坐标更新方法

本章介绍随机化坐标更新不动点迭代（RC-FPI），这是一种随机更新随机选中的坐标的方法。

== 随机化坐标不动点迭代

把 $x in RR^n$ 划分为 $m$ 个互不重叠的块，大小分别为 $n_1, dots, n_m$，于是 $n = n_1 + dots.c + n_m$。写 $x = (x_1, dots, x_m)$，其中 $x_i in RR^(n_i)$（$i = 1, dots, m$）。给定算子 $bb(T) : RR^n -> RR^n$，把输出也划分为 $m$ 块并写成

#align(center, math.equation(block: true, numbering: none, $bb(T)(x) = mat((bb(T)(x))_1; dots.v; (bb(T)(x))_m),$))

其中 $(bb(T)(x))_i in RR^(n_i)$（$i = 1, dots, m$）。对每个 $i = 1, dots, m$，定义 $bb(T)_i : RR^n -> RR^n$ 为

#align(center, math.equation(block: true, numbering: none, $bb(T)_i (x) = mat(x_1; dots.v; x_(i-1); (bb(T)(x))_i; x_(i+1); dots.v; x_m),$))

即 $bb(T)_i$ 在第 $i$ 块上等于 $bb(T)$，在其他块上是恒等映射。当 $n_i = 1$ 时，第 $i$ 块对应单个坐标。有些作者用“块”（block）一词表示多于一个坐标的集合，而把“坐标”一词留给单个坐标。在本书中，我们互换使用这两个词。

对 $bb(T) : RR^n -> RR^n$，考虑不动点问题

#align(center, math.equation(block: true, numbering: none, $"求" x in RR^n: x = bb(T)x.$))

坐标更新不动点迭代（C-FPI）是

#align(center, math.equation(block: true, numbering: none, $"选择" i(k) in {1, dots, m}; quad x^(k+1) = bb(T)_(i(k))(x^k).$))

在第 $k$ 次迭代，C-FPI 选择一个指标 $i(k)$ 并只更新第 $i(k)$ 块。指定 $i(k)$ 的选择规则就完全指定了该方法。

如何选择 $i(k)$ 并非一个简单的问题。有许多各具不同优缺点的块选择规则。常见的选择规则包括：循环规则，按循环次序选择各块；本质循环规则，允许每个坐标在每个“循环”中出现一次或多次；贪心规则，选择能带来最大进展的块（进展可按多种方式度量）；以及随机规则，随机选择各块。

本章聚焦于均匀概率的随机规则，因为其分析最简单。更具体地说，我们独立均匀随机地选择 $i(k) in {1, dots, m}$。在这一选择规则下，C-FPI 成为随机化坐标更新不动点迭代（RC-FPI），我们把它写成

#align(center, math.equation(block: true, numbering: none, $i(k) tilde.op "IID Uniform"{1, dots, m}; quad x^(k+1) = bb(T)_(i(k))(x^k).$))

RC-FPI 的收敛性质与原始 FPI 类似，其证明由类似的论证得出。（关于具有非均匀坐标选择概率的 RC-FPI，见习题 5.3。）

#theorem[
  假设 $bb(T) : RR^n -> RR^n$ 是 $theta$-平均的，其中 $theta in (0, 1)$，且 $Fix bb(T) != emptyset$。假设随机指标 $i(0), i(1), dots in {1, dots, m}$ 独立同分布且具有均匀概率。则对任意起点 $x^0 in RR^n$，$x^(k+1) = bb(T)_(i(k)) x^k$ 以概率 1 收敛到某一个不动点，即

  #align(center, math.equation(block: true, numbering: none, $x^k -> x^?$))

  以概率 1 对某个 $x^? in Fix bb(T)$ 成立。量 $EE dist^2(x^k, Fix bb(T))$ 以及对任意 $x^? in Fix bb(T)$ 的 $EE norm(x^k - x^?)^2$ 都随 $k$ 单调不增。最后，有

  #align(center, math.equation(block: true, numbering: none, $dist(x^k, Fix bb(T)) -> 0$))

  以概率 1 成立。
]

#proof[
  定义 $bb(S)$ 使 $bb(T) = bb(I) - theta bb(S)$，定义 $bb(S)_i$ 使 $bb(T)_i = bb(I) - theta bb(S)_i$。于是对 $i = 1, dots, m$ 有

  #align(center, math.equation(block: true, numbering: none, $bb(S)_i (x) = mat(0; dots.v; 0; (bb(S)(x))_i; 0; dots.v; 0).$))

  我们也可以把迭代 $x^(k+1) = bb(T)_(i(k)) x^k$ 表达为

  #align(center, math.equation(block: true, numbering: none, $x^(k+1) = x^k - theta bb(S)_(i(k)) x^k.$))

  容易验证：$bb(T)$ 是 $theta$-平均的当且仅当 $bb(S)$ 是 $(1\/2)$-余强制的：

  #align(center, math.equation(block: true, numbering: none, $bb(T) "是" theta "-平均的" <==> 1/theta bb(T) - (1/theta - 1) bb(I) "非扩张" <==> bb(I) - bb(S) "非扩张" <==> norm(x - bb(S)x - y + bb(S)y)^2 <= norm(x - y)^2 quad forall x, y in RR^n <==> 1/2 norm(bb(S)x - bb(S)y)^2 <= ⟨x - y, bb(S)x - bb(S)y⟩ quad forall x, y in RR^n <==> bb(S) "是" (1\/2) "-余强制的."$))

  显然，$x^? = bb(T)x^?$ 当且仅当 $0 = bb(S)x^?$。因此对任意 $x^? in Fix bb(T) = Zer bb(S)$ 与任意 $x in RR^n$，有

  $ 1/2 norm(bb(S)x)^2 <= ⟨bb(S)x, x - x^?⟩. $ <eq-rc-coco>

  在 §2 的定理 1 中，序列 $x^0, x^1, dots$ 是确定性的。然而在本定理中，每个 $x^(k+1)$ 都是依赖于 $i(k), i(k-1), dots, i(0)$ 的随机变量。初始点 $x^0$ 不是随机的。写 $EE$ 为关于所有随机变量 $i(0), i(1), dots$ 的（全）期望。写 $EE_k$ 为在给定过去随机变量 $i(k-1), i(k-2), dots, i(0)$ 的条件下关于 $i(k)$ 的条件期望。则由全期望律有 $EE[EE_k[X]] = EE[X]$。

  由于 $x^k$ 的随机性只依赖于 $i(k-1), dots, i(0)$ 而不依赖于 $i(k)$，有 $EE_k[x^k] = x^k$。于是

  $ EE_k[bb(S)_(i(k)) x^k] = 1/m bb(S)x^k, $ <eq-rc-mean>

  $ EE_k norm(bb(S)_(i(k)) x^k)^2 = 1/m norm(bb(S)x^k)^2. $ <eq-rc-norm>

  （注意 (5.3) 并非由期望的线性性推出，而是由平方范数 $norm(dot)^2$ 关于各指标可分离这一事实推出。）

  *第一步。* 对任意 $x^? in Fix bb(T)$，有

  #align(center, math.equation(block: true, numbering: none, $norm(x^(k+1) - x^?)^2 = norm(x^k - theta bb(S)_(i(k)) x^k - x^?)^2 = norm(x^k - x^?)^2 - 2 theta ⟨bb(S)_(i(k)) x^k, x^k - x^?⟩ + theta^2 norm(bb(S)_(i(k)) x^k)^2.$))

  对两边取条件期望 $EE_k$ 并利用 (5.2) 与 (5.3)，得

  $ EE_k norm(x^(k+1) - x^?)^2 = norm(x^k - x^?)^2 - 2 theta ⟨EE_k[bb(S)_(i(k)) x^k], x^k - x^?⟩ + theta^2 EE_k norm(bb(S)_(i(k)) x^k)^2 = norm(x^k - x^?)^2 - (2 theta)/m ⟨bb(S)x^k, x^k - x^?⟩ + (theta^2)/m norm(bb(S)x^k)^2 <= norm(x^k - x^?)^2 - theta/m (1 - theta) norm(bb(S)x^k)^2, $ <eq-rc-core>

  其中不等式来自 (5.1)。对 (5.4) 两端取全期望得

  #align(center, math.equation(block: true, numbering: none, $EE norm(x^(k+1) - x^?)^2 <= EE norm(x^k - x^?)^2 - (theta\/m)(1 - theta) EE norm(bb(S)x^k)^2.$))

  因此 $EE norm(x^k - x^?)^2$ 随 $k$ 单调不增。对两边关于 $x^? in Fix bb(T)$ 取极小，得到 $EE dist^2(x^k, Fix bb(T))$ 的单调性。

  *第二步。* 接下来证明迭代点的收敛性。不等式 (5.4) 使序列 $(norm(x^k - x^?)^2)_(k=0,1,...)$ 成为非负上鞅。我们应用上鞅收敛定理（我们在附录中把它作为定理 29 陈述），得到：

  (i) $sum_(k=0)^infinity norm(bb(S)x^k)^2 < infinity$；
  (ii) $lim_(k -> infinity) norm(x^k - x^?)$ 存在，

  二者均以概率 1 成立。注意 (i) 蕴涵 $norm(bb(S)x^k)^2 -> 0$，(ii) 蕴涵 $x^k$ 以概率 1 有界。（极限 $lim_(k -> infinity) norm(x^k - x^?)$ 是依赖于 $x^?$ 与随机指标 $i(0), i(1), dots$ 的随机变量。）对每个 $x^?$，收敛以概率 1 发生。接下来我们应用命题 1（下面陈述并证明），得出结论：以概率 1，对一切 $x^? in Fix bb(T)$，$lim_(k -> infinity) norm(x^k - x^?)$ 存在。于是 $x^k -> x^?$ 以概率 1 成立，这由与定理 1 相同的论证得出，只需在每个命题后附上“以概率 1”。

  命题 1 在定理 2 中的必要性是微妙的。由于我们先选 $x^? in Fix bb(T)$ 再应用上鞅收敛定理，所以“$lim_(k -> infinity) norm(x^k - x^?)$ 以概率 1 存在”的结论一次只对一个不动点 $x^?$ 成立。没有正式论证，当 $Fix bb(T)$ 不是单点集因而有不可数多个不动点时，这并不立即蕴涵“对一切 $x^? in Fix bb(T)$，$lim_(k -> infinity) norm(x^k - x^?)$ 以概率 1 存在”。
]

#proposition[
  设 $Y subset.eq RR^n$，$x^0, x^1, dots$ 是随机序列。则命题 1 蕴涵命题 2。
  1. 对一切 $y in Y$［以概率 1，$lim_(k -> infinity) norm(x^k - y)$ 存在］。
  2. 以概率 1，［对一切 $y in Y$，$lim_(k -> infinity) norm(x^k - y)$ 存在］。
]

#proof[
  *命题 1 的证明。* 该证明利用了 $RR^n$ 的可分性，即 $RR^n$ 包含一个可数稠密子集。

  特别地，$Y subset.eq RR^n$ 有可数稠密子集 ${y^1, y^2, dots}$。由命题 1，给定 $i in {1, 2, dots}$，存在概率 1 事件 $Omega(y^i)$ 使得对一切 $omega in Omega(y^i)$，$lim_(k -> infinity) norm(x^k(omega) - y^i)$ 存在。因此对一切 $i in {1, 2, dots}$ 以及 $omega in inter.big_(i=1,2,...) Omega(y^i)$，$lim_(k -> infinity) norm(x^k(omega) - y^i)$ 存在；而 $inter.big_(i=1,2,...) Omega(y^i)$ 是概率 1 事件，因为它是概率 1 事件的可数交。

  （换言之：以概率 1，［对一切 $i = 1, 2, dots$，$lim_(k -> infinity) norm(x^k - y^i)$ 存在］。微妙之处在于：概率 1 事件的不可数交未必有概率 1。）

  现在任取 $y in Y$。若能证明对 $omega in inter.big_(i=1,2,...) Omega(y^i)$，$norm(x^k(omega) - y)$ 收敛，则命题 2 得证。为此任取 $epsilon > 0$。由于 ${y^1, y^2, dots} subset.eq Y$ 稠密，存在 $y^i in Y$ 使得 $norm(y^i - y) <= epsilon$。由三角不等式得到如下上下界：

  #align(center, math.equation(block: true, numbering: none, $norm(x^k(omega) - y) <= norm(x^k(omega) - y^i) + norm(y^i - y) <= norm(x^k(omega) - y^i) + epsilon; quad norm(x^k(omega) - y) >= norm(x^k(omega) - y^i) - norm(y^i - y) >= norm(x^k(omega) - y^i) - epsilon.$))

  由于 $omega in Omega subset Omega(y^i)$，

  #align(center, math.equation(block: true, numbering: none, $lim sup_(k -> infinity) norm(x^k(omega) - y) <= lim_(k -> infinity) norm(x^k(omega) - y^i) + epsilon; quad lim inf_(k -> infinity) norm(x^k(omega) - y) >= lim_(k -> infinity) norm(x^k(omega) - y^i) - epsilon,$))

  合起来得

  #align(center, math.equation(block: true, numbering: none, $0 <= lim sup_(k -> infinity) norm(x^k(omega) - y) - lim inf_(k -> infinity) norm(x^k(omega) - y) <= 2 epsilon.$))

  由于 $epsilon > 0$ 任意，我们得出结论

  #align(center, math.equation(block: true, numbering: none, $lim sup_(k -> infinity) norm(x^k(omega) - y) = lim inf_(k -> infinity) norm(x^k(omega) - y) = lim_(k -> infinity) norm(x^k(omega) - y).$))
]

用数学语言说，命题 1 的关键思想是：(i) $Y$ 有可数稠密子集；(ii) 函数序列 ${norm(x^k - dot)}$ 在 $Y$ 的可数稠密子集上有极限；(iii) 若等度连续的函数序列在度量空间的稠密子集上有极限，则极限在整个度量空间上存在。

== 坐标友好与扩展坐标友好算子

虽然无论 $bb(T)$ 的计算结构如何定理 2 都成立，但当 $bb(T)$ 是坐标友好或扩展坐标友好时，RC-FPI 在计算上是有效的。

=== 坐标友好算子

设 $z = (z_1, dots, z_m) in RR^n$，$z_i in RR^(n_i)$（$i = 1, dots, m$）。若

#align(center, math.equation(block: true, numbering: none, $max_(i=1,...,m) F[x |-> z_i] << F[x |-> z],$))

则称该方法（计算 $x |-> z$ 的方法）是坐标友好的。何为 $<<$ 取决于上下文；但当对某个不太大的 $C > 0$ 有

#align(center, math.equation(block: true, numbering: none, $F[x |-> z_i] tilde.op C/m F[x |-> {z_1, dots, z_m}] quad (i = 1, dots, m)$))

时，我们可以放心地说该方法坐标友好。同样，有些作者使用“块坐标友好”这一术语，而把“坐标友好”保留给 $n_1 = dots.c = n_m = 1$ 的情形，但本书不作这一区分。

若计算 $x |-> z$ 的方法是坐标友好的，则对 $p >= m$，

#align(center, math.equation(block: true, numbering: none, $F_p[x |-> z] = max_(i=1,...,m) F[x |-> z_i] << F[x |-> z],$))

因此坐标友好的方法是可并行化的。

最后，若存在坐标友好的方法计算 $x |-> bb(T)_i x$（$i = 1, dots, m$），则称算子 $bb(T) : RR^n -> RR^n$ 是坐标友好的。

#example[
  仿射算子 $bb(T)x = A x + b$（其中 $A in RR^(n times n)$、$b in RR^n$）在 $n_i << n$（$i = 1, dots, m$）时是坐标友好的，因为

  #align(center, math.equation(block: true, numbering: none, $F[x |-> bb(T)x] tilde.op 2 n^2, quad F[x |-> bb(T)_i x] tilde.op 2 n n_i.$))
]

#example[
  若 $bb(T)(x) = (bb(U)_1 (x_1), dots, bb(U)_m (x_m))$，其中 $bb(U)_i : RR^(n_i) -> RR^(n_i)$（$i = 1, dots, m$），则称 $bb(T) : RR^n -> RR^n$ 是可分算子。若 $max_(i=1,...,m) F[x_i |-> bb(U)_i (x_i)] << F[x |-> bb(T)(x)]$，则可分算子是坐标友好的。（与（块）对角矩阵相乘就是一例。）

  若函数 $f : RR^n -> RR$ 具有形式 $f(x) = sum_(i=1)^m f_i (x_i)$，其中 $f_i : RR^(n_i) -> RR$（$i = 1, dots, m$），则称 $f$ 是可分函数。若 $f$ 可分且可微，则 $nabla f$ 可分。若 $f$ 可分且是 CCP 函数，则 $Prox_f$ 可分。

  在优化问题中，可分约束形如 $x_i in C_i$（$i = 1, dots, m$）。到可分约束上的投影是可分算子。一个常见例子是盒约束，形如 $a_i <= x_i <= b_i$（$i = 1, dots, m$），其中 $n_1 = dots.c = n_m = 1$、$a_i in [-infinity, infinity)$、$b_i in (-infinity, infinity]$ 且 $a_i <= b_i$。
]

=== 扩展坐标友好

若存在辅助量 $y(x)$ 使得

#align(center, math.equation(block: true, numbering: none, $max_(i=1,...,m) F[{x, y(x)} |-> {bb(T)_i x, y(bb(T)_i x)}] << F[x |-> bb(T)x],$))

则称算子 $bb(T) : RR^n -> RR^n$ 是扩展坐标友好的。

换言之，只要辅助量 $y(x)$ 保存在内存中，计算 $bb(T)_i (x)$ 就是高效的。

*更多坐标记号。* 我们继续使用记号 $x = (x_1, dots, x_m)$，其中 $x_i in RR^(n_i)$（$i = 1, dots, m$）。给定矩阵 $A in RR^(r times n)$，令 $A_(:,i) in RR^(r times n_i)$ 为 $A$ 中对应于第 $i$ 块的列构成的子矩阵（$i = 1, dots, m$）。于是

#align(center, math.equation(block: true, numbering: none, $A = mat(A_(:,1), dots.c, A_(:,m)).$))

在此记号下，有 $A x = A_(:,1) x_1 + dots.c + A_(:,m) x_m$。记 $A^top_(:,i) = (A_(:,i))^top in RR^(n_i times r)$（$i = 1, dots, m$）。当 $f$ 可微时，写

#align(center, math.equation(block: true, numbering: none, $nabla f(x) = mat(nabla_1 f(x); dots.v; nabla_m f(x)),$))

于是 $(nabla f(x))_i = nabla_i f(x)$（$i = 1, dots, m$）。

*例子：最小二乘上的梯度下降。* 考虑最小二乘问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) 1/2 norm(A x - b)^2,$))

其中 $A in RR^(r times n)$、$b in RR^r$。考虑梯度下降算子

#align(center, math.equation(block: true, numbering: none, $bb(T)(x) = x - alpha A^top (A x - b).$))

当 $r >> n$ 时，$bb(T)$ 可并行化但不是坐标友好的；不过它是扩展坐标友好的。

不并行时，求值 $bb(T)$ 需要

#align(center, math.equation(block: true, numbering: none, $F[x |-> bb(T)x] = O(r n).$))

假设 $p <= min{r, n}$，$bb(T)$ 是可并行化的，因为

#align(center, math.equation(block: true, numbering: none, $F_p[x |-> bb(T)x] = F_p[{A, x} |-> A x] + F_p[{A^top, A x} |-> A^top (A x)] = O(r n \/ p).$))

$bb(T)$ 不是坐标友好的，因为

#align(center, math.equation(block: true, numbering: none, $F[x |-> bb(T)_i x] = F[x |-> A x] + F[A x |-> bb(T)_i x] = O(r n) + O(r n_i) = O(r n).$))

然而，当我们维护辅助量 $A x$ 时，$bb(T)$ 是扩展坐标友好的，因为若使用公式

#align(center, math.equation(block: true, numbering: none, $A(bb(T)_i x) = A x + A_(:,i)((bb(T)x)_i - x_i),$))

则

#align(center, math.equation(block: true, numbering: none, $F[{x, A x} |-> {bb(T)_i x, A(bb(T)_i x)}] = O(r n_i).$))

因此，采用该 $bb(T)$ 的 C-FPI：

#align(center, math.equation(block: true, numbering: none, $x_(i(k))^(k+1) = x_(i(k))^k - alpha A^top_(:,i(k))(y^k - b); quad x_j^(k+1) = x_j^k quad (j != i(k)); quad y^(k+1) = y^k + A_(:,i(k))(x_(i(k))^(k+1) - x_(i(k))^k)$))

每次迭代需要 $O(r n_(i(k)))$ 个 flops。注意对 $j != i(k)$ 的“步”$x_j^(k+1) = x_j^k$ 不需要 flops。我们初始化 $x^0 = 0$ 与 $y^0 = A x^0 = 0$。

另一种预先计算 $A^top A$ 与 $A^top b$ 并使用公式 $bb(T)(x) = x - alpha((A^top A)x - A^top b)$ 的做法，在如前所述 $r >> n$ 时并不有效。预计算

#align(center, math.equation(block: true, numbering: none, $F[{A, b} |-> {A^top A, A^top b}] = O(r n^2)$))

可能昂贵得难以承受，而且

#align(center, math.equation(block: true, numbering: none, $F[{x^k, A^top A, A^top b} |-> x_(i(k))^(k+1)] = O(n n_(i(k)))$))

比 $O(r n_(i(k)))$ 更大。

== 方法

本节给出 RC-FPI 的几个实例。书写迭代时，我们只指定被更新的块；并隐含 $i(k)$ 的选择规则是 IID 均匀的，且其他块不更新。

*坐标梯度下降。* 考虑问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) f(x),$))

其中 $f$ 可微。则应用于 $bb(I) - alpha nabla f$ 的 RC-FPI 为

#align(center, math.equation(block: true, numbering: none, $x_(i(k))^(k+1) = x_(i(k))^k - alpha nabla_(i(k)) f(x^k),$))

称为随机化/随机坐标梯度下降（方法）。若极小点存在、$f$ 是 $L$-光滑的且 $alpha in (0, 2\/L)$，则该方法收敛。

一般地，$bb(I) - alpha nabla f$ 未必是扩展坐标友好的。然而，机器学习中的一个设定确实导致扩展坐标友好的算子：

#align(center, math.equation(block: true, numbering: none, $f(x) = sum_(j=1)^r ell_j (a_j^top x - b_j),$))

其中 $a_1, dots, a_r in RR^n$、$b_1, dots, b_r in RR$，$ell_1, dots, ell_r$ 是 $RR$ 上可微的 CCP 函数。当 $ell_j (x) = (1\/2) x^2$（$j = 1, dots, r$）时，问题退化为熟悉的最小二乘问题。写

#align(center, math.equation(block: true, numbering: none, $A = mat(— a_1^top —; dots.v; — a_r^top —) in RR^(r times n), quad ell(y) = sum_(j=1)^r ell_j (y_j).$))

则 $nabla ell(x) = (ell_1'(x_1), dots, ell_r'(x_r))$。于是，保持 $y^k = A x^k$ 的随机坐标梯度下降

#align(center, math.equation(block: true, numbering: none, $x_(i(k))^(k+1) = x_(i(k))^k - alpha A^top_(:,i(k)) nabla ell(y^k - b); quad y^(k+1) = y^k + A_(:,i(k))(x_(i(k))^(k+1) - x_(i(k))^k)$))

在 $max_(j=1,...,r) F[x |-> ell_j'(x)] = O(1)$ 时，每次迭代代价为 $O(r n_(i(k)))$。

*带逐块步长的坐标梯度下降。* 考虑问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) f(x),$))

其中 $f$ 是 $L$-光滑的。对任意对角矩阵

#align(center, math.equation(block: true, numbering: none, $D = mat(beta_1 I_(n_1), , , ; , beta_2 I_(n_2), , ; , , dots.down, ; , , , beta_m I_(n_m)),$))

其中 $beta_i > 0$ 且 $I_(n_i) in RR^(n_i times n_i)$ 是 $n_i times n_i$ 单位矩阵（$i = 1, dots, m$），所述问题等价于

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) f(D x).$))

应用于等价问题的随机坐标梯度法为

#align(center, math.equation(block: true, numbering: none, $x_(i(k))^(k+1) = x_(i(k))^k - alpha_(i(k)) nabla_(i(k)) f(x^k),$))

其中 $alpha_(i(k)) = alpha beta_(i(k))$。在实践中，使用非均匀的逐块步长对于使随机坐标梯度法比（完全确定性的）梯度法更快通常是必要的。

*坐标邻近梯度下降。* 考虑问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) f(x) + sum_(i=1)^m g_i (x_i),$))

其中 $f$ 是 CCP 且可微的，$g_1, dots, g_m$ 是 CCP 函数。换言之，考虑极小化一个可微函数与一个可分函数之和的问题。写 $g(x) = sum_(i=1)^m g_i (x_i)$。由于 $g$ 可分，$Prox_(alpha g)$ 也可分。

采用 FBS 算子 $Prox_(alpha g)(I - alpha nabla f)$ 的 RC-FPI 为

#align(center, math.equation(block: true, numbering: none, $x_(i(k))^(k+1) = Prox_(alpha g_(i(k)))(x_(i(k))^k - alpha nabla_(i(k)) f(x^k)),$))

称为坐标邻近梯度下降（方法）。若极小点存在、$f$ 是 $L$-光滑的且 $alpha in (0, 2\/L)$，则该方法收敛。用相同的逐块步长论证，可得

#align(center, math.equation(block: true, numbering: none, $x_(i(k))^(k+1) = Prox_(alpha_(i(k)) g_(i(k)))(x_(i(k))^k - alpha_(i(k)) nabla_(i(k)) f(x^k)),$))

其中 $alpha_1, dots, alpha_m > 0$。与前面一样，实践中使用非均匀的逐块步长以实现加速很重要。

一般地，当 $g$ 不可分时，无法高效实现采用 $Prox_(alpha g)(I - alpha nabla f)$ 的 RC-FPI。即使求 $Prox_(alpha g)$ 的单个坐标，也需要 $x - alpha nabla f(x)$ 的完整输出。

*随机对偶坐标上升。* 考虑问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^r) g(x) + sum_(i=1)^n ell_i (a_i^top x - b_i),$))

其中 $g$ 是 $RR^r$ 上的强凸 CCP 函数（故 $g^*$ 光滑），$ell_i$ 是 $RR$ 上的 CCP 函数（$i = 1, dots, n$）。写

#align(center, math.equation(block: true, numbering: none, $A = mat(— a_1^top —; dots.v; — a_n^top —) in RR^(n times r), quad b = mat(b_1; dots.v; b_n) in RR^n.$))

该原问题由 Lagrangian

#align(center, math.equation(block: true, numbering: none, $L(x, u) = g(x) + ⟨u, A x - b⟩ - sum_(i=1)^n ell_i^*(u_i)$))

生成。相应的对偶问题为

#align(center, math.equation(block: true, numbering: none, $argmax_(u in RR^n) -g^*(-A^top u) - b^top u - sum_(i=1)^n ell_i^*(u_i).$))

应用于对偶问题的随机坐标邻近梯度法为

#align(center, math.equation(block: true, numbering: none, $u_(i(k))^(k+1) = Prox_(alpha_(i(k)) ell_(i(k))^*)(u_(i(k))^k + alpha_(i(k))(A_(i(k),:) nabla g^*(y^k) - b_(i(k)))); quad y^(k+1) = y^k - A^top_(i(k),:)(u_(i(k))^(k+1) - u_(i(k))^k),$))

这是随机对偶坐标上升（SDCA）的一个变体。假设 $F[y |-> nabla g^*(y)] = O(r)$ 且 $max_(i=1,...,n) F[u |-> Prox_(alpha_i ell_i^*)(u)] = O(1)$。则当我们维护 $y^k = -A^top u^k$ 时，该算子是扩展坐标友好的，每次迭代代价为 $O(r n_(i(k)))$。（可以用 $nabla g^*(y^k)$ 恢复原问题解。见习题 2.6。）

注意：对偶的坐标更新每次迭代访问 $A_(i(k),:)$（一块行），而原问题的坐标更新每次迭代访问 $A_(:,i(k))$（一块列）。在机器学习中，$A$ 的一行是一个训练样本，不把它拆成几部分使用可能更方便。这种情形下，对偶方法更可取。

*MISO/Finito。* 考虑优化问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) r(x) + 1/m sum_(i=1)^m f_i (x),$))

其中 $r, f_1, dots, f_m$ 是 CCP 函数，$f_1, dots, f_m$ 可微。

我们利用 §4.2.1 的共识技巧得到等价问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^(n m)) delta_C (x) + sum_(i=1)^m (r(x_i) + f_i (x_i)),$))

其中 $x = (x_1, dots, x_m)$，$C$ 是共识集 (2.19)。写

#align(center, math.equation(block: true, numbering: none, $f(x) = sum_(i=1)^m f_i (x_i); quad g(x) = delta_C (x) + sum_(i=1)^m r(x_i).$))

利用习题 2.29，可以用

#align(center, math.equation(block: true, numbering: none, $Prox_(alpha g)(y_1, dots, y_m) = (x, dots, x), quad x = Prox_(alpha r)(1/m sum_(i=1)^m y_i)$))

计算 $Prox_(alpha g)$。

在维护辅助量 $z^k$ 时，FBS 与 BFS 算子都是扩展坐标友好的。采用 BFS 算子 $(bb(I) - alpha nabla f) Prox_(alpha g)$ 的 RC-FPI 为

#align(center, math.equation(block: true, numbering: none, $x^k = Prox_(alpha r)(z^k); quad z_(i(k))^(k+1) = x^k - alpha nabla f_(i(k))(x^k); quad z^(k+1) = z^k + 1/m (z_(i(k))^(k+1) - z_(i(k))^k).$))

采用 FBS 算子 $Prox_(alpha g)(bb(I) - alpha nabla f)$ 的 RC-FPI 为

#align(center, math.equation(block: true, numbering: none, $x_(i(k))^(k+1) = Prox_(alpha r)(z^k); quad z^(k+1) = z^k + 1/m (x_(i(k))^(k+1) - x_(i(k))^k - alpha(nabla f_(i(k))(x_(i(k))^(k+1)) - nabla f_(i(k))(x_(i(k))^k))),$))

其中 $z^k = 1\/m sum_(i=1)^m (x_i^k - alpha nabla f_(i(k))(x_i^k))$。这两种方法等价，都称为增量代理优化极小化（MISO）或 Finito。若解存在且 $alpha in (0, 2\/L)$，它们收敛。

两者之中，来自 BFS 的方法有一个微小而微妙的优势：可以把 $(z_1^0, dots, z_m^0) = (0, dots, 0)$ 与 $z^0 = 0$ 作为起点。对来自 FBS 的方法，起点 $(x_1^0, dots, x_m^0) in RR^(n m)$ 可以任意，但在开始迭代之前需要计算

#align(center, math.equation(block: true, numbering: none, $z^0 = 1/m sum_(i=1)^m (x_i^0 - alpha nabla f_i (x_i^0)).$))

*具有许多小锥的锥规划。* 考虑问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) c^top x quad "s.t." quad A x = b, quad x in Q_1 times dots.c times Q_m,$))

其中 $Q_i subset.eq RR^(n_i)$ 是非空闭凸集（$i = 1, dots, m$），$A in RR^(r times n)$ 的秩为 $r$，$b in RR^r$。（约束等价于 $x_i in Q_i$，$i = 1, dots, m$。）当 $Q_1, dots, Q_m$ 是凸锥时，该问题称为锥规划。

考虑等价问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) underbrace(c^top x + delta_({x | A x = b})(x), = f(x)) + underbrace(delta_(Q_1 times dots.c times Q_m)(x), = g(x)).$))

采用 DRS 的 RC-FPI 的朴素实现为

#align(center, math.equation(block: true, numbering: none, $"for" i = 1, dots, m: quad x_i^(k+1\/2) = Pi_(Q_i)(z_i^k); quad z_(i(k))^(k+1) = z_(i(k))^k + D_(i(k),:)(2 x^(k+1\/2) - z^k) + v_(i(k)) - x_(i(k))^(k+1\/2),$))

其中 $D = I - A^top (A A^top)^(-1) A$，$v = A^top (A A^top)^(-1) b - alpha D c$，如习题 2.25 所讨论。假设 $F[x_i |-> Pi_(Q_i) x_i] = C_i$（$i = 1, dots, m$）。该方法的每次迭代代价为 $O(C_1 + dots.c + C_n + n n_(i(k)))$。

更好的做法是利用扩展坐标友好结构，令 $y^k = D 2 x^(k+1\/2) - z^k$：

#align(center, math.equation(block: true, numbering: none, $x_(i(k))^(k+1\/2) = Pi_(Q_(i(k)))(z_(i(k))^k); quad z_(i(k))^(k+1) = z_(i(k))^k + y_(i(k))^k + v_(i(k)) - x_(i(k))^(k+1\/2); quad y^(k+1) = D_(:,i(k))(2 Pi_(Q_(i(k)))(z_(i(k))^(k+1\/2)) - 2 x_(i(k))^(k+1\/2) - z_(i(k))^(k+1)) + z_(i(k))^k.$))

这一实现每次迭代代价为 $O(C_(i(k)) + n n_(i(k)))$ flops。

== 讨论

在实践中，当算子是扩展坐标友好的，且 RC-FPI 使用比 FPI 所用步长更大的逐坐标步长时，RC-FPI 可能比 FPI 提供更高的速度。

比较 RC-FPI 与 FPI 时，把 FPI 的一次迭代与 RC-FPI 的 $m$ 次迭代（我们称之为一个 epoch）相比较是有用的。在某些坐标友好设定中，RC-FPI 的一个 epoch 与 FPI 的一次迭代具有相近的计算代价。

定理 1 与定理 2 保证 FPI 的一次迭代与 RC-FPI 的一个 epoch 在不动点残差上带来相近程度的下降。然而，这未必意味着 FPI 的一次迭代与 RC-FPI 的一个 epoch 实际上取得同样多的进展。在实践中，RC-FPI 与 FPI 往往比定理 1 与定理 2 所保证的收敛快得多。若是如此，保证上的相近与实际表现的异同并无多大关系。

比较优化方法时，使用更大步长的能力往往（但并非总是）转化为加速。粗略地说，有些情形下步长限制是算法的瓶颈，放宽它就会带来加速。在某些情形下，这一观察有理论支持。例如，当不同的块使用不同步长时，随机坐标梯度法的一个 epoch 比（确定性全）梯度法的一次迭代在函数值上取得更大的下降。这类分析直接利用次梯度不等式 (1.2)，而不是所得出的单调性不等式。

一般地，RC-FPI 可能不提供任何加速。有些经验例子中 RC-FPI 的 epoch 与 FPI 的迭代以相同速率收敛。我们尚未见到 RC-FPI 的 epoch 比 FPI 的迭代进展更少的例子。

尽管如此，在没有任何加速保证的情况下研究 RC-FPI 仍然是有用的，因为它是我们在 §6 中讨论的异步 FPI 的先导。在并行计算中，异步性可以增加单位时间内运行的迭代次数。即使异步 FPI 的一个 epoch 与 FPI 的一次迭代取得同样多的进展，异步 FPI 也能在单位时间内取得更多进展。

#unnumhead[文献注记]

坐标更新是一种经典技术，其历史几乎与优化领域本身一样悠久。近年来，由于对大规模优化需求的增长，这一技术日益流行。由于对本题的完整综述超出了本节的范围，我们向感兴趣的读者推荐以下近期综述：Lange、Chi 与 Zhou 2014 年的论文 [227] 从统计学家的视角给出了综述；Wright 2015 年的论文 [454] 对坐标下降方法作了深入综述；Shi、Tu、Xu 与 Yin 2016 年的论文 [412] 也对坐标下降方法作了透彻综述；Peng 等人 2016 年的论文 [330] 对坐标更新方法作了透彻综述。

*坐标下降与坐标更新方法。* 坐标下降方法可以追溯到 Hildreth 1957 年使用循环坐标选择规则的工作 [188]。所谓坐标“下降”方法，我们指通过一次更新一个坐标来减小（下降）函数值的无约束优化方法 [125, 445, 256, 180, 432, 74]。坐标下降方法的变体包括邻近坐标下降方法 [14, 180, 347, 466]（在邻近点设定下一次更新一个坐标）以及邻近线性坐标下降方法 [435, 476, 477, 290, 74, 466, 416, 467, 161, 463, 498, 200]（一次一个坐标地执行前向–后向型更新）。

Verkama 1996 年使用随机坐标更新进行不动点迭代的工作是坐标更新方法的第一个实例 [441]。我们用“坐标更新”一词表示通过一次更新一个坐标来求解约束优化问题的方法 [327, 496, 497, 330, 184, 468]。由于这类方法通常是原–对偶的，它们在函数值上并不单调“下降”。RC-FPI 的一般框架由 Combettes 与 Pesquet 于 2015 年和 2018 年建立 [102, 105]；事实上，定理 2 的证明紧密遵循 [102] 的表述。

坐标友好算子的概念最早由 Peng 等人于 2016 年阐明 [330]，尽管这一概念在此前许多工作中已被隐含使用。随机对偶坐标上升在 [420] 中提出。MISO/Finito 由 [269, 124] 独立提出，进一步的收敛分析在 [338] 中给出。

*坐标选择规则。* 关于坐标选择规则的大量文献的透彻综述，见 Shi、Tu、Xu 与 Yin 2016 年的论文 [412]。文献中考虑的各种坐标选择规则包括：循环选择规则 [125, 485, 256, 180, 435, 57, 74, 200, 347, 406, 467, 385, 417]；IID 均匀随机选择规则 [404, 405, 290, 420, 372, 161]；独立随机但非均匀的选择规则（也称为“任意抽样”）[372, 322, 373, 336, 337]；概率与逐坐标 Lipschitz 常数成反比的独立随机非均匀选择规则（也称为“重要性抽样”）[490, 236, 290, 372, 496, 497]；每个 epoch 打乱顺序、以循环方式访问坐标的随机排列选择规则 [261, 293, 197, 417, 397, 450, 346]；以及贪心选择规则 [429, 256, 392, 449, 246, 435, 132, 89, 333, 298, 258]。

#unnumhead[习题]

#exer("5.1")[RC-FPI 可以推广到 $p$ 个主体独立随机地选择并更新指标的情形。对 $i = 1, dots, m$ 定义 $bb(S)_i = bb(I) - bb(T)_i$。并行 RC-FPI 方法为

  #align(center, math.equation(block: true, numbering: none, $i(k, w) tilde.op "IID Uniform"{1, dots, m} quad (w = 1, dots, p); quad x^(k+1) = x^k - sum_(w=1)^p bb(S)_(i(k,w))(x^k).$))

  计算 $bb(S)_(i(k,1))(x^k), dots, bb(S)_(i(k,p))(x^k)$ 可以由 $p$ 个计算主体并行化。我们不要求 $i(k, 1), dots, i(k, p)$ 互不相同。证明并行 RC-FPI 的收敛性。]

#exer("5.2")[到二阶锥上的投影。考虑二阶锥

  #align(center, math.equation(block: true, numbering: none, $Q = {x in RR^n | sqrt(x_1^2 + dots.c + x_(n-1)^2) <= x_n}.$))

  写 $x_(1:(n-1)) = (x_1, dots, x_(n-1))$。证明 $Pi_Q (x) = (rho(x) x_(1:(n-1)), sigma(x) x_n)$，其中系数 $rho(x), sigma(x)$ 由下式给出：

  #align(center, math.equation(block: true, numbering: none, $(rho(x), sigma(x)) = cases((0, 0) &"若" -norm(x_(1:(n-1))) >= x_n, (1, 1) &"若" norm(x_(1:(n-1))) <= x_n, 1/2 (norm(x_(1:(n-1))) + x_n) (1\/norm(x_(1:(n-1))), 1\/x_n) &"否则".)$))]

#exer("5.3")[非均匀选择规则。假设 $i(k)$ 是 IID 随机变量，$Pr[i(k) = j] = p_j$，其中 $p_1, dots, p_m > 0$ 且 $p_1 + dots.c + p_m = 1$。假设 $T$ 是 $theta$-平均的（$theta in (0, 1)$）且 $Fix T != emptyset$。对 $j = 1, dots, m$ 定义 $S_j = I - T_j$。修改定理 2 的证明以证明

  #align(center, math.equation(block: true, numbering: none, $x^(k+1) = x^k - alpha/p_(i(k)) S_(i(k))(x^k)$))

  收敛。给出一个确保收敛的关于 $alpha$ 的条件。]

#exer("5.4")[坐标极小化可能失败。一般说来，一次更新一个坐标的做法并不总是有效。考虑问题 $argmin f(x_1, dots, x_m)$，其中 $f$ 是 CCP 函数。坐标极小化方法可以描述为

  #align(center, math.equation(block: true, numbering: none, $x_(i(k))^(k+1) in argmin_(z_(i(k)) in RR^(n_(i(k)))) f(x_1^k, dots, x_(i(k)-1)^k, z_(i(k)), x_(i(k)+1)^k, dots, x_m^k),$))

  其中 $i(k)$ 按某种选择规则选取。坐标极小化在非常一般的假设下收敛，但这些假设要求 $f$ 可微。考虑由 $g(x, y) = abs(x + y) + 2 abs(x - y)$ 定义的反例 $g : RR^2 -> RR$。首先证明 $g$ 是 CCP 函数，具有唯一极小点 $(0, 0)$。然后证明任意 $(beta, beta)$（$beta in RR$）都是坐标极小化方法的不动点。最后证明 $partial g != vec(partial_x g, partial_y g)$，其中 $partial_x$ 是固定 $y$ 时关于 $x$ 的次微分，反之亦然。]

#exer("5.5")[带 MISO/Finito 的逻辑回归。考虑问题

  #align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) sum_(j=1)^m log(1 + exp(-y_j a_j^top x)),$))

  其中 $a_1, dots, a_m in RR^n$，$y_1, dots, y_m in {-1, +1}$。描述应用于该问题的梯度下降与 MISO/Finito，并给出它们每次迭代的 flop 次数。]
