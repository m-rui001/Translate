#import "../template.typ": *

= 第 3 章　平面中的曲线

平面 $RR^2$ 中的曲线在好几个方面都很特殊：对于闭平面曲线 $gamma$，可以定义所围面积 $cal(A)(gamma)$，从而在长度与弯曲能量之外又提供了一个几何泛函。与高维情形不同，任意单位速度平面曲线 $gamma : [a,b] -> RR^2$ 的几何完全由一个光滑实值曲率函数 $kappa : [a,b] -> RR$ 刻画。我们将证明整体微分几何中的第一个定理：闭平面曲线的曲率积分等于 $2 pi n$，其中 $n$ 是整数，称为 $gamma$ 的*切向绕数*。两条闭平面曲线能够彼此光滑地变形，当且仅当它们具有相同的切向绕数——这就是 Whitney–Graustein 定理。

== 3.1　平面曲线

曲线 $gamma : [a,b] -> RR^2$ 的情形之所以特殊，是因为 $RR^2$ 带有一个特殊的线性映射 $J : RR^2 -> RR^2$，即逆时针（正方向）的 $90 degree$ 旋转：
$ J : RR^2 -> RR^2, quad J vec(x, y) = mat(0, -1; 1, 0) vec(x, y). $
这里 $J$ 有一些容易验证的性质：$J^2 = -I$，并且 $J$ 既正交又斜伴随，即对所有向量 $X, Y in RR^2$ 有
$ chevron.l J X, J Y chevron.r = chevron.l X, Y chevron.r, quad chevron.l J X, Y chevron.r = -chevron.l X, J Y chevron.r. $
此外，$RR^2$ 上的行列式函数 $"det"$ 可以用 $J$ 与标量积表示：
$ chevron.l J X, Y chevron.r = "det"(X, Y). $
若 $gamma : [a,b] -> RR^2$ 是曲线，$T : [a,b] -> RR^2$ 是其单位切向量，则 $(d T)/(d s)$ 正交于 $T$，因而与 $J T$ 成比例：

#defn("3.1")[
  设 $gamma : [a,b] -> RR^2$ 是曲线，$T : [a,b] -> RR^2$ 是其单位切向量。则满足
  $ (d T)/(d s) = kappa J T $
  的唯一函数 $kappa : [a,b] -> RR$ 称为 $gamma$ 的*曲率*。
]

更明确地，
$ kappa = chevron.l J T, (d T)/(d s) chevron.r = chevron.l 1/v J gamma', 1/v (1/v gamma')' chevron.r = ("det"(gamma', gamma''))/(|gamma'|^3). $

我们确认曲率与参数化无关：设 $tilde(gamma) = gamma compose phi$ 是平面曲线 $gamma$ 的重新参数化。则
$ tilde(gamma)' = phi' dot gamma' compose phi, $
且由于 $phi' > 0$，有 $|tilde(gamma)'| = phi' |gamma' compose phi|$。于是
$ tilde(gamma)'' = phi'' dot gamma' compose phi + phi' (phi' dot gamma'' compose phi), $
从而
$ tilde(kappa) = ("det"(tilde(gamma)', tilde(gamma)''))/(|tilde(gamma)'|^3) = ((phi')^3 dot "det"(gamma', gamma''))/((phi')^3 |gamma'|^3) = kappa. $

直线段的曲率为零，因为我们可以把从点 $p in RR^2$ 到点 $q in RR^2$ 的线段参数化为
$ gamma : [a,b] -> RR^2, quad x |-> p + (x-a)/(b-a)(q-p), $
于是 $gamma'' = 0$，故 $kappa = 0$。半径为 $r$ 的圆弧
$ gamma : [a,b] -> RR^2, quad x |-> vec(r cos x, r sin x) $
具有常曲率 $kappa = 1/r$。若只考虑单位速度曲线 $gamma : [0,L] -> RR^2$，则曲率函数 $kappa : [0,L] -> RR$ 在保定向全等的意义下唯一决定 $gamma$：

#thm("3.2（平面曲线基本定理）")[
  #romlist(
    [对每个光滑函数 $kappa : [0,L] -> RR$，都存在以 $kappa$ 为曲率的单位速度曲线 $gamma : [0,L] -> RR^2$。],
    [若 $gamma, tilde(gamma) : [0,L] -> RR^2$ 是具有相同曲率函数 $kappa$ 的单位速度曲线，则存在行列式为 $1$ 的正交 $(2 times 2)$-矩阵 $A$ 以及向量 $bold(b) in RR^2$，使得
    $ tilde(gamma) = A gamma + bold(b). $],
  )
]

#proofbox[
  对于 (ii)，记 $T, tilde(T)$ 分别为 $gamma$ 与 $tilde(gamma)$ 的单位切向量场，并取使 $A T(0) = tilde(T)(0)$ 的行列式为 $1$ 的正交 $(2 times 2)$-矩阵 $A$。则 $tilde(T)$ 与
  $ hat(T) := A T $
  都满足线性初值问题
  $ Y(0) = tilde(T)(0), quad Y' = kappa J Y, $
  因此由 Picard–Lindelöf 定理的唯一性部分，必有 $hat(T) = tilde(T)$。于是
  $ (tilde(gamma) - A gamma)' = kappa J (tilde(T) - hat(T)) = 0, $
  这就证明了 (ii)。对于 (i)，定义 $alpha : [0,L] -> RR$ 以及 $T, gamma : [0,L] -> RR^2$ 为
  $ alpha(x) := integral_0^x kappa, quad T := vec(cos alpha, sin alpha), quad gamma(x) := integral_0^x T. $
  则 $|T| = 1$ 且 $gamma' = T$，故 $gamma$ 是曲线且 $T$ 是它的单位切向量场。此外 $T' = kappa J T$，因此 $gamma$ 的曲率为 $kappa$。 #h(1fr) □
]

== 3.2　平面曲线的面积

设 $gamma : [a,b] -> RR^2$ 是使得 $"det"(gamma, gamma') > 0$ 的曲线，并且映射
$ f : (0,1] times [a,b] -> RR^2, quad f(t,x) = t gamma(x) $
是到子集 $S subset RR^2$ 上的双射。则 $f$ 在点 $(t,x) in (0,1) times [a,b]$ 处的导数满足
$ "det" f'(t,x) = t "det"(gamma(x), gamma'(x)) > 0, $
利用积分的变量代换公式不难证明 $S$ 的面积为
$ "area"(S) = integral_S 1 = integral_(f((0,1] times [a,b])) 1 = integral_a^b integral_0^1 "det" f' = 1/2 integral_a^b "det"(gamma, gamma'). $

对于图 3.1 左侧所示的曲线，上述公式正确给出了由 $gamma$ 以及从原点到 $gamma(a)$、$gamma(b)$ 的线段所围成的面积。因此，用这个公式来为任意曲线 $gamma : [a,b] -> RR^2$ 定义面积似乎是合理的：

#fig("3.1", [对于右图中的曲线，从原点到 $gamma(x)$ 的位置向量会多次覆盖某些区域。], width: 72%)

#defn("3.3")[
  曲线 $gamma : [a,b] -> RR^2$ 的*扇形面积*定义为
  $ cal(A)(gamma) = 1/2 integral_a^b "det"(gamma, gamma'). $
]

图 3.1 右侧的曲线说明了这个定义的后果。那里从原点到 $gamma(x)$ 的位置向量多次覆盖某些区域。不过在其中一些时候（此时从原点看，$gamma$ 沿顺时针方向运动），按上述公式计算出的对覆盖面积的贡献是负的。

扇形面积 $cal(A)(gamma)$ 依赖于 $RR^2$ 中原点的选取，也就是说，若对 $gamma$ 施行平移 $bold(p) |-> bold(p) - bold(v)$，它就会改变。因此乍看之下，扇形面积不像是曲线的一个好的几何不变量。然而，只要把注意力限制在闭曲线上，或者考虑具有相同端点的曲线之间的扇形面积之差，这种依赖性就消失了（见图 3.2）：

#fig("3.2", [与 $RR^2$ 中原点的选择无关，上图左侧曲线的扇形面积等于蓝色区域的面积减去橙色区域的面积。类似地，右侧两条曲线的扇形面积之差等于它们之间蓝色区域的面积。], width: 76%)

设 $bold(v) in RR^2$ 是向量，$gamma : [a,b] -> RR^2$ 是曲线。我们定义修正的扇形面积 $cal(A)_bold(v)(gamma)$ 为把曲线 $gamma$ 平移向量 $bold(v)$ 后所得的扇形面积：
$ cal(A)_bold(v)(gamma) := cal(A)(gamma + bold(v)). $

#thm("3.4")[
  设 $gamma : [a,b] -> RR^2$ 是闭曲线，$gamma_1, gamma_2 : [a,b] -> RR^2$ 是满足 $gamma_1(a) = gamma_2(a)$ 与 $gamma_1(b) = gamma_2(b)$ 的两条曲线。则对任意向量 $bold(v) in RR^2$，有
  $ cal(A)_bold(v)(gamma) = cal(A)(gamma), quad cal(A)_bold(v)(gamma_2) - cal(A)_bold(v)(gamma_1) = cal(A)(gamma_2) - cal(A)(gamma_1). $
]

#proofbox[
  因为 $gamma$ 是闭曲线，我们有
  $ cal(A)_bold(v)(gamma) - cal(A)(gamma) &= 1/2 integral_a^b "det"(gamma + bold(v), gamma') - 1/2 integral_a^b "det"(gamma, gamma') \
    &= 1/2 integral_a^b "det"(bold(v), gamma') = 1/2 integral_a^b "det"(bold(v), gamma)' \
    &= 1/2 "det"(bold(v), gamma)|_a^b = 0. $
  由相同的论证可得
  $ &(cal(A)_bold(v)(gamma_2) - cal(A)_bold(v)(gamma_1)) - (cal(A)(gamma_2) - cal(A)(gamma_1)) \
    &= 1/2 integral_a^b "det"(bold(v), gamma_2)' - 1/2 integral_a^b "det"(bold(v), gamma_1)' \
    &= "det"(bold(v), gamma_2 - gamma_1)|_a^b = 0. $
  #h(1fr) □
]

特别地，我们期望对于在 $[a,b]$ 内部具有支集的曲线 $gamma : [a,b] -> RR^2$ 的变分，扇形面积的相应变分与原点选取无关：

#thm("3.5")[
  设 $t |-> gamma_t$ 是曲线 $gamma : [a,b] -> RR^2$ 的在 $[a,b]$ 内部具有支集的变分。则
  $ (d)/(d t)|_(t=0) cal(A)(gamma_t) = -integral_a^b chevron.l Y, J gamma' chevron.r. $
]

#proofbox[
  因为 $Y$ 在端点处为零，我们有
  $ (d)/(d t)|_(t=0) cal(A)(gamma_t) &= 1/2 integral_a^b "det"(Y, gamma') + 1/2 integral_a^b "det"(gamma, dot((gamma')')) \
    &= 1/2 integral_a^b "det"(Y, gamma') + 1/2 integral_a^b "det"(gamma, Y') \
    &= 1/2 integral_a^b "det"(Y, gamma') - 1/2 integral_a^b "det"(gamma', Y) \
    &= integral_a^b "det"(Y, gamma') = -integral_a^b chevron.l Y, J gamma' chevron.r. $
  #h(1fr) □
]

因此，扇形面积泛函自身没有任何临界点。另一方面，在所有具有相同端点和相同扇形面积的曲线中极小化长度则是可能的：

#thm("3.6")[
  曲线 $gamma : [a,b] -> RR^2$ 是长度在固定扇形面积约束下的临界点，当且仅当其曲率 $kappa$ 为常数，即当且仅当其像位于一个圆或一条直线上。
]

#proofbox[
  由定理 2.9 和 2.20，$gamma$ 是长度在固定扇形面积约束下的临界点，当且仅当存在常数 $lambda in RR$ 使得
  $ lambda (-J gamma') = -T' = -kappa J gamma'. $
  #h(1fr) □
]

== 3.3　平面弹性曲线

对于具有单位切向量 $T$ 与曲率 $kappa$ 的单位速度曲线 $gamma : [0,L] -> RR^2$，有
$ T' = kappa J T, quad T'' = -kappa^2 T + kappa' J T, quad T''' = -3 kappa kappa' T + (kappa'' - kappa^3) J T. $
平面曲线的弯曲能量也称为它的*总曲率平方*。这是因为对于如上单位速度平面曲线 $gamma$，有
$ cal(B)(gamma) = 1/2 integral_a^b chevron.l T', T' chevron.r d s = 1/2 integral_a^b kappa^2 d s. $
由定理 2.23，$gamma$ 是以 $lambda$ 为张力的弹性曲线，当且仅当
$ 0 = T''' + 3 chevron.l T', T'' chevron.r T + 3/2 chevron.l T', T' chevron.r T' - lambda T' = (kappa'' + kappa^3/2 + lambda kappa) J T, $
即
$ kappa'' + kappa^3/2 + lambda kappa = 0. $
这个微分方程可以解释为单位质量粒子在实直线上受势能
$ V(kappa) = 1/8 kappa^4 + lambda/2 kappa^2 $
作用而运动的运动方程
$ kappa'' + (partial V)/(partial kappa)(kappa) = 0. $
正如所预期的（并且容易通过求导验证），总能量
$ E := 1/2 (kappa')^2 + V(kappa) $
是常数。特别地，我们看到对每个解，势能沿曲线都被 $E$ 从上界约束。在图 3.3 中我们看到一些例子，它们应当与第 2.5 节中给出的相应曲线形状相比较。

#fig("3.3", [不同 $lambda$ 值下的势阱。对于运动方程的解 $kappa$，$V(kappa) - E$ 总是非正的。满足此条件的 $kappa$ 值用蓝色标出。], width: 74%)

如果我们寻找总曲率平方的临界点，同时约束长度与扇形面积，则根据定理 3.6，得到关于 $kappa$ 的微分方程：
$ kappa'' + kappa^3/2 + lambda kappa + mu = 0. $
图 3.4 中的闭曲线就是这样的临界点。

#fig("3.4", [在固定长度与扇形面积约束下总曲率平方的临界点曲线。], width: 50%)

== 3.4　切向绕数

#defn("3.7")[
  对于曲率为 $kappa$ 的曲线 $gamma : [a,b] -> RR^2$，积分
  $ integral_a^b kappa d s $
  称为 $gamma$ 的*总曲率*。
]

本节我们将证明：$RR^2$ 中闭曲线的总曲率是 $2 pi$ 的整数倍：

#thm("3.8")[
  若 $gamma : [a,b] -> RR^2$ 是曲率为 $kappa$ 的闭曲线，则存在整数 $n in ZZ$ 使得
  $ integral_a^b kappa d s = 2 pi n. $
  称 $n$ 为 $gamma$ 的*切向绕数*。
]

#proofbox[
  定义 $alpha : [a,b] -> RR$ 为
  $ alpha(x) := alpha_0 + integral_a^x kappa d s, $
  其中 $alpha_0$ 的选取使得
  $ T(a) = (cos alpha_0, sin alpha_0). $
  如同定理 3.2 的证明，我们推出
  $ T = (cos alpha, sin alpha). $
  因为 $gamma$ 是闭曲线，有 $T(b) = T(a)$，即
  $ (cos alpha(b), sin alpha(b)) = (cos alpha(a), sin alpha(a)). $
  因此存在整数 $n in ZZ$ 使得
  $ integral_a^b kappa d s = alpha(b) - alpha(a) = 2 pi n. $
  #h(1fr) □
]

由上述证明可见，切向绕数计数当 $x$ 从 $a$ 跑到 $b$ 时单位切向量 $T(x)$ 绕单位圆 $S^1$ 转了多少圈（见图 3.5）。图 3.6 表明，每个整数 $n in ZZ$ 都作为 $RR^2$ 中某条曲线的切向绕数出现。

#fig("3.5", [如果把单位切向量在 $S^1$ 上的路径画在单位圆略外侧，就能看得更清楚。], width: 80%)

#fig("3.6", [平面曲线每个同伦类的代表曲线列表。], width: 84%)

== 3.5　正则同伦

接下来两节将讨论如下问题：“给定 $RR^n$ 中的两条曲线 $gamma, tilde(gamma)$，是否总能通过中间曲线把 $gamma$ 光滑地变形为 $tilde(gamma)$？”为方便起见，假定 $gamma$ 与 $tilde(gamma)$ 具有相同的参数区间。

#defn("3.9")[
  两条曲线 $gamma, tilde(gamma) : [a,b] -> RR^n$ 之间的*正则同伦*是定义在 $t in [0,1]$ 上的一族曲线 $gamma_t : [a,b] -> RR^n$，满足 $gamma_0 = gamma$ 与 $gamma_1 = tilde(gamma)$。若存在这样的正则同伦，则称 $gamma$ 与 $tilde(gamma)$ *正则同伦*。
]

正则同伦是曲线集合 ${gamma : [a,b] -> RR^n}$ 上的等价关系：自反性与对称性容易验证；对于传递性，我们利用（见附录 A.2）一个光滑函数 $h : [0,1] -> [0,1]$，使得
$ h(x) = cases(0 & "当" x in [0, epsilon], 1 & "当" x in [1 - epsilon, 1]). $
若现在 $t |-> gamma_t$ 是 $gamma$ 与 $hat(gamma)$ 之间的正则同伦，$t |-> tilde(gamma)_t$ 是 $hat(gamma)$ 与 $tilde(gamma)$ 之间的正则同伦，则
$ t |-> cases(gamma_(h(2t)) & "当" t in [0, 1/2], tilde(gamma)_(h(2t-1)) & "当" t in (1/2, 1]) $
是从 $gamma$ 到 $tilde(gamma)$ 的正则同伦。可以把正则同伦想象成所有曲线 $gamma : [a,b] -> RR^n$ 所成空间中的光滑道路，而正则同伦等价类就是该空间的路径连通分支。事实上，这个空间是连通的，下面我们将对 $n=2$ 的情形证明这一点。利用第 4.2 节将要引入的 $RR^n$ 中曲线的曲率函数，不难修改证明并证明任意两条曲线 $gamma : [a,b] -> RR^n$ 都正则同伦。

#thm("3.10")[
  任意两条曲线 $gamma, tilde(gamma) : [a,b] -> RR^2$ 都正则同伦。
]

#proofbox[
  由传递性，我们可以分步构造所需的正则同伦。作为第一步，我们用正则同伦使 $gamma$ 具有长度 $b-a$：
  $ gamma_t = (1 - t + t (b-a)/(cal(L)(gamma))) gamma. $
  因此不失一般性，可假定原曲线 $gamma$ 已经有长度 $b-a$。接着，用正则同伦使 $gamma$ 具有单位速度：利用 $gamma$ 的弧长函数 $s : [a,b] -> [0,L]$ 的逆（定义 1.13），定义正则同伦
  $ gamma_t(x) = gamma((1-t)x + t s^(-1)(x)). $
  所以可不失一般性地假定 $gamma$ 具有单位速度。现在用正则同伦把 $gamma$ 的起点平移到原点，使 $gamma(a) = 0$：
  $ gamma_t = (1-t) gamma(a) + gamma. $
  类似地，可以旋转 $gamma$，使得 $gamma$ 在起点处的单位切向量
  $ T(a) = vec(cos beta, sin beta) $
  成为 $RR^2$ 的第一个标准基向量 $bold(e)_1$（图 3.7）：
  $ gamma_t = mat(cos ((1-t) beta), sin ((1-t) beta); -sin ((1-t) beta), cos ((1-t) beta)) gamma. $
]

#fig("3.7", [把曲线带到标准位置和大小的初始正则同伦。], width: 76%)

对 $tilde(gamma)$ 也作同样的归一化。现在考虑 $gamma$ 的曲率函数 $kappa$ 与 $tilde(gamma)$ 的曲率函数 $tilde(kappa)$ 之间的线性插值
$ kappa_t = (1-t) kappa + t tilde(kappa), $
并由
$ alpha_t(x) := integral_0^x kappa_t, quad T_t := vec(cos alpha_t, sin alpha_t), quad gamma_t(x) := integral_0^x T_t $
定义从 $gamma$ 到 $tilde(gamma)$ 的所需正则同伦。 #h(1fr) □

== 3.6　Whitney–Graustein 定理

#defn("3.11")[
  两条闭曲线 $gamma, tilde(gamma) : [a,b] -> RR^2$ 之间*通过闭曲线的正则同伦*，是指 $gamma$ 与 $tilde(gamma)$ 之间的正则同伦 $t |-> gamma_t$，使得对所有 $t in [0,1]$，曲线 $gamma_t$ 都是闭曲线。若存在这样的正则同伦，则称 $gamma$ 与 $tilde(gamma)$ *通过闭曲线正则同伦*。
]

先看一个后面会用到的例子。回忆：若 $gamma = hat(gamma)|_([a,b])$ 对某个周期为 $b-a$ 的周期光滑映射 $hat(gamma) : RR -> RR^n$ 成立，则称曲线 $gamma : [a,b] -> RR^n$ 为闭曲线。由这样的曲线 $gamma$ 构造新闭曲线 $tilde(gamma) : [a,b] -> RR^n$ 的一个简单办法是作所谓的*参数平移*，它依赖于一个数 $tau in RR$：
$ tilde(gamma)(x) := hat(gamma)(x - tau). $
这条闭曲线 $tilde(gamma)$ 通过闭曲线与 $gamma$ 正则同伦，相应的正则同伦为 $t |-> gamma_t$：
$ gamma_t(x) = hat(gamma)(x - t tau). $

与第 3.5 节中的正则同伦一样，通过闭曲线的正则同伦是 $RR^2$ 中闭曲线集合上的等价关系，其等价类可以看作该空间的连通分支。不过这一次，整个空间并不连通：

#thm("3.12（Whitney–Graustein 定理）")[
  两条闭曲线 $gamma, tilde(gamma) : [a,b] -> RR^2$ 通过闭曲线正则同伦，当且仅当它们具有相同的切向绕数。
]

图 3.8 给出了通过闭曲线的正则同伦的一个例子。

#fig("3.8", [从“绕行两遍的弹性 8 字形曲线”（左上）到“只绕行一遍的弹性 8 字形曲线”（右下）的正则同伦曲线序列。], width: 74%)

#proofbox[
  假设存在 $gamma$ 与 $tilde(gamma)$ 之间作为闭曲线的正则同伦 $t |-> gamma_t$。记 $d s_t = |gamma_t'|$ 与 $kappa_t$ 分别为 $gamma_t$ 的速度与曲率。则切向绕数
  $ n_t = 1/(2 pi) integral_a^b kappa_t d s_t $
  对所有 $t in [0,1]$ 都是整数，并且连续依赖于 $t$。因此它是常数，$n_0 = n_1$ 意味着 $gamma$ 与 $tilde(gamma)$ 具有相同的切向绕数。

  反之，设 $gamma$ 与 $tilde(gamma)$ 具有相同的切向绕数。如同定理 3.10 的证明，可不失一般性地假定 $gamma$ 与 $tilde(gamma)$ 都具有单位速度。由下面的引理 3.13 以及参数平移可以通过闭曲线的正则同伦实现这一事实，还可假定曲率函数 $kappa$ 与 $tilde(kappa)$ 要么为常数，要么线性无关。如同定理 3.10 的证明，可以再作一次通过闭曲线的正则同伦，使 $gamma(a) = 0$ 且 $gamma'(a) = bold(e)_1$（见图 3.7）。对 $tilde(gamma)$ 也可作同样假定。

  然后令 $t |-> gamma_t$ 为定理 3.10 证明末尾构造的 $gamma$ 与 $tilde(gamma)$ 之间的正则同伦。唯一的问题是中间曲线 $gamma_t$ 可能不是闭曲线。我们通过把 $gamma_t$ 修改为闭曲线 $tilde(gamma)_t$ 来修补：
  $ tilde(gamma)_t(x) = gamma_t(x) - (x-a)/(b-a) integral_a^b T_t. $
  只需验证对所有 $x in [a,b]$ 都有 $tilde(gamma)_t'(x) != 0$。

  假设有
  $ 0 = tilde(gamma)_t'(x) = T(x) - 1/(b-a) integral_a^b T_t, $
  从而
  $ 1 = |T(x)| = 1/(b-a) |integral_a^b T_t| <= 1/(b-a) integral_a^b |T_t| = 1. $
  上述公式中的不等号必须取等号，这蕴涵 $T_t$ 为常向量，即
  $ 0 = kappa_t = (1 - t) kappa + t tilde(kappa). $
  这将意味着 $kappa$ 与 $tilde(kappa)$ 作为函数线性相关，依我们的假设，即 $kappa$ 与 $tilde(kappa)$ 都是常数。由于上式中两个系数均为正，这将蕴涵 $kappa = tilde(kappa) = 0$，而对闭曲线这是不可能的。 #h(1fr) □
]

作为定理 3.12 的推论，$RR^2$ 中的每条闭曲线都通过闭曲线正则同伦于图 3.6 列表中的某一条曲线。

本章最后给出 Whitney–Graustein 定理证明中需要的引理：

#lem("3.13")[
  设 $kappa : RR -> RR$ 是非零周期函数，使得对所有 $tau in RR$，函数 $kappa$ 与 $x |-> kappa(x - tau)$ 都线性相关。则 $kappa$ 是常数。
]

#proofbox[
  由假设，存在光滑函数 $lambda : RR -> RR$，使得对所有 $x in RR$ 有
  $ kappa(x - tau) = lambda(tau) kappa(x). $
  对 $tau$ 在 $tau = 0$ 处求导，得到
  $ kappa'(x) = lambda'(0) kappa(x). $
  满足此类微分方程的非零周期函数只有常数函数。 #h(1fr) □
]

设我们有微分同胚 $g : M -> RR^2$，其中
$ M := {x in RR^2 | |x| <= 1} $
是 $RR^2$ 中的单位圆盘。那么我们可以定义一条闭曲线 $gamma : [a,b] -> RR^2$，使得图 3.9 成为交换图表。

#fig("3.9", [从单位圆盘 $M$ 到 $RR^2$ 的微分同胚 $g$，以及相应的边界回路 $gamma$。], width: 62%)

若一条闭曲线在 $RR^2$ 中所围的区域可以通过微分同胚映到单位圆盘，则它的切向绕数为 $1$ 或 $-1$：

#thm("3.14")[
  在图 3.9 的设定下，$gamma$ 的切向绕数为 $plus.minus 1$，其中正号成立当且仅当 $g$ 保定向，即对所有 $x in M$ 都有 $"det" g'(x) > 0$。
]

#proofbox[
  在定理 3.12 的证明中我们已经看到，对 $gamma$ 施加缩放或旋转不会改变 $gamma$ 的正则同伦类。因此不失一般性，可假定
  $ g'(0) bold(e)_1 = bold(e)_1. $
  对 $t in [0,1]$，令 $A_t$ 为满足
  $ A_t bold(e)_1 = bold(e)_1, quad A_t g'(bold(e)_2) = (1-t) g'(bold(e)_2) plus.minus t bold(e)_2 $
  的 $2 times 2$ 矩阵，其中正号成立当且仅当 $"det" g'(0) > 0$。则矩阵 $A_t$ 对所有 $t$ 都可逆，且闭曲线族 $t |-> gamma_t = A_t gamma$ 是正则同伦；因此，用 $A_1 compose g$ 替换 $g$ 后，可不失一般性地假定
  $ g'(0) = I. $
  现在对 $r in (0,1]$ 定义闭曲线 $gamma_r : [0, 2 pi] -> RR^2$：
  $ gamma_r(x) = g(vec(cos(r x), sin(r x))). $
  对于小的 $epsilon > 0$，曲线 $gamma_epsilon$ 接近单位圆的参数化
  $ x |-> vec(cos x, plus.minus sin x), $
  所以 $gamma_epsilon$ 的切向绕数为 $plus.minus 1$。另一方面，$gamma = gamma_1$ 与 $gamma_epsilon$ 正则同伦，因此 $gamma$ 的切向绕数也是 $plus.minus 1$（图 3.8）。 #h(1fr) □
]
