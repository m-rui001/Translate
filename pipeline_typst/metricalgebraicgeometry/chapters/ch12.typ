// 第 12 章 张量
#import "../style.typ": *
#import "../figures.typ": *

= 张量

张量是矩阵的推广。它们可以视为更高维的表格。一个 $2 times 2$ 矩阵是一个包含四个数的表格，数沿两个方向排列，每个方向维数为 2。类似地，一个 $2 times 2 times 2$ 张量是一个包含八个数的表格，沿三个方向排列，每个方向维数为 2。

#fig("12.1", [$2 times 2$ 矩阵 $A$ 与 $2 times 2 times 2$ 张量 $B$。], fig-12-1())

本章从度量代数几何视角介绍张量。介绍张量秩概念，以及 Segre 簇与 Veronese 簇。它们来自有界秩张量。然后转向张量的谱理论，并说明特征向量与奇异向量自然出现在欧几里得距离问题研究中。最后一节研究复射影空间中的体积，并确定 Segre 簇与 Veronese 簇的这些体积。

== 张量及其秩

对正整数 $n_1, ..., n_d$，实 $n_1 times ··· times n_d$ 张量构成的向量空间记为

#dmath[$ RR^(n_1 times ··· times n_d) := { A = (a_(i_1, ..., i_d))_(1 <= i_1 <= n_1, ..., 1 <= i_d <= n_d) divides a_(i_1, ..., i_d) in RR }. $]

文献中，向量空间 $RR^(n_1 times ··· times n_d)$ 中的元素也称为超矩阵或笛卡尔张量，因为我们把张量定义为多维数组依赖于一组基。向量空间 $RR^(n_1 times ··· times n_d)$ 的维数为 $n_1 ··· n_d$。也考虑复张量空间 $CC^(n_1 times ··· times n_d)$。数 $d$ 称为张量的*阶*。一阶张量是向量，二阶张量是矩阵。

三阶张量的常见记号是把它写成一矩阵元组。

#ex("12.1")[
  图 12.1 中的张量 $B = (b_(i j k))_(1 <= i, j, k <= 2)$ 可以写成

  #dmath[$ B = (mat(1, 2; 3, 4), mat(5, 6; 7, 8)) in RR^(2 times 2 times 2). $]

  左矩阵包含元素 $b_(i j 1)$，右矩阵包含 $b_(i j 2)$。 ⋄
]

两个张量 $A = (a_(i_1, ..., i_d))$ 与 $B = (b_(i_1, ..., i_d))$ 的欧几里得内积定义为

#dmath[$ ⟨A, B⟩ := sum_(i_1=1)^(n_1) ··· sum_(i_d=1)^(n_d) a_(i_1, ..., i_d) · b_(i_1, ..., i_d). $]

由此得到的 $RR^(n_1 times ··· times n_d)$ 上的范数由熟悉公式 $norm(A) = sqrt(⟨A, A⟩)$ 给出。

创建张量的一种方式是对 $d$ 个向量 $v_i in RR^(n_i)$（$1 <= i <= d$）取外积。该张量由不同向量元素之间所有 $n_1 n_2 ··· n_d$ 个可能乘积定义：

#eqn("12.1")[$ v_1 ⊗ ··· ⊗ v_d := ((v_1)_(i_1) ··· (v_d)_(i_d))_(1 <= i_1 <= n_1, ..., 1 <= i_d <= n_d). $]

标准基向量 $e_(i_j) in RR^(n_j)$ 的外积给出 $RR^(n_1 times ··· times n_d)$ 的标准基。特别地，有 $(a_(i_1, ..., i_d)) = sum_(i_1=1)^(n_1) ··· sum_(i_d=1)^(n_d) a_(i_1, ..., i_d) e_(i_1) ⊗ ··· ⊗ e_(i_d)$。

若 $n := n_1 = ··· = n_d$ 全都相等，则把张量空间写作 $(RR^n)^(⊗ d) := RR^(n times ··· times n)$。每个置换 $pi in frak(S)_d$ 通过置换因子作用于 $(RR^n)^(⊗ d)$ 中的外积：$pi(v_1 ⊗ ··· ⊗ v_d) = v_(pi(1)) ⊗ ··· ⊗ v_(pi(d))$。通过线性延拓，这给出对称群 $frak(S)_d$ 在 $(RR^n)^(⊗ d)$ 上的作用。对 $d = 2$，这就是矩阵的转置。

#defn("12.2")[
  若对所有 $pi in frak(S)_d$ 有 $pi(A) = A$，则称张量 $A in (RR^n)^(⊗ d)$ 是*对称的*。对对称张量构成的向量空间使用下述记号：

  #dmath[$ S^d (RR^n) := { A in (RR^n)^(⊗ d) divides A "是对称的" }. $]
]

作为对称张量是一个线性条件。因此，对称张量空间 $S^d (RR^n)$ 是 $(RR^n)^(⊗ d)$ 的线性子空间。对 $v in RR^n$，把 $d$ 重外积写作

#dmath[$ v^(⊗ d) := v ⊗ ··· ⊗ v in S^d (RR^n). $]

每个对称张量 $A in S^d (RR^n)$ 确定一个 $d$ 次齐次多项式：

#eqn("12.2")[$ F_A (x) := sum_(i_1=1)^n sum_(i_2=1)^n ··· sum_(i_d=1)^n a_(i_1, i_2, ..., i_d) x_(i_1) x_(i_2) ··· x_(i_d). $]

这是 $n$ 个变量 $x_1, ..., x_n$ 中的多项式。映射 $A |-> F_A$ 是 $S^d (RR^n)$ 与 $n$ 个变量中 $d$ 次齐次多项式向量空间之间的同构。它们的公共维数为 $binom(n+d-1, d)$。可以把 (12.2) 中的多项式写作

#dmath[$ F_A (x) = ⟨A, x^(⊗ d)⟩. $]

对 $A in S^d (RR^n)$，有 $norm(A) = norm(F_A)_"BW"$。这是 Bombieri–Weyl 度量（第 9 章）。

#ex("12.3")[
  三阶对称张量与齐次三次型一一对应。例如，对称 $2 times 2 times 2$ 张量对应二元三次型：对

  #dmath[$ A = (mat(1, -1; -1, 0), mat(-1, 0; 0, 2)) in S^3 (RR^2), $]

  有 $F_A (x) = x_1^3 - 3 x_1^2 x_2 + 2 x_2^3$。这推广了对称矩阵与二次型之间熟悉的双射。 ⋄
]

给定矩阵元组 $(M_1, ..., M_d) in RR^(k_1 times n_1) times ··· times RR^(k_d times n_d)$，通过让每个矩阵作用于一侧来定义*多重线性乘法*。对外积，有

#dmath[$ (M_1, ..., M_d).(v_1 ⊗ ··· ⊗ v_d) := (M_1 v_1) ⊗ ··· ⊗ (M_d v_d). $]

该作用通过线性性延拓到整个 $RR^(n_1 times ··· times n_d)$。对 $k_1 = n_1, ..., k_d = n_d$，这诱导 $op("GL")(n_1) times ··· times op("GL")(n_d)$ 到 $RR^(n_1 times ··· times n_d)$ 的一般线性群的表示。若 $d = 2$，则 $(M_1, M_2).A = M_1 A M_2^top$。因此，多重线性乘法是矩阵同时左右乘的推广。

本章的一个中心主题是*秩一张量*。若张量 $A$ 具有形式 (12.1)，则称其秩为一。对 $d = 2$，这给出秩一的 $n_1 times n_2$ 矩阵。秩一张量之间的内积为

#eqn("12.3")[$ ⟨v_1 ⊗ ··· ⊗ v_d, w_1 ⊗ ··· ⊗ w_d⟩ = ⟨v_1, w_1⟩ ··· ⟨v_d, w_d⟩. $]

#defn("12.4")[
  （实）*Segre 簇* $cal(S)_(n_1, ..., n_d)$ 由所有秩一的 $n_1 times ··· times n_d$ 张量组成，即

  #dmath[$ cal(S)_(n_1, ..., n_d) := { v_1 ⊗ ··· ⊗ v_d divides v_i in RR^(n_i), 1 <= i <= d }. $]
]

当 $n_1, ..., n_d$ 从上下文清楚时，简写为 $cal(S)$。看出 $cal(S)$ 是代数簇的最直接方法如下。总可以把张量 $A in RR^(n_1 times ··· times n_d)$ 展平成 $d$ 个矩阵 $F_1, ..., F_d$，其中 $F_i in RR^(n_i times (product_(j != i) n_j))$。则 $A in cal(S)$ 当且仅当对 $1 <= i <= d$，$F_i$ 的列空间维数至多为一。这等价于说 $F_i$ 的秩均至多为一；即它们的 $2 times 2$ 子式都为零。Segre 簇的维数为 $dim cal(S) = n_1 + ··· + n_d + 1 - d$。

对称张量的 Segre 簇类似物是 Veronese 簇。

#defn("12.5")[
  *Veronese 簇*是秩一对称张量构成的簇：

  #dmath[$ cal(V) := cal(V)_(n,d) := { v^(⊗ d) divides v in RR^n }. $]
]

它是 Segre 簇 $cal(S)$ 与一个线性子空间的交。因此，$cal(V)$ 是代数簇。注意 $dim cal(V) = n$。

#ex("12.6")[
  设 $v = (x, y) in RR^2$。则 $v^(⊗ 3)$ 包含所有三次单项式：

  #dmath[$ v^(⊗ 3) = (x^3, x^2 y, x^2 y, x y^2, x^2 y, x y^2, x y^2, y^3). $]

  这里 Veronese 簇 $cal(V)$ 是曲面，即扭转三次曲线上的锥。一般地，$v^(⊗ d)$ 的不同元素是向量 $v$ 的元素的所有 $d$ 次单项式。Veronese 簇 $cal(V)$ 由这些单项式参数化。 ⋄
]

Segre 簇诱导张量 $A in RR^(n_1 times ··· times n_d)$ 的*秩*概念。即定义

#dmath[$ op("rank")(A) := min { r >= 0 divides "存在" A_1, ..., A_r in cal(S) "使得" A = A_1 + ··· + A_r }. $]

对矩阵（$d = 2$），这就是通常的矩阵秩。把秩至多为 $r$ 的张量记为

#dmath[$ cal(R)_r := cal(R)_(r, n_1, ..., n_d) := { A in RR^(n_1 times ··· times n_d) divides op("rank")(A) <= r }. $]

三阶秩 $r$ 张量可以如下可视化：$A = A_1 + ··· + A_r$ 为若干秩一张量之和。

在矩阵情形，集合 $cal(R)_r$ 是簇：它是矩阵所有 $(r+1) times (r+1)$ 子式的公共零点集。然而对 $d >= 3$ 且 $r >= 2$，$cal(R)_r$ 不再是簇。这由 de Silva 与 Lim [53] 的如下结果推出。

#prop("12.7")[
  秩至多为二的张量集合 $cal(R)_2$ 在欧几里得拓扑中一般不是闭的。
]

#proof[
  固定 $d = 3$、$n_1 = n_2 = n_3 = 2$。考虑 $RR^2$ 中线性无关的对 ${x_1, x_2}$、${y_1, y_2}$ 与 ${z_1, z_2}$。对任意 $epsilon > 0$，如下定义秩二张量 $A_epsilon in cal(R)_2$：

  #eqn("12.4")[$ A_epsilon := epsilon^(-1) (x_1 + epsilon x_2) ⊗ (y_1 + epsilon y_2) ⊗ (z_1 + epsilon z_2) - epsilon^(-1) x_1 ⊗ y_1 ⊗ z_1. $]

  极限张量等于 $A := lim_(epsilon -> 0) A_epsilon = x_1 ⊗ y_1 ⊗ z_2 + x_1 ⊗ y_2 ⊗ z_1 + x_2 ⊗ y_1 ⊗ z_1$。断言 $A$ 的秩为三。对 $h in RR^2$，对 $A$ 应用多重线性乘法 $X := (I_2, I_2, h^top)$。这给出 $2 times 2$ 矩阵

  #eqn("12.5")[$ X.A = ⟨h, z_2⟩ · x_1 ⊗ y_1 + ⟨h, z_1⟩ · x_1 ⊗ y_2 + ⟨h, z_1⟩ · x_2 ⊗ y_1. $]

  选择使 $⟨h, z_1⟩ != 0$ 的 $h$，得到秩二矩阵，因此 $A$ 的秩至少为二。现在假设 $A = u_1 ⊗ v_1 ⊗ w_1 + u_2 ⊗ v_2 ⊗ w_2$ 的秩为二。三对向量中至少有两对线性无关。假设对 $(u_1, u_2)$ 与 $(v_1, v_2)$ 线性无关。则

  #eqn("12.6")[$ X.A = ⟨h, w_1⟩ · u_1 ⊗ v_1 + ⟨h, w_2⟩ · u_2 ⊗ v_2. $]

  现在选取非零 $h$ 使得 $⟨h, z_1⟩ = 0$。由 (12.5)，矩阵 $X.A$ 的秩为一，因此由 (12.6)，$⟨h, w_1⟩ = 0$ 或 $⟨h, w_2⟩ = 0$。可假设 $⟨h, w_1⟩ = 0$。这意味着 $w_1$ 是 $z_1$ 的倍数，因为二者都垂直于 $h$。区分两种情形。第一，若对 $(w_1, w_2)$ 线性无关，则存在另一个 $h'$ 使得 $⟨h', w_1⟩ != 0$ 但 $⟨h', w_2⟩ = 0$。于是 $⟨h', z_1⟩ != 0$，所以由 (12.5) $X.A$ 的秩为二，而由 (12.6) 其秩为一，矛盾。第二，若 $w_1, w_2$ 与 $z_1$ 互为倍数，则张量 $A$ 具有形式 $A = (lambda_1 u_1 ⊗ v_1 + lambda_2 u_2 ⊗ v_2) ⊗ z_1$（即其“第三行空间”由 $z_1$ 张成）。这与 $A = x_1 ⊗ y_1 ⊗ z_2 + (x_1 ⊗ y_2 + x_2 ⊗ y_1) ⊗ z_1$ 矛盾。两种情形都导出矛盾，所以 $A$ 不能秩为二，必秩为三。最后，同一证明可推广到更大张量格式：只需把 $A$ 嵌入更大张量格式而保持相关秩性质。 
]

形如 $A = A_1 + ··· + A_r$（$A_i in cal(S)$）的张量 $A$ 的分解称为*秩 $r$ 分解*。在信号处理文献中，也称为规范多向分解。高阶张量的一个吸引人的性质是*可识别性*：许多张量分解实际上是唯一的（而秩至少为二的矩阵没有唯一分解）。下述结果即 [48, 定理 1.1] 与 [149, 引理 28]。

#thm("12.8")[
  设 $d >= 3$，$n_1 >= ··· >= n_d$，且 $product_(i=1)^d n_i <= 15000$，令

  #dmath[$ r_0 = (dim RR^(n_1 times ··· times n_d))/(dim cal(S)) = (n_1 ··· n_d)/(1 + sum_(i=1)^d (n_i - 1)). $]

  假设 $r < r_0$，且元组 $(n_1, ..., n_d, r)$ 不属于下述特殊情形：

  #align(center)[
    #table(columns: 2, align: center, inset: 4pt,
      stroke: (x, y) => if y == 0 { (top: 0.8pt, bottom: 0.5pt) } else if y == 6 { (bottom: 0.8pt) } else { none },
      text(size: 8.6pt)[$(n_1, ..., n_d)$], text(size: 8.6pt)[$r$],
      text(size: 8.6pt)[$(4, 4, 3)$], text(size: 8.6pt)[$5$],
      text(size: 8.6pt)[$(4, 4, 4)$], text(size: 8.6pt)[$6$],
      text(size: 8.6pt)[$(6, 6, 3)$], text(size: 8.6pt)[$8$],
      text(size: 8.6pt)[$(n, n, 2, 2)$], text(size: 8.6pt)[$2n - 1$],
      text(size: 8.6pt)[$(2, 2, 2, 2, 2)$], text(size: 8.6pt)[$5$],
      text(size: 8.6pt)[$n_1 > product_(i=2)^d n_i - sum_(i=2)^d (n_i - 1)$], text(size: 8.6pt)[$r >= product_(i=2)^d n_i - sum_(i=2)^d (n_i - 1)$],
    )
  ]

  则 $cal(R)_r$ 中一般张量具有唯一的秩 $r$ 分解。
]

#rem("12.9")[
  还有其他张量秩概念，它们给出替代分解。令 $bold(k) = (k_1, ..., k_d)$ 是满足 $1 <= k_i <= n_i$ 的整数向量。令 $A in RR^(n_1 times ··· times n_d)$，$F_1, ..., F_d$ 是 $A$ 的展平。若对所有 $1 <= j <= d$ 有 $op("rank")(F_j) <= k_j$，则称 $A$ 具有（至多）多重线性秩 $bold(k)$。张量 $A$ 的*块项分解*具有形式 $A = A_1 + ··· + A_r$，其中每个 $A_i$ 具有低多重线性秩 $bold(k)$。对三阶张量，块项分解可视为若干低秩块之和。秩分解是 $bold(k) = (1, ..., 1)$ 的特殊情形。在统计中，这对应独立性模型的混合。块项分解表示更复杂的离散概率分布混合。块项分解的可识别性研究少于秩分解。一些结果（主要对 $d = 3$ 情形）可在 [118] 及其参考文献中找到。 ⋄
]

== 特征向量与奇异向量

本节研究 Segre 簇与 Veronese 簇的欧几里得距离（ED）问题。从观察到它们都是多项式映射的像开始。映射为

#eqn("12.7")[$ psi : RR^(n_1) times ··· times RR^(n_d) -> cal(S), quad (v_1, ..., v_d) |-> v_1 ⊗ ··· ⊗ v_d, quad "以及" quad nu : RR^n -> cal(V), quad v |-> v^(⊗ d). $]

首先考虑 Segre 簇 $cal(S)$ 的 ED 问题。给定任意张量 $A in RR^(n_1 times ··· times n_d)$，我们求在欧几里得范数下最接近 $A$ 的秩一张量 $B$。因此必须求解优化问题

#eqn("12.8")[$ min_(B in cal(S)) norm(A - B) = min_(v_i in RR^(n_i)) norm(A - psi(v_1, ..., v_d)). $]

考虑 $d >= 3$ 阶张量 $A$ 的最佳秩 $r$ 逼近。这意味着计算 $min_(B in cal(R)_r) norm(A - B)$。对 $r = 1$，这正是 (12.8)，本节将给出其解。对 $r >= 2$，该问题可能不适定（即极小点不存在）。事实上，命题 12.7 蕴涵：对 $RR^(n_1 times ··· times n_d)$ 的一个满维开子集中的所有张量 $A$，该问题都不适定。这首先由 de Silva 与 Lim [53] 指出。矩阵情形不同，那里 Eckart–Young 定理（定理 2.9）给出计算极小点的显式算法。类似地，对 $r = 1$，Segre 映射 $psi$ 的像是闭的，因此问题 (12.8) 有解 $B in cal(S)$。目标是识别这个 $B$。

距离函数 $cal(S) -> RR$、$B |-> norm(A - B)$ 的临界值与下述函数的临界值一一对应：

#dmath[$ RR^(n_1) times ··· times RR^(n_d) -> cal(S), quad (v_1, ..., v_d) |-> norm(A - psi(v_1, ..., v_d)), $]

差一个缩放 $(v_1, ..., v_d) |-> (t_1 v_1, ..., t_d v_d)$，其中 $t_1 ··· t_d = 1$。因此目标是求把元组 $(v_1, ..., v_d)$ 映到

#eqn("12.9")[$ norm(A - psi(v_1, ..., v_d))^2 = norm(A)^2 - 2⟨A, psi(v_1, ..., v_d)⟩ + norm(psi(v_1, ..., v_d))^2 $]

的函数的临界点。计算该函数的梯度并令其为零。这给出我们关心的临界点 $B$。由 (12.3)，$psi$ 的范数可写为

#dmath[$ norm(psi(v_1, ..., v_d))^2 = norm(v_1)^2 ··· norm(v_d)^2. $]

因此 (12.9) 关于 $v_k$ 的梯度等于

#eqn("12.10")[$
  &-2 (d)/(d v_k) ⟨A, psi(v_1, ..., v_d)⟩ \
  &quad + (d)/(d v_k)(norm(v_1)^2 ··· norm(v_d)^2) \
  &= -2 mat(⟨A, v_1 ⊗ ··· ⊗ v_(k-1) ⊗ e_1 ⊗ v_(k+1) ⊗ ··· ⊗ v_d⟩; dots.v; ⟨A, v_1 ⊗ ··· ⊗ v_(k-1) ⊗ e_(n_k) ⊗ v_(k+1) ⊗ ··· ⊗ v_d⟩) \
  &quad + 2 (product_(j != k) norm(v_j)^2) v_k.
$]

这里 $e_1, ..., e_(n_k)$ 是 $RR^(n_k)$ 的标准基。缩写 $sigma_k := product_(j != k) norm(v_j)^2$，把 (12.10) 中的临界方程 $(d)/(d v_k) norm(A - psi(v_1, ..., v_d))^2 = 0$ 紧凑地写为：

#eqn("12.11")[$ A bullet (⊗_((j != k) v_j) = sigma_k · v_k quad "对" k = 1, ..., d. $]

对 $d = 3$，可如下可视化（收缩前两个因子）：

#eqn("12.12")[$ A bullet (v_i ⊗ v_j) = sigma_k · v_k. $]

#defn("12.10")[
  设 $A in RR^(n_1 times ··· times n_d)$。若存在 $sigma_1, ..., sigma_d in CC$ 使方程 (12.11) 成立，则称 $(v_1, ..., v_d) in CC^(n_1) times ··· times CC^(n_d)$（$v_i != 0$）为 $A$ 的*奇异向量元组*。若成立，则对所有 $t_1, ..., t_d in CC \\ {0}$，$(t_1 v_1, ..., t_d v_d)$ 满足同一条件。因此奇异向量元组只考虑除缩放外。
]

对 $d = 2$，这与矩形矩阵的经典定义一致。奇异向量对由左奇异向量与右奇异向量组成。奇异值分解蕴涵一般矩阵 $A in RR^(n_1 times n_2)$ 恰有 $min{n_1, n_2}$ 个实奇异向量对。对高阶张量，并非所有奇异向量都是实的。

#prop("12.11")[
  Segre 簇 $cal(S)$ 的 ED 问题在 $CC$ 上的临界点是奇异向量元组。因此，$cal(S)$ 的欧几里得距离度等于奇异向量元组的数目。
]

#proof[
  (12.10) 中的计算表明，优化问题 (12.8) 的每个临界点都是张量 $A$ 的奇异向量元组。反过来，考虑 (12.11) 的解。把 (12.11) 左乘 $v_k^top$，得到 $sigma_k · norm(v_k)^2 = A bullet (⊗_((j=1)^d v_j)$ 与 $k$ 无关。因此 $t := sigma_k · norm(v_k)^2 \/ product_(j=1)^d norm(v_j)^2$ 与 $k$ 无关。现在用 $(t_1, ..., t_d)$ 缩放 $(v_1, ..., v_d)$，使得 $t_1 · t_2 ··· t_d = t$，得到 (12.11) 的新解，对所有 $k$ 满足 $sigma_k = product_(j != k) norm(v_j)^2$。因此，若把奇异向量元组视为 $PP^(n_1-1) times ··· times PP^(n_d-1)$ 中的点，则临界点与奇异向量元组一一对应。 
]

#ex("12.12", title: [$d = 3$])[
  固定 $n_1 times n_2 times n_3$ 张量 $A = (a_(i j k))$。未知量是向量 $v_1 = (x_1, ..., x_(n_1)) in PP^(n_1-1)$、$v_2 = (y_1, ..., y_(n_2)) in PP^(n_2-1)$ 与 $v_3 = (z_1, ..., z_(n_3)) in PP^(n_3-1)$。奇异向量方程 (12.11) 为

  #dmath[$ sum_(j=1)^(n_2) sum_(k=1)^(n_3) a_(i j k) y_j z_k = sigma_1 x_i quad "对" i = 1, 2, ..., n_1, $]
  #dmath[$ sum_(i=1)^(n_1) sum_(k=1)^(n_3) a_(i j k) x_i z_k = sigma_2 y_j quad "对" j = 1, 2, ..., n_2, $]
  #dmath[$ sum_(i=1)^(n_1) sum_(j=1)^(n_2) a_(i j k) x_i y_j = sigma_3 z_k quad "对" k = 1, 2, ..., n_3. $]

  为模去缩放，令 $x_1 = y_1 = z_1 = 1$。则这是方多项式方程组，对一般张量 $A = (a_(i j k))$ 有有限多个解。例如，当 $n_1 = n_2 = n_3 = 2$ 时解数为 6，当 $n_1 = n_2 = n_3 = 3$ 时解数为 37。这将由定理 12.13 解释。

  为得到我们的 ED 问题 (12.8) 的临界点，保留 $x_1, y_1, z_1$ 作为未知量，并加入约束 $sigma_k = product_(j != k) norm(v_j)^2$（$k = 1, 2, 3$）。显式地，对 $n_1 = n_2 = n_3 = 2$，这些约束是多项式方程

  #dmath[$ (x_1^2 + x_2^2)(y_1^2 + y_2^2) = sigma_3, quad (x_1^2 + x_2^2)(z_1^2 + z_2^2) = sigma_2, quad "且" quad (y_1^2 + y_2^2)(z_1^2 + z_2^2) = sigma_1. $]

  对每个奇异向量三元组，得到一条解曲线，它映到同一个秩一临界张量 $B$（除缩放外）。例如，对 $n_1 = n_2 = n_3 = 2$，有六条这样的曲线。每条曲线的次数为 12。换言之，(12.8) 右端的表述需要小心，因为秩一分解 (12.1) 不唯一。通过使用除缩放外的奇异向量元组，我们处于安全一侧。 ⋄
]

Friedland 与 Ottaviani [68] 的下一定理用 $n_1, n_2, ..., n_d$ 给出奇异向量元组数目的公式，从而给出 $cal(S)$ 的 ED 度。

#thm("12.13")[
  设 $A in RR^(n_1 times ··· times n_d)$ 是一般张量。$A$ 的奇异向量元组数目（按缩放 $(v_1, ..., v_d) |-> (t_1 v_1, ..., t_d v_d)$ 计数）是多项式

  #dmath[$ product_(i=1)^d (f_i^(n_i) - x_i^(n_i))/(f_i - x_i), quad "其中" quad f_i := sum_(j != i) x_j $]

  中 $x_1^(n_1-1) ··· x_d^(n_d-1)$ 的系数。
]

#ex("12.14")[
  对二元张量 $A in RR^(2 times ··· times 2)$，定理 12.13 中的公式给出

  #dmath[$ product_(i=1)^d (f_i^2 - x_i^2)/(f_i - x_i) = product_(i=1)^d (f_i + x_i) = (x_1 + x_2 + ··· + x_d)^d. $]

  该多项式中 $x_1 x_2 ··· x_d$ 的系数等于 $d!$。特别地，$RR^(2 times 2 times 2)$ 中 Segre 簇 $cal(S)$ 的 ED 度求得为 $3! = 6$。 ⋄
]

从一般张量转向对称张量，考虑定义 12.5 中 Veronese 簇 $cal(V)$ 的 ED 问题。现在 $A$ 是对称张量，所有 $v_i$ 等于 $RR^n$ 中同一向量 $v$，且 (12.10) 中的梯度与 $k$ 无关。令 $lambda := sigma_k$，$cal(V)$ 上 ED 问题的临界方程为

#eqn("12.13")[$ A bullet v^(⊗ (d-1)) = lambda v. $]

类似于 (12.12)，对 $d = 3$ 阶对称张量，可把该方程可视化（将 $A$ 与两个 $v$ 收缩，得到 $lambda v$）。

#defn("12.15")[
  设 $A in S^d (RR^n)$。若存在 $lambda in CC$ 使 (12.13) 成立，则称 $v in CC^n \\ {0}$ 为 $A$ 的*特征向量*。对 $(v, lambda)$ 称为对称张量 $A$ 的*特征对*。
]

除了作为 Veronese 簇 $cal(V)$ 上欧几里得距离问题的临界点，特征对还有另一种有趣解释。回忆每个对称张量 $A in S^d (RR^n)$ 唯一对应 $n$ 个变量中 $d$ 次齐次多项式 $F_A (x) = ⟨A, x^(⊗ d)⟩$。在此解释下，(12.13) 左端的向量 $A bullet x^(⊗ (d-1))$ 就是梯度向量 $nabla F_A (x) = (partial F_A \/ partial x_1, ..., partial F_A \/ partial x_n)^top$。因此，特征对对应梯度映射 $PP^(n-1) arrow.r.long PP^(n-1)$、$x |-> nabla F_A (x)$ 的不动点。

#ex("12.16", title: [$n = 3$])[
  阶为 $d$、格式为 $3 times 3 times ··· times 3$ 的对称张量对应三元 $d$ 次型 $F(x_1, x_2, x_3)$。这样的张量的特征向量是

  #dmath[$ partial F \/ partial x_1 = lambda x_1, quad partial F \/ partial x_2 = lambda x_2, quad partial F \/ partial x_3 = lambda x_3 $]

  的解。消去 $lambda$ 等价于说下述矩阵秩为一：

  #dmath[$ mat(x_1, x_2, x_3; partial F \/ partial x_1, partial F \/ partial x_2, partial F \/ partial x_3). $]

  这是三个变量中三个 $d$ 次齐次方程的相关方程组。$PP^2$ 中解 $(x_1 : x_2 : x_3)$ 的数目等于 $d^2 - d + 1$。对 $d = 2$，这些正是一个对称 $3 times 3$ 矩阵的三个特征向量。对 $d = 3$，一个有趣的例子是 $F = x_1^3 + x_2^3 + x_3^3$。相应的 $3 times 3 times 3$ 张量有 7 个特征向量，即 ${0, 1}^3 \\ {0}^3$ 的元素。那么对 $d >= 4$，$F = x_1^d + x_2^d + x_3^d$ 又如何？ ⋄
]

现在去掉 $A$ 对称的假设。定义 12.15 对任意 $A in (RR^n)^(⊗ d)$ 有意义。我们失去了上述解释，但得到一般定义。一般张量的特征对数目由 Cartwright 与 Sturmfels 在 [39] 中求得。

#thm("12.17")[
  设 $A in (RR^n)^(⊗ d)$ 是一般张量。$A$ 的复特征向量数目（除缩放 $v |-> t v$）是求和

  #dmath[$ sum_(i=0)^(n-1) (d-1)^i. $]
]

#proof[
  对 $d = 2$，求和给出 $n$，这是一般矩阵 $A in RR^(n times n)$ 的特征向量数。因此从现在起假设 $d > 2$。使用与推论 3.15 相同的证明策略。考虑对称张量 $A$，其

  #dmath[$ F_A (x) = x_1^d + x_2^d + ··· + x_n^d. $]

  其特征对方程为

  #dmath[$ x_1^(d-1) - xi^(d-2) x_1 = x_2^(d-1) - xi^(d-2) x_2 = ··· = x_n^(d-1) - xi^(d-2) x_n = 0, $]

  其中 $lambda = xi^(d-2)$ 是特征值。我们计数这个齐次多项式方程组在 $PP^n$ 中恰有 $(d-1)^n$ 个正则解。由 Bézout 定理，次数为 $(d-1, ..., d-1)$ 的 $n$ 个多项式的一般系统也有 $(d-1)^n$ 个正则零点。参数延拓定理 3.18 然后蕴涵，对一般张量 $A in (RR^n)^(⊗ d)$ 的类似方程也有 $(d-1)^n$ 个正则零点。我们去除 $PP^n$ 中由 $xi = 1$、$x = 0$ 给出的多余解。其余 $(d-1)^n - 1$ 个解以 $d-2$ 个为一簇出现，其中 $xi$ 遍历 $d-2$ 次单位根。取投影 $(xi, x) |-> x$ 的像后，$PP^(n-1)$ 中不同点 $x$ 的数目是商

  #dmath[$ ((d-1)^n - 1)/(d-2) = sum_(i=0)^(n-1) (d-1)^i. $]

  我们得出格式 $n times ··· times n$ 的一般张量有 $sum_(i=0)^(n-1) (d-1)^i$ 个特征向量。 
]

对矩阵，每个线性无关的 $n$ 元组都可以是某个矩阵的特征向量。对张量则不然。Abo、Sturmfels 与 Seigal 在 [1] 中证明：$CC^2$ 中 $d$ 个点的集合 $v_1, ..., v_d$ 是 $S^d (CC^2)$ 中某个对称张量的特征构型，当且仅当 $d$ 为奇数，或者 $d = 2k$ 为偶数且微分算子 $((partial^2)/(partial x^2) + (partial^2)/(partial y^2))^k$ 消去二元型 $f_(v_i)(x, y) := product_(i=1)^d (b_i x - a_i y)$，其中 $v_i = (a_i, b_i)$，对所有 $i = 1, ..., d$。该结果到任意变量数的推广由 Beorchia、Galuppi 与 Venturello 在 [17] 中研究。这种对特征构型的研究至今仍是活跃研究领域。

本节表明，Segre 簇与 Veronese 簇的 ED 问题直接导向张量的奇异向量与特征向量。由定理 2.23 中的 ED 对偶性，等价于研究对偶超曲面的 ED 问题，它们分别是超行列式与判别式。这又带我们到条件数的几何，如第 9 章所讨论。一个自然的推广来自 Segre–Veronese 簇，其极度我们已在定理 5.18 中看到。

== 秩一簇的体积

现在改变话题，考察 Segre 簇与 Veronese 簇的度量几何。二者现在都取为复射影簇。为此转到复射影空间 $PP^N$，其中 $N = n_1 ··· n_d - 1$，或者当 $n_i$ 全相等时 $N = n^d - 1$。我们的两个复射影簇是

#eqn("12.14")[$ cal(S)_PP = { v_1 ⊗ ··· ⊗ v_d in PP^N divides v_i in PP^(n_i-1), 1 <= i <= d } quad "与" quad cal(V)_PP = { v^(⊗ d) in PP^N divides v_i in PP^(n-1) }. $]

因此，$cal(S)_PP$ 由秩一张量 $v_1 ⊗ ··· ⊗ v_d$ 组成，其中 $v_i in CC^(n_i)$，并模去 $CC^*$ 缩放。类似地，$cal(V)_PP$ 由所有 $v in CC^n$ 的 $v^(⊗ d)$ 组成，同样模去 $CC^*$ 缩放。

我们的目标是计算 $cal(S)_PP$ 与 $cal(V)_PP$ 的体积。第一个关键步骤是解释其含义。6.3 节与第 14 章讨论实半代数集的体积。但这里情形不同。本节的对象是复射影空间 $PP^N$ 中的低维子流形。如何在 $PP^N$ 中度量体积？子流形的体积如何定义与计算？

从张量空间 $CC^(n_1 times ··· times n_d)$ 上的 Hermite 内积开始。它为

#dmath[$ ⟨A, B⟩_CC := sum_(i_1=1)^(n_1) ··· sum_(i_d=1)^(n_d) a_(i_1, ..., i_d) · overline(b_(i_1, ..., i_d)). $]

把 $CC^(n_1 times ··· times n_d)$ 视为维数为 $2 n_1 ··· n_d$ 的实欧几里得空间，其中欧几里得内积为 $(A, B) |-> Re ⟨A, B⟩_CC$。同样的定义在 $CC^n$ 中有意义（现在与 $RR^(2n)$ 等同），并定义欧几里得空间 $CC^n$ 中的单位球面为

#dmath[$ S^(2n-1) := { a in CC^n divides ⟨a, a⟩_CC = 1 }. $]

这个球面是实维数为 $dim_RR S^(2n-1) = 2n-1$ 的实流形。投影 $pi : S^(2n-1) -> PP^(n-1)$ 把向量 $a in S^(2n-1)$ 送到它在复射影空间中的类。商映射 $pi$ 的纤维实维数为一：它是一个圆。球面 $S^(2n-1)$ 在点 $a$ 处的切空间是实向量空间

#dmath[$ T_a S^(2n-1) = { t in CC^n divides Re ⟨a, t⟩_CC = 0 } tilde.eq RR^(2n-1). $]

#lem("12.18")[
  设 $t in CC^n$。$Re(⟨a, t⟩_CC) = 0$ 当且仅当 $t$ 位于由经过 $sqrt(-1) · a$ 的实直线与由 $⟨a, t⟩_CC = 0$ 定义的余维二线性空间张成的实超平面中。
]

#proof[
  所有满足 $Re(⟨a, t⟩_CC) = 0$ 的 $t in CC^n$ 构成 $CC^n tilde.eq RR^(2n)$ 中实余维一的线性空间。若 $t$ 是 $sqrt(-1) · a$ 的实倍数或 $⟨a, t⟩_CC = 0$，则 $Re(⟨a, t⟩_CC) = 0$。另一个包含关系由维数比较推出。 
]

对 $x = pi(a) in PP^(n-1)$，$pi$ 下的纤维是 $pi^(-1)(x) = { exp(sqrt(-1) phi) · a divides phi in RR }$。它在 $a$ 处的切空间由 $(d)/(d phi) exp(sqrt(-1) phi) · a |_(phi=0) = sqrt(-1) · a$ 张成。因此，引理 12.18 蕴涵球面切空间 $T_a S^(2n-1)$ 有正交分解，分解为纤维切空间 $T_a pi^(-1)(x) = RR · sqrt(-1) a$ 与由 $⟨a, t⟩_CC = 0$ 定义的线性空间。于是，可以把下述空间视为射影空间在点 $x = pi(a)$（其中 $a in S^(2n-1)$）处的切空间：

#eqn("12.15")[$ T_x PP^(n-1) = { t in CC^n divides ⟨a, t⟩_CC = 0 } tilde.eq RR^(2n-2). $]

总之，复射影空间 $PP^(n-1)$ 关于欧几里得结构 $Re(⟨a, b⟩)_CC$ 是 Riemann 流形。这诱导 $PP^(n-1)$ 子集的体积概念。

我们在 $S^(2n-1)$ 与 $PP^(n-1)$ 上的度量结构具有如下性质：投影 $pi$ 是 Riemann 淹没。这蕴涵可测子集 $U subset PP^(n-1)$ 的 $m$ 维实体积为

#dmath[$ op("vol")_m (U) = 1/(2 pi) op("vol")_(m+1) (pi^(-1)(U)), $]

因为对 $x in PP^(n-1)$，原像 $pi^(-1)(x)$ 是一个圆。

射影空间本身的体积为

#eqn("12.16")[$ op("vol")_(2(n-1)) (PP^(n-1)) = 1/(2 pi) op("vol")_(2n-1) (S^(2n-1)) = pi^(n-1)/((n-1)!). $]

下文在维数从上下文清楚时有时省略 $op("vol")$ 的下标。对下一定理，缩写 $m := dim_RR cal(S)_PP$。

#prop("12.19")[
  (12.14) 中 Segre 簇 $cal(S)_PP$ 的 $m$ 维体积为

  #dmath[$ op("vol")(cal(S)_PP) = op("vol")(PP^(n_1-1)) ··· op("vol")(PP^(n_d-1)). $]
]

#proof[
  复射影空间的 Segre 映射 (12.7) 是光滑嵌入

  #dmath[$ psi_PP : PP^(n_1-1) times ··· times PP^(n_d-1) -> cal(S)_PP. $]

  设 $(x_1, ..., x_d) in PP^(n_1-1) times ··· times PP^(n_d-1)$，$a_i in S^(2n_i-1)$ 满足 $pi(a_i) = x_i$（$i = 1, ..., d$）。再固定元素 $t_i in CC^(n_i)$ 使得对所有 $i$ 有 $⟨a_i, t_i⟩_CC = 0$。它们指定各个切空间 (12.15) 中的向量。Segre 映射 $psi_PP$ 在我们点处的导数把 $(t_1, ..., t_d) in T_((x_1, ..., x_d)) (PP^(n_1-1) times ··· times PP^(n_d-1))$ 送到

  #dmath[$ theta := t_1 ⊗ a_2 ⊗ ··· ⊗ a_d + a_1 ⊗ t_2 ⊗ ··· ⊗ a_d + ··· + a_1 ⊗ a_2 ⊗ ··· ⊗ t_d. $]

  由 (12.3)，该和中的各项两两正交。因此

  #dmath[$ norm(theta)^2 = norm(t_1)^2 + norm(t_2)^2 + ··· + norm(t_d)^2. $]

  因此 $psi_PP$ 的导数保持范数，$psi_PP$ 是保体积嵌入。 
]

#prop("12.20")[
  (12.14) 中 Veronese 簇的 $2(n-1)$ 维体积为

  #dmath[$ op("vol")(cal(V)_PP) = d^(n-1) · op("vol")(PP^(n-1)). $]
]

#proof[
  证明与命题 12.19 类似。记射影 Veronese 映射为 $nu_PP : PP^(n-1) -> cal(V)_PP$。与 Segre 映射一样，$nu_PP$ 是光滑嵌入。设 $x in PP^(n-1)$ 是射影空间中的点，固定 $x$ 的代表元 $a in S^(2n-1)$，即 $pi(a) = x$。设 $t in CC^n$ 满足 $⟨a, t⟩_CC = 0$。$nu_PP$ 在 $a$ 处的导数把 $t in T_x PP^(n-1)$ 送到

  #dmath[$ theta := t ⊗ a ⊗ ··· ⊗ a + a ⊗ t ⊗ ··· ⊗ a + ··· + a ⊗ a ⊗ ··· ⊗ t. $]

  由 (12.3)，该和中的各项两两正交，所以 $norm(theta)^2 = d norm(t)^2$。这表明 $nu_PP$ 的导数把范数缩放因子 $sqrt(d)$。得到公式

  #dmath[$ op("vol")(cal(V)_PP) = (sqrt(d))^(dim_RR PP^(n-1)) · op("vol")(PP^(n-1)) = d^(n-1) · op("vol")(PP^(n-1)), $]

  它把 Veronese 簇的体积与底射影空间的体积联系起来。 
]

复射影簇的体积与其次数密切相关。这是 Howard 的*运动学公式* [94] 的内容，它涉及齐性空间中子流形交的平均体积。对复射影空间，如下应用 [94, 定理 3.8 与推论 3.9]。设 $M subset PP^N$ 是复维数为 $m$ 的光滑流形。这里运动学公式断言

#dmath[$ EE_U abs(M inter U · (PP^(N-m) times {0}^m)) = (op("vol")_(2m) (M))/(op("vol")_(2m) (PP^m)), $]

其中期望关于酉群 $U(N+1)$ 上的概率 Haar 测度。

若 $X subset PP^N$ 是复维数为 $m$ 的光滑簇，则对几乎所有 $U in U(N+1)$，交点数 $abs(X inter U · (PP^(N-m) times {0}^m))$ 等于 $X$ 的次数。因此取常数函数的期望值：

#eqn("12.17")[$ op("deg")(X) = (op("vol")_(2m) (X))/(op("vol")_(2m) (PP^m)), quad "其中" m = dim_CC (X). $]

利用命题 12.19 与 12.20，我们的体积计算给出下述结果：

#cor("12.21")[
  Segre 簇与 Veronese 簇的次数分别等于

  (a) $op("deg")(cal(S)_PP) = ((n_1 + ··· + n_d - d)!)/((n_1 - 1)! ··· (n_d - 1)!)$，

  (b) $op("deg")(cal(V)_PP) = d^(n-1)$。
]

#proof[
  第二个公式直接由命题 12.20 与 (12.17) 推出。对第一个公式，回忆 (12.16) 中射影空间的体积：$op("vol")_(2(n-1))(PP^(n-1)) = pi^(n-1)\/(n-1)!$。令 $m := dim_CC cal(S)_PP$。利用命题 12.19 与 (12.17)，然后有

  #dmath[$ op("deg")(cal(S)_PP) = (op("vol")(PP^(n_1-1)) ··· op("vol")(PP^(n_d-1)))/(op("vol")(PP^m)) = (pi^(sum_(i=1)^d (n_i - 1)))/(pi^m) (m!)/((n_1-1)! ··· (n_d-1)!) = ((n_1 + ··· + n_d - d)!)/((n_1-1)! ··· (n_d-1)!), $]

  其中使用了 $m = n_1 + ··· + n_d - d$。 
]

#rem("12.22")[
  由 (12.2)，Veronese 簇 $cal(V)_PP$ 上的线性方程是射影空间 $PP^(n-1)$ 上的 $d$ 次齐次多项式方程。因此，$op("deg")(cal(V)_PP) = d^(n-1)$ 意味着 $n-1$ 个一般 $d$ 次齐次多项式有 $d^(n-1)$ 个零点。
]

#rem("12.23")[
  Howard 的运动学公式 [94] 也为实射影空间 $PP_RR^N$ 提供下述结果。设 $M subset PP_RR^N$ 是实维数为 $m$ 的实子流形。则运动学公式蕴涵 $EE_U abs(M inter U · (PP_RR^(N-m) times {0}^m)) = op("vol")_m (M)\/op("vol")_m (PP_RR^m)$，其中期望关于实正交群 $O(n+1)$ 上的概率测度。因此，实射影簇的体积可解释为“平均次数”。可以用与上面相同的证明策略证明：实 Segre 簇 $cal(S)$ 的射影体积等于 $op("vol")(PP_RR^(n_1-1)) ··· op("vol")(PP_RR^(n_d-1))$，实 Veronese 簇 $cal(V)$ 的射影体积为 $sqrt(d)^(n-1) · op("vol")(PP_RR^(n-1))$。后一结果最早由 Edelman 与 Kostlan 在他们的开创性论文 [66] 中导出。他们用此求 $n$ 个变量中 $d$ 次齐次多项式方程组实零点数目的平均值。
]
