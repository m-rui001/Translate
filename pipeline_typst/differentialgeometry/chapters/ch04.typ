#import "../template.typ": *

= 第 4 章　平行法向量场

对于曲线 $gamma : [a,b] -> RR^n$，存在一个与平面曲线曲率函数类似的 $kappa : [a,b] -> RR^(n-1)$。在单位速度曲线的语境下，这个函数 $kappa$ 在 $RR^n$ 的保定向刚体运动意义下唯一决定 $gamma$。在定义 $kappa$ 之前，必须先研究 $RR^n$ 中沿曲线的平行法向量场。

== 4.1　平行移动

#defn("4.1")[
  设 $gamma : [a,b] -> RR^n$ 是具有单位切向量场 $T : [a,b] -> RR^n$ 的浸入。若对所有 $x in [a,b]$ 都有
  $ chevron.l Z(x), T(x) chevron.r = 0, $
  则称光滑映射 $Z : [a,b] -> RR^n$ 为 $gamma$ 的*法向量场*。$(n-1)$ 维线性子空间 $T(x)^perp$ 称为 $gamma$ 在 $x$ 处的*法空间*。
]

若 $Z : [a,b] -> RR^n$ 是 $gamma$ 的法向量场，则可以把其导数 $Z'$ 分解为切向部分与法向部分：
$ Z' = lambda T + W, $
其中 $lambda : [a,b] -> RR$ 是光滑函数，$W$ 是另一个法向量场。事实上，$lambda(x)$ 可以仅由 $Z(x)$ 算出，而无需对 $Z$ 求导：对等式 $chevron.l Z, T chevron.r = 0$ 求导，得到
$ lambda = chevron.l Z', T chevron.r = -chevron.l Z, T' chevron.r. $

标量积 $chevron.l Z', Z chevron.r = 1/2 chevron.l Z, Z chevron.r'$ 度量 $Z$ 的长度沿 $gamma$ 的变化率。$Z'$ 中正交于 $Z$ 与 $T$ 的分量表示 $Z$ 绕切向量 $T$ 的旋转。若 $Z$ 具有常长度且没有这种扭转，则称 $Z$ 是平行的：

#defn("4.2")[
  沿具有单位切向量场 $T : [a,b] -> RR^n$ 的曲线 $gamma : [a,b] -> RR^n$ 的法向量场 $Z : [a,b] -> RR^n$ 称为*平行的*，若存在函数 $lambda : [a,b] -> RR$ 使得
  $ Z' = lambda T. $
]

对每个浸入 $gamma$ 都存在平行法向量场 $Z$，而且所有这样的场构成一个 $(n-1)$ 参数族：

#thm("4.3")[
  给定曲线 $gamma : [a,b] -> RR^n$ 在 $a$ 处法空间中的向量 $W in T(a)^perp$，存在唯一的平行法向量场 $Z : [a,b] -> RR^n$ 满足
  $ Z(a) = W. $
  若 $Z, Y$ 是沿 $gamma$ 的两个平行法向量场，则它们的标量积 $chevron.l Z, Y chevron.r$ 为常数。
]

#proofbox[
  若 $Z$ 是沿 $gamma$ 满足 $Z(a) = W$ 的平行法向量场，则对等式 $chevron.l Z, T chevron.r = 0$ 求导得 $chevron.l Z', T chevron.r + chevron.l Z, T' chevron.r = 0$；再利用 $Z' = -chevron.l Z, T' chevron.r T$，可见 $Z$ 满足线性初值问题
  $ Z(a) = W, quad Z' = chevron.l Z, T chevron.r T' - chevron.l Z, T' chevron.r T. $
  由 Picard–Lindelöf 定理，这样的解唯一，这就证明了唯一性部分。对于存在性，令 $Z$ 为上述初值问题的解。对上述微分方程的任意另一个解 $Y$，有
  $ chevron.l Z, Y chevron.r' = chevron.l Z', Y chevron.r + chevron.l Z, Y' chevron.r = chevron.l chevron.l Z, T chevron.r T' - chevron.l Z, T' chevron.r T, Y chevron.r + chevron.l Z, chevron.l Y, T chevron.r T' - chevron.l Y, T' chevron.r T chevron.r = 0, $
  因此标量积 $chevron.l Z, Y chevron.r$ 为常数。特别地，$Y = T$ 就是这样的解，所以 $chevron.l Z(a), T(a) chevron.r = 0$ 蕴涵 $chevron.l Z, T chevron.r = 0$。因此 $Z$ 是法向量场，事实上还是平行法向量场。 #h(1fr) □
]

若 $gamma : [a,b] -> RR^n$ 是曲线，$W$ 是 $T(a)^perp$ 中的向量，则对每个 $x in [a,b]$，可以用满足 $Z(a) = W$ 的平行法向量场 $Z$ 把 $W$ “搬运”到法向量 $Z(x) in T(x)^perp$。这个平行移动映射
$ P(x) : T(a)^perp -> T(x)^perp $
显然是线性的；由定理 4.3，它事实上还是正交的，即保持标量积。此外，每个法空间 $T(x)^perp$ 都带有定向，其含义是：若 $T(x)^perp$ 的基 $W_1, dots, W_(n-1)$ 满足
$ "det"(W_1, dots, W_(n-1), T(x)) > 0, $
则称它是正定向的。若 $W_1, dots, W_(n-1)$ 是 $T(a)^perp$ 的正定向基，$Z_1, dots, Z_(n-1)$ 是满足 $Z_j(a) = W_j$ 的平行法向量场，则映射
$ x |-> "det"(Z_1(x), dots, Z_(n-1)(x), T(x)) $
连续且从不为零。因此对所有 $x in [a,b]$ 有
$ "det"(Z_1(x), dots, Z_(n-1)(x), T(x)) > 0, $
且映射 $P(x)$ 保定向。总结如下：

#defn("4.4")[
  给定曲线 $gamma : [a,b] -> RR^n$ 与 $x in [a,b]$，上述定义的保定向正交映射 $P(x) : T(a)^perp -> T(x)^perp$ 称为从法空间 $T(a)^perp$ 到法空间 $T(x)^perp$ 的*平行移动*。
]

由定理 4.3，平行法向量场的每个向量 $Z(x)$ 都具有相同的长度。因此，我们可以利用平行法向量场 $Z$ 把曲线 $gamma$ 移动一个固定距离 $epsilon = |Z|$，而不引入不必要的扭转：

#defn("4.5")[
  若 $Z$ 是沿曲线 $gamma : [a,b] -> RR^n$ 的平行法向量场，且
  $ tilde(gamma) = gamma + Z $
  的导数处处不为零，则称 $tilde(gamma)$ 为 $gamma$ 的*平行曲线*。
]

对曲线 $gamma : [a,b] -> RR^n$，连续（但未必光滑）函数
$ |(d T)/(d s)| : [a,b] -> RR $
称为 $gamma$ 的*绝对曲率*。若 $epsilon > 0$ 满足
$ 1/epsilon > max { |(d T)/(d s)(x)| | x in [a,b] } $
且 $Z$ 是满足 $|Z| = epsilon$ 的平行法向量场，则由 Cauchy–Schwarz 不等式有
$ (d(gamma + Z))/(d s) = (1 + chevron.l Z, (d T)/(d s) chevron.r) T != 0. $
因此，若取法向量 $W in T(a)^perp$ 具有充分小的范数，并令 $Z$ 为满足 $Z(a) = W$ 的平行法向量场，则 $gamma + Z$ 将是 $gamma$ 的平行曲线。

作为应用，我们总是通过加粗来可视化 $RR^3$ 中的曲线：选取一组合适的长度较小的 $W in T(a)^perp$，并画出相应平行法向量场的并集。大多数时候我们使用 $T(a)^perp$ 中以原点为中心的小圆周，但也可以作其他选择（如图 4.1）。

#fig("4.1", [法空间 $T(a)^perp$ 中的一条闭曲线通过平行移动用来构造 $gamma$ 的加粗版本。], width: 76%)

== 4.2　ℝⁿ 中曲线的曲率函数

我们在第 3.1 节看到，在 $RR^2$ 的刚体运动意义下，单位速度曲线 $gamma : [a,b] -> RR^2$ 的几何完全由它的曲率函数 $kappa : [a,b] -> RR$ 决定。这里我们将对任意单位速度曲线 $gamma : [a,b] -> RR^n$ 定义类似的曲率函数 $kappa : [a,b] -> RR^(n-1)$。为定义 $kappa(x)$，我们用平行移动把法向量 $T'(x) in T(x)^perp$ 转移到法空间 $T(a)^perp$。然后利用 $T(a)^perp$ 的一组标准正交基，把 $T(a)^perp$ 等同于 $RR^(n-1)$。

#thm("4.6")[
  设 $gamma : [a,b] -> RR^n$ 是具有单位切向量 $T$ 与平行移动映射 $P(x) : T(a)^perp -> T(x)^perp$ 的曲线。则存在唯一的 $Psi : [a,b] -> T(a)^perp$，使得对所有 $x in [a,b]$ 都有
  $ P(x)(Psi(x)) = -(d T)/(d s)(x). $
  称 $Psi$ 为 $gamma$ 的*Hasimoto 曲率*。
]

关于 Hasimoto 贡献的细节见第 5.3 节。Hasimoto 曲率唯一决定 $gamma$：

#thm("4.7")[
  给定点 $bold(p) in RR^n$、单位向量 $S in RR^n$ 以及光滑映射 $Psi : [a,b] -> T(a)^perp$，存在唯一的单位速度曲线 $gamma : [a,b] -> RR^n$，使得 $gamma(a) = bold(p)$、$gamma'(a) = S$，且 $Psi$ 是 $gamma$ 的 Hasimoto 曲率（见图 4.2）。
]

#fig("4.2", [曲线 $gamma$ 的 Hasimoto 曲率 $Psi$ 在 $T(a)^perp$ 中表示为蓝色曲线。], width: 72%)

#proofbox[
  先证明 $gamma$ 的唯一性。设 $gamma : [a,b] -> RR^n$ 是具有所需性质的曲线。选取 $T(a)^perp$ 的一组标准正交基 $W_1, dots, W_(n-1)$，使得
  $ "det"(W_1, dots, W_(n-1), T(a)) = 1, $
  并定义 $kappa_1, dots, kappa_(n-1)$ 为
  $ Psi = kappa_1 W_1 + dots + kappa_(n-1) W_(n-1). $
  令 $Z_1, dots, Z_(n-1)$ 为沿 $gamma$ 的平行法向量场，使得对所有 $j in {1, dots, n-1}$ 都有 $Z_j(a) = W_j$。则
  $ (Z_1, dots, Z_(n-1), T) : [a,b] -> RR^(n times n) $
  满足初值问题
  $ (Z_1, dots, Z_(n-1), T)(a) = (W_1, dots, W_(n-1), S), quad (Z_1, dots, Z_(n-1), T)' = (kappa_1 T, dots, kappa_(n-1) T, -sum_(j=1)^(n-1) kappa_j Z_j), $
  因而由 $bold(p)$、$S$ 和 $Psi$ 唯一确定。特别地，$T$ 唯一确定，从而
  $ x |-> gamma(x) = integral_a^x T $
  也唯一确定。

  对于存在性，可以用上述初值问题来定义向量场 $(Z_1, dots, Z_(n-1), T)$。在 $x = a$ 处这些向量标准正交，它们的两两标量积满足线性微分方程组
  $ chevron.l T, T chevron.r' = -2 sum_(j=1)^(n-1) kappa_j chevron.l T, Z_j chevron.r, quad chevron.l T, Z_j chevron.r' = kappa_j chevron.l T, T chevron.r - sum_(i=1)^(n-1) kappa_i chevron.l Z_i, Z_j chevron.r, quad chevron.l Z_i, Z_j chevron.r' = kappa_i chevron.l T, Z_j chevron.r + kappa_j chevron.l Z_i, T chevron.r. $
  可以把它解释为关于函数 $chevron.l T, Z_j chevron.r$、$chevron.l T, T chevron.r$ 和 $chevron.l Z_i, Z_j chevron.r$ 的初值问题。函数 $chevron.l T, Z_j chevron.r = 0$、$chevron.l T, T chevron.r = 1$、$chevron.l Z_i, Z_j chevron.r = delta_(i j)$ 是这个初值问题的解，由 Picard–Lindelöf 定理，这样的解唯一。因此 $(Z_1, dots, Z_(n-1), T)$ 保持标准正交。于是通过积分 $T$ 便得到单位速度曲线 $gamma : [a,b] -> RR^n$，满足 $gamma(a) = bold(p)$、$gamma'(a) = S$。$Z_1, dots, Z_(n-1)$ 是沿 $gamma$ 的平行法向量场，且 $Z_j(a) = W_j$。由于我们已经知道 $T' = -sum_(j=1)^(n-1) kappa_j Z_j$，这蕴涵 $Psi$ 确实是 $gamma$ 的 Hasimoto 曲率。 #h(1fr) □
]

在上述证明中，我们用 $T(a)^perp$ 的一组基把 $Psi$ 变成取值于 $RR^(n-1)$ 的函数 $kappa$。这个函数正是所承诺的平面曲线曲率函数的类比：

#defn("4.8")[
  设 $gamma : [a,b] -> RR^n$ 是具有单位切向量 $T$ 与 Hasimoto 曲率 $Psi$ 的单位速度曲线。设 $W_1, dots, W_(n-1)$ 是 $T(a)^perp$ 的一组正定向标准正交基。则由
  $ Psi = kappa_1 W_1 + dots + kappa_(n-1) W_(n-1) $
  定义的函数
  $ kappa : [a,b] -> RR^(n-1), quad kappa = vec(kappa_1, dots, kappa_(n-1)), $
  称为 $gamma$ 的*曲率函数*。
]

在 $n=2$ 的情形，上述定义中提到的 $T(a)^perp$ 的正定向标准正交基是唯一的，因此每条平面曲线都有唯一的曲率函数 $kappa : [a,b] -> RR^1 = RR$，这正是我们在第 3.1 节已经遇到的那个函数。从其定义可以看出，对任意 $n$，函数 $kappa$ 至多在 $RR^(n-1)$ 的一个旋转意义下唯一：

#thm("4.9")[
  若 $kappa, tilde(kappa) : [a,b] -> RR^(n-1)$ 是同一条曲线 $gamma : [a,b] -> RR^n$ 的曲率函数，则存在行列式为 $1$ 的正交 $((n-1) times (n-1))$-矩阵 $A$，使得
  $ tilde(kappa) = A kappa. $
]

另一方面，与 $RR^2$ 中曲线的情形一样，对每个曲率函数 $kappa : [a,b] -> RR^(n-1)$，都存在相应的曲线 $gamma : [a,b] -> RR^n$，且 $gamma$ 在复合 $RR^n$ 的保定向刚体运动的意义下唯一。下面的定理也是定理 4.7 的直接推论：

#thm("4.10")[
  给定光滑函数 $kappa : [a,b] -> RR^(n-1)$，存在单位速度曲线 $gamma : [a,b] -> RR^n$，使得 $kappa$ 是它的曲率函数。曲线 $gamma$ 在 $RR^n$ 的保定向刚体运动意义下唯一，即若 $tilde(gamma)$ 是另一条以 $kappa$ 为曲率函数的曲线，则存在行列式为 $1$ 的正交 $(n times n)$-矩阵 $A$ 与向量 $bold(b) in RR^n$，使得
  $ tilde(gamma) = A gamma + bold(b). $
]

== 4.3　用曲率函数刻画几何

设 $gamma : [a,b] -> RR^n$ 是具有单位切向量场 $T$ 的单位速度曲线，$W_1, dots, W_(n-1)$ 是 $T(a)^perp$ 的一组正定向标准正交基。令 $Z_1, dots, Z_(n-1)$ 为相应的沿 $gamma$ 的平行法向量场，满足 $Z_j(a) = W_j$。则沿 $gamma$ 的每个法向量场 $Y$ 都可以用函数 $y : [a,b] -> RR^(n-1)$ 表示为
$ Y = y_1 Z_1 + dots + y_(n-1) Z_(n-1) = mat(|, , |; Z_1, dots, Z_(n-1); |, , |) vec(y_1, dots, y_(n-1)) =: N y, $
其中对 $x in [a,b]$，矩阵 $N(x)$ 以向量 $Z_1(x), dots, Z_(n-1)(x) in RR^n$ 为列向量。用定义 4.8 中引入的曲率函数 $kappa$ 表示，$Y$ 的导数可写为
$ Y' = chevron.l kappa, y chevron.r T + N y'. $
特别地，对 $Y = T'$ 得到
$ T' = -N kappa, quad T'' = -chevron.l kappa, kappa chevron.r T - N kappa', quad T''' = -3 chevron.l kappa, kappa' chevron.r T + N(chevron.l kappa, kappa chevron.r kappa - kappa''). $

现在我们可以推广第 3.3 节中对平面曲线得到的结果：

#thm("4.11")[
  单位速度曲线 $gamma : [a,b] -> RR^n$ 是无扭转弹性曲线，当且仅当存在常数 $lambda in RR$，使得其曲率函数 $kappa$ 满足
  $ kappa'' + (|kappa|^2)/2 kappa + lambda kappa = 0. $
]

#proofbox[
  由定理 2.23，$gamma$ 是无扭转弹性曲线当且仅当存在常数 $lambda in RR$ 使得
  $ 0 = T''' + 3 chevron.l T', T'' chevron.r T + 3/2 chevron.l T', T' chevron.r T' - lambda T' = -N(kappa'' + (|kappa|^2)/2 kappa + lambda kappa). $
  #h(1fr) □
]

下面再看一些例子，说明 $gamma$ 的几何如何反映在 $kappa$ 的性质中：

#thm("4.12")[
  设 $kappa : [a,b] -> RR^(n-1)$ 是单位速度曲线 $gamma : [a,b] -> RR^n$ 的曲率函数。则：
  #romlist(
    [$kappa = 0$ 当且仅当 $gamma$ 的像位于一条直线上。],
    [$kappa$ 是非零常数当且仅当 $gamma$ 的像位于一个圆上。],
    [$kappa$ 的像位于 $RR^(n-1)$ 中过原点的超平面内，当且仅当 $gamma$ 的像位于 $RR^n$ 的一个超平面内。],
    [$kappa$ 的像位于 $RR^(n-1)$ 中不过原点的超平面内，当且仅当 $gamma$ 的像位于 $RR^n$ 的一个超球面内（见图 4.3）。],
  )
]

#fig("4.3", [$S^2$ 上曲线的曲率函数 $kappa$ 位于一条不过原点的直线上。], width: 58%)

#proofbox[
  命题 (i) 显然，因为曲线的像位于直线上当且仅当其单位切向量 $T$ 为常向量。若 $kappa$ 的像位于 $RR^(n-1)$ 中过原点的超平面内，则存在单位向量 $bold(a) in RR^(n-1)$ 使得 $chevron.l bold(a), kappa chevron.r = 0$。于是
  $ (N bold(a))' = -chevron.l kappa, bold(a) chevron.r = 0, $
  所以存在固定向量 $bold(n) in RR^n$ 使得 $N bold(a) = bold(n)$。我们有
  $ chevron.l bold(n), gamma chevron.r' = chevron.l N bold(a), T chevron.r = 0, $
  因此 $gamma$ 的像包含在法向量为 $bold(n)$ 的超平面内。逆命题的证明留给读者。这就建立了 (iii)。对于 (iv)，假设存在单位向量 $bold(a) in RR^(n-1)$ 与数 $r > 0$，使得
  $ chevron.l bold(a), kappa chevron.r = 1/r. $
  则
  $ (gamma - r N bold(a))' = T - r chevron.l kappa, bold(a) chevron.r T = 0, $
  所以存在固定点 $bold(m) in RR^n$ 使得
  $ gamma - r N bold(a) = bold(m), $
  并且
  $ |gamma - bold(m)| = r. $
  因此 $gamma$ 的像位于以 $bold(m)$ 为球心、$r$ 为半径的超球面上。同样，逆命题的证明留给读者，于是 (iv) 得证。对于 (ii)，我们对 $n$ 作归纳，利用 (iii)，从 $n=2$ 的情形（此时利用 (iv)）开始。 #h(1fr) □
]
