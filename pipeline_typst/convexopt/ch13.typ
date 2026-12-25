// 第 13 章 尺度相对图
#import "style.typ": *
#import "figures.typ": *

#counter(math.equation).update(0)
#counter("example").update(0)

= 尺度相对图

本章介绍一个新概念，称为尺度相对图（scaled relative graph，SRG）。SRG 在非线性算子的代数运算与二维平面子集的几何运算之间建立了对应。我们可以把 SRG 看作算子的一个“签名”，类似于特征值是矩阵的签名。利用这一机制与初等欧氏几何，我们建立若干算子的平均性与压缩性，从而建立相应不动点迭代的收敛性。这些几何论证构成严格的证明，而不仅仅是图示。

本章的几何进路与分裂方法文献中更常见的基于不等式的分析证明形成对比。我们明确指出，基于 SRG 的几何证明技巧旨在补充而非取代分析技巧。

== 基本定义

*算子类。* 若对于所有 $n in NN$，$cal(A)$ 是 $RR^n$ 上算子的集合，则称 $cal(A)$ 是算子类。注意 $bb(A)_1, bb(A)_2 in cal(A)$ 不必定义在同一个欧几里得空间上，即可能 $bb(A)_1 : RR^n arrow.r.double RR^n$、$bb(A)_2 : RR^m arrow.r.double RR^m$ 且 $n != m$。

给定算子类 $cal(A)$ 与 $cal(B)$ 以及 $alpha > 0$，记

#align(center, math.equation(block: true, numbering: none, $cal(A) + cal(B) = {bb(A) + bb(B) | bb(A) in cal(A), bb(B) in cal(B), bb(A) : RR^n arrow.r.double RR^n, bb(B) : RR^n arrow.r.double RR^n}; \
  cal(A) cal(B) = {bb(A) bb(B) | bb(A) in cal(A), bb(B) in cal(B), bb(A) : RR^n arrow.r.double RR^n, bb(B) : RR^n arrow.r.double RR^n}; \
  bb(J)_(alpha cal(A)) = {bb(J)_(alpha bb(A)) | bb(A) in cal(A), bb(A) : RR^n arrow.r.double RR^n}; \
  bb(R)_(alpha cal(A)) = 2 bb(J)_(alpha cal(A)) - bb(I) = {2 bb(J) - bb(I) | bb(J) in bb(J)_(alpha cal(A)), bb(J) : RR^n arrow.r.double RR^n, bb(I) : RR^n arrow.r.double RR^n}.$))

需要说明，这些定义要求 $bb(A)$ 与 $bb(B)$ 是同一欧几里得空间 $RR^n$ 上的算子（共享 $n$），否则运算没有意义。再定义 $cal(A)^(-1) = {bb(A)^(-1) | bb(A) in cal(A)}$ 与 $alpha cal(A) = {alpha bb(A) | bb(A) in cal(A)}$。

对 $L in (0, infinity)$，定义 $L$-Lipschitz 算子类

#align(center, math.equation(block: true, numbering: none, $cal(L)_L = {bb(A) : dom bb(A) -> RR^n | norm(bb(A)x - bb(A)y)^2 <= L^2 norm(x - y)^2, quad forall x, y in dom bb(A) subset.eq RR^n, n in NN}.$))

对 $beta in (0, infinity)$，定义 $beta$-余强制算子类

#align(center, math.equation(block: true, numbering: none, $cal(C)_beta = {bb(A) : dom bb(A) -> RR^n | ⟨bb(A)x - bb(A)y, x - y⟩ >= beta norm(bb(A)x - bb(A)y)^2, quad forall x, y in dom bb(A) subset.eq RR^n, n in NN}.$))

定义单调算子类

#align(center, math.equation(block: true, numbering: none, $cal(M) = {bb(A) : RR^n arrow.r.double RR^n | ⟨bb(A)x - bb(A)y, x - y⟩ >= 0, quad forall x, y in dom bb(A), n in NN}.$))

对 $mu in (0, infinity)$，定义 $mu$-强单调算子类

#align(center, math.equation(block: true, numbering: none, $cal(M)_mu = {bb(A) : RR^n arrow.r.double RR^n | ⟨bb(A)x - bb(A)y, x - y⟩ >= mu norm(x - y)^2, quad forall x, y in dom bb(A), n in NN}.$))

对 $theta in (0, 1)$，定义 $theta$-平均算子类

#align(center, math.equation(block: true, numbering: none, $cal(N)_theta = (1 - theta) bb(I) + theta cal(L)_1.$))

在这些定义中，我们不对算子的定义域或极大性施加任何要求。我们定义这些类包含所有 $n in NN$ 的 $RR^n$ 上的算子，以避免讨论 $n = 1$ 与 $n = 2$ 情形的特殊问题。

用 $cal(F)_(mu, L)$、$cal(F)_(0, L)$、$cal(F)_(mu, infinity)$ 与 $cal(F)_(0, infinity)$ 表示所有 $n in NN$ 的 $RR^n$ 上分别为 $mu$-强凸且 $L$-光滑、凸且 $L$-光滑、$mu$-强凸、凸的 CCP 函数集合，其中 $0 < mu < L < infinity$。记 $partial cal(F)_(mu, L) = {partial f | f in cal(F)_(mu, L)}$，其中 $0 <= mu < L <= infinity$。

*基本几何。* 对任意 $a, b in RR^n$，令

#align(center, math.equation(block: true, numbering: none, $∠(a, b) = cases(arccos(⟨a, b⟩ \/ (norm(a) norm(b))) &"若" (a != 0, b != 0), 0 &"否则",)$))

表示它们之间的夹角。球面三角不等式指出，任意非零 $a, b, c in RR^n$ 满足

#align(center, math.equation(block: true, numbering: none, $abs(∠(a, b) - ∠(b, c)) <= ∠(a, c) <= ∠(a, b) + ∠(b, c).$))

图 13.1 示意了这一不等式。我们在定理 26 中使用球面三角不等式来论证无需考虑第三维，可以继续在二维中分析。

Stewart 定理指出，对三角形 $triangle A B C$ 与到边 $A B$ 的 Cevian $C D$，线段长度满足

#align(center, math.equation(block: true, numbering: none, $A D dot C B^2 + D B dot A C^2 = A B dot C D^2 + A D dot D B + A D dot D B.$))

#fig("13.1", [球面三角不等式：$abs(theta - phi) <= psi <= theta + phi$。], fig-spherical-triangle())

*扩展复平面与反演几何。* 我们用扩展复平面 $overline(CC) = CC union {infinity}$ 表示二维平面与无穷远点。由于复数可以紧凑地表示旋转与缩放，与使用 $RR^2 union {infinity}$ 相比，这一选择简化了记号。我们避开 $infinity + infinity$、$0\/0$、$infinity\/infinity$ 与 $0 dot infinity$ 等运算。除此之外，采用约定 $z + infinity = infinity$、$z\/infinity = 0$、$z\/0 = infinity$ 与 $z dot infinity = infinity$。

我们称映射 $z |-> overline(z)^(-1)$（从 $overline(CC)$ 到 $overline(CC)$ 的一一映射）为反演映射。需要说明，$overline(z)$ 表示 $z$ 的复共轭。在极坐标形式下，它是 $r e^(i phi) |-> (1\/r) e^(i phi)$（$0 <= r <= infinity$），即反演保持角度并反转模长。

广义圆由（有限）圆与带 ${infinity}$ 的直线组成。其解释是直线是半径为无穷的圆。反演把广义圆映射为广义圆，可以用如下半几何步骤执行。

1. 过原点作一条与广义圆正交相交的直线 $L$。这意指 $L$ 与边界垂直相交；当广义圆是有限圆时，这蕴涵 $L$ 经过圆心。
2. 令 $-infinity < x < y <= infinity$ 表示交点沿该直线到原点的有向距离。若广义圆是直线，则 $y = infinity$。
3. 作一个与 $L$ 在 $(1\/x)$ 与 $(1\/y)$ 处正交相交的广义圆。
4. 反演以广义圆为边界的区域时，在 $L$ 上取区域内一点以确定反演后的内部位于边界的哪一侧。

例 13.1 与 13.2 示意了这些步骤。

#example[
  反转圆盘的示意。步骤 1 中选取 $L$ 为 $x$-轴（任何过原点的直线均可）。步骤 2 与 3 中确定 $x$ 与 $y$，把它们反演为 $x^(-1)$ 与 $y^(-1)$，并在反演平面中画出作为新边界的广义圆。步骤 4 中通过注意 $1$（反演映射下的不变点）在原区域中被排除、因而在反演区域中也被排除，确定圆盘内部被映射到外部。

  #align(center, fig-inversion-disk())
]

#example[
  三组竖直线对示意反演。步骤 1 中选取 $L$ 为 $x$-轴。步骤 4 中通过考察点 $1$ 确定内部：若 $1$ 被包含在原区域中，则它被包含在反演区域中，反之亦然。

  #align(center, fig-inversion-pairs())
]

== 尺度相对图

本节定义尺度相对图（SRG）的概念。粗略地说，SRG 把算子的作用映射为扩展复平面上的一个集合。

=== 算子的 SRG

考虑算子 $bb(A) : RR^n arrow.r.double RR^n$。设 $x, y in RR^n$ 是一对输入，$u, v in RR^n$ 是相应的输出，即 $u in bb(A)x$、$v in bb(A)y$。目标是理解输出变化相对于输入变化的情况。

首先考虑 $x != y$ 的情形。考虑复共轭对

#align(center, math.equation(block: true, numbering: none, $z = (norm(u - v)) / (norm(x - y)) exp[plus.minus i ∠(u - v, x - y)].$))

绝对值（模）$abs(z) = norm(u - v)\/norm(x - y)$ 表示输出的变化大小相对于输入变化大小之比。辐角（角度）$∠(u - v, x - y)$ 表示输出变化与输入变化的对齐程度。等价地，$op("Re") z$ 与 $op("Im") z$ 分别表示 $u - v$ 中与 $x - y$ 对齐及正交的分量：

$ op("Re") z = op("sgn")(⟨u - v, x - y⟩) (norm(Pi_(op("span"){x - y})(u - v))) / (norm(x - y)) = (⟨u - v, x - y⟩) / (norm(x - y)^2); quad op("Im") z = plus.minus (norm(Pi_({x - y}^perp)(u - v))) / (norm(x - y)), $ <eq-srg-reim>

其中 $Pi_(op("span"){x - y})$ 是到 $x - y$ 张成空间的投影，$Pi_({x - y}^perp)$ 是到与 $x - y$ 正交的子空间的投影。

定义算子 $bb(A) : RR^n arrow.r.double RR^n$ 的 SRG 为

#align(center, math.equation(block: true, numbering: none, $cal(G)(bb(A)) = {(norm(u - v)) / (norm(x - y)) exp[plus.minus i ∠(u - v, x - y)] | u in bb(A)x, v in bb(A)y, x != y} union cases({infinity} &"若" bb(A) "是多值的", emptyset &"否则".)$))

我们澄清几点：(i) $cal(G)(bb(A)) subset.eq overline(CC)$。(ii) $infinity in cal(G)(bb(A))$ 当且仅当存在 $x in RR^n$ 使 $bb(A)x$ 多值。（此时存在 $(x, u), (y, v) in bb(A)$ 使 $x = y$ 且 $u != v$；其想法是 $abs(z) = norm(u - v)\/0 = infinity$，即 $u - v$ 比 $x - y = 0$ 无穷大。）(iii) $plus.minus$ 使 $cal(G)(bb(A))$ 关于实轴对称。（我们加入 $plus.minus$ 是因为 $∠(u - v, x - y)$ 总是返回非负角。）

#example[
  算子的 SRG：$Pi_L : RR^2 -> RR^2$ 是到任意直线 $L$ 的投影；$bb(A) : RR^2 -> RR^2$ 定义为 $bb(A)(u, v) = (0, u)$；$partial norm(dot)$ 是 $RR^n$（$n >= 2$）上欧几里得范数的次微分；$bb(B) : RR^3 -> RR^3$ 定义为 $bb(B)(u, v, w) = (u, 2 v, 3 w)$。这些形状由把算子代入 SRG 的定义并作直接计算得到：

  #align(center, fig-srg-ex13-3())
]

SRG $cal(G)(bb(A))$ 把算子的作用映射为 $overline(CC)$ 中的点。在后续各节中，我们需要反过来取 $overline(CC)$ 中任意一点，并找出其作用映射到该点的算子。引理 4 给出这样的构造。

#lemma[
  取任意 $z = z_r + z_i i in CC$。定义 $bb(A)_z : RR^2 -> RR^2$ 与 $bb(A)_infinity : RR^2 arrow.r.double RR^2$ 为

  #align(center, math.equation(block: true, numbering: none, $bb(A)_z vec(zeta_1, zeta_2) = vec(z_r zeta_1 - z_i zeta_2, z_r zeta_2 + z_i zeta_1); quad bb(A)_infinity (x) = cases(RR^2 &"若" x = 0, emptyset &"否则".)$))

  则 $cal(G)(bb(A)_z) = {z, overline(z)}$，$cal(G)(bb(A)_infinity) = {infinity}$。
]

如果写 $vec(x, y) tilde.op x + y i$ 以把 $RR^2$ 的元素等同于 $CC$ 中的元素，则可以把 $bb(A)_z$ 看作复数乘法 $z$，即 $bb(A)_z vec(zeta_1, zeta_2) tilde.op z(zeta_1 + zeta_2 i)$。

#proof[
  再次写 $vec(x, y) tilde.op x + y i$ 以把 $RR^2$ 的元素等同于 $CC$ 中的元素。写 $z = r_z e^(i theta_z)$。考虑任意 $x, y in RR^2$，$x != y$，定义 $u = bb(A)_z x$、$v = bb(A)_z y$。则可以写 $x - y = r_w vec(cos(theta_w), sin(theta_w))$，其中 $r_w > 0$，且 $u - v = bb(A)_z (x - y) tilde.op r_z r_w e^(i(theta_z + theta_w))$。这给出

  #align(center, math.equation(block: true, numbering: none, $(norm(u - v)) / (norm(x - y)) = r_z, quad ∠(u - v, x - y) = abs(theta_z),$))

  且 $cal(G)(bb(A)_z) = {r_z e^(i theta_z), r_z e^(-i theta_z)}$。

  现在考虑 $A_infinity$。按定义 $infinity in cal(G)(A_infinity)$。对任意 $u in A_infinity x$ 与 $v in A_infinity y$，有 $x = y = 0$，因此 $cal(G)(A_infinity)$ 不含任何有限 $z in CC$。我们得出 $cal(G)(A_infinity) = {infinity}$。
]

=== SRG 与特征值

对线性算子，SRG 推广特征值：具体地，若 $A in RR^(n times n)$ 且 $n = 1$ 或 $n >= 3$，则 $Lambda(A) subset.eq cal(G)(A)$，其中 $Lambda(A)$ 表示 $A$ 的特征值集合。同样成立（且不易证明）的是，对任意 $A in RR^(n times n)$ 有 $cal(G)(A^top) = cal(G)(A)$。见例 13.4 与 13.5。进一步讨论见文献注记。

#example[
  一个 $3 times 3$ 矩阵的 SRG。三个点表示特征值：

  #align(center, math.equation(block: true, numbering: none, ${1/2 + i, 1, 1/2 - i} = cal(G)(mat(1/2, 2, 0; -1/2, 1/2, 0; 0, 0, 2)).$))
]

#example[
  对正规矩阵，特征值的重数不影响 SRG。（左）具有一个不同实特征值与三对共轭复特征值的 $n times n$ 正规矩阵的 SRG。（右）具有不同特征值 $lambda_1 < lambda_2 < dots.c < lambda_6$ 的 $n times n$ 对称矩阵的 SRG。

  #align(center, fig-srg-normal())
]

=== 算子类的 SRG

定义算子集合 $cal(A)$ 的 SRG 为

#align(center, math.equation(block: true, numbering: none, $cal(G)(cal(A)) = union.big_(bb(A) in cal(A)) cal(G)(bb(A)).$))

我们更多关注算子类的 SRG 而非个体算子，因为定理通常用算子类陈述。例如，人们可能说“若 $bb(A)$ 是 $1\/2$-余强制的，即若 $bb(A) in cal(C)_(1\/2)$，则 $bb(I) - bb(A)$ 非扩张”。

#theorem[
  设 $mu, beta, L in (0, infinity)$，$theta in (0, 1)$。则

  #align(center, math.equation(block: true, numbering: none, $cal(G)(cal(L)_L) = {z in CC | abs(z)^2 <= L^2} union {infinity};$))

  #align(center, math.equation(block: true, numbering: none, $cal(G)(cal(N)_theta) = {z in CC | abs(z)^2 + (1 - 2 theta) <= 2(1 - theta) op("Re") z} union {infinity};$))

  #align(center, math.equation(block: true, numbering: none, $cal(G)(cal(M)) = {z in CC | op("Re") z >= 0} union {infinity}; quad cal(G)(cal(M)_mu) = {z in CC | op("Re") z >= mu} union {infinity}; quad cal(G)(cal(C)_beta) = {z in CC | op("Re") z >= beta abs(z)^2}.$))
]

#proof[
  首先刻画 $cal(G)(cal(L)_L)$。由 $bb(A) in cal(L)_L => norm(bb(A)x - bb(A)y)\/norm(x - y) <= L$ 对 $forall x, y in RR^n$、$x != y$ 成立，得 $cal(G)(bb(A)) subset.eq {z in CC | abs(z)^2 <= L^2}$。反之，给定任意 $z in CC$ 使 $abs(z) <= L$，引理 4 的算子 $bb(A)_z$ 对任意 $x, y in RR^2$ 满足 $norm(bb(A)_z x - bb(A)_z y)^2 <= L^2 norm(x - y)^2$，即 $bb(A)_z in cal(L)_L$，且 $cal(G)(bb(A)_z) = {z, overline(z)}$。因此 $cal(G)(cal(L)_L) supset.eq {z in CC | abs(z)^2 <= L^2}$。

  接下来刻画 $cal(G)(cal(M))$。对任意 $bb(A) in cal(M)$，单调性蕴涵 $⟨u - v, x - y⟩\/norm(x - y)^2 >= 0$ 对 $forall u in bb(A)x$、$v in bb(A)y$、$x != y$ 成立。考虑 (13.1)，得出 $cal(G)(bb(A))without {infinity} subset.eq {z | op("Re") z >= 0}$。另一方面，给定任意 $z in {z | op("Re") z >= 0}$，引理 4 的算子 $bb(A)_z$ 对任意 $x, y in RR^2$ 满足 $⟨bb(A)_z x - bb(A)_z y, x - y⟩ >= 0$，即 $bb(A)_z in cal(M)$，且 $cal(G)(bb(A)_z) = {z, overline(z)}$。因此 $z in cal(G)(bb(A)_z) subset cal(G)(cal(M))$，得出 ${z | op("Re") z >= 0} subset.eq cal(G)(cal(M))$。最后注意 $infinity in cal(G)(cal(M))$ 等价于说 $cal(M)$ 中存在多值算子。引理 4 的 $bb(A)_infinity$ 就是一个例子。

  我们把 $cal(G)(cal(M)_mu)$、$cal(G)(cal(C)_beta)$ 与 $cal(G)(cal(N)_theta)$ 的刻画留作习题 13.12。
]

由于算子类 $cal(M)$、$cal(M)_mu$、$cal(C)_beta$、$cal(L)_L$、$cal(N)_theta$ 定义为包含所有 $n in NN$ 的 $RR^n$ 上的算子，引理 4 的使用已经足够，尽管它只涉及 $n = 2$ 的情形。

#theorem[
  设 $0 < mu < L < infinity$。则

  #align(center, math.equation(block: true, numbering: none, $cal(G)(partial cal(F)_(0, infinity)) = {z | op("Re") z >= 0} union {infinity}; quad cal(G)(partial cal(F)_(mu, infinity)) = {z | op("Re") z >= mu} union {infinity};$))

  #align(center, math.equation(block: true, numbering: none, $cal(G)(partial cal(F)_(0, L)) = {z | 0 <= op("Re") z <= L, abs(op("Im") z) <= sqrt(op("Re") z (L - op("Re") z))}; quad cal(G)(partial cal(F)_(mu, L)) = {z | mu <= op("Re") z <= L, abs(op("Im") z) <= sqrt((op("Re") z - mu)(L - op("Re") z))}.$))
]

#proof[
  由 $partial cal(F)_(0, infinity) subset cal(M)$，由定理 19 有 $cal(G)(partial cal(F)_(0, infinity)) subset.eq cal(G)(cal(M)) = {z in CC | op("Re") z >= 0} union {infinity}$。我们断言由 $f(x, y) = abs(x)$ 定义的 $f : RR^2 -> RR$ 满足 $cal(G)(partial f) = {z in CC | op("Re") z >= 0} union {infinity}$。这告诉我们 ${z in CC | op("Re") z >= 0} union {infinity} subset.eq cal(G)(partial cal(F)_(0, infinity))$。

  我们用基本计算证明这一断言。令 $f(x, y) = abs(x)$。其次梯度具有形式 $partial f(x, y) = (h(x), 0)$，其中

  #align(center, math.equation(block: true, numbering: none, $h(x) = cases({-1} &"若" x < 0, {u | -1 <= u <= 1} &"若" x = 0, {1} &"若" x > 0.)$))

  由于 $partial f$ 在 $(0, 0)$ 处多值，$infinity in cal(G)(partial f)$。由于 $partial f(1, 0) = partial f(2, 0)$，$0 in cal(G)(partial f)$。输入–输出对 $(0, 0) in partial f(0, 0)$ 与 $(h(R cos(theta)), 0) in partial f(R cos(theta), R sin(theta))$ 映射到点 $R^(-1)(abs(cos(theta)), plus.minus sin(theta)) in CC$。显然，当 $R in (0, infinity)$、$theta in [0, 2 pi)$ 时该映射的像是除原点外的右半平面。因此 $cal(G)(partial f) = {z in CC | op("Re") z >= 0} union {infinity}$。

  我们把 $cal(G)(partial cal(F)_(mu, infinity))$ 与 $cal(G)(partial cal(F)_(0, L))$ 的刻画留作习题 13.13。
]

=== SRG-完整类

算子定义了它的 SRG。反过来，能否通过考察 SRG 得出关于算子的某些结论？为进行这类推理，我们需要进一步的条件。

若

#align(center, math.equation(block: true, numbering: none, $bb(A) in cal(A) <==> cal(G)(bb(A)) subset.eq cal(G)(cal(A)),$))

则称算子类 $cal(A)$ 是 SRG-完整的（SRG-full）。由于 $bb(A) in cal(A) => cal(G)(bb(A)) subset.eq cal(G)(cal(A))$ 已由 SRG 的定义成立，这一定义的实质在于 $cal(G)(bb(A)) subset.eq cal(G)(cal(A)) => bb(A) in cal(A)$。本质上，若一个类可以由其 SRG 完全刻画，则它是 SRG-完整的；给定 SRG-完整类 $cal(A)$ 与算子 $A$，我们可以通过（用几何论证）验证二维平面中的包含 $cal(G)(bb(A)) subset.eq cal(G)(cal(A))$ 来检验 $bb(A) in cal(A)$。

SRG-完整性假设了理想性质 $cal(G)(bb(A)) subset.eq cal(G)(cal(A)) => bb(A) in cal(A)$。下面讨论哪些类具有这一性质。

#theorem[
  若算子类 $cal(A)$ 由

  #align(center, math.equation(block: true, numbering: none, $bb(A) in cal(A) <==> h(norm(u - v)^2, norm(x - y)^2, ⟨u - v, x - y⟩) <= 0, quad forall u in bb(A)x, v in bb(A)y$))

  对某个非负齐次函数 $h : RR^3 -> RR$ 定义，则 $cal(A)$ 是 SRG-完整的。
]

需要说明，若对所有 $theta >= 0$ 有 $theta h(a, b, c) = h(theta a, theta b, theta c)$，则称 $h$ 非负齐次。（我们不假设 $h$ 光滑。）当类 $cal(A)$ 如定理 21 那样由 $h$ 定义时，我们说 $h$ 表示 $cal(A)$。例如，$mu$-强单调类 $cal(M)_mu$ 由 $h(a, b, c) = mu b - c$ 表示，因为 $bb(A) in cal(M)_mu <==> mu norm(x - y)^2 <= ⟨u - v, x - y⟩$ 对 $forall u in bb(A)x$、$v in bb(A)y$ 成立。另一个例子是，强非扩张类 $cal(N)_(1\/2)$ 由 $h(a, b, c) = a - c$ 表示，因为 $bb(A) in cal(N)_(1\/2) <==> norm(u - v)^2 <= ⟨u - v, x - y⟩$ 对 $forall u in bb(A)x$、$v in bb(A)y$ 成立。

由定理 21，类 $cal(M)$、$cal(M)_mu$、$cal(C)_beta$、$cal(L)_L$ 与 $cal(N)_theta$ 都是 SRG-完整的。见习题 13.14。

#proof[
  由于 $bb(A) in cal(A) => cal(G)(bb(A)) subset.eq cal(G)(cal(A))$ 总是成立，我们证明 $cal(G)(bb(A)) subset.eq cal(G)(cal(A)) => bb(A) in cal(A)$。假设 $cal(A)$ 由 $h$ 表示，且算子 $bb(A) : RR^n arrow.r.double RR^n$ 满足 $cal(G)(bb(A)) subset.eq cal(G)(cal(A))$。令 $u_A in bb(A)x_A$ 与 $v_A in bb(A)y_A$ 表示不同的求值，即 $x_A != y_A$ 或 $u_A != v_A$。

  首先考虑 $x_A != y_A$ 的情形。则 $z = (norm(u_A - v_A)\/norm(x_A - y_A)) exp[i ∠(u_A - v_A, x_A - y_A)]$ 满足 $z in cal(G)(bb(A)) subset.eq cal(G)(cal(A))$。由于 $z in cal(G)(cal(A))$，存在算子 $bb(B) in cal(A)$ 使得 $u_B in bb(B)x_B$、$v_B in bb(B)y_B$，且

  #align(center, math.equation(block: true, numbering: none, $(norm(u_B - v_B)^2) / (norm(x_B - y_B)^2) = abs(z)^2, quad (⟨u_B - v_B, x_B - y_B⟩) / (norm(x_B - y_B)^2) = op("Re") z.$))

  由于 $h$ 表示 $cal(A)$，有 $0 >= h(norm(u_B - v_B)^2, norm(x_B - y_B)^2, ⟨u_B - v_B, x_B - y_B⟩)$。由齐次性得

  #align(center, math.equation(block: true, numbering: none, $0 >= h((norm(u_B - v_B)^2)/(norm(x_B - y_B)^2), 1, (⟨u_B - v_B, x_B - y_B⟩)/(norm(x_B - y_B)^2)) = h(abs(z)^2, 1, op("Re") z) = h((norm(u_A - v_A)^2)/(norm(x_A - y_A)^2), 1, (⟨u_A - v_A, x_A - y_A⟩)/(norm(x_A - y_A)^2)).$))

  最后由齐次性得 $h(norm(u_A - v_A)^2, norm(x_A - y_A)^2, ⟨u_A - v_A, x_A - y_A⟩) <= 0$。

  现在考虑 $x_A = y_A$ 且 $u_A != v_B$（原文如此，应为 $u_A != v_A$）的情形。则 $bb(A)$ 多值，$infinity in cal(G)(bb(A)) subset.eq cal(G)(cal(A))$。由于 $infinity in cal(G)(cal(A))$，存在多值算子 $bb(B) in cal(A)$ 使 $u_B in bb(B)x_B$、$v_B in bb(B)x_B$ 且 $u_B != v_B$。这蕴涵 $h(norm(u_B - v_B)^2, 0, 0) <= 0$。因此 $h(norm(u_A - v_A)^2, 0, 0) <= 0$。

  总之，表示 $bb(A)$ 任意求值的 $(x_A, u_A)$ 与 $(y_A, v_A)$ 满足由 $h$ 定义的不等式，我们得出 $bb(A) in cal(A)$。
]

#example[
  类 $partial cal(F)_(0, infinity)$、$partial cal(F)_(mu, infinity)$、$partial cal(F)_(0, L)$ 与 $partial cal(F)_(mu, L)$ 不是 SRG-完整的。例如，算子

  #align(center, math.equation(block: true, numbering: none, $bb(A)(z_1, z_2) = mat(0, -1; 1, 0) vec(z_1, z_2)$))

  满足 $cal(G)(bb(A)) = {-i, i} subset.eq cal(G)(partial cal(F)_(0, infinity))$。然而 $bb(A) in.not partial cal(F)_(0, infinity)$，因为不存在凸函数 $f$ 使 $nabla f = D bb(A)$。
]

为严谨与完备起见，有一个退化情形值得记住。由 $h(a, b, c) = a + b + abs(c)$ 表示的 SRG-完整算子类 $cal(A)_"null"$ 有 $cal(G)(cal(A)_"null") = emptyset$。然而类 $cal(A)_"null"$ 本身并不为空；它包含图像含零个或一个对的算子，即 $A in cal(A)_"null"$ 当且仅当 (a) $dom bb(A) = emptyset$，或 (b) $dom bb(A) = x$ 且 $bb(A)x = {y}$ 对某个 $x, y in RR^n$ 成立。

*极大性的作用。* 极大性的概念与 SRG 的概念基本正交。特别地，非极大算子有良定义的 SRG，SRG-完整类包含非极大算子。通过保持两个概念分离，我们避免使经由 SRG 的几何分析与极大性的微妙之处纠缠在一起。

== 算子与 SRG 变换

本节展示算子的变换如何映射为其 SRG 的变化，并分析各种不动点迭代的收敛性。

=== 交

#theorem[
  若 $cal(A)$ 与 $cal(B)$ 是 SRG-完整类，则 $cal(A) inter cal(B)$ 是 SRG-完整的，且 $cal(G)(cal(A) inter cal(B)) = cal(G)(cal(A)) inter cal(G)(cal(B))$。
]

定理 22 的实质是 $cal(G)(cal(A) inter cal(B)) supset.eq cal(G)(cal(A)) inter cal(G)(cal(B))$，因为包含 $cal(G)(cal(A) inter cal(B)) subset.eq cal(G)(cal(A)) inter cal(G)(cal(B))$ 按定义成立，与 SRG-完整性无关。

#proof[
  由于 $cal(A)$ 与 $cal(B)$ 是 SRG-完整的，对算子 $bb(C)$，

  #align(center, math.equation(block: true, numbering: none, $cal(G)(bb(C)) subset.eq cal(G)(cal(A) inter cal(B)) subset.eq cal(G)(cal(A)) inter cal(G)(cal(B)) => cal(G)(bb(C)) subset.eq cal(G)(cal(A)) "且" cal(G)(bb(C)) subset.eq cal(G)(cal(B)) => bb(C) in cal(A) "且" bb(C) in cal(B) => bb(C) in cal(A) inter cal(B),$))

  我们得出 $cal(A) inter cal(B)$ 是 SRG-完整的。

  假设 $z in CC$ 满足 ${z, overline(z)} subset.eq cal(G)(cal(A)) inter cal(G)(cal(B))$。则引理 4 的 $bb(A)_z$ 满足 $cal(G)(bb(A)_z) = {z, overline(z)} subset.eq cal(G)(cal(A)) inter cal(G)(cal(B))$。由于 $cal(A)$ 与 $cal(B)$ 是 SRG-完整的，$bb(A)_z in cal(A)$、$bb(A)_z in cal(B)$，且 ${z, overline(z)} = cal(G)(bb(A)_z) subset.eq cal(G)(cal(A) inter cal(B))$。若 $infinity in cal(G)(cal(A)) inter cal(G)(cal(B))$，则用引理 4 的 $bb(A)_infinity$ 作类似论证可证 $infinity in cal(G)(cal(A) inter cal(B))$。因此 $cal(G)(cal(A)) inter cal(G)(cal(B)) subset.eq cal(G)(cal(A) inter cal(B))$。由于另一包含 $cal(G)(cal(A) inter cal(B)) subset.eq cal(G)(cal(A)) inter cal(G)(cal(B))$ 按定义成立，故有等式。
]

#example[
  当算子类不是 SRG-完整时，定理 22 不适用。例如，虽然 $partial cal(F)_(mu, L) = partial cal(F)_(mu, infinity) inter partial cal(F)_(0, L)$，但有真包含：

  #align(center, math.equation(block: true, numbering: none, $cal(G)(partial cal(F)_(mu, L)) subset.neq cal(G)(partial cal(F)_(mu, infinity)) inter cal(G)(partial cal(F)_(0, L)).$))
]

=== 缩放与平移

#theorem[
  设 $alpha in RR$ 且 $alpha != 0$。若 $cal(A)$ 是算子类，则

  #align(center, math.equation(block: true, numbering: none, $cal(G)(alpha cal(A)) = alpha cal(G)(cal(A)), quad cal(G)(bb(I) + cal(A)) = 1 + cal(G)(cal(A)).$))

  若 $cal(A)$ 进一步是 SRG-完整的，则 $alpha cal(A)$ 与 $bb(I) + cal(A)$ 是 SRG-完整的。
]

#proof[
  $cal(G)(alpha bb(A)) = alpha cal(G)(bb(A))$ 由 SRG 的定义得出，$cal(G)(bb(I) + bb(A)) = 1 + cal(G)(bb(A))$ 由 (13.1) 得出。缩放与平移操作可逆，且 $cal(G)((1\/alpha) cal(A)) = (1\/alpha) cal(G)(cal(A))$、$cal(G)(cal(A) - bb(I)) = cal(G)(cal(A)) - 1$。对任意 $bb(B) : RR^n arrow.r.double RR^n$，

  #align(center, math.equation(block: true, numbering: none, $cal(G)(bb(B)) subset.eq cal(G)(alpha cal(A)) => cal(G)((1\/alpha) bb(B)) subset.eq cal(G)(cal(A)) => (1\/alpha) bb(B) in cal(A) => bb(B) in alpha cal(A),$))

  我们得出 $alpha cal(A)$ 是 SRG-完整的。由类似推理，$bb(I) + cal(A)$ 是 SRG-完整的。

  由于算子类可以只含单个算子，等式 $cal(G)(alpha bb(A)) = alpha cal(G)(bb(A))$、$cal(G)(bb(I) + bb(A)) = 1 + cal(G)(bb(A))$ 对个体算子 $bb(A)$ 也成立。
]

*收敛性分析：梯度下降。* 考虑优化问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) f(x),$))

其中 $f$ 是 $mu$-强凸且 $L$-光滑的，$0 < mu < L < infinity$。由下面的命题 2，梯度下降

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = x^k - alpha nabla f(x^k)$))

对 $alpha in (0, 2\/L)$ 以速率

#align(center, math.equation(block: true, numbering: none, $norm(x^k - x^?) <= (max{abs(1 - alpha mu), abs(1 - alpha L)})^k norm(x^0 - x^?)$))

收敛。

#proposition[
  设 $0 < mu < L < infinity$、$alpha in (0, infinity)$。若 $cal(A) = partial cal(F)_(mu, L)$，则对 $R = max{abs(1 - alpha mu), abs(1 - alpha L)}$ 有 $bb(I) - alpha cal(A) subset.eq cal(L)_R$。
]

该结果是紧的，即对任何更小的 $R$ 都有 $bb(I) - alpha cal(A) arrow.not subset.eq cal(L)_R$。

#proof[
  由定理 20 与 23，几何上 $cal(G)(bb(I) - alpha cal(A))$ 是连接 $1 - alpha L$ 与 $1 - alpha mu$ 的圆盘区域 $cal(G)(cal(L)_R)$，其中 $R = max{abs(1 - alpha mu), abs(1 - alpha L)}$。包含对 $R$ 成立，对更小的 $R$ 失败。由定理 21，$cal(L)_R$ 是 SRG-完整的，因此 SRG 在 $CC$ 中的包含等价于类之间的包含。
]

*收敛性分析：前向步法。* 考虑单调包含问题

#align(center, math.equation(block: true, numbering: none, $"求"_(x in RR^n) quad 0 in bb(A)x,$))

其中 $bb(A) : RR^n -> RR^n$。考虑在以下两种设定下的前向步法 $x^(k+1) = x^k - alpha bb(A)x^k$。

假设 $bb(A)$ 是 $mu$-强单调且 $L$-Lipschitz 的，$0 < mu < L < infinity$。由下面的命题 3，前向步法对 $alpha in (0, 2 mu \/ L^2)$ 以速率

#align(center, math.equation(block: true, numbering: none, $norm(x^k - x^?) <= (sqrt(1 - 2 alpha mu + alpha^2 L^2))^k norm(x^0 - x^?)$))

收敛。

#proposition[
  设 $0 < mu < L < infinity$、$alpha in (0, infinity)$。若 $cal(A) = cal(M)_mu inter cal(L)_L$，则对 $R = sqrt(1 - 2 alpha mu + alpha^2 L^2)$ 有 $bb(I) - alpha cal(A) subset.eq cal(L)_R$。
]

该结果是紧的。

#proof[
  首先考虑 $alpha mu > 1$ 的情形。由定理 19 与 23，几何上 $cal(G)(alpha cal(A))$ 是半平面区域，$cal(G)(-alpha cal(A))$ 是其平移，$cal(G)(bb(I) - alpha cal(A))$ 是交集区域。记 $O$ 为半径为 $O C$ 的圆心，$A$ 为半径 $A C = A D$ 定义内部区域的圆心。用两次勾股定理得

  #align(center, math.equation(block: true, numbering: none, $O C^2 = C B^2 + B O^2 = A C^2 - B A^2 + B O^2 = (alpha L)^2 - (alpha mu)^2 + (1 - alpha mu)^2 = 1 - 2 alpha mu + alpha^2 L^2.$))

  由于 $C' C$ 是圆 $O$ 的弦，它位于圆内；由于 $D$ 位于圆 $O$ 内，弧 $"弧" C D C'$ 位于圆 $O$ 内。最终，由 $C' C union "弧" C D C'$ 界定的区域（较深阴影）位于圆 $O$（较浅阴影）内。包含对 $R$ 成立，对更小的 $R$ 失败。$alpha mu = 1$ 与 $alpha mu < 1$ 时的几何略有不同，但同样论证成立。由定理 21，$cal(L)_R$ 是 SRG-完整的，因此 SRG 包含等价于类包含。
]

假设 $bb(A)$ 是 $mu$-强单调且 $beta$-余强制的，$0 < mu < 1\/beta < infinity$。由命题 4，前向步法对 $alpha in (0, 2 beta)$ 以速率

#align(center, math.equation(block: true, numbering: none, $norm(x^k - x^?) <= (sqrt(1 - 2 alpha mu + alpha^2 mu\/beta))^k norm(x^0 - x^?)$))

收敛。

#proposition[
  设 $0 < mu < 1\/beta < infinity$、$alpha in (0, 2 beta)$。若 $cal(A) = cal(M)_mu inter cal(C)_beta$，则对 $R = sqrt(1 - 2 alpha mu + alpha^2 mu\/beta)$ 有 $bb(I) - alpha cal(A) subset.eq cal(L)_R$。
]

该结果是紧的。

#proof[
  首先考虑 $mu < 1\/(2 beta)$ 的情形。由定理 19 与 23，几何上 $O$ 是半径为 $O B$ 的圆心，$C$ 是半径 $A C = C B$ 定义内部区域的圆心。用两次勾股定理得

  #align(center, math.equation(block: true, numbering: none, $O B^2 = O D^2 + D B^2 = O D^2 + B C^2 - C D^2 = (1 - alpha mu)^2 + (alpha\/(2 beta))^2 - (alpha\/(2 beta) - alpha mu)^2 = 1 - 2 alpha mu + alpha^2 mu\/beta.$))

  由于 $B' B$ 是圆 $O$ 的弦，它位于圆内；由于 $A$ 位于圆 $O$ 内，弧 $"弧" B A B'$ 位于圆 $O$ 内。最终由 $B' B union "弧" B A B'$ 界定的区域位于圆 $O$ 内。$mu = 1\/(2 beta)$ 与 $mu > 1\/(2 beta)$ 时几何略有不同，但同样论证成立。包含对 $R$ 成立，对更小的 $R$ 失败。由定理 21，$cal(L)_R$ 是 SRG-完整的，因此 SRG 包含等价于类包含。
]

=== 反演

本小节把算子的反演与复数的反演（倒数）联系起来。这一操作与反演几何紧密相关。

#theorem[
  若 $cal(A)$ 是算子类，则 $cal(G)(cal(A)^(-1)) = (cal(G)(cal(A)))^(-1)$。若 $cal(A)$ 进一步是 SRG-完整的，则 $cal(A)^(-1)$ 是 SRG-完整的。
]

需要说明，$(cal(G)(cal(A)))^(-1) = {z^(-1) | z in cal(G)(cal(A))} subset.eq overline(CC)$。注意 $(cal(G)(cal(A)))^(-1) = (overline(cal(G)(cal(A))))^(-1)$，因为 $cal(G)(cal(A))$ 关于实轴对称，所以我们写更简单的 $(cal(G)(cal(A)))^(-1)$，尽管我们考虑的反演映射是 $z |-> overline(z)^(-1)$。

#proof[
  非零有限点的等价性，即 $cal(G)(bb(A)^(-1))without {0, infinity} = (cal(G)(bb(A))without {0, infinity})^(-1)$，来自

  #align(center, math.equation(block: true, numbering: none, $cal(G)(bb(A))without {0, infinity} = {(norm(u - v))/(norm(x - y)) exp[plus.minus i ∠(u - v, x - y)] | (x, u), (y, v) in bb(A), x != y, u != v}$))

  以及

  #align(center, math.equation(block: true, numbering: none, $cal(G)(bb(A)^(-1))without {0, infinity} = {(norm(x - y))/(norm(u - v)) exp[plus.minus i ∠(x - y, u - v)] | (u, x), (v, y) in bb(A)^(-1), x != y, u != v} = {(norm(x - y))/(norm(u - v)) exp[plus.minus i ∠(u - v, x - y)] | (x, u), (y, v) in bb(A), x != y, u != v} = (cal(G)(bb(A))without {0, infinity})^(-1),$))

  其中使用了 $∠(a, b) = ∠(b, a)$。

  零与无穷远点的等价性来自

  #align(center, math.equation(block: true, numbering: none, $infinity in cal(G)(bb(A)) <==> exists (x, u), (x, v) in bb(A), u != v <==> exists (u, x), (v, x) in bb(A)^(-1), u != v <==> 0 in cal(G)(bb(A)^(-1)).$))

  用同样论证，有 $0 in cal(G)(bb(A)) <==> infinity in cal(G)(bb(A)^(-1))$。

  反演操作可逆。对任意 $bb(B) : RR^n arrow.r.double RR^n$，

  #align(center, math.equation(block: true, numbering: none, $cal(G)(bb(B)) subset.eq cal(G)(cal(A)^(-1)) => cal(G)(bb(B)^(-1)) subset.eq cal(G)(cal(A)) => bb(B)^(-1) in cal(A) => bb(B) in cal(A)^(-1),$))

  我们得出 $cal(A)^(-1)$ 是 SRG-完整的。
]

*收敛性分析：邻近点法。* 考虑单调包含问题 $"求"_(x in RR^n) 0 in bb(A)x$，其中 $bb(A)$ 是极大 $mu$-强单调的。考虑邻近点法 $x^(k+1) = bb(J)_(alpha bb(A)) x^k$。由命题 5，对 $alpha > 0$，邻近点法以指数速率

#align(center, math.equation(block: true, numbering: none, $norm(x^k - x^?) <= (1\/(1 + alpha mu))^k norm(x^0 - x^?)$))

收敛。

#proposition[
  设 $mu in (0, infinity)$、$alpha in (0, infinity)$。若 $cal(A) = cal(M)_mu$，则对 $R = 1\/(1 + alpha mu)$ 有 $bb(J)_(alpha cal(A)) subset.eq cal(L)_R$。
]

该结果是紧的。

#proof[
  由定理 19、23 与 24，几何上 $cal(G)(bb(I) + alpha cal(M)_mu)$ 是半平面 $op("Re") z >= 1 + alpha mu$ 经 $overline(z)^(-1)$ 映射后的区域，而 $cal(G)(bb(J)_(alpha cal(A)))$ 是 $cal(G)(cal(L)_R)$，其中 $R = 1\/(1 + alpha mu)$。包含对 $R$ 成立，对更小的 $R$ 失败。由定理 21，$cal(L)_R$ 是 SRG-完整的，故 SRG 包含等价于类包含。
]

*收敛性分析：DRS。* 考虑单调包含问题 $"求"_(x in RR^n) 0 in (bb(A) + bb(B))x$，其中 $bb(A)$ 与 $bb(B)$ 极大单调。假设 $bb(A)$ 或 $bb(B)$ 是 $mu$-强单调且 $beta$-余强制的，$0 < mu < 1\/beta < infinity$。考虑 DRS $z^(k+1) = (1\/2 bb(I) + 1\/2 bb(R)_(alpha bb(A)) bb(R)_(alpha bb(B))) z^k$。由下面的命题 6 与习题 13.11 的论证，对 $alpha > 0$，DRS 以指数速率

#align(center, math.equation(block: true, numbering: none, $norm(z^k - z^?) <= (1/2 + 1/2 sqrt(1 - (4 alpha mu)/(1 + 2 alpha mu + alpha^2 mu\/beta)))^k norm(z^0 - z^?)$))

收敛。

#proposition[
  设 $0 < mu < 1\/beta < infinity$、$alpha in (0, infinity)$。若 $cal(A) = cal(M)_mu inter cal(C)_beta$，则对 $R = sqrt(1 - (4 alpha mu)/(1 + 2 alpha mu + alpha^2 mu\/beta))$ 有 $bb(R)_(alpha cal(A)) subset.eq cal(L)_R$。
]

该结果是紧的。

#proof[
  由定理 19、23 与 24，几何上 $cal(G)(bb(I) + alpha cal(A))$ 是两个半平面的交区域；经反演与 $2 z - 1$ 变换后得到 $cal(G)(2 bb(J)_(alpha cal(A)) - bb(I))$。仔细考察给出 $R = sqrt(1 - (4 alpha mu)\/(1 + 2 alpha mu + alpha^2 mu\/beta))$。记 $B$ 为半径为 $B A$ 的圆心，$C$ 为半径为 $C A$ 的圆心。由 Stewart 定理，

  #align(center, math.equation(block: true, numbering: none, $O A^2 = (O C^2 dot A B + B O^2 dot C A - B O dot O C dot B C)/(B C) = 1 - (4 alpha mu)/(1 + 2 alpha mu + alpha^2 mu\/beta).$))

  由于两不同圆至多交于两点，且 $D$ 位于圆 $B$ 内，弧 $"弧" A D A'$ 位于圆 $O$ 内。由同样推理，弧 $"弧" A' E A$ 位于圆 $O$ 内。最终由 $"弧" A D A' union "弧" A' E A$ 界定的区域（较深阴影）位于圆 $O$（较浅阴影）内。包含对 $R$ 成立，对更小的 $R$ 失败。由定理 21，$cal(L)_R$ 是 SRG-完整的，故 SRG 包含等价于类包含。
]

考虑优化问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) f(x) + g(x),$))

其中 $f$ 与 $g$ 是 CCP 函数。假设 $f$ 或 $g$ 是 $mu$-强凸且 $L$-光滑的，$0 < mu < L < infinity$。考虑 DRS：

#align(center, math.equation(block: true, numbering: none, $x^(k+1\/2) = Prox_(alpha g)(z^k); quad x^(k+1) = Prox_(alpha f)(2 x^(k+1\/2) - z^k); quad z^(k+1) = z^k + x^(k+1) - x^(k+1\/2).$))

由下面的命题 7 与习题 13.11 的论证，DRS 以指数速率

#align(center, math.equation(block: true, numbering: none, $norm(z^k - z^?) <= (1/2 + 1/2 max{abs((1 - alpha mu)/(1 + alpha mu)), abs((1 - alpha L)/(1 + alpha L))})^k norm(z^0 - z^?)$))

收敛。

#proposition[
  设 $0 < mu < L < infinity$、$alpha in (0, infinity)$。若 $cal(A) = partial cal(F)_(mu, L)$，则对 $R = max{abs((1 - alpha mu)\/(1 + alpha mu)), abs((1 - alpha L)\/(1 + alpha L))}$ 有 $bb(R)_(alpha cal(A)) subset.eq cal(L)_R$。
]

该结果是紧的。

#proof[
  由定理 20、23 与 24，几何上 $cal(G)(bb(I) + alpha cal(A))$ 是矩形（由 $partial cal(F)_(mu, L)$ 的 SRG 经平移与缩放得到）；反演与变换 $2 z - 1$ 后，$cal(G)(bb(R)_(alpha cal(A)))$ 是圆盘 $cal(G)(cal(L)_R)$，其中 $R = max{abs((1 - alpha mu)\/(1 + alpha mu)), abs((1 - alpha L)\/(1 + alpha L))}$。包含对 $R$ 成立，对更小的 $R$ 失败。由定理 21，$cal(L)_R$ 是 SRG-完整的，故 SRG 包含等价于类包含。
]

=== 算子之和

给定 $z, w in CC$，定义 $z$ 与 $w$ 之间的线段为 $[z, w] = {theta z + (1 - theta) w | theta in [0, 1]}$。若 $z in cal(G)(cal(A))without {infinity}$ 蕴涵 $[z, overline(z)] subset.eq cal(G)(cal(A))$，则称 SRG-完整类 $cal(A)$ 满足弦性质。见图 13.2。

#fig("13.2", [弦性质。], fig-chord())

#theorem[
  设 $cal(A)$ 与 $cal(B)$ 是 SRG-完整类，使得 $infinity in.not cal(G)(cal(A))$ 且 $infinity in.not cal(G)(cal(B))$。则 $cal(G)(cal(A) + cal(B)) supset.eq cal(G)(cal(A)) + cal(G)(cal(B))$。若 $cal(A)$ 或 $cal(B)$ 进一步满足弦性质，则 $cal(G)(cal(A) + cal(B)) = cal(G)(cal(A)) + cal(G)(cal(B))$。
]

#proof[
  首先证明 $cal(G)(cal(A) + cal(B)) supset.eq cal(G)(cal(A)) + cal(G)(cal(B))$。假设 $cal(G)(cal(A)) != emptyset$ 且 $cal(G)(cal(B)) != emptyset$，否则无须证明。令 $z in cal(G)(cal(A))$、$w in cal(G)(cal(B))$，$bb(A)_z$ 与 $bb(A)_w$ 是引理 4 定义的相应算子。则容易看出 $bb(A)_z + bb(A)_w$ 对应于关于 $(z + w)$ 的复数乘法，且 $z + w in cal(G)(bb(A)_z + bb(A)_w) subset.eq cal(G)(cal(A) + cal(B))$。

  接下来证明 $cal(G)(cal(A) + cal(B)) subset.eq cal(G)(cal(A)) + cal(G)(cal(B))$。考虑 $cal(G)(cal(A)) != emptyset$ 且 $cal(G)(cal(B)) != emptyset$ 的情形。不失一般性，假设是 $cal(A)$ 满足弦性质。考虑 $bb(A) + bb(B) in cal(A) + cal(B)$，其中 $bb(A) in cal(A)$、$bb(B) in cal(B)$。考虑 $(x, u_A + u_B), (y, v_A + v_B) in bb(A) + bb(B)$，其中 $x != y$、$(x, u_A), (y, v_A) in bb(A)$、$(x, u_B), (y, v_B) in bb(B)$。定义

  #align(center, math.equation(block: true, numbering: none, $z_A = (norm(u_A - v_A))/(norm(x - y)) exp[i ∠(u_A - v_A, x - y)] in cal(G)(bb(A)); quad z_B = (norm(u_B - v_B))/(norm(x - y)) exp[i ∠(u_B - v_B, x - y)] in cal(G)(bb(B)); quad z = (norm(u_A + u_B - v_A - v_B))/(norm(x - y)) exp[i ∠(u_A + u_B - v_A - v_B, x - y)] in cal(G)(bb(A) + bb(B)).$))

  （注意 $op("Im") z_A, op("Im") z_B, op("Im") z >= 0$。）由于 $op("Re") z_A = ⟨u_A - v_A, x - y⟩\/norm(x - y)^2$、$op("Re") z_B = ⟨u_B - v_B, x - y⟩\/norm(x - y)^2$、$op("Re") z = ⟨(u_A + u_B) - (v_A + v_B), x - y⟩\/norm(x - y)^2$，有 $op("Re") z = op("Re") z_A + op("Re") z_B$。利用 (13.1) 与三角不等式，有

  #align(center, math.equation(block: true, numbering: none, $op("Im") z = (norm(Pi_({x - y}^perp)(u_A + u_B - v_A - v_B))) / (norm(x - y)) <= (norm(Pi_({x - y}^perp)(u_A - v_A)) + norm(Pi_({x - y}^perp)(u_B - v_B))) / (norm(x - y)) = op("Im") z_A + op("Im") z_B,$))

  并利用反三角不等式有 $op("Im") z >= - op("Im") z_A + op("Im") z_B$。合起来，我们得出 $- op("Im") z_A + op("Im") z_B <= op("Im") z <= op("Im") z_A + op("Im") z_B$ 以及 $z in [z_A, overline(z_A)] + z_B$、$z in [overline(z_A), z_A] + z_B$（按原文形式）。这表明

  #align(center, math.equation(block: true, numbering: none, $cal(G)(cal(A) + cal(B)) subset.eq {w_A + z_B | w_A in [z_A, overline(z_A)], z_A in cal(G)(cal(A)), z_B in cal(G)(cal(B))} = {w_A + z_B | w_A in cal(G)(cal(A)), z_B in cal(G)(cal(B))} = cal(G)(cal(A)) + cal(G)(cal(B)),$))

  其中等式来自弦性质。

  现在考虑 $cal(G)(cal(A)) = emptyset$ 或 $cal(G)(cal(B)) = emptyset$（或两者）的情形。不失一般性假设 $cal(G)(cal(A)) = emptyset$，并令 $bb(A) in cal(A)$、$bb(B) in cal(B)$。则 $dom bb(A)$ 为空或单点集，且若 ${x} = dom bb(A)$ 则 $bb(A)x$ 是单点集。因此 $dom(bb(A) + bb(B)) subset.eq dom bb(A)$ 为空或单点集；若 ${x} = dom bb(A)$ 则 $(bb(A) + bb(B))x$ 为空或单点集（因为 $bb(B)$ 单值）。因此 $cal(G)(bb(A) + bb(B)) = emptyset$，得出 $cal(G)(cal(A) + cal(B)) = emptyset$。

  可以通过排除以下例外把定理 25 推广到允许 $infinity$：若 $emptyset = cal(G)(cal(A))$ 且 $infinity in cal(G)(cal(B))$，则 ${infinity} = cal(G)(cal(A) + cal(B))$。
]

=== 算子复合

给定 $z in CC$，定义 $z$ 与 $overline(z)$ 之间的右弧为

#align(center, math.equation(block: true, numbering: none, $op("Arc")_+ (z, overline(z)) = {r e^(i(1 - 2 theta) phi) | z = r e^(i phi), phi in (-pi, pi], theta in [0, 1], r >= 0}$))

以及左弧 $op("Arc")_- (z, overline(z)) = - op("Arc")_+ (-z, -overline(z))$。

若 $z in cal(G)(cal(A))without {infinity}$ 蕴涵 $op("Arc")_-(z, overline(z)) subset.eq cal(G)(cal(A))$，则称 SRG-完整类 $cal(A)$ 满足左弧性质；若蕴涵 $op("Arc")_+(z, overline(z)) subset.eq cal(G)(cal(A))$，则满足右弧性质。若满足左弧或右弧性质，则称 $cal(A)$ 满足弧性质。见图 13.3。

#fig("13.3", [左弧与右弧性质。], fig-arc())

#theorem[
  设 $cal(A)$ 与 $cal(B)$ 是 SRG-完整类，使得 $infinity in.not cal(G)(cal(A))$、$emptyset != cal(G)(cal(A))$、$infinity in.not cal(G)(cal(B))$ 且 $emptyset != cal(G)(cal(B))$。则

  #align(center, math.equation(block: true, numbering: none, $cal(G)(cal(A) cal(B)) supset.eq cal(G)(cal(A)) cal(G)(cal(B)).$))

  若 $cal(A)$ 或 $cal(B)$ 进一步满足弧性质，则

  #align(center, math.equation(block: true, numbering: none, $cal(G)(cal(A) cal(B)) = cal(G)(cal(B) cal(A)) = cal(G)(cal(A)) cal(G)(cal(B)).$))
]

#proof[
  首先证明 $cal(G)(cal(A) cal(B)) supset.eq cal(G)(cal(A)) cal(G)(cal(B))$。假设 $cal(G)(cal(A)) != emptyset$ 且 $cal(G)(cal(B)) != emptyset$，否则无须证明。令 $z in cal(G)(cal(A))$、$w in cal(G)(cal(B))$，$bb(A)_z$、$bb(A)_w$ 是引理 4 定义的相应算子。则容易看出 $bb(A)_z bb(A)_w$ 对应于关于 $z w$ 的复数乘法，且 $z w in cal(G)(bb(A)_z bb(A)_w) subset.eq cal(G)(cal(A) cal(B))$。

  接下来证明 $cal(G)(cal(A) cal(B)) subset.eq cal(G)(cal(A)) cal(G)(cal(B))$。令 $bb(A) in cal(A)$、$bb(B) in cal(B)$。考虑 $(u, s), (v, t) in bb(A)$ 与 $(x, u), (y, v) in bb(B)$，其中 $x != y$。这蕴涵 $(x, s), (y, t) in bb(A) bb(B)$。定义 $z = (norm(s - t)\/norm(x - y)) exp[i ∠(s - t, x - y)]$。

  考虑 $u = v$ 的情形。则 $0 in cal(G)(cal(B))$。而且由于 $bb(A)$ 单值（由假设 $infinity in.not cal(G)(cal(A))$），有 $s = t$，且 $z = 0$。因此 $z = 0 in cal(G)(cal(A)) cal(G)(cal(B))$。

  接下来考虑 $u != v$ 的情形。定义 $z_A = (norm(s - t)\/norm(u - v)) e^(i phi_A)$、$z_B = (norm(u - v)\/norm(x - y)) e^(i phi_B)$，其中 $phi_A = ∠(s - t, u - v)$、$phi_B = ∠(u - v, x - y)$。考虑 $cal(A)$ 满足右弧性质的情形。利用球面三角不等式，我们看到或者 $phi_A >= phi_B$ 且

  #align(center, math.equation(block: true, numbering: none, $z in (norm(s - t)\/norm(u - v))(norm(u - v)\/norm(x - y)) exp[i[phi_A - phi_B, phi_A + phi_B]] subset.eq (norm(s - t)\/norm(u - v))(norm(u - v)\/norm(x - y)) exp[i[phi_B - phi_A, phi_B + phi_A]] = z_B op("Arc")_+ (z_A, overline(z_A)),$))

  或者 $phi_A < phi_B$ 且 $z in (norm(s - t)\/norm(u - v))(norm(u - v)\/norm(x - y)) exp[i[phi_B - phi_A, phi_B + phi_A]] = z_B op("Arc")_+ (z_A, overline(z_A))$。这给出 $z in underbrace(z_B, in cal(G)(cal(B))) underbrace(op("Arc")_+ (z_A, overline(z_A)), subset.eq cal(G)(cal(A))) subset.eq cal(G)(cal(A)) cal(G)(cal(B))$。$overline(z) in cal(G)(cal(A)) cal(G)(cal(B))$ 由同样论证得出。当改为 $cal(B)$ 满足右弧性质时，$z, overline(z) in cal(G)(cal(A)) cal(G)(cal(B))$ 由同样论证得出。

  综上，当 $cal(A)$ 或 $cal(B)$ 满足右弧性质时，我们得出 $cal(G)(cal(A) cal(B)) = cal(G)(cal(A)) cal(G)(cal(B))$。当 $cal(A)$ 满足左弧性质时，$-cal(A)$ 满足右弧性质。于是由定理 23，$-cal(G)(cal(A) cal(B)) = cal(G)(-cal(A) cal(B)) = cal(G)(-cal(A)) cal(G)(cal(B)) = -cal(G)(cal(A)) cal(G)(cal(B))$，得出 $cal(G)(cal(A) cal(B)) = cal(G)(cal(A)) cal(G)(cal(B))$。当 $cal(B)$ 满足左弧性质时，$cal(B) compose (-bb(I))$ 满足右弧性质。于是 $-cal(G)(cal(A) cal(B)) = cal(G)(cal(A) cal(B) compose (-bb(I))) = cal(G)(cal(A)) cal(G)(cal(B) compose (-bb(I))) = -cal(G)(cal(A)) cal(G)(cal(B))$，得出同样结论。

  可以通过排除以下例外把定理 26 推广到允许 $emptyset$ 与 $infinity$：若 $emptyset = cal(G)(cal(A))$ 且 $infinity in cal(G)(cal(B))$，则 ${infinity} = cal(G)(cal(A) cal(B))$；若 $0 in cal(G)(cal(A))$ 且 $infinity in cal(G)(cal(B))$，则 $infinity in cal(G)(cal(A) cal(B))$；若 $emptyset = cal(G)(cal(A))$ 且 $0 in cal(G)(cal(B))$，则 ${0} = cal(G)(cal(A) cal(B))$ 且 $emptyset = cal(G)(cal(B) cal(A))$。
]

== 平均性系数

本节建立平均算子复合以及 DYS 算子的平均性系数。

=== 平均算子的复合

#theorem[
  设 $bb(T)_1$ 与 $bb(T)_2$ 是 $RR^n$ 上的 $theta_1$- 与 $theta_2$-平均算子，$theta_1, theta_2 in (0, 1)$。则 $bb(T)_1 bb(T)_2$ 是 $theta$-平均的，其中

  #align(center, math.equation(block: true, numbering: none, $theta = (theta_1 + theta_2 - 2 theta_1 theta_2) / (1 - theta_1 theta_2).$))
]

#proof[
  注意由定理 19，$z in cal(G)(cal(N)_theta) <==> abs(z - (1 - theta))^2 <= theta^2 <==> abs(z)^2 <= 1 - (1 - theta)\/theta abs(1 - z)^2$，且 $theta^2 - abs(z - (1 - theta))^2 = theta (1 - (1 - theta)\/theta abs(1 - z)^2 - abs(z)^2)$。

  令 $z_1 in cal(G)(cal(N)_(theta_1))$、$z_2 in cal(G)(cal(N)_(theta_2))$。则

  #align(center, math.equation(block: true, numbering: none, $abs(z_1 z_2)^2 <= abs(z_2)^2 (1 - (1 - theta_1)\/theta_1 abs(1 - z_1)^2) <= 1 - (1 - theta_2)\/theta_1 abs(1 - z_2)^2 - ((1 - theta_1)\/theta_1) abs(1 - z_1)^2 abs(z_2)^2 = 1 - (1 - theta)\/theta abs(1 - z_1 z_2)^2 - (theta_1 theta_2)/(theta_1 + theta_2 - 2 theta_1 theta_2) abs(((1 - theta_1)/theta_1)(1 - z_1) z_2 - ((1 - theta_2)/theta_2)(1 - z_2))^2 <= 1 - (1 - theta)\/theta abs(1 - z_1 z_2)^2,$))

  且 $z_1 z_2 in cal(G)(cal(N)_theta)$。换言之，我们证明了 $cal(G)(cal(N)_(theta_1)) cal(G)(cal(N)_(theta_2)) subset.eq cal(G)(cal(N)_theta)$。由于 $cal(N)_(theta_1)$ 满足弧性质，由定理 26 有 $cal(G)(cal(N)_(theta_1)) cal(G)(cal(N)_(theta_2)) = cal(G)(cal(N)_(theta_1) cal(N)_(theta_2))$。因此 $cal(G)(cal(N)_(theta_1) cal(N)_(theta_2)) = cal(G)(cal(N)_(theta_1)) cal(G)(cal(N)_(theta_2)) subset.eq cal(G)(cal(N)_theta)$，由 $cal(N)_theta$ 的 SRG-完整性蕴涵 $cal(N)_(theta_1) cal(N)_(theta_2) subset.eq cal(N)_theta$。
]

#fig("13.4", [阴影区域示意 $cal(G)(cal(N)_(theta_1) cal(N)_(theta_2))$，虚线圆示意由定理 27 给出的 $cal(G)(cal(N)_theta)$。], fig-srg-regions())

=== Davis–Yin 分裂

#theorem[
  假设 $bb(A)$、$bb(B)$、$bb(C)$ 极大单调。假设 $bb(C)$ 是 $beta$-余强制的且 $alpha in (0, 2 beta)$。则 DYS 算子 $bb(I) - bb(J)_(alpha bb(B)) + bb(J)_(alpha bb(A))(bb(R)_(alpha bb(B)) - alpha bb(C) bb(J)_(alpha bb(B)))$ 是 $theta$-平均的，其中

  #align(center, math.equation(block: true, numbering: none, $theta = (2 beta) / (4 beta - alpha).$))
]

#lemma[
  对 $theta in (0, 1)$，$bb(T)$ 是 $theta$-平均的当且仅当

  #align(center, math.equation(block: true, numbering: none, $norm(bb(T)x - bb(T)y)^2 <= norm(x - y)^2 - (1 - theta)/theta norm(bb(T)x - x - bb(T)y + y)^2 quad forall x, y in RR^n.$))
]

#proof[
  注意 $bb(T)$ 是 $theta$-平均的当且仅当 $1\/theta bb(T) - (1\/theta - 1) bb(I)$ 非扩张。论断来自

  #align(center, math.equation(block: true, numbering: none, $0 >= norm(1/theta bb(T)x - (1/theta - 1)x - 1/theta bb(T)y + (1/theta - 1)y)^2 - norm(x - y)^2 = 1/theta norm(bb(T)x - bb(T)y)^2 + (1 - theta)/theta norm(bb(T)x - x - bb(T)y + y)^2 - norm(x - y)^2.$))
]

#proof[
  *定理 28 的证明。* 对任意 $z^0, hat(z)^0 in RR^n$，令

  #align(center, math.equation(block: true, numbering: none, $x^(1\/2) = bb(J)_(alpha bb(B))(z^0), quad hat(x)^(1\/2) = bb(J)_(alpha bb(B))(hat(z)^0); quad x^1 = bb(J)_(alpha bb(A))(2 x^(1\/2) - z^k - alpha bb(C) x^(1\/2)), quad hat(x)^1 = bb(J)_(alpha bb(A))(2 hat(x)^(1\/2) - hat(z)^k - alpha bb(C) hat(x)^(1\/2)); quad z^1 = z^0 + x^1 - x^(1\/2), quad hat(z)^1 = hat(z)^0 + hat(x)^1 - hat(x)^(1\/2).$))

  定义

  #align(center, math.equation(block: true, numbering: none, $tilde(bb(B)) x^(1\/2) = 1/alpha (z^0 - x^(1\/2)), quad tilde(bb(B)) hat(x)^(1\/2) = 1/alpha (hat(z)^0 - hat(x)^(1\/2)); quad tilde(bb(A)) x^1 = 1/alpha (2 x^(1\/2) - z^k - alpha bb(C) x^(1\/2) - x^1), quad tilde(bb(A)) hat(x)^1 = 1/alpha (2 hat(x)^(1\/2) - hat(z)^k - alpha bb(C) hat(x)^(1\/2) - hat(x)^1),$))

  这蕴涵 $tilde(bb(B)) x^(1\/2) in bb(B) x^(1\/2)$、$tilde(bb(B)) hat(x)^(1\/2) in bb(B) hat(x)^(1\/2)$、$tilde(bb(A)) x^1 in bb(A) x^1$、$tilde(bb(A)) hat(x)^1 in bb(A) hat(x)^1$。

  则

  #align(center, math.equation(block: true, numbering: none, $norm(z^1 - hat(z)^1)^2 = norm(z^0 - hat(z)^0)^2 - (1 - theta)/theta norm(z^1 - z^0 - hat(z)^1 + hat(z)^0)^2 - 2 alpha ⟨tilde(bb(A)) x^1 - tilde(bb(A)) hat(x)^1, x^1 - hat(x)^1⟩ - 2 alpha ⟨tilde(bb(B)) x^(1\/2) - tilde(bb(B)) hat(x)^(1\/2), x^(1\/2) - hat(x)^(1\/2)⟩ - 2 alpha (⟨bb(C) x^(1\/2) - bb(C) hat(x)^(1\/2), x^(1\/2) - hat(x)^(1\/2)⟩ - beta norm(bb(C) x^(1\/2) - bb(C) hat(x)^(1\/2))^2) - (alpha^2)/(2 beta) norm(tilde(bb(A)) x^1 - tilde(bb(A)) hat(x)^1 + tilde(bb(B)) x^(1\/2) - tilde(bb(B)) hat(x)^(1\/2) - (2 beta - alpha)/(alpha)(bb(C) x^(1\/2) - bb(C) hat(x)^(1\/2)))^2 <= norm(z^0 - hat(z)^0)^2 - (1 - theta)/theta norm(z^1 - z^0 - hat(z)^1 + hat(z)^0)^2,$))

  其中不等式来自 $bb(A)$ 与 $bb(B)$ 的单调性以及 $bb(C)$ 的 $beta$-余强制性。最后，论断由引理 5 得出。

  该证明未使用 SRG。是否存在依赖 SRG 机制的更简单的定理 28 证明仍是一个开放问题。
]

#unnumhead[文献注记]

用圆心在原点的圆或圆盘来示意压缩映射是很自然的，可能也很常见。Eckstein 与 Bertsekas 用圆心在 $(1\/2, 0)$、半径为 $1\/2$ 的圆盘示意强非扩张性 [143, 142]，据我们所知，这是除非扩张性与 Lipschitz 连续性之外不动点理论概念的首次几何示意。此后，Giselsson 与 Boyd 在论文 [165] 的早期版本（arXiv 第 1 至 3 版有几何图，后续版本没有）以及讲义幻灯片 [169] 中更透彻地使用了类似示意。Banjac 与 Goulart 也使用了类似示意 [38]。

在复分析中，反演映射称为 Möbius 变换 [4, 第 366 页]。在经典欧氏几何中，反演几何考虑一般关于任意圆对二维平面的反演 [314, 第 75 页]。我们的反演映射 $z |-> overline(z)^(-1)$ 是关于单位圆的反演。

Stewart 定理归功于 [408]。球面三角不等式的证明可见 [348]。SRG 推广特征值的证明依赖拓扑论证，可见 [348]。为进一步理解例 13.3，关于绘制线性算子 SRG 的后续工作见 [196, 195]。Pates 指出了线性算子的 SRG 与相关线性算子的数值域之间的联系 [308]。这一联系使人们可以利用数值域的既有机制来绘制线性算子的 SRG。此外，Pates 利用这一联系与 Toeplitz–Hausdorff 定理证明了对任意 $A in RR^(n times n)$ 有 $cal(G)(A^top) = cal(G)(A)$。最后，Chaffey、Forni 与 Sepulchre 探索了 SRG 在控制论中的应用 [86, 85]。

命题 2 最早在 [348] 中给出，命题 3 在 [23, 命题 26.16]，命题 4 在 [348, 事实 7]，命题 5 在 [23, 命题 23.13]，命题 6 在 [164, 定理 7.2]，命题 7 在 [165, 定理 1]。

SRG 的定义在限制到线性算子时，其形式类似于伪谱 [425]，但是否存在有意义的联系尚不清楚。Pates 指出了 SRG 与数值域（field of values）[189] 之间的联系 [308]。

在例 13.3 中，第一、第二与第三个 SRG 可以通过考虑形如 $[r cos(theta), r sin(theta)]$（$r > 0$）的输入并作直接计算来绘制。第四个 SRG（对应 $bb(B)$ 的那个）可以用 [195] 的结果绘制。例 13.4 的 SRG 可以用 [348] 与 [195] 的思想绘制。例 13.5 的 SRG 在 [195] 中讨论。

定理 27 的平均性系数由 Ogura、Yamada 与 Combettes 建立 [306, 121]。令 $cal(T)_(alpha, beta) = {bb(I) - bb(J)_(alpha bb(B)) + bb(J)_(alpha bb(A))(bb(R)_(alpha bb(B)) - alpha bb(C) bb(J)_(alpha bb(B))) | bb(A), bb(B) in cal(M), bb(C) in cal(C)_beta}$。定理 28 陈述了对 $alpha in (0, 2 beta)$ 有 $cal(G)(cal(T)_(alpha, beta)) subset.eq cal(G)(cal(N)_((2 beta)/(4 beta - alpha)))$，但更强的结果 $cal(G)(cal(T)_(alpha, beta)) = cal(G)(cal(N)_((2 beta)/(4 beta - alpha))) = {z in CC | abs(z - (2 beta - alpha)/(4 beta - alpha)) <= (2 beta)/(4 beta - alpha)}$（它蕴涵平均性系数的紧性）在 [196] 中被证明。人们也许会问定理 27 与 28 建立的平均性系数是否紧（最大）。在图 13.4 中，我们可以观察到 SRG 在 1 处与 $cal(G)(cal(N)_theta)$ 相切并具有匹配的“曲率”。这一观察在 [196] 中被形式化为紧性证明。


#unnumhead[习题]

#exer("13.1")[压缩 $subset$ 平均 $subset$ 非扩张。设 $R < 1$。证明 $cal(L)_R subset cal(N)_((1 + R)\/2) subset cal(L)_1$。]

#exer("13.2")[证明 $bb(A) in cal(N)_(1\/2) <==> bb(A) in cal(C)_1 <==> bb(I) - bb(A) in cal(N)_(1\/2) <==> 2 bb(A) - bb(I) in cal(L)_1$。]

#exer("13.3")[证明 $bb(A) in cal(N)_theta$ 当且仅当 $bb(I) - bb(A) in cal(C)_(1\/(2 theta))$。
  *注记。* 我们已在定理 2 的证明中证明过这一结果，但使用 SRG 的证明提供了几何直观。]

#exer("13.4")[证明若 $theta in (0, 1\/2)$，则 $cal(N)_theta subset cal(M)_(1 - 2 theta)$，其中包含是严格的。]

#exer("13.5")[梯度下降的最优步长。设 $0 < mu < L < infinity$。我们先前建立了 $bb(I) - alpha partial cal(F)_(mu, L) subset.eq cal(L)_R$，其中 $R = max{abs(1 - alpha mu), abs(1 - alpha L)}$，它为梯度法 $x^(k+1) = x^k - alpha nabla f(x^k)$ 提供指数收敛速率。使压缩因子最小的最优 $alpha > 0$ 是什么？用最优 $alpha$ 描述 $cal(G)(bb(I) - alpha partial cal(F)_(mu, L))$。]

#exer("13.6")[设 $L > 0$。考虑 $"求"_(x in RR^n) 0 = bb(F)(x)$，其中 $bb(F) : RR^n -> RR^n$ 单调且 $L$-Lipschitz。利用 $cal(G)(bb(I) - alpha(cal(M) inter cal(L)_L))$ 解释为何在没有进一步假设时无法建立前向步法 $x^(k+1) = x^k - alpha bb(F)x^k$ 的收敛性。]

#exer("13.7")[非扩张且逆 Lipschitz 残差使 Krasnosel'skiĭ–Mann 压缩。证明若 $bb(T)$ 非扩张且 $(bb(I) - bb(T))^(-1)$ 是 $gamma$-Lipschitz 的（$gamma >= 1\/2$、$theta in (0, 1)$），则 $(1 - theta) bb(I) + theta bb(T) in cal(L)_(sqrt(1 - theta(1 - theta)\/gamma^2))$。
  *注记。* 这一结果最早在 [230] 中给出。]

#exer("13.8")[带逆 Lipschitz 算子的邻近点法。设 $alpha, gamma in (0, infinity)$。证明若 $cal(A) = cal(L)_(gamma^(-1)) inter cal(M)$，则对 $R = gamma \/ sqrt(alpha^2 + gamma^2)$ 有 $bb(J)_(alpha cal(A)) subset.eq cal(L)_R$。再证明该结果是紧的。
  *注记。* 这一结果最早在 [365] 中通过分析证明。]

#exer("13.9")[伪非扩张算子。若对一切 $x, y in RR^n$ 有 $norm(bb(T)x - bb(T)y)^2 <= norm(x - y)^2 + norm((bb(I) - bb(T))x - (bb(I) - bb(T))y)^2$，则称 $RR^n$ 上的算子 $bb(T)$ 是伪非扩张的。描述伪非扩张算子类的 SRG。]

#exer("13.10")[${cal(C)_beta}_(beta > 0)$ 在加法下的封闭性。证明若 $beta_1, beta_2 in (0, infinity)$，则 $cal(C)_(beta_1) + cal(C)_(beta_2) = cal(C)_((beta_1^(-1) + beta_2^(-1))^(-1))$。]

#exer("13.11")[DRS 的 SRG。设 $cal(A)$ 是 SRG-完整算子类，使得 $cal(G)(cal(A)) subset.eq cal(G)(cal(L)_R)$ 且 $R$ 是紧的（即存在 $z in cal(G)(cal(A))$ 使 $abs(z) = R$）。证明 $cal(G)(cal(A) cal(L)_1) = cal(G)(cal(L)_1 cal(A)) = cal(G)(cal(L)_R)$。再证明 $cal(G)(1\/2 bb(I) + 1\/2 cal(A) cal(L)_1) = cal(G)(1\/2 bb(I) + 1\/2 cal(L)_1 cal(A)) subset.eq cal(G)(cal(L)_((1 + R)\/2))$。
  *注记。* 由于 SRG-完整类定义为包含对所有 $n >= 1$ 的 $RR^n$ 上的算子，考虑 $n = 2$ 并利用引理 4 已经足够。]

#exer("13.12")[补全定理 19 的证明。具体地，给定 $cal(G)(cal(M)) = {z | op("Re") z >= 0} union {infinity}$ 与 $cal(G)(cal(L)_L) = {z | abs(z) <= L}$，证明定理 19 中断言的 $cal(G)(cal(N)_theta)$、$cal(G)(cal(M)_mu)$ 与 $cal(G)(cal(C)_beta)$ 的刻画。
  *提示。* 使用 $cal(M)_mu = mu bb(I) + cal(M)$、$(cal(M)_mu)^(-1) = cal(C)_mu$ 与 $(1 - theta) bb(I) + theta cal(L)_1 = cal(N)_theta$。]

#exer("13.13")[补全定理 20 的证明。具体地，给定 $cal(G)(cal(F)_(0, infinity)) = {z | op("Re") z >= 0} union {infinity}$，证明定理 20 中断言的 $cal(G)(partial cal(F)_(mu, infinity))$、$cal(G)(partial cal(F)_(0, L))$ 与 $cal(G)(partial cal(F)_(mu, L))$ 的刻画。
  *提示。* 使用 $partial cal(F)_(mu, infinity) = mu bb(I) + partial cal(F)_(0, infinity)$、$partial cal(F)_(0, L) = (partial cal(F)_(1\/L, infinity))^(-1)$ 与 $partial cal(F)_(mu, L) = mu bb(I) + partial cal(F)_(0, L - mu)$。]

#exer("13.14")[描述表示 $cal(M)$、$cal(C)_beta$、$cal(L)_L$ 与 $cal(N)_theta$ 的非负齐次函数。]

#exer("13.15")[并集的 SRG。证明与定理 22 类似的结果对并集而非交集成立。]

#exer("13.16")[证明若 $h$ 与 $g$ 分别表示 SRG-完整类 $cal(A)$ 与 $cal(B)$，则 $max{h, g}$ 表示 $cal(A) inter cal(B)$。另外，$min{h, g}$ 表示哪个类？]

#exer("13.17")[SRG 不变变换。有些运算不改变 SRG。给定 $bb(A) : RR^n arrow.r.double RR^n$ 与 $w in RR^n$，定义内、外平移 $bb(A)_w : RR^n arrow.r.double RR^n$ 与 $tilde(bb(A))_w : RR^n arrow.r.double RR^n$ 为 $bb(A)_w (x) = bb(A)(x - w)$、$tilde(bb(A))_w (x) = bb(A)(x) - w$。设 $bb(A) : RR^n arrow.r.double RR^n$、$w in RR^n$，$U in RR^(n times n)$ 是正交矩阵。证明 $cal(G)(bb(A)) = cal(G)(bb(A)_w) = cal(G)(tilde(bb(A))_w) = cal(G)(U bb(A) U^top)$。]

#exer("13.18")[无弧性质的复合。考虑由 $h(a, b, c) = abs(a - b) + abs(c)$ 表示的 SRG-完整算子类 $cal(A)$。证明：
  (a) $cal(G)(cal(A)) = {plus.minus i}$；
  (b) $RR^3$ 上表示 90 度旋转的线性算子属于 $cal(A)$；
  (c) $cal(G)(cal(A) cal(A)) = {z in CC | abs(z) = 1}$。
  *注记。* 由于 $cal(G)(cal(A) cal(A)) = {z in CC | abs(z) = 1} supset.neq cal(G)(cal(A)) cal(G)(cal(A))$ 是严格包含，这一分析说明在定理 26 中不能完全去掉弧性质。]

#exer("13.19")[右标量乘法。定义算子 $bb(A)$ 与标量 $alpha$ 的右标量乘法 $bb(A)_alpha$ 为 $(bb(A)_alpha)(x) = bb(A)(alpha x)$。定义 $cal(A)_alpha = {bb(A)_alpha | bb(A) in cal(A)}$。证明对 $alpha != 0$ 有 $cal(G)(cal(A)_alpha) = alpha cal(G)(cal(A))$。]

#exer("13.20")[分裂强单调性与余强制性的 DRS 是压缩。假设 $cal(A) = cal(M)_mu$、$cal(B) = cal(C)_beta$。证明：
  (a) $bb(R)_(cal(B)) = cal(N)_(1/(1 + beta))$；
  (b) $-bb(R)_(cal(A)) = cal(N)_(1/(1 + mu))$；
  (c) $-bb(R)_(cal(A)) bb(R)_(cal(B)) subset.eq cal(N)_((mu + beta)/(mu + beta + mu beta))$；
  (d) $1\/2 bb(I) + 1\/2 bb(R)_(cal(A)) bb(R)_(cal(B)) subset.eq cal(L)_((mu + beta)/(mu + beta + mu beta))$；
  (e) 对任意 $0 <= R < 1$ 有 $bb(R)_(cal(A)) bb(R)_(cal(B)) arrow.not subset.eq cal(L)_R$（原文如此，意为 RT 的收缩紧性）。
  *提示。* 对 (c)，使用定理 27。
  *注记。* 若 $-bb(A)$ 是 $theta$-平均的，则称 $bb(A)$ 是负平均的。Giselsson 定义了负平均算子的概念并用它证明事实 (d) [164]。Ryu 等人用类似论证为机器学习中的“即插即用”图像重建方法建立了收缩性 [350]。]
