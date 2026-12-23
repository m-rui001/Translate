#import "../template.typ": *
#import "../cetzfigs.typ": cetz81

= 第 8 章　曲率

从本章开始，我们把注意力集中在曲面 $f : M -> RR^3$ 上。分析这种曲面的最根本工具是它的单位法向量场 $N : M -> S^2$，这是一个到单位球面 $S^2 subset RR^3$ 的映射。$N$ 的导数揭示了关于 $f$ 的曲率的信息。特别地，$N$ 在 $S^2$ 上覆盖的面积给出了所谓高斯曲率的几何解释。

== 8.1　ℝ³ 中曲面的单位法向量

第 6、7 章的大部分内容关注黎曼区域的内禀几何或 $RR^n$ 中的曲面。从现在起我们专注于曲面 $f : M -> RR^3$。

#defn("8.1")[
  设 $M subset RR^2$ 是具有光滑边界的区域，$f : M -> RR^3$ 是曲面。则存在唯一光滑映射 $N : M -> RR^3$，满足 $chevron.l N, N chevron.r = 1$，使得：
  #romlist(
    [对所有 $p in M$ 和所有 $X in T_p M$，有 $chevron.l N(p), d f(X) chevron.r = 0$；],
    [对所有 $p in M$ 和 $T_p M$ 的每个正定向基 $X, Y$，有 $"det"(N(p), d f(X), d f(Y)) > 0$。],
  )
  称 $N$ 为 $f$ 的*单位法向量*（见图 8.1）。
]

#figc("8.1", [曲面 $f$ 在点 $p$ 处的法向量 $N(p)$。], cetz81(), width: 82%)

用坐标向量场 $U$ 与 $V$，可以把 $N$ 表示为
$ N = (f_u times f_v)/(|f_u times f_v|). $

#thm("8.2")[
  对所有 $p in M$ 和所有 $X, Y in T_p M$，有
  $ d f(J X) = N(p) times d f(X), quad "det"_f(X, Y) = "det"(N(p), d f(X), d f(Y)). $
]

对 $f$ 的面积，我们得到
$ cal(A)(f) = integral_M "det"_f = integral_M "det"_f(U, V) = integral_M "det"(N, f_u, f_v) = integral_M |f_u times f_v|. $

与曲面 $f : M -> RR^3$ 类似，我们可以考虑单位法向量 $N : M -> RR^3$ 的导数 $d N$。在平面曲线情形中，法向量 $N$ 的导数通过方程
$ N' = kappa gamma' $
给出了曲率 $kappa$。为找到曲面的类似方程，考虑向量场 $X in Gamma(T M)$，并沿 $X$ 方向对等式 $1 = chevron.l N, N chevron.r$ 求导：
$ 0 = dif_X chevron.l N, N chevron.r = 2 chevron.l dif_X N, N chevron.r. $
这意味着对所有 $X in T_p M$，向量 $d N(X)$ 位于 $d f$ 限制在 $T_p M$ 上的像中。因此存在向量 $Y in T_p M$ 使得 $d N(X) = d f(Y)$。显然 $Y$ 对 $X$ 的依赖是线性的，所以存在线性映射 $A_p : T_p M -> T_p M$，使得对所有 $X in T_p M$ 有
$ d N(X) = d f(A X). $
我们留给读者验证 $A$ 是 $M$ 上的光滑自同态场。

#defn("8.3")[
  光滑自同态场 $A$ 称为 $f$ 的*形状算子*。
]

#thm("8.4")[
  形状算子 $A$ 关于诱导度量是自伴自同态场，即对所有 $X, Y in Gamma(T M)$ 有
  $ chevron.l A X, Y chevron.r = chevron.l X, A Y chevron.r. $
]

#proofbox[
  由于在每个点 $p in M$，两个向量 $U(p), V(p)$ 构成 $T_p M$ 的基，只需证明 $X = U, Y = V$ 的特殊情形。利用
  $ chevron.l N, d f(U) chevron.r = chevron.l N, d f(V) chevron.r = 0, $
  得到
  $ chevron.l A U, V chevron.r &= chevron.l d f(A U), d f(V) chevron.r = chevron.l d N(U), d f(V) chevron.r \
    &= dif_U chevron.l N, d f(V) chevron.r - chevron.l N, dif_U d f(V) chevron.r \
    &= -chevron.l N, f_(v u) chevron.r = -chevron.l N, f_(u v) chevron.r \
    &= dif_V chevron.l N, d f(U) chevron.r - chevron.l N, dif_V d f(U) chevron.r \
    &= chevron.l d N(V), d f(U) chevron.r = chevron.l d f(A V), d f(U) chevron.r = chevron.l A V, U chevron.r, $
  其中我们使用了偏导数可交换，即 $f_(u v) = f_(v u)$。 #h(1fr) □
]

== 8.2　曲面的曲率

曲面 $f : M -> RR^3$ 的形状算子 $A$ 捕获了曲面如何弯曲的全部信息。事实上，它度量了偏离平面的程度：

#thm("8.5")[
  设 $M subset RR^2$ 是具有光滑边界的连通紧区域，$f : M -> RR^3$ 是形状算子为 $A$ 的曲面。则 $A$ 恒为零，当且仅当存在平面 $E subset RR^3$ 使得 $f(M) subset E$。
]

#proofbox[
  若 $f(M) subset E$，其中对某个单位向量 $hat(N) in RR^3$ 与 $c in RR$，
  $ E = {bold(p) in RR^3 | chevron.l hat(N), bold(p) chevron.r = c}, $
  则对所有 $X in T M$，
  $ chevron.l hat(N), d f(X) chevron.r = dif_X chevron.l hat(N), f chevron.r = 0, $
  所以 $f$ 的单位法向量对所有 $p in M$ 满足 $N(p) = plus.minus hat(N)$。特别地，$d N = 0$，因此 $A = 0$。

  反之，由 $M$ 的连通性，$A = 0$ 蕴涵 $N$ 为常向量，即存在 $hat(N) in RR^3$ 使得对所有 $p in M$ 有 $N(p) = hat(N)$。于是 $d chevron.l hat(N), f chevron.r = 0$，并且（由 $M$ 的连通性）存在 $c in RR$ 使得对所有 $p in M$ 都有 $chevron.l hat(N), f(p) chevron.r = c$。 #h(1fr) □
]

在给定点处，曲面沿不同方向可以有不同的弯曲程度。若 $chevron.l X, X chevron.r = 1$，我们称向量 $X in T M$ 为一个*方向*。

#defn("8.6")[
  对方向 $X in T M$，定义 $f$ 沿 $X$ 方向的*方向曲率* $kappa(X)$ 为
  $ kappa(X) := chevron.l A X, X chevron.r. $
]

若 $X_1, X_2$ 是 $T_p M$ 的标准正交基，则可以把 $T_p M$ 中所有单位向量参数化为
$ X(theta) = cos theta X_1 + sin theta X_2. $
图 8.2 给出了函数 $theta |-> kappa(X(theta))$ 的图像。

#fig("8.2", [对于每个单位向量 $X in T_p M$，曲面 $f : M -> RR^3$ 具有不同的方向曲率。], width: 68%)

由定理 8.4，对所有 $p in M$，线性映射
$ A_p := A|_(T_p M) : T_p M -> T_p M $
是自伴的，所以 $T_p M$ 中存在标准正交基 $X_1, X_2$，使得 $X_1$ 与 $X_2$ 是 $A_p$ 的特征向量：
$ A X_1 = kappa_1(p) X_1, quad A X_2 = kappa_2(p) X_2. $
若假定 $kappa_1 >= kappa_2$，则特征值函数 $kappa_1, kappa_2 : M -> RR$ 定义良好且连续。它们来自求解 $A_p$ 的特征方程，其中涉及平方根。这意味着一般而言（若存在 $kappa_1(p)$ 与 $kappa_2(p)$ 重合的点），它们不是光滑函数。

#defn("8.7")[
  对 $p in M$，数 $kappa_1(p)$ 与 $kappa_2(p)$ 称为 $f$ 在 $p$ 处的*主曲率*。满足 $chevron.l X, X chevron.r = 1$ 的向量 $X in T_p M$ 称为对应于主曲率 $kappa_j$ 的*主方向*，若
  $ A X = kappa_j(p) X. $
]

若按上面基于主方向 $X_1, X_2$ 的方式在 $p$ 处参数化方向 $X(theta)$，则得到
$ kappa(theta) &= chevron.l A(cos theta X_1 + sin theta X_2), cos theta X_1 + sin theta X_2 chevron.r \
  &= kappa_1(p) cos^2 theta + kappa_2(p) sin^2 theta \
  &= (kappa_1(p) + kappa_2(p))/2 + (kappa_1(p) - kappa_2(p))/2 cos(2 theta). $

#defn("8.8")[
  平均值
  $ H(p) := 1/(2 pi) integral_0^(2 pi) kappa(theta) d theta $
  称为 $f$ 在点 $p$ 处的*平均曲率*。
]

我们有
$ H(p) = (kappa_1(p) + kappa_2(p))/2 = 1/2 "tr"(A_p), $
所以函数 $H : M -> RR$ 是光滑的。

#defn("8.9")[
  光滑函数
  $ K : M -> RR, quad K(p) = "det" A_p = kappa_1(p) kappa_2(p) $
  称为 $f$ 的*高斯曲率*。
]

若 $K(p) > 0$，则 $p$ 处的方向曲率要么全为正，要么全为负。在第一种情形下，当从“外部”看（把 $N$ 看作指向“外”）时曲面看起来凸；否则看起来凹。图 8.3 展示了高斯曲率在 $M$ 上处处为正的曲面。

#fig("8.3", [三个具有正高斯曲率的曲面。], width: 74%)

若 $K(p) < 0$，则曲面在某些方向朝 $N(p)$ 弯曲，在另一些方向背离 $N$ 弯曲。图 8.4 展示了高斯曲率在 $M$ 上处处为负的曲面。

#fig("8.4", [三个具有负高斯曲率的曲面。], width: 74%)

主曲率相等的点（从而所有方向都是主方向）很特殊，我们给它们一个名称：

#defn("8.10")[
  若曲面 $f$ 在点 $p in M$ 处沿所有方向的曲率都相同，即对所有方向 $X in T_p M$ 都有
  $ kappa(X) = H(p), $
  则称 $p$ 为曲面 $f$ 的*脐点*。
]

微分几何中最有趣的定理从局部假设（每个给定点处的曲率性质）出发，得到关于整体形状的结论。下面是曲面语境中第一个这样的定理：

#defn("8.11")[
  形如
  $ S = {bold(p) in RR^3 | chevron.l bold(p) - bold(m), bold(p) - bold(m) chevron.r = r^2} $
  的子集 $S subset RR^3$（其中 $bold(m) in RR^3$，$r > 0$）称为*圆球面*。
]

#thm("8.12（脐点定理）")[
  设 $M subset RR^2$ 是具有光滑边界的连通紧区域，$f : M -> RR^3$ 是曲面。则下列条件等价：
  #romlist(
    [所有点 $p in M$ 都是脐点。],
    [要么对某个平面 $E subset RR^3$ 有 $f(M) subset E$，要么对某个以 $bold(m)$ 为球心、$r > 0$ 为半径的圆球面 $S = {bold(p) in RR^3 | chevron.l bold(p) - bold(m), bold(p) - bold(m) chevron.r = r^2}$ 有 $f(M) subset S$。],
  )
]

#proofbox[
  若 $f(M)$ 包含在一个平面内，我们已经知道 $A = 0$，因此所有点都是脐点。若 $f(M)$ 包含在一个圆球面内，则存在点 $bold(m) in RR^3$ 与半径 $r > 0$ 使得
  $ chevron.l f - bold(m), f - bold(m) chevron.r = r^2. $
  显然此时对所有 $p in M$ 都有 $f - bold(m) != 0$。对上述等式求导可知，对所有 $p in M$ 和所有 $X in T_p M$ 都有
  $ chevron.l d f(X), f - bold(m) chevron.r = 0. $
  因此，在每个 $p in M$ 处，$f$ 的单位法向量必为
  $ N(p) = plus.minus 1/r (f(p) - bold(m)). $
  由 $M$ 的连通性，这蕴涵
  $ N = plus.minus 1/r (f - bold(m)), $
  从而所有点都是脐点：
  $ d N = plus.minus 1/r d f. $

  反之，假设所有点 $p in M$ 都是 $f$ 的脐点。则
  $ H_v f_u + H f_(u v) = N_(u v) = N_(v u) = H_u f_v + H f_(v u), $
  因此 $H_v f_u - H_u f_v = 0$。由 $M$ 的连通性，这意味着 $H$ 为常数。在 $H = 0$ 的情形，有 $A = 0$，由定理 8.5 知 $f(M)$ 包含在一个平面内。否则，存在常数 $r > 0$ 使得
  $ H = plus.minus 1/r. $
  于是函数
  $ bold(m) : M -> RR^3, quad bold(m)(p) = f(p) plus.minus r N(p) $
  满足 $d bold(m) = 0$，由 $M$ 的连通性，它必为常向量。这意味着 $f(M)$ 位于以 $bold(m)$ 为球心、$r$ 为半径的球面上。 #h(1fr) □
]

== 8.3　映入平面或球面的映射的面积

回忆定理 8.2 中的第二个公式：具有单位法向量 $N$ 的曲面 $f : M -> RR^3$ 的面积形式 $"det"$ 在 $X, Y in T_p M$ 上由
$ "det"_f(X, Y) = "det"(N(p), d f(X), d f(Y)) $
给出。在某些情形下，即使 $f$ 不是曲面，而只是导数 $d_p f : T_p M -> RR^3$ 对某些 $p in M$ 可能没有二维像的光滑映射，我们也知道 $N$ 应该是什么：把欧氏平面 $E^2$ 定义为 $RR^3$ 中第三个分量为零的子集。则在任意点 $bold(p) in E^2$ 处，把第三个基向量 $bold(e)_3$ 看作 $E^2$ 在 $bold(p)$ 处的单位法向量。把单位二维球面 $S^2$ 定义为所有满足 $|bold(p)| = 1$ 的 $bold(p) in RR^3$ 的集合。则在任意点 $bold(p) in S^2$ 处，把 $bold(p)$ 本身看作 $S^2$ 在 $bold(p)$ 处的单位法向量。

#defn("8.13")[
  设 $M subset RR^2$ 是具有光滑边界的紧区域，$g$ 是定义在 $M$ 上、取值于 $E^2$ 或 $S^2$ 的光滑映射。则在 $X, Y in T_p M$ 上定义*覆盖面积形式* $sigma_g in Omega^2(M)$ 如下：
  #romlist(
    [对光滑映射 $g : M -> E^2$，定义 $sigma_g(X, Y) = "det"(bold(e)_3, d g(X), d g(Y))$。],
    [对光滑映射 $g : M -> S^2$，定义 $sigma_g(X, Y) = "det"(g(p), d g(X), d g(Y))$。],
  )
]

若以明显的方式把 $E^2$ 等同于 $RR^2$ 并使用 $RR^2$ 上的标准行列式 $"det"$，则上述定义的第一部分变成：

#defn("8.14")[
  设 $M subset RR^2$ 是具有光滑边界的紧区域，$g : M -> RR^2$ 是光滑映射。则在 $X, Y in T_p M$ 上定义*覆盖面积形式* $sigma_g in Omega^2(M)$ 为
  $ sigma_g(X, Y) = "det"(d g(X), d g(Y)). $
]

#defn("8.15")[
  设 $M subset RR^2$ 是具有光滑边界的紧区域，$g$ 是定义在 $M$ 上、取值于 $E^2$、$S^2$ 或 $RR^2$ 的光滑映射。则定义映射 $g$ 的*覆盖面积*为
  $ integral_M sigma_g. $
]

给定从单位圆盘 $M$ 到 $RR^2$ 的光滑映射 $g : M -> RR^2$，我们得到一个回路 $gamma : [0, 2 pi] -> RR^2$，定义为
$ gamma(x) = g(vec(cos x, sin x)). $
反过来，每个回路 $gamma : [0, 2 pi] -> RR^2$ 都以这种方式产生：

#thm("8.16")[
  设 $gamma : RR -> RR^2$ 是回路，$M subset RR^2$ 是单位圆盘。则存在光滑映射 $g : M -> RR^2$，使得图 8.5 成为交换图表，即 $gamma = g compose s$。
]

#fig("8.5", [由定理 8.17，映射 $g$ 覆盖的面积等于边界回路 $gamma$ 的扇形面积，即蓝色区域正计数，橙色区域负计数，混合颜色区域完全不计。], width: 74%)

#proofbox[
  设 $phi : [0,1] -> RR$ 是光滑函数，满足
  $ phi(1) = 1, quad phi(x) = 0 quad "当" x < 1/3. $
  则可以把 $g : M -> RR^2$ 定义为唯一的映射，使得对所有 $r in [0,1]$ 和所有 $t in RR$ 都有
  $ g(r vec(cos t, sin t)) = phi(r) gamma(t). $
  #h(1fr) □
]

#thm("8.17")[
  设 $gamma : [0, 2 pi] -> RR^2$ 是回路，$M subset RR^2$ 是单位圆盘，$g : M -> RR^2$ 是任意使得图 8.5 成为交换图表的光滑映射。则 $g$ 覆盖的面积等于 $gamma$ 的扇形面积。
]

#proofbox[
  定义 1-形式 $omega in Omega^1(M)$：对 $X in T_p M$ 令
  $ omega(X) = 1/2 "det"(g(p), d g(X)). $
  则
  $ 2 d omega(U, V) &= dif_U "det"(g, d g(V)) - dif_V "det"(g, d g(U)) \
    &= "det"(dif_U g, dif_V g) + "det"(g, dif_U dif_V g) - "det"(dif_V g, dif_U g) - "det"(g, dif_V dif_U g) \
    &= 2 sigma_g(U, V). $
  我们的结论现在由 Stokes 定理推出。令
  $ tilde(gamma)(t) := vec(cos t, sin t), $
  得到
  $ 1/2 integral_0^(2 pi) "det"(gamma, gamma') &= 1/2 integral_0^(2 pi) "det"(g compose tilde(gamma), (g' compose tilde(gamma)) tilde(gamma)') \
    &= integral_([0, 2 pi]) tilde(gamma)^* omega = integral_(partial M) omega = integral_M d omega = integral_M sigma_g. $
  #h(1fr) □
]

由定义 8.13，对映射 $g : M -> S^2$ 覆盖的面积也可得到类似解释。对我们而言最重要的情形是 $g = N$，其中 $N$ 是曲面 $f : M -> RR^3$ 的单位法向量（见图 8.6）：

#fig("8.6", [若高斯曲率 $K$ 在某个子区域 $tilde(M) subset M$ 内为正，则法映射 $N$ 在 $tilde(M)$ 内保定向（左）。若 $K$ 为负，则 $N$ 反定向（中）。右图展示 $K$ 在 $tilde(M)$ 内变号的情形。], width: 76%)

#thm("8.18")[
  设 $f : M -> RR^3$ 是具有单位法向量 $N$ 与高斯曲率 $K$ 的曲面。则 $N$ 的覆盖面积形式为
  $ sigma_N = K "det"_f. $
]

#proofbox[
  对向量场 $X, Y in Gamma(T M)$，有
  $ sigma_N(X, Y) &= "det"(N, d N(X), d N(Y)) = "det"(N, d f(A X), d f(A Y)) \
    &= "det"_f(A X, A Y) = "det" A "det"_f(X, Y) = K "det"_f(X, Y). $
  #h(1fr) □
]
