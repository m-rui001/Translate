// 第 2 章 单调算子与基本分裂格式
#import "style.typ": *
#import "figures.typ": *

#counter(math.equation).update(0)
#counter("example").update(0)

= 单调算子与基本分裂格式

本章介绍单调算子的基本概念以及基本分裂格式。在整本书中，我们利用这套机制，以统一而简洁的方式推导和分析各种各样的经典与现代算法。其思路是：首先把所面对的问题表述为一个单调包含问题；然后利用一种基本分裂格式，把解编码为某个相关算子的不动点；最后用不动点迭代求出解。

== 集值算子

若 $bb(T)$ 把 $RR^n$ 中的点映射为 $RR^n$ 的子集（可能为空），则称 $bb(T)$ 是 $RR^n$ 上的（集值）算子、点到集映射、集值映射、多值函数或对应。记作 $bb(T) : RR^n arrow.r.double RR^n$。于是对一切 $x in RR^n$ 有 $bb(T)(x) subset.eq RR^n$。为记号简便，写 $bb(T)x = bb(T)(x)$。

若对一切 $x$，$bb(T)x$ 都是单点集或空集，则 $bb(T)$ 是函数，或称 $bb(T)$ 是单值的，其定义域为 ${x | bb(T)(x) != emptyset}$。此时我们混用函数记号与算子记号，写作 $bb(T)x = y$（函数记号），尽管严格来说应写作 $bb(T)x = {y}$（算子记号）。

定义算子的图像为

#align(center, math.equation(block: true, numbering: none, $gra bb(T) = {(x, u) | u in bb(T)x} subset.eq RR^n times RR^n.$))

算子与其图像在数学上是等价的。换言之，我们可以把 $bb(T) : RR^n arrow.r.double RR^n$ 既看作点到集映射，又看作 $RR^n times RR^n$ 的子集。在本书中，我们常常不区分算子本身与它的图像；当我们写 $bb(T)$ 时，往往真正指的是 $gra bb(T)$。

我们把许多关于函数的概念推广到算子。例如，算子 $bb(T)$ 的定义域与值域分别定义为

#align(center, math.equation(block: true, numbering: none, $dom bb(T) = {x | bb(T)x != emptyset}, quad ran bb(T) = {y | y in bb(T)x, x in RR^n}.$))

若 $C subset.eq RR^n$，记 $bb(T)(C) = union.big_(c in C) bb(T)(c)$ 为 $C$ 在 $bb(T)$ 下的像。若 $bb(T)$ 与 $bb(S)$ 是算子，定义复合为

#align(center, math.equation(block: true, numbering: none, $bb(T) compose bb(S) x = bb(T) bb(S) x = bb(T)(bb(S)(x))$))

并定义和为

#align(center, math.equation(block: true, numbering: none, $(bb(T) + bb(S))x = bb(T)(x) + bb(S)(x),$))

其中 $bb(T)(x) + bb(S)(x)$ 是 Minkowski 和。使用图像的等价定义为

#align(center, math.equation(block: true, numbering: none, $bb(T) bb(S) = {(x, z) | exists y (x, y) in bb(S), (y, z) in bb(T)},\
  bb(T) + bb(S) = {(x, y + z) | (x, y) in bb(T), (x, z) in bb(S)}.$))

用 $bb(I)$ 与 $0$ 表示恒等算子与零算子：

#align(center, math.equation(block: true, numbering: none, $bb(I) = {(x, x) | x in RR^n}, quad 0 = {(x, 0) | x in RR^n}.$))

于是对任意算子 $bb(T)$ 有 $bb(T) + 0 = bb(T)$、$bb(T) bb(I) = bb(T)$ 以及 $bb(I) bb(T) = bb(T)$。

对 $L > 0$，若

#align(center, math.equation(block: true, numbering: none, $norm(u - v) <= L norm(x - y) quad forall (x, u), (y, v) in bb(T),$))

或更简洁地，若

#align(center, math.equation(block: true, numbering: none, $norm(bb(T)x - bb(T)y) <= L norm(x - y) quad forall x, y in dom bb(T),$))

则称算子 $bb(T)$ 是 $L$-Lipschitz 的。若 $bb(T)$ 是 $L$-Lipschitz 的，则它是单值的：若 $bb(T)x$ 不是单点集，取 $y = x$ 就得到矛盾。（这推广了 §1 中先前的定义，因为它允许 $dom bb(T) != RR^n$。）

算子 $bb(T)$ 的逆算子定义为

#align(center, math.equation(block: true, numbering: none, $bb(T)^(-1) = {(y, x) | (x, y) in bb(T)}.$))

由于 $bb(T)^(-1)$ 可以是多值的，它总是良定义的。容易看出 $(bb(T)^(-1))^(-1) = bb(T)$ 且 $dom bb(T)^(-1) = ran bb(T)$。需要提醒的是，逆算子并不是通常意义下的逆，因为可能有 $bb(T)^(-1) bb(T) != bb(I)$；零算子就是一例。不过，当 $bb(T)^(-1)$ 单值且 $x in dom bb(T)$ 时，确实有 $bb(T)^(-1) bb(T) x = x$。见习题 2.1。

#example[
  算子的逆总是存在，因为我们并不要求它单值。

  #align(center, fig-op-inverse())
]

当 $0 in bb(T)(x)$ 时，称 $x$ 是 $bb(T)$ 的零点。算子 $bb(T)$ 的零点集记作

#align(center, math.equation(block: true, numbering: none, $Zer bb(T) = {x | 0 in bb(T)x} = bb(T)^(-1)(0).$))

我们将会看到，许多有趣的问题都可以表述为求算子的零点。

*次微分。* 设 $f$ 是 $RR^n$ 上的凸函数，则 $partial f$ 是集值算子，且

#align(center, math.equation(block: true, numbering: none, $argmin f = Zer partial f,$))

即 $0 in partial f(x)$ 当且仅当 $x$ 极小化 $f$。当 $f$ 已知或假定可微时，我们用 $nabla f$ 代替 $partial f$。顺便指出，$dom partial f subset.eq dom f$，并且可能出现 $dom partial f != dom f$；例 1.7 就是一例。

当 $f$ 是 CCP 函数时，我们有优雅的公式

$ (partial f)^(-1) = partial f^*, $ <eq-fenchel>

称为 Fenchel 恒等式。它来自

#align(center, math.equation(block: true, numbering: none, $u in partial f(x) &<==> 0 in partial f(x) - u \
  &<==> x in argmin_z {f(z) - u^top z} \
  &<==> -f(x) + u^top x = f^*(u) \
  &<==> f(x) + f^*(u) = u^top x \
  &<==> f^(**)(x) + f^*(u) = u^top x \
  &<==> x in partial f^*(u),$))

其中倒数第二步使用了 §1.3.8 中讨论过的事实：当 $f$ 是 CCP 函数时 $f^(**) = f$；最后一步是把整个论证倒过来。

考虑 $g(y) = f^*(A^top y)$，其中 $f$ 是 CCP 函数。若 $R(A^top) inter ri dom f^* != emptyset$，则

$ u in partial g(y) <==> u in A partial f^*(A^top y) <==> u = A x, x in partial f^*(A^top y) <==> u = A x, partial f(x) ∋ A^top y \
  <==> u = A x, 0 in partial f(x) - A^top y <==> u = A x, x in argmin_z {f(z) - ⟨y, A z⟩}. $ <eq-subg-A>

这意味着我们可以通过求解一个极小化问题来求 $partial g$ 的一个元素。

== 单调算子

若

#align(center, math.equation(block: true, numbering: none, $⟨u - v, x - y⟩ >= 0 quad forall (x, u), (y, v) in bb(T),$))

则称 $RR^n$ 上的算子 $bb(T)$ 是单调的。

等价地、更简洁地，可以把单调性写成

#align(center, math.equation(block: true, numbering: none, $⟨bb(T)x - bb(T)y, x - y⟩ >= 0 quad forall x, y in RR^n.$))

需要说明，$⟨bb(T)x - bb(T)y, x - y⟩$ 是 $RR$ 的子集，不等式意指该子集包含于 $[0, infinity)$。当 $x in.not dom bb(T)$ 或 $y in.not dom bb(T)$ 时，$⟨bb(T)x - bb(T)y, x - y⟩ = emptyset$，此时不等式是真空成立的。

若不存在其他单调算子 $bb(S)$ 使得 $gra bb(T) subset.neq gra bb(S)$（真包含），则称算子 $bb(T)$ 是极大单调的。换言之，若单调算子 $bb(T)$ 不是极大的，则存在 $(x, u) in.not bb(T)$ 使得 $bb(T) union {(x, u)}$ 仍然是单调的。极大性是一个技术性但具有根本意义的细节。

#example[
  由下式定义的 Heaviside 阶跃函数 $u : RR -> RR$

  #align(center, math.equation(block: true, numbering: none, $u(x) = cases(0 &"若" x <= 0, 1 &"若" x > 0,)$))

  是单调的但不是极大的。由下式定义的算子 $U : RR arrow.r.double RR$

  #align(center, math.equation(block: true, numbering: none, $U(x) = cases({0} &"若" x < 0, [0, 1] &"若" x = 0, {1} &"若" x > 0,)$))

  是极大单调的。

  #align(center, fig-heaviside())
]

*次微分。* 若 $f$ 是凸且真的函数，则 $partial f$ 是单调算子。若 $f$ 是 CCP 函数，则 $partial f$ 是极大单调的。为证明单调性，把由次微分定义成立的两个不等式

#align(center, math.equation(block: true, numbering: none, $f(y) >= f(x) + ⟨partial f(x), y - x⟩, quad f(x) >= f(y) + ⟨partial f(y), x - y⟩$))

相加，即得

#align(center, math.equation(block: true, numbering: none, $⟨partial f(x) - partial f(y), x - y⟩ >= 0.$))

我们将在 §10 中证明极大性。关于 $partial f$ 不是极大单调的例子，见习题 2.2。

并非所有极大单调算子都是次微分算子。CCP 函数的次微分算子构成单调算子的一个子类，它们具有某些一般极大单调算子所没有的良好性质。

=== 更强的单调性性质

若 $mu > 0$ 且

#align(center, math.equation(block: true, numbering: none, $⟨u - v, x - y⟩ >= mu norm(x - y)^2 quad forall (x, u), (y, v) in bb(A),$))

则称算子 $bb(A) : RR^n arrow.r.double RR^n$ 是 $mu$-强单调的或 $mu$-强制的（$mu$-coercive）。若 $bb(A)$ 对某个未指定的 $mu in (0, infinity)$ 是 $mu$-强单调的，则称它是强单调的。若 $beta > 0$ 且

#align(center, math.equation(block: true, numbering: none, $⟨u - v, x - y⟩ >= beta norm(u - v)^2 quad forall (x, u), (y, v) in bb(A),$))

则称算子 $bb(A)$ 是 $beta$-余强制的（$beta$-cocoercive）或 $beta$-逆强单调的。若 $bb(A)$ 对某个未指定的 $beta in (0, infinity)$ 是 $beta$-余强制的，则称它是余强制的。余强制性是强单调性的对偶性质：$bb(A)$ 是 $beta$-余强制的当且仅当 $bb(A)^(-1)$ 是 $beta$-强单调的。显然，强单调算子与余强制算子都是单调的。

我们可以更简洁地把 $mu$-强单调性写成

#align(center, math.equation(block: true, numbering: none, $⟨bb(A)x - bb(A)y, x - y⟩ >= mu norm(x - y)^2 quad forall x, y in RR^n,$))

并且，当 $bb(A)$ 先验已知或假定为单值时，把 $beta$-余强制性写成

#align(center, math.equation(block: true, numbering: none, $⟨bb(A)x - bb(A)y, x - y⟩ >= beta norm(bb(A)x - bb(A)y)^2 quad forall x, y in RR^n.$))

当 $bb(A)$ 是 $beta$-余强制的时，Cauchy–Schwarz 不等式告诉我们

#align(center, math.equation(block: true, numbering: none, $(1\/beta) norm(x - y) >= norm(bb(A)x - bb(A)y) quad forall x, y in RR^n,$))

即 $bb(A)$ 是 $(1\/beta)$-Lipschitz 的。因此，余强制算子是单值的。反之不成立。由下式定义的单值算子 $bb(A) : RR^2 -> RR^2$

#align(center, math.equation(block: true, numbering: none, $bb(A)(x_1, x_2) = mat(0, 1; -1, 0) vec(x_1, x_2) = vec(x_2, -x_1)$))

就是一个极大单调且 Lipschitz 但非余强制的例子，因为 $⟨bb(A)x - bb(A)y, x - y⟩ = 0$ 对一切 $x, y in RR^n$ 成立。

若不存在其他 $mu$-强单调算子 $bb(B)$ 使得 $gra bb(A) subset.neq gra bb(B)$，则称 $bb(A)$ 是极大 $mu$-强单调的。若不存在其他 $beta$-余强制算子 $bb(B)$ 使得 $gra bb(A) subset.neq gra bb(B)$，则称 $bb(A)$ 是极大 $beta$-余强制的。极大余强制性是极大强单调性的对偶性质：$bb(A)$ 是极大 $beta$-余强制的当且仅当 $bb(A)^(-1)$ 是极大 $beta$-强单调的。$beta$-余强制算子 $bb(A)$ 是极大的当且仅当 $dom bb(A) = RR^n$。（我们将在 §10.3 中把这一事实作为定理 15 证明。）由于 $beta$-余强制算子是单值的，命题“$bb(A) : RR^n -> RR^n$ 是 $beta$-余强制的”等价于“$bb(A) : RR^n arrow.r.double RR^n$ 是极大 $beta$-余强制的”，因为记号 $bb(A) : RR^n -> RR^n$ 隐含假定 $dom bb(A) = RR^n$。进一步的讨论见 §10 以及习题 10.11 与 10.12。

假定 $f$ 是 CCP 函数。则 $f$ 是 $mu$-强凸的当且仅当 $partial f$ 是 $mu$-强单调的；$f$ 是 $L$-光滑的当且仅当 $partial f$ 是 $(1\/L)$-余强制的。由于 $partial f$ 是 $mu$-强单调的当且仅当 $(partial f)^(-1) = partial f^*$ 是 $mu$-余强制的，所以 $f$ 是 $mu$-强凸的当且仅当 $f^*$ 是 $(1\/mu)$-光滑的。

对凸函数的次微分算子而言，Lipschitz 连续性与余强制性的概念是一致的：$partial f$ 是 $L$-Lipschitz 的当且仅当 $partial f$ 是 $(1\/L)$-余强制的。这一结果称为 Baillon–Haddad 定理。

#example[
  $RR$ 上的算子是单调的，当且仅当它的图像是 $RR^2$ 中的单调不减曲线。若图像含有竖直段，则算子是取多值的。若图像连续且没有端点，则它是极大的。若其斜率处处至少为 $mu$，则它是 $mu$-强单调的。若其斜率从不超过 $L$，则它是 $L$-Lipschitz 的。对 $RR$ 上的算子，Lipschitz 连续性与余强制性的概念是一致的。

  #align(center, fig-line-operators())
]

=== 保持（极大）单调性的运算

若 $bb(T)$ 是（极大）单调的，则对任意 $alpha > 0$ 与 $y, z in RR^n$，$bb(S)(x) = y + alpha bb(T)(x + z)$ 是（极大）单调的。若 $bb(T)$ 是（极大）单调的，则 $bb(T)^(-1)$ 是（极大）单调的。若 $bb(T)$ 与 $bb(S)$ 是单调的，则 $bb(T) + bb(S)$ 是单调的。若 $bb(T)$ 与 $bb(S)$ 是极大单调的且 $dom bb(T) inter op("int") dom bb(S) != emptyset$，则 $bb(T) + bb(S)$ 是极大单调的。若 $bb(T) : RR^n arrow.r.double RR^n$ 是单调的且 $M in RR^(n times m)$，则 $M^top bb(T) M$ 是 $RR^m$ 上的单调算子。若 $bb(T)$ 是极大的且 $R(M) inter op("int") dom bb(T) != emptyset$，则 $M^top bb(T) M$ 是极大的。极大性的证明见 §10。

若 $bb(R) : RR^n arrow.r.double RR^n$ 且 $bb(S) : RR^m arrow.r.double RR^m$，则由

#align(center, math.equation(block: true, numbering: none, $bb(T)(x, y) = {(u, v) | u in bb(R)x, v in bb(S)y}$))

定义的算子 $bb(T) : RR^(n+m) arrow.r.double RR^(n+m)$ 在 $bb(R)$ 与 $bb(S)$ 是（极大）单调的时也是（极大）单调的。称 $bb(T)$ 为 $bb(R)$ 与 $bb(S)$ 的拼接，并采用记号

#align(center, math.equation(block: true, numbering: none, $bb(T) = mat(bb(R); bb(S)), quad bb(T)(x, y) = vec(bb(R)x, bb(S)y).$))

若 $bb(T)$ 是 $mu$-强单调的且 $bb(S)$ 是单调的，则 $bb(T) + bb(S)$ 是 $mu$-强单调的，且对 $alpha > 0$，$alpha bb(T)$ 是 $(alpha mu)$-强单调的。若 $bb(T) : RR^n arrow.r.double RR^n$ 是 $mu$-强单调的，且 $M in RR^(n times m)$ 的秩为 $m$（故 $n >= m$），则 $M^top bb(T) M$ 是 $(mu sigma_min^2 (M))$-强单调的。若 $bb(T) : RR^n -> RR^n$ 是 $L$-Lipschitz 的且 $M in RR^(n times m)$，则 $M^top bb(T) M$ 是 $(L sigma_max^2 (M))$-Lipschitz 的。

=== 例子

*仿射算子。* 仿射算子 $bb(T)(x) = A x + b$ 是极大单调的当且仅当 $A + A^top succ.eq 0$。它是某个 CCP 函数的次微分算子当且仅当 $A = A^top$ 且 $A succ.eq 0$。它是 $lambda_min(A + A^top)\/2$-强单调的，且是 $sigma_max(A)$-Lipschitz 的。

*连续算子。* 若 $dom bb(T) = RR^n$、$bb(T)$ 单值且作为函数连续，则称算子 $bb(T) : RR^n arrow.r.double RR^n$ 是连续的。连续单调算子 $bb(T) : RR^n -> RR^n$ 是极大单调的，证明见习题 2.4。因此，只有当算子不连续或取多值时，极大性才成为问题。

*可微算子。* 若算子单值、连续且可微，则称它是可微的。可微算子 $bb(T) : RR^n -> RR^n$ 是单调的当且仅当对一切 $x in RR^n$ 有 $D bb(T)(x) + D bb(T)(x)^top succ.eq 0$，其中 $D bb(T)(x)$ 是在 $x$ 处求值的 $n times n$ Jacobi 矩阵。它是 $mu$-强单调的当且仅当对一切 $x$ 有 $D bb(T)(x) + D bb(T)(x)^top succ.eq 2 mu I$；它是 $L$-Lipschitz 的当且仅当对一切 $x$ 有 $sigma_max(D bb(T)(x)) <= L$。证明见习题 2.7 与 2.8。

若单调算子 $bb(T)$ 可微且 $D bb(T)$ 连续，则 $bb(T)$ 是某个 CCP 函数的次微分算子当且仅当对一切 $x in RR^n$，$D bb(T)(x)$ 是对称的。当 $n = 3$ 时，这一条件等价于在电磁势语境下讨论的无旋（或 irrotational）条件。

*鞍次微分。* 设 $L : RR^n times RR^m -> RR union {plus.minus infinity}$ 是凸–凹鞍函数，即对固定的 $u$，$L(x, u)$ 关于 $x$ 是凸的；对固定的 $x$，关于 $u$ 是凹的。鞍次微分算子 $partial L : RR^n times RR^m arrow.r.double RR^n times RR^m$ 定义为

$ partial L(x, u) = vec(partial_x L(x, u), partial_u (-L(x, u))). $ <eq-saddle-subdiff>

需要说明，$partial_x$ 与 $partial_u$ 分别表示关于 $x$ 与 $u$ 的次梯度。$partial L(x, u)$ 非空当且仅当 $partial_x L(x, u)$ 与 $partial_u (-L(x, u))$ 都非空。$Zer partial L$ 是 $L$ 的鞍点集合，即 $0 in partial L(x^?, u^?)$ 当且仅当 $(x^?, u^?)$ 是 $L$ 的鞍点。

对大多数性态良好的凸–凹鞍函数，其鞍次微分是极大单调的。具体地说，“闭真”凸–凹鞍函数具有极大单调的鞍次微分。（见文献注记。）在本书中，我们避开这一概念，因为通常在具体情形下验证鞍次微分的极大性是直接的。

作为技术性约定，我们在鞍函数中采用 $+infinity - infinity = -infinity + infinity = -infinity$。在某些情形下确实会遇到 $+infinity - infinity$，例如 DRS (2.17)、PDHG (1.8) 以及 Condat–Vũ (3.12) 的 Lagrangian。赋予 $+infinity - infinity$ 的具体值并不重要，我们只是为了确定性而给出定义。

*KKT 算子。* 考虑问题

#align(center, math.equation(block: true, numbering: none, $argmin_x f_0 (x) quad "s.t." quad f_i (x) <= 0, i = 1, dots, m; quad h_i (x) = 0, i = 1, dots, p,$))

其中 $f_0, dots, f_m$ 是 CCP 函数，$h_1, dots, h_p$ 是仿射函数。相应的 Lagrangian

#align(center, math.equation(block: true, numbering: none, $L(x, lambda, nu) = f_0 (x) + sum_(i=1)^m lambda_i f_i (x) + sum_(i=1)^p nu_i h_i (x) - delta_(RR_+^m)(lambda),$))

其中 $RR_+^m$ 表示非负象限，是凸–凹鞍函数。我们定义 Karush–Kuhn–Tucker（KKT）算子为

#align(center, math.equation(block: true, numbering: none, $bb(T)(x, lambda, nu) = mat(partial_x L(x, lambda, nu); -bb(F)(x) + NN_(RR_+^m)(lambda); -bb(H)(x)) = mat(partial_x L(x, lambda, nu); partial_lambda(-L(x, lambda, nu)); partial_nu(-L(x, lambda, nu))),$))

其中

#align(center, math.equation(block: true, numbering: none, $bb(F)(x) = mat(f_1 (x); dots.v; f_m (x)), quad bb(H)(x) = mat(h_1 (x); dots.v; h_p (x)).$))

$bb(T)$ 是单调的，因为它是鞍次微分的特例。基于完全对偶的论证告诉我们：$0 in bb(T)(x^?, lambda^?, nu^?)$ 当且仅当 $x^?$ 求解原问题、$(lambda^?, nu^?)$ 求解对偶问题且强对偶成立。

=== 单调包含问题

单调包含问题是指形如

#align(center, math.equation(block: true, numbering: none, $"求" quad 0 in bb(A)x$))

的问题，其中 $x in RR^n$，$bb(A)$ 是单调的。许多有趣的问题都可以表述为单调包含问题。例如，极小化凸函数 $f$ 等价于求 $partial f$ 的零点。

== 非扩张算子与平均算子

*非扩张算子与压缩算子。* 若

#align(center, math.equation(block: true, numbering: none, $norm(bb(T)x - bb(T)y) <= norm(x - y) quad forall x, y in dom bb(T),$))

则称算子 $bb(T)$ 是非扩张的。换言之，$bb(T)$ 是 1-Lipschitz 的即非扩张。若 $bb(T)$ 是 $L$-Lipschitz 的且 $L < 1$，则称 $bb(T)$ 是压缩的。压缩映射会把一对点的像之间的距离缩小；非扩张算子则不会增大它们像之间的距离。

若 $bb(T)$ 与 $bb(S)$ 非扩张，则 $bb(T) bb(S)$ 非扩张。若 $bb(T)$ 或 $bb(S)$ 还是压缩的，则 $bb(T) bb(S)$ 是压缩的。若 $bb(T)$ 与 $bb(S)$ 非扩张，则对 $theta in [0, 1]$，凸组合 $theta bb(T) + (1 - theta) bb(S)$ 非扩张。若 $bb(T)$ 还是压缩的且 $theta in (0, 1]$，则 $theta bb(T) + (1 - theta) bb(S)$ 是压缩的。

*平均算子。* 对 $theta in (0, 1)$，若存在非扩张算子 $bb(S)$ 使得 $bb(T) = (1 - theta) bb(I) + theta bb(S)$，则称算子 $bb(T)$ 是 $theta$-平均的。若 $bb(T)$ 对某个未指定的 $theta in (0, 1)$ 是 $theta$-平均的，则称它是平均的。换言之，恒等算子 $bb(I)$ 与非扩张算子的加权平均（凸组合）就是平均算子。若算子是 $(1\/2)$-平均的，则称它是强非扩张的（firmly nonexpansive）。见图 2.1。当算子 $bb(T)$ 与 $bb(S)$ 都是平均的时，复合 $bb(T) bb(S)$ 也是平均的；我们将在 §13 中把它作为定理 27 证明。

平均性是许多分裂方法建立收敛性的核心概念。事实上，第一部分的主要收敛定理——定理 1、定理 2 与定理 3——都基于平均性这一概念。

#fig("2.1", [压缩、平均与非扩张算子类的示意。图中展示关系：压缩 $subset$ 平均 $subset$ 非扩张。这些图的精确含义将在 §13 中定义。], {
  import "figures.typ": fig-averaged-classes
  fig-averaged-classes()
})

== 不动点迭代

现在我们讨论本书的第一个元算法：不动点迭代。使用不动点迭代包括两步：首先找到一个合适的算子，使得它的不动点就是所关心的单调包含问题的解；其次证明该迭代收敛到不动点。

=== 不动点

若单值算子 $bb(T)$ 满足 $x = bb(T)x$，则称 $x$ 是 $bb(T)$ 的不动点，并记

#align(center, math.equation(block: true, numbering: none, $Fix bb(T) = {x | x = bb(T)x} = (bb(I) - bb(T))^(-1)(0)$))

为 $bb(T)$ 的不动点集合。若 $bb(T)$ 非扩张且 $dom bb(T) = RR^n$，则其不动点集合是闭凸集。当然，$Fix bb(T)$ 可能为空（例如 $RR$ 上的 $bb(T)x = x + 1$），也可能含有很多点（例如 $RR$ 上的 $bb(T)x = abs(x)$）。

我们来证明当 $bb(T) : RR^n -> RR^n$ 非扩张时 $Fix bb(T)$ 是闭凸集。$Fix bb(T)$ 是闭的，这由 $bb(T) - bb(I)$ 是连续函数推出。现在设 $x, y in Fix bb(T)$ 且 $theta in [0, 1]$。我们要证明 $z = theta x + (1 - theta)y in Fix bb(T)$。由 $bb(T)$ 的非扩张性，有

#align(center, math.equation(block: true, numbering: none, $norm(bb(T)z - x) <= norm(z - x) = (1 - theta) norm(y - x),$))

类似地有

#align(center, math.equation(block: true, numbering: none, $norm(bb(T)z - y) <= theta norm(y - x).$))

于是三角不等式

#align(center, math.equation(block: true, numbering: none, $norm(x - y) <= norm(bb(T)z - x) + norm(bb(T)z - y)$))

取等号，这意味着上述两个不等式也取等号，且 $bb(T)z$ 位于连接 $x$ 与 $y$ 的线段上。由 $norm(bb(T)z - y) = theta norm(y - x)$ 可得 $bb(T)z = theta x + (1 - theta)y = z$。因此 $z in Fix bb(T)$。

=== 不动点迭代

算法“不动点迭代”（FPI），也称为 Picard 迭代，为

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = bb(T) x^k$))

其中 $k = 0, 1, dots$，$x^0 in RR^n$ 是某个起点，$bb(T) : RR^n -> RR^n$ 是单值的。FPI 用于求 $bb(T)$ 的不动点。显然，若算法从不动点出发，它就会停留在该不动点。为了简洁，写出 FPI 时我们通常省略说明 $x^0 in RR^n$ 是某个起点以及 $k = 0, 1, dots$。

一般地，即使假定 $bb(T)$ 非扩张，FPI 也未必收敛。例如当 $bb(T)$ 是绕某条直线的旋转或关于某平面的反射时就是如此。我们给出两个保证收敛的条件，尽管它们并非唯一可能的途径。

*压缩算子。* 假设 $bb(T) : RR^n -> RR^n$ 是 Lipschitz 常数 $L < 1$ 的压缩。此时 FPI 也称为压缩映射算法。对 $x^? in Fix bb(T)$，有

#align(center, math.equation(block: true, numbering: none, $norm(x^k - x^?) <= L norm(x^(k-1) - x^?) <= dots.c <= L^k norm(x^0 - x^?).$))

这是经典 Banach 不动点定理的基础；见习题 2.14。

因此，当 $bb(T)$ 是压缩时，收敛性分析非常简单。然而在许多优化情形中，压缩的要求过高，我们需要在更弱的假设下建立收敛性的方法。

*平均算子。* 假设 $bb(T) : RR^n -> RR^n$ 是平均的。此时 FPI 也称为平均迭代或 Krasnosel'skiĭ–Mann 迭代，只要解存在，它就收敛到解。

#theorem[
  假设 $bb(T) : RR^n -> RR^n$ 是 $theta$-平均的，其中 $theta in (0, 1)$，且 $Fix bb(T) != emptyset$。则对任意起点 $x^0 in RR^n$，$x^(k+1) = bb(T)x^k$ 收敛到某一个不动点，即

  #align(center, math.equation(block: true, numbering: none, $x^k -> x^?$))

  对某个 $x^? in Fix bb(T)$ 成立。量 $dist(x^k, Fix bb(T))$、$norm(x^(k+1) - x^k)$ 以及对任意 $x^? in Fix bb(T)$ 的 $norm(x^k - x^?)$ 都随 $k$ 单调不增。最后，有

  #align(center, math.equation(block: true, numbering: none, $dist(x^k, Fix bb(T)) -> 0$))

  以及

  #align(center, math.equation(block: true, numbering: none, $norm(x^(k+1) - x^k)^2 <= theta / ((k + 1)(1 - theta)) dist^2 (x^0, Fix bb(T)).$))
]

为求不一定平均的非扩张算子 $bb(T)$ 的不动点，我们可以对平均算子 $(1 - theta) bb(I) + theta bb(T)$（$theta in (0, 1)$）执行 FPI。$bb(T)$ 与 $(1 - theta) bb(I) + theta bb(T)$ 具有相同的不动点集合，即 $Fix bb(T) = Fix ((1 - theta) bb(I) + theta bb(T))$。这保证了迭代收敛，而基本上不增加额外的计算代价。

#example[
  考虑由下式定义的 $bb(T) : RR^2 -> RR^2$

  #align(center, math.equation(block: true, numbering: none, $bb(T)x = mat(-0.5, 0; 0, 1) x = mat(3, -1; 0, 1) vec(1, 0) + mat(1, 1; 4, 0) mat(1, 0; 0, 1) x.$))

  这是一个 $(3\/4)$-平均算子，且 $Fix bb(T) = {(0, z) | z in RR}$。

  #align(center, fig-ex24())
]

我们可以看到，关于 $bb(T)$ 的 FPI 收敛到某个不动点，且极限依赖于起点 $x^0$。

#proof[
  *定理 1 的证明。* 在正式开始证明之前，我们先概括证明的核心思想。假设有非负标量序列 $V^0, V^1, dots$ 与 $S^0, S^1, dots$。（需要说明，上标表示迭代次数而非指数。）假设我们建立了不等式

  #align(center, math.equation(block: true, numbering: none, $V^(k+1) <= V^k - S^k$))

  对 $k = 0, 1, 2, dots$ 成立。这样的不等式有两个有用的推论。第一，$V^k$ 单调不增，尽管不能保证 $V^k$ 下降到 0。第二，$S^k -> 0$。为看清原因，对两边从 $0$ 到 $k$ 求和得

  #align(center, math.equation(block: true, numbering: none, $sum_(i=0)^k S^i <= V^0 - V^(k+1) <= V^0.$))

  令 $k -> infinity$ 即得

  #align(center, math.equation(block: true, numbering: none, $sum_(i=0)^infinity S^i <= V^0 < infinity,$))

  我们说序列 $S^0, S^1, dots$ 是可和的。非负可和序列收敛到 0，故 $S^k -> 0$。进一步，若能证明 $S^0, S^1, dots$ 不增，则

  #align(center, math.equation(block: true, numbering: none, $(k + 1) S^k <= sum_(i=0)^k S^i <= V^0,$))

  从而 $S^k <= 1/(k+1) V^0$。顺便指出，我们称 $V^k$ 为 Lyapunov 函数，$S^k$ 为可和项。证明 Lyapunov 函数产生一个收敛到零的可和项，这一证明技巧称为可和性论证。

  *第一步。* 注意对一切 $theta in RR$、$x, y in RR^n$，有

  #align(center, math.equation(block: true, numbering: none, $norm((1 - theta)x + theta y)^2 = (1 - theta) norm(x)^2 + theta norm(y)^2 - theta(1 - theta) norm(x - y)^2.$))

  验证这一恒等式只需展开两边。写 $bb(T) = (1 - theta) bb(I) + theta bb(S)$，其中 $bb(S)$ 非扩张。把 FPI 写成

  #align(center, math.equation(block: true, numbering: none, $x^(k+1) = bb(T) x^k = (1 - theta)x^k + theta bb(S) x^k.$))

  对任意 $x^? in Fix bb(T)$，利用上述恒等式得

  $ norm(x^(k+1) - x^?)^2 = (1 - theta) norm(x^k - x^?)^2 + theta norm(bb(S)(x^k) - x^?)^2 - theta(1 - theta) norm(bb(S)(x^k) - x^k)^2 \
    <= (1 - theta) norm(x^k - x^?)^2 + theta norm(x^k - x^?)^2 - theta(1 - theta) norm(bb(S)(x^k) - x^k)^2 \
    = underbrace(norm(x^k - x^?)^2, = V^k) - underbrace(theta(1 - theta) norm(bb(S)(x^k) - x^k)^2, = S^k), $ <eq-fpi-core>

  其中第二行使用了 $bb(S)$ 的非扩张性。

  现在来建立单调下降性。核心不等式 (2.4) 告诉我们

  #align(center, math.equation(block: true, numbering: none, $norm(x^(k+1) - x^?) <= norm(x^k - x^?)$))

  对任意 $x^? in Fix bb(T)$ 成立，即迭代点到任意不动点的距离单调不增。对两边关于 $x^? in Fix bb(T)$ 取下确界得

  #align(center, math.equation(block: true, numbering: none, $dist(x^(k+1), Fix bb(T)) <= dist(x^k, Fix bb(T)),$))

  即迭代点到不动点集合的距离单调不增。再顺便指出，若迭代点到解集的距离单调不增，则称算法是 Fejér 单调的。

  我们称 $bb(T)(x^k) - x^k = x^(k+1) - x^k$ 为不动点残差。若 $bb(T)(x^k) - x^k = 0$，则 FPI 位于不动点，迭代停止，因此可以用 $norm(bb(T)(x^k) - x^k)$ 作为 FPI 进展的度量。由于 $bb(T)$ 非扩张，有

  #align(center, math.equation(block: true, numbering: none, $norm(x^(k+1) - x^k) = norm(bb(T)x^k - bb(T)x^(k-1)) <= norm(x^k - x^(k-1)),$))

  即不动点残差的大小单调不增。

  利用 $norm(x^(k+1) - x^k)$ 的单调下降，可以得到 $norm(x^(k+1) - x^k) -> 0$ 的收敛速率。把不等式 (2.4) 从 $0$ 到 $k$ 求和得

  #align(center, math.equation(block: true, numbering: none, $norm(x^(k+1) - x^?)^2 <= norm(x^0 - x^?)^2 - (1 - theta)\/theta sum_(j=0)^k norm(bb(T)x^j - x^j)^2.$))

  整理得

  #align(center, math.equation(block: true, numbering: none, $sum_(j=0)^k norm(bb(T)x^j - x^j)^2 <= theta/(1 - theta) norm(x^0 - x^?)^2 - theta/(1 - theta) norm(x^(k+1) - x^?)^2.$))

  利用 $norm(x^(k+1) - x^k)$ 的单调下降得

  #align(center, math.equation(block: true, numbering: none, $(k + 1) norm(x^(k+1) - x^k)^2 <= sum_(j=0)^k norm(x^(j+1) - x^j)^2 <= theta/(1 - theta) norm(x^0 - x^?)^2,$))

  从而得出结论

  #align(center, math.equation(block: true, numbering: none, $norm(x^(k+1) - x^k)^2 <= theta / ((k + 1)(1 - theta)) norm(x^0 - x^?)^2.$))

  对右端关于 $x^? in Fix bb(T)$ 取下确界得

  #align(center, math.equation(block: true, numbering: none, $norm(x^(k+1) - x^k)^2 <= theta / ((k + 1)(1 - theta)) dist^2 (x^0, Fix bb(T)).$))

  *第二步。* 现在证明 $x^k -> x^?$ 对某个 $x^? in Fix bb(T)$ 成立。任取 $tilde(x)^? in Fix bb(T)$。则 (2.4) 告诉我们 $x^0, x^1, dots$ 位于紧集 ${x | norm(x - tilde(x)^?) <= norm(x^0 - tilde(x)^?)}$ 内，因此 $x^0, x^1, dots$ 有聚点 $x^?$。取子列 $x^(k_j)$ 使 $x^(k_j) -> x^?$。于是 $(bb(T) - bb(I))(x^k) -> 0$ 蕴涵 $(bb(T) - bb(I))(x^(k_j)) -> 0$。由于 $bb(T) - bb(I)$ 连续，$x^(k_j) -> x^?$ 且 $(bb(T) - bb(I))(x^(k_j)) -> 0$ 蕴涵 $(bb(T) - bb(I))(x^?) = 0$。换言之，$x^? in Fix bb(T)$。最后，对这一聚点 $x^? in Fix bb(T)$ 应用 (2.4)，得到 $norm(x^k - x^?)$ 单调下降到 0，即整个序列收敛到 $x^?$。
]

*终止准则。* 尽管为简洁起见我们在全书中避免讨论终止准则，但对于实用的迭代方法，检测某个迭代点何时足够精确地逼近解是必不可少的。我们只需指出，通常可以用对某个小的 $epsilon > 0$ 有 $norm(x^(k+1) - x^k) < epsilon$ 作为终止准则。具体情形可能有其他更好地刻画其特定目标的终止准则。

=== 方法

*梯度下降。* 考虑问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) f(x).$))

假设 $f$ 是 CCP 且可微的。则 $x$ 是解当且仅当对任意非零 $alpha in RR$ 有

#align(center, math.equation(block: true, numbering: none, $0 = nabla f(x) <==> x = (bb(I) - alpha nabla f)(x).$))

换言之，$x$ 是解当且仅当它是算子 $bb(I) - alpha nabla f$ 的不动点。此情形下的 FPI 为

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = x^k - alpha nabla f(x^k).$))

这一算法称为梯度法或梯度下降，$alpha$ 称为步长。

现在假设 $f$ 是 $L$-光滑的。由余强制性不等式，

#align(center, math.equation(block: true, numbering: none, $norm((bb(I) - (2\/L) nabla f)x - (bb(I) - (2\/L) nabla f)y)^2 = norm(x - y)^2 - 4\/L ⟨x - y, nabla f(x) - nabla f(y)⟩ - (1\/L) norm(nabla f(x) - nabla f(y))^2 <= norm(x - y)^2.$))

因此，对 $alpha in (0, 2\/L)$，$bb(I) - alpha nabla f$ 是平均的，因为

#align(center, math.equation(block: true, numbering: none, $bb(I) - alpha nabla f = (1 - theta) bb(I) + theta (bb(I) - (2\/L) nabla f),$))

其中 $theta = alpha L\/2 < 1$。于是，若解存在，则 $x^k -> x^?$ 对某个解 $x^?$ 成立，且对任意

$ alpha in (0, 2\/L) $ <eq-gd-step>

有速率

#align(center, math.equation(block: true, numbering: none, $norm(nabla f(x^k))^2 = O(1\/k).$))

若进一步假设 $f$ 强凸，则可以证明迭代是压缩的。

*前向步法。* 考虑问题

#align(center, math.equation(block: true, numbering: none, $"求" quad 0 = bb(F)(x),$))

其中 $x in RR^n$，$bb(F) : RR^n -> RR^n$。通过与梯度下降相同的论证，$x$ 是解当且仅当对任意非零 $alpha in RR$，它是 $bb(I) - alpha bb(F)$ 的不动点。此情形下的 FPI 为

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = x^k - alpha bb(F) x^k,$))

我们称之为前向步法。

若 $bb(F)$ 是 $beta$-余强制的且 $alpha in (0, 2 beta)$，则前向步法收敛。若 $bb(F)$ 强单调且 Lipschitz，则当 $alpha > 0$ 足够小时前向步迭代是压缩的。

然而，若 $bb(F)$ 仅仅是单调且 Lipschitz 的，该方法未必收敛。算子

#align(center, math.equation(block: true, numbering: none, $bb(F)(x, y) = mat(0, 1; -1, 0) vec(x, y)$))

就是一个例子，因为表示 $bb(I) - alpha bb(F)$ 的 $2 times 2$ 矩阵对任意 $alpha != 0$ 都有严格大于 1 的奇异值。（比如说，这一算子可作为在约束 $x = 0$ 下极小化 $x$ 的问题的 KKT 算子出现。）§13 的尺度相对图将为这一反例提供几何直观。

*对偶上升。* 考虑由 Lagrangian (1.5) $L(x, u) = f(x) + ⟨u, A x - b⟩$ 生成的原–对偶问题对 (1.6) 与 (1.7)：

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n, A x = b) f(x) quad "与" quad argmax_(u in RR^m) -f^*(-A^top u) - b^top u.$))

定义 $g(u) = f^*(-A^top u) + b^top u$。由 §1.3.8 的讨论，若 $f$ 是 $mu$-强凸的，则 $f^*$ 可微且 $nabla f^*$ 是 $(1\/mu)$-Lipschitz 的。由 §2.2.2 的讨论，

#align(center, math.equation(block: true, numbering: none, $nabla g(u) = -A nabla f^*(-A^top u) + b$))

是 Lipschitz 的，参数为 $sigma_max^2(A)\/mu$。

利用 (2.2)，把作用于 $g$ 的梯度法（即在 $bb(I) - alpha nabla g$ 上的 FPI）写成

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = argmin_x L(x, u^k); quad u^(k+1) = u^k + alpha (A x^(k+1) - b).$))

第一步是极小化 Lagrangian，第二步是乘子更新。该方法称为 Uzawa 方法或对偶上升。若 $f$ 是 $mu$-强凸的、完全对偶成立，且 $0 < alpha < 2 mu \/ sigma_max^2(A)$，则 $x^k -> x^?$ 且 $u^k -> u^?$。见习题 2.17。

== 预解式

算子 $bb(A)$ 的预解式定义为

#align(center, math.equation(block: true, numbering: none, $bb(J)_(bb(A)) = (bb(I) + bb(A))^(-1).$))

$bb(A)$ 的反射预解式（也称为 Cayley 算子或反射算子）定义为

#align(center, math.equation(block: true, numbering: none, $bb(R)_(bb(A)) = 2 bb(J)_(bb(A)) - bb(I).$))

我们经常使用带 $alpha > 0$ 的 $bb(J)_(alpha bb(A))$ 与 $bb(R)_(alpha bb(A))$。若 $bb(A)$ 极大单调，则 $bb(R)_(bb(A))$ 是（单值）非扩张的且 $dom bb(R)_(bb(A)) = RR^n$，而 $bb(J)_(bb(A))$ 是 $(1\/2)$-平均的且 $dom bb(J)_(bb(A)) = RR^n$。

我们来证明非扩张性。假设 $(x, u), (y, v) in bb(J)_(bb(A))$。由预解式的定义有

#align(center, math.equation(block: true, numbering: none, $x in u + bb(A)u, quad y in v + bb(A)v.$))

由 $bb(A)$ 的单调性，

#align(center, math.equation(block: true, numbering: none, $⟨(x - u) - (y - v), u - v⟩ >= 0,$))

且

#align(center, math.equation(block: true, numbering: none, $norm((2u - x) - (2v - y))^2 = norm(x - y)^2 - 4 ⟨(x - u) - (y - v), u - v⟩ <= norm(x - y)^2.$))

这证明了 $bb(R)_(bb(A))$ 非扩张，因而单值；并且 $bb(J)_(bb(A)) = (1\/2) bb(I) + (1\/2) bb(R)_(bb(A))$ 是 $(1\/2)$-平均的。

Minty 满射性定理指出：当 $bb(A)$ 极大单调时 $dom bb(J)_(bb(A)) = RR^n$。这一结果在一维中容易直观看出，但在高维中并非平凡。我们将在 §10 中证明它。

*极大单调算子的零点集。* 利用预解式，我们可以很快证明当 $bb(A)$ 极大单调时 $Zer bb(A)$ 是闭凸集。因为

#align(center, math.equation(block: true, numbering: none, $0 in bb(A)x <==> x in x + bb(A)x <==> bb(J)_(bb(A)) x = x,$))

所以 $Zer bb(A) = Fix bb(J)_(bb(A))$。由于 $bb(J)_(bb(A))$ 非扩张，$Fix bb(J)_(bb(A))$ 是闭凸集。注意这一证明通过条件 $dom bb(J)_(bb(A)) = RR^n$ 依赖于极大性。

#example[
  当 $bb(A)$ 是由对称矩阵表示的单调线性算子时，$bb(J)_(bb(A))$ 与 $bb(R)_(bb(A))$ 为何非扩张就更容易看出。此时 $bb(A)$ 的特征值位于 $[0, infinity)$，$bb(J)_(bb(A)) = (bb(I) + bb(A))^(-1)$ 的特征值位于 $(0, 1]$。反射预解式

  #align(center, math.equation(block: true, numbering: none, $bb(R)_(bb(A)) = 2 bb(J)_(bb(A)) - bb(I) = (bb(I) - bb(A))(bb(I) + bb(A))^(-1) = (bb(I) + bb(A))^(-1)(bb(I) - bb(A)),$))

  也称为 $bb(A)$ 的 Cayley 变换，其特征值位于 $(-1, 1]$。
]

#example[
  设 $z in CC$ 是复数。我们可以把 $z$ 等同于从 $CC$ 到 $CC$ 的乘法线性算子，即把 $z$ 看作将任意 $x in CC$ 映射为 $x |-> z x$ 的算子。对任意 $x, y in CC$，赋予复数集合内积 $⟨x, y⟩ = op("Re")(x overline(y))$，其中 $overline(y)$ 是 $y$ 的复共轭。则 $z in CC$ 是单调算子当且仅当 $op("Re") z >= 0$。

  #align(center, fig-ex26())
]

因此，单调的 $z$ 是右半平面上的复数，其预解式 $(1 + z)^(-1)$ 是圆心为 $1\/2$、半径为 $1\/2$ 的圆盘内（除原点外）的复数。

=== 例子

*次微分。* 当 $f$ 是 CCP 函数且 $alpha > 0$ 时，有

#align(center, math.equation(block: true, numbering: none, $bb(J)_(alpha partial f) = Prox_(alpha f).$))

这来自

#align(center, math.equation(block: true, numbering: none, $z = (I + alpha partial f)^(-1)(x) <==> z + alpha partial f(z) ∋ x <==> 0 in partial_z (alpha f(z) + 1/2 norm(z - x)^2) <==> z = argmin_z (alpha f(z) + 1/2 norm(z - x)^2) <==> z = Prox_(alpha f)(x).$))

*共轭的次微分。* 设 $g(u) = f^*(A^top u)$，并假设 $f$ 是 CCP 函数且 $ri dom f^* inter R(A^top) != emptyset$。则

$ v = Prox_(alpha g)(u) <==> cases(x in argmin_x (f(x) - ⟨u, A x⟩ + alpha/2 norm(A x)^2), v = u - alpha A x.) $ <eq-prox-conj>

这来自

#align(center, math.equation(block: true, numbering: none, $v = (I + alpha partial g)^(-1)(u) <==> v + alpha A partial f^*(A^top v) ∋ u <==> v + alpha A x = u, x in partial f^*(A^top v) <==> v = u - alpha A x, partial f(x) ∋ A^top v <==> v = u - alpha A x, partial f(x) ∋ A^top (u - alpha A x) <==> v = u - alpha A x, x in argmin_x {f(x) - ⟨u, A x⟩ + alpha/2 norm(A x)^2}.$))

*投影。* 设 $C subset RR^n$ 是非空闭凸集。回忆 §1 中 $delta_C$ 是 $C$ 的指示函数，$NN_C$ 是 $C$ 的法锥算子，$Pi_C$ 是到 $C$ 的投影。它们满足如下性质：对任意 $alpha > 0$，$delta_C = alpha delta_C$ 且 $NN_C = alpha NN_C$；$partial delta_C = NN_C$；以及 $bb(J)_(NN_C) = Prox_(delta_C) = Pi_C$。

*线性约束问题的 KKT 算子。* 考虑 Lagrangian

#align(center, math.equation(block: true, numbering: none, $L(x, u) = f(x) + ⟨u, A x - b⟩,$))

它生成原问题 $argmin_(x in RR^n) f(x)$，s.t. $A x = b$。我们可以用下式计算其预解式：

$ bb(J)_(alpha partial L)(x, u) = (y, v) <==> cases(y = argmin_z (L_alpha (z, u) + 1/(2 alpha) norm(z - x)^2), v = u + alpha (A y - b),) $ <eq-resolvent-kkt>

其中 $L_alpha = f(x) + ⟨u, A x - b⟩ + alpha/2 norm(A x - b)^2$ 是 (1.11) 的增广 Lagrangian。

我们来证明这一点。对任意 $alpha > 0$，有

#align(center, math.equation(block: true, numbering: none, $bb(J)_(alpha partial L)(x, u) = (y, v) <==> vec(x, u) in vec(y, v) + alpha vec(partial f(y) + A^top v, b - A y) <==> vec(x, u) in alpha vec(partial f(y), b) + mat(I, alpha A^top; -alpha A, I) vec(y, v).$))

左乘可逆矩阵 $mat(I, -alpha A^top; 0, I)$ 得

#align(center, math.equation(block: true, numbering: none, $<==> mat(x - alpha A^top u, u) in alpha mat(partial f(y) - alpha A^top b, b) + mat(I + alpha^2 A^top A, 0; -alpha A, I) vec(y, v).$))

我们称这一技巧为高斯消元技巧，并在 §3.4 中更详细地讨论。现在包含不等式的第一行不依赖于 $v$，所以可以先计算 $y$ 再计算 $v$。整理得到

#align(center, math.equation(block: true, numbering: none, $0 in partial f(y) + A^top u + alpha A^top (A y - b) + (1\/alpha)(y - x), quad v = u + alpha (A y - b),$))

从而有公式

#align(center, math.equation(block: true, numbering: none, $y = argmin_z (f(z) + ⟨u, A z - b⟩ + alpha/2 norm(A z - b)^2 + 1/(2 alpha) norm(z - x)^2), quad v = u + alpha (A y - b).$))

=== 基本恒等式

*预解式恒等式。* 若 $bb(A)$ 极大单调、$alpha > 0$，且 $bb(B)(x) = bb(A)(x) + t$，则

$ bb(J)_(alpha bb(B))(u) = bb(J)_(alpha bb(A))(u - alpha t). $ <eq-res-t>

这来自

#align(center, math.equation(block: true, numbering: none, $bb(J)_(alpha bb(B)) u = v <==> u in v + alpha bb(B)v <==> u - alpha t in v + alpha bb(A)v <==> v = bb(J)_(alpha bb(A))(u - alpha t).$))

用类似的计算，可以证明若 $bb(A)$ 极大单调、$alpha > 0$，且 $bb(B)(x) = bb(A)(x - t)$，则

$ bb(J)_(alpha bb(B))(u) = bb(J)_(alpha bb(A))(u - t) + t, $ <eq-res-shift>

且若 $bb(A)$ 极大单调、$alpha > 0$，且 $bb(B)(x) = -bb(A)(t - x)$，则

$ bb(J)_(alpha bb(B))(u) = t - bb(J)_(alpha bb(A))(t - u). $ <eq-res-neg>

逆预解式恒等式指出：对极大单调的 $bb(A)$ 与 $alpha > 0$，

$ bb(J)_(alpha^(-1) bb(A))(x) + alpha^(-1) bb(J)_(alpha bb(A)^(-1))(alpha x) = x. $ <eq-inv-res>

这来自

#align(center, math.equation(block: true, numbering: none, $x - bb(J)_(alpha^(-1) bb(A)) x = y <==> x in x - y + alpha^(-1) bb(A)(x - y) <==> alpha y in bb(A)(x - y) <==> bb(A)^(-1)(alpha y) ∋ x - y <==> (bb(I) + alpha bb(A)^(-1))(alpha y) ∋ alpha x <==> y = (1\/alpha) bb(J)_(alpha bb(A)^(-1))(alpha x).$))

当 $alpha = 1$ 时，得到更优雅的公式

#align(center, math.equation(block: true, numbering: none, $bb(J)_(bb(A)) + bb(J)_(bb(A)^(-1)) = bb(I).$))

其特例 Moreau 恒等式指出：对任意 CCP 函数 $f$，

#align(center, math.equation(block: true, numbering: none, $Prox_f + Prox_(f^*) = bb(I),$))

或更一般地，

$ Prox_(alpha^(-1) f)(x) + alpha^(-1) Prox_(alpha f^*)(alpha x) = x. $ <eq-moreau>

Moreau 恒等式的一个重要实用推论是：$Prox_(alpha f)$ 与 $Prox_(alpha f^*)$ 所需的计算代价基本相同。换言之，若你能计算 $Prox_(alpha f)$，你就能计算 $Prox_(alpha f^*)$，反之亦然。

*反射预解式恒等式。* 若 $bb(A)$ 极大单调且单值，$alpha > 0$，则有

#align(center, math.equation(block: true, numbering: none, $bb(R)_(alpha bb(A)) = (bb(I) - alpha bb(A))(bb(I) + alpha bb(A))^(-1).$))

这来自

#align(center, math.equation(block: true, numbering: none, $bb(R)_(alpha bb(A)) = 2(bb(I) + alpha bb(A))^(-1) - bb(I) = 2(bb(I) + alpha bb(A))^(-1) - (bb(I) + alpha bb(A))(bb(I) + alpha bb(A))^(-1) = (bb(I) - alpha bb(A))(bb(I) + alpha bb(A))^(-1),$))

其中第二行使用了习题 2.1 的结果。

若 $bb(A)$ 极大单调（但不一定单值）且 $alpha > 0$，则

$ bb(R)_(alpha bb(A))(bb(I) + alpha bb(A)) = bb(I) - alpha bb(A). $ <eq-ref-res>

我们来证明这一点。由于 $(bb(I) + alpha bb(A))^(-1)$ 单值，对任意 $x in dom bb(A)$ 有

#align(center, math.equation(block: true, numbering: none, $bb(R)_(alpha bb(A))(bb(I) + alpha bb(A))(x) = 2(bb(I) + alpha bb(A))^(-1)(bb(I) + alpha bb(A))(x) - (bb(I) + alpha bb(A))(x) = 2 bb(I)(x) - (bb(I) + alpha bb(A))(x) = (bb(I) - alpha bb(A))(x),$))

其中第二行使用了习题 2.1 的结果。对任意 $x in.not dom bb(A)$，两边都是空集。

#include "ch02b.typ"
