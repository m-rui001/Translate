#import "../template.typ": *
#import "../cetzfigs.typ": cetz64

= 第二部分　曲面

= 第 6 章　曲面与黎曼几何

一维曲线 $gamma : [a,b] -> RR^n$ 最简单的量是它的速度 $|gamma'| : [a,b] -> RR$。本章的目标是得到 $RR^n$ 中二维曲面的类似结论。我们的首要任务是用一个合适的定义域 $M subset RR^2$ 取代区间 $[a,b]$。对于曲面 $f : M -> RR^n$，曲线速度的类比将是由 $f$ 在 $M$ 上诱导的黎曼度量。

== 6.1　ℝⁿ 中的曲面

我们对 $RR^n$ 中曲线的研究将作为现在开始研究曲面的指南。我们主要关注 $RR^3$ 中的曲面。我们将研究曲面的曲率、曲线长度的类比（显然是曲面面积）以及总曲率平方的类比（称为 Willmore 泛函）。我们将研究在内部具有支集的变分下面积的临界点（这类曲面称为极小曲面）以及 Willmore 泛函的临界点。我们将证明一个著名结果，它涉及 $integral_a^b kappa d s$ 的曲面类比，即所谓的高斯-博内定理。我们还将研究切向绕数的类比（称为欧拉示性数），它决定了曲面空间的连通分支。

在我们对 $RR^n$ 中（非闭）曲线 $gamma$ 的讨论中，$gamma$ 总是定义在闭区间 $[a,b]$ 上。若把它定义在有限个两两不相交区间的并上，也不会有太大差别。对于曲面，允许这样的不连通定义域会很有用。

#defn("6.1")[
  若子集 $M subset RR^2$ 可以写成
  $ M = M_0 \\ { "int" M_1 union dots.c union "int" M_k }, $
  其中对每个 $j in {0, dots, k}$，
  $ M_j = phi_j(D) $
  是单位圆盘
  $ D := {p in RR^2 | |p| <= 1} $
  在微分同胚
  $ phi_j : D -> RR^2 $
  下的像，并且 $M_j$ 两两不相交且包含在 $M_0$ 的内部，则称 $M$ 是*具有光滑边界的连通紧区域*。有限个具有光滑边界的连通紧区域的两两不相交并，称为*具有光滑边界的紧区域*（见图 6.1）。
]

#fig("6.1", [具有光滑边界的紧区域。], width: 66%)

#notation("", [在本书余下部分，$M$ 总表示 $RR^2$ 中具有光滑边界的紧区域。])

为避免不断提及正则性，我们把正则性纳入曲面的定义（见图 6.2）：

#fig("6.2", [曲面 $f : M -> RR^3$。], width: 68%)

#defn("6.2")[
  $RR^n$ 中的*曲面*是指光滑映射 $f : M -> RR^n$，其导数 $f'(p)$ 对所有 $p in M$ 都是秩为 2 的 $(n times 2)$-矩阵。
]

我们用 $u$、$v$ 表示 $RR^2$ 中的坐标。关于 $u$ 或 $v$ 的偏导数用下标表示，因此对 $RR^n$ 中的曲面 $f$，矩阵值函数 $f' : M -> RR^(n times 2)$ 形如
$ f' = mat(|, |; f_u, f_v; |, |), $
其中对每个 $p in M$，$f_u(p), f_v(p) in RR^n$ 线性无关。下面两个定义是附录 A.1 中定义的特例。

#defn("6.3")[
  映射 $f : M -> RR^n$ 称为*光滑的*，若它可写成 $f = tilde(f)|_M$，其中 $tilde(f) : U -> RR^n$ 是光滑映射，$U subset RR^2$ 是包含 $M$ 的开集。
]

容易验证，即使在边界点 $p in M$ 处，Jacobian 矩阵 $tilde(f)'(p)$ 也只依赖于 $f$，而不依赖于延拓 $tilde(f)$ 的具体方式。因此可以安全地定义 $f'(p) := tilde(f)'(p)$。

#defn("6.4")[
  若 $M, tilde(M) subset RR^2$ 是两个具有光滑边界的紧区域，则双射 $phi : M -> tilde(M)$ 称为*微分同胚*，若 $phi$ 与 $phi^(-1)$ 都光滑。若对所有 $p in M$ 都有 $"det" phi'(p) > 0$，则称微分同胚 $phi$ 是*保定向的*。
]

#defn("6.5")[
  若 $f : M -> RR^n$ 与 $tilde(f) : tilde(M) -> RR^n$ 是两个曲面，则称 $tilde(f)$ 是 $f$ 的（保定向）*重新参数化*，若存在（保定向）微分同胚 $phi : tilde(M) -> M$ 使得
  $ tilde(f) = f compose phi $
  （见图 6.3）。
]

#fig("6.3", [曲面 $f$ 的重新参数化 $tilde(f)$。], width: 72%)

与平面曲线的情形一样，不难验证重新参数化（以及保定向重新参数化）在 $RR^n$ 中曲面集合上定义了一个等价关系。虽然我们不会把它形式化，但我们只关心在保定向重新参数化下不变的曲面性质，因此真正的研究对象是曲面在重新参数化下的等价类。

== 6.2　切空间与导数

设 $M subset RR^2$ 是具有光滑边界的紧区域，$f : M -> RR^k$ 是光滑映射。则 $f$ 在点 $p in M$ 处沿向量 $hat(X) in RR^2$ 方向的方向导数为
$ d f(p, hat(X)) := f'(p) hat(X). $
这意味着所有这些方向导数都编码在一个映射 $d f : M times RR^2 -> RR^k$ 中：

#defn("6.6")[
  对点 $p in M$，$M$ 在 $p$ 处的*切向量*是一对 $X = (p, hat(X))$，其中 $hat(X) in RR^2$。所有切向量组成的集合
  $ T_p M = {p} times RR^2 $
  称为 $M$ 在 $p$ 处的*切空间*。通过对 $X = (p, hat(X))$、$Y = (p, hat(Y))$ 与 $lambda in RR$ 定义
  $ X + Y = (p, hat(X) + hat(Y)), quad lambda X = (p, lambda hat(X)), $
  我们把每个 $T_p M$ 变成二维实向量空间。所有这些切空间的并
  $ T M = M times RR^2 $
  称为 $M$ 的*切丛*。映射
  $ pi : T M -> M, quad (p, hat(X)) |-> p $
  称为切丛的*投影映射*。
]

这个定义的一个直接好处是导数的记号更简洁：

#defn("6.7")[
  对光滑映射 $f : M -> RR^n$，我们定义 $f$ 的*导数* $d f : T M -> RR^n$：对 $X in T M$，$X = (p, hat(X))$，令
  $ d f(X) = f'(p) hat(X) $
  （见图 6.4）。
]

#figc("6.4", [两个切向量 $X, Y in T_p M$ 及其在 $d f$ 下的像。], cetz64(), width: 82%)

$d f$ 在每个切空间 $T_p M$ 上的限制是从 $T_p M$ 到 $RR^n$ 的线性映射。

#defn("6.8")[
  光滑映射 $X : M -> T M$ 称为*向量场*，若 $pi compose X = "id"_M$，即对所有 $p in M$ 都有 $X(p) in T_p M$。
]

若 $hat(X) : M -> RR^2$ 是光滑映射，则对应
$ X : M -> T M, quad X(p) = (p, hat(X)(p)) $
是 $M$ 上的光滑向量场，且所有光滑向量场均由此得到。下面是一些方便的记号：

#defn("6.9")[
  #romlist(
    [所有光滑函数 $f : M -> RR$ 所成的向量空间记作 $C^infinity(M)$。],
    [所有光滑函数 $f : M -> RR^n$ 所成的向量空间记作 $C^infinity(M, RR^n)$。],
    [$M$ 上所有光滑向量场所成的向量空间记作 $Gamma(T M)$。],
  )
]

正如微积分课程中所知，对光滑映射 $f : M -> RR^n$，向量 $f'(p) hat(X) in RR^n$ 也可以解释为 $f$ 在 $p$ 处沿向量 $hat(X) in RR^2$ 的方向导数。据此，我们定义 $f in C^infinity(M, RR^n)$ 沿向量场 $X in Gamma(T M)$ 的方向导数：
$ (dif_X f)(p) := dif_(X(p)) f = d f(X(p)). $

#defn("6.10")[
  坐标向量场 $U, V in Gamma(T M)$ 定义为
  $ U(p) = (p, vec(1, 0)), quad V(p) = (p, vec(0, 1)). $
]

沿 $U$ 或 $V$ 的方向导数就是偏导数：
$ dif_U f = f_u, quad dif_V f = f_v. $

#defn("6.11")[
  设 $M, tilde(M) subset RR^2$ 是两个具有光滑边界的紧区域，$phi : tilde(M) -> M$ 是微分同胚。则定义
  $ d phi : T tilde(M) -> T M, quad d phi(X) = (phi(p), phi'(p) hat(X)) quad "对" X = (p, hat(X)). $
]

#remark("6.12")[
  注意，对 $X in T_p tilde(M)$，向量 $d phi(X)$ 是 $T_(phi(p)) M$ 的元素；而对曲面 $f : M -> RR^n$，向量 $d f(X)$ 只是 $RR^n$ 的元素，而不是类似 $T_(f(p)) RR^n$ 的元素。这里我们依靠的事实是：在当前情形下，可以把所有这些切空间 $T_q RR^n$ 自然等同于 $RR^n$ 本身。这种记号上的轻微语境依赖性不应引起混淆。它在微分几何中非常有用且常见。
]

有了这些记号，链式法则现在呈现出最优雅的形式：

#thm("6.13")[
  #romlist(
    [设 $tilde(f) : tilde(M) -> RR^n$ 是曲面 $f : M -> RR^n$ 的重新参数化，即 $tilde(f) = f compose phi$，其中 $phi : tilde(M) -> M$ 是微分同胚。则
    $ d tilde(f) = d f compose d phi. $],
    [若 $M, tilde(M), hat(M) subset RR^2$ 是具有光滑边界的紧区域，$phi : tilde(M) -> M$ 与 $tilde(phi) : hat(M) -> tilde(M)$ 是微分同胚，则
    $ d(phi compose tilde(phi)) = d phi compose d tilde(phi). $],
  )
]

#proofbox[
  证明只需把定义展开并应用通常的链式法则。 #h(1fr) □
]

== 6.3　黎曼区域

在研究曲面 $f : M -> RR^n$ 的几何时，$M$ 作为 $RR^2$ 子集的几何完全无关。向量长度或向量之间的夹角等量应当在 $f$ 的目标空间 $RR^n$ 中计算，而不是在 $RR^2$ 中计算。因此，我们为每个切空间 $T_p M$ 赋予各自的欧氏标量积，定义
$ chevron.l dot, dot chevron.r_f : union.big_(p in M) (T_p M times T_p M) -> RR, quad chevron.l X, Y chevron.r_f = chevron.l d f(X), d f(Y) chevron.r. $
容易验证，对每个 $p in M$，$chevron.l dot, dot chevron.r_f$ 在 $T_p M times T_p M$ 上的限制确实是 $T_p M$ 上的正定标量积。关于这个标量积，$X in T_p M$ 是单位向量当且仅当 $d f(X) in RR^n$ 是单位向量。

#defn("6.14")[
  上述定义的 $chevron.l dot, dot chevron.r_f$ 称为 $f$ 在 $M$ 上*诱导的度量*。
]

#remark("6.15")[
  在较早的文献中，诱导度量常被称为第一基本形式。我们不用这个术语。
]

一般而言，即使不由映射 $f : M -> RR^n$ 诱导，像 $chevron.l dot, dot chevron.r_f$ 这样的对象也很有意思。也就是说，它具有两个向量之间标量积的性质，从而可以度量长度与角度。然而，人们可以自由选择其他方式定义这样的度量，而不显式引用曲面 $f$，只要满足标量积的性质即可。

#defn("6.16")[
  设 $M$ 是 $RR^2$ 中具有光滑边界的紧区域。则：
  #romlist(
    [映射 $chevron.l dot, dot chevron.r : union.big_(p in M) (T_p M times T_p M) -> RR$ 称为 $M$ 上的*黎曼度量*，若对每个 $p in M$，其限制到 $T_p M times T_p M$ 是正定标量积，且对任意两个光滑向量场 $X, Y in Gamma(T M)$，函数 $chevron.l X, Y chevron.r : M -> RR$ 光滑。],
    [$M$ 连同其上的黎曼度量 $chevron.l dot, dot chevron.r$ 称为*黎曼区域*。],
  )
]

#remark("6.17")[
  为记号简洁，即使对由某个 $f : M -> RR^3$ 诱导的黎曼度量，我们也通常省略下标 $(dot)_f$。插入的向量应提供足够的语境以避免混淆。
]

黎曼度量 $chevron.l dot, dot chevron.r$ 给出函数
$ |·| : T M -> RR, quad |X| = sqrt((chevron.l X, X chevron.r)). $
$|·|$ 在每个切空间上的限制确实是 $T_p M$ 上的范数。应当注意，坐标向量场 $U$ 与 $V$ 关于这个诱导度量不一定是标准正交的。事实上，这只对特殊的曲面成立。我们将在第 6.5 节进一步阐述。

#example("6.18")[
  由包含映射
  $ iota : M -> RR^2, quad (u,v) |-> vec(u, v) $
  诱导的度量 $chevron.l dot, dot chevron.r_iota$ 对应的范数满足
  $ |·|_iota^2 = d u^2 + d v^2. $
  上面的等式应理解为 $T M$ 上两个函数的字面相等。
]

== 6.4　黎曼区域上的线性代数

即使没有黎曼度量，每个单独切空间 $T_p M$ 也是线性代数的舞台。

#defn("6.19")[
  光滑映射
  $ A : T M -> T M $
  称为*自同态场*，若它在每个切空间 $T_p M$ 上的限制是线性映射
  $ A_p : T_p M -> T_p M. $
]

记住 $T M = M times RR^2$，所以从 $T M$ 到 $T M$ 的光滑映射含义明确。特别地，光滑自同态场的含义也明确。对每个光滑自同态场 $A$，存在光滑函数 $a,b,c,d : M -> RR$ 使得
$ A U = a dot U + c dot V, quad A V = b dot U + d dot V. $
这意味着光滑自同态场基本上等同于光滑映射
$ p |-> mat(a, b; c, d) in RR^(2 times 2). $
我们总有恒等映射作为标准的自同态场：
$ I : T M -> T M, quad I X = X quad "对所有" X in T M. $
若 $A$ 是 $M$ 上的任意光滑自同态场，则对每个 $p in M$ 可以取 $A$ 在 $T_p M$ 上限制的行列式或迹，得到光滑函数
$ "det" A, quad "tr" A : M -> RR. $
在黎曼度量存在时，可以定义自同态场的伴随：

#thm("6.20")[
  设 $chevron.l dot, dot chevron.r$ 是 $M$ 上的黎曼度量，$A$ 是 $M$ 上的光滑自同态场。则存在唯一的 $M$ 上光滑自同态场 $A^*$，使得对所有向量场 $X, Y in Gamma(T M)$ 有
  $ chevron.l A X, Y chevron.r = chevron.l X, A^* Y chevron.r. $
]

#proofbox[
  由黎曼度量的定义，映射
  $ G : M -> RR^(2 times 2), quad G = mat(chevron.l U, U chevron.r, chevron.l U, V chevron.r; chevron.l V, U chevron.r, chevron.l V, V chevron.r) $
  光滑，且矩阵 $G(p)$ 对所有 $p in M$ 可逆。现在可以验证，给定满足
  $ A U = a U + c V, quad A V = b U + d V $
  的自同态场 $A$，由
  $ A^* U = tilde(a) dot U + tilde(c) dot V, quad A^* V = tilde(b) dot U + tilde(d) dot V, quad mat(tilde(a), tilde(c); tilde(b), tilde(d)) = G^(-1) mat(a, b; c, d)^T G $
  定义的自同态场 $A^*$ 光滑且满足所需的恒等式。唯一性部分直截了当。 #h(1fr) □
]

上面定义的 $I$ 是自伴的，即 $I^* = I$。我们希望从 $RR^2$ 继承的 $M$ 上唯一的结构是定向的概念：

#defn("6.21")[
  两个向量
  $ X = (p, hat(X)), quad Y = (p, hat(Y)) in T_p M $
  称为构成 $T_p M$ 的*正定向基*，若 $hat(X), hat(Y) in RR^2$ 是 $RR^2$ 的正定向基，即 $"det"_(RR^2)(hat(X), hat(Y)) > 0$。
]

黎曼区域的每个切空间都带有自己的行列式形式：

#thm("6.22")[
  设 $chevron.l dot, dot chevron.r$ 是 $M$ 上的黎曼度量。则存在唯一映射
  $ "det" : union.big_(p in M) (T_p M times T_p M) -> RR, $
  使得对每个 $p in M$，限制 $"det"|_(T_p M times T_p M)$ 是斜对称双线性形式，且对 $T_p M$ 的每个正定向标准正交基都有
  $ "det"(X, Y) = 1. $
  映射 $"det"$ 称为黎曼区域 $(M, chevron.l dot, dot chevron.r)$ 的*面积形式*。
]

#proofbox[
  向量场
  $ X := U/sqrt((chevron.l U, U chevron.r)), quad Y := (chevron.l U, U chevron.r V - chevron.l V, U chevron.r U)/(sqrt((chevron.l U, U chevron.r)) sqrt((chevron.l U, U chevron.r chevron.l V, V chevron.r - chevron.l U, V chevron.r^2))) $
  在每个点 $p in M$ 处标准正交。因此，我们寻找的函数 $"det"$ 必须满足
  $ 1 = "det"(X, Y) = ("det"(U, V))/(sqrt((chevron.l U, U chevron.r chevron.l V, V chevron.r - chevron.l U, V chevron.r^2))). $
  $T_p M$ 上的斜对称双线性形式构成一维向量空间，所以存在唯一的这种形式 $"det"$ 使得
  $ "det"(U, V) = sqrt((chevron.l U, U chevron.r chevron.l V, V chevron.r - chevron.l U, V chevron.r^2)), $
  其中等式逐点理解。这个形式已经满足 $"det"(X, Y) = 1$。另一方面，$T_p M$ 的每个正定向标准正交基都形如
  $ tilde(X) = cos alpha X(p) - sin alpha Y(p), quad tilde(Y) = sin alpha X(p) + cos alpha Y(p), $
  其中 $alpha in RR$ 为某个数。因此也有 $"det"(tilde(X), tilde(Y)) = 1$。 #h(1fr) □
]

#thm("6.23")[
  设 $chevron.l dot, dot chevron.r$ 是 $M$ 上的黎曼度量，$"det"$ 是定理 6.22 定义的面积形式。则存在 $M$ 上唯一的自同态场 $J$，使得对所有 $p in M$ 和所有 $X, Y in T_p M$ 都有
  $ chevron.l J X, Y chevron.r = "det"(X, Y). $
  用坐标向量场表示，$J$ 由
  $ J Z = (chevron.l U, Z chevron.r V - chevron.l V, Z chevron.r U)/(sqrt((chevron.l U, U chevron.r chevron.l V, V chevron.r - chevron.l U, V chevron.r^2))) $
  给出。因此 $J$ 光滑。对 $T_p M$ 的每个正定向标准正交基，有
  $ J X = Y, quad J Y = -X. $
  所以 $J$ 在每个切空间 $T_p M$ 上起正向 $90 degree$ 旋转的作用。
]

证明直截了当，留给读者。这个定理在若干场合会有用：

#thm("6.24")[
  对向量 $X, Y, Z in T_p M$，下述恒等式成立：
  $ chevron.l X, Z chevron.r Y - chevron.l Y, Z chevron.r X = "det"(X, Y) J Z. $
]

#proofbox[
  所声称恒等式的两边关于 $X$ 与 $Y$ 都是线性的；由定理 6.23，当 $X, Y in {U(p), V(p)}$ 时公式成立。由于 $U(p)$ 与 $V(p)$ 构成 $T_p M$ 的基，该恒等式对所有 $X, Y in T_p M$ 成立。 #h(1fr) □
]

== 6.5　等距曲面

#defn("6.25")[
  若两个曲面 $f, tilde(f) : M -> RR^n$ 在 $M$ 上诱导相同的黎曼度量 $chevron.l dot, dot chevron.r$，则称它们是*等距的*。
]

注意，$f$ 与 $tilde(f)$ 等距当且仅当
$ chevron.l f_u, f_u chevron.r = chevron.l tilde(f)_u, tilde(f)_u chevron.r, quad chevron.l f_u, f_v chevron.r = chevron.l tilde(f)_u, tilde(f)_v chevron.r, quad chevron.l f_v, f_v chevron.r = chevron.l tilde(f)_v, tilde(f)_v chevron.r. $

关于等距的物理直觉如下：把曲面 $f$ 形变为曲面 $tilde(f)$ 只涉及弯曲，而不涉及曲面内的拉伸等内禀形变。十九世纪的几何学家喜欢用皮革片来演示这一点。用例如鞋匠所熟知的方法，可以把一块皮革制成任意初始形状。经过初始制备后，皮革仍可轻易弯曲，但不会允许拉伸。在图 6.5 中，皮革片的初始形状 $f$ 是一个平面圆环。这个圆环很容易贴合到一个圆锥上，形成形状 $tilde(f)$。

#fig("6.5", [映射 $f$ 与 $tilde(f)$ 是等距的，因为平皮革片 $f$ 可以在不撕裂、不拉伸的情况下放到圆锥上。它甚至可以在圆锥上自由滑动。], width: 74%)

显然，这个圆环可以在圆锥上沿所有方向自由滑动。很少有曲面具有这样的性质：可以取曲面的一块，在不失真、不拉伸的情况下在曲面上滑动。例如，图 6.6 中曲面上的皮革片显然卡在原地。一个著名的、已经可以让这种皮革片自由滑动的曲面，在十九世纪就已为人所知，也是皮革演示的常用工具，它就是伪球面，可以参数化为：

#fig("6.6", [这个十二面体上的皮革片卡在原地。], width: 46%)

假设 $M subset {(u,v) in RR^2 | v > 1}$，并定义
$ f : M -> RR^3, quad f(u,v) = vec(cos(u)/v, sin(u)/v, log(sqrt(v^2 - 1) + v) - sqrt(v^2 - 1)/v). $
选取 $lambda > 1$ 与 $mu in RR$，并定义 $tilde(f) : M -> RR^3$ 为 $tilde(f)(u,v) = f(lambda u + mu, lambda v)$。

我们留给读者验证
$ chevron.l f_u, f_v chevron.r = chevron.l tilde(f)_u, tilde(f)_v chevron.r = 0, quad chevron.l f_u, f_u chevron.r = chevron.l f_v, f_v chevron.r = chevron.l tilde(f)_u, tilde(f)_u chevron.r = chevron.l tilde(f)_v, tilde(f)_v chevron.r = 1/v^2, $
以及因此 $f$ 与 $tilde(f)$ 等距（见图 6.7）。

#fig("6.7", [贴合到伪球面上的皮革片（最初只在一个位置）能够自由滑动，甚至自由旋转。], width: 74%)

这里还有一个例子，在后面研究极小曲面时也会有趣：假设 $M subset {(u,v) in RR^2 | u > 0}$。设 $k, ell in ZZ$ 是两个满足 $k + ell != -1$ 的整数。则定义 Enneper 曲面 $f : M -> RR^3$ 为
$ f(u,v) = vec(u^(2k+1) cos((2k+1)v)/(2k+1) - u^(2ell+1) cos((2ell+1)v)/(2ell+1), u^(2k+1) sin((2k+1)v)/(2k+1) + u^(2ell+1) sin((2ell+1)v)/(2ell+1), 2 u^(k+ell+1) cos((k+ell+1)v)/(k+ell+1)). $
同样，我们留给读者验证
$ chevron.l f_u, f_v chevron.r = 0, quad |f_u(u,v)| = u^(2k) + u^(2ell), quad |f_v(u,v)| = u^(2k+1) + u^(2ell+1), $
并且对任意 $lambda in RR$，类似公式对
$ tilde(f) : M -> RR^3, quad tilde(f)(u,v) = f(u, v + lambda) $
也成立。这意味着这里 $f$ 与 $tilde(f)$ 也是等距的，所以皮革片至少有一个自由度可以在曲面上无拉伸地滑动（见图 6.8）。

#fig("6.8", [贴合到 Enneper 曲面上的皮革片能够滑动，但只能沿一个方向。它不能旋转。], width: 74%)
