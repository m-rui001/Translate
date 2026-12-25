// 第 9 章 条件数
#import "../style.typ": *
#import "../figures.typ": *

= 条件数

条件数概念起源于数值分析。它衡量我们想计算的函数之输出值在输入参数发生小变化时可能改变多少。本章在度量代数几何语境中讨论条件数。第一节介绍评估数值计算误差的相关概念。

假设要计算的函数是代数函数。例如，我们可能想把一元多项式的系数映到其某个根。该函数局部良定义，并且当多项式远离判别式定义的超曲面时行为良好。事实上，条件数与到不适定问题簇的距离成倒数关系。这个簇常常是判别超曲面，因此我们自然被引向判别式的 ED 问题。这一主题将在本章第三与最后一节研究。经典判别式是 Veronese 簇的对偶簇，其他判别式则是其他环面簇的对偶。我们可以应用 ED 对偶性（定理 2.23）来获得洞见与计算速度。

判别式的一个特殊情形是方阵的行列式。当我们的函数是矩阵求逆时就会遇到它。相关的 ED 问题把我们引向 Eckart–Young 定理（定理 2.9）。这就是我们在第二节（关于矩阵求逆的条件数）中纳入 Eckart–Young 证明的原因。

== 数值计算中的误差

数值算法的输入数据可能有误差。这些误差可能由测量误差引起。因此计算的输出也有误差。我们想比较输出误差与输入误差。这是数值计算的基本问题。

#ex("9.1", title: [精确算法])[
  给定矩阵 $A in RR^(2 times 2)$ 且 $det(A) != 0$，我们希望计算逆矩阵 $A^(-1)$。考虑这个问题的两个实例。误差由欧几里得范数度量。

  (a) 首先，令 $A = mat(1, 1; -1, 1)$。我们把这个矩阵视为真实输入数据。一个小的测量误差给出新输入数据 $tilde(A) = mat(1, 1; -1 + epsilon, 1)$，其中 $0 < epsilon << 1$。精确解 $A^(-1)$ 与 $tilde(A)^(-1)$ 于是为

  #dmath[$ A^(-1) = 1/2 mat(1, -1; 1, 1), quad "且" quad tilde(A)^(-1) = 1/(2-epsilon) mat(1, -1; 1 - epsilon, 1) = A^(-1) + epsilon/(2(2-epsilon)) mat(-1, 1; -1, 1). $]

  比较误差，我们发现 $norm(A^(-1) - tilde(A)^(-1)) approx norm(tilde(A) - A)$。换言之，对小的 $epsilon$，输入误差 $norm(tilde(A) - A)$ 与输出误差 $norm(A^(-1) - tilde(A)^(-1))$ 大致相同，二者都是 $O(epsilon)$ 阶。

  (b) 第二个例子中的真实输入是矩阵 $B = mat(1, 1; 1, 1 + delta)$，其中 $abs(delta) != 0$ 很小。我们通过给左下元素加上 $epsilon$ 来扰动输入。扰动后的输入是 $tilde(B) = mat(1, 1; 1 + epsilon, 1 + delta)$。矩阵逆为

  #dmath[$ B^(-1) = 1/delta mat(1 + delta, -1; -1, 1), quad "且" quad tilde(B)^(-1) = 1/(delta - epsilon) mat(1 + delta, -1; -1 - epsilon, 1) = B^(-1) + 1/(delta(epsilon - delta)) mat(epsilon, -(1 + delta); 1 + delta, -1). $]

  这蕴涵 $norm(B^(-1) - tilde(B)^(-1)) approx 1/abs(delta) (epsilon/abs(delta)) · norm(tilde(B) - B)$。若 $epsilon < abs(delta)$，则误差被放大因子约为 $delta^(-2)$，它很大。这里的行为与之前不同。 ⋄
]

我们对矩阵求逆问题应用了精确算法，却观察到输出有相当大的差别。在第一个例子中，扰动数据 $tilde(A)$ 的输出 $tilde(A)^(-1)$ 接近真实输出 $A^(-1)$。另一方面，在第二个例子中，扰动数据 $tilde(B)$ 的输出 $tilde(B)^(-1)$ 远离真实输出 $B^(-1)$。

上一例表明，即使能计算问题的精确解，数据中的小误差也可能在输出中被极大地放大。条件数理论帮助我们理解何时以及为何发生这种情况。简单地说，条件数是与计算问题关联的一个量，它度量输出对输入数据小误差的敏感性。

#defn("9.2")[
  一个*计算问题*是从输入空间 $M$ 到输出空间 $N$ 的函数 $phi : M -> N$。对我们而言，每个空间都是欧几里得空间的子集，并携带诱导的欧几里得度量。
]

#ex("9.3")[
  在例 9.1 中，输入空间与输出空间都由 $M = N = {A in RR^(2 times 2) divides det(A) != 0}$ 给出。计算问题是矩阵求逆，所以相关函数为 $phi (A) = A^(-1)$。 ⋄
]

设 $(M, d_M)$ 与 $(N, d_N)$ 是度量空间。下述定义归功于 Rice [152]。

#defn("9.4")[
  函数 $phi : M -> N$ 在输入 $p in M$ 处的（绝对）*条件数*为

  #dmath[$ kappa [phi] (p) := lim_(epsilon -> 0) sup_(q in M : d_M (p, q) <= epsilon) (d_N (phi (p), phi (q)))/(d_M (p, q)). $]
]

这个定义的动机如下：对小的 $d_M (p, q)$，有

#dmath[$ d_N (phi (p), phi (q)) <= kappa [phi] (p) · d_M (p, q) + o(d_M (p, q)). $]

换言之，输入数据中的小误差 $epsilon = d_M (p, q)$ 在输出数据中导致约 $kappa [phi] (p) · epsilon$ 的误差。这个关系完全独立于用于计算 $phi (p)$ 的算法。在给定上极限定义的情况下，如何计算条件数尚不清楚。我们将会看到，这正是 Demmel [55] 的几何视角发挥作用之处。但首先讨论一个重要变体。

#rem("9.5")[
  固定欧几里得空间 $M = RR^n$ 与 $N = RR^m$。此时“小误差”意味着什么？若 $norm(p) = 10^4$，大小 $norm(p - q) = 10^2$ 的误差是小还是大？为回答这类问题，数值分析中有相对误差概念。按定义，$p$ 与 $q$ 之间的相对误差为

  #dmath[$ op("RelError")(p, q) := (norm(p - q))/(norm(p)) quad "对" p, q in M. $]

  函数 $phi$ 在输入 $p in M$ 处的*相对条件数*如下：

  #dmath[$ kappa_"REL" [phi] (p) := lim_(epsilon -> 0) sup_(op("RelError")(p, q) <= epsilon) (op("RelError")(phi (p), phi (q)))/(op("RelError")(p, q)) = kappa [phi] (p) · (norm(p)_M)/(norm(phi (p))_N). $]

  在数值分析中，相对误差比绝对误差更重要，因为浮点运算引入相对误差（例如见 [89] 或 [173, 第 91 页]）。现代体系结构针对浮点数计算作了优化。浮点数系统 $cal(F)$ 是实数 $RR$ 的子集，由四个整数 $beta, t, e_min, e_max$ 指定，其中 $beta$ 称为*基数*，$t$ 称为*精度*，$[e_min, e_max]$ 称为*指数范围*。于是

  #dmath[$ cal(F) := { plus.minus beta^e sum_(i=1)^t d_i beta^(-i) divides 0 <= d_i <= beta - 1, e_min <= e <= e_max }. $]

  量 $u = 1/2 beta^(1-t)$ 称为 $cal(F)$ 的*相对精度*。

  $cal(F)$ 的范围是集合 $cal(G) := {x in RR divides beta^(e_min - 1) <= abs(x) <= beta^(e_max) (1 - beta^(-1))}$。注意 $cal(F) subset cal(G)$。考虑舍入函数 $op("fl") : RR -> cal(F)$、$x |-> argmin_(y in cal(F)) abs(x - y)$。可以证明，每个 $x in cal(G)$ 对某个满足 $abs(delta) <= u$ 的 $delta$ 有 $op("fl")(x) = x(1 + delta) in cal(F)$。这是关键性质。它告诉我们，$cal(G)$ 中每个数都可以由 $cal(F)$ 中一个数按相对精度 $u$ 逼近。也就是说，下述不等式成立：

  #eqn("9.1")[$ op("RelError")(x, op("fl")(x)) = norm(delta) <= u quad "对所有" x in cal(G). $]

  许多硬件浮点单元使用 IEEE 754 标准。这是一个具有下述规格的系统 $cal(F)$：

  #align(center)[
    #table(columns: 5, align: center, inset: 4pt,
      stroke: (x, y) => if y == 0 { (top: 0.8pt, bottom: 0.5pt) } else if y == 4 { (bottom: 0.8pt) } else { none },
      text(size: 8.6pt)[类型], text(size: 8.6pt)[$beta$], text(size: 8.6pt)[$t$], text(size: 8.6pt)[$e_min$], text(size: 8.6pt)[$e_max$], text(size: 8.6pt)[$u$],
      text(size: 8.6pt)[半精度（16 位）], text(size: 8.6pt)[$2$], text(size: 8.6pt)[$11$], text(size: 8.6pt)[$-14$],
      text(size: 8.6pt)[$16 = 2^4$], text(size: 8.6pt)[$approx 5 times 10^(-4)$],
      text(size: 8.6pt)[单精度（32 位）], text(size: 8.6pt)[$2$], text(size: 8.6pt)[$24$], text(size: 8.6pt)[$-125$],
      text(size: 8.6pt)[$128 = 2^7$], text(size: 8.6pt)[$approx 6 times 10^(-8)$],
      text(size: 8.6pt)[双精度（64 位）], text(size: 8.6pt)[$2$], text(size: 8.6pt)[$53$], text(size: 8.6pt)[$-1021$],
      text(size: 8.6pt)[$1024 = 2^(10)$], text(size: 8.6pt)[$approx 10^(-16)$],
    )
  ]

  它被设计成使算术运算 $compose in {+, -, times, div, dot}$ 满足性质：对某个 $abs(delta) <= u$ 有 $op("fl")(x compose y) = (x compose y)(1 + delta)$。例如，表中第三行指定的 64 位浮点数系统可以在其范围内以最大约 $u approx 10^(-16)$ 的相对误差逼近任意实数。

  在离题讨论数值计算的实践方面之后，现在回到数学理论。下一定理也归功于 Rice [152]。在他的文章中，$M$ 与 $N$ 是任意 Riemann 流形。这里我们特化到代数设置：$M$ 与 $N$ 各自是欧几里得空间中的子流形，由多项式方程与不等式的有限布尔组合描述。

#thm("9.6")[
  固定可微函数 $phi : M -> N$。该计算问题在输入 $p in M$ 处的条件数是导数在 $p$ 处切空间单位球面上的最大范数；即

  #dmath[$ kappa [phi] (p) = max_(t in T_p M : norm(t) = 1) norm(D_p phi (t)). $]
]

把该式乘以 $norm(p)\/norm(phi (p))$ 即得相对条件数 $kappa_"REL" [phi] (p)$。

用 Rice 公式计算条件数的关键一步是找到 Jacobian $D_p phi$ 的表达式。对我们关心的问题，这一步使用隐式微分或几何论证。

#ex("9.7", title: [一元多项式的根])[
  沿用 [35, 第 14.1.1 节]，我们研究求一个变量 $z$ 中 $d$ 次多项式 $f$ 的一个实根的计算问题。写作

  #dmath[$ f(z) = f_0 + f_1 z + f_2 z^2 + ··· + f_d z^d. $]

  系数向量 $f = (f_0, f_1, ..., f_d)$ 现在充当输入 $p$，输出是满足 $f(a) = 0$ 的特定实数 $a$。函数 $f |-> a(f)$ 在系数空间 $RR^(d+1)$ 的小开子集 $U$ 上良定义。集合 $U$ 必须足够小，使得 $U$ 中每个多项式都能识别出一个根。

  为求求根函数 $f |-> a(f)$ 的导数 $D_f a$，假设系数是参数 $t$ 的可微函数 $f_i (t)$，并令 $dot(f)_i = f'_i (0)$、$dot(f) = sum_(i=0)^d dot(f)_i z^i$。通过对恒等式 $f(a(f)) = 0$ 关于 $t$ 求导，得到所需导数的下述公式：

  #eqn("9.2")[$ D_f a = - dot(f)(a)/(f'(a)). $]

  现在把 $a$ 视为固定多项式 $f(z)$ 的一个固定根。定理 9.6 蕴涵条件数 $kappa [a] (f)$ 等于 $abs(f'(a))^(-1)$ 乘以 $abs(dot(f)(a))$ 的最大值，其中 $dot(f)$ 遍历单位 $d$-球面上的所有点 $(dot(f)_0, dot(f)_1, ..., dot(f)_d)$。Cauchy–Schwarz 不等式蕴涵该最大值等于 $abs(dot(f)(a)) = sqrt(sum_(i=0)^d a^(2i))$，因此得到所需条件数的下述公式：

  #eqn("9.3")[$ kappa [a] (f) = (sqrt(sum_(i=0)^d a^(2i)))/(abs(f'(a))). $]

  当 $a$ 是 $f$ 的二重零点时，该量为 $+infinity$。离二重零点越远，条件数越小。一元求根问题的相对条件数等于

  #dmath[$ kappa_"REL" [a] (f) = (sqrt(sum_(i=0)^d f_i^2) sqrt(sum_(i=0)^d a^(2i)))/(abs(a) abs(f'(a))). $]

  这个公式不仅涉及多项式 $f(z)$，也涉及我们想求的零点 $a$。这是因为 $a(f)$ 是在零点 $a$ 附近局部定义的局部映射；见 [93]。 ⋄
]

#ex("9.8", title: [ED 极小化问题的条件数])[
  从条件数的观点重新审视光滑代数簇 $X subset RR^n$ 的 ED 极小化问题 (2.1)。回忆第 7 章中中轴 $op("Med")(X)$ 的定义。中轴外的每个点在 $X$ 上有唯一最近点。把它表述为计算问题，输入空间为 $M = RR^n \\ op("Med")(X)$，输出空间为 $N = X$。这里 $phi : (RR^n \\ op("Med")(X)) -> X$ 是最近点函数 $phi (u) = argmin_(x in X) norm(x - u)$。可以应用定理 9.6 计算关联的条件数 $kappa [phi] (u)$。这在 [32] 中详细完成。假设 $x = phi (u)$。我们有

  #dmath[$ kappa [phi] (u) = max_(t in T_x X : norm(t) = 1) norm((I_m - lambda · L_v)^(-1) t), $]

  其中 $lambda = norm(u - x)$ 是从 $u$ 到 $X$ 的距离，$v = lambda^(-1)(u - x)$ 是 $x$ 处指向 $u$ 的法向量，$L_v$ 是 $X$ 在 $x$ 处沿法方向 $v$ 的 Weingarten 映射 (6.10)。 ⋄
]

== 矩阵求逆与 Eckart–Young

本节研究矩阵求逆的条件数。这将把我们带回 Eckart–Young 定理，这里给出其证明。先回顾实 $m times n$ 矩阵空间上的一些范数。欧几里得范数（或 Frobenius 范数）为

#dmath[$ norm(A) = sqrt(sum_(i, j) a_(i j)^2) = sqrt(op("trace")(A A^top)) quad "对" A in RR^(m times n). $]

相反，在定理 9.6 中我们使用了谱范数或算子范数，它由

#dmath[$ norm(A)_op := max_(norm(x) = 1) norm(A x) $]

给出。我们已在 8.4 节遇到谱范数。那里引入它为 $A$ 的最大奇异值。为看出这是等价定义，先观察到若 $U$ 与 $V$ 是正交矩阵，则 $norm(U^top A V)_op = norm(A)_op$。换言之，谱范数正交不变。假设 $m >= n$。设 $A = U D V^top$ 是 $A$ 的奇异值分解，其中 $U in RR^(m times m)$ 与 $V in RR^(n times n)$ 是正交矩阵，$D$ 是主对角线上奇异值为 $sigma_1 >= ··· >= sigma_n >= 0$ 的 $m times n$ 对角矩阵。正交不变性蕴涵 $norm(A)_op = norm(D)_op = sigma_1$。类似地，Frobenius 范数正交不变，因此满足 $norm(A) = norm(D) = (sigma_1^2 + ··· + sigma_n^2)^(1\/2)$。此外，当 $n = m$ 且 $A$ 可逆时，有 $A^(-1) = V D^(-1) U^top$，因此

#dmath[$ norm(A^(-1))_op = sigma_n^(-1). $]

现在关注方阵情形（$m = n$）。矩阵求逆是映射

#dmath[$ op("inv") : cal(D) -> cal(D), quad A |-> A^(-1), $]

其中 $cal(D) = {A in RR^(n times n) divides det(A) != 0}$。我们将证明矩阵求逆条件数的下述刻画。对任意 $A in cal(D)$，最小奇异值 $sigma_n$ 是正实数。

#thm("9.9")[
  矩阵求逆在 $A in cal(D)$ 处的条件数为

  #dmath[$ kappa [op("inv")](A) = norm(A^(-1))_op^2 = sigma_n^(-2). $]
]

在证明该定理之前，先把它与注记 9.5 联系起来。在数值分析中，度量相对误差的流行选择是使用谱范数。此时由定理 9.9，相对条件数可表达为 $A$ 的最大与最小奇异值之比：

#eqn("9.4")[$ kappa_"REL" [op("inv")](A) = kappa [op("inv")](A) · (norm(A)_op)/(norm(A^(-1))_op) = sigma_1/sigma_n. $]

这个比值是 *Turing 条件数*，可追溯到 Turing 的工作 [174]。(9.4) 对行列式簇 Voronoi 胞腔的意义已在 8.4 节讨论。

#proof[
  设 $adj(A)$ 表示 $A$ 的伴随矩阵。由于

  #dmath[$ op("inv")(A) = A^(-1) = 1/(det(A)) · adj(A), $]

  映射 $op("inv")$ 是开集 $cal(D)$ 上的多项式函数。特别地，$op("inv")$ 在 $cal(D)$ 上可微。由定理 9.6，条件数为 $kappa [op("inv")](A) = norm(D_A op("inv"))_op$。计算 $op("inv")$ 的导数。对 $A B = I_n$ 求导，有 $dot(A) B + A dot(B) = 0$。由于 $B = A^(-1)$，得出 $dot(B) = -A^(-1) dot(A) A^(-1)$。对切向量 $dot(A) = R in RR^(n times n)$，因此有 $D_A op("inv")(R) = A^(-1) R A^(-1)$。设 $A = U D V^top$ 是 $A$ 的奇异值分解。则 $A^(-1) = V D^(-1) U^top$。由欧几里得范数的正交不变性，得到

  #dmath[$ max_(norm(R) = 1) norm(A^(-1) R A^(-1))^2 = max_(norm(R) = 1) norm(D^(-1) R D^(-1))^2 = max_(sum_(i, j) r_(i, j)^2 = 1) sum_(i, j) r_(i, j)^2/(sigma_i^2 sigma_j^2). $]

  当 $r_(n,n) = 1$ 且所有其他 $r_(i,j)$ 为零时，最后一项取最大值。我们得出 $kappa [op("inv")](A) = max_(norm(R)=1) norm(D_A op("inv")(R)) = sigma_n^-2 = norm(A^(-1))_op^2$。 
]

#ex("9.10")[
  回顾例 9.1。矩阵为 $A = mat(1, 1; -1, 1)$ 与 $B = mat(1, 1; 1, 1 + delta)$。具体地，令 $delta = 10^(-8)$。由于 $A^top A = 2 · I_2$，对所有 $x in RR^2$ 有 $norm(A^(-1) x) = 1/2 norm(x)$。由定理 9.9，$kappa [op("inv")](A) = norm(A^(-1))_op^2 = 1/4$。另一方面，有 $norm(B^(-1))_op >= norm(B^(-1) e_0) >= 10^8$，这蕴涵 $kappa [op("inv")](B) = norm(B^(-1))_op^2 >= 10^(16)$。这解释了例 9.1 中输出对输入误差的不同行为。 ⋄
]

Eckart–Young 定理（定理 2.9）给出定理 9.9 中 Turing 条件数 $kappa [op("inv")](A)$ 的度量解释。方阵 $A$ 的最小奇异值 $sigma_n$ 等于 $A$ 到奇异矩阵簇的欧几里得距离。该簇是由行列式定义的超曲面：

#dmath[$ Sigma := {A in RR^(n times n) divides det(A) = 0}. $]

Turing 条件数是 $A$ 到超曲面 $Sigma$ 距离平方的倒数：

#eqn("9.5")[$ kappa [op("inv")](A) = 1/(op("dist")(A, Sigma)^2) quad "且" quad kappa_"REL" [op("inv")](A) = (norm(A)_op)/(op("dist")(A, Sigma)). $]

#ex("9.11")[
  固定 $2 times 2$ 行列式 $Sigma = V(det) subset RR^(2 times 2)$，考虑满足 $kappa [op("inv")](A) = epsilon^(-1)$ 的矩阵 $A in RR^(2 times 2)$ 的集合。这是 $Sigma$ 在水平 $epsilon$ 的偏移超曲面。我们可以像例 7.14 那样计算它。下面计算由 $kappa_"REL" [op("inv")](A) = epsilon^(-1)$（$epsilon > 0$）定义的超曲面。为使 (9.5) 中公式更方便，把 $norm(A)_op$ 替换为 $norm(A)$。我们像 7.2 节那样计算 $op("dist")(A, Sigma) = epsilon · norm(A)$ 关于 $A$ 与 $epsilon$ 的多项式方程，但对 $B in Sigma$，把仿射球面 $norm(A - B) = epsilon$ 替换为齐次球面 $norm(A - B) = epsilon · norm(A)$。使用 Macaulay2 [73]：

  #raw(block: true, lang: "macaulay2", "R = QQ[a_0..a_3, b_0..b_3, eps];
f = b_0*b_3 - b_1*b_2;
nAsq = a_0^2 + a_1^2 + a_2^2 + a_3^2;
d = (a_0-b_0)^2+(a_1-b_1)^2+(a_2-b_2)^2+(a_3-b_3)^2-eps^2*nAsq;
J1 = {diff(b_0, f), diff(b_1, f), diff(b_2, f), diff(b_3, f)};
J2 = {diff(b_0, d), diff(b_1, d), diff(b_2, d), diff(b_3, d)};
J = matrix {J1, J2};
OC = ideal {f, minors(2, J), d};
O = eliminate({b_0, b_1, b_2, b_3}, OC);
g = sub((gens O)_0_0, QQ[a_0..a_3, b_0..b_3][eps])")

  该计算的结果是如下形式的多项式：

  #dmath[$ g(a, epsilon) = (a_0^2 + a_1^2 + a_2^2 + a_3^2)^2 · (g_0 (a) + g_1 (a) epsilon^2 + g_2 (a) epsilon^4 + g_3 (a) epsilon^6 + g_4 (a) epsilon^8). $]

  这个相对偏移多项式的系数为

  #dmath[$ g_4 (a) = (a_0^2 + a_1^2 + a_2^2 + a_3^2)^2, $]
  #dmath[$ g_3 (a) = -3(a_0^2 + a_1^2 + a_2^2 + a_3^2)^2, $]
  #dmath[$ g_2 (a) = 3a_0^4 + 6a_0^2 a_1^2 + 3a_1^4 + 6a_0^2 a_2^2 + 7a_1^2 a_2^2 + 3a_2^4 - 2a_0 a_1 a_2 a_3 + 7a_0^2 a_3^2 + 6a_1^2 a_3^2 + 6a_2^2 a_3^2 + 3a_3^4, $]
  #dmath[$ g_1 (a) = -(a_0^4 + 2a_0^2 a_1^2 + a_1^4 + 2a_0^2 a_2^2 + 4a_1^2 a_2^2 + a_2^4 - 4a_0 a_1 a_2 a_3 + 4a_0^2 a_3^2 + 2a_1^2 a_3^2 + 2a_2^2 a_3^2 + a_3^4), $]
  #dmath[$ g_0 (a) = (a_1 a_2 - a_0 a_3)^2. $]

  图 9.1 显示 $g(a, epsilon)$ 在水平 $epsilon = 0.5$ 及仿射片 $a_0 = 1$ 中的零点集。我们注意到，若 $op("dist")(A, Sigma) = epsilon · norm(A)$，则 $epsilon = sin alpha$，其中 $alpha$ 是直线 $RR · A$ 与某条满足 $B in Sigma$ 的直线 $RR · B$ 之间的最小夹角。此时 $epsilon^(-1)$ 也称为*锥条件数*（见 [35, 第 20、21 章]）。 ⋄
]

#fig("9.1", [图中显示行列式超曲面 $Sigma = {det(A) = 0} subset RR^(2 times 2)$（中间的红蓝曲面）以及由 $op("dist")(A, Sigma) = epsilon · norm(A)$（$epsilon = 0.5$）定义的超曲面（外侧两片绿黄曲面的并）。图绘制在 $A$ 的左上元素固定为一的仿射片中。], image("../figures/fig-9-1.svg", width: 56%))

在本节余下部分，我们给出 Eckart–Young 定理的证明。为此回到矩形矩阵，记 $X_r := {A in RR^(m times n) divides op("rank")(A) <= r}$ 为秩至多为 $r$ 的实矩阵簇。回忆 $op("Sing")(X_r) = X_(r-1)$。首先计算 $X_r$ 在光滑点处的法空间。引理 9.12 可视为例 2.22 的变体，但以更接地气的方式呈现。

#lem("9.12")[
  固定秩为 $r$ 的 $A in X_r$。假设 $A = R S^top$，其中 $R in RR^(m times r)$ 与 $S in RR^(n times r)$ 的秩为 $r$。$X_r$ 在 $A$ 处的法空间维数为 $(m-r)(n-r)$，它等于

  #dmath[$ N_A X_r = op("span"){ u v^top divides u^top R = 0 "且" S^top v = 0 }. $]
]

#proof[
  设 $R(t) in RR^(m times r)$ 与 $S(t) in RR^(n times r)$ 是光滑曲线，满足 $R(0) = R$、$S(0) = S$。则 $gamma(t) := R(t) S(t)^top$ 是满足 $gamma(0) = A$ 的光滑曲线。由微积分乘积法则，

  #eqn("9.6")[$ (partial)/(partial t) gamma(t) |_(t=0) = ( (partial)/(partial t) R(t) |_(t=0) ) S^top + R ( (partial)/(partial t) S(t) |_(t=0) )^top. $]

  令 $cal(V) := { R P^top divides P in RR^(n times r) }$，$cal(W) := { Q S^top divides Q in RR^(m times r) }$。式 (9.6) 表明 $X_r$ 在 $A$ 处的切空间是 $T_A X_r = cal(V) + cal(W)$。（给学生的旁注：$cal(V) inter cal(W)$ 是什么？）我们注意到 $cal(V)$ 由所有满足如下条件的矩阵 $L in RR^(m times n)$ 组成：对所有满足 $u^top R = 0$ 的 $u$ 以及任意 $x in RR^n$，有 $u^top L x = 0$。由于 $u^top L x = op("Trace")(L^top u x^top)$，这表明 $cal(V)$ 的法空间由形如 $u x^top$ 的矩阵张成。类似地，$cal(W)$ 的法空间由 $y v^top$ 张成，其中 $S^top v = 0$ 且 $y in RR^m$ 任意。因此，$T_A X_r = cal(V) + cal(W)$ 的法空间由所有上述 $u v^top$ 张成。 
]

#cor("9.13")[
  $dim X_r = n m - (m-r)(n-r) = r(m+n-r)$。
]

我们用引理 9.12 证明 Eckart–Young 定理。

#proof[
  设 $B in X_r$ 是秩为 $r$ 的矩阵。考虑奇异值分解 $B = U D V^top$。矩阵 $U in RR^(m times r)$ 与 $V in RR^(n times r)$ 具有标准正交列，$D = op("diag")(sigma_1, ..., sigma_r)$，其中 $sigma_1, ..., sigma_r > 0$（不一定有序）。为推导定理 2.9，我们证明一个类似定理 8.24 的断言：所有使 $B$ 成为关于 $A$ 的 ED 临界点的矩阵 $A in RR^(m times n)$ 的奇异值分解具有形式 $A = [U U'] mat(D', 0; 0, D'') [V V']^top$，其中 $D' = op("diag")(sigma_1, ..., sigma_r)$，$D'' = op("diag")(sigma_(r+1), ..., sigma_n)$。

  由正交不变性，可以假设 $B = mat(D', 0; 0, 0)$。设 $A in B + N_B X_r$ 是 $B$ 法空间中的矩阵。由引理 9.12，有 $A = B + sum_(i=r+1)^m sum_(j=r+1)^n a_(i j) e_i e_j^top$，其中系数 $a_(i j) in RR$，即

  #dmath[$ A = mat(D', 0; 0, A'), quad "其中" A' = (a_(i j)) in RR^((m-r) times (n-r)). $]

  现在设 $A' = U' D'' (V')^top$ 是 $A'$ 的奇异值分解。则

  #eqn("9.7")[$ A = [I_r U'] mat(D', 0; 0, D'') [I_r V']^top. $]

  这就是 $m times n$ 矩阵 $A$ 所需的奇异值分解。 
]

#rem("9.14")[
  我们对 Eckart–Young 定理的证明也适用于对称矩阵。它蕴涵：极小化到对称矩阵 $A$ 的距离的秩 $r$ 矩阵 $B$ 也是对称的。
]

== 条件数定理

式 (9.5) 表明矩阵求逆在输入 $A in RR^(n times n)$ 处的条件数是到奇异矩阵簇 $Sigma$ 距离平方的倒数。对数值分析学家而言，像 $Sigma$ 这样的集合的元素是计算问题的不适定输入。把条件数与到不适定输入的倒数距离联系起来的结论称为*条件数定理*。式 (9.5) 给出矩阵求逆的一个条件数定理。条件数定理在 [176] 中为矩阵特征值计算推导，在 [93] 中为多项式零点计算推导，如例 9.7。

条件数定理把度量代数几何与数值分析联系起来。它们把输入数据 $p$ 的数值困难度与 $p$ 到不适定输入轨迹的距离关联。Demmel 的论文 [55] 详细解释了这一点。方阵的行列式是判别式的一个特殊情形，$Sigma$ 通常是超曲面。下一节将精确说明这一点。本节证明求解多项式方程组的条件数定理。我们考虑齐次多项式及其在射影空间中的零点。这与例 9.7 不同，那里 $a$ 是仿射直线上的零点。虽然对代数几何学家来说这一区别似乎微不足道，但在我们的度量设置中它变得重要。也就是说，带欧几里得度量的仿射空间与带下述度量的射影空间是显著不同的度量空间。

固定实射影空间 $PP_RR^n$，记 $H_d$ 为 $x = (x_0, ..., x_n)$ 中 $d$ 次齐次多项式的向量空间。对 $m <= n$ 及 $bold(d) = (d_1, ..., d_m)$，缩写

#dmath[$ cal(H)_bold(d) := H_(d_1) times ··· times H_(d_m). $]

假设 $m = n$，设 $F in cal(H)_bold(d)$，$a in PP_RR^n$ 是 $F$ 的正则零点。由隐函数定理，存在局部定义解函数 $a : U -> V$，其中 $U subset cal(H)_bold(d)$ 是 $F$ 的邻域，$V subset PP_RR^n$ 是 $a$ 的邻域，使得 $F(a(F)) = 0$。目标给出解函数 $a$ 的条件数公式。

为此，首先需要引入多项式空间与零点空间上的度量。由于 $a$ 局部定义，可以把射影空间 $PP_RR^n$ 替换为 $n$-球面 $S^n subset RR^(n+1)$。后者携带从环境空间继承的自然度量。事实上，可以用球面上的 Riemann 度量在 $PP_RR^n$ 上定义度量，使其成为 Riemann 流形（该方法在 12.3 节对复射影空间展开）。这样，$PP_RR^n$ 变成弯曲的，而仿射空间是平坦的。

对 $H_d$，使用 *Bombieri–Weyl 度量*。令 $cal(A) := {alpha in NN^(n+1) divides alpha_0 + ··· + alpha_n = d}$。$H_d$ 中两个齐次多项式 $f = sum_(alpha in cal(A)) f_alpha x^alpha$ 与 $g = sum_(alpha in cal(A)) g_alpha x^alpha$ 之间的 Bombieri–Weyl 内积由公式

#eqn("9.8")[$ ⟨f, g⟩_"BW" := sum_(alpha in cal(A)) (alpha_0! ··· alpha_n!)/(d!) f_alpha · g_alpha $]

定义。对 $d = 1$，这就是 $RR^(n+1)$ 中通常的欧几里得内积。

(9.8) 中出现多项式系数的原因是 Bombieri–Weyl 内积正交不变：若 $U in O(n+1)$ 是正交矩阵，则

#dmath[$ ⟨f compose U, g compose U⟩_"BW" = ⟨f, g⟩_"BW". $]

Kostlan [110, 111] 证明 (9.8) 是 $H_d$ 上除缩放外唯一使单项式两两正交的正交不变内积。该内积延拓到 $cal(H)_bold(d)$：对元组 $F = (f_1, ..., f_m)$ 与 $G = (g_1, ..., g_m)$，定义

#dmath[$ ⟨F, G⟩_"BW" := ⟨f_1, g_1⟩_"BW" + ··· + ⟨f_m, g_m⟩_"BW". $]

Bombieri–Weyl 范数为 $norm(F)_"BW" := sqrt(⟨F, F⟩_"BW")$，相应距离为

#dmath[$ op("dist")_"BW" (F, G) := norm(F - G)_"BW" quad "对" F, G in cal(H)_bold(d). $]

#ex("9.15", title: [$n = 1, d = 2$])[
  考虑两个二次型 $f(x_0, x_1) = a x_0^2 + b x_0 x_1 + c x_1^2 = x^top A x$ 与 $g(x_0, x_1) = alpha x_0^2 + beta x_0 x_1 + gamma x_1^2 = x^top B x$，其中 $x = (x_0, x_1)^top$，对称矩阵

  #dmath[$ A = mat(a, b\/2; b\/2, c) quad "且" quad B = mat(alpha, beta\/2; beta\/2, gamma). $]

  两个二次型的内积是两个矩阵的迹内积：

  #dmath[$ ⟨f, g⟩_"BW" = (2! · 0!)/(2!) a alpha + (1! · 1!)/(2!) b beta + (2! · 0!)/(2!) c gamma = a alpha + 1/2 b beta + c gamma = op("Trace")(A^top B). $]

  类似公式对更多变量的二次型成立。因此，Bombieri–Weyl 内积把对称矩阵的迹内积推广到任意次数的齐次多项式。 ⋄
]

现在转向解函数 $a : U -> V$ 的条件数。零点 $a = a(F)$ 由 $S^n$ 中单位向量表示。如例 9.7，对等式 $F(a(F)) = 0$ 求导。这给出 $J_F (a) dot(a) + dot(F)(a) = 0$。这里 $J_F (a) = (partial f_i \/ partial x_j (a)) in RR^(n times (n+1))$ 是 $F$ 在 $a$ 处的 Jacobian 矩阵，$dot(a) in T_a S^n$。切空间 $T_a S^n$ 是投影矩阵 $P_a := I_(n+1) - a a^top$ 的像。注意 $det(P_a) = 1 - norm(a)^2 = 0$。当 $a$ 是 $F$ 的正则零点时，$J_F (a)$ 的秩为 $n$，我们得到

#dmath[$ dot(a) = (J_F (a)|_(T_a S^n))^(-1) dot(F)(a). $]

该公式是 (9.2) 的多变量版本。由定理 9.6，$a$ 的条件数为 $kappa [a](F) = max_(norm(dot(F))_"BW" = 1) norm((J_F (a)|_(T_a S^n))^(-1) dot(F)(a))$。利用 Bombieri–Weyl 度量的正交不变性计算该最大值。固定 $U in O(n+1)$ 使得 $a = U e_0$，其中 $e_0 = (1, 0, ..., 0) in S^n$。对所有 $dot(F) in cal(H)_bold(d)$ 有 $norm(dot(F))_"BW" = norm(dot(F) compose U)_"BW"$。这蕴涵 $kappa [a](F)$ 也可通过在所有满足 $norm(dot(F))_"BW" = 1$ 的 $dot(F) in cal(H)_bold(d)$ 上极大化 $norm((J_F (a)|_(T_a S^n))^(-1) dot(F)(e_0))$ 得到。写作 $dot(F)(x) = x_0^d · b + G(x)$，其中 $b in RR^n$，$G$ 只含 $x_0$ 的次数小于 $d$ 的幂。则 $dot(F)(e_0) = b$，所以 $norm(dot(F)(e_0)) = norm(b) = sqrt(1 - norm(G)_"BW"^2)$。

  这利用 $x_0^d · b$ 与 $G$ 对 Bombieri–Weyl 内积正交的事实。因此我们证明 ${dot(F)(a) divides norm(dot(F))_"BW" = 1}$ 是 $RR^(n+1)$ 中的单位球。于是，

  #eqn("9.9")[$ kappa [a](F) = norm((J_F (a)|_(T_a S^n))^(-1))_op. $]
]

#cor("9.16")[
  在 $PP^n$ 上求解 $n$ 个多项式方程的条件数等于

  #eqn("9.10")[$ kappa [a](F) = 1/(sigma_n (J_F (a) P_a)). $]
]

#proof[
  矩阵 $J_F (a) P_a$ 表示线性映射 $J_F (a)|_(T_a S^n)$。因此二者有相同奇异值。 
]

#ex("9.17", title: [再访一元多项式])[
  对 $n = 1$ 考察我们的公式。计算把二元型 $f(x_0, x_1)$ 映到其在 $S^1$ 中的一个零点 $a = (a_0, a_1)$。这是例 9.7 的射影版本。Jacobian 等于 $J_f (a) = [partial f \/ partial x_0 (a), partial f \/ partial x_1 (a)]$。式 (9.10) 给出与式 (9.3) 类似的下式：

  #dmath[$ kappa [a](F) = 1/(sqrt((partial f \/ partial x_0 (a))^2 + (partial f \/ partial x_1 (a))^2)). $]

  这里 $a$ 是圆周 $S^1$ 上的点，表示 $f$ 在 $PP^1$ 中的一个零点。 ⋄
]

现在回到一般情形 $m <= n$，即允许方程数少于未知数。

#prop("9.18")[
  对 $x in PP_RR^n$，记 $Sigma (x) := {F in cal(H)_bold(d) divides F(x) = 0 "且" op("rank") J_F (x) < m}$，并令 $D = op("diag")(d_1, ..., d_m)$。从 $F$ 到判别式 $Sigma (x)$ 的距离等于

  #dmath[$ op("dist")_"BW" (F, Sigma (x)) = sqrt(norm(F(x))^2 + sigma_m (D^(-1\/2) J_F (x) P_x)^2). $]

  因此，若 $a$ 是系统 $F$ 的零点，则 $op("dist")_"BW" (F, Sigma (a)) = sigma_m (D^(-1\/2) J_F (a) P_a)$。
]

#proof[
  令 $U in O(n+1)$ 满足 $x = U e_0$，并令 $F_0 := F compose U$。由正交不变性，$op("dist")_"BW"(F, Sigma (x)) = op("dist")_"BW"(F_0, Sigma (e_0))$。下面计算后者。写作

  #dmath[$ F_0 (x) = x_0^d · b + x_0^(d-1) · B (x_1, ..., x_n)^top + H(x), $]

  其中 $b in RR^m$，$B in RR^(m times n)$，$H$ 关于 $x_0$ 的次数至多为 $d-2$。注意 $b = F_0 (e_0) = F(x)$，且 $B = J_(F_0)(e_0) P_(e_0) = J_F (x) P_x U^top$。回忆 $G in Sigma (e_0)$ 当且仅当 $G(e_0) = 0$ 且 Jacobian $J_G (e_0)$ 的秩至多为 $m-1$。这意味着从 $Sigma (e_0)$ 到 $F_0$ 的距离在形如 $G_0 (x) = x_0^(d-1) · A(x_1, ..., x_n)^top in Sigma (e_0)$ 的多项式系统处取极小，其中 $A$ 是秩至多为 $m-1$ 的矩阵。我们有

  #dmath[$ norm(F_0 - G_0)_"BW"^2 = norm(b)^2 + norm(D^(-1\/2)(A - B))^2. $]

  Eckart–Young 定理蕴涵从 $D^(-1\/2) B$ 到秩至多为 $m-1$ 的矩阵簇的距离等于 $sigma_m (D^(-1\/2) B)$。由此推出到簇 $Sigma (x)$ 的距离所需公式：

  #dmath[$ op("dist")_"BW"(F, Sigma (x)) = sqrt(norm(b)^2 + sigma_m (D^(-1\/2) B)^2) = sqrt(norm(F(x))^2 + sigma_m (D^(-1\/2) J_F (x) P_x)^2). $]

  这里使用了奇异值在右乘正交矩阵 $U^top$ 下不变的事实。 
]

命题 9.18 可视为一个条件数定理。若 $m = n$ 且 $a$ 是 $F$ 的零点，则 (9.10) 中的条件数公式等于到 $Sigma (a)$ 的倒数距离，差一个对角矩阵 $D$ 的缩放因子。簇 $Sigma (a)$ 扮演判别式的角色，但它仍依赖于点 $a$。真正的判别式定义为

#eqn("9.11")[$ Sigma := {F in cal(H)_bold(d) divides "存在" x in PP_RR^n "使得" F(x) = 0 "且" op("rank") J_F (x) < m}. $]

它是局部判别式 $Sigma (a)$ 的并，其中 $a$ 遍历 $PP^n$。注意 $Sigma$ 是判别式，因为我们要求 $x$ 是实点。下一节把 $Sigma$ 替换为其 Zariski 闭包。这是允许 $x$ 为复点所得的簇。

下一定理给出从多项式系统 $F$ 到判别式 $Sigma$ 的距离公式。Raffalli [151] 对 $m = 1$ 的情形证明了它。Bürgisser 与 Cucker [35] 涵盖 $m = n$ 的情形。

#thm("9.19")[
  设 $m <= n$，$bold(d) = (d_1, ..., d_m)$ 是次数元组。设 $F in cal(H)_bold(d)$。则

  #dmath[$ op("dist")_"BW" (F, Sigma) = min_(x in S^n) sqrt(norm(F(x))^2 + sigma_m (D^(-1\/2) J_F (x) P_x)^2), $]

  其中如前，$D = op("diag")(d_1, ..., d_m)$，$P_x := I_(n+1) - x x^top$ 是到 $T_x S^n$ 的投影。
]

#proof[
  按定义，判别式等于 $Sigma = union_(x in S^n) Sigma (x)$。这蕴涵

  #dmath[$ op("dist")_"BW" (F, Sigma) = min_(x in S^n) op("dist")_"BW" (F, Sigma (x)). $]

  最小值可取到，因为 $S^n$ 紧。命题 9.18 即给出断言。 
]

#rem("9.20")[
  定理 9.19 可如下推广。固定 $1 <= k < m$。考虑从 $F in cal(H)_bold(d)$ 到满足如下条件的多项式系统 $G in cal(H)_bold(d)$ 的空间的距离：存在 $x in PP^n$ 使得 $G(x) = 0$ 且 $op("rank") J_G (x) < k$。该距离等于

  #dmath[$ min_(x in S^n) sqrt(norm(F(x))^2 + sum_(i=k)^m sigma_i (D^(-1\/2) J_F (x) P_x)^2), $]

  其中 $sigma_k (dot), ..., sigma_m (dot)$ 是 $m-k+1$ 个最小奇异值。这是因为由 Eckart–Young 定理，从矩阵 $A in RR^(m times n)$ 到最近秩至多为 $k-1$ 的矩阵的距离等于 $sqrt(sum_(i=k)^m sigma_i (A)^2)$。
]

#rem("9.21")[
  令 $m = 1$。只有一个多项式 $f in H_d$，定理 9.19 给出 $op("dist")_"BW" (f, Sigma) = min_(x in S^n) sqrt(f(x)^2 + 1/d norm(P_x nabla f(x))^2)$，其中列向量 $nabla f(x)$ 是多项式 $f$ 在 $x$ 处的梯度。由齐次函数的 Euler 公式，有 $x^top · nabla f(x) = d · f(x)$，因此 $P_x nabla f(x) = nabla f(x) - (d · f(x)) x$。我们得到

  #eqn("9.12")[$ op("dist")_"BW" (f, Sigma) = min_(x in S^n) sqrt(f(x)^2 + 1/d norm(nabla f(x) - (d · f(x)) x)^2). $]
]

#ex("9.22", title: [$m = 1, n = 2, d = 3$])[
  我们计算三元三次型的判别式 $Sigma$：

  #raw(block: true, lang: "macaulay2", "R = QQ[x,y,z,c0,c1,c2,c3,c4,c5,c6,c7,c8,c9];
c0*x^3+c1*y^3+c2*z^3+c3*x^2*y+c4*x^2*z+c5*x*y^2
      +c6*y^2*z+c7*x*z^2+c8*y*z^2+c9*x*y*z;
I = ideal(diff(x,oo),diff(y,oo),diff(z,oo), z-1);
disc = first first entries gens eliminate({x,y,z},I);
toString disc
degree disc, # terms disc")

  我们看到 $Sigma$ 由 10 个未知量中次数为 12、含有 2040 项的多项式给出。

  现在计算从 Fermat 三次曲线 $f(x) = x_0^3 + x_1^3 + x_2^3$ 到判别式 $Sigma$ 的距离。若使用 (9.12)，这很容易。我们有 $op("dist")_"BW" (f, Sigma) = min_(x in S^2) sqrt(h(x))$，其中 $h(x) = (x_0^3 + x_1^3 + x_2^3)^2 + 3 sum_(i=0)^2 (x_i^2 - (x_0^3 + x_1^3 + x_2^3) x_i)^2$。多项式函数 $h : S^2 -> RR$ 在点 $x_0 = 1/sqrt(3) (1, 1, 1)$ 处取极小，我们得出

  #dmath[$ op("dist")_"BW" (f, Sigma) = sqrt(h(x_0)) = 1/sqrt(3). $]

  由于 $Sigma$ 是 $H_3$ 中的锥，我们可以像例 9.11 那样计算 $f$ 与 $Sigma$ 中任意多项式之间的最小夹角（按 Bombieri–Weyl 度量）。由于 Fermat 三次曲线的范数为 $norm(f)_"BW" = sqrt(3)$，最小夹角为 $arcsin(1/3) approx 0.21635 · pi/2$。 ⋄
]

== 到判别式的距离

定理 9.19 把从多项式系统 $F$ 到其判别式 $Sigma$ 的距离表达为在单位球面 $S^n$ 上的优化问题的最优值。因此，我们在求解第 2 章中关于判别式的 ED 问题。本节从代数几何视角考察该问题。这利用定理 2.23 中的 ED 对偶性以及判别式是环面簇的射影对偶这一事实。

上一节考虑了稠密系统，其中多项式涉及固定次数的所有单项式。在该设置中，利用 Bombieri–Weyl 度量的正交不变性证明定理 9.19。然而在许多应用中，多项式系统不是稠密的而是稀疏的，并且不存在这样的不变度量。为处理这一点，现在在 $n$ 个变量的 $n$ 个稀疏 Laurent 多项式设置中工作。我们的方程不是齐次的。给定数据是有限支撑集 $cal(A)_1, cal(A)_2, ..., cal(A)_n subset ZZ^n$ 的汇集。

方程组取形式 $f_1 (x) = f_2 (x) = ··· = f_n (x) = 0$，其中

#eqn("9.13")[$ f_i (x) = sum_(a in cal(A)_i) c_(i, a) x^a quad "对" i = 1, 2, ..., n. $]

BKK 定理 [19] 告诉我们，$(CC^*)^n$ 中解的数目等于混合体积 $op("MV")(P_1, P_2, ..., P_n)$。这里 $P_i$ 是 $cal(A)_i$ 的凸包，系数 $c_(i, a)$ 假设为一般。因此 $f_i (x)$ 是具有 Newton 多胞形 $P_i$ 的多项式。BKK 定理已在例 3.31 中讨论。假设混合体积至少为 2。

系统 (9.13) 的判别式是在我们的方程于 $(CC^*)^n$ 中有重根时为零的不可约多项式 $Delta (c)$。这里 $c = (c_(i, a))$ 表示所有系数的向量。判别式 $Delta$ 除缩放外唯一。关于 $Delta$ 的许多细节（包括更精确的定义）参见 [42]。这里的目标是求解判别式超曲面

#eqn("9.14")[$ Sigma = { c in RR^N divides Delta (c) = 0 } $]

的欧几里得距离问题。

#rem("9.23")[
  实判别式等于判别式 $Sigma$ 中的实轨迹。这意味着（对稠密情形）在 (9.11) 中定义的实超曲面与上述定义一致。事实上，设 $c$ 是超曲面 $Sigma$ 中一般实点。则相应的多项式系统 $F = (f_1, ..., f_n)$ 有一个复二重零点 $x$。该二重零点 $x$ 唯一。由于 $F$ 具有实系数，$x$ 在复共轭下不变。因此 $x$ 具有实坐标，而 $c$ 也在集合 (9.11) 中。事实上，有一个用 $c$ 的有理运算表达 $x$ 的公式。见 (9.15) 与 [71, 第 12.1.B 节式 (1.28)]。
]

从现在起在域 $CC$ 上工作，并把判别式 $Sigma$ 视为复射影超曲面，由具有整数系数的不可约齐次多项式定义。这与 [71] 以及我们前面的章节一致。

#ex("9.24")[
  考虑 $n = 1$、$cal(A) = {0, 2, 5, 6}$ 的情形。多项式 $f(x) = c_1 + c_2 x^2 + c_3 x^5 + c_4 x^6$ 的判别式等于

  #dmath[$
    Delta &= 46656 c_1^4 c_4^5 + 32400 c_1^3 c_2 c_3^2 c_4^3 - 3125 c_1^3 c_3^6 \
    &quad + 13824 c_1^2 c_2^3 c_4^4 - 1500 c_1^2 c_2^2 c_3^4 c_4 + 192 c_1 c_2^4 c_3^2 c_4^2 \
    &quad + 1024 c_2^6 c_4^3 - 108 c_2^5 c_3^4.
  $]

  这定义 $PP^3$ 中次数为 9 的曲面 $Sigma$。对任意点 $c in Sigma$，通过计算判别式的梯度求出 $f$ 的二重根 $x$。这给出

  #eqn("9.15")[$ ( (partial Delta)/(partial c_1) : (partial Delta)/(partial c_2) : (partial Delta)/(partial c_3) : (partial Delta)/(partial c_4) )(c) = (1 : x^2 : x^5 : x^6). $]

  该恒等式由判别式与环面簇的对偶性推出。特别地，若 $c$ 是实向量，则 $x$ 是实数。 ⋄
]

给定任意稀疏系统 $F$，我们求其系数向量 $u$ 到判别式 $Sigma$ 的距离。将使用定理 2.23 中 ED 问题的表述。令 $X$ 是与元组 $(cal(A)_1, cal(A)_2, ..., cal(A)_n)$ 自然关联的环面簇。则对偶簇 $X^∨$ 正是判别式超曲面 $Sigma$。这一观察称为 *Cayley 技巧*；阐述见 [71] 与 [42, 第 2 节]。

用 $x$ 表示 $X$ 中点，$c$ 表示 $Sigma$ 中点。余法簇 $N_X$ 由满足超平面 $c$ 在点 $x$ 处切于 $X$ 的点对 $(x, c)$ 组成。等价地，$c$ 是在 $x$ 处奇异的簇所对应的多项式系统。给定任意系统 $u$，我们的任务是求解方程 $x + c = u$，其中 $(x, c) = (x, u - x) in N_X$。从 $u$ 到 $Sigma$ 的所需距离是这些方程所有解上 $norm(x)$ 的最小值。用符号表示，

#eqn("9.16")[$ op("dist")(u, Sigma) = min_(c in Sigma) norm(u - c) = min_((x, u - x) in N_X) norm(x). $]

这里最小值取遍所有实点。当然，最小值依赖于我们选择的度量。上一节采用 Bombieri–Weyl 度量。

#ex("9.25", title: [$n = 1, d = 3$])[
  固定多项式 $u = u_0 + u_1 t + u_2 t^2 + u_3 t^3$，具有三个不同复根。系数 $u_0, u_1, u_2, u_3$ 是固定数。这里 $cal(A) = {0, 1, 2, 3}$，所以 $X = X_(cal(A))$ 是 $PP^3$ 中的扭转三次曲线。判别式 $X^∨ = Sigma$ 由

  #dmath[$ Delta = c_1^2 c_2^2 - 4 c_0 c_2^3 - 4 c_1^3 c_3 + 18 c_0 c_1 c_2 c_3 - 27 c_0^2 c_3^2 $]

  给出，如例 4.13 中计算。考虑下述问题：

  #block(width: 95%, par(first-line-indent: 0pt)[
    $minimize quad norm(u - c)^2 = (u_0 - c_0)^2 + (u_1 - c_1)^2 + (u_2 - c_2)^2 + (u_3 - c_3)^2 quad subject to quad c in Sigma.$
  ])

  余法簇 $N_X$ 是 $CC^8$ 中的 4 维仿射簇。其素理想等于

  #dmath[$
    ⟨x_1^2 - x_0 x_2, x_1 x_2 - x_0 x_3, x_2^2 - x_1 x_3, Delta, \
    &quad c_0 x_0 - c_2 x_2 - 2 c_3 x_3, c_1 x_1 + 2 c_2 x_2 + 3 c_3 x_3, \
    &quad 3 c_0 x_1 + 2 c_1 x_2 + c_2 x_3, c_1 x_0 + 2 c_2 x_1 + 3 c_3 x_2⟩.
  $]

  方程 $x + c = u$ 在 $N_X$ 中有 7 个复解，因为 $X$ 的 ED 度为 7。我们寻找使 $norm(x)^2$ 最小的解。一个数值例子：考虑多项式 $3t^3 - 26t^2 + 61t - 30$，它由向量 $u = (-30, 61, -26, 3)$ 表示。求解方程 $x + c = u$ 与 $(x, c) in N_X$。七个复解中有三个是实解。最优值为 $norm(x)^2 = 0.0251866$，在点

  #dmath[$ c = u - x = (-29.997, 61.011, -25.959, 3.153) $]

  处达到。

  在更大情形中，计算 $N_X$ 的理想不可行，但仍可用 $X$ 的单项式参数化求解 ED 问题。在例子中，问题为：

  #eqn("9.17")[$ "minimize" quad sum_(i=0)^3 (s t^i)^2 quad "over all critical points of" quad (s, t) |-> sum_(i=0)^3 (u_i - s t^i)^2. $]

  最优点为 $(s, t) = (-0.002824, 3.78442)$，最优值为 $0.0251866$。 ⋄
]

现在转向一般情形 $n > 1$。环面簇 $X$ 的维数为 $2n-1$，它与 $cal(A)_1, cal(A)_2, ..., cal(A)_n$ 的 *Cayley 构型*关联。为定义它，引入新变量 $y_1, y_2, ..., y_n$。把多项式系统 $F = (f_1, ..., f_n)$ 编码为单个多项式 $psi (x, y) = sum_(i=1)^n sum_(a in cal(A)_i) c_(i, a) y_i x^a$。环面簇 $X = X_(cal(A))$ 由所有单项式 $y_i x^a$ 参数化，其中 $i = 1, ..., n$，$a in cal(A)_i$。

考虑超曲面 $Omega := {(x, y) in (CC^*)^(2n) divides psi (x, y) = 0}$。判别式 $Sigma$ 是系数向量 $c = (c_(i, a))$ 空间中的超曲面，它由所有使 $Omega$ 有奇点的 $c$ 组成。因此环面簇 $X$ 与判别式 $Sigma$ 对偶。$X$ 与 $Sigma$ 的公共环境空间中的点 $u$ 与具有具体数值系数的多项式系统 (9.13) 等同。从这样的系统到判别式 $Sigma$ 的距离可按 (9.16) 所述计算。把讨论总结如下：

#thm("9.26")[
  从多项式系统 $u$ 到判别式 $Sigma$ 的欧几里得距离等于所有关于 $u$ 的距离临界点 $x$ 在环面簇 $X$ 中的最小范数 $norm(x)$。
]

再次强调，距离关键依赖于我们选择的范数。在定理 9.19 中是 Bombieri–Weyl 范数。$X$ 上关于 $u$ 的距离临界点最好用单项式参数化计算。对 $n = 1$，我们在 (9.17) 中看到了这一点。

#ex("9.27", title: [超行列式])[
  固定 $n = 2$，$cal(A)_1 = cal(A)_2 = {(0, 0), (0, 1), (1, 0), (1, 1)}$。Cayley 构型是 3-立方体，$X$ 是 $CC^8$ 中的 4 维仿射环面簇，即 Segre 簇 $PP^1 times PP^1 times PP^1 subset PP^7$ 上的锥。$CC^8$ 中的点 $c$ 对应于两个未知量中的一对双线性方程：

  #eqn("9.18")[$ c_(11) + c_(12) t_1 + c_(13) t_2 + c_(14) t_1 t_2 = c_(21) + c_(22) t_1 + c_(23) t_2 + c_(24) t_1 t_2 = 0. $]

  对一般 $c$，该多项式系统有 2 个解，当判别式 $Delta$ 为零时两个解重合。$(cal(A)_1, cal(A)_2)$ 的判别式是例 3.16 中计算的 $2 times 2 times 2$ 超行列式：

  #align(center)[
    #block(width: 96%, par(first-line-indent: 0pt, leading: 0.78em)[#set text(size: 8.6pt)
      $Delta = c_(11)^2 c_(24)^2 + c_(12)^2 c_(23)^2 + c_(13)^2 c_(22)^2 + c_(14)^2 c_(21)^2 + 4 c_(11) c_(14) c_(22) c_(23) + 4 c_(12) c_(13) c_(21) c_(24) - 2 c_(11) c_(12) c_(23) c_(24) - 2 c_(11) c_(13) c_(22) c_(24) - 2 c_(11) c_(14) c_(21) c_(24) - 2 c_(12) c_(13) c_(22) c_(23) - 2 c_(12) c_(14) c_(21) c_(23) - 2 c_(13) c_(14) c_(21) c_(22).$
    ])
  ]

  给定任意形式为 (9.18) 的多项式系统 $u$，我们求它到 $RR^8$ 中超行列式超曲面 $Sigma = {Delta = 0}$ 的平方距离。这个数是下述问题的最优值：

  #block(width: 96%, par(first-line-indent: 0pt, leading: 0.78em)[
    $minimize quad sum_(i=1)^2 y_i^2 (1 + t_1^2 + t_2^2 + t_1^2 t_2^2) quad "over all critical points of"$ \
    $(y_1, y_2, t_1, t_2) |-> sum_(i=1)^2 (u_(i 1) - y_i)^2 + (u_(i 2) - y_i t_1)^2 + (u_(i 3) - y_i t_2)^2 + (u_(i 4) - y_i t_1 t_2)^2.$
  ])

  该目标函数在 $CC$ 上有 6 个临界点。由 [60, 例 8.2]，ED 度为 6。若把欧几里得范数替换为任意邻近的一般二次型，ED 度跳到 34。事实上，超行列式 $Delta$ 的一般 ED 度等于 34。这可通过把表 5.2 中标为 $k = 3$ 的列的极度相加看出。 ⋄
]
