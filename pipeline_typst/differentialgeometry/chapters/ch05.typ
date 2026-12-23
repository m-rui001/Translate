#import "../template.typ": *

= 第 5 章　ℝ³ 中的曲线

对于具有单位切向量场 $T$ 的闭曲线 $gamma : [a,b] -> RR^3$，我们可以用平行法向量场把起点处的法向量 $W_a in T(a)^perp$ 输运到终点处的法向量 $W_b in T(b)^perp$。若 $gamma$ 是闭曲线，则 $W_b$ 与 $W_a$ 之间的夹角 $cal(T)(gamma)$ 称为 $gamma$ 的*总挠率*。对于不必闭合的 $RR^3$ 中曲线，也可以定义总挠率的概念。因此，对 $RR^3$ 中的曲线，总挠率在长度与弯曲能量之外又提供了一个几何泛函。长度、总挠率与弯曲能量的线性组合的临界点，是建模空间细弹性丝物理平衡所需要的（参见 [40] 与 [4]）。

== 5.1　ℝ³ 中曲线的总挠率

现在集中研究曲线 $gamma : [a,b] -> RR^3$。在这种情形下，可以把第 4.1 节引入的法方向平行移动直观地看作近似由一串所谓的“等速万向节”实现（参见 [35]）。这种关节能够以保角的方式输运法方向。把平行法向量场的初始向量 $Z(a)$ 旋转角度 $alpha$，会使末端向量 $Z(b)$ 旋转同样的角度 $alpha$（见图 5.1 和 5.2）。

#fig("5.1", [由等速万向节构成的两条曲线。左图曲线的总挠率为零，右图曲线则不然。红线表示一个平行法向量场。], width: 76%)

#fig("5.2", [三叶结不能由等速万向节构成。由于总挠率造成的角度亏损，各关节无法闭合。], width: 72%)

#defn("5.1")[
  对曲线 $gamma : [a,b] -> RR^3$，正交线性映射
  $ cal(P) : T(a)^perp -> T(b)^perp, quad X |-> Z(b), $
  其中 $Z : [a,b] -> RR^3$ 是沿 $gamma$ 满足 $Z(a) = X$ 的平行法向量场，称为 $gamma$ 的*法输运*。
]

选定了单位向量对 $W = (W_a, W_b)$（其中 $W_a in T(a)^perp$，$W_b in T(b)^perp$）之后，可以用一个角度来描述法输运 $cal(P)$：

#defn("5.2")[
  设 $gamma : [a,b] -> RR^3$ 是具有单位切向量 $T$ 与法输运 $cal(P)$ 的曲线。则给定单位向量对 $W = (W_a, W_b)$，其中 $W_a in T(a)^perp$，$W_b in T(b)^perp$，满足
  $ cal(P)(W_a) = (cos cal(T)_W) W_b + (sin cal(T)_W) T(b) times W_b $
  的唯一角度 $cal(T)_W in RR slash (2 pi ZZ)$ 称为曲线 $gamma$ 关于 $W_a$ 与 $W_b$ 的*总挠率*（参见第 5.4 节）。
]

对于闭曲线，有 $T(a) = T(b)$，并且总可以选取 $W(b) = W(a)$。此时总挠率 $cal(T)_W$ 与 $W_a$ 的选取无关，因此在这种情形下可以省去下标 $W$，把闭曲线 $gamma$ 的总挠率记作 $cal(T)(gamma)$。下面确定当我们同时变化曲线 $gamma$ 以及单位向量 $W_a$、$W_b$ 时，总挠率 $cal(T)_W$ 的无穷小变分：

#thm("5.3")[
  设 $t |-> gamma_t$ 是曲线 $gamma : [a,b] -> RR^3$ 的变分，变分向量场为 $dot(gamma) = Y$。再设 $t |-> W_a(t) in T_t(a)^perp$ 与 $t |-> W_b(t) in T_t(b)^perp$ 是两个光滑单位向量族。则 $gamma_t$ 关于
  $ W(t) = (W_a(t), W_b(t)) $
  的总挠率 $cal(T)_W(t)$ 满足
  $ (d)/(d t)|_(t=0) cal(T)_W(t) &= chevron.l dot(W)_a, T(a) times W_a chevron.r - chevron.l dot(W)_b, T(b) times W_b chevron.r \
    &quad - integral_a^b "det"(T, T', dot(T)) d s. $
  用 $Y$ 表示，上述积分可写为
  $ integral_a^b "det"(T, T', dot(T)) d s = chevron.l Y, T times (d T)/(d s) chevron.r |_a^b - integral_a^b chevron.l Y, T times ((d T)/(d s))' chevron.r d s. $
]

#proofbox[
  设 $Z_t$ 是沿 $gamma_t$ 满足 $Z_t(a) = W_a(t)$ 的平行法向量场。特别地，$Z_0 =: Z$ 是平行法向量场，且
  $ Z' = -chevron.l Z, T' chevron.r T. $
  对等式
  $ Z_t(b) = cos(cal(T)_W(t)) W_b(t) + sin(cal(T)_W(t)) T(b) times W_b(t) $
  在 $t = 0$ 处关于时间求导，得到
  $ chevron.l dot(Z)(b), T(b) times Z(b) chevron.r = dot(cal(T))_W + chevron.l dot(W)_b, T(b) times Z(b) chevron.r. $
  由定理 5.4，
  $ integral_a^b "det"(T, T', dot(T)) d s &= -integral_a^b chevron.l dot(Z), T times Z chevron.r' d s \
    &= -chevron.l dot(Z)(b), T(b) times Z(b) chevron.r + chevron.l dot(Z)(a), T(a) times Z(a) chevron.r. $
  又因为 $Z_t(a) = W_a(t)$，所以 $dot(Z)(a) = dot(W)_a$，$Z(a) = W_a$，$Z(b) = cos cal(T)_W W_b + sin cal(T)_W T(b) times W_b$。把这些代入即得第一个等式。

  第二个结论来自
  $ "det"(T, T', dot(T)) = "det"(T, T', (d Y)/(d s)) = "det"(T, (d T)/(d s), Y') = "det"(T, (d T)/(d s), Y)' - "det"(T, ((d T)/(d s))', Y), $
  其中我们使用了 $dot(T) = (d Y)/(d s) - chevron.l (d Y)/(d s), T chevron.r T$（参见定理 2.8 的证明）。 #h(1fr) □
]

下面的定理在上面的证明中已经用到，第 5.3 节还会需要它：

#thm("5.4")[
  设 $t |-> gamma_t$ 是曲线 $gamma : [a,b] -> RR^3$ 的变分，单位切向量场为 $T$。设 $t |-> Z_t$ 是光滑单参数映射族，使得 $Z_t$ 是沿 $gamma_t$ 的平行单位法向量场。则
  $ chevron.l dot(Z), T times Z chevron.r' = chevron.l T, dot(T) times T' chevron.r. $
]

#proofbox[
  撇导数与点导数可交换，因此
  $ chevron.l dot(Z), T times Z chevron.r' = chevron.l (Z')dot, T times Z chevron.r + chevron.l dot(Z), T' times Z chevron.r. $
  由于对所有 $t$ 都有 $chevron.l Z_t, Z_t chevron.r = 1$ 与 $chevron.l Z_t, T_t chevron.r = 0$，我们有
  $ dot(Z) = chevron.l dot(Z), T chevron.r T + chevron.l dot(Z), T times Z chevron.r T times Z. $
  由此并利用 $Z' = -chevron.l Z, T' chevron.r T$，可以直接验证
  $ chevron.l dot(Z), T times Z chevron.r' = chevron.l T, dot(T) times T' chevron.r. $
  #h(1fr) □
]

在第 4.3 节中，我们用函数 $y : [a,b] -> RR^(n-1)$ 描述了沿曲线 $gamma : [a,b] -> RR^n$ 的法向量场 $Y$。给定沿具有单位切向量 $T$ 的曲线 $gamma : [a,b] -> RR^3$ 的平行单位法向量场 $Z$，按照这种对应，任意法向量场 $Y$ 可以写为
$ Y = N y = y_1 Z + y_2 T times Z. $
于是，给定 $gamma$ 与 $Z$ 的变分，若要知道上式的对时间导数，定理 5.3 中的函数 $chevron.l dot(Z), T times Z chevron.r$ 也会出现：

#thm("5.5")[
  设 $t |-> gamma_t$ 是曲线 $gamma : [a,b] -> RR^3$ 的变分，单位切向量场为 $T$。设 $t |-> Z_t$ 是光滑单参数映射族，使得 $Z_t$ 是沿 $gamma_t$ 的平行单位法向量场；又设 $t |-> y_t$ 是光滑映射族 $y_t : [a,b] -> RR^2$。则
  $ (N y)dot = -chevron.l N y, dot(T) chevron.r T + N(dot(y) + chevron.l dot(Z), T times Z chevron.r J y). $
]

#proofbox[
  考虑到 $T, Z, T times Z$ 标准正交的方程对时间的导数，我们得到
  $ (N y)dot &= N dot(y) + y_1(chevron.l dot(Z), T chevron.r T + chevron.l dot(Z), T times Z chevron.r T times Z) \
    &quad + y_2(chevron.l (T times Z)dot, T chevron.r T + chevron.l (T times Z)dot, T times Z chevron.r T times Z). $
  利用 $chevron.l dot(Z), T chevron.r = -chevron.l Z, dot(T) chevron.r$ 与 $chevron.l (T times Z)dot, T chevron.r = -chevron.l T times Z, dot(T) chevron.r$，整理即得所需公式。 #h(1fr) □
]

== 5.2　ℝ³ 中的弹性曲线

第 2.4 节与第 2.5 节研究的无扭转弹性曲线，是弯曲能量在固定长度约束下的临界点。对于 $RR^3$ 中的一般弹性曲线，总挠率也被约束（见图 5.3）。注意，对于在 $[a,b]$ 内部具有支集的 $gamma : [a,b] -> RR^3$ 的变分 $t |-> gamma_t$，其单位切向量记为 $T$，所有平行移动映射 $cal(P)_t$ 都定义在同一个向量空间 $T(a)^perp$ 上，因此考虑导数 $(d)/(d t)|_(t=0) cal(P)_t$ 是有意义的。

#fig("5.3", [在不同总挠率约束值 $0, 2/5 pi, 6/5 pi, 14/10 pi, 9/5 pi, 2 pi$ 下，极小化弯曲能量（固定长度与固定总挠率约束）得到的弹性曲线。], width: 78%)

#defn("5.6")[
  若曲线 $gamma : [a,b] -> RR^3$ 是弯曲能量 $cal(B)$ 在固定长度 $cal(L)$ 与固定法输运 $cal(P)$ 约束下的临界点，则称它是*弹性曲线*。
]

在曲线 $gamma : [a,b] -> RR^3$ 的、支集固定在 $[a,b]$ 内部的变分 $t |-> gamma_t$ 中，选定与 $t$ 无关的单位向量 $W_a in T(a)^perp$ 与 $W_b in T(b)^perp$ 后，可以把沿 $gamma_t$ 的法输运测度为总挠率角 $cal(T)_W(gamma_t)$。定理 5.3 将告诉我们法输运的无穷小变分，而且这种方式与 $W_a$、$W_b$ 的选取无关。

#thm("5.7")[
  设 $gamma : [a,b] -> RR^3$ 是具有单位切向量 $T$ 的单位速度曲线。则下列条件等价：
  #romlist(
    [$gamma$ 是弹性曲线；],
    [存在常数 $lambda, mu in RR$，使得
    $ T''' - chevron.l T''', T chevron.r T + 3/2 chevron.l T', T' chevron.r T' - mu T times T'' - lambda T' = 0; $],
    [存在常数 $lambda, mu in RR$ 与常向量 $bold(a) in RR^3$，使得
    $ T'' + 3/2 chevron.l T', T' chevron.r T - mu T times T' - lambda T + bold(a) = 0; $],
    [存在常数 $mu in RR$ 与常向量 $bold(a) in RR^3$，使得
    $ T'' - chevron.l T'', T chevron.r T + bold(a) - chevron.l bold(a), T chevron.r T - mu T times T' = 0; $],
    [存在常数 $mu in RR$ 与常向量 $bold(a), bold(b) in RR^3$，使得
    $ gamma' times gamma'' = mu gamma' + bold(a) times gamma + bold(b); $],
    [存在常向量 $bold(a), bold(b) in RR^3$，使得
    $ gamma'' = (bold(a) times gamma + bold(b)) times gamma'. $],
  )
]

#proofbox[
  定理 2.21 的表述方式使它能够处理多个约束，因此定理 2.20 也可以推广到不止一个约束。所以在定理 2.23 中也可以有除长度以外的更多约束。因此，(i) 与 (ii) 的等价性可以按照得到定理 2.23 的同样论证来证明。这里，对等式 $chevron.l T, T chevron.r = 1$ 求导得到
  $ chevron.l T''', T chevron.r = -3 chevron.l T, T'' chevron.r. $
  (ii) 与 (iii) 的等价性来自等式
  $ (T'' + 3/2 chevron.l T', T' chevron.r T - mu T times T' - lambda T)' &= T''' - chevron.l T''', T chevron.r T \
    &quad + 3/2 chevron.l T', T' chevron.r T' - mu T times T'' - lambda T', $
  这同样可以通过对 $chevron.l T, T chevron.r = 1$ 求导来验证。(iv) 只是 (iii) 中正交于 $T$ 的分量，所以它由 (iii) 推出。为证明 (iv) 蕴涵 (iii)，需要证明 (iv) 蕴涵存在常数 $lambda$，使得在 (iv) 成立时，(iii) 中平行于 $T$ 的分量方程也成立；事实确实如此：
  $ &(chevron.l T'', T chevron.r + 3/2 chevron.l T', T' chevron.r + chevron.l bold(a), T chevron.r)' \
    &= (1/2 chevron.l T', T' chevron.r + chevron.l bold(a), T chevron.r)' \
    &= chevron.l T'' + bold(a), T' chevron.r = chevron.l mu T times T', T' chevron.r = 0. $
  为证明 (iv) 与 (v) 等价，首先注意 (iv) 的左端正交于 $T$，所以 (v) 等价于把 (iv) 与 $T$ 作叉积所得的方程
  $ T times T'' + T times bold(a) + mu T' = 0, $
  即
  $ 0 = (T times T' + gamma times bold(a) + mu T)'. $
  因此 (iv) 等价于 (v)。把 (v) 中的方程与 $T$ 作叉积，得到
  $ -gamma'' = -(bold(a) times gamma) times gamma' = bold(b) times gamma', $
  它等价于 (vi)。为证明 (vi) 蕴涵 (v)，注意 (v) 中方程正交于 $T$ 的分量等价于 (vi)。这意味着只需在 (vi) 的基础上证明：不含 $mu T$ 的那些项之和与 $T$ 的标量积为常数。确实如此：
  $ -chevron.l T, gamma times bold(a) + bold(b) chevron.r = chevron.l T, T' chevron.r = 0. $
  #h(1fr) □
]

1858 年，古斯塔夫·基尔霍夫认识到（参见 [19]），在 (ii) 或 (iii) 的形式中，关于 $T$ 的方程描述了一个重对称陀螺（或回转仪）轴的运动。向量 $bold(a)$ 描述重力方向，$mu$ 与陀螺的旋转速度有关（见图 5.4）。图 5.5 展示了定理 5.7 中 (vi) 给出的刻画的一个有趣特例：假设 $bold(b) = 0$、$bold(a) != 0$ 且
$ chevron.l bold(e)_3, bold(a) chevron.r = chevron.l bold(e)_3, gamma(a) chevron.r = chevron.l bold(e)_3, gamma'(a) chevron.r = 0. $
则 (vi) 中的方程可以写为
$ gamma'' = chevron.l gamma', bold(a) chevron.r gamma - chevron.l gamma', gamma chevron.r bold(a), $
因此函数
$ g : [a,b] -> RR, quad g = chevron.l bold(e)_3, gamma chevron.r $
满足线性二阶方程
$ g'' = chevron.l gamma', bold(a) chevron.r g, $
附带初始条件 $g(a) = g'(a) = 0$。由此推出 $g$ 恒为零，且 $gamma$ 的像包含在平面 $RR^2 subset RR^3$ 中，该平面由 $E = {(x,y,z) in RR^3 | z = 0}$ 给出。假设 $gamma$ 具有单位速度，$T$ 是 $gamma$ 的单位切向量，$kappa$ 是其曲率，则可以把 (vi) 中的方程进一步改写为
$ kappa J T &= chevron.l T, bold(a) chevron.r gamma - chevron.l T, gamma chevron.r bold(a) \
  &= (chevron.l gamma, J bold(a) chevron.r)/(chevron.l bold(a), bold(a) chevron.r) (chevron.l T, bold(a) chevron.r J bold(a) - chevron.l T, J bold(a) chevron.r bold(a)) \
  &= chevron.l gamma, J bold(a) chevron.r J T. $
上面第二个等式可以通过把 $gamma$ 展开为
$ gamma = chevron.l gamma, bold(a)/(|bold(a)|) chevron.r bold(a)/(|bold(a)|) + chevron.l gamma, J bold(a)/(|bold(a)|) chevron.r J bold(a)/(|bold(a)|) $
来验证；第三个等式则来自对 $T$ 的类似展开。这意味着 $kappa(x)$ 与 $gamma(x)$ 到 $RR^2$ 中过原点、方向为 $bold(a)/(|bold(a)|)$ 的直线的距离成正比：
$ kappa = chevron.l gamma, J bold(a) chevron.r. $
奇妙的是，这正是雅各布·伯努利在 1691 年给出的平面弹性曲线描述（历史综述见 [25]，或 [14]）。

#fig("5.4", [基尔霍夫证明，当弹性曲线以单位速度行进时，其切向量 $T$ 遵循陀螺轴的运动。这张长时间曝光照片经 Javier Villegas 许可转载自 [41]。], width: 76%)

#fig("5.5", [单位速度弹性曲线 $gamma$ 可以描述为带电粒子在线性磁场 $p |-> B(p) = bold(a) times p + bold(b)$ 中运动的轨道。若初始速度 $T(a)$ 正交于 $B(gamma(a))$，则弹性曲线位于一个平面内。], width: 72%)

== 5.3　涡丝流

涡丝是运动流体中涡量奇异集中的曲线。常见的例子是龙卷风与烟圈。涡丝运动的数学理论始于开尔文勋爵，他在 1880 年研究了直涡丝小扰动的演化（参见 [39]）。后来，这些扰动被称为开尔文波。细涡丝的完整演化方程由图利奥·列维-奇维塔及其学生路易吉·桑特·达·里奥斯于 1906 年发现。详细历史见 [34]。在数学上，涡丝的运动可以用曲线的单参数族 $gamma_t$ 来描述，达·里奥斯方程说这个单参数族满足
$ dot(gamma)_t = (d gamma_t)/(d s) times (d^2 gamma_t)/(d s^2). $
1972 年出现了另一个突破（参见 [15]）：桥本秀典（Hidenori Hasimoto）证明了达·里奥斯方程等价于非线性薛定谔方程：

#fig("5.6", [按达·里奥斯方程演化的曲线，经 William Irvine 许可改编自 [20]。], width: 76%)

#thm("5.8")[
  设 $t |-> gamma_t$（$t in [t_1,t_2]$）是单位速度曲线 $gamma_t : [a,b] -> RR^3$ 的光滑单参数族，且满足达·里奥斯方程。设 $T_t$ 是 $gamma_t$ 的单位切向量场。则存在单位向量 $W_t in T_t(a)^perp$ 的光滑族 $t |-> W_t$，使得曲线 $gamma_t$ 的相应曲率函数族 $t |-> kappa_t$ 满足
  $ J dot(kappa)_t + kappa_t'' + (|kappa_t|^2)/2 kappa_t = 0. $
]

#proofbox[
  任取单位向量 $hat(W) in T_(t_1)(a)^perp$，并对 $t in [t_1,t_2]$ 定义单位向量族 $W_t in T_t(a)^perp$ 为线性初值问题
  $ W_(t_1) = hat(W), quad dot(W)_t = -chevron.l W_t, dot(T)_t(a) chevron.r T_t(a) - 1/2 chevron.l T_t'(a), T_t'(a) chevron.r T_t(a) times W_t $
  的解。设 $Z_t$ 是沿 $gamma_t$ 满足 $Z_t(a) = W_t$ 的平行法向量场。由定理 5.4，
  $ &(chevron.l dot(Z)_t, T_t times Z_t chevron.r + 1/2 chevron.l T_t', T_t' chevron.r)' \
    &= chevron.l T_t, dot(T)_t times T_t' chevron.r + chevron.l T_t', T_t'' chevron.r \
    &= chevron.l T_t, (T_t times T_t'') times T_t' chevron.r + chevron.l T_t', T_t'' chevron.r = 0, $
  其中我们使用了假设：$gamma_t$ 对所有 $t$ 满足达·里奥斯方程，这蕴涵
  $ dot(T) = T times T''. $
  由构造，$W_t = Z_t(a)$，因此
  $ (chevron.l dot(Z)_t, T_t times Z_t chevron.r + 1/2 chevron.l T_t', T_t' chevron.r)(a) = 0, $
  从而
  $ chevron.l dot(Z)_t, T_t times Z_t chevron.r = -1/2 chevron.l T_t', T_t' chevron.r. $
  利用第 4.3 节中 $T''$ 与 $T'''$ 的公式以及定理 5.5，便可推出
  $ N(dot(kappa)_t - (|kappa_t|^2)/2 J kappa_t) equiv (N kappa_t)dot &= -(T')dot = -(gamma_t'')dot = -dot(gamma)_t'' \
    &= -T' times T'' - T times T''' \
    &= |kappa_t|^2 T' times T - T times N(|kappa_t|^2 kappa_t - kappa_t'') \
    &= T times (N kappa_t'') = N(J kappa_t'') mod T, $
  其中 $N$ 仍用于定义 $kappa$ 的平行法向量场矩阵。这说明 $t |-> kappa_t$ 满足非线性薛定谔方程。 #h(1fr) □
]

非线性薛定谔方程早已被知道是一类所谓的孤子方程，因此达·里奥斯方程也拥有无穷多个运动常数。最后，1983 年马斯登（Marsden）与温斯坦（Weinstein）把涡丝运动确立为一种独立的哈密顿力学系统（参见 [28]；综述文章见 [10]）。

图 3.4 中的闭曲线是弯曲能量在固定长度与固定所围面积约束下的临界点（参见 [2, 图 8]）。可以证明，这条曲线是达·里奥斯方程的一个对所有 $t in RR$ 都有定义的解 $t |-> gamma_t$ 的初始曲线 $gamma_0$。事实上，还可以证明这个解关于 $t$ 是周期的。这个解（见图 5.7）与图 5.6 中涡丝的定性行为相当吻合。

#fig("5.7", [按达·里奥斯方程演化的初始曲线，其表现与涡丝的定性行为吻合（参见图 5.6）。因此所得的流也称为“涡丝流”或“烟圈流”。], width: 78%)

#defn("5.9")[
  若存在向量 $bold(a), bold(b) in RR^3$，使得对所有 $bold(p) in RR^3$ 都有
  $ X(bold(p)) = bold(a) times bold(p) + bold(b), $
  则称向量场 $X : RR^3 -> RR^3$ 为*无穷小刚体运动*。
]

下面是定理 5.7 中 (v) 的重述：

#thm("5.10")[
  曲线 $gamma : [a,b] -> RR^3$ 是弹性曲线，当且仅当存在无穷小刚体运动 $X$，使得对曲线上每一点，由达·里奥斯方程规定的速度 $dot(gamma)$ 都等于在该点处计算 $X$ 所得的值：
  $ dot(gamma) = X compose gamma. $
]

图 5.8 给出了闭弹性曲线及其在达·里奥斯方程下的演化。

#fig("5.8", [由定理 5.7，按达·里奥斯方程演化的弹性曲线只经历刚体运动。这些刚体运动可以是纯平移（左）、纯旋转（右）或螺旋运动（中）。], width: 78%)

== 5.4　总挠率平方

对于像雅各布·伯努利与莱昂哈德·欧拉这样的微分几何先驱（历史综述见 [25]），研究弹性曲线的动机是确定一根理想弹性细丝的形状 $gamma$（它出厂时原本是固定长度的直线段）。这种细丝在稳定平衡位置时，其形变中储存的弹性能达到极小。由于伯努利（1691）与欧拉（1744）关注的是平面曲线，第 1.3 节引入的弯曲能量足以建模弹性能。

后来，拉格朗日（1788，参见 [22]）与比内（Binet，1844，参见 [5]）认识到，对于空间中的细丝，仅靠弯曲能量不能解释弹性能的所有相关贡献。另见 [40] 和 [4]。

在 $RR^3$ 中必须考虑细丝的内扭转：设想在细丝原本笔直形状的表面上，用一条彩色线标出一个平行法向量场。若把细丝弯到空间中，并想知道形变中储存的弹性能，只知道细丝最终形状 $gamma$ 是不够的；还必须知道彩色线在变形后的曲线上跑到哪里。彩色线所显示的细丝扭转会贡献弹性能，即使曲线本身完全没有改变（参见图 5.9）。这意味着 $RR^3$ 中的弹性细丝更适宜建模为*标架曲线*：

#fig("5.9", [上：没有扭转的弹性细丝，如红线所示。下：形状相同的同一细丝，只是被扭转了（经 Geoff Goss 许可转载自 [14]）。], width: 74%)

#defn("5.11")[
  $RR^3$ 中的*标架曲线*是指曲线 $gamma : [a,b] -> RR^3$ 连同沿 $gamma$ 的单位法向量场 $N$。
]

我们通常不在曲线上画许多箭头，而是在略微加粗的曲线上标一条彩色线来表示单位法向量场 $N$。

#defn("5.12")[
  对于沿曲线 $gamma : [a,b] -> RR^3$ 的单位法向量场 $N$，由
  $ tau = chevron.l (d N)/(d s), T times N chevron.r $
  给出的函数 $tau : [a,b] -> RR$ 称为 $N$ 的*挠率*。
]

挠率 $tau$ 度量 $N$ 偏离平行法向量场的程度。选定单位向量 $W_a in T(a)^perp$ 与 $W_b in T(b)^perp$ 后，也可以为标架曲线指定总挠率角：
$ cal(T)_W(gamma, N) := beta - alpha, $
其中角度 $alpha, beta in RR slash (2 pi ZZ)$ 由
$ N(a) = cos alpha W_a + sin alpha T(a) times W_a, quad N(b) = cos beta W_b + sin beta T(b) times W_b $
定义。$cal(T)_W(gamma, N)$ 与曲线 $gamma$ 自身的总挠率 $cal(T)_W(gamma)$ 有如下关系：

#thm("5.13")[
  设 $N$ 是沿具有单位切向量场 $T$ 的曲线 $gamma : [a,b] -> RR^3$ 的、挠率为 $tau$ 的单位法向量场。则对任意选定的单位向量 $W_a in T(a)^perp$ 与 $W_b in T(b)^perp$，有
  $ cal(T)_W(gamma, N) equiv cal(T)_W(gamma) + integral_a^b tau d s quad (mod 2 pi ZZ). $
]

#proofbox[
  设 $Z$ 是沿 $gamma$ 满足 $Z(a) = W_a$ 的平行法向量场。则存在唯一函数 $eta : [a,b] -> RR$，满足 $eta(a) = alpha$ 且
  $ N = cos eta Z + sin eta T times Z. $
  我们有
  $ tau = chevron.l (d N)/(d s), T times N chevron.r &= chevron.l -(d eta)/(d s) sin eta Z + (d eta)/(d s) cos eta T times Z, -sin eta Z + cos eta T times Z chevron.r \
    &= (d eta)/(d s). $
  此外，
  $ Z(b) = cos cal(T)_W(gamma) W_b + sin cal(T)_W(gamma) T(b) times W_b, $
  因此
  $ cos beta W_b + sin beta T(b) times W_b &= N(b) = cos eta(b) Z(b) + sin eta(b) T(b) times Z(b) \
    &= cos(cal(T)_W(gamma) + eta(b)) W_b + sin(cal(T)_W(gamma) + eta(b)) T(b) times W_b. $
  这意味着
  $ cal(T)_W(gamma, N) + alpha &equiv beta equiv cal(T)_W(gamma) + eta(b) \
    &equiv cal(T)_W(gamma) + eta(a) + integral_a^b (d eta)/(d s) \
    &equiv cal(T)_W(gamma) + alpha + integral_a^b tau. $
  #h(1fr) □
]

定理 5.13 也解释了为什么使用“总挠率”这一术语。

图 5.9（取自 [14]）的底部展示了一种位形：细丝的端点仍与松弛位形中相同，因此鉴于长度固定，曲线 $gamma$ 仍是直线段。然而，附加的能量已经储存在标架的扭转中。在图 5.10 中，把端点移得更近，使细丝能够偏离弯曲能量的极小形状，以减小其内扭转。

#fig("5.10", [与图 5.9 相同的细丝。细丝仍被扭转相同的量，但端点被移得更近（经 Geoff Goss 许可转载自 [14]）。], width: 74%)

可以证明，在细丝很细的极限（厚度趋于零）下，这部分附加能量具有形式
$ c cal(S)(gamma, N), $
其中 $c$ 是正常数，$cal(S)(gamma, N)$ 定义如下：

#defn("5.14")[
  设 $N$ 是沿曲线 $gamma : [a,b] -> RR^3$ 的、挠率为 $tau$ 的单位法向量场。则标架曲线 $(gamma, N)$ 的*总挠率平方*定义为
  $ cal(S)(gamma, N) = 1/2 integral_a^b tau^2 d s. $
]

常数 $c$ 依赖材料性质与细丝厚度 $r$。按照 [37]，我们称 $c$ 为*扭转模量*。我们采用定义 1.19 中弯曲能量的单位。从恢复力矩与弯曲刚度的公式出发，可以求出
$ c = G/E = 1/(2(1 + nu)), $
其中 $G$ 是细丝材料的剪切模量，$E$ 是杨氏模量，$nu$ 是泊松比。根据一张常见材料泊松比表（参见 [9]），无量纲常数 $c$ 介于 $1/3$ 与 $1/2$ 之间。例如铜丝的 $c = 3/8$。DNA 链的扭转与弯曲（那里没有真正的“材料”）也可以用同样方式建模，见 [37] 中的方程 4.1。取决于环境条件，有 $1/2 <= c <= 2$（见图 5.11）。

#fig("5.11", [由于扭转模量不同，用铜丝（上，$c = 3/8$）或 DNA 链（下，$c = 9/5$）形成相同曲线形状需要不同的扭转量。], width: 78%)

幸运的是，正如我们将在第 5.5 节看到的，$c$ 的具体取值对弹性曲线的可能形状没有影响；这里的弹性曲线指给定长度、且是总弹性能 $cal(B) + cal(S)$ 的临界点的曲线 $gamma$。$c$ 的取值只影响与这样的曲线 $gamma$ 相配的法向量场 $N$，而不影响 $gamma$ 自身的形状。

== 5.5　弹性标架曲线

在第 5.4 节中，我们考察了出厂时为直线段的理想弹性细丝（建模为标架曲线 $(gamma, N)$）所储存的弹性能（包括由内扭转贡献的部分）。这里我们将证明，对于这种细丝的能量平衡位形，曲线 $gamma$ 是弹性曲线（定义 5.6），且单位法向量场 $N$ 的挠率 $tau$ 为常数。

#defn("5.15")[
  设 $gamma : [a,b] -> RR^3$ 是曲线，$N$ 是沿 $gamma$ 的单位法向量场。若标架曲线的光滑单参数族 $t |-> (gamma_t, N_t)$ 对区间 $[a,b]$ 端点附近所有 $x$ 都满足 $gamma_t(x) = gamma(x)$ 与 $N_t(x) = N(x)$，则称该族在 $[a,b]$ 的*内部具有支集*。
]

#defn("5.16")[
  若标架曲线 $(gamma, N)$ 对所有在 $[a,b]$ 内部具有支集且保持长度（即满足
  $ (d)/(d t)|_(t=0) cal(L)(gamma_t) = 0 $）
  的变分 $t |-> (gamma_t, N_t)$ 都有
  $ (d)/(d t)|_(t=0) (cal(B)(gamma_t) + c cal(S)(gamma_t, N_t)) = 0, $
  则称它是具有*扭转模量* $c > 0$ 的*弹性标架曲线*。
]

$RR^3$ 中的哪些曲线 $gamma$ 能够补充一个单位法向量场 $N$，使得 $(gamma, N)$ 成为弹性标架曲线？结果表明，这些曲线恰好是弹性曲线：

#thm("5.17")[
  $RR^3$ 中的标架曲线 $(gamma, N)$ 是具有扭转模量 $c$ 的弹性标架曲线，当且仅当它的挠率 $tau$ 为常数，且 $gamma$ 是
  $ cal(B) + c tau cal(T) $
  在固定长度 $cal(L)$ 约束下的临界点。
]

#proofbox[
  设 $(gamma, N)$ 是具有扭转模量 $c$ 的弹性标架曲线。先考虑 $[a,b]$ 内部具有支集、且曲线本身完全不动（即对所有 $t$ 都有 $gamma_t = gamma$）的特殊变分 $t |-> (gamma_t, N_t)$。对这些变分有
  $ (d)/(d t)|_(t=0) cal(B)(gamma_t) = 0. $
  考虑的法向量场形如
  $ N_t = cos(t alpha) N + sin(t alpha) T times N, $
  其中 $alpha : [a,b] -> RR$ 是在 $[a,b]$ 内部具有支集的函数。于是 $dot(N) = alpha T times N$、$dot(T) = 0$、$dot(d s) = 0$，并且
  $ dot(tau) &= chevron.l (d N)/(d s), T times N chevron.r' = chevron.l (d dot(N))/(d s), T times N chevron.r + chevron.l (d N)/(d s), T times dot(N) chevron.r \
    &= (d alpha)/(d s) chevron.l T times N, T times N chevron.r + alpha chevron.l (d N)/(d s), T times (T times N) chevron.r \
    &= (d alpha)/(d s). $
  因此，对所有这样的函数 $alpha$，有
  $ 0 &= (d)/(d t)|_(t=0) (cal(B)(gamma_t) + c cal(S)(gamma_t, N_t)) = c (d)/(d t)|_(t=0) integral_a^b tau^2/2 d s \
    &= c integral_a^b tau dot(tau) d s = c integral_a^b tau (d alpha)/(d s) d s \
    &= c integral_a^b tau alpha' = -c integral_a^b tau' alpha, $
  从而必有 $tau' = 0$。

  现在设 $t |-> gamma_t$ 是 $gamma$ 的、在 $[a,b]$ 内部具有支集且满足
  $ (d)/(d t)|_(t=0) cal(L)(gamma_t) = 0 $
  的任意变分。对小 $t$，我们可以通过把 $N(x)$ 投影到 $T_t(x)^perp$（其中 $T_t$ 是 $gamma_t$ 的单位切向量场）来定义沿 $gamma_t$ 的单位法向量场 $N_t$（在区间 $[a,b]$ 端点附近等于 $N$）：
  $ N_t := (N - chevron.l N, T_t chevron.r T_t)/(|N - chevron.l N, T_t chevron.r T_t|). $
  于是由定理 5.13 及 $(d)/(d t)|_(t=0) cal(L)(gamma_t) = 0$，有
  $ (d)/(d t)|_(t=0) (cal(B) + c tau cal(T))(gamma_t, N_t) &= (d)/(d t)|_(t=0) cal(B)(gamma_t) + c tau integral_a^b dot(tau) d s \
    &= (d)/(d t)|_(t=0) cal(B)(gamma_t) + c integral_a^b tau dot(tau) d s + c tau^2/2 dot(cal(L)) \
    &= (d)/(d t)|_(t=0) (cal(B)(gamma_t) + c cal(S)(gamma_t, N_t)) = 0. $
  这就证明了命题的“仅当”方向。“当”方向留给读者。 #h(1fr) □
]

== 5.6　Frenet 法向量

#defn("5.18")[
  设 $N : [a,b] -> RR^n$ 是沿具有单位切向量 $T$ 的曲线 $gamma : [a,b] -> RR^n$ 的单位法向量场。若存在函数 $kappa_f : [a,b] -> RR$ 使得
  $ (d T)/(d s) = -kappa_f N, $
  则称 $N$ 为*Frenet 法向量场*。
]

若忽略重力影响，像图 5.12 中那种（没有方向舵的）飞机参考系中指向上的单位向量，将是其飞行路径的 Frenet 法向量（见图 5.13）。曲线 $gamma : [a,b] -> RR^2$ 恰好有两个单位法向量场，且二者都是 Frenet 的。其中 $N = -J T$ 的那个满足 $kappa_f = kappa$，这里 $kappa$ 是 $gamma$ 的曲率函数。

#fig("5.12", [没有方向舵的飞机参考系中的竖直向量，是其飞行路径的 Frenet 法向量。], width: 76%)

#fig("5.13", [沿空间曲线的 Frenet 法向量。], width: 76%)

并非 $RR^3$ 中的每条曲线都有 Frenet 法向量场。例如，对曲线（参见 [36, 第 1 章]）
$ gamma : [-1,1] -> RR^3, quad gamma(x) = cases(vec(x, e^(1/x), 0) & x < 0, vec(0,0,0) & x = 0, vec(x, 0, e^(-1/x)) & x > 0), $
任何 Frenet 法向量场 $N$ 都必须满足（见图 5.14）
$ N(x) = cases(plus.minus bold(e)_3 & x < 0, plus.minus bold(e)_2 & x > 0), $
而这对光滑映射是不可能的。图 5.14 展示了一条由四段平面曲线光滑拼接而成的曲线，以及为它定义 Frenet 法向量场的一次尝试。

#fig("5.14", [即使在某个开稠密集上存在 Frenet 法向量场，整条曲线上也可能不存在这样的场。], width: 78%)

即使 Frenet 法向量场在 $[a,b]$ 的某个开稠密集上存在（一般而言这并不能保证），它也可能出现比前一个例子中的跳跃间断更糟糕的奇性。例如，对曲线
$ gamma : [-1,1] -> RR^3, quad gamma(x) = cases(vec(x, e^(1/x) cos(1/x), e^(1/x) sin(1/x)) & x < 0, vec(x,0,0) & x >= 0) $
的任何 Frenet 法向量场都将具有无界的旋转速度，如图 5.15 所示。Frenet 法向量在十九世纪中叶被引入后，很快成为研究曲线的流行工具。十九世纪后半叶，复分析与代数几何强势进入数学舞台，而拓扑学（当然还有微分拓扑）仍处于幼年时期。在那个年代，假定所研究的曲线 $gamma$ 是实解析的（局部可表示为幂级数）似乎很自然。而每条实解析曲线确实都有 Frenet 法向量场：

#fig("5.15", [除一个点外，这条曲线有 Frenet 法向量。然而其旋转速度 $tau$ 无界。], width: 78%)

#thm("5.19")[
  若 $gamma : [a,b] -> RR^n$ 是实解析的，则 $gamma$ 有 Frenet 标架。
]

#proofbox[
  不妨假设 $gamma$ 具有单位速度。若 $gamma$ 参数化一条直线段的一部分，则沿 $gamma$ 的每个单位法向量场都是 Frenet 的，命题得证。否则，由于 $gamma$ 的实解析性，使 $gamma''$ 为零的参数值 $x_1, dots, x_m in [a,b]$ 只有有限多个。在由点 $a, x_1, dots, x_m, b$ 中相邻两点界定的每个子区间上，都存在唯一到符号的 Frenet 法向量场，由 $N = gamma''/(|gamma'')|$ 得到。因此只需证明在每个 $x_j$ 的邻域内也存在唯一到符号的 Frenet 法向量场；最后再把各段符号拼合即可。

  设 $gamma$ 在 $x_j$ 附近展开为
  $ gamma(x) = sum_(k=0)^infinity a_k (x - x_j)^k $
  其中 $a_k in RR^n$。则
  $ gamma''(x) = sum_(k=2)^infinity k(k-1) a_k (x - x_j)^(k-2), $
  并且存在指标 $ell in NN$，使得 $a_k = 0$（$k = 2, dots, ell - 1$），但 $a_ell != 0$。于是
  $ gamma'' = (x - x_j)^(ell-2) sum_(k=0)^infinity (ell + k)(ell + k - 1) a_(ell+k) (x - x_j)^k =: (x - x_j)^(ell-2) eta(x), $
  其中在 $x_j$ 的某个邻域内对所有 $x$ 都有 $eta(x) != 0$。在这个邻域内
  $ N(s) := eta/(|eta|) $
  就是所需的 Frenet 法向量场。 #h(1fr) □
]

如今，对曲线的标准假设是光滑的，即无限次可微。由于对 $n >= 3$，并非 $RR^n$ 中每条 $C^infinity$ 曲线都有 Frenet 法向量场，因此这些场不能用来研究 $RR^n$ 中光滑曲线的整体问题。此外，在作用于空间曲线的数值算法中使用 Frenet 法向量时，在不具有 Frenet 法向量的曲线附近可能引发意外行为。
