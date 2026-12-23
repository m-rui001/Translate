#import "../template.typ": *

= 第 10 章　总高斯曲率

若知道平面曲线 $gamma : [a,b] -> RR^2$ 在其端点附近的部分，就知道它的总曲率 $integral_a^b kappa d s$ 直到 $2 pi$ 的整数倍。这由第 3 章的结果推出。这里我们证明三维空间中曲面 $f : M -> RR^3$ 的类似结果：若知道 $f$ 在 $M$ 边界附近的部分，就知道它的总高斯曲率 $integral_M K "det"$ 直到 $2 pi$ 的整数倍。不过与平面曲线的情形不同，这里涉及的整数已经完全由 $M$ 的拓扑决定。

== 10.1　曲面上的曲线

#defn("10.1")[
  设 $f : M -> RR^3$ 是具有单位法向量场 $N$ 的曲面，$gamma : [a,b] -> M$ 是 $M$ 中的曲线。则偶对 $(gamma, f)$ 称为*曲面 $f$ 上的曲线*。空间曲线
  $ tilde(gamma) = f compose gamma $
  称为 $(gamma, f)$ 的*迹*。$(gamma, f)$ 的速度定义为 $|tilde(gamma)'|$，相应地，函数 $g : [a,b] -> RR^k$ 关于弧长的导数理解为
  $ (d g)/(d s) := (g')/(|tilde(gamma)'|). $
  $tilde(gamma)$ 的单位切向量 $tilde(T)$ 称为 $(gamma, f)$ 的单位切向量，沿 $tilde(gamma)$ 的单位法向量场
  $ tilde(N) = N compose gamma $
  称为 $(gamma, f)$ 的*曲面法向量*。沿 $tilde(gamma)$ 的单位法向量场
  $ tilde(B) = tilde(T) times tilde(N) $
  称为 $(gamma, f)$ 的*副法向量*。
]

若 $(gamma, f)$ 是曲面 $f$ 上的曲线，则如上定义的 $(tilde(gamma), tilde(N))$ 将是定义 5.11 意义下的标架曲线。

#defn("10.2")[
  若 $(gamma, f)$ 是曲面 $f$ 上的曲线，且 $tilde(T), tilde(N), tilde(B)$ 如定义 10.1 所定义，则：
  #romlist(
    [$(gamma, f)$ 的*法曲率*定义为 $kappa_n = chevron.l tilde(N)', tilde(T) chevron.r$。],
    [$(gamma, f)$ 的*测地曲率*定义为 $kappa_g = chevron.l tilde(B)', tilde(T) chevron.r$。],
    [$(gamma, f)$ 的*测地挠率*定义为 $tau = chevron.l tilde(N)', tilde(B) chevron.r$。],
  )
]

传统上，曲面 $f$ 上使上述某个量为零的曲线有专门名称（见图 10.1）：

#fig("10.1", [环面上的渐近线（上）、测地线（中）与曲率线（下）。], width: 62%)

#defn("10.3")[
  设 $(gamma, f)$ 是曲面 $f : M -> RR^3$ 上的曲线。则：
  #romlist(
    [若法曲率 $kappa_n$ 为零，则称 $(gamma, f)$ 为*渐近线*；],
    [若测地曲率 $kappa_g$ 为零，则称 $(gamma, f)$ 为*测地线*；],
    [若测地挠率 $tau$ 为零，则称 $(gamma, f)$ 为*曲率线*。],
  )
]

#remark("10.4")[
  图 10.1 中的测地线很好地说明：测地线局部极小化长度，但整体上未必是两点之间最短路径。
]

== 10.2　Gauss–Bonnet 定理

设 $M subset RR^2$ 是具有光滑边界的紧区域。由定义 6.1 以及围绕图 8.5 的论证，边界 $partial M$ 的 $n$ 个分支中的每一个都可以用闭曲线 $gamma_j : [0, 2 pi] -> M$ 参数化。给定曲面 $f : M -> RR^3$，我们通过把测地曲率 $kappa_g$ 沿曲面上相应曲线 $(gamma_j, f)$ 的积分求和，定义边界 $partial M$ 的*总测地曲率*（定义 10.1 与 10.2）：
$ integral_(partial M) kappa_g := sum_(j=1)^n integral_(gamma_j) kappa_g d s. $

#defn("10.5")[
  设 $M subset RR^2$ 是具有光滑边界、有 $k$ 个连通分支与 $n$ 条边界曲线的区域。则
  $ chi(M) := 2 k - n $
  称为 $M$ 的*欧拉示性数*。
]

#thm("10.6（Gauss–Bonnet 定理）")[
  设 $M subset RR^2$ 是具有光滑边界、有 $k$ 个连通分支的紧区域，边界 $partial M$ 有 $n$ 个分支。设 $f : M -> RR^3$ 是曲面，$K : M -> RR$ 是它的高斯曲率，$"det"$ 是它的面积形式。则
  $ integral_M K "det" + integral_(partial M) kappa_g d s = 2 chi(M). $
]

在证明定理之前，注意我们总可以选取满足 $chevron.l Z, Z chevron.r = 1$ 的向量场 $Z in Gamma(T M)$，例如取 $Z = 1/(|U|) U$。此外，我们将利用下面有用的观察。

#lem("10.7")[
  设 $M subset RR^2$ 是具有光滑边界的紧区域，$gamma : [-pi, pi] -> RR^2$ 是 $M$ 的一条边界曲线的参数化，$Z in Gamma(T M)$ 是满足 $chevron.l Z, Z chevron.r = 1$ 的向量场。则存在光滑函数 $alpha : RR -> RR$，使得对某个 $ell in ZZ$ 有 $alpha(x + 2 pi) = alpha(x) + 2 pi ell$，且
  $ T = cos(alpha) Z compose gamma + sin(alpha) J Z compose gamma, $
  其中 $T = 1/sqrt((chevron.l gamma', gamma' chevron.r)) gamma'$ 是 $gamma$ 的单位切向量。
]

#proofbox[
  对每个 $x in [-pi, pi]$，可选取 $alpha(x) in RR$ 使得
  $ T(x) = cos(alpha(x)) Z compose gamma(x) + sin(alpha(x)) J Z compose gamma(x). $
  由于边界曲线的光滑性，局部地可以光滑地选取 $alpha$。因此 $omega := alpha'$ 定义良好，从而可以安全地定义
  $ alpha(x) = alpha(0) + integral_0^x omega. $
  特别地，
  $ integral_(-pi)^pi omega = alpha(pi) - alpha(-pi) = 2 pi ell $
  对某个 $ell in ZZ$ 成立，这恰好是曲线
  $ vec(chevron.l gamma', Z compose gamma chevron.r, chevron.l gamma', J Z compose gamma chevron.r) : [-pi, pi] -> RR^2 $
  的切向绕数，记作 $ell(Z, chevron.l dot, dot chevron.r)$。 #h(1fr) □
]

#lem("10.8")[
  $ell(Z, chevron.l dot, dot chevron.r)$ 与所选度量无关。
]

#proofbox[
  设 $chevron.l dot, dot chevron.r^tilde$ 是任意另一个度量。则对任意 $t in [0,1]$，$chevron.l dot, dot chevron.r_t := (1-t) chevron.l dot, dot chevron.r + t chevron.l dot, dot chevron.r^tilde$ 仍是黎曼度量。由于 $ell$ 是整数且连续依赖于 $t$，它是常数，因此 $ell(Z, chevron.l dot, dot chevron.r) = ell(Z, chevron.l dot, dot chevron.r^tilde)$。 #h(1fr) □
]

#thm("10.9")[
  设 $M subset RR^2$ 是具有光滑边界、有 $k$ 个连通分支和 $n$ 条边界曲线的紧区域。设 $gamma_1, dots, gamma_n$ 是 $M$ 的 $n$ 条边界曲线的闭参数化，$ell_1, dots, ell_n$ 是 $gamma_1, dots, gamma_n$ 关于单位向量场 $Z in Gamma(T M)$ 的切向绕数。则
  $ sum_(j=1)^n ell_j(Z) = chi(M). $
]

#proofbox[
  不妨设 $chevron.l dot, dot chevron.r = chevron.l dot, dot chevron.r_(RR^2)$。对 $j = 1, dots, n$，记 $gamma_j$ 的切向绕数为 $ell_j(Z)$。则要么 $ell_j(Z) = 1$（若 $gamma_j$ 参数化 $M$ 某个分支的外边界），要么 $ell_j(Z) = -1$。由于有 $k$ 个分支与 $n - k$ 个内边界，有
  $ sum_(j=1)^n ell_j(Z) = k - (n - k) = 2 k - n = chi(M). $
  #h(1fr) □
]

#proofbox[
  选取满足 $chevron.l Z, Z chevron.r = 1$ 的向量场 $Z in Gamma(T M)$，并定义 1-形式 $eta in Omega^1(M)$：
  $ eta(X) = chevron.l nabla_X Z, J Z chevron.r. $
  把 $eta(X)$ 看作 $Z$ 沿 $X$ 方向的旋转速度。由 $chevron.l nabla_X Z, Z chevron.r = 0$（这来自对 $chevron.l Z, Z chevron.r = 1$ 求导）以及 $Z, J Z$ 构成 $T_p M$ 的正定向基，必有
  $ nabla_X Z = eta(X) J Z. $
  利用此式、定理 9.2 的 (ii)、Gauss 方程（定理 9.8）以及定理 9.4 的 (i)，得到
  $ d eta(U, V) &= dif_U eta(V) - dif_V eta(U) \
    &= chevron.l nabla_U nabla_V Z, J Z chevron.r + chevron.l nabla_V Z, J nabla_U Z chevron.r \
    &quad - chevron.l nabla_V nabla_U Z, J Z chevron.r - chevron.l nabla_U Z, J nabla_V Z chevron.r \
    &= chevron.l nabla_U nabla_V Z, J Z chevron.r - chevron.l nabla_V nabla_U Z, J Z chevron.r = -K "det"(U, V), $
  因此
  $ d eta = -K "det". $
  特别地，这意味着 $d eta$ 与 $Z$ 的选取无关。因此 Stokes 定理蕴涵
  $ -integral_M K "det" = integral_(partial M) eta. $
  对每个边界分支，$tilde(gamma)_j := f compose gamma_j$ 的测地曲率可以表示为 $kappa_j := chevron.l tilde(T)_j', tilde(N) times tilde(T)_j chevron.r$。于是，利用
  $ (d f(Z compose gamma))' = -chevron.l A gamma', Z compose gamma chevron.r tilde(N) + d f(nabla_(gamma') Z compose gamma), $
  有
  $ kappa_j &= chevron.l tilde(T)_j', tilde(N) times tilde(T) chevron.r = chevron.l (d f(T_j))', tilde(N) times d f(T) chevron.r \
    &= alpha' + eta(gamma'). $
  综合起来，得到
  $ integral_(partial M) kappa_g &= sum_(j=1)^n integral_(gamma_j) kappa_j = sum_(j=1)^n integral_(gamma_j) (alpha' + eta) \
    &= 2 pi sum_(j=1)^n ell_j(Z) + integral_(partial M) eta \
    &= 2 pi chi(M) - integral_M K "det". $
  #h(1fr) □
]

相当引人注目的是，总高斯曲率（按 $integral_M K "det"$ 的意义）完全由 $f$ 在 $M$ 边界附近的几何决定（见图 10.2）。

#fig("10.2", [即使不知道圆顶锥在尖端附近的形状（只有用显微镜才能看到），高斯曲率的积分也可以由圆锥的张角推出。], width: 66%)

#example("10.10")[
  设 $M$ 是一个圆盘，$f$ 把它映到半径为 $r > 0$ 的圆球面的上半部分。则边界曲线位于赤道上，而赤道已知是测地线，即 $kappa_g = 0$。因此 Gauss–Bonnet 定理给出
  $ integral_M K "det" = 1/r^2 cal(A)(f(M)) = 2 pi. $
]

#example("10.11")[
  若 $M$ 是圆环，$f$ 把它映到圆柱面上，则 $chi(M) = 0$ 且 $K = 0$，所以 Gauss–Bonnet 公式给出
  $ integral_(partial M) kappa_g d s = 0. $
]

== 10.3　曲面上的平行移动

在第 5.1 节中，我们研究了具有单位切向量 $T$ 的曲线 $gamma : [a,b] -> RR^3$ 的法输运 $cal(P) : T(a)^perp -> T(b)^perp$。仔细观察可知，为了定义 $cal(P)$，只需要光滑映射 $T : [a,b] -> S^2$。因此，给定曲面 $f : M -> RR^3$ 与光滑映射 $gamma : [a,b] -> M$，我们可以用同样的策略把切向量 $W in T_(gamma(a)) M$ 输运为切向量 $cal(P)(W) in T_(gamma(b)) M$：

#defn("10.12")[
  设 $f : M -> RR^3$ 是具有单位法向量场 $N$ 的曲面，$gamma : [a,b] -> M$ 是光滑映射。定义 $tilde(N) : [a,b] -> S^2$ 为
  $ tilde(N) := N compose gamma, $
  并对 $W in T_(gamma(a)) M$ 定义*平行移动映射* $cal(P)_gamma(W) in T_(gamma(b)) M$，使得
  $ d f(cal(P)(W)) := Z(b), $
  其中 $Z : [a,b] -> RR^3$ 是初值问题
  $ Z(a) = d f(W), quad Z' = -chevron.l Z, tilde(N)' chevron.r tilde(N) $
  的解。$tilde(N)$ 在这里所起的作用与 $T$ 在第 5.1 节中的作用完全相同。因此，出于与第 5.1 节相同的理由，有 $chevron.l Z, tilde(N) chevron.r = 0$，并且对所有 $x in [a,b]$，向量 $Z(x)$ 确实是 $d f(T_(gamma(x)) M)$ 的元素。此外，
  $ cal(P)_gamma : T_(gamma(a)) M -> T_(gamma(b)) M $
  是关于 $f$ 诱导在 $T_(gamma(a)) M$ 与 $T_(gamma(b)) M$ 上的度量的保定向正交映射。
]

导数 $Z'(x)$ 是 $N(gamma(x))$ 的倍数，因此它在 $d f(T_(gamma(x)) M)$ 中没有分量。按照第 9.1 节（Levi-Civita 联络）的精神，那里向量场 $Y$ 的导数 $nabla_X Y$ 是用 $dif_X(d f(Y))$ 的切向分量定义的，这意味着 $cal(P)$ 可以看作沿 $gamma$ 的平行移动。

设想一个单摆在曲面 $f : M -> RR^3$ 的某点摆动，重力方向背离曲面的单位法向量。假设我们沿路径 $f compose gamma$ 输运摆动的单摆，其中 $gamma : [a,b] -> M$ 是光滑映射，且单摆初始摆动的平面由 $d f(W)$ 给出，$W in T_(gamma(a)) M$ 是关于诱导度量的单位向量。物理学告诉我们，当单摆到达 $f(gamma(b))$ 时，其摆动平面将由单位向量 $d f(cal(P)(W))$ 给出。

在 $f$ 参数化地球表面、运动 $gamma$ 对应地球自转的特殊情形下，这个效应可以通过实验验证，并被称为傅科摆（见图 10.3）。

#fig("10.3", [1851 年，莱昂·傅科建造傅科摆来演示地球自转（左）。这一现象可以用平行移动的概念理解：切向量沿纬线圆被输运（右）。], width: 76%)

与第 5.1 节一样，若选取（关于诱导度量的）单位向量 $W_a in T_(gamma(a)) M$ 与 $W_b in T_(gamma(b)) M$，则可以用一个角度 $cal(P)_W in RR slash (2 pi ZZ)$ 来度量沿 $gamma$ 的平行移动。对闭曲线 $gamma$，只要确保 $W_a = W_b$，这个角度就与 $W_a$、$W_b$ 的选取无关。在 $gamma$ 参数化 $M$ 的边界 $partial M$ 的特殊情形下，这个角度可以用 $f$ 的总高斯曲率表示（见图 10.4）。

#fig("10.4", [切向量沿正高斯曲率曲面上闭曲线的平行移动（左），以及沿负高斯曲率曲面边界的平行移动（右）。], width: 74%)

#thm("10.13")[
  假设 $f : M -> RR^3$ 是曲面，且 $M$ 只有一条由曲线 $gamma : [a,b] -> M$ 参数化的边界分支。则 $gamma$ 的*单值角*满足
  $ cal(M)(gamma) equiv integral_M K "det" quad (mod 2 pi ZZ), $
  其中 $K$ 是 $f$ 的高斯曲率。
]

#proofbox[
  不妨设 $gamma$ 关于诱导度量具有单位速度，因此 $tilde(T) := tilde(gamma)'$ 是 $tilde(gamma) := f compose gamma$ 的单位切向量场。定义 $tilde(N) := N compose gamma$，其中 $N$ 是 $f$ 的单位法向量场。设 $W$ 与 $Z$ 如定义 10.12 所定义。则存在光滑函数 $alpha : [a,b] -> RR$ 使得
  $ Z = cos alpha tilde(T) + sin alpha tilde(N) times tilde(T). $
  记标架曲线 $(tilde(gamma), tilde(N))$ 的副法曲率为 $kappa_g = chevron.l tilde(T)', tilde(N) times tilde(T) chevron.r$。因为 $Z'$ 是法向的，有
  $ 0 = chevron.l Z', tilde(N) times Z chevron.r = alpha' + kappa_g. $
  最后，由 Gauss–Bonnet 定理 10.6，
  $ cal(M)(gamma) &equiv alpha(b) - alpha(a) = integral_a^b alpha' = -integral_a^b kappa_g \
    &equiv integral_M K "det" quad (mod 2 pi ZZ). $
  #h(1fr) □
]
