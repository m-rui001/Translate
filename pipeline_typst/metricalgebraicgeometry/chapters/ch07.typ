// 第 7 章 可达性与偏移
#import "../style.typ": *
#import "../figures.typ": *

= 可达性与偏移

本章研究中轴、瓶颈与偏移超曲面。这些概念直观，且在诸多应用中很重要。它们也将帮助我们更好地理解定义 6.19 中引入的可达性几何。最后一节讨论簇的偏移判别式，它把第 2 章的 ED 问题与上一章看到的微分几何概念——即第二基本形式 (6.9) 与 Weingarten 映射 (6.10)——直接联系起来。

== 中轴与瓶颈

集合 $X subset RR^n$ 的*中轴* $op("Med")(X)$ 是这样的点 $u in RR^n$ 的集合：在 $X$ 上至少存在两个不同点，使得从 $X$ 到 $u$ 的距离在这两个点处取到。换言之，中轴是 $RR^n$ 中到 $X$ 的欧几里得投影未良定义的点轨迹。后文我们关注 $X$ 是 $RR^n$ 中光滑簇的情形。

#prop("7.1")[
  若 $X$ 是 $RR^n$ 中的半代数集，则其中轴 $op("Med")(X)$ 也是半代数集。
]

#proof[
  引言段中定义中轴的那句话可以用多项式不等式以及“至少存在两个点”中的存在量词表达。由 Tarski 量词消去定理，$op("Med")(X)$ 存在无量词公式。因此中轴是半代数的。 
]

可达性 $tau (X)$ 定义为所有使 $X$ 的指数映射限制在长度小于 $epsilon$ 的法向量上是微分同胚的 $epsilon$ 的上确界。这蕴涵：所有到 $X$ 的距离小于 $tau (X)$ 的点 $u in RR^n$ 在 $X$ 上有唯一最近点。因此，$X$ 与其到中轴的距离必然至少为 $tau (X)$。这表明可达性与中轴紧密联系。下一定理使这一联系更精确。命题 7.2 可用作奇异簇可达性的定义。可达性的另一种刻画将在定理 7.8 中给出。

#prop("7.2")[
  光滑实簇 $X$ 到其中轴 $op("Med")(X)$ 的距离就是可达性 $tau (X)$。
]

#proof[
  指数映射 $phi_epsilon : N_epsilon X -> op("Tube")(X, epsilon)$ 在 (6.12) 中由公式 $(x, v) |-> x + v$ 定义。假设 $epsilon < tau (X)$。则 $phi_epsilon$ 是微分同胚，且管状邻域 $op("Tube")(X, epsilon)$ 与中轴 $op("Med")(X)$ 不相交，否则 $phi_epsilon$ 不可能单射。因此，$X$ 到 $op("Med")(X)$ 的距离至少为 $tau (X)$。为证明反向不等式，设 $epsilon > 0$ 小于 $X$ 到 $op("Med")(X)$ 的距离。固定 $op("Tube")(X, epsilon)$ 中一点 $u$。$op("Med")(X)$ 的欧几里得闭包不包含 $u$。因此，在 $u$ 的开邻域 $U subset op("Tube")(X, epsilon)$ 中，各点在 $X$ 上有唯一最近点。这定义光滑映射 $U -> X$、$u |-> x(u)$。则映射 $psi_u : U -> N_epsilon X$、$u |-> (x(u), u - x(u))$ 光滑，且其逆 $psi_u^(-1) = phi_epsilon |_(psi_u (U))$ 光滑。通过对 $op("Tube")(X, epsilon)$ 的单位分解（例如见 [121, 第 2 章]），可以由局部逆 $psi_u$ 得到 $phi_epsilon$ 的全局光滑逆。因此 $phi_epsilon$ 是微分同胚，且 $epsilon < tau (X)$。 
]

#ex("7.3")[
  例 7.4 中抛物线 $X$ 的可达性为 $tau (X) = 1/2$。它实现为 $(0, 0) in X$ 与 $(0, 1/2)$ 之间的距离，而后者是 $op("Med")(X) = {(0, u_2) in RR^2 divides u_2 > 1/2}$ 的欧几里得闭包中的点。 ⋄
]

我们定义*代数中轴*为中轴的 Zariski 闭包。用符号表示，

#dmath[$ M_X := overline(op("Med")(X)). $]

簇 $M_X$ 是中轴 $op("Med")(X)$ 的代数代理。由命题 7.1，簇 $M_X$ 与半代数集 $op("Med")(X)$ 具有相同维数。

#ex("7.4")[
  考虑抛物线 $X = V(x_2 - x_1^2)$。我们计算 $X$ 的代数中轴。结果如下面的图 7.4 所示。若 $x = (x_1, x_2) in X$ 极小化到点 $u = (u_1, u_2) in RR^2$ 的距离，则有 $⟨x - u, t⟩ = 0$，其中 $t$ 张成切空间 $T_x X$。我们用 Macaulay2 [73] 代数地计算 $M_X$：

  #raw(block: true, lang: "macaulay2", "R = QQ[x1, x2, y1, y2, u1, u2];
fx = x2 - x1^2; fy = y2 - y1^2;
Jx = matrix {{x1-u1, x2-u2}, {diff(x1, fx), diff(x2, fx)}};
Jy = matrix {{y1-u1, y2-u2}, {diff(y1, fy), diff(y2, fy)}};
distxu = (x1 - u1)^2 + (x2 - u2)^2;
distyu = (y1 - u1)^2 + (y2 - u2)^2;
I = ideal {fx, fy, det(Jx), det(Jy), distxu - distyu};
K = saturate(I, ideal {x1-y1, x2-y2});
eliminate({x1, x2, y1, y2}, K)")

  它返回理想 $⟨u_1⟩$，所以代数中轴为 $M_X = {u_1 = 0}$。 ⋄
]

#rem("7.5")[
  命题 7.1 与 7.2 蕴涵实簇的可达性是一个代数概念。更具体地说，若 $X$ 光滑且由有理系数多项式定义，则其可达性 $tau (X)$ 是 $QQ$ 上的代数数。这由 Horobeţ 与 Weinstein 在 [92, 命题 3.14] 中证明。
]

下一个目标是用最大曲率与瓶颈刻画光滑簇 $X subset RR^n$ 的可达性。曲率已在上一章详细讨论。现在引入*瓶颈*。设 $x, y in X$ 是两个不同点。若 $x - y$ 正交于 $T_x X$（即对所有 $t in T_x X$ 有 $⟨t, x - y⟩ = 0$），并且也正交于 $T_y X$，则称 ${x, y}$ 为一个瓶颈。相应多项式方程的复解称为复瓶颈。Di Rocco、Eklund 与 Weinstein [57] 用极类表达了簇的复瓶颈数。下一定理是他们关于平面曲线的结果。

#thm("7.6")[
  一般 $d$ 次平面曲线有 $1/2 (d^4 - 5d^2 + 4d)$ 个复瓶颈。
]

#ex("7.7")[
  我们用数值软件 HomotopyContinuation.jl [31] 计算 (2.7) 中 Trott 曲线的瓶颈：

  #raw(block: true, lang: "julia", "using HomotopyContinuation, LinearAlgebra
@var x y u v
f = 144*(x^4 + y^4) - 225*(x^2 + y^2) + 350*x^2*y^2 + 81;
g = subs(f, x=>u, y=>v);
df = differentiate(f, [x; y]); dg = differentiate(g, [u; v]);
N = [x-u; y-v];
bottlenecks = solve([f; g; det([N df]); det([N dg])])")

  由定理 7.6，有 $1/2 (d^4 - 5d^2 + 4d) = 96$ 个复瓶颈。计算表明其中 36 个瓶颈是实的。它们在图 7.1 中标出。这里注意，一个点可以出现在多于一个瓶颈中。 ⋄
]

#fig("7.1", [Trott 曲线 (2.7) 的瓶颈显示为带黄色端点的灰色法线。], image("../figures/fig-7-1.png", width: 60%))

瓶颈的*宽度*为 $b(x, y) := 1/2 norm(x - y)$。记簇 $X$ 的最小瓶颈宽度为

#dmath[$ B(X) := min_({x, y} "为" X "的瓶颈") b(x, y). $]

下一定理把 $X$ 的可达性与瓶颈以及最大曲率 $C(X)$ 联系起来。回忆 $C(X)$ 在式 (6.11) 中定义。

#thm("7.8")[
  设 $X$ 是 $RR^n$ 中光滑簇。则 $X$ 的可达性等于

  #dmath[$ tau (X) = min(B(X), 1/(C(X))). $]
]

#proof[
  回忆 (6.13) 把可达性 $tau (X)$ 定义为所有使指数映射 $phi_epsilon : N_epsilon X -> op("Tube")(X, epsilon)$、$(x, v) |-> x + v$ 为微分同胚的 $epsilon > 0$ 的上确界。令

  #eqn("7.1")[$ epsilon := tau (X). $]

  对 $epsilon' > epsilon$，指数映射 $phi_(epsilon')$ 不是微分同胚。该映射要么不是浸入，要么不是单射。因此存在点 $u = x + v in RR^n$，其中 $(x, v) in N X$，其到 $X$ 的距离为 $epsilon = norm(v)$，使得对 $epsilon' > epsilon$，要么 $phi_(epsilon')$ 在 $(x, v)$ 处的导数不是单射，要么 $phi_(epsilon')^(-1)(u)$ 至少有两个元素。

  首先假设每个 $phi_(epsilon')$ 在 $(x, v)$ 处的导数不是单射。由 (6.15) 可知 $epsilon^(-1)$ 是 $x$ 处沿法方向 $-epsilon^(-1) v$ 的一个主曲率。由 (7.1)，$epsilon$ 是具有该性质的最小正数。因此其倒数 $epsilon^(-1)$ 必为最大曲率 $C(X)$。

  余下要分析的情形是：每个纤维 $phi_(epsilon')^(-1)(u)$ 至少包含两个点，且 $phi_(epsilon')$ 在这些点处的导数是单射。我们有两个不同点 $x, y in X$ 使得 $u = x + v = y + w$，其中 $(y, w) in N X$ 且 $delta := norm(w) <= epsilon$。区分两个子情形。首先假设 $u$ 位于 $x$ 与 $y$ 张成的直线上。则 ${x, y}$ 是瓶颈。此外，$u$ 必须是 $x$ 与 $y$ 的中点；否则存在 $sigma$ 使得 $b(x, y) < sigma < epsilon$，而中点 $1/2 (x + y)$ 在 $phi_sigma$ 下的纤维至少包含两个点，但后者蕴涵 $tau (X) <= sigma < epsilon$，与 (7.1) 矛盾。因此 $epsilon = b(x, y)$。由 (7.1)，不存在更小的瓶颈，所以 $epsilon = B(X)$，得证。

  其次假设 $x, y, u$ 构成三角形。由于 $phi_(epsilon')$ 的导数在 $(x, v)$ 与 $(y, w)$ 处都是单射，逆函数定理蕴涵存在两个局部定义的光滑映射 $u |-> x(u)$ 与 $u |-> y(u)$，它们在 $u$ 附近局部投影到 $X$。这些映射定义两个局部光滑函数 $d_x (u) := norm(u - x(u))$ 与 $d_y (u) := norm(u - y(u))$，局部度量到 $X$ 的距离。它们的梯度为

  #dmath[$ nabla d_x (u) = epsilon^(-1) (u - x) quad "且" quad nabla d_y (u) = delta^(-1) (u - y); $]

  例如见 [72, 引理 2.11] 以及注记 7.9。

  设 $a$ 是从 $u$ 出发、指向顶点为 $x, y, u$ 的三角形内部的单位向量，使得 $⟨u - x, a⟩ < 0$ 且 $⟨u - y, a⟩ < 0$。这里有一个示意：从 $u$ 沿 $a$ 方向看，向量 $a$ 指向边 $x y$ 一侧。$d_x(u)$ 与 $d_y(u)$ 沿方向 $a$ 的偏导数满足 $(partial d_x)/(partial a) < 0$ 且 $(partial d_y)/(partial a) < 0$。当从 $u$ 沿方向 $a$ 移动时，从 $u$ 到 $X$ 的两个局部距离都减小。因此存在 $sigma < epsilon$ 使得 $phi_sigma$ 不是单射。于是 $tau (X) <= sigma < epsilon$，与 (7.1) 矛盾，故 $x, y, u$ 不能构成三角形。 
]

#rem("7.9")[
  如上，设 $d$ 是到簇 $X$ 的一个（局部定义的）投影映射，使得 $x = d(u)$。记 $v := (u - x)\/norm(u - x)$ 为单位法方向。我们断言 $nabla d(u) = v$。一个非正式的证明如下：若从 $u$ 沿垂直于 $v$ 的方向作无穷小移动，则距离 $d(u)$ 不变。这意味着 $d(u)$ 沿垂直于 $v$ 方向的方向导数为零，因此 $nabla d(u)$ 必为 $v$ 的倍数。另一方面，$d(u + t · v) = d(u) + t$，这表明 $d(u)$ 沿 $v$ 方向的方向导数为 1。因此 $nabla d(u) = v$。特别地，Weingarten 映射 $L_v$ 可由 $d(u)$ 的二阶导数得到。这将在下文 (7.5) 中展开。
]

== 偏移超曲面

本节基于 Horobeţ 与 Weinstein 的文章 [92]。固定 $RR^n$ 中不可约簇 $X$，并把 $X$ 与其在 $CC^n$ 中的 Zariski 闭包等同。$X$ 的 *ED 对应* $E_X$ 是满足如下条件的点对 $(x, u) in op("Reg")(X) times RR^n$ 所成集合的 Zariski 闭包：$x$ 是关于 $u$ 的 ED 临界点。回忆定理 2.23：

#dmath[$ E_X = { (x, x + h) divides x in op("Reg")(X), (x, h) in N_X } subset.eq X times CC^n. $]

投影 $E_X -> CC^n$ 的分支轨迹称为 *ED 判别式*或渐屈线。对平面曲线，这与 1.3 节中渐屈线的定义一致。把给定簇 $X$ 的 ED 判别式记为 $Sigma_X subset CC^n$。

对 $epsilon in CC$ 与 $u in CC^n$，$u$ 周围的 $epsilon$-球面是簇 $S(u, epsilon) := V(norm(x - u)^2 - epsilon^2)$。

#defn("7.10")[
  $X$ 的*偏移对应*是簇

  #dmath[$ OC_X = (E_X times CC) inter { (x, u, epsilon) in CC^n times CC^n times CC divides x in S(u, epsilon) }. $]

  因此，$OC_X$ 是满足如下条件的三元组 $(x, u, epsilon)$ 所成集合的复 Zariski 闭包：$x$ 是关于 $u$ 的 ED 临界点，且 $epsilon^2$ 是（在 $RR$ 上）$x$ 与 $u$ 之间的欧几里得距离平方。
]

考虑两个投影 $pi_1 : OC_X -> X$ 与 $pi_2 : OC_X -> CC^n times CC$。映射 $pi_1$ 是支配的，即 $pi_1 (OC_X) = X$，因为对所有 $x in X$ 有 $(x, x, 0) in OC_X$。然而另一个投影不是支配的。下一定义指定该投影的像。

#defn("7.11")[
  $X$ 的*偏移超曲面*是簇 $op("Off")_X := pi_2 (OC_X) subset CC^n times CC$。
]

下一定理为这个名称提供依据。

#lem("7.12")[
  $codim op("Off")_X = 1$。
]

#proof[
  ED 对应 $E_X$ 是 $op("Reg")(X)$ 上秩为 $codim(X)$ 的向量丛的 Zariski 闭包，这表明 $dim E_X = n$。由于 $X$ 不可约，$E_X$ 也不可约。偏移对应 $OC_X$ 是 $E_X times CC$（它同样不可约）与一个超曲面的交。这蕴涵 $dim OC_X = n$。由于 $X$ 的 ED 度有限，投影 $pi_2$ 一般具有有限纤维，这蕴涵 $dim op("Off")_X = n$。 
]

#rem("7.13")[
  对固定半径 $r > 0$，水平集 $op("Off")_(X, r) subset CC^n$ 是偏移超曲面 $op("Off")_X$ 与 $CC^n times CC$ 中超平面 $epsilon = r$ 的交。图 7.3 分别显示抛物线偏移曲面在 $r = 0.5$ 与 $r = 1.25$ 时的水平集。$op("Off")_(X, r)$ 的实轨迹总包含管状邻域 $op("Tube")(X, r)$ 的边界，即 $partial op("Tube")(X, r) = {u in RR^n divides d(u, X) = r}$。事实上，对任意 $u in partial op("Tube")(X, r)$，存在最近点 $x in X$ 满足 $norm(x - u) = r$。特别地，$x$ 是关于 $u$ 的 ED 临界点，且 $(x, u, r) in OC_X$，即 $u in op("Off")_(X, r)$。对图 7.3 中的抛物线，$op("Off")_(X, 0.5)$ 的实轨迹等于 $partial op("Tube")(X, 0.5)$。另一方面，$partial op("Tube")(X, 1.25)$ 严格包含在 $op("Off")_(X, 1.25)$ 的实部中。在这个例子中，当半径 $r$ 越过可达性 $tau (X) = 0.5$ 时发生这种定性行为的变化。
]

由引理 7.12，$op("Off")_X$ 是多项式 $g_X (u, epsilon)$ 的零点集；即

#dmath[$ op("Off")_X = V(g_X) subset CC^n times CC. $]

称 $g_X$ 为*偏移多项式*。它也称为 ED 多项式；见 [141]。

#fig("7.2", [抛物线的偏移超曲面 $op("Off")_X$ 是 $RR^3$ 中的曲面。由于偏移多项式 $g(u, epsilon)$ 中只出现 $epsilon$ 的偶次幂，该曲面关于 $epsilon$ 轴对称。抛物线本身在水平 $epsilon = 0$ 处可见。], image("../figures/fig-7-2.png", width: 54%))

#ex("7.14")[
  我们用 Macaulay2 [73] 计算抛物线的偏移多项式：

  #raw(block: true, lang: "macaulay2", "R = QQ[x1, x2, u1, u2, eps];
f = x2 - x1^2; d = (x1-u1)^2 + (x2-u2)^2 - eps^2;
J = matrix {{x1-u1, x2-u2}, {diff(x1, f), diff(x2, f)}};
OC = ideal {f, det(J), d};
O = eliminate({x1, x2}, OC);
g = sub((gens O)_0_0, QQ[x1, x2, u1, u2][eps])")

  令 $X = V(x_2 - x_1^2)$，得到 $g_X (u, epsilon) = g_0 (u) + g_1 (u) epsilon^2 + g_2 (u) epsilon^4 + g_3 (u) epsilon^6$，其中

  #dmath[$ g_0 (u) = (u_1^2 - u_2)^2 (16 u_1^2 + 16 u_2^2 - 8 u_2 + 1), $]
  #dmath[$ g_2 (u) = 48 u_1^2 + 16 u_2^2 + 32 u_2 - 8, $]
  #dmath[$ g_1 (u) = -48 u_1^4 - 32 u_1^2 u_2^2 + 8 u_1^2 u_2 - 32 u_2^3 - 20 u_1^2 - 8 u_2^2 + 8 u_2 - 1, $]
  #dmath[$ g_3 (u) = -16. $]

  图 7.2 显示偏移曲面 $g(u, epsilon) = 0$ 的实部，它位于环境空间 $RR^3 = RR^2 times RR subset CC^2 times CC$ 中。 ⋄
]

#fig("7.3", [抛物线的偏移超曲面 $op("Off")_X$ 与平面 $epsilon = 1.25$（左）及 $epsilon = 0.5$（右）相交。], image("../figures/fig-7-3.png", width: 92%))

下面考察偏移多项式的一些性质。

#prop("7.15")[
  (a) 对一般点 $u in CC^n$，一元多项式函数 $epsilon |-> g_X (u, epsilon)$ 的零点是复数 $epsilon = plus.minus sqrt(norm(u - x)^2)$，其中 $x$ 遍历 $X$ 上关于 $u$ 的所有 ED 临界点。

  (b) 偏移多项式 $g_X (u, epsilon)$ 在未知量 $epsilon$ 中的次数是 $X$ 的欧几里得距离度的两倍。
]

#proof[
  观察到投影 $op("Off")_X -> CC^n$、$(u, epsilon) |-> u$ 是支配的，因为 $CC^n$ 的一般点在 $X$ 上有 ED 临界点。取一般 $u in CC^n$。则 $g_X (u, epsilon) = 0$ 当且仅当存在 $x in X$ 使得 $(x, u) in E_X$ 且 $epsilon^2 = norm(x - u)^2$。因此 $epsilon = plus.minus sqrt(norm(u - x)^2)$，其中 $x$ 遍历关于 $u$ 的所有 ED 临界点。特别地，这表明一元多项式函数 $epsilon |-> g_X (u, epsilon)$ 对一般 $u$ 有 $2 · op("EDdegree")(X)$ 个零点。 
]

#ex("7.16")[
  在例 7.14 中，我们看到偏移多项式 $g_X (u, epsilon)$ 关于 $epsilon$ 的次数为六。这反映了抛物线的 ED 度为三。例如，图 7.4 中任何既在蓝色曲线（抛物线）上方又在黄色曲线（渐屈线）上方的点 $u in RR^2$，在抛物线上有三个实 ED 临界点。 ⋄
]

偏移多项式的系数由 Ottaviani 与 Sodomaco 在 [141] 中研究。他们证明了下一定理（见 [141, 命题 4.4]）。

#thm("7.17")[
  若 $X$ 足够一般，且 $g_X (u, epsilon) = c_0 (u) + c_1 (u) epsilon^2 + ··· + c_k (u) epsilon^(2k)$ 是其偏移多项式，则首项系数 $c_k (u)$ 是实常数。
]

== 偏移判别式

上一节引入了簇 $X subset RR^n$ 的偏移多项式 $g_X (u, epsilon)$。对任意固定 $u in RR^n$，它编码了从 $u$ 到其在 $X$ 上各 ED 临界点的距离。若 $u$ 位于中轴上，则 $g_X (u, epsilon)$ 在 $epsilon$ 中必有重根。这促使我们研究偏移多项式关于特殊变量 $epsilon$ 的判别式。该判别式是 $u = (u_1, ..., u_n)$ 的多项式。

#defn("7.18")[
  *偏移判别式*是多项式

  #dmath[$ delta_X (u) := op("Disc")_epsilon g_X (u, epsilon). $]

  其零点集是超曲面

  #dmath[$ Delta_X^op("Off") := V(delta_X) subset CC^n. $]
]

#fig("7.4", [抛物线 $X = V(x_2 - x_1^2)$ 的偏移判别式有三个实分支：抛物线本身（蓝色）、代数中轴 $M_X$（红色竖线）以及 ED 判别式或渐屈线 $Sigma_X$（黄色三次曲线）。], image("../figures/fig-7-4.png", width: 52%))

#ex("7.19")[
  例 7.14 中抛物线的偏移多项式的判别式为

  #dmath[$ delta_X (u) = u_1^4 · (u_1^2 - u_2) · delta_1 (u)^6 · delta_2 (u) $]

  其中

  #dmath[$ delta_1 (u) = -27 u_1^2 + 2(2 u_2 - 1)^3 quad "且" quad delta_2 (u) = 16 u_1^2 + (4 u_2 - 1)^2. $]

  因子 $delta_2 (u)$ 没有实零点，而 $u_1^2 - u_2$ 是 $X$ 的多项式。其他因子 $u_1$ 与 $delta_1 (u)$ 的实零点轨迹如图 7.4 所示。抛物线的中轴为 $op("Med")(X) = {(0, u_2) divides u_2 > 1/2}$，$u_1 = 0$ 是 $op("Med")(X)$ 的 Zariski 闭包。簇 $delta_1 (u) = 0$ 是抛物线的 ED 判别式或渐屈线，也称为半三次抛物线。在渐屈线上方，每个点 $u in RR^2$ 在 $X$ 上有三个实 ED 临界点；在渐屈线下方有一个实 ED 临界点与两个复 ED 临界点。 ⋄
]

上一例中的判别式 $Delta_X^op("Off")$ 有三个不可约分支：簇 $X$、其代数中轴以及其渐屈线。我们按照 [92] 证明这是一般事实。为此，定义簇 $X$ 的*平分线超曲面* $op("Bis")_X$。若记 $op("Bl")_X subset CC^n times CC$ 为投影 $pi_2 : OC_X -> CC^n times CC$ 的分支轨迹，则平分线超曲面是由该分支轨迹产生的所有点 $u$ 的集合：

#dmath[$ op("Bis")_X := { u divides (u, epsilon) in op("Bl")_X }. $]

#thm("7.20")[
  偏移判别式有如下分解：

  #dmath[$ Delta_X^op("Off") = op("Bis")_X union Sigma_X supset.eq X union M_X union Sigma_X. $]

  $Delta_X^op("Off")$ 的实轨迹由簇 $X$、$M_X$ 与 $Sigma_X$ 的实点组成。
]

#proof[
  由命题 7.15，偏移判别式是那些使 $g_X (u, epsilon) in CC[epsilon]$ 的不同复零点少于 $2 · op("EDdegree")(X)$ 的点 $u$ 的轨迹。这有两种原因：要么 $u$ 在 $X$ 上的不同 ED 临界点少于 $op("EDdegree")(X)$ 个，要么 $u$ 有两个不同 ED 临界点

  #eqn("7.2")[$ x_1 != x_2 quad "且" quad norm(x_1 - u)^2 = norm(x_2 - u)^2. $]

  第一种情形由 ED 判别式 $Sigma_X$ 负责，第二种情形是平分线超曲面 $op("Bis")_X$。按定义，中轴 $op("Med")(X)$ 包含在 $op("Bis")_X$ 中，因此也有包含关系 $M_X subset.eq op("Bis")_X$。由于来自 $g_X (u, epsilon)$ 零点的 $epsilon$ 成有符号对出现（参见命题 7.15），我们看到 $X times {0}$ 被投影 $pi_2$ 二重覆盖。这蕴涵 $X subset.eq op("Bis")_X$。$op("Bis")_X$ 中不在 $X union M_X$ 里的其他分支由具有 (7.2) 型 ED 临界点的非实点 $u$ 组成。 
]

现在假设 $u_0 in RR^n \\ Delta_X^op("Off")$ 是偏移判别式外的实点。利用注记 7.9，我们可以在 $u_0$ 附近局部工作，由偏移多项式计算单位法向量场。首先选择 $epsilon_0$ 使得 $(u_0, epsilon_0) in RR^n times RR$ 是 $g_X$ 的实零点。然后，通过在 $u_0$ 的小邻域中变动 $u$，得到函数 $u |-> epsilon (u)$。该函数由方程 $g_X (u, epsilon) = 0$ 隐式定义。

考虑函数 $u |-> epsilon (u)$ 的梯度 $(d epsilon)/(d u)(u, epsilon)$。由注记 7.9，该梯度是一个单位法向量，从 $X$ 上的实 ED 临界点指向 $u$。我们通过隐式微分计算该梯度。也就是说，对等式 $g_X (u, epsilon) = 0$ 求导，得到

#eqn("7.3")[$ nabla epsilon := (d epsilon)/(d u)(u, epsilon) = - ((partial g_X)/(partial epsilon))^(-1) · (partial g_X)/(partial u) in RR^n. $]

此外，对 (7.3) 求导，得到函数 $u |-> epsilon (u)$ 的 Hessian 矩阵的下述公式：

#eqn("7.4")[$ (d^2 epsilon)/(d u^2) = - ((partial g_X)/(partial epsilon))^(-1) · (partial^2 g_X)/(partial u^2) + ((partial^2 g_X)/(partial epsilon^2)) · nabla epsilon (nabla epsilon)^top + 2 nabla epsilon (partial (partial g_X \/ partial epsilon))/(partial u)^top. $]

(7.4) 中的表达式是一个 $n times n$ 矩阵。梯度向量与 Hessian 矩阵的元素是 $u$ 的有理函数，其分母在 $(partial g_X)/(partial epsilon)(u, epsilon) = 0$ 时为零。这就是我们假设 $u_0 in.not Delta_X^op("Off")$ 的原因。下一定理表明，我们可以由 $g_X$ 的 Hessian 计算 $X$ 的第二基本形式。

#thm("7.21")[
  设 $u in RR^n \\ Delta_X^op("Off")$，$epsilon > 0$ 且 $g_X (u, epsilon) = 0$。设 $x in X$ 是对应于 $(u, epsilon)$ 的（唯一确定的）ED 临界点。下述两条成立：

  (a) 梯度 $(d epsilon)/(d u)(u, epsilon)$ 是 $x$ 处指向 $u$ 的单位法向量。

  (b) 设 $t in T_x X$ 是切向量。$X$ 在 $t$ 处取值的第二基本形式为

  #dmath[$ op("II")_(u - x) (t) = lim_(s -> 0, s > 0) t^top (d^2 epsilon)/(d u^2) (x + s(u - x), s epsilon) t. $]
]

#proof[
  第 (a) 项由注记 7.9 推出，且已在上文讨论。我们需要证明第 (b) 项。由于 $u in.not Delta_X^op("Off")$，经过 $x$ 与 $u$ 的直线上只能有有限多个点属于 $Delta_X^op("Off")$。这蕴涵存在 $s' > 0$，使得对所有 $0 < s < s'$ 有 $x + s(u - x) in.not Delta_X^op("Off")$。第 (a) 项蕴涵，对所有 $0 < s < s'$，向量 $(d epsilon)/(d u)(x + s(u - x), s epsilon)$ 是 $x$ 处指向 $u$ 的单位法向量。

  固定 $0 < s < s'$。由 (6.9) 中第二基本形式的定义，$op("II")_(u - x) (t)$ 是上述单位法向量场沿方向 $t$ 的方向导数，即

  #eqn("7.5")[$ op("II")_(u - x) (t) = t^top (d)/(d x) (d epsilon)/(d u)(x + s(u - x), s epsilon) t quad "对所有" 0 < s < s'. $]

  设 $L_v$ 表示 $x$ 处沿法方向 $v = (u - x)\/norm(u - x)$ 的 Weingarten 映射。由 (6.15)，

  #dmath[$ (d u)/(d x) = I_n + epsilon · mat(L_v, 0; 0, 0). $]

  应用链式法则，得到

  #dmath[$ (d)/(d x) (d epsilon)/(d u) = (d^2 epsilon)/(d u^2) · (d u)/(d x) = (d^2 epsilon)/(d u^2) (I_n + epsilon · mat(L_v, 0; 0, 0)). $]

  在 $(x + s(u - x), s epsilon)$ 处计算该方程，得到

  #dmath[$ (d^2 epsilon)/(d u^2)(x + s(u - x), s epsilon) = (d)/(d x)(d epsilon)/(d u)(x + s(u - x), s epsilon) - s epsilon · (d^2 epsilon)/(d u^2) · mat(L_(nabla epsilon), 0; 0, 0)(x + s(u - x), s epsilon). $]

  若把该方程两边从左乘 $t^top$、从右乘 $t$，然后取极限 $s -> 0$，则公式 (7.5) 蕴涵右端趋于 $op("II")_(u - x) (t)$。这证明了第 (b) 项。 
]

#ex("7.22")[
  计算抛物线 $X = V(x_2 - x_1^2)$ 的表达式 (7.3)。利用例 7.14 中的偏移多项式 $g_X (u, epsilon)$，我们得到 $(d epsilon)/(d u)(u, epsilon) = 1/p (h_1, h_2)$，其中

  #dmath[$ h_1 = -(96 u_1 epsilon^4 + 192 u_1^3 + 64 u_1 u_2^2 - 16 u_1 u_2 + 40 u_1 epsilon^2 - 4 u_1 u_1^2 - u_2^2)(4 u_1^2 + 16 u_2^2 - 16 u_2 + 1), $]
  #dmath[$ h_2 = (-32 u_2 - 32) epsilon^4 + (64 u_1^2 u_2 - 8 u_1^2 + 96 u_2^2 + 16 u_2 - 8) epsilon^2 - 2(u_1^2 - u_2)(16 u_1^2 u_2^2 - 20 u_1^2 - 32 u_2^2 + 12 u_2 - 1), $]
  #dmath[$ p = -96 epsilon^5 + (192 u_1^2 + 64 u_2^2 + 128 u_2 - 32) epsilon^3 + (-96 u_1^4 - 64 u_1^2 u_2^2 + 16 u_1^2 u_2 - 64 u_2^3 - 40 u_1^2 - 16 u_2^2 + 16 u_2 - 2) epsilon. $]

  例如，若代入 $(u_1, u_2, epsilon) = (0, 1/4, 1/4)$，得到 $(h_1, h_2) = (0, 1)$，这就是抛物线在 $x = (0, 0)$ 处指向 $u = (0, 1/4)$ 的单位法向量。

  现在用公式 (7.4) 计算 $epsilon (u)$ 的 Hessian 矩阵。该表达式非常庞大，因此我们不展示它。相反，直接在 $(u_1, u_2, epsilon) = (0, s, s)$ 处计算它，其中 $s > 0$，随后令 $s -> 0$。这给出矩阵

  #dmath[$ A = mat(-2, 0; 0, 0). $]

  由定理 7.21 (b)，抛物线在 $x = (0, 0)$ 处的（有向）曲率为 $t A t^top = -2$，其中 $t = (1, 0)$ 是 $X$ 在 $x$ 处的切方向。这里负号出现是因为法向量场指向“内侧”，导致法向量场的导数指向相反方向；这可在图 6.2 中看到。

  例 7.3 已证明 $X$ 的可达性为 $1/2$。这验证了定理 7.8，后者在此处说明抛物线的可达性是其最大曲率 $C(X)$ 的倒数。事实上，抛物线没有实瓶颈，并且其曲率在顶点处最大。 ⋄
]
