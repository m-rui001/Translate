#import "../template.typ": *

= 第 9 章　Levi-Civita 联络

曲面 $f : M -> RR^3$ 的 Levi-Civita 联络提供了一种在几何上有意义的方式，对 $M$ 上的向量场 $Y$ 求方向导数。基于 Levi-Civita 联络，我们推导出 $RR^3$ 中曲面的曲率所满足的两个重要方程：Gauss 方程与 Codazzi 方程。

== 9.1　向量场的导数

设 $f : M -> RR^3$ 是 $RR^3$ 中具有单位法向量 $N : M -> RR^3$ 的正则曲面。设 $Y in Gamma(T M)$ 是 $M$ 上的光滑向量场，$p in M$，$X in T_p M$。则沿 $X$ 方向对 $0 = chevron.l N, d f(Y) chevron.r$ 求导，得到
  $ 0 &= dif_X chevron.l N, d f(Y) chevron.r \
    &= chevron.l d f(A X), d f(Y) chevron.r + chevron.l N, dif_X d f(Y) chevron.r. $
固定点 $p in M$，每个向量 $bold(v) in RR^n$ 都可以唯一分解为
$ bold(v) = lambda N + d f(Z) $
其中 $lambda in RR$，$Z in T_p M$。向量 $lambda N$ 称为 $bold(v)$ 的*法向部分*，$d f(Z)$ 称为 $bold(v)$ 的*切向部分*。在我们的情形中，$dif_X d f(Y)$ 的法向部分等于 $-chevron.l A X, Y chevron.r N$。切向部分形如 $d f(Z)$，其中 $Z in T_p M$ 记作 $(nabla Y)(X)$ 或 $nabla_X Y$。这给出
$ dif_X d f(Y) = -chevron.l A X, Y chevron.r N + d f(nabla_X Y). $
我们留给读者证明映射 $Y |-> nabla Y$ 是线性的。

#defn("9.1")[
  把向量场 $Y$ 对应到自同态场 $nabla Y$ 的线性映射 $nabla : Gamma(T M) -> Gamma("End" T M)$ 称为 $f$ 的*Levi-Civita 联络*。
]

$nabla_X Y$ 可以解释为向量场 $Y$ 沿 $X$ 方向的方向导数（图 9.1）。

#fig("9.1", [两个向量场 $X, Y in Gamma(T M)$。], width: 72%)

下面是 Levi-Civita 联络的一些有用性质：

#thm("9.2")[
  设 $X, Y, Z$ 是 $M$ 上的向量场，$lambda : M -> RR$ 是光滑函数。则
  #romlist(
    [$nabla_X (lambda Y) = (dif_X lambda) Y + lambda nabla_X Y$；],
    [$dif_X chevron.l Y, Z chevron.r = chevron.l nabla_X Y, Z chevron.r + chevron.l Y, nabla_X Z chevron.r$。],
  )
]

#proofbox[
  等式 (i) 留作练习。对于等式 (ii)，有
  $ dif_X chevron.l Y, Z chevron.r &= dif_X chevron.l d f(Y), d f(Z) chevron.r \
    &= chevron.l dif_X d f(Y), d f(Z) chevron.r + chevron.l d f(Y), dif_X d f(Z) chevron.r \
    &= chevron.l d f(nabla_X Y), d f(Z) chevron.r + chevron.l d f(Y), d f(nabla_X Z) chevron.r \
    &= chevron.l nabla_X Y, Z chevron.r + chevron.l Y, nabla_X Z chevron.r. $
  #h(1fr) □
]

我们也可以用 $nabla$ 定义自同态场（定义 6.19）的方向导数：

#thm("9.3")[
  若 $B$ 是 $M$ 上的光滑自同态场，$X in Gamma(T M)$ 是向量场，则存在 $M$ 上唯一的光滑自同态场 $(nabla_X B)$，使得对所有 $Y in Gamma(T M)$ 有下述 Leibniz 法则：
  $ nabla_X(B Y) = (nabla_X B) Y + B(nabla_X Y). $
]

#proofbox[
  定义 $C$ 为 $M$ 上唯一满足
  $ C U = nabla_X(B U) - B nabla_X U, quad C V = nabla_X(B V) - B nabla_X V $
  的自同态场。显然，若自同态场 $nabla_X B$ 存在，它必等于 $C$。这证明了唯一性部分。为证存在性，只需证明 $C$ 具有我们所声称的 $nabla_X B$ 的性质。把 $Y$ 写成 $U$ 与 $V$ 的线性组合：
  $ Y = a U + b V. $
  则由定理 9.2，
  $ nabla_X(B Y) &= nabla_X(a B U + b B V) = (dif_X a) B U + a nabla_X(B U) + (dif_X b) B V + b nabla_X(B V) \
    &= (dif_X a) B U + a(C U + B nabla_X U) + (dif_X b) B V + b(C V + B nabla_X V) \
    &= C Y + B nabla_X Y. $
  #h(1fr) □
]

满足 $nabla B = 0$ 的光滑自同态场 $B$ 称为*平行的*。

#thm("9.4")[
  设 $X, Y, Z$ 是 $M$ 上的向量场，$lambda : M -> RR$ 是光滑函数。则
  #romlist(
    [$nabla_X(J Y) = J nabla_X Y$；],
    [$dif_X "det"(Y, Z) = "det"(nabla_X Y, Z) + "det"(Y, nabla_X Z)$。],
  )
]

#proofbox[
  对于等式 (i)，选取正定向标准正交向量场 $E_1, E_2 in Gamma(T M)$。于是 $J E_1 = E_2$，$J E_2 = -E_1$，且任意 $W in Gamma(T M)$ 可写为 $W = beta E_1 + delta E_2$。则对 $Z in Gamma(T M)$，
  $ nabla_Z(J W) &= nabla_Z(beta E_2 - delta E_1) \
    &= (dif_Z beta) E_2 + beta nabla_Z E_2 - (dif_Z delta) E_1 - delta nabla_Z E_1, $
  其中最后一步使用了定理 9.2 的等式 (ii)。此外，
  $ J nabla_Z W &= J((dif_Z beta) E_1 + beta nabla_Z E_1 + (dif_Z delta) E_2 + delta nabla_Z E_2) \
    &= (dif_Z beta) E_2 + beta J nabla_Z E_1 - (dif_Z delta) E_1 + delta J nabla_Z E_2. $
  令 $omega(Z) := chevron.l nabla_Z E_1, E_2 chevron.r$，并注意到 $J$ 为 $90 degree$ 旋转，可得
  $ nabla_Z(J W) = (dif_Z beta) E_2 - beta omega(Z) E_1 - (dif_Z delta) E_1 - delta omega(Z) E_2 = J nabla_Z W. $
  在物理学中，1-形式 $omega$ 称为标准正交基 $E_(1,p), E_(2,p) in T_p M$ 沿 $Z_p in T_p M$ 方向的*角速度*。

  现在等式 (ii) 可由
  $ dif_X "det"(Y, Z) &= dif_X chevron.l J Y, Z chevron.r = chevron.l nabla_X(J Y), Z chevron.r + chevron.l J Y, nabla_X Z chevron.r \
    &= chevron.l J(nabla_X Y), Z chevron.r + chevron.l J Y, nabla_X Z chevron.r \
    &= "det"(nabla_X Y, Z) + "det"(Y, nabla_X Z) $
  推出。 #h(1fr) □
]

#remark("9.5")[
  注意，定理 9.2 中的等式以及定理 9.4 中的第二个等式都具有 Leibniz 法则的风格。
]

#thm("9.6")[
  对坐标向量场，有
  $ nabla_U V = nabla_V U. $
]

#proofbox[
  只需观察
  $ -chevron.l A U, V chevron.r N + d f(nabla_U V) &= f_(v u) = f_(u v) \
    &= -chevron.l A V, U chevron.r N + d f(nabla_V U) $
  的切向部分。 #h(1fr) □
]

== 9.2　Gauss 方程与 Codazzi 方程

曲面 $f : M -> RR^3$ 的形状算子 $A$ 的导数 $nabla A$（由定理 9.3 定义）有一个重要的对称性质：

#thm("9.7（Codazzi 方程）")[
  对所有向量场 $X, Y in Gamma(T M)$，*Codazzi 方程*成立：
  $ (nabla_X A) Y = (nabla_Y A) X. $
]

#proofbox[
  可以把 $X$ 与 $Y$ 写成 $U$ 与 $V$ 的线性组合（系数为函数）。若相应地展开方程两边，可见只需考虑 $X = U$ 与 $Y = V$ 的特殊情形。此时，由 $N$ 的偏导数可交换，
  $ -chevron.l A U, A V chevron.r N + d f(nabla_U(A V)) &= dif_U d f(A V) = dif_U dif_V(N) = dif_V dif_U(N) \
    &= dif_V d f(A U) = -chevron.l A V, A U chevron.r N + d f(nabla_V(A U)) $
  的法向部分自动相等，而切向部分正好给出所需结论。 #h(1fr) □
]

形状算子 $A$ 与 Levi-Civita 联络 $nabla$ 之间还有另一个重要关系，即所谓的 Gauss 方程：

若 $h : M -> RR^k$ 是光滑函数，则 $h$ 的偏导数可交换，即
$ dif_U dif_V h - dif_V dif_U h = 0. $
对向量场而言这不再成立，而向量场“偏导数”交换的失败由 $f$ 的高斯曲率决定：

#thm("9.8（Gauss 方程）")[
  对任意向量场 $Z in Gamma(T M)$，*Gauss 方程*成立：
  $ nabla_U nabla_V Z - nabla_V nabla_U Z = -K "det"(U, V) J Z, $
  其中 $K = "det" A$ 是 $f$ 的高斯曲率。
]

#proofbox[
  只收集
  $ &dif_U(-chevron.l A V, Z chevron.r N + d f(nabla_V Z)) \
    &= dif_U dif_V d f(Z) = dif_V dif_U d f(Z) \
    &= dif_V(-chevron.l A U, Z chevron.r N + d f(nabla_U Z)) $
  中正交于 $N$ 的项，得到
  $ -chevron.l A V, Z chevron.r A U + nabla_U nabla_V Z = -chevron.l A U, Z chevron.r A V + nabla_V nabla_U Z. $
  在定理 6.24 中把 $A U$ 代入 $X$、$A V$ 代入 $Y$，并利用
  $ "det"(A U, A V) = "det" A "det"(U, V), $
  即得所需等式。 #h(1fr) □
]

== 9.3　绝妙定理

下面的定理归功于高斯。他称其为“Theorema Egregium”，意思是“最卓越的定理”。

#thm("9.9（Theorema Egregium）")[
  假设曲面 $f, tilde(f) : M -> RR^3$ 在 $M$ 上诱导相同的黎曼度量。则 $f$ 与 $tilde(f)$ 具有相同的高斯曲率 $K : M -> RR$。
]

#proofbox[
  由 Gauss 方程（定理 9.8），只需证明若 $f$ 与 $tilde(f)$ 在 $M$ 上诱导相同的黎曼度量，则它们也诱导相同的 Levi-Civita 联络。这又由定理 9.10 推出。 #h(1fr) □
]

#thm("9.10")[
  假设曲面 $f, tilde(f) : M -> RR^3$ 在 $M$ 上诱导相同的黎曼度量。则 $f$ 与 $tilde(f)$ 的 Levi-Civita 联络相同。
]

#proofbox[
  我们证明 $f$ 在 $M$ 上诱导的 Levi-Civita 联络 $nabla$ 已完全由诱导度量 $chevron.l dot, dot chevron.r_f$ 决定。由定理 9.6 与定理 9.2 的第二个等式，
  $ chevron.l nabla_U U, U chevron.r &= 1/2 dif_U chevron.l U, U chevron.r, \
    quad chevron.l nabla_U U, V chevron.r &= dif_U chevron.l U, V chevron.r - chevron.l U, nabla_U V chevron.r \
    &= dif_U chevron.l U, V chevron.r - chevron.l U, nabla_V U chevron.r \
    &= dif_U chevron.l U, V chevron.r - 1/2 dif_V chevron.l U, U chevron.r, $
  $ chevron.l nabla_U V, U chevron.r &= chevron.l nabla_V U, U chevron.r = 1/2 dif_V chevron.l U, U chevron.r, \
    quad chevron.l nabla_U V, V chevron.r &= 1/2 dif_U chevron.l V, V chevron.r. $
  因此 $nabla_U U$ 与 $nabla_U V = nabla_V U$ 完全确定；类似计算也确定 $nabla_V V$。所以，仅凭 $chevron.l dot, dot chevron.r_f$ 的知识，$nabla U$ 与 $nabla V$ 就完全确定。再由定理 9.2 的第一个等式，对任意向量场 $Y = b_1 U + b_2 V$，$nabla Y$ 也被确定。 #h(1fr) □
]

图 9.2 揭示了图 6.6 中光滑化十二面体上的皮革片为何卡住。

#fig("9.2", [由绝妙定理，皮革片的任何等距运动都必须保持高斯曲率（以颜色表示），所以皮革片无法滑动。], width: 72%)
