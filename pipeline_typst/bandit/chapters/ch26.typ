#import "../style.typ": *
#chapter(26)[凸分析基础]

#heading(level: 2)[凸集与函数]

我们的凸分析覆盖当然非常简短。我们仅引入必需的内容，并将读者引向标准教材中的证明。

若对任意 $x, y ∈ A$，都有 $α x + (1 − α)y ∈ A$ 对所有 $α ∈ (0, 1)$ 成立，则集合 $A ⊆ RR^d$ 称为凸集。A 称为凸集，若对任意 $x, y ∈ A$，都有 $α x + (1 − α)y ∈ A$ 对所有 $α ∈ (0, 1)$ 成立。给定一组点 $x_1, x_2, ..., x_n ∈ RR^d$ 的凸包（convex hull）是包含这些点的最小凸集，它同样满足

#eqn("(26.1)", $ c o(x_1, x_2, ..., x_n) = \{x ∈ RR^d : x = sum_(i=1)^n p_i x_i "存在" p ∈ cal(P)^(n−1)\} $)

为任意集合 $A ⊆ RR^d$ 定义凸包 $c o(A)$，它依然是包含 $A$ 的最小凸集（见图 26.1 的 (c) 部分）。在本节其余部分，我们令 $A ⊆ RR^d$ 为凸集。记 $overline(RR) = RR ∪ \{−∞, ∞\}$ 为扩展实数系统，并按自然方式定义涉及无穷的运算（见 注记）。

#defn("26.1")[一个定义在 $RR^d$ 上取扩展实数值的函数 $f : RR^d → overline(RR)$ 称为凸函数，若其上图 $E_f = \{(x, y) ∈ RR^d × RR : y ≥ f(x)\} ⊆ RR^(d+1)$ 是凸集。]

#remark[术语 ‘epi’ 出自希腊语，意为“在上”或“在之上”：函数的上图是位于函数图像最上方的点集。]

一个在 $RR^d$ 上取扩展实数值的函数的定义域为 $dom(f) = \{x ∈ RR^d : f(x) < ∞\}$。对于 $S ⊆ RR^d$，函数 $f : S → overline(RR)$ 被视为函数 $overline(f) : RR^d → overline(RR)$，它与 $f$ 在 $S$ 上一致，并在 $S$ 外取值 $∞$。因此，若 $f : S → RR$，则 $dom(f) = S$。凸函数称为真（proper）函数，若其值域不包含 $−∞$ 且其定义域非空。

#remark[在本章其余部分，我们将写 ‘let $f$ be a convex’（设 $f$ 为凸函数），意为 $f : RR^d → overline(RR)$ 是真凸函数。]

#fig("26.1", [(a) 是凸集。(b) 是非凸集。(c) 是非凸集的凸包。(d) 是凸函数。(e) 非凸，但所有局部极小点都是全局的。(f) 不凸。], [#figph("26.1")])

#remark[允许凸函数取 $−∞$ 值是一种方便的标准约定，因为某些对真凸函数的运算会产生不真的函数（例如 infimal convolution）。不过，这些技术细节在本书中绝不会困扰我们。]

由定义可知，对凸函数 $f$，我们有

#eqn("(26.2)", $ f(α x + (1 − α)y) ≤ α f(x) + (1 − α)f(y) $)

对所有 $α ∈ (0, 1)$ 及 $x, y ∈ dom(f)$ 成立。事实上，该不等式对所有 $x, y ∈ RR^d$ 成立。

有些作者使用式 (26.2) 作为凸函数的定义，并另行规定定义域是凸的：若 $A ⊆ RR^d$ 是凸集，则 $f : A → RR$ 称为凸函数，若它满足式 (26.2)，其中约定 $x ∉ A$ 时 $f(x) = ∞$。

读者被邀请证明所有凸函数在定义域内部上连续（习⁠题 26.1）。

若式 (26.2) 中的不等式总是严格成立，则函数称为严格凸（strictly convex）。函数 $f$ 的 Fenchel 对偶为 $f^*(u) = sup_x (⟨x, u⟩ − f(x))$，因为凸函数的最大值仍是凸函数，故它是凸的。Fenchel 对偶具有许多良好的性质。对我们而言最重要的是：对足够好的函数而言，$∇f^*$ 是 $∇f$ 的逆（定理 26.6）。另一个有用的性质是：当 $f$ 是真凸函数且其上图为闭集时，$f = f^(**)$，其中 $f^(**)$ 表示 $f$ 的双重对偶：$f^(**) = (f^*)^*$。Fenchel 对偶也被称为凸共轭（convex conjugate）。

#heading(level: 2)[Jensen 不等式]

共轭。若 $f : R^d → overline(R)$ 在其定义域内部二阶可微，则 $f$ 的凸性等价于对所有 $x ∈ op("int")(dom(f))$，其 Hessian 具有非负特征值。优化领域对凸函数着迷，因为所有局部最小值都是全局的（见 图 26.1）。这意味着最小化凸函数通常可以（高效地）通过梯度下降的某种变体来实现。若 $-f$ 为凸函数，则函数 $f : R^d → overline(R)$ 为凹函数。

#thm("26.2")[设 $f : R^d → overline(R)$ 为可测凸函数，且 $X$ 为某概率空间上的 $R^d$ 值随机元，满足 $E[X]$ 存在，且几乎处处 $X ∈ dom(f)$。则 $E[f(X)] ≥ f(E[X])$。]

若允许 Lebesgue 积分取到 $∞$，则“$X$ 几乎处处为 $f$ 的定义域元素”这一条件可以去掉，且结论仍然成立。事实上，在这种情形下，我们会立即得到 $E[f(X)] = ∞$，从而 Jensen 不等式平凡地成立。

(26.1) 中的基本不等式只是 Jensen 不等式的一个平凡特例。Jensen 不等式如此核心于凸性，以至于它实际上可被用作定义（函数凸当且仅当其满足 Jensen 不等式）。在 定义 26.1 下以完全一般性证明 Jensen 不等式留给读者（习⁠题 26.2）。然而，我们不能抗拒在这里包含一个简单的“图解证明”，它适用于 $X$ 支撑于 $x_1, ..., x_n$ 且 $P(X = x_k) = p_k$ 的简单情形。于是，令 $overline(x) = sum_(k=1)^n p_k x_k$，可以看到点 $(overline(x), sum_(k=1)^n p_k f(x_k))$ 位于 $\{(x_k, f(x_k))_k\}$ 的凸包中，该凸包是 epigraph $E_f ⊆ R^(d+1)$ 的一个凸子集。结果成立，因为 $(overline(x), f(overline(x)))$ 位于 $E_f$ 的边界上，如图 26.1 所示。若“convex”被替换为“concave”，Jensen 不等式的方向将反转。

#heading(level: 2)[Bregman 散度]

设 $f : R^d → R$ 为凸函数，且 $x, y ∈ R^d$，$y ∈ dom(f)$。由 $f$ 在 $y$ 处诱导的 Bregman 散度定义为：
#ceq($D_f(x, y) = f(x) - f(y) - nabla_(x-y) f(y)$)
其中 $nabla_v f(y) = lim_(h → 0^+) (f(y + h v) - f(y))/h ∈ R ∪ \{-∞, ∞\}$ 是 $f$ 在 $y$ 处沿 $v$ 方向的方向导数。方向导数总是良定义

#fig("26.2", [布雷格曼散度 $D_f(x, y)$ 是 $f(x)$ 与 $f$ 在 $y$ 处泰勒级数近似之间的差。当 $f$ 是凸函数时，线性近似是函数的下界，因此布雷格曼散度为正。], [#figph("26.2")])

对于凸函数，但可以取正/负无穷。当 $f$ 在 $y$ 处可微时，$nabla_v f(y) = ⟨v, nabla f(y)⟩$，因此 $D_f(x, y) = f(x) - f(y) - ⟨x - y, nabla f(y)⟩$，这是更常见的定义。几何直观见图 26.2。记 $dom(nabla f)$ 为 $f$ 的定义域中 $f$ 可微的点组成的集合。

#thm("26.3")[
以下成立：
(a) 对任意 $y in dom(f)$，$D_f(x, y) >= 0$。
(b) 对任意 $x in dom(f)$，$D_f(x, x) = 0$。
(c) 对任意 $y in dom(nabla f)$，作为 $x$ 的函数时 $D_f(x, y)$ 是凸的。
]

当 $f$ 在 $y$ 处不可微时，部分 (c) 一般不成立，如习⁠题 26.14 所示。布雷格曼散度的平方根与度量共享许多性质，对于某些 $f$ 的选择，它实际上就是度量。然而，一般来说，它既不对称也不满足三角不等式。

#exmp("26.4")[
令 $f(x) = 1/2 norm(x, 2)^2$。则 $nabla f(x) = x$，且
#ceq($D_f(x, y) = 1/2 norm(x, 2)^2 - 1/2 norm(y, 2)^2 - ⟨x - y, y⟩ = 1/2 norm(x - y, 2)^2$)
]

#exmp("26.5")[
令 $A = [0, infinity)^d$，$dom(f) = A$，且对 $x in A$，$f(x) = sum_(i=1)^d (x_i log(x_i) - x_i)$，其中 $0 log(0) = 0$。则对 $y in (0, infinity)^d$，$nabla f(y) = log(y)$，且
#eqn("(26.3)", $ D_f(x, y) &= sum_(i=1)^d (x_i log(x_i) - x_i) - sum_(i=1)^d (y_i log y_i - y_i) \
  &quad - sum_(i=1)^d log(y_i)(x_i - y_i) \
  &= sum_(i=1)^d (x_i log(x_i/y_i) + (y_i - x_i)) $)
]

注意，如果 $x, y in Delta^(d-1)$ 位于单位单纯形中，则 $D_f(x, y)$ 是概率向量 $x$ 与 $y$ 之间的相对熵。该函数 $f$ 称为未归一化负熵（unnormalised negentropy），它将在许多章节中

当 $y_n <= 0 0$ 时，若存在下标 $i$ 使得 $y_i = 0$ 且 $x_i > 0$，则 Bregman 散度为无穷大。否则，
$D_f (x, y) = sum_(i: x_i > 0) x_i log(x_i / y_i) + sum_(i=1)^d (y_i - x_i)$。

#heading(level: 2)[勒让德函数]

在本节中，我们将使用各种拓扑概念，如内部、闭集和边界。这些术语的定义见注记（注记）。设 $f$ 为凸函数，$A = dom(f)$ 且 $C = integral(A)$。则称 $f$ 为 Legendre 函数，若

(a) $C$ 非空；
(b) $f$ 在 $C$ 上可微且严格凸；且
(c) 对于任意序列 $(x_n)_n$，其中 $x_n in C$ 对所有 $n$ 成立，且 $lim_(n -> infinity) x_n = x$ 且某 $x in partial C$，有 $lim_(n -> infinity) ||nabla f (x_n)||_2 = infinity$。

#fig("26.3", [$f (x) = - sqrt(-x)$：典型的 Legendre 函数], [#figph("26.3")])

其直觉是：集合 $\{(x, f (x)) : x in dom(f)\}$ 是一个形如“盘子”的图形，其边缘朝向定义域边界时逐渐变得更陡。Legendre 函数具有一些非常方便的性质：

#thm("26.6")[设 $f : R^d -> overline(RR)$ 为 Legendre 函数。则，
(a) $nabla f$ 是从 $op("int")(dom(f))$ 到 $integral(dom(f^*))$ 的双射，其逆为 $(nabla f)^(-1) = nabla f^*$；
(b) 对所有 $x, y in op("int")(dom(f))$，$D_f (x, y) = D_(f^*) (nabla f (y), nabla f (x))$；且
(c) Fenchel 共轭 $f^*$ 是 Legendre 函数。]

下一个结果通过表明沿从内部某点出发、通往边界的任意直线路径的方向导数会爆炸，从而形式化了这种“盘子”直觉。证明以下结果请用习⁠题 26.6。

#prop("26.7")[设 $f$ 为 Legendre 函数，$x$ 位于 $f$ 定义域的内部，$y$ 位于该内部的边界，则 $y - x$ 与 $nabla f((1 - alpha)x + alpha y)$ 的内积在 $alpha -> 1$ 时趋于零。]

#cor("26.8")[若 $f$ 为 Legendre 函数且 $x^* in argmin_(x in dom(f)) f (x)$，则 $x^* in op("int")(dom(f))$。]

#exmp("26.9")[设 $f$ 为由 $f (x) = 1/2 ||x||_2^2$ 给出的 Legendre 函数，其定义域为 $dom(f) = R^d$。则 $f^* (x) = f (x)$，且 $nabla f$ 与 $nabla f^*$ 均为恒等函数。]

#heading(level: 2)[勒让德函数（Legendre functions）]

#exmp("26.10")[设 $f (x) = -2 sum_(i=1)^d sqrt(x_i)$，当 $x_i >= 0$ 对所有 $i$ 成立，否则取 $+infinity$；其 $dom(f) = [0, +infinity)^d$，$op("int")(dom(f)) = (0, +infinity)^d$。梯度为 $nabla f (x) = -1/sqrt(x)$，其模在任何趋近 $partial op("int")(dom(f)) = \{x in [0, +infinity)^d : x_i = 0 "for some" i in [d]\}$ 的序列 $(x_n)$ 上爆炸。这里，$sqrt(x)$ 表示向量 $(sqrt(x_i))_i$。在下文中，我们将经常使用将一元函数逐分量推广到向量的约定。注意当 $||x|| -> +infinity$ 时 $||nabla f (x)|| -> 0$：“$+infinity$”不是 $dom(f)$ 的边界的一部分。严格凸性也显然，因此 $f$ 是勒让德函数。在习⁠题 26.8 中，我们请你计算关于 $f$ 与 $f^*$ 的布雷格曼散度，并验证定理 26.6 的结论。]

#exmp("26.11")[设 $f (x) = sum_(i=1)^d x_i log(x_i) - x_i$，这是未归一化的负熵，我们在例 26.5 中曾遇到过。与前一个例子类似，$dom(f) = [0, +infinity)^d$，$op("int")(dom(f)) = (0, +infinity)^d$，且 $partial op("int")(dom(f)) = \{x in [0, +infinity)^d : x_i = 0 "for some" i in [d]\}$。梯度为 $nabla f (x) = log(x)$，因此当 $x -> partial op("int")(dom(f))$ 时 $||nabla f (x)|| -> +infinity$。严格凸性同样成立，故 $f$ 为勒让德函数。你已经遇到过布雷格曼散度 $D_f (x, y)$，当 $x, y$ 属于单纯形时它恰好等于相对熵。习⁠题 26.9 要求你计算 $f$ 的对偶（能否猜出这个函数是什么？）以及由 $f^*$ 诱导的布雷格曼散度，并验证定理 26.6。]

布雷格曼散度的泰勒级数通常是一个有用的近似。令 $g(y) = D_f (x, y)$；当 $y = x$ 时，$nabla g(y) = 0$ 且 $nabla^2 g(y) = nabla^2 f (x)$。二阶泰勒展开表明，
#ceq($ D_f (x, y) = g(y) ≈ g(x) + <y - x, nabla g(x)> + 1/2 ||y - x||^2_(nabla^2 f (x)) = 1/2 ||y - x||^2_(nabla^2 f (x)) $)
这种近似在 $x$ 与 $y$ 相距很远时可能非常差。即使 $x$ 与 $y$ 很接近，低阶项偶尔也会出问题，但该近似仍然有助于启发直觉。下一个定理——它基于泰勒定理与可测选择——给出了一个精确结果（习⁠题 26.15）。

#thm("26.12")[若 $f$ 为凸函数，且在 $A = op("int")(dom(f))$ 中二阶可微，$x, y in A$，则存在 $alpha in [0, 1]$ 及 $z = alpha x + (1 - alpha) y$，使得
#eqn("(26.4)", $ D_f (x, y) = 1/2 (x - y)^T nabla^2 f (z) (x - y) $)
若进一步假设 $nabla^2 f$ 在 $op("int")(dom(f))$ 上连续，则存在可测函数 $g : op("int")(dom(f)) times op("int")(dom(f)) -> op("int")(dom(f))$，使得对所有 $x, y in op("int")(dom(f))$，
#ceq($ D_f (x, y) = 1/2 (x - y)^T nabla^2 f (g(x, y)) (x - y) $)
当 $nabla^2 f (z)$ 为正定时，式 (26.4) 的右端为 $D_f (x, y) = 1/2 ||x - y||^2_(nabla^2 f (z))$。]

定理 26.13. 设 $eta > 0$，且 $f$ 为勒让德函数且二阶可微，满足

在 $A = op("int")(dom(f))$ 中具有正定 Hessian。于是，对所有 $x, y ∈ A$，存在 $z ∈ [x, y] = \{(1 − α)x + α y : α ∈ [0, 1]\}$，使得
#ceq($⟨x − y, u⟩ − D_f (x, y)/η ≤ (η/2) ||u||²_((∇² f (z))^(−1))$)
尽管布雷格曼散度（Bregman divergence）不对称，右端关于 $x$ 与 $y$ 在布雷格曼散度中的顺序不变，唯一的区别是 $z$ 可能不同。

#proof[
取 $z ∈ [x, y]$ 使得 $D_f (x, y) = 1/2 ||x − y||²_(∇² f (z))$，这存在性由定理 26.12 保证。依假设，$H = ∇² f (z)$ 可逆。应用柯西-施瓦茨不等式（Cauchy–Schwarz），
#ceq($⟨x − y, u⟩ ≤ ||x − y||_H ||u||_(H^(−1)) = ||u||_(H^(−1)) sqrt(2 D_f (x, y))$)
因此，
#ceq($⟨x − y, u⟩ − D_f (x, y)/η ≤ ||u||_(H^(−1)) sqrt(2 D_f (x, y)) − D_f (x, y)/η ≤ (η/2) ||u||²_(H^(−1))$)
其中最后一步由对任何 $b > 0$ 与 $a ∈ R$ 都成立、且对 $x ∈ R$ 有 $max_x a x − b x² = a²/(4b)$ 所致。
]

#heading(level: 2)[优化]

一阶最优性条件表明，如果 $x ∈ R^d$ 是可微函数 $f : R^d → R$ 的极小点，则 $∇f (x) = 0$。我们喜欢凸函数之一的原因在于：当 $f$ 凸时，一阶最优性条件既是必要的也是充分的。特别地，如果对某个 $x ∈ R^d$ 有 $∇f (x) = 0$，那么 $x$ 是 $f$ 的极小点。一阶最优性条件还可以推广到约束极小点：如果 $f : R^d → R$ 是凸且可微的，且 $A ⊆ R^d$ 是非空凸集，则
#eqn("(26.5)", $ x^* ∈ op("argmin")_(x ∈ A) f (x) ⇔ ∀x ∈ A : ⟨x − x^*, ∇f (x^*)⟩ ≥ 0 $)
右端条件的必要性可由几何推理轻松理解。如果 $∇f (x^*) = 0$，则该条件平凡成立。如果 $∇f (x^*) ≠ 0$，则以 $∇f (x^*)$ 为法向并穿过 $x^*$ 的超平面 $H x^*$ 必须是 $A$ 在 $x^*$ 处的支撑超平面，且 $−∇f (x^*)$ 为 $A$ 在 $x^*$ 处的外法向，否则 $x^*$ 可以在保持位于 $A$ 内的同时稍微移动并改善 $f$ 的值。由于 $A$ 是凸的，它因此完全位于 $∇f (x^*)$ 所指向一侧的 $H x^*$ 的一侧。这显然等价于式 (26.5)。条件的充分性也由这一几何视角得来，读者可从图中验证。

#fig("26.4", [一阶最优性条件的示意图。位于顶部的点不是极小点，因为法向为梯度的超平面不支撑该凸集；位于右侧的点是极小点。], [#figph("26.4")])

上述陈述即使在 f 处处不可微时也以小幅修改后继续成立。特别地，在此情况下，等价关系（26.5）对任意 x\* ∈ dom(∇f) 成立，但需将等价式右侧的 A 替换为 A ∩ dom(f)：

#prop("26.14")[设 $f : RR^d -> overline(RR)$ 为凸函数，$A subset.eq RR^d$ 为非空凸集。则对任意 $x^* in op("dom")(nabla f)$，有

#eqn("(26.6)", $x* ∈ op("argmin")_(x ∈ A) f(x) ⇐⇒ ∀ x ∈ A ∩ dom(f) : ⟨x - x*, ∇f(x*)⟩ ≥ 0 $)

进一步，若 $f$ 是 Legendre 函数，则 $x^* in op("argmin")_(x in A) f(x)$ 蕴含 $x^* in op("dom")(nabla f)$，从而（26.6）也成立。]

关于 Legendre 目标函数 $f$ 的部分，是由以下事实推出的：由推论 26.8，$x^* in op("int")(op("dom")(f))$，结合定理 26.6(a)，$op("int")(op("dom")(f)) = op("dom")(nabla f)$。

#heading(level: 2)[投影]

若 $A subset.eq RR^d$ 且 $x in RR^d$，则 $x$ 在 $A$ 上的欧几里得投影为 $Pi_A (x) = op("argmin")_(y in A) norm(x - y)_2^2$。也可以关于由凸函数 $f$ 诱导的 Bregman 散度进行投影。定义 $Pi_(A, f)$ 为

#ceq($Π_(A, f)(x) = op("argmin")_(y ∈ A) D_f(y, x)$)

投影的一个重要性质是：在凸集 A 上最小化 Legendre 函数 f 通常等价于先在 f 的定义域上找到无约束最小值，然后将该点投影到 A 上。

#thm("26.15")[设 $f : RR^d -> overline(RR)$ 为 Legendre 函数，$A subset.eq RR^d$ 为非空、闭、凸集，且 $A inter op("dom")(f)$ 非空，并假设 $tilde(y) = op("argmin")_(z in RR^d) f(z)$ 存在。则下列结论成立：

(a) $y = op("argmin")_(z in A) f(z)$ 存在且唯一；
(b) $y = op("argmin")_(z in A) D_f (z, tilde(y))$。]

假设 $tilde(y)$ 存在是必要的。例如 $f(x) = -sqrt(x)$（$x >= 0$）且 $f(x) = infinity$（$x < 0$）是一个 Legendre 函数，定义域为 $op("dom")(f) = [0, infinity)$，但 $f$ 在其定义域上没有最小值。

#heading(level: 2)[注记]

#noteitem("1", [在扩展实数线上的“无穷算术”如下所示：

#ceq($α + ∞ = ∞ quad "for" α ∈ (−∞, ∞])$)
#ceq($α − ∞ = −∞ quad "for" α ∈ [−∞, ∞)$)
#ceq($α  dot  ∞ = ∞ "且" α  dot  (−∞) = −∞ quad "for" α > 0$)
#ceq($α  dot  ∞ = −∞ "且" α  dot  (−∞) = ∞ quad "for" α < 0$)
#ceq($0  dot  ∞ = 0  dot  (−∞) = 0$)

与 α/0 类似，∞ − ∞ 的值是未定义的。我们还有 α ≤ ∞ 对所有 α 成立，以及 α ≥ −∞ 对所有 α 成立。])

#noteitem("2", [关于本章所用的拓扑概念，有许多种定义方式。最优雅的方式也是最抽象的，但在此没有空间作此讨论。因此我们给出特定于 $RR^d$ 及其子集的经典定义。设 $A$ 为 $RR^d$ 的子集。若存在 $epsilon > 0$，使得 $B_epsilon (x) = {y : norm(x - y)_2 <= epsilon} subset.eq A$，则称点 $x in A$ 为内点。$A$ 的内部为 $op("int")(A) = {x in A : x "是内点"}$。若 $op("int")(A) = A$，则称集合 $A$ 为开集；若其补集 $A^c = RR^d \ A$ 是开集，则称 $A$ 为闭集。$A$ 的边界记为 $partial A$，是满足如下性质的点 $x in RR^d$ 的集合：对所有 $epsilon > 0$，集合 $B_epsilon (x)$ 都包含 $A$ 与 $A^c$ 中的点。注意，边界上的点不一定属于 $A$。一些例子：$partial [0, infinity) = {0} = partial (0, infinity)$，且 $partial RR^n = emptyset$。])


#heading(level: 2)[文献注记]

这些注记的主要来源是 Rockafellar [2015] 的优秀著作。基本定义在第 I 部分。Fenchel 对偶在第 III 部分被分析，Legendre 函数则在第 V 部分。凸优化是一个庞大的主题。标准教材是 Boyd 和 Vandenberghe [2004]。

#heading(level: 2)[习⁠题]

#exer("26.1", [设 $f : RR^d -> RR$ 为凸函数。证明 $f$ 在 $op("int")(op("dom")(f))$ 上连续。])

#exer("26.2", [证明 Jensen 不等式（定理 26.2）。精确地说，设 X ∈ R#super[d] 为一])

任意随机变量，其 $E[X]$ 存在，以及一个可测凸函数 $f : R^d → overline(R)$。证明 $E[f(X)] ≥ f(E[X])$。

*提示：* 令 $x_0 = E[X] ∈ R^d$，并定义一个线性函数 $g : R^d → R$，使得 $g(x_0) = f(x_0)$ 且对所有 $x ∈ R^d$ 都有 $g(x) ≤ f(x)$。为保证 $g$ 的存在性，你可以使用支撑超平面定理，该定理指出：若 $S ⊆ R^m$ 是凸集且 $s ∈ ∂S$，则存在包含 $s$ 的支撑超平面。

#exer("26.3", [设 $f : R^d → R ∪ \{−∞, ∞\}$。

(a) 证明 $f^(**)(x) ≤ f(x)$。
(b) 假设 $f$ 在 $op("int")(dom(f))$ 上凸且可微。证明 $f^(**)(x) = f(x)$，对所有 $x ∈ op("int")(dom(f))$ 成立。

*注：* 如正文所言，$f$ 可微的假设可以放宽为它的上图（epigraph）闭的假设，此时结论在整个定义域上成立。证明并不困难，但你需要使用次微分而非梯度，且必须谨慎处理边界。])

#exer("26.4", [对以下每个实值函数，判断它是否在给定的定义域上是 Legendre 函数：

(a) $f(x) = x^2$ 在 $[−1, 1]$ 上。
(b) $f(x) = − sqrt(x)$ 在 $[0, ∞)$ 上。
(c) $f(x) = log(1/x)$ 在 $[0, ∞)$ 上，且 $f(0) = ∞$。
(d) $f(x) = x log(x)$ 在 $[0, ∞)$ 上，且 $f(0) = 0$。
(e) $f(x) = |x|$ 在 $R$ 上。
(f) $f(x) = max\{|x|, x^2\}$ 在 $R$ 上。])

#exer("26.5", [证明定理 26.3。])

#exer("26.6", [证明命题 26.7 和推论 26.8。])

#exer("26.7", [证明命题 26.14。])

#exer("26.8", [设 $f$ 为例 26.10 中给出的凸函数。

(a) 对 $x, y ∈ dom(f)$，求 $D_f(x, y)$。
(b) 计算 $f^*(u)$ 和 $∇f^*(u)$。
(c) 求 $dom(∇f^*)$。
(d) 证明对 $u, v ∈ (−∞, 0])^d$，

#ceq($D_f^*(u, v) = − sum_(i=1)^d (u_i − v_i)^2 / (u_i v_i^2)$)

(e) 验证定理 26.6 中的论断。])

#exer("26.9", [设 $f : R^d → overline(R)$ 为例 26.11 中给出的非归一化反熵函数。我们在例 26.5 中已经看到 $D_f(x, y) = sum_i (x_i log(x_i / y_i) + y_i − x_i)$。
(a) 计算 $f^*(u)$ 和 $∇f^*(u)$。
(b) 求 $dom(∇f^*)$。
(c) 证明对 $u, v ∈ R^d$，

#ceq($D_f^*(u, v) = sum_(i=1)^d exp(v_i) (v_i − u_i) + exp(u_i) − exp(v_i)$)

(d) 验证定理 26.6 中的论断。])

#exer("26.10", [设 $f$ 是 Legendre 函数。证明对于任意 $u ∈ R^d$，由 $f˜(x) = f(x) + ⟨x, u⟩$ 给出的 $f˜$ 也是 Legendre 函数。])

#exer("26.11", [设 $f$ 为例 26.5 中给出的非归一化反熵函数。
(a) 证明 $f$ 是 Legendre 函数。
(b) 给定 $y ∈ (0, ∞)^d$，证明 $op("argmin")_(x ∈ P_(d−1)) D_f(x, y) = y / ||y||_1$。])

#exer("26.12", [设 $α ∈ [0, 1/d]$，$A = P_(d−1) ∩ [α, 1]^d$，且 $f$ 为非归一化反熵函数。设 $y ∈ [0, ∞)^d$，令 $x = op("argmin")_(x ∈ A) D_f(x, y)$，并假设 $y_1 ≤ y_2 ≤  dot   dot   dot  ≤ y_d$。令 $m$ 为满足

#ceq($y_m (1 − (m − 1)α) ≥ α sum_(j=m)^d y_j$)

的最小值。证明

#ceq($x_i = cases(i < m & α, "otherwise" & (1 − (m − 1)α) y_i / (sum_(j=m)^d y_j))$)])

#exer("26.13", [（广义毕达哥拉斯恒等式）设 $A ⊆ R^d$ 为凸闭集，且 $f : R^d → overline(R)$ 为凸函数，使得 $A ∩ dom(f)$ 非空。
(a) 设 $x ∈ A$，$y ∈ R^d$，$z = Π_(A, f)(y)$，且 $f$ 在 $y$ 处可微。证明

#ceq($D_f(x, y) ≥ D_f(x, z) + D_f(z, y)$)

(b) 证明条件“$f$ 在 $y$ 处可微”不能被放松。])

#exer("26.14", [证明定理 26.3，并证明当 $f$ 在 $y$ 处不可微时，结论 (c) 一般不成立。])

#exer("26.15", [证明定理 26.12。

*提示：* 对于第一部分，只需应用泰勒定理。对于第二部分，使用一个可测选择定理。例如，库拉托夫斯基与吕尔-纳迪茨基（Kuratowski 与 Ryll-Nardzewski）的定理，它出现在博加乔夫（Bogachev）的书的第二卷中作为定理 6.9.4。])
