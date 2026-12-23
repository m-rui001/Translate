#import "../template.typ": *

= 第 12 章　曲面的变分

我们推导曲面上的向量微积分基础，并探讨曲面的变分。特别地，我们计算面积形式 $"det"$ 与形状算子 $A$ 的变分导数。我们证明面积泛函的临界点是平均曲率 $H = 0$ 的曲面。若约束所围体积，则面积的临界点是具有常平均曲率的曲面。这些结果对应平面曲线的情形：那里类似的变分问题导致直线（$kappa = 0$）或圆（$kappa = "const"$）。

== 12.1　曲面上的向量微积分

本节中，$M subset RR^2$ 是黎曼区域，$f : M -> RR^3$ 是曲面，$chevron.l dot, dot chevron.r$ 是其诱导度量。我们只使用面积形式 $"det"$、$90 degree$ 旋转 $J$ 与 Levi-Civita 联络 $nabla$；由定理 6.22、6.23 与 9.10，它们都已由诱导度量决定。这意味着本节只处理内禀几何。

若 $g in C^infinity(M)$ 是光滑函数，则对每个 $p in M$，限制 $(d g)|_(T_p M)$ 是 $T_p M$ 上的线性映射，限制 $chevron.l dot, dot chevron.r|_(T_p M times T_p M)$ 是欧氏标量积。因此存在唯一向量 $Y(p) in T_p M$，使得对所有 $X in T_p M$ 都有 $d g(X) = chevron.l Y(p), X chevron.r$。这样定义的向量场 $Y$ 的光滑性按通常方式推出，例如参见定理 6.20 的证明。这引出如下定义：

#defn("12.1")[
  对 $g in C^infinity(M)$，存在唯一向量场
  $ "grad" g in Gamma(T M), $
  其特征为：对所有向量场 $X in Gamma(T M)$ 都有
  $ d g(X) = chevron.l "grad" g, X chevron.r. $
  向量场 $"grad" g in Gamma(T M)$ 称为 $g$ 的*梯度*。
]

所以函数 $g in C^infinity(M)$ 给出向量场 $"grad" g in Gamma(T M)$（见图 12.1）。另一方面，通过取自同态场 $nabla Y$ 的迹，向量场 $Y in Gamma(T M)$ 给出函数 $"div" Y in C^infinity(M)$。

#fig("12.1", [曲面 $f : M -> RR^3$ 上函数 $z compose f$ 的梯度向量场（$z$ 是 $RR^3$ 上的第三个坐标函数）。左图中 $z compose f$ 的值用颜色编码表示。], width: 74%)

#defn("12.2")[
  对向量场 $Y in Gamma(T M)$，函数
  $ "div" Y : M -> RR, quad "div" Y = "tr"(nabla Y) $
  称为 $Y$ 的*散度*。
]

下面这条线性代数定理在计算自同态场的迹时很有用。

#thm("12.3")[
  设 $W$ 是带有行列式函数 $"det"$ 的二维向量空间，$A : W -> W$ 是线性映射。则对任意两个向量 $X, Y in W$，有
  $ "det"(A X, Y) - "det"(A Y, X) = "tr" A "det"(X, Y). $
]

#proofbox[
  若 $X$ 与 $Y$ 线性相关，则等式两边都为零。否则 $X$ 与 $Y$ 构成 $W$ 的基，可以写
  $ A X = a X + c Y, quad A Y = b X + d Y. $
  结论由
  $ "tr" A = a + d $
  推出。 #h(1fr) □
]

函数与向量场乘积的散度满足 Leibniz 公式：

#thm("12.4")[
  对 $g in C^infinity(M)$ 与 $Z in Gamma(T M)$，有
  $ "div"(g Z) = chevron.l "grad" g, Z chevron.r + g "div"(Z). $
]

#proofbox[
  记 $G := "grad" g$。借助定理 6.24 与 12.3，对 $X, Y in Gamma(T M)$ 有
  $ "div"(g Z) "det"(X, Y) &= "det"(nabla_X(g Z), Y) - "det"(nabla_Y(g Z), X) \
    &= "det"(chevron.l X, G chevron.r Z + g nabla_X Z, Y) - "det"(chevron.l Y, G chevron.r Z + g nabla_Y Z, X) \
    &= -"det"(chevron.l Y, G chevron.r X - chevron.l X, G chevron.r Y, Z) + g "div"(Z) "det"(X, Y) \
    &= ("det"(-J G, Z) + g "div"(Z)) "det"(X, Y) = (chevron.l G, Z chevron.r + g "div"(Z)) "det"(X, Y). $
  #h(1fr) □
]

#defn("12.5")[
  函数 $g in C^infinity(M)$ 的梯度的散度
  $ Delta g := "div" "grad" g $
  称为 $g$ 的*拉普拉斯算子*。
]

旋转 $90 degree$ 后的梯度的散度为零：

#thm("12.6")[
  对每个 $g in C^infinity(M)$，有
  $ "div"(J "grad" g) = 0. $
]

#proofbox[
  仍记 $G := "grad" g$。由定理 9.6 与 12.3，得到
  $ "div"(J "grad" g) "det"(U, V) &= "det"(nabla_U(J G), V) - "det"(nabla_V(J G), U) \
    &= chevron.l nabla_V G, U chevron.r - chevron.l nabla_U G, V chevron.r \
    &= dif_V chevron.l G, U chevron.r - dif_U chevron.l G, V chevron.r = dif_V dif_U g - dif_U dif_V g = 0. $
  #h(1fr) □
]

下面的定理是 Stokes 定理用向量场而非 1-形式的重新表述。函数 $g : partial M -> RR$ 的积分
$ integral_(partial M) g d s $
与总测地曲率一样，定义为沿各边界回路积分之和。

#thm("12.7（散度定理）")[
  设 $Y in Gamma(T M)$ 是向量场，$B$ 是边界 $partial M$ 上指向外部的单位法向量场。则
  $ integral_M "div" Y "det" = integral_(partial M) chevron.l Y, B chevron.r d s. $
]

#proofbox[
  定义 1-形式 $omega in Omega^1(M)$：对 $X in T_p M$ 令
  $ omega(X) = chevron.l J Y(p), X chevron.r. $
  则由定理 9.2、9.4、9.6 与引理 12.3，
  $ d omega(U, V) &= dif_U omega(V) - dif_V omega(U) \
    &= chevron.l J nabla_U Y, V chevron.r + chevron.l J Y, nabla_U V chevron.r - chevron.l J nabla_V Y, U chevron.r - chevron.l J Y, nabla_V U chevron.r \
    &= "det"(nabla_U Y, V) - "det"(nabla_V Y, U) = "tr"(nabla Y) "det"(U, V). $
  因此 $d omega = "div" Y "det"$。再使用定理 10.6 证明中的记号并应用 Stokes 定理 7.15，得到
  $ integral_M "div" Y "det" &= integral_M d omega = integral_(partial M) omega \
    &= integral_(partial M) chevron.l J Y, T chevron.r d s = integral_(partial M) chevron.l Y, B chevron.r d s. $
  #h(1fr) □
]

== 12.2　曲面的单参数族

本章中 $M subset RR^2$ 总是具有光滑边界的紧区域，$[t_0,t_1] subset RR$ 是闭区间。

#defn("12.8")[
  设对每个 $t in [t_0, t_1]$，$g_t : M -> RR^n$ 是光滑映射。若映射
  $ M times [t_0, t_1] -> RR^n, quad (p, t) |-> g_t(p) $
  光滑（一如往常，按注 1.2 的意义），则称单参数映射族 $t in [t_0, t_1], t |-> g_t$ 是*光滑的*。
]

#remark("12.9")[
  变量 $t$ 也称为*时间*。
]

给定光滑单参数映射族
$ t |-> (g_t : M -> RR^n), quad t in [t_0, t_1] $
与向量场 $X in Gamma(T M)$，映射族
$ t |-> dif_X g_t $
也是光滑单参数映射族 $dif_X g_t : M -> RR^n$。对 $t |-> dot(g)_t$ 同样成立，其中 $dot(g)_t : M -> RR^n$ 定义为
$ dot(g)_t(p) := (d)/(d tau)|_(tau=t) g_tau(p). $
下面的事实将在后续章节中多次使用：

#thm("12.10")[
  对从 $M$ 到 $RR^n$ 的光滑单参数映射族 $t |-> g_t$，沿向量场 $X in Gamma(T M)$ 的方向导数与时间导数可交换：
  $ (dif_X g_t)dot = dif_X dot(g)_t. $
]

#proofbox[
  在 $X$ 是坐标向量场 $U, V$ 之一的特殊情形，这正是光滑映射 $(p, t) |-> g_t(p)$ 的偏导数可交换。一般情形下，可写
  $ X = a U + b V, $
  其中 $a, b in C^infinity(M)$ 与 $t$ 无关。则
  $ (dif_X g_t)dot = (a dif_U g_t + b dif_V g_t)dot = a dif_U dot(g)_t + b dif_V dot(g)_t = dif_X dot(g)_t. $
  #h(1fr) □
]

#defn("12.11")[
  若 $t_0 < 0 < t_1$ 且 $g_0 = g$，则称从 $M$ 到 $RR^n$ 的光滑单参数映射族 $t |-> g_t$ 是光滑映射 $g : M -> RR^n$ 的*变分*。在这种语境下，我们也使用记号
  $ dot(g) := dot(g)_0. $
]

应当把下面的论证与第 2.4 节中的推理相比较。

#defn("12.12")[
  曲面 $f : M -> RR^n$ 的*变分*是指光滑单参数曲面族
  $ f_t : M -> RR^n, quad t in [-epsilon, epsilon], quad f_0 = f. $
  由
  $ dot(f) := dot(f)_0 $
  定义的映射 $dot(f) : M -> RR^n$ 称为变分 $t |-> f_t$ 的*变分向量场*。
]

#defn("12.13")[
  设 $M subset RR^2$ 是具有光滑边界的紧区域。假设对每个曲面 $f : M -> RR^n$ 都能指定实数 $cal(E)(f)$。若对每个光滑单参数曲面族
  $ t |-> f_t, quad t in [t_0, t_1], quad f_t : M -> RR^n, $
  函数
  $ [t_0, t_1] -> RR, quad t |-> cal(E)(f_t) $
  光滑，则称 $cal(E)$ 是*光滑泛函*。
]

在许多情形下，我们只想考虑在边界 $partial M$ 附近保持曲面固定的 $f : M -> RR^n$ 的变分：

#defn("12.14")[
  设 $M subset RR^2$ 是具有光滑边界的紧区域，$f : M -> RR^n$ 是曲面。若存在紧集 $M_0 subset "int" M$，使得对所有 $p in M$、$p in.not M_0$ 都有
  $ f_t(p) = f(p) quad "对所有" quad t in [-epsilon, epsilon], $
  则称 $f$ 的变分 $t |-> f_t$（$t in [-epsilon, epsilon]$）在 $M$ 的*内部具有支集*。
]

#defn("12.15")[
  设 $M subset RR^2$ 是具有光滑边界的紧区域，$cal(E)$ 是定义在曲面空间 $f : M -> RR^n$ 上的光滑泛函。若对 $f$ 的所有在 $M$ 内部具有支集的变分 $t |-> f_t$ 都有
  $ (d)/(d t)|_(t=0) cal(E)(f_t) = 0, $
  则称曲面 $f : M -> RR^n$ 是 $cal(E)$ 的*临界点*。
]

定义 12.15 阐明了变分能量 $cal(E)$ 的平衡态概念，我们将在后续章节中使用。此外应注意，正如第 2.4 节开头所解释的，我们将使用略强于标准定义的约束临界点定义。

#defn("12.16")[
  设 $M subset RR^2$ 是具有光滑边界的紧区域，$f : M -> RR^n$ 是曲面，$cal(E), tilde(cal(E))$ 是所有曲面 $tilde(f) : M -> RR^n$ 所成空间上的两个光滑泛函。若对 $f$ 的所有在 $M$ 内部具有支集的变分 $t |-> f_t$，由
  $ (d)/(d t)|_(t=0) tilde(cal(E)) = 0 $
  都能推出
  $ (d)/(d t)|_(t=0) cal(E) = 0, $
  则称 $f$ 是 $cal(E)$ 在*固定 $tilde(cal(E))$ 约束下*的临界点。
]

把线性代数定理 2.21 像第 2.4 节那样使用，便得到

#thm("12.17")[
  设 $M subset RR^2$ 是具有光滑边界的紧区域，$cal(E), tilde(cal(E))$ 是所有曲面 $f : M -> RR^n$ 所成空间上的两个光滑泛函。假设对每个曲面 $f : M -> RR^n$ 都能关联光滑映射
  $ G_f, tilde(G)_f : M -> RR^n, $
  使得对 $f$ 的所有在 $M$ 内部具有支集的变分 $t |-> f_t$ 都有
  $ (d)/(d t)|_(t=0) cal(E) &= integral_M chevron.l dot(f), G_f chevron.r "det", \
    (d)/(d t)|_(t=0) tilde(cal(E)) &= integral_M chevron.l dot(f), tilde(G)_f chevron.r "det". $
  则 $f$ 是 $cal(E)$ 在固定 $tilde(cal(E))$ 约束下的临界点，当且仅当存在常数 $lambda in RR$ 使得
  $ G_f = lambda tilde(G)_f. $
  出于第 2.4 节已解释的理由，称 $lambda$ 为固定 $tilde(cal(E))$ 约束的*拉格朗日乘子*。
]

== 12.3　曲率的变分

给定曲面 $f$ 的光滑变分 $t |-> f_t$，我们主要关心面积形式 $"det"_t$ 或与曲面 $f_t$ 关联的形状算子 $A_t$ 等量在时间零处的导数。在明确所处理的变分 $t |-> f_t$ 的场合，当表示时间零处的导数时，我们通常省略下标零。例如，我们写
$ dot(A) = dot(A)_0. $

#thm("12.18")[
  设 $f : M -> RR^3$ 是具有单位法向量 $N$、形状算子 $A$ 与 Levi-Civita 联络 $nabla$ 的曲面。设 $t |-> f_t$ 是 $f$ 的变分，其变分向量场
  $ dot(f) = phi N + d f(Z) $
  由函数 $phi in C^infinity(M)$ 与向量场 $Z in Gamma(T M)$ 描述。记 $N_t$ 与 $A_t$ 分别为曲面 $f_t$ 的单位法向量与形状算子。定义向量场 $G, W in Gamma(T M)$ 为
  $ G := "grad" phi, quad W := A Z - G. $
  则
  $ d dot(f)(X) &= -chevron.l W, X chevron.r N + d f(phi A X + nabla_X Z) \
  dot(N) &= d f(W) \
  dot("det") &= (2 phi H + "div" Z) "det" \
  dot(A) &= nabla_Z A - nabla G - phi A^2 + A(nabla Z) - (nabla Z) A \
  dot(H) &= dif_Z H - 1/2 "div" G - phi(2 H^2 - K). $
]

#proofbox[
  第一个等式的证明直截了当：
  $ d dot(f)(X) &= d phi(X) N + phi d f(A X) - chevron.l A X, Z chevron.r N + d f(nabla_X Z) \
    &= chevron.l G - A Z, X chevron.r N + d f(phi A X + nabla_X Z). $
  对 $chevron.l N, d f(X) chevron.r = 0$ 关于时间求导，得到
  $ chevron.l dot(N), d f(X) chevron.r &= -chevron.l N, d dot(f)(X) chevron.r = chevron.l W, X chevron.r \
    &= chevron.l d f(W), d f(X) chevron.r. $
  这对所有 $X in T M$ 成立，从而推出第二个等式。对 $X, Y in T_p M$，我们知道 $dot(N)$（它正交于 $N$）、$d f(X)$ 与 $d f(Y)$ 线性相关。利用这一点及定理 12.3，得到
  $ dot("det")(X, Y) &= "det"(N, d f(X), d f(Y))dot = "det"(dot(N), d f(X), d f(Y)) \
    &quad + "det"(N, d f(phi A X + nabla_X Z), d f(Y)) + "det"(N, d f(X), d f(phi A Y + nabla_Y Z)) \
    &= "det"(phi A X + nabla_X Z, Y) + "det"(X, phi A Y + nabla_Y Z) \
    &= "tr"(phi A + nabla Z) "det"(X, Y) = (2 phi H + "div" Z) "det"(X, Y). $
  这就证明了第三个等式。对于第四个等式，考虑第二个等式沿 $X$ 方向的方向导数，并利用第一个等式：
  $ -chevron.l A X, W chevron.r N + d f(nabla_X W) &= d dot(N)(X) = (d N(X))dot = (d f(A X))dot \
    &= d dot(f)(A X) + d f(dot(A) X) \
    &= -chevron.l W, A X chevron.r N + d f(phi A^2 X + nabla_(A X) Z) + d f(dot(A) X). $
  该等式的法向部分自动满足。切向部分连同 Codazzi 方程（定理 9.7）给出
  $ dot(A) X &= nabla_X W - phi A^2 X - nabla_(A X) Z = nabla_X(A Z) - nabla_X G - phi A^2 X - nabla_(A X) Z \
    &= (nabla_X A) Z + A nabla_X Z - nabla_X G - phi A^2 X - nabla_(A X) Z \
    &= (nabla_Z A) X + A(nabla Z)(X) - (nabla G)(X) - phi A^2 X - (nabla Z)(A X). $
  这就证明了第四个等式。对于第五个等式，取第四个等式的迹并乘以 $1/2$。第四式中的最后两项没有贡献，因为这里出现的是两个自同态 $A$ 与 $nabla Z$ 的交换子，其迹总为零。对于第一项，可以验证（例如对定理 12.3 中的等式沿 $Z$ 方向求方向导数）对任意自同态场 $tilde(A)$ 确实有
  $ "tr"(nabla_Z tilde(A)) = dif_Z("tr" tilde(A)). $
  最后，通过把 $A$ 对角化，容易验证等式
  $ 1/2 "tr" A^2 = 2 H^2 - K. $
  #h(1fr) □
]

== 12.4　面积的变分

为了定义并确定那些代表几何上有趣的变分泛函之平衡态的曲面，需要曲面的变分（定义 12.12）。

曲面光滑泛函的 examples 包括 Willmore 泛函（将在第 13.1 节引入）以及将在第 12.5 节定义的锥体积。本章我们关注面积泛函
$ cal(A)(f) = integral_M "det"_f. $

#thm("12.19（面积第一变分公式）")[
  如同定理 12.18，假设曲面 $f : M -> RR^3$ 的变分 $t |-> f_t$ 的变分向量场写成
  $ dot(f) = phi N + d f(Z), $
  其中 $phi in C^infinity(M)$，$Z in Gamma(T M)$。则
  $ (d)/(d t)|_(t=0) cal(A)(f_t) = 2 integral_M phi H "det" + integral_(partial M) chevron.l Z, B chevron.r d s, $
  其中 $B$ 是 $partial M$ 上指向外部的单位法向量。
]

#proofbox[
  由定理 12.18 与散度定理 12.7，
  $ (d)/(d t)|_(t=0) cal(A)(f_t) = integral_M dot("det") = 2 integral_M phi H "det" + integral_M "div" Z "det" = 2 integral_M phi H "det" + integral_(partial M) chevron.l Z, B chevron.r d s. $
  #h(1fr) □
]

#defn("12.20")[
  若曲面 $f : M -> RR^3$ 是面积泛函 $cal(A)$ 的临界点，则称它是*极小曲面*。
]

图 12.2 展示了一个极小曲面，其六条边界曲线都被映到指定的圆上。事实上，它是所谓的 Plateau 问题的一个解，这意味着它在所有边界被映到指定曲线组的曲面中极小化面积。

#fig("12.2", [Schwarz P 极小曲面。], width: 54%)

#remark("12.21")[
  Plateau 问题最早由 Jesse Douglas [12] 与 Tibor Rado [32] 独立解决。
]

#thm("12.22")[
  曲面 $f : M -> RR^3$ 是极小曲面，当且仅当它的平均曲率 $H$ 为零。
]

#proofbox[
  若 $H = 0$ 且 $t |-> f_t$ 是 $f$ 的在 $M$ 内部具有支集的变分，则 $Z$ 在 $M$ 边界附近为零，由定理 12.19 面积变分为零。反之，假设 $f$ 是极小曲面，但存在点 $p in M$ 使得 $H(p) != 0$。那么在 $M$ 内部也存在这样的 $p$，故可假定 $p in "int" M$。先处理 $H(p) > 0$ 的情形，$H(p) < 0$ 类似。则可构造隆起函数 $g in C^infinity(M)$，使得 $g$ 在包含于 $M$ 内部的某个紧集之外为零，且
  $ g(p) = 1, quad H(q) <= 0 ==> g(q) = 0. $
  于是对充分小的 $epsilon > 0$，
  $ t |-> f_t, quad f_t = f + t dot g dot N quad (t in [-epsilon, epsilon]) $
  （$N$ 为 $f$ 的单位法向量）将是 $f$ 的在 $M$ 内部具有支集的光滑变分，并且
  $ (d)/(d t)|_(t=0) cal(A)(f_t) = integral_M g H > 0, $
  这与 $f$ 为极小的假设矛盾。 #h(1fr) □
]

读者可以验证，第 6.5 节定义的 Enneper 曲面具有平均曲率 $H = 0$，因此由定理 12.22 它们是极小曲面。图 12.3 展示了其中一个 Enneper 曲面。

#fig("12.3", [Enneper 曲面是极小曲面。], width: 54%)

== 12.5　体积的变分

#defn("12.23")[
  设 $M subset RR^2$ 是具有光滑边界的紧区域，$f : M -> RR^3$ 是曲面。则 $f$ 的*锥体积*定义为
  $ cal(V)(f) = 1/3 integral_M "det"(f, f_u, f_v). $
]

$cal(V)(f)$ 可以解释为映射
$ F : [0,1] times M -> RR^3, quad F(s, p) = s dot f(p) $
所覆盖的体积。这里的“覆盖体积”不应理解为像 $F([0,1] times M)$ 的体积，而应按定理 8.17 的精神理解。乍看之下，锥体积不像一个体面的几何泛函。例如，把 $f$ 平移向量 $bold(a) in RR^3$ 所得版本 $tilde(f) = f + bold(a)$ 的锥体积一般与 $f$ 不同。另一方面，对闭曲面，锥体积在平移下不变：

#thm("12.24")[
  若 $(f, rho)$ 是可定向闭曲面（定义 11.1），$bold(a) in RR^3$，则
  $ cal(V)(f + bold(a)) = cal(V)(f). $
]

#proofbox[
  定义 1-形式 $omega in Omega^1(M)$ 为
  $ omega(X) = 1/6 "det"(bold(a), f, d f(X)). $
  则
  $ d omega(U, V) = 1/6 ("det"(bold(a), f, f_v)_u - "det"(bold(a), f, f_u)_v) = 1/3 "det"(bold(a), f_u, f_v), $
  因此由 Stokes 定理 7.15，
  $ cal(V)(f + bold(a)) - cal(V)(f) = integral_M d omega = integral_(partial M) omega = 0. $
  最后一个等式来自 $(f, rho)$ 可定向，因此 $omega$ 沿 $M$ 各边界曲线的积分两两抵消。 #h(1fr) □
]

此外，通过与上述证明几乎相同的推理可以证明：

#thm("12.25")[
  设 $M subset RR^2$ 是具有光滑边界的紧区域，$t |-> f_t$（$t in [-epsilon, epsilon]$）是曲面 $f : M -> RR^3$ 在 $M$ 内部具有支集的变分，$bold(a) in RR^3$。则
  $ (d)/(d t)|_(t=0) cal(V)(f_t + bold(a)) = (d)/(d t)|_(t=0) cal(V)(f_t). $
]

定理 12.25 蕴涵：就变分法而言，锥体积 $cal(V)$ 的行为与平移不变泛函相同（见图 12.4）。

#fig("12.4", [$f$ 的锥体积（左）以及 $f$ 的变分 $f_t$ 的锥体积（右）。], width: 74%)

可以把 $d f$ 看作 $M$ 上取值于 $RR^3$ 的 1-形式。给定光滑映射 $f, dot(f) : M -> RR^3$，便得到标量值 1-形式
$ omega = 1/3 "det"(f, dot(f), d f) in Omega^1(M). $

#thm("12.26（锥体积第一变分）")[
  设 $f : M -> RR^3$ 是曲面。则对 $f$ 的每个变分 $t |-> f_t$，有
  $ (d)/(d t)|_(t=0) cal(V)(f_t) = integral_M chevron.l dot(f), N chevron.r "det" + integral_(partial M) 1/3 "det"(f, dot(f), d f). $
]

#proofbox[
  我们有
  $ (d)/(d t)|_(t=0) cal(V)(f_t) &= 1/3 integral_M ("det"(dot(f), f_u, f_v) + "det"(f, dot(f)_u, f_v) + "det"(f, f_u, dot(f)_v)) \
    &= 1/3 integral_M ("det"(dot(f), f_u, f_v) + "det"(f, dot(f), f_v)_u - "det"(f_u, dot(f), f_v) - "det"(f, dot(f), f_(v u)) \
    &quad + "det"(f, f_u, dot(f))_v - "det"(f_v, f_u, dot(f)) - "det"(f, f_(u v), dot(f))) \
    &= integral_M chevron.l dot(f), "det"(U, V) N chevron.r + integral_M d omega \
    &= integral_M chevron.l dot(f), N chevron.r "det" + integral_(partial M) omega. $
  #h(1fr) □
]

容易看出，锥体积泛函自身没有临界点。不过，我们可以在带体积约束的变分问题中使用它。下面是定理 12.17 的第一个应用：

#thm("12.27")[
  设 $M subset RR^2$ 是具有光滑边界的紧区域。则曲面 $f : M -> RR^3$ 是面积 $cal(A)$ 在固定锥体积 $cal(V)$ 约束下的临界点，当且仅当 $f$ 的平均曲率 $H$ 为常数。
]

#proofbox[
  由定理 12.19、12.26 与 12.17，$f$ 是面积在固定锥体积约束下的临界点，当且仅当存在常数 $lambda in RR$ 使得
  $ H N = lambda N. $
  #h(1fr) □
]

图 12.5 中的曲面在所有以与第 12.4 节第一个曲面相同的六个圆为边界、且具有某个指定体积的曲面中极小化面积：

#fig("12.5", [与图 12.2 中曲面具有相同边界的曲面。它是面积泛函在指定锥体积约束下的临界点。], width: 52%)

#remark("12.28")[
  1984 年，Henry Wente 找到了 Heinz Hopf 一个猜想的反例；该猜想称 $RR^3$ 中每个具有常平均曲率的闭曲面都是圆球面 [43]。图 12.6 展示了如何由基本片段构造 Wente 环面。
]

#fig("12.6", [Wente 环面——一个亏格 $g = 1$、具有常平均曲率 $H != 0$ 的闭曲面。], width: 78%)

不过，如果要求曲面嵌入在 $RR^3$ 中，或者亏格 $g = 0$，则该猜想成立。这些结果归功于 Alexandrov [1] 与 Hopf [17]。
