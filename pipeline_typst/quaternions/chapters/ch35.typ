#import "../style.typ": *


= 第35章　经典模群

本章介绍经典模群 $PSL_2(ZZ) subset.eq PSL_2(RR)$。这是一个作用在上半平面上的离散群，由于它在整个数学中所扮演的角色而得到广泛研究。我们通过基本域详细考察该群，并以数论中的一些应用作为结束。本章将为本书后半部分所寻求的推广提供动机与实例。

关于经典模群有许多参考文献，包括 Apostol [Apo90, Chapter 2]、Diamond–Shurman [DS2005, Chapter 2] 以及 Serre [Ser73, Chapter VII]。

== 35.1　▷基本集合

#defn("35.1.1")[经典模群是由下式定义的 $PSL_2(RR)$ 的子群：
$ PSL_2(ZZ) = { gamma = mat(a, b; c, d) : a, b, c, d in ZZ, a d - b c = 1 }/{ plus.minus 1}. $

群 $PSL_2(ZZ)$ 通过线性分式变换忠实地作用在上半平面 $H^2$ 上；赋予 $H^2$ 双曲度量后，该作用是保持定向的等距变换。

由于 $ZZ subset.eq RR$ 是离散的，所以 $SL_2(ZZ) subset.eq M_2(ZZ) subset.eq M_2(RR)$ 也是离散的，因此 $PSL_2(ZZ) subset.eq PSL_2(RR)$ 是一个富克斯群（定义 34.7.3）。]

*35.1.2.* 我们首先要做的是试图根据这一作用理解经典模群的结构。令
$ S := mat(0, -1; 1, 0), quad T := mat(1, 1; 0, 1) in PSL_2(ZZ). $

于是，对于 $z in H^2$，有 $S z = -1/z$，因此 $S$ 将单位圆 ${z in CC : abs(z) = 1}$ 映到自身，并固定点 $z = i$；而对于 $z in H^2$，$T z = z + 1$，其作用是平移。我们计算得到 $S^2 = 1$（在 $PSL_2(ZZ)$ 中），并且
$ S T = mat(0, -1; 1, 1), $
所以 $(S T)^3 = 1$。

*35.1.3.* 稍后我们将看到，$PSL_2(ZZ)$ 由 $S$ 与 $T$ 生成，其极小关系集由 $S^2 = (S T)^3 = 1$ 给出。为此，我们考察 $PSL_2(ZZ)$ 作用于 $H^2$ 的一个基本集合（参见定义 34.1.14）。令
$ ◊ := { z in H^2 : abs(R e z) le 1/2 and abs(z) ge 1 }. $

集合 $◊$ 是一个双曲三角形，其顶点为
$ omega = (-1 + sqrt( -3))/2, quad -omega^2 = (1 + sqrt(-3))/2, quad infinity. $
由 $S,T$ 的词所得到的 $◊$ 的平移副本如图 35.1.4 所示，它们铺满整个平面。

#fig("35.1.4")[将 $H^2$ 铺成 $SL_2(ZZ)$ 基本域的镶嵌]

由高斯–博内公式 33.6.8（或习题 35.1），
$ a r e a(◊) = pi - 2 pi/3 = pi/3. $ <equation>35.1.5</equation>

元素 $S,T$ 在该三角形的边上的作用如图 35.1.6 所示。

#fig("35.1.6")[$S,T$ 在 $◊$ 上的作用]

在单位圆盘中，三角形 $◊$ 如图 35.1.7 所示。

#fig("35.1.7")[$D^2$ 中的 $◊$]

下面三个引理描述集合 $◊$ 与 $Gamma$ 的关系。

#lem("35.1.8")[对于所有 $z in H^2$，存在一个词 $gamma in l a n g l e S, T r a n g l e$，使得 $gamma z in ◊$。]

*证明.* 实际上，我们可以用算法确定这样的词。首先平移 $z$，使得 $abs(R e z) le 1/2$。如果 $abs(z) ge 1$，则已经完成；否则，如果 $abs(z) < 1$，那么
$ I m(-1/z) = frac(I m z, abs(z)^2) > I m z. $ <equation>35.1.9</equation>

我们重复这一过程，得到一列元素 $z = z_1, z_2, dots$，满足
$ I m z_1 < I m z_2 < dots. $
我们断言这一过程在有限步之后终止。事实上，由 (33.3.9)，对于
$ g = mat(a, b; c, d) in PSL_2(RR), $
有
$ I m(g z) = frac(I m z, abs(c z + d)^2), $
而满足 $abs(c z+d) < 1$ 的 $c,d in ZZ$ 的数目是有限的：集合 $ZZ + ZZ z subset.eq CC$ 是一个格，因此范数有界的元素只有有限多个。（或者，根据定理 34.5.1，轨道 $Gamma z$ 是离散的——也可以参见命题 34.7.2 中给出的直接论证——因此它与紧集
$ K = { z' in H^2 : abs(R e(z')) le 1/2 and I m z le I m z' le 1 } $
的交是有限的。）过程终止时，我们就找到了一个由 $S,T$ 构成的词 $gamma$，使得 $gamma z in ◊$。□

证明中展示的过程称为约化算法。

#lem("35.1.10")[令 $z,z' in ◊$，并假设 $z in i n t(◊)$ 位于 $◊$ 的内部。如果 $z' = gamma z$，其中 $gamma in Gamma$，那么 $gamma = 1$ 且 $z = z'$。]

*证明.* 设
$ z' = gamma z, quad gamma = mat(a, b; c, d) in Gamma. $
我们有
$ I m z' = frac(I m z, abs(c z+d)^2). $
首先假设 $I m z' ge I m z$；于是
$ abs(c z+d)^2 = (c R e z + d)^2 + c^2 (I m z)^2 le 1. $ <equation>35.1.11</equation>

由于 $I m z > I m omega = sqrt(3)/2$，由 (35.1.11) 可得 $c^2 le 4/3$，所以 $abs(c) le 1$。

如果 $c = 0$，那么 $a d - b c = a d = 1$，故 $a = d = plus.minus 1$，于是
$ z' = gamma z = z plus.minus b, $
这立即推出 $b = 0$，从而 $gamma = 1$，正如所声称的那样。

如果 $abs(c) = 1$，则条件
$ (c R e z + d)^2 le 1 - (I m z)^2 le 1 - 3/4 = 1/4 $
以及 $abs(R e z) < 1/2$ 一起推出 $d = 0$；但此时
$ abs(c z+d) = abs(z) le 1, $
而由于 $z in i n t(◊)$，我们有 $abs(z) > 1$，矛盾。

如果 $I m z' < I m z$，则交换 $z,z'$ 的角色，并且 (35.1.11) 中是不等号严格成立；用同样的论证以及较弱的不等式 $abs(R e z) le 1/2$，我们得到 $abs(z) < 1$，矛盾。□

#lem("35.1.12")[元素 $S,T$ 生成
$ Gamma = PSL_2(ZZ). $]

*证明.* 令 $z = 2i in i n t(◊)$。取 $gamma in Gamma$，并令 $z' = gamma z$。由引理 35.1.8，存在一个由 $S,T$ 构成的词 $gamma'$，使得 $gamma' z' in ◊$。由引理 35.1.10，有
$ gamma' z' = (gamma' gamma)z = z, $
所以 $gamma' gamma = 1$，从而 $gamma = gamma' in l a n g l e S,T r a n g l e$。□

尽管我们始终在 $PSL_2(ZZ)$ 中工作，但由引理 35.1.12 可知，矩阵 $S,T$ 也生成 $SL_2(ZZ)$，因为 $S^2 = -1$。关于引理 35.1.12 的另一种证明，见习题 35.3。

#cor("35.1.13")[集合 $◊$ 是 $PSL_2(ZZ) arrow.r H^2$ 的基本集合。]

*证明.* 根据引理 35.1.8 和 35.1.10（回忆基本集合的定义，即定义 34.1.14），该陈述成立。□

*35.1.14.* 如果 $z in ◊$ 且 $Stab_Gamma(z) ne {1}$，我们断言以下三种情形之一成立：

(a) $z = i$，且 $Stab_Gamma(i) = l a n g l e S r a n g l e tilde.eq ZZ slash 2ZZ$；

(b) $z = omega$，且 $Stab_Gamma(omega) = l a n g l e S T r a n g l e tilde.eq ZZ slash 3ZZ$；或

(c) $z = -omega^2$，且
$ Stab_Gamma(-omega^2) = l a n g l e T S r a n g l e = T Stab_Gamma(omega) T^(-1). $

事实上，设 $gamma z = z$，其中
$ gamma = mat(a, b; c, d) in Gamma, quad gamma ne 1. $
则
$ c z^2 + (d-a)z - b = 0, $
所以 $c ne 0$，并且
$ z = frac((a-d) + sqrt(D), 2c), quad D = Tr(gamma)^2 - 4 in ZZ_<0. $

因此 $D = -4$ 或 $D = -3$。无论哪种情形，由于 $z in ◊$，我们都有 $I m z ge sqrt(3)/2$，所以必须有 $c = plus.minus 1$；将 $gamma$ 替换为 $-gamma$ 后，不妨取 $c = 1$。

如果 $D = -4$，则 $Tr(gamma) = a+d = 0$，所以 $z = a+i$，并且 $a = 0 = d$、$c = 1 = -b$，即 $z = i$，我们处于情形 (a)。

如果判别式为 $-3$，类似的论证给出
$ z = ((a plus.minus 1) + sqrt(-3))/2, $
所以 $a = 0$，我们处于情形 (b) 或 (c)。

因此，如果 $gamma in PSL_2(ZZ)$ 具有有限阶，那么 $gamma$ 固定某个点；于是 $gamma$ 的某个共轭元会固定 $◊$ 中的某个点，因此由上述论证，$gamma$ 在 $PSL_2(ZZ)$ 中共轭于 $S$ 或 $S T$。

令 $Y = Gamma backslash H^2$。将基本域粘合起来，得到一个同胚

$Y = Gamma backslash H^2 tilde.eq P^1(bb(C)) setminus {infinity} tilde.eq bb(C)$。

极限点 $infinity$ 在 $Gamma$ 下的轨道是 $P^1(bb(Q)) subset.eq b d H^2$；令 $H^2_* = H^2 union P^1(bb(Q))$，则有一个同胚

$X = Gamma backslash H^2_* tilde.eq P^1(bb(C))$，

如图 35.1.15 所示。

#fig("35.1.15")[作为轨道曲面与黎曼曲面的 $Y$]

除去具有非平凡稳定子的轨道 $Gamma_i$、$Gamma_omega$ 外，$H^2$ 上的复结构下降，并赋予 $Y setminus {Gamma_i, Gamma_omega}$ 黎曼曲面的结构。稍后通过研究格的模，我们将给出一个显式的全纯同构 $j : Y arrow.r bb(C)$。

*35.1.16.* 根据 34.8.11，当我们记住两个非平凡稳定子时，商 $Y$ 具有良好复一维轨道的结构。

另一种方法是如下赋予 $X$ 紧黎曼曲面的结构。令 $z_0 in ◊ union {infinity}$。若 $z_0 = infinity$，则取图 $z mapsto e^(2 pi i z)$。否则，令 $e = \# "Stab"_Gamma(z_0) < infinity$，令 $w = (z - z_0)/(z - overline(z_0))$ 为如 (33.7.3) 中的局部坐标，并在 $z_0$ 处取图 $z mapsto w^e$。

#lem("35.1.17")[关于 $S,T$ 的每一个关系，均可由 $S^2 = (S T)^3 = 1$ 通过 $Gamma$ 中的共轭得到，因此 $Gamma$ 有表示
$Gamma tilde.eq l a n g l e S, T mid S^2 = (S T)^3 = 1 r a n g l e$。

因此，$Gamma = "PSL"_2(bb(Z))$ 是 $bb(Z)/2bb(Z)$ 与 $bb(Z)/3bb(Z)$ 的自由积。]

*证明.* 考虑关系 $delta_1 cdot ... cdot delta_r = 1$，其中 $delta_i in {S, T, T^(-1)}$（回忆 $S = S^(-1)$）。我们可以假设对于 $i = 1, ..., r - 1$，有 $delta_i ne delta_(i+1)^(-1)$，否则就可以约去相邻项。定义 $gamma_i := delta_1 cdot ... cdot delta_i$（$i = 1, ..., r$），于是 $gamma_r = 1$，并且对所有 $i = 1, ..., r - 1$，有 $gamma_(i+1) = gamma_i delta_(i+1)$。令 $z_0 = 2i$，并令

$z_i := gamma_i z_0 = (delta_1 cdot ... cdot delta_i)z_0$。

我们断言，$z_(i+1)$ 与 $z_i$ 位于 ◊ 的相邻 $Gamma$-平移中；事实上，

$gamma_(i+1) ◊ sect gamma_i ◊ = gamma_i (delta_(i+1) ◊ sect ◊) ne emptyset$ (35.1.18)

是二者共同的一条边。对于每个 $i$，画出连接 $z_(i+1)$ 与 $z_i$ 的测地线（即跨过相应边的最短路径）。由于 $delta_i ne delta_(i+1)^(-1)$，不存在回溯；这些测地线合在一起，在上半平面中定义了一个环路，因为 $z_r = gamma_r z_0 = z_0$。

我们先用 $T$ 或 $T^(-1)$ 将该关系共轭，使得 $delta_1 = S$。若 $delta_r = S$，则用 $S$ 共轭后重新开始。因此不失一般性，可设 $delta_r = T, T^(-1)$；我们解释 $delta_r = T$ 的情形，$delta_r = T^(-1)$ 的情形类似。于是我们的关系形如 $S delta_2 cdot ... cdot delta_(r-1) T = 1$，从而 $gamma_r = 1 = gamma_(r-1) delta_r = gamma_(r-1) T$，这意味着
$z_(r-1) = gamma_(r-1) z_0 = T^(-1)z_0 = 2i - 1$。

如果对某个 $0 < i < r$ 有 $z_i = gamma_i z_0 = z_0$，那么 $gamma_i = delta_1 cdot ... cdot delta_i = 1$，同样地，$delta_(i+1) cdot ... cdot delta_r = 1$；于是我们可以分别处理每一个这样的关系，因此不妨设对所有 $i = 1, ..., r - 1$ 都有 $z_i ne z_0$。由此可知，环路只在从 $z_0$ 到 $z_1$ 的路径以及从 $z_(r-1)$ 到 $z_0$ 的路径上与 ◊ 相交，因为任何其他交点都必然以 $z_0$ 为起点或终点。

注意到 $omega$ 位于环路内部，因为由连续性可知，任何一条从 $i$ 到 $2i - 1/2$ 且不与 ◊ 相交的路径，都必须从右向左经过某个最高点 $-1/2 + t i$，其中 $0 < t le sqrt(3)/2$。

证明以环路内部与顶点集 $Gamma_omega$ 的交点数为归纳参数。我们在上一段中已经证明，如果不存在这样的交点，则该关系是平凡的。一般地，考虑关系 $S delta_2 cdot ... cdot delta_(r-1) T = 1$。展开 $(S T)^3 = 1$，得到 $T = (S T^(-1))^2 S$；代入后得到另一个关系
$S delta_2 cdot ... cdot delta_(r-1) (S T^(-1))^2 S = 1$，
如图 35.1.19 所示。

#fig("35.1.19")[化简一个关系]

将这个关系按上述方式理解，可见环路包围的 $Gamma_omega$ 中的点少了一个（它以一个回溯步骤开始并结束）；因此，共轭关系
$delta_2 cdot ... cdot delta_(r-1) (S T^(-1))^2 = 1$
也具有同样的性质。约去任何新出现的相邻项并将关系共轭，不会改变所包围的内部顶点数，因此归纳假设给出结论。 □

（或者，关于类似引理 35.1.10 风格的证明，见习题 35.5。）

#rem("35.1.20")[Alperin [Alp93] 利用对无理数的作用，直接证明了 $PSL_2(bb(Z))$ 是 $bb(Z)/2bb(Z)$ 与 $bb(Z)/3bb(Z)$ 的自由积（但请注意，第一页上的拼写错误应为 $beta(z) = 1 - 1/z$）。]

== 35.2　二元二次型

我们暂停一下，介绍一个关于二次型与类群的应用，这一应用源自 Gauss。整系数二元二次型（本节中简称为型）是表达式

$Q(x, y) = a x^2 + b x y + c y^2 in bb(Z)[x, y]$。

我们定义型 $Q$ 的判别式为

$op("disc")(Q) := b^2 - 4 a c$。

若 $gcd(a, b, c) = 1$，则称型 $Q$ 是本原的；若对所有非零 $(x, y) in bb(R)^2$ 都有 $Q(x, y) > 0$，则称 $Q$ 是正定的；配方可见，型是正定的，当且仅当 $a > 0$ 且 $op("disc")(Q) < 0$。

对 $d < 0$，令

$Q_d := {Q(x, y) = a x^2 + b x y + c y^2 : a > 0, op("disc")(Q) = d}$

为判别式为 $d$ 的本原正定型的集合。群 $Gamma$ 通过变量替换从右侧作用于 $Q_d$：对 $gamma in Gamma$，定义
$(Q gamma)(x, y) = Q(gamma (x, y)^t)$，
因此若
$gamma = mat(r, s; t, u)$，
则

$(Q gamma)(x, y) = Q(r x + s y, t x + u y)$。

我们验证，对 $gamma in Gamma$ 有 $op("disc")(Q gamma) = op("disc")(Q) = d$。如果存在某个 $gamma in Gamma = "SL"_2(bb(Z))$ 使得 $Q' = Q gamma$，则称 $Q,Q'$ 是（$Gamma$-）等价的。

我们断言，等价类的数目
$h(d) := \# Q_d / Gamma$
是有限的。事实上，对每个 $Q in Q_d$，我们关联以 $Q(z, 1) = 0$ 的唯一根

$z_Q = frac(-b + sqrt(abs(d)) i, 2a) in H^2$。

于是对 $gamma in Gamma$，有 $z_(Q gamma) = gamma^(-1)(z_Q)$。因此，根据上一节的约化理论，我们可以将 $Q$ 在等价意义下替换为一个满足 $z_Q in ◊$ 的型。

如果进一步要求 $-1/2 le "Re"(z) < 1/2$，且当 $abs(z) = 1$ 时要求 "Re"(z) < 0$"，"$ 则这个代表元是唯一的，如图 35.2.1 所示。

#fig("35.2.1")[在 ◊ 中选取唯一代表元]

于是

$-1 le "Re"(z_Q) = -b/(2a) < 1/2$

所以 $-a < b le a$，或等价地，

$abs(b) le a$ 且当 $abs(b) = a$ 时 $b ge 0$；

并且

$abs(z_Q)^2 = (b^2 - d)/(4a^2) = c/a ge 1$，

当等号成立时 $b ge 0$。总之，每个正定型 $Q$ 都等价于一个满足

$abs(b) le a le c$，

且当 $abs(b) = a$ 或 $a = c$ 时满足 $b ge 0$ 的（$"SL"_2(bb(Z))$-）约化型。

现在我们证明，给定判别式 $d < 0$ 时，约化型只有有限多个，即 $h(d) < infinity$。不等式 $abs(b) le a le c$ 蕴含

$abs(d) = 4 a c - b^2 ge 3 a^2$，

所以 $a le sqrt(abs(d)/3)$ 且 $abs(b) le a$；因此 $a,b$ 只有有限多种可能。随后
$c = (b^2 - d)/(4a)$
被唯一确定。这给出了一个高效计算集合 $Q_d/Gamma$ 的方法。

令
$S = bb(Z) plus bb(Z)[(d + sqrt(d))/2] subset.eq K = bb(Q)(sqrt(d))$
为判别式 $d < 0$ 的二次环。令 $Pic(S)$ 为 $S$ 的可逆分式理想模主理想所得的群。于是存在一个双射

$Q_d/Gamma arrow.l.r Pic(S)$

$[a x^2 + b x y + c y^2] mapsto [a] = a bb(Z) + frac(-b + sqrt(d), 2) bb(Z)$。

（习题 35.9。）与此同时，我们也证明了类数的有限性：
$\# Pic(S) < infinity$。

== 35.3　格的模空间

本节将 $op("PSL")_2(bb(Z)) backslash H^2$ 实现为复格的模空间。

*35.3.1.* 一个（复）格 $Lambda subset bb(C)$ 是子群 $Lambda = bb(Z) z_1 + bb(Z) z_2$，其中 $z_1, z_2$ 在 $bb(R)$ 上线性无关；元素 $z_1, z_2$ 构成 $Lambda$ 的一组基。

若存在 $u in bb(C)^times$ 使得 $Lambda' = u L a m b d a$，则称两个格 $Lambda, Lambda'$ 相似，记作 $Lambda s i m Lambda'$。设 $Lambda = bb(Z) z_1 + bb(Z) z_2$ 是一个格。不妨设（交换 $z_1, z_2$）$op("Im")(z_2/z_1) > 0$，此时称 $z_1, z_2$ 为一组定向基。于是存在相似关系
$ Lambda s i m frac(1, z_1)Lambda = bb(Z) + bb(Z)tau $
其中 $tau = z_2/z_1 in H^2$。

#lem("35.3.2")[设 $Lambda = bb(Z) + bb(Z)tau$ 和 $Lambda' = bb(Z) + bb(Z)tau'$ 是格，其中 $tau, tau' in H^2$。则 $Lambda s i m Lambda'$ 当且仅当 $G a m m a t a u = G a m m a t a u'$。]

*证明.* 由于 $tau, tau' in H^2$，基 $1, tau$ 和 $1, tau'$ 都是定向的。我们有 $Lambda = bb(Z) + bb(Z)tau s i m bb(Z) + bb(Z)tau' = Lambda'$，当且仅当存在可逆换基矩阵 $g = mat(a,b;c,d) in op("GL")_2(bb(Z))$ 及 $u in bb(C)^times$，使得
$ u mat(a,b;c,d) mat(tau;1) = mat(tau';1) $
也就是说，$u(a t a u + b) = tau'$ 且 $u(c t a u + d) = 1$。消去 $u$，等价地得到
$ tau' = frac(a tau + b, c tau + d). $
因此 $g in op("SL")_2(bb(Z))$；又由于 $g$ 作为 $Gamma = op("PSL")_2(bb(Z))$ 的元素是确定的，结论成立。$square$

*35.3.3.* 由引理 35.3.2，存在双射
#eqn("35.3.4")[$Y = Gamma backslash H^2 arrow.r {tilde.eq} \{ Lambda subset bb(C) : Lambda " 是格" \}/s i m, quad G a m m a t a u mapsto [bb(Z) + bb(Z)tau];$]
也就是说，$Y = Gamma backslash H^2$ 参数化相似意义下的复格。

对于一个格 $Lambda$，我们关联复环面 $bb(C)/Lambda$（秩为 $1$）；两个这样的环面 $bb(C)/Lambda$ 和 $bb(C)/Lambda'$ 作为黎曼曲面同构，当且仅当 $Lambda s i m Lambda'$。因此，空间 $Y$ 也参数化复环面。

我们将在第 40.1 节回到这一解释。

== 35.4　同余子群

$op("PSL")_2(bb(Z))$ 的有限指数子群起着核心作用，其中尤为重要的是那些由矩阵项满足同余条件所定义的子群。

#defn("35.4.1")[设 $N in bb(Z)_(ge 1)$。级为 $N$ 的全同余子群 $Gamma(N) t r i a n g l e e q op("PSL")_2(bb(Z))$ 定义为
$ Gamma(N) := ker(op("PSL")_2(bb(Z)) arrow.r op("PSL")_2(bb(Z)/N b b(Z)) ) $
$ = \{ gamma in op("PSL")_2(bb(Z)) : gamma = mat(a,b;c,d) tilde.eq plus.minus mat(1,0;0,1) " (mod " N")" \}. $]

为避免混淆，从现在起我们将记 $Gamma(1) = op("PSL")_2(bb(Z))$。

*35.4.2.* 由 $op("SL")_2(bb(Z))$ 的强逼近定理（定理 28.2.6），映射 $op("SL")_2(bb(Z)) arrow.r op("SL")_2(bb(Z)/N b b(Z))$ 对所有 $N ge 1$ 都是满射，因此有正合列
$ 1 arrow.r Gamma(N) arrow.r Gamma(1) arrow.r op("PSL")_2(bb(Z)/N b b(Z)) arrow.r 1. $

#defn("35.4.3")[子群 $Gamma le Gamma(1)$ 称为同余子群，如果对某个 $N ge 1$ 有 $Gamma ge Gamma(N)$；若如此，满足该条件的最小 $N$ 称为 $Gamma$ 的级。]

#rem("35.4.4")[非同余子群（不包含任何 $Gamma(N)$ 的有限指数子群）也在 $op("SL")_2(bb(Z))$ 的结构中发挥作用：参见 Li–Long [LL2012] 的近期综述及其中的参考文献。]

*35.4.5.* 除同余群 $Gamma(N)$ 本身之外，对 $N ge 1$，我们还将使用另外两个重要的同余子群：
$ Gamma_0(N) := \{ gamma = mat(a,b;c,d) in op("PSL")_2(bb(Z)) : c equiv 0 " (mod " N")" \} $
$ = \{ gamma in op("PSL")_2(bb(Z)) : gamma equiv plus.minus mat(*, *; 0, *) " (mod " N")" \} t a g(35.4.6) $
$ Gamma_1(N) := \{ gamma in op("PSL")_2(bb(Z)) : gamma equiv plus.minus mat(1, *; 0, 1) " (mod " N")" \}. $

显然，$Gamma(N) le Gamma_1(N) le Gamma_0(N)$。相应地，记
#eqn("35.4.7")[$Y_0(N) := Gamma_0(N) backslash H^2, quad X_0(N) := Gamma_0(N) backslash H^(2*),$]
其中 $H^(2*) := H^2 c u p bb(P)^1(bb(Q))$；类似地定义 $Y_1(N)$ 和 $Y(N)$。

在本节余下部分，我们将 $N = 2$ 的情形作为一个扩展示例来考察。我们也可以写成
#eqn("35.4.8")[$Gamma(2) = \{ plus.minus mat(a,b;c,d) in op("PSL")_2(bb(Z)) : b equiv c equiv 0 " (mod " 2")" \}.$]

由 35.4.2，
#eqn("35.4.9")[$Gamma(1)/Gamma(2) tilde.eq op("PSL")_2(bb(Z)/2bb(Z)) = op("GL")_2(bb(F)_2) tilde.eq S_3$]
这是一个 6 阶非阿贝尔群，因此特别有 $[Gamma(1) : Gamma(2)] = 6$。

我们可以仿照第 35.1 节中对 $Gamma(1)$ 的处理，揭示群 $Gamma(2)$ 的结构——具体细节见习题 35.10。群 $Gamma(2)$ 由
$ mat(1,2;0,1) quad "和" quad mat(1,0;2,1) $
生成，它们分别通过 $z mapsto z + 2$ 和 $z mapsto z/(2z + 1)$ 作用于 $H^2$，其基本集 $diamond$ 见图 35.4.10。

#fig("35.4.10")[$Gamma(2)$ 在 $H^2$ 上作用的一个基本集]

（事实上，稍后我们将从更一般的结构结果得知，$Gamma(2)$ 自由地由这两个元素生成，因此它同构于由两个生成元生成的自由群。）

作用 $Gamma(2) c u r v e a r r o w H^2$ 是自由的：由 35.1.14，若 $gamma z = z$，其中 $z in H^2$ 且 $gamma in Gamma(2) le Gamma(1)$，则 $gamma$ 在 $Gamma(1)$ 中共轭于 $S$ 或 $S T$；但 $Gamma(2) t r i a n g l e e q Gamma(1)$ 是正规子群，因此不妨设 $S = mat(0,-1;1,0)$ 或 $S T = mat(0,-1;1,1)$ 属于 $Gamma(2)$，这便产生矛盾。

令 $Y(2) := Gamma(2) backslash H^2$。将基本集拼接起来，得到一个同胚
$ Y(2) tilde.eq bb(P)^1(bb(C)) w i t h o u t \{0,1,infinity\}. $
$diamond$ 在 $op("bd") H^2$ 上的极限点是 $-1, 0, 1, infinity$，其中 $-1, 1$ 在商空间中（通过平移）被识别。这些点在 $Gamma(2)$ 下的轨道是 $bb(P)^1(bb(Q)) subset.eq op("bd") H^2$，因此令 $H^(2*) = H^2 c u p bb(P)^1(bb(Q))$，便有同胚
#eqn("35.4.11")[$X(2) := Gamma(2) backslash H^(2*) tilde.eq bb(P)^1(bb(C)).$]

我们有一个自然的全纯投影映射
#eqn("35.4.12")[$X(2) = Gamma(2) backslash H^(2*) arrow.r X(1) = Gamma(1) backslash H^(2*);$]
由 (35.4.9)，群 $op("GL")_2(bb(F)_2)$ 通过自同构作用于 $X(2)$：
$ op("GL")_2(bb(F)_2) c u r v e a r r o w X(2) arrow.r X(2), quad gamma(Gamma(2)z) = Gamma(2)gamma z, $
其中 $gamma in Gamma(1)$ 是一个提升，因此映射 (35.4.12) 是通过 $op("GL")_2(bb(F)_2)$ 取商得到的。

最后，同余条件 (35.4.6) 表明 $Gamma_0(2) = Gamma_1(2)$ 在 $Gamma(2)$ 中的指数为 $2$，其商由 $T$ 生成；通过识别上方 $diamond$ 中的两个理想三角形，我们得到一个基本集。

== 习题

#exer("35.1")[直接积分证明 $Y(1) = op("SL")_2(bb(Z)) backslash H^2$ 的面积 $op("area")(Y(1)) = pi/3$（并验证高斯–博内公式）。]

#exer("35.2")[证明 $op("PSL")_2(bb(Z))$ 由 $T$ 和 $U = mat(1,0;1,1)$ 生成。[因此，$op("PSL")_2(bb(Z))$ 由两个抛物元素（无限阶）生成，正如它也由一个二阶元素和一个三阶元素生成一样。]]

#exer("35.3")[使用引理 28.3.3（初等矩阵）证明引理 35.1.12。]

#exer("35.4")[在本题中，我们将 $op("PSL")_2(bb(Z))$ 由 $S,T$ 生成这一事实与欧几里得算法的一种连分数联系起来。[因此，约化算法是将欧几里得算法可视化的一种方法。] 设 $a,b in bb(Z)_(ge 1)$ 且 $a ge b$。

(a) 证明存在唯一的 $q,r in bb(Z)$，使得 $a = q b - r$，且 $q ge 2$、$0 le r < b$。

由 (a)，递归定义 $r_0 = a$、$r_1 = b$，并令 $r_(i-1) = q_i r_i - r_(i+1)$，其中 $0 le r_(i+1) < r_i$；于是对某个 $t > 0$，有 $r_1 > r_2 > cdots > r_t > r_(t+1) = 0$。

(b) 证明 $gcd(a,b) = r_t$；若 $gcd(a,b) = 1$，则
$ frac(a,b) = q_1 - frac(1, q_2 - frac(1, d d o t s - frac(1,q_t))). $
这样的连分数称为负正规连分数或 Hirzebruch–Jung 连分数。[Hirzebruch–Jung 连分数在奇点消解中发挥作用 [Jun08, Hir53]。]

(c) 用归纳法证明
$ mat(0,1;-1,q_t) cdots mat(0,1;-1,q_1) mat(a;b) = mat(r_t;0). $]

#exer("35.4")[对于所有 $q in bb(Z)$，将
$mat(0, 1; -1, q) in chevron.l S, T chevron.r subset.eq op("PSL")_2(bb(Z))$
写成由 $S,T$ 构成的字，并从基本集 ◊ 的归约算法角度解释这个矩阵的作用。

(d) 设 $A = mat(a, b; c, d) in op("SL")_2(bb(Z))$。证明 $gcd(a,c)=1$，并由 (c) 推出存在 $W in chevron.l S,T chevron.r$，使得
$W A = mat(1, b'; 0, 1)$
其中 $b' in bb(Z)$。由此推出 $chevron.l S,T chevron.r = op("PSL")_2(bb(Z))$。（那么，最终，这个将 $A$ 写成由 $S,T$ 构成的字的过程，与引理 35.1.8 中给出的归约算法有何关系？）]

#exer("35.5")[本题给出一个“矩阵证明”，说明 $S,T$ 在 $op("PSL")_2(bb(Z))$ 中满足的关系的完整集合为 $S^2=(S T)^3=1$。

(a) 证明只需说明，没有任何形如 $S(S T)^(e_1)S(S T)^(e_2) dots S(S T)^(e_n)$ 的字等于 $1$，其中 $e_i=1,2$。

(b) 注意到 $S(S T)=T$ 和 $S(S T)^2$ 都至少有一个非对角元非零，并且都可以用一个所有元素同号的矩阵表示。

(c) 证明，若 $A=mat(a,b;c,d)$ 至少有一个非对角元非零，且所有元素同号，那么 $S(S T)A$ 和 $S(S T)^2A$ 也都满足这些性质。由此推出 (a) 成立。

[这个论证见 Fine [Fin89, Theorem 3.2.1]。]]

#exer("35.6")[证明交换子子群 $Gamma^p r i m e$ 是 $Gamma=op("PSL")_2(bb(Z))$ 的正规子群（该子群由交换子 $gamma delta gamma^(-1) delta^(-1)$（$gamma,delta in Gamma$）生成），其指数为 $6$，且 $Gamma/Gamma^p r i m e tilde.eq bb(Z)/6bb(Z)$。]

#exer("35.7")[计算类数 $h(d)$，并求判别式 $d=-71$ 的约化（正定）二元二次型集合。]

#exer("35.8")[设 $cal(Q)_d$ 是判别式 $d<0$ 的本原正定二元二次型集合，并令 $cal(Q)=union_(d<0) cal(Q)_d$。

(a) 证明 $op("GL")_2(bb(Z))$ 通过变量替换自然地作用于 $cal(Q)$，且 $op("PGL")_2(bb(Z))$ 忠实地作用于 $cal(Q)$。

(b) 考虑 $op("PGL")_2(bb(Z))$ 在 $H^2$ 上的作用。证明每个 $Q in cal(Q)_d$ 都等价于一个 $op("GL")_2(bb(Z))$-约化形式 $a x^2+b x y+c y^2$，满足
$0 le b le a le c$。

[提示：为 $op("PGL")_2(bb(Z))$ 找一个合适的基本集 ◊。]

(c) 通过输运作用，35.1.14 计算了 $op("PSL")_2(bb(Z))$ 在 $Q in cal(Q)_d$ 上的稳定子。计算 $Q in cal(Q)_d$ 的 $op("PGL")_2(bb(Z))$-稳定子。]

▷ #exer("35.9")[设
$S=bb(Z) o p l u bb(Z)[(d+sqrt(d))/2] subset K=bb(Q)(sqrt(d))$
是判别式 $d<0$ 的二次环。令 $Pic(S)$ 为 $S$ 的可逆分式理想模主理想构成的群。证明映射
$
cal(Q)_d/Gamma arrow.r Pic(S),
quad [a x^2+b x y+c y^2] mapsto [(a, frac(-b+sqrt(d), 2))]
$
是双射，其中 $cal(Q)_d/Gamma$ 是判别式为 $d$ 的（本原正定）二元二次型的 $(op("SL")_2(bb(Z)))$-等价类集合。]

▷ #exer("35.10")[证明元素
$mat(1, 2; 0, 1), quad mat(1, 0; 2, 1)$
利用基本集
$◊={z in H^2: abs("Re" z) le 1, abs(2z+1) ge 1, abs(2z-1) ge 1}$
生成 $Gamma(2)$。

[提示：改编第 35.1 节中使用的方法。]]
