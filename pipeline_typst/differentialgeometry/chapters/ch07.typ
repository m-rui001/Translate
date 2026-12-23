#import "../template.typ": *

= 第 7 章　积分与 Stokes 定理

对于曲线 $gamma : [a,b] -> RR^n$，长度或弯曲能量这样的整体量被定义为 $[a,b]$ 上某些函数的弧长积分。在能为曲面 $f : M -> RR^n$ 定义类似量（例如 $f$ 的面积）之前，我们必须找到一种以几何上有意义的方式对函数 $g : M -> RR$ 进行积分的方法。我们将借助由 $f$ 诱导的度量的面积 2-形式 $"det"$ 来做到这一点。这意味着我们首先必须建立二维区域 $M$ 上的微分形式理论，包括 Stokes 定理。

== 7.1　曲面积分

设 $M, tilde(M) subset RR^2$ 是两个具有光滑边界的紧区域，$phi : tilde(M) -> M$ 是保定向微分同胚，$g : M -> RR$ 是光滑函数。由积分的变量代换公式，有
$ integral_(tilde(M)) g compose phi "det" phi' = integral_M g. $
因此，如果直接用 $integral_M g$ 作为函数 $g$ 在曲面 $f$ 上积分的定义，这个积分在 $f$ 重新参数化下就不会不变。另一方面，我们接下来要说明，为像定理 6.22 中引入的面积形式 $"det"$ 这样的对象定义积分是完全可行的：

#defn("7.1")[
  设 $M$ 是 $RR^2$ 中具有光滑边界的紧区域。则映射
  $ sigma : union.big_(p in M) (T_p M times T_p M) -> RR $
  称为 $M$ 上的*2-形式*，若对每个 $p in M$，$sigma$ 在 $T_p M times T_p M$ 上的限制是斜对称双线性形式，且函数
  $ sigma(U, V) : M -> RR $
  光滑。
]

我们用 $Omega^2(M)$ 表示 $M$ 上所有 2-形式所成的集合。作为某个集合上所有实值函数所成向量空间的线性子空间，$Omega^2(M)$ 也是一个实向量空间。同样清楚的是，如何定义 2-形式 $sigma$ 与函数 $g in C^infinity(M)$ 的乘积。可以说，2-形式类似于黎曼度量，只是它是斜对称而非对称的，并且没有任何非退化假设。

#remark("7.2")[
  我们已经遇到过一个 2-形式的“模型例子”，即众所周知的 $"det" in Omega^2(M)$。
]

2-形式在微分同胚下的输运，是通过要求输运后的形式作用在输运后的切向量上时取与原来相同的值来定义的：

#defn("7.3")[
  设 $M, tilde(M) subset RR^2$ 是两个具有光滑边界的紧区域，$phi : tilde(M) -> M$ 是光滑映射，$sigma$ 是 $M$ 上的 2-形式。则定义 $sigma$ 在 $phi$ 下的*拉回*为 $tilde(M)$ 上的 2-形式 $phi^* sigma$，它对 $p in tilde(M)$ 和 $X, Y in T_p tilde(M)$ 由
  $ (phi^* sigma)(X, Y) := sigma(d phi(X), d phi(Y)) $
  给出。
]

#thm("7.4")[
  在定义 7.3 的情形下，映射
  $ Omega^2(M) -> Omega^2(tilde(M)), quad sigma |-> phi^* sigma $
  是线性的，并且对 $g in C^infinity(M)$ 满足
  $ phi^*(g sigma) = (g compose phi)(phi^* sigma). $
]

2-形式 $sigma in Omega^2(M)$ 在 $M$ 上的积分定义如下：

#defn("7.5")[
  2-形式 $sigma$ 在 $RR^2$ 中具有光滑边界的紧区域 $M$ 上的*积分*定义为
  $ integral_M sigma = integral_M sigma(U, V), $
  其中 $U$ 与 $V$ 是定义 6.10 中引入的 $M$ 上的两个向量场。
]

上述定义之所以有用，是因为 $integral_M sigma$ 在保定向微分同胚 $phi : tilde(M) -> M$ 对 $sigma$ 的拉回下不变。

#thm("7.6")[
  设 $M, tilde(M) subset RR^2$ 是具有光滑边界的紧区域，$phi : tilde(M) -> M$ 是保定向微分同胚，$sigma in Omega^2(M)$ 是 2-形式。则
  $ integral_(tilde(M)) phi^* sigma = integral_M sigma. $
]

#proofbox[
  记
  $ phi' = mat(a, b; c, d), $
  这意味着
  $ d phi(tilde(U)) = a U compose phi + c V compose phi, quad d phi(tilde(V)) = b U compose phi + d V compose phi. $
  因此，由 $sigma$ 的斜对称性与变量代换公式，
  $ integral_(tilde(M)) phi^* sigma = integral_(tilde(M)) (phi^* sigma)(tilde(U), tilde(V)) = integral_(tilde(M)) sigma(d phi(tilde(U)), d phi(tilde(V))) = integral_(tilde(M)) (a d - b c) sigma(U, V) compose phi = integral_M sigma(U, V) = integral_M sigma. $
  #h(1fr) □
]

在曲面 $f : M -> RR^n$ 的语境中，我们从不直接对函数 $g in C^infinity(M)$ 积分，而是先把它乘以诱导度量的面积形式 $"det"$ 变成 2-形式。这样我们就能确保
$ integral_M g "det" $
是一个在把 $f$ 重新参数化为 $tilde(f) = f compose phi$（当然同时把 $g$ 换成 $g compose phi$）时保持不变的量。上面的定理 7.6 使我们能够以在等距下不变的方式定义黎曼区域的面积：

#defn("7.7")[
  黎曼区域 $(M, chevron.l dot, dot chevron.r)$ 的*面积*定义为
  $ integral_M "det", $
  其中 $"det"$ 是 $chevron.l dot, dot chevron.r$ 的面积形式。
]

== 7.2　曲线上的积分

为了恰当地处理曲面，我们发现有必要把切空间、黎曼度量和 2-形式加入工具箱。下面考察其中一些概念是否在曲线语境下就已经有用。对于曲线 $gamma : [a,b] -> RR$，曲面 $f : M -> RR^n$ 的定义域 $M$ 的类比是区间 $[a,b]$。$[a,b]$ 的切丛为
$ T[a,b] = [a,b] times RR, $
且在 $p in [a,b]$ 处的切空间是 ${p} times RR$。$M$ 上向量场 $U, V$ 的类比是单个向量场 $X in Gamma([a,b])$，定义为
$ X(p) = (p, 1). $
能够自然地在曲线上积分的对象是所谓的 1-形式。我们在平面区域上也会需要 1-形式（图 7.1），因此也借此机会定义它们。

#fig("7.1", [1-形式 $omega in Omega^1(M)$ 可以看作一把光滑变化的尺子，它“测量”向量场 $X in Gamma(M)$。尺子刻度线的间距表示 $omega$ 的“强度”——间距越密，$omega$ 越强。], width: 74%)

#defn("7.8")[
  设 $[a,b]$ 是闭区间，$M subset RR^2$ 是具有光滑边界的平面区域。定义在 $T[a,b]$ 或 $T M$ 上的映射的光滑性按定义 A.1 的意义理解。则
  #romlist(
    [光滑映射 $omega : T[a,b] -> RR$ 称为*1-形式*，若它在每个切空间 $T_p[a,b]$ 上的限制是线性的。$[a,b]$ 上所有 1-形式所成空间记作 $Omega^1([a,b])$。],
    [光滑映射 $omega : T M -> RR$ 称为*1-形式*，若它在每个切空间 $T_p M$ 上的限制是线性的。$M$ 上所有 1-形式所成空间记作 $Omega^1(M)$。],
  )
]

$RR^k$ 区域上 $m$-形式的一般理论超出本书范围，因此我们只收集所需的几个特例：

#defn("7.9")[
  设 $[a,b] subset RR$ 是闭区间，$M subset RR^2$ 是具有光滑边界的平面区域。
  #romlist(
    [若 $omega$ 是 $[a,b]$ 上的 1-形式，$phi : [tilde(a), tilde(b)] -> [a,b]$ 是光滑映射，则定义 $omega$ 在 $phi$ 下的拉回为 1-形式 $phi^* omega in Omega^1([tilde(a), tilde(b)])$，它对所有 $Y in Gamma(T[tilde(a), tilde(b)])$ 由 $(phi^* omega)(Y) = omega(d phi(Y))$ 给出。],
    [若 $omega$ 是 $M$ 上的 1-形式，$phi : tilde(M) -> M$ 是光滑映射，则定义 $omega$ 在 $phi$ 下的拉回为 1-形式 $phi^* omega in Omega^1(tilde(M))$，它对所有 $Y in Gamma(T tilde(M))$ 由 $(phi^* omega)(Y) = omega(d phi(Y))$ 给出。],
    [若 $omega$ 是 $M$ 上的 1-形式，$gamma : [a,b] -> M$ 是光滑映射，则定义 $omega$ 在 $gamma$ 下的拉回为 1-形式 $gamma^* omega in Omega^1([a,b])$，它对所有 $Y in Gamma(T[a,b])$ 由 $(gamma^* omega)(Y) = omega(d gamma(Y))$ 给出。],
  )
]

#defn("7.10")[
  对 $omega in Omega^1([a,b])$，定义 1-形式 $omega$ 在 $[a,b]$ 上的*积分*为
  $ integral_([a,b]) omega := integral_a^b omega(X). $
]

#thm("7.11")[
  设 $phi : [tilde(a), tilde(b)] -> [a,b]$ 是保定向微分同胚，即满足 $phi' > 0$ 的双射光滑映射。则
  $ integral_([tilde(a), tilde(b)]) phi^* omega = integral_([a,b]) omega. $
]

#proofbox[
  由变量代换公式与 $d phi(tilde(X)) = phi' dot X compose phi$，有
  $ integral_([tilde(a), tilde(b)]) phi^* omega = integral_(tilde(a))^(tilde(b)) (phi^* omega)(tilde(X)) = integral_(tilde(a))^(tilde(b)) omega(d phi(tilde(X))) = integral_(tilde(a))^(tilde(b)) omega(phi' dot X compose phi) = integral_(tilde(a))^(tilde(b)) phi' dot omega(X) compose phi = integral_a^b omega(X) = integral_([a,b]) omega. $
  #h(1fr) □
]

#thm("7.12")[
  设 $M subset RR^2$ 是具有光滑边界的紧区域，$omega in Omega^1(M)$ 是 1-形式。设 $tilde(gamma) : [tilde(a), tilde(b)] -> M$ 是光滑映射 $gamma : [a,b] -> M$ 的重新参数化，即 $tilde(gamma) = gamma compose phi$，其中 $phi : [tilde(a), tilde(b)] -> [a,b]$ 是保定向微分同胚。则
  $ integral_([tilde(a), tilde(b)]) tilde(gamma)^* omega = integral_([a,b]) gamma^* omega. $
]

#proofbox[
  由链式法则，有 $d tilde(gamma) = d gamma compose d phi$，因此
  $ tilde(gamma)^* omega = phi^*(gamma^* omega). $
  于是定理 7.11 给出
  $ integral_([tilde(a), tilde(b)]) tilde(gamma)^* omega = integral_([tilde(a), tilde(b)]) phi^*(gamma^* omega) = integral_([a,b]) gamma^* omega. $
  #h(1fr) □
]

因此，我们可以用重新参数化不变的方式定义 $M$ 上 1-形式 $omega$ 沿 $M$ 中曲线的积分：

#defn("7.13")[
  设 $M subset RR^2$ 是具有光滑边界的紧区域，$omega in Omega^1(M)$。设 $gamma : [a,b] -> M$ 是曲线。则定义
  $ integral_gamma omega := integral_([a,b]) gamma^* omega. $
]

在正则曲线 $gamma : [a,b] -> RR^n$ 的语境中，曲面 $f : M -> RR^n$ 的面积形式 $"det"$ 的类比是什么？

#defn("7.14")[
  曲线 $gamma : [a,b] -> RR^n$ 的*弧长 1-形式* $d s in Omega^1([a,b])$ 定义为
  $ d s(X) = |d gamma(X)| = |gamma'|. $
]

若按定义 1.13 定义弧长函数 $s$，则弧长 1-形式 $d s$ 确实是 $s$ 的导数，这解释了记号。此外，若按定义 7.13 解释左边、按定义 1.14 解释右边，则对函数 $g : [a,b] -> RR$ 有
$ integral_([a,b]) g d s = integral_a^b g d s. $

== 7.3　Stokes 定理

处理曲线时，我们经常使用微积分基本定理，例如分部积分形式。在曲面理论中，如果没有这个定理的曲面类比，即所谓的 Stokes 定理，我们也走不远。

设 $M subset RR^2$ 是具有光滑边界的连通紧区域。$M$ 的边界 $partial M$ 可以用有限条闭曲线
$ gamma_j : [a_j, b_j] -> RR^2, quad j in {1, dots, n} $
来参数化。我们假定每条 $gamma_j$ 的定向使得：对任意在 $gamma_j(x)$ 处指向 $M$ 外部的向量 $Y in RR^2$，有
$ "det"(Y, gamma_j'(x)) > 0. $
给定 1-形式 $omega in Omega^1(M)$，我们利用定义 7.13 定义 $omega$ 在 $partial M$ 上的积分：
$ integral_(partial M) omega = sum_(j=1)^n integral_(gamma_j) omega. $

#thm("7.15（Stokes 定理）")[
  设 $M subset RR^2$ 是具有光滑边界的紧区域，$omega in Omega^1(M)$。则存在唯一 2-形式 $d omega in Omega^2(M)$，使得对所有子区域 $tilde(M) subset M$ 都有
  $ integral_(tilde(M)) d omega = integral_(partial tilde(M)) omega. $
  事实上，$d omega$ 是 $M$ 上满足
  $ d omega(U, V) = omega(V)_u - omega(U)_v $
  的唯一 2-形式。
]

#proofbox[
  $tilde(M)$ 可以取为 $M$ 内部任意点 $p$ 周围任意小的圆盘，因此至多存在一个 2-形式 $sigma$，使得对所有子区域 $tilde(M)$ 都有
  $ integral_(tilde(M)) sigma = integral_(partial tilde(M)) omega. $
  这就证明了唯一性部分。若记
  $ gamma_j' = vec(alpha_j, beta_j), $
  则
  $ d gamma_j(X) = alpha_j U compose gamma_j + beta_j V compose gamma_j, $
  因此
  $ omega(d gamma_j(X)) = alpha_j omega(U) compose gamma_j + beta_j omega(V) compose gamma_j. $
  定义 $sigma in Omega^2(M)$ 为满足
  $ sigma(U, V) = omega(V)_u - omega(U)_v $
  的唯一 2-形式。现在把向量微积分中的格林定理应用于映射
  $ Y : M -> RR^2, quad Y = vec(omega(U), omega(V)), $
  得到
  $ integral_M sigma &= integral_M sigma(U, V) = integral_M (omega(V)_u - omega(U)_v) \
    &= sum_(j=1)^n integral_(a_j)^(b_j) (alpha_j omega(U) compose gamma_j + beta_j omega(V) compose gamma_j) \
    &= sum_(j=1)^n integral_(a_j)^(b_j) omega(d gamma_j(X)) = sum_(j=1)^n integral_(a_j)^(b_j) gamma_j^* omega \
    &= integral_(partial M) omega. $
  同样的论证可以应用于任意子区域 $tilde(M) subset M$，这就证明了存在性部分。 #h(1fr) □
]

#thm("7.16")[
  若 $phi : tilde(M) -> M$ 是光滑映射，$omega in Omega^1(M)$，则
  $ phi^*(d omega) = d(phi^* omega). $
]

#proofbox[
  若 $phi$ 是保定向微分同胚，证明很容易：若 $hat(M) subset tilde(M)$ 是任意子区域，则由定理 7.6、7.11 与 7.15 有
  $ integral_(hat(M)) phi^*(d omega) = integral_(phi(hat(M))) d omega = integral_(partial phi(hat(M))) omega = integral_(partial hat(M)) phi^* omega. $
  由定理 7.15 的唯一性部分，必有 $phi^*(d omega) = d(phi^* omega)$。

  遗憾的是，这里只假定 $phi$ 是光滑映射，因此必须依赖定理 7.15 给出的坐标公式。利用定理 7.6 证明中的记号，以及由 $phi$ 各分量函数偏导数可交换性得到的等式 $a_tilde(v) = b_tilde(u)$ 和 $c_tilde(v) = d_tilde(u)$，计算：
  $ d(phi^* omega)(tilde(U), tilde(V)) &= omega(d phi(tilde(V)))_tilde(u) - omega(d phi(tilde(U)))_tilde(v) \
  &= (b dot omega(U) compose phi + d dot omega(V) compose phi)_tilde(u) - (a dot omega(U) compose phi + c dot omega(V) compose phi)_tilde(v) \
  &= b(a omega(U)_u compose phi + c omega(U)_v compose phi) + d(a omega(V)_u compose phi + c omega(V)_v compose phi) \
  &quad - a(b omega(U)_u compose phi + d omega(U)_v compose phi) - c(b omega(V)_u compose phi + d omega(V)_v compose phi) \
  &= (a d - b c)(omega(V)_u - omega(U)_v) compose phi \
  &= (a d - b c) d omega(U, V) compose phi \
  &= d omega(a dot U compose phi + c dot V compose phi, b dot U compose phi + d dot V compose phi) \
  &= d omega(d phi(tilde(U)), d phi(tilde(V))) \
  &= (phi^* d omega)(tilde(U), tilde(V)) $
  这就证明了结论。 #h(1fr) □
]
