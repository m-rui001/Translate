#import "../template.typ": *
#import "../cetzfigs.typ": cetz21, cetz22

= 第 2 章　曲线的变分

许多重要的特殊曲线 $gamma$ 都是通过极小化某个变分能量 $E(gamma)$ 得到的。例如，$E(gamma)$ 可以是长度与弯曲能量的线性组合，此时该曲线称为*弹性曲线*。我们不仅关心极小值，也关心不稳定的能量平衡态——可能在诸如把曲线在其端点附近固定之类的约束之下。本章我们建立变分法的基础。特别地，这将使我们能够深入研究弹性曲线。除直线与圆之外，它们是 $RR^n$ 中最重要的特殊曲线。

== 2.1　曲线的单参数族

在许多场合，我们不仅要处理单条曲线 $gamma : [a,b] -> RR^n$，还要处理整族的单参数曲线族 $t |-> gamma_t$。

#defn("2.1")[
  设对每个 $t in [t_0,t_1]$，$g_t : [a,b] -> RR^k$ 是光滑映射。若映射
  $ [a,b] times [t_0,t_1] -> RR^k, quad (x,t) |-> g_t(x) $
  是光滑的（一如往常，按注 1.2 的意义），则称单参数映射族 $t in [t_0,t_1], t |-> g_t$ 是*光滑的*。
]

给定光滑的单参数映射族
$ t |-> (g_t : [a,b] -> RR^k), quad t in [t_0,t_1], $
映射
$ t |-> g_t' $
也是光滑的单参数映射族 $g_t' : [a,b] -> RR^k$。对 $t |-> dot(g)_t$ 同样成立，其中 $dot(g)_t : [a,b] -> RR^k$ 定义为
$ dot(g)_t(x) := (d)/(d tau)|_(tau=t) g_tau(x). $
点导数与撇导数只是偏导数，因此根据施瓦茨定理，它们可交换：

#thm("2.2")[
  对于光滑的单参数映射族 $t |-> g_t$，其中 $g_t : [a,b] -> RR^k$，我们有
  $ (g')^dot == (dot(g))'. $
]

在我们的语境中，映射的单参数族主要作为单个映射 $g : [a,b] -> RR^k$ 的变分出现：

#defn("2.3")[
  若 $t_0 < 0 < t_1$ 且 $g_0 = g$，则称从 $M$ 到 $RR^k$ 的光滑单参数映射族 $t |-> g_t$ 是光滑映射 $g : M -> RR^k$ 的*变分*。在这种语境下，我们也使用记号
  $ dot(g) := dot(g)_0. $
]

我们主要关心的是曲线 $gamma : [a,b] -> RR^n$ 的变分（以及单位切向量、长度等导出量的相应变分）：

#defn("2.4")[
  对于曲线 $gamma : [a,b] -> RR^n$ 的变分 $t |-> gamma_t$，映射
  $ Y := dot(gamma) : [a,b] -> RR^n $
  称为它的*变分向量场*。
]

设我们有曲线的光滑单参数族 $t |-> gamma_t$，其中 $gamma_t : [a,b] -> RR^n$，即对所有 $x in [a,b]$ 和所有 $t in [t_0,t_1]$ 都有 $gamma_t'(x) != 0$。那么（仅为直观起见，无需进一步的形式定义）可以把这族曲线看成从 $[t_0,t_1]$ 到所有曲线 $gamma : [a,b] -> RR^n$ 所成空间 $cal(M)$ 的光滑映射。向量 $dot(gamma)_t in C^infinity([a,b], RR^n)$ 便可视为该映射在时刻 $t$ 的“速度向量”（见图 2.1）。

#figc("2.1", [曲线 $gamma$ 的变分可以解释为到所有曲线 $gamma : [a,b] -> RR^n$ 所成空间 $cal(M)$ 的映射。], cetz21(), width: 84%)

#remark("2.5")[
  在整本书中，我们只把 $C^infinity([a,b], RR^k)$（以及曲面语境中的类似空间）当作向量空间，并仅使用线性代数中的概念。因此，例如我们的确会使用欧氏内积
  $ chevron.l chevron.l g, h chevron.r chevron.r := integral_a^b chevron.l g, h chevron.r, $
  但绝不会在 $C^infinity([a,b], RR^k)$ 上赋予任何拓扑。这意味着，如果试图用泛函分析的概念来解释我们所说的内容，就会感到困惑。那些概念在微分几何中有重要应用，但本书完全没有用到它们。
]

== 2.2　长度与弯曲能量的变分

给定曲线 $gamma : [a,b] -> RR^n$ 的变分 $t |-> gamma_t$，我们要确定 $ (d)/(d t)|_(t=0) cal(L)(gamma_t) $ 与 $ (d)/(d t)|_(t=0) cal(B)(gamma_t) $。先计算这些积分的被积函数对时间的导数：

#thm("2.6")[
  设 $t |-> gamma_t$ 是曲线 $gamma : [a,b] -> RR^n$ 的变分，其变分向量场为 $Y : [a,b] -> RR^n$，曲线的速度为 $v = (d s)/(d t)$，单位切向量场为 $T$。则 $d s$ 的变分为
  $ dot(d s) = chevron.l (d Y)/(d s), T chevron.r d s. $
]

#proofbox[
  将等式 $v_t = |gamma_t'|$ 在 $t=0$ 处对 $t$ 求导，得到
  $ dot(v) = (chevron.l dot(gamma)', gamma' chevron.r)/v = chevron.l (Y')/v, gamma' chevron.r = chevron.l (d Y)/(d s), T chevron.r d s. $
  #h(1fr) □
]

在继续计算弯曲能量被积函数的变化率之前，请注意：与偏导数的情形不同，对于单参数族 $t |-> gamma_t$，对 $t$ 的导数与对弧长的导数并不交换：

#thm("2.7")[
  设 $t |-> gamma_t$ 是曲线 $gamma : [a,b] -> RR^n$ 的变分，其变分向量场为 $Y : [a,b] -> RR^n$，曲线速度为 $v = (d s)/(d t)$。则对任意单参数函数族 $t |-> g_t$，其中 $g_t : [a,b] -> RR^k$ 且 $g_0 =: g$，有
  $ ( (d g)/(d s) )dot = (d dot(g))/(d s) - chevron.l (d Y)/(d s), T chevron.r (d g)/(d s). $
]

#proofbox[
  由定理 2.6，
  $ ( (d g)/(d s) )dot = ((g')/v)dot = ((g')dot)/v - (chevron.l (d Y)/(d s), T chevron.r v)/v^2 g' = (d dot(g))/(d s) - chevron.l (d Y)/(d s), T chevron.r (d g)/(d s). $
  #h(1fr) □
]

#thm("2.8")[
  给定曲线 $gamma : [a,b] -> RR^n$ 的变分 $t |-> gamma_t$，其变分向量场为 $Y : [a,b] -> RR^n$，速度为 $v = (d s)/(d t)$。则弯曲能量密度的相应变分为
  $ (1/2 chevron.l (d T)/(d s), (d T)/(d s) chevron.r d s)dot = (chevron.l (d^2 Y)/(d s^2), (d T)/(d s) chevron.r - 3/2 chevron.l (d Y)/(d s), T chevron.r chevron.l (d T)/(d s), (d T)/(d s) chevron.r) d s. $
]

#proofbox[
  对 $g = gamma$ 应用题 2.7，得到
  $ dot(T) = (d Y)/(d s) - chevron.l (d Y)/(d s), T chevron.r T. $
  利用此式、定理 2.6、$chevron.l T, T chevron.r = 1$ 蕴涵 $chevron.l (d T)/(d s), T chevron.r = 0$，以及对 $g = T$ 应用题 2.7，得到
  $ (1/2 chevron.l (d T)/(d s), (d T)/(d s) chevron.r d s)dot &= chevron.l dot((d T)/(d s)), (d T)/(d s) chevron.r d s + 1/2 chevron.l (d T)/(d s), (d T)/(d s) chevron.r dot(d s) \
  &= chevron.l (d^2 Y)/(d s^2) - chevron.l (d Y)/(d s), T chevron.r (d T)/(d s) - chevron.l (d Y)/(d s), T chevron.r (d T)/(d s) \
  &quad + (1/2 chevron.l (d T)/(d s), (d T)/(d s) chevron.r chevron.l (d Y)/(d s), T chevron.r) d s \
  &= (chevron.l (d^2 Y)/(d s^2), (d T)/(d s) chevron.r - 3/2 chevron.l (d Y)/(d s), T chevron.r chevron.l (d T)/(d s), (d T)/(d s) chevron.r) d s. $
  #h(1fr) □
]

下面定理的证明基于反复使用分部积分。

#thm("2.9")[
  给定曲线 $gamma : [a,b] -> RR^n$ 的变分 $t |-> gamma_t$，其变分向量场为 $Y : [a,b] -> RR^n$。则长度与弯曲能量的相应变分为
  $ (d)/(d t)|_(t=0) cal(L)(gamma_t) &= chevron.l Y, T chevron.r |_a^b - integral_a^b chevron.l Y, (d T)/(d s) chevron.r d s \
  (d)/(d t)|_(t=0) cal(B)(gamma_t) &= (chevron.l (d Y)/(d s), (d T)/(d s) chevron.r - chevron.l Y, (d^2 T)/(d s^2) + 3/2 chevron.l (d T)/(d s), (d T)/(d s) chevron.r T chevron.r)|_a^b \
  &quad + integral_a^b (chevron.l Y, (d^3 T)/(d s^3) + 3 chevron.l (d T)/(d s), (d^2 T)/(d s^2) chevron.r T + 3/2 chevron.l (d T)/(d s), (d T)/(d s) chevron.r (d T)/(d s) chevron.r) d s. $
]

#proofbox[
  由定理 2.8，
  $ (d)/(d t)|_(t=0) cal(L)(gamma_t) &= integral_a^b dot(d s) \
  &= integral_a^b chevron.l (d Y)/(d s), T chevron.r d s \
  &= integral_a^b ( (d)/(d s) chevron.l Y, T chevron.r - chevron.l Y, (d T)/(d s) chevron.r ) d s \
  &= chevron.l Y, T chevron.r |_a^b - integral_a^b chevron.l Y, (d T)/(d s) chevron.r d s. $

  $ (d)/(d t)|_(t=0) cal(B)(gamma_t) &= integral_a^b (1/2 chevron.l (d T)/(d s), (d T)/(d s) chevron.r d s)dot \
  &= integral_a^b (chevron.l (d^2 Y)/(d s^2), (d T)/(d s) chevron.r - 3/2 chevron.l (d Y)/(d s), T chevron.r chevron.l (d T)/(d s), (d T)/(d s) chevron.r) d s \
  &= integral_a^b ( (d)/(d s) chevron.l (d Y)/(d s), (d T)/(d s) chevron.r - chevron.l (d Y)/(d s), (d^2 T)/(d s^2) chevron.r - 3/2 (d)/(d s) (chevron.l Y, T chevron.r chevron.l (d T)/(d s), (d T)/(d s) chevron.r) \
  &quad + 3/2 chevron.l Y, (d T)/(d s) chevron.r chevron.l (d T)/(d s), (d T)/(d s) chevron.r + 3 chevron.l Y, T chevron.r chevron.l (d T)/(d s), (d^2 T)/(d s^2) chevron.r ) d s \
  &= integral_a^b ( (d)/(d s) (chevron.l (d Y)/(d s), (d T)/(d s) chevron.r - chevron.l Y, (d^2 T)/(d s^2) chevron.r - 3/2 chevron.l Y, T chevron.r chevron.l (d T)/(d s), (d T)/(d s) chevron.r) ) d s \
  &quad + integral_a^b ( chevron.l Y, (d^3 T)/(d s^3) + 3 chevron.l (d T)/(d s), (d^2 T)/(d s^2) chevron.r T + 3/2 chevron.l (d T)/(d s), (d T)/(d s) chevron.r (d T)/(d s) chevron.r ) d s \
  &= (chevron.l (d Y)/(d s), (d T)/(d s) chevron.r - chevron.l Y, (d^2 T)/(d s^2) + 3/2 chevron.l (d T)/(d s), (d T)/(d s) chevron.r T chevron.r)|_a^b \
  &quad + integral_a^b ( chevron.l Y, (d^3 T)/(d s^3) + 3 chevron.l (d T)/(d s), (d^2 T)/(d s^2) chevron.r T + 3/2 chevron.l (d T)/(d s), (d T)/(d s) chevron.r (d T)/(d s) chevron.r ) d s. $
  #h(1fr) □
]

== 2.3　长度与弯曲能量的临界点

为了定义并确定那些代表几何上有趣的变分泛函之平衡态的曲线，需要曲线的变分（定义 2.3）。泛函是定义在全体曲线 $gamma : [a,b] -> RR^n$ 所成空间 $cal(M)$（第 2.1 节中已引入）上的某些实值函数。

#defn("2.10")[
  假设对每条曲线 $gamma : [a,b] -> RR^n$ 都能指定一个实数 $cal(E)(gamma)$。若对曲线的每个光滑单参数族
  $ t |-> gamma_t, quad t in [t_0,t_1], quad gamma_t : [a,b] -> RR^n, $
  函数
  $ [t_0,t_1] -> RR, quad t |-> cal(E)(gamma_t) $
  都是光滑的，则称 $cal(E)$ 是*光滑泛函*。
]

在许多情形下，我们只想考虑那些在区间 $[a,b]$ 的边界附近保持曲线固定的变分（见图 2.2）。

#figc("2.2", [支集在内部的曲线 $gamma$ 的变分 $gamma_t$。], cetz22(), width: 84%)

#defn("2.11")[
  设 $gamma : [a,b] -> RR^n$ 是曲线。若存在 $epsilon > 0$，使得对所有 $x in [a, a + epsilon] ∪ [b - epsilon, b]$ 都有
  $ gamma_t(x) = gamma(x) quad "对所有" quad t in [t_0,t_1], $
  则称 $gamma$ 的变分 $t |-> gamma_t$（$t in [t_0,t_1]$）在 $[a,b]$ 的*内部具有支集*。
]

现在可以精确地说明我们所说的变分能量平衡态的含义：

#defn("2.12")[
  设 $cal(E)$ 是曲线空间 $gamma : [a,b] -> RR^n$ 上的光滑泛函。若对 $gamma$ 的所有在 $[a,b]$ 内部具有支集的变分 $t |-> gamma_t$ 都有
  $ (d)/(d t)|_(t=0) cal(E)(gamma_t) = 0, $
  则称曲线 $gamma : [a,b] -> RR^n$ 是 $cal(E)$ 的*临界点*。
]

我们把所有在 $[a,b]$ 内部具有支集（定义 A.4）的函数 $Y : [a,b] -> RR^n$ 所成空间
$ { Y : [a,b] -> RR^n "光滑" | Y|_([a, a + delta] ∪ [b - delta, b]) = 0 "对某个" delta > 0 } $
记为 $C_0^infinity((a,b), RR^n)$。

#thm("2.13")[
  对沿曲线 $gamma : [a,b] -> RR^n$ 的每个向量场 $Y : [a,b] -> RR^n$，都存在以 $Y$ 为变分向量场的变分 $t |-> gamma_t$。若 $Y$ 在 $[a,b]$ 内部具有支集，则变分 $t |-> gamma_t$ 也可以选得在 $[a,b]$ 内部具有支集。
]

#proofbox[
  定理 2.13 的证明留作练习。 #h(1fr) □
]

#remark("2.14")[
  对于长度泛函，我们可以不用内部支集的变分，而使用使两个端点都固定的变分。对于其他（涉及高阶导数的）变分问题，则必须把 $gamma$ 的更多导数（而不仅是函数值）在端点夹紧为固定值。另一方面，内部支集的变分总是有效，并给出等价的结果。
]

#thm("2.15")[
  在带有内积
  $ chevron.l chevron.l f, g chevron.r chevron.r := integral_a^b chevron.l f, g chevron.r $
  的向量空间 $C^infinity([a,b], RR^n)$ 中，只有零向量属于 $C_0^infinity((a,b), RR^n)$ 的正交补：
  $ C_0^infinity((a,b), RR^n)^perp = {0}. $
]

#proofbox[
  假设 $f in C^infinity([a,b], RR^n)$ 非零但属于正交补 $C_0^infinity((a,b), RR^n)^perp$。则存在 $x_0 in [a,b]$ 使得 $f(x_0) != 0$。取 $delta > 0$，使得 $[x_0 - delta, x_0 + delta] subset (a,b)$，且对所有 $x in [x_0 - delta, x_0 + delta]$ 都有 $chevron.l f(x), f(x_0) chevron.r > 0$。构造光滑隆起函数（参见附录 A.2）
  $ g in C_0^infinity((x_0 - delta, x_0 + delta), RR^n) subset C_0^infinity((a,b), RR^n), $
  使得 $g >= 0$ 且 $g(x_0) = 1$。于是 $chevron.l f, g chevron.r != 0$，从而 $f in.not C_0^infinity((a,b), RR^n)^perp$，矛盾。 #h(1fr) □
]

现在我们可以确定长度泛函的临界点：

#thm("2.16")[
  曲线 $gamma : [a,b] -> RR^n$ 是长度泛函 $cal(L)$ 的临界点，当且仅当其单位切向量场 $T : [a,b] -> RR^n$ 为常向量，即 $gamma$ 参数化一条直线段。
]

#proofbox[
  由定理 2.9 与 2.15，$gamma$ 是 $cal(L)$ 的临界点当且仅当对所有 $Y in C_0^infinity((a,b), RR^n)$ 都有
  $ chevron.l chevron.l Y, (d T)/(d s) chevron.r chevron.r = 0. $
  由定理 2.15，这当且仅当 $(d T)/(d s) = 0$ 时成立。 #h(1fr) □
]

#defn("2.17")[
  若曲线 $gamma : [a,b] -> RR^n$ 是弯曲能量泛函 $cal(B)$ 的临界点，则称它是*自由弹性曲线*。
]

与定理 2.16 的证明几乎完全相同，可得

#thm("2.18")[
  曲线 $gamma : [a,b] -> RR^n$ 是自由弹性曲线，当且仅当其单位切向量场 $T : [a,b] -> RR^n$ 满足
  $ (d^3 T)/(d s^3) + 3 chevron.l (d T)/(d s), (d^2 T)/(d s^2) chevron.r T + 3/2 chevron.l (d T)/(d s), (d T)/(d s) chevron.r (d T)/(d s) = 0, $
  或等价地，
  $ (d^4 gamma)/(d s^4) + 3 chevron.l (d^2 gamma)/(d s^2), (d^3 gamma)/(d s^3) chevron.r (d gamma)/(d s) + 3/2 chevron.l (d^2 gamma)/(d s^2), (d^2 gamma)/(d s^2) chevron.r (d^2 gamma)/(d s^2) = 0. $
]

以适当初始值求解定理 2.18 中关于 $gamma$ 的四阶微分方程，就能得到自由弹性曲线的单位速度参数化。下一章我们将更详细地探讨这个微分方程的几何推论。

== 2.4　约束变分

在许多应用中的变分问题里，任意变分可能违反问题本身所施加的某些约束。例如，细弹性金属丝（在大多数实际情形下）长度固定。这意味着这里应当在所有具有指定长度、且在边界附近固定的曲线中极小化弯曲能量。

这类问题称为*约束优化*。这里我们将使用一个比标准定义略强的约束临界点定义。通常的定义会把条件 $ (d)/(d t)|_(t=0) tilde(cal(E)) = 0 $ 换成要求 $tilde(cal(E))(gamma_t)$ 与 $t$ 无关。

#defn("2.19")[
  设 $cal(E), tilde(cal(E))$ 是所有曲线 $tilde(gamma) : [a,b] -> RR^n$ 所成空间上的两个光滑泛函。若对 $gamma$ 的所有在 $[a,b]$ 内部具有支集的变分 $t |-> gamma_t$，
  $ (d)/(d t)|_(t=0) tilde(cal(E)) = 0 $
  都蕴涵
  $ (d)/(d t)|_(t=0) cal(E) = 0, $
  则称曲线 $gamma : [a,b] -> RR^n$ 是 $cal(E)$ 在*固定 $tilde(cal(E))$ 约束下*的临界点。
]

对于长度泛函 $cal(E) = cal(L)$ 和弯曲能量 $cal(E) = cal(B)$，我们都已知道（定理 2.8 和 2.9）如何把对应于在 $[a,b]$ 内部具有支集的变分向量场 $Y : [a,b] -> RR^n$ 的 $cal(E)$ 的无穷小变分表示为积分
$ (d)/(d t)|_(t=0) cal(E) = integral_a^b chevron.l Y, G_gamma chevron.r $
其中 $G_gamma : [a,b] -> RR^n$ 是某个光滑映射。若上述形式的公式成立，则称 $G_gamma$ 为能量 $cal(E)$ 在 $gamma$ 处的*梯度*。

#thm("2.20")[
  设 $cal(E), tilde(cal(E))$ 是所有曲线 $tilde(gamma) : [a,b] -> RR^n$ 所成空间上的两个光滑泛函。假设对每条曲线 $gamma : [a,b] -> RR^n$ 都能关联光滑映射
  $ G_gamma, tilde(G)_gamma : [a,b] -> RR^n, $
  使得对 $gamma$ 的所有在 $[a,b]$ 内部具有支集的变分 $t |-> gamma_t$ 都有
  $ (d)/(d t)|_(t=0) cal(E) &= integral_a^b chevron.l dot(gamma), G_gamma chevron.r \
  (d)/(d t)|_(t=0) tilde(cal(E)) &= integral_a^b chevron.l dot(gamma), tilde(G)_gamma chevron.r. $
  则 $gamma$ 是 $cal(E)$ 在固定 $tilde(cal(E))$ 约束下的临界点，当且仅当存在常数 $lambda in RR$ 使得
  $ G_gamma = lambda tilde(G)_gamma. $
  此时称 $lambda$ 为固定 $tilde(cal(E))$ 约束的*拉格朗日乘子*。
]

#proofbox[
  对定理 2.21 应用 $H = C^infinity([a,b], RR^n)$、$V = C_0^infinity((a,b), RR^n)$ 以及 $U = RR tilde(G)_gamma$ 的情形。于是 $gamma$ 是 $cal(E)$ 在固定 $tilde(cal(E))$ 约束下的临界点，当且仅当 $G_gamma$ 与所有同时属于 $V$ 且正交于 $U$ 的 $Y$ 正交，即
  $ G_gamma in (V ∩ U^perp)^perp = U = RR tilde(G)_gamma. $
  #h(1fr) □
]

下面的定理纯粹是线性代数，不涉及泛函分析。其表述方式使得它也可以应用于存在多个约束泛函 $cal(E)_1, dots, cal(E)_k$ 而非单个泛函 $tilde(cal(E))$ 的情形。

#thm("2.21")[
  设 $H$ 是带有内积 $chevron.l dot, dot chevron.r$ 的（可能无限维）向量空间。设 $V subset H$ 是满足 $V^perp = {0}$ 的子空间，且 $U subset H$ 是有限维的。则
  $ (U^perp ∩ V)^perp = U. $
]

#proofbox[
  由于对所有 $x in U^perp ∩ V$ 以及所有 $u in U$ 都有 $chevron.l u, x chevron.r = 0$，包含关系 $U subset (U^perp ∩ V)^perp$ 是显然的。为证明 $(U^perp ∩ V)^perp subset U$，取 $U$ 的一组标准正交基 ${u_1, dots, u_n}$，并定义映射
  $ P : H -> U, quad x |-> sum_(i=1)^n chevron.l x, u_i chevron.r u_i. $
  不难验证 $P$ 是 $H$ 到 $U$ 的正交投影，即 $P^2 = P$、$P^* = P$ 且 $"im" P = U$。现在对 $u in U$ 和 $h in H$，有
  $ chevron.l u, h chevron.r = chevron.l P(u), h chevron.r = chevron.l u, P(h) chevron.r. $
  因此 $U ∩ P(V)^perp subset V^perp = {0}$，从而 $P(V) = U$。所以存在 $v_1, dots, v_n in V$ 使得 $P(v_i) = u_i$。现在定义映射
  $ Q : H -> V, quad x |-> sum_(i=1)^n chevron.l x, v_i chevron.r v_i, $
  它是对称的（即 $Q^* = Q$），并满足 $"im" Q subset V$ 且 $P compose Q|_U = "id"_U$。因此，对 $x in (U^perp ∩ V)^perp$ 和 $v in V$：
  $ chevron.l x - P compose Q(x), v chevron.r = chevron.l x, v - Q compose P(v) chevron.r = 0, $
  因为 $v - Q compose P(v) in U^perp ∩ V$。于是 $x - P compose Q(x) in V^perp = {0}$，从而 $x = P compose Q(x) in U$。 #h(1fr) □
]

#defn("2.22")[
  若曲线 $gamma : [a,b] -> RR^n$ 是弯曲能量在固定长度约束下的临界点，则称它是*无扭转弹性曲线*（图 2.3）。
]

#fig("2.3", [弹性曲线无处不在。], width: 80%)

定理 2.8、2.9 与 2.20 一起使我们能够用微分方程刻画无扭转弹性曲线：

#thm("2.23")[
  曲线 $gamma : [a,b] -> RR^n$ 是无扭转弹性曲线，当且仅当存在常数 $lambda in RR$，使得其单位切向量场满足
  $ (d^3 T)/(d s^3) + 3 chevron.l (d T)/(d s), (d^2 T)/(d s^2) chevron.r T + 3/2 chevron.l (d T)/(d s), (d T)/(d s) chevron.r (d T)/(d s) - lambda (d T)/(d s) = 0, $
  或等价地，
  $ (d^4 gamma)/(d s^4) + 3 chevron.l (d^2 gamma)/(d s^2), (d^3 gamma)/(d s^3) chevron.r (d gamma)/(d s) + 3/2 chevron.l (d^2 gamma)/(d s^2), (d^2 gamma)/(d s^2) chevron.r (d^2 gamma)/(d s^2) - lambda (d^2 gamma)/(d s^2) = 0. $
  常数 $lambda$ 称为 $gamma$ 的*张力*。
]

== 2.5　无扭转弹性曲线与单摆方程

由定理 1.16，$RR^n$ 中的每条曲线都存在单位速度的重新参数化 $gamma : [0,L] -> RR^n$。此时，对任意函数 $g : [0,L] -> RR^k$，关于弧长的导数就是普通导数：

#thm("2.24")[
  单位速度曲线 $gamma : [0,L] -> RR^n$ 是以 $lambda$ 为张力的无扭转弹性曲线，当且仅当其单位切向量场 $T : [a,b] -> S^(n-1)$ 满足单位质量、某重力向量 $bold(a) in RR^n$ 的球面单摆的运动方程
  $ T'' - chevron.l T'', T chevron.r T = bold(a) - chevron.l bold(a), T chevron.r T, $
  且 $lambda$ 等于单摆的总能量：
  $ lambda = 1/2 chevron.l T', T' chevron.r - chevron.l bold(a), T chevron.r. $
]

#proofbox[
  设 $gamma : [0,L] -> RR^n$ 是以 $lambda$ 为张力、具有单位速度的无扭转弹性曲线。则由定理 2.23，
  $ 0 = T''' + 3 chevron.l T', T'' chevron.r T + 3/2 chevron.l T', T' chevron.r T' - lambda T' = (T'' + 3/2 chevron.l T', T' chevron.r T - lambda T)'. $
  即存在常向量 $bold(a) in RR^n$ 使得
  $ T'' + 3/2 chevron.l T', T' chevron.r T - lambda T = bold(a). $
  观察该等式两边正交于 $T$ 的分量，便得到要证明的两个方程中的第一个。与 $T$ 作内积并利用
  $ 0 = 1/2 chevron.l T, T chevron.r'' = chevron.l T'', T chevron.r + chevron.l T', T' chevron.r, $
  便得到第二个方程。反之，若 $T : [0,L] -> S^(n-1)$ 满足单摆方程
  $ T'' - chevron.l T'', T chevron.r T = bold(a) - chevron.l bold(a), T chevron.r T, $
  则容易验证由
  $ lambda = 1/2 chevron.l T', T' chevron.r - chevron.l bold(a), T chevron.r $
  定义的总能量 $lambda$ 为常数，且
  $ T'' + 3/2 chevron.l T', T' chevron.r T - lambda T = bold(a). $
  #h(1fr) □
]

图 2.4 展示了位于平面内的平面无扭转弹性曲线。它们来自圆周上的单摆运动；而 $S^2$ 上的单摆运动则给出 $RR^3$ 中的无扭转弹性曲线，如图 2.5 所示。

#fig("2.4", [单摆的轨迹（以蓝色绘制）。每条轨迹下方给出相应的无扭转弹性曲线。], width: 74%)

#fig("2.5", [$S^2$ 上单摆的轨迹（以蓝色绘制），以及 $RR^3$ 中相应的无扭转弹性曲线。], width: 74%)
