#import "../style.typ": *


= 第29章　伊代尔 ζ 函数

本章介绍整体域上中心单代数所关联的 ζ 函数的伊代尔表述，并证明它们具有解析延拓和函数方程。

若要阅读前两个导论性小节之后的内容，建议具备测度论层次的实分析知识；幸运的是，主要结论的陈述（例如四元数代数的 ζ 函数的函数方程）无需这一背景也能理解。

== 29.1　▷泊松求和与黎曼 ζ 函数

我们从一些基本动机开始。回忆黎曼 ζ 函数
$ζ(s) := sum_(n=1)^infinity n^(-s)$
在式 (25.2.2) 中定义。按照黎曼的做法，我们将其补全为函数
$ξ(s) := ζ(s)Γ_R(s)$，其中

#eqn("29.1.1")[$Γ_R(s) := π^(-s/2)Γ(s/2)$]

而 $Γ(s)$ 是复 Γ 函数（习题 26.2）。于是 $ξ(s)$ 延拓为 $bb(C)$ 上的亚纯函数，并满足函数方程

#eqn("29.1.2")[$ξ(1 - s) = ξ(s)$]

（更一般地，我们在 26.8.2 中看到，数域的戴德金 ζ 函数也可以用类似方式补全，同样满足函数方程。）

在本导论小节中，我们略述函数方程的一个证明，并将其看作泊松求和的结果（泊松求和自然产生于傅里叶分析中，这里仍然沿用黎曼的思路）。然后，按照 Tate 的做法，我们重新解释这个额外因子，使得 ζ 函数成为阿代尔空间上的 ζ 积分，从而得到一个统一的描述，并使整个构造更适于分析。

首先，我们把函数 $ξ(s)$ 本身写成积分。考察 $ξ(s)$ 中的一项，有

#eqn("29.1.3")[$π^(-s/2)Γ(s/2)n^(-s)
= π^(-s/2)n^(-s) integral_0^infinity e^(-x)x^(s/2) d i f x/x
= integral_0^infinity e^(-π n^2 u)u^(s/2) d i f u/u$]

相应地，我们定义 θ 函数

#eqn("29.1.4")[$Θ(u) := sum_(n=-infinity)^infinity e^(-π n^2 u)
= 1 + 2 sum_(n=1)^infinity e^(-π n^2 u)$]

该函数由 Jacobi 研究；它绝对收敛，并在右半平面 $R e u > 0$ 上给出全纯函数。对 $n ge 1$ 求和得到

#eqn("29.1.5")[$ξ(s) = 1/2 integral_0^infinity (Θ(u) - 1)u^(s/2) d i f u/u$]

当 $R e s > 1$ 时该式成立，此时积分收敛（因此我们可以说明交换求和与积分的合法性）。我们很快将重写这个积分，从而把它的定义延拓到除 $s = 0, 1$ 之外的所有 $s in bb(C)$。

设 $f: bb(R) arrow.r bb(C)$ 是一个 Schwartz 函数，即 $f$ 无限可微，且其每阶导数都快速衰减（对所有 $m,n ge 0$，当 $abs(x) arrow.r infinity$ 时均有 $abs(f^((m))(x)) = O(x^(-n))$）。我们将 $f$ 的傅里叶变换 $f^v e e: bb(R) arrow.r bb(C)$ 定义为

#eqn("29.1.6")[$f^v e e(y) = integral_(-infinity)^infinity e^(-2π i x y)f(x) d i f x$]

#thm("29.1.7", title: [泊松求和])[我们有

#eqn("29.1.8")[$sum_(m=-infinity)^infinity f(m) = sum_(n=-infinity)^infinity f^v e e(n)$]

且两边的级数都绝对收敛。]

*证明.* $f$ 是 Schwartz 函数这一条件保证了良好的解析性质，从而可以交换求和与积分；相关细节从略。令
$g(x) := sum_(m=-infinity)^infinity f(x + m)$。
则 $g$ 以 1 为周期，因此由傅里叶展开可得
$g(x) = sum_(n=-infinity)^infinity a_n e^(2π i n x)$，其中

$ a_n := integral_0^1 g(x)e^(-2π i n x) d i f x
= integral_0^1 sum_(m=-infinity)^infinity f(x + m)e^(-2π i n x) d i f x $

$ = sum_(m=-infinity)^infinity integral_0^1 f(x + m)e^(-2π i n(x+m)) d i f x
= integral_(-infinity)^infinity f(x)e^(-2π i n x) d i f x
= f^v e e(n) $。

因此

$ sum_(m=-infinity)^infinity f(m) = g(0)
= sum_(n=-infinity)^infinity f^v e e(n). quad □ $

现在取 $f(x) = e^(-π x^2)$。则 $f$ 是 Schwartz 函数。通过围道积分并利用
$integral_(-infinity)^infinity e^(-π x^2) d i f x = 1$，我们得到对所有 $y$ 都有
$f^v e e(y) = f(y)$。对 $u > 0$，令 $f_u(x) := f(u x)$；通过换元可得
$f_u^v e e(y) = u^(-1) f_(1/u)(y)$。将泊松求和应用于 $f_(sqrt(u))(x)$，得到

#eqn("29.1.9")[$Θ(u) = 1/sqrt(u) Θ(1/u)$]

该式 (29.1.9) 蕴含 $ξ(s)$ 的函数方程 (29.1.2)，如下所示：我们将积分 (29.1.5) 拆分为

$ ξ(s) = -1/s
+ 1/2 integral_0^1 Θ(u)u^(s/2) d i f u/u
+ 1/2 integral_1^infinity (Θ(u) - 1)u^(s/2) d i f u/u $

并作变量替换 $u mapsto 1/u$，得到

$ integral_0^1 Θ(u)u^(s/2) d i f u/u
= integral_1^infinity Θ(u)u^((1-s)/2) d i f u/u $

$ = 2/(s - 1)
+ integral_1^infinity (Θ(u) - 1)u^((1-s)/2) d i f u/u $。

合并这些式子，我们有

#eqn("29.1.10")[$ξ(s)
= 1/2 integral_1^infinity (Θ(u) - 1)
  (u^(s/2) + u^((1-s)/2)) d i f u/u
- 1/s - 1/(1 - s)$]

作为 $s in bb(C)$ 上的亚纯函数，这个表达式是合理的；它除 $s = 0,1$ 外全纯，并且右端显然在 $s mapsto 1-s$ 下不变。这就证明了 (29.1.2)。

这种方法可以推广，用来证明狄利克雷特征 $χ$ 所对应的 $L$-级数 $L(s,χ)$ 的函数方程（此时会涉及高斯和）；Hecke 又推广了这一方法（推广了适当的 θ 函数），从而证明了更广泛的一类函数的函数方程，其中包括戴德金 ζ 函数。

== 29.2　▷Tate 之后的伊代尔 ζ 函数

现在我们已经确信积分表示的效用，便寻求使有限位与无穷位处于同等地位。这样，傅里叶分析中包含关系 $bb(Z) subset.eq bb(R)$ 将被 $bb(Q) subset.eq bb(A_Q)$ 所替代。回忆
$ζ(s) = product_p ζ_p(s)$，其中

$ ζ_p(s) := sum_(e=0)^infinity p^(-e s) = (1 - p^(-s))^(-1) $。

我们将从一个积分中重新得到这些因子。首先需要一个用来积分的测度。我们有
$bb(Z)_p = lim_(arrow.l) bb(Z)/p^n bb(Z)$，
其中带有相容投影映射
$π_n: bb(Z)_p arrow.r bb(Z)/p^n bb(Z)$。我们将 $bb(Z)_p$ 上的测度定义为各个 $bb(Z)/p^n bb(Z)$ 上总测度为 1 的计数测度的逆极限；也就是说，对集合 $E subset.eq bb(Z)_p$，当下列极限存在时，定义

$ μ_p(E) := lim_(n arrow.r infinity) \#(π_n(E))/p^n $。

这个测度可加性地延拓到
$bb(Q)_p = bb(Z)_p[1/p]$，并且在加法平移下不变：

$ μ_p(a + E) = μ_p(E) quad "对所有" a in bb(Z)_p $。

相应地，$μ_p$ 是 $bb(Q)_p$ 上的标准 Haar 测度（见 29.3）。我们将测度归一化为

$ μ_p(bb(Z)_p) = integral_(bb(Z)_p) d i f μ_p(x) = 1 $。

由于
$bb(Z)_p^times = bb(Z)_p setminus p bb(Z)_p$，且
$bb(Z)_p = union_(a=0)^(p-1)(a + p bb(Z)_p)$，
我们有 $μ_p(p bb(Z)_p) = 1/p$，以及

#eqn("29.2.1")[$μ_p(bb(Z)_p^times) = 1 - 1/p$]

类似地，我们在 $bb(Q)_p^times$ 上定义标准 Haar 测度 $μ_p^times$：

$ d i f μ_p^times(x) := (1 - 1/p)^(-1) d i f μ_p(x)/abs(x)_p $。

该测度在 $x mapsto a x$（其中 $a in bb(Q)_p^times$）下不变，也在替换 $x mapsto x^(-1)$ 下不变；按照我们的归一化方式，有

$ μ_p^times(bb(Z)_p^times)
= (1 - 1/p)^(-1) μ_p(bb(Z)_p^times) = 1 $。

对于复数 $s in bb(C)$，为了重新得到 $ζ_p(s)$，我们考虑（勒贝格）积分

#eqn("29.2.2")[$integral_(bb(Z)_p setminus {0}) abs(x)_p^s d i f μ_p^times(x)$]

乍看之下这有些奇怪，因为积分区域既不是 $bb(Q)_p^times$ 的子群，也不是类似的对象。然而它确实可行！对每个非零的
$x in bb(Z)_p setminus {0}$，我们都可以写成
$x = p^e x_0$，其中 $x_0 in bb(Z)_p^times$ 且 $e ge 0$；因此，积分可以写成对层集 $p^e bb(Z)_p^times$ 的求和：

#eqn("29.2.3")[$integral_(bb(Z)_p setminus {0}) abs(x)_p^s d i f μ_p^times(x)
= sum_(e=0)^infinity p^(-e s) μ_p^times(bb(Z)_p^times)
= (1 - p^(-s))^(-1)
= ζ_p(s)$]

更常见的写法是将其重写为对 $bb(Q)_p^times$ 的积分。令 $Ψ_p$ 为
$bb(Z)_p setminus {0}$ 的示性函数，则

#eqn("29.2.4")[$integral_(bb(Z)_p setminus {0}) abs(x)_p^s d i f μ_p^times(x)
= integral_(bb(Q)_p^times) abs(x)_p^s Ψ_p(x) d i f μ_p^times(x)$]

类似地，我们在 $bb(R)$ 上定义测度 $μ_infinity$ 为
$d i f x/abs(x)$，并为匹配 (29.1.1) 而定义
$Ψ_infinity(x) = e^(-π x^2)$。将这些放在一起，在伊代尔群
$bb(A_Q)^times$ 上定义乘积测度
$μ^times = product_v μ_v^times$，函数
$Ψ(x) = product_v Ψ_v(x_v)$，以及绝对值
$norm(x) = product_v abs(x_v)_v$（由乘积公式可知，该绝对值在 $bb(Q)^times$ 上为平凡的）。于是我们将 ζ 函数重新包装成一个阿代尔积分：

#eqn("29.2.5")[$ξ(s) = integral_(bb(A_Q)^times) norm(x)^s Ψ(x) d i f μ^times(x)$]

这实在很漂亮！

用这种伊代尔方式重写之后，Tate 在他的博士论文中以优雅的方式证明了广泛一类 ζ 函数（以及 $L$-函数）的函数方程：[Tate67]。

[T]hecke 为经典数论中定义在 $n$ 维空间格上的 theta 函数所给出的复杂 theta 公式的作用，可以由一个简单的 Poisson 公式来承担……这是“黎曼–罗赫定理的数论类比”[Tate67, p. 305–306]。

在本章中，我们使用 Poisson 求和与伊代尔积分的方法，证明整体域上中心单代数的 ζ 函数的基本性质（主定理 29.10.1）。翻译回经典语言，作为推论，我们证明第 26.8 节中所宣布的关键结果（其核心是定理 26.8.19）。

#thm("29.2.6", title: [主定理 29.2.6])[设 $F$ 是一个数域，其整数环为 $R = Z_F$；设 $B$ 是 $F$ 上的一个四元数代数，具有极大序 $O$。令
$
  zeta_B(s) := sum_(I subset.eq O) N(I)^(-s)
$
其中求和遍及非零右 $O$-理想，$N$ 是绝对（计数）范数（(16.4.7)），而令 $xi_B(s)$ 为其完备化（(26.8.13)）。则 $xi_B(s)$ 可亚纯延拓到 $bb(C)$，除去集合 ${0, 1/2, 1}$ 外全纯，并且在 $s = 0, 1$ 处有简单极点；它满足函数方程
$
  xi_B(1 - s) = xi_B(s).
$（29.2.7）

此外，若 $B$ 是除环，则 $xi_B(s)$ 在 $s = 1/2$ 处全纯。]

主定理 29.2.6 是一个具有重要算术后果的解析结果，其中包括整体域上四元数代数的分类，正如我们在第 26.8 节中所见。不仅如此，对留数的计算还将给出一个体积公式（主定理 39.1.8），它推广了艾希勒质量公式（正如命题 26.5.10 的证明中所见）。

本章中的发展有着丰富的历史，并且远远超出本书的范围而得到推广：见注 29.10.24。我们将自己限制在 ζ 函数的情形，这是因为它足以满足我们的主要应用，同时也是通向更一般理论的良好阶梯。尽管本章颇具技术性，读者最终将得到回报！

== 29.3　测度

本节定义我们将使用的局部测度。关于本节及下一节，可参阅 Bekka–de la Harpe–Valette [BHV2008, Appendices A and B]、Deitmar [Dei2005]、Deitmar–Echterhoff [DE2009, Chapters 1 and 3, Appendix B]、Loomis [Loo53] 以及 Ramakrishnan–Valenza [RM99, Chapters 1–4] 中关于调和分析的内容；关于此处的背景，则可参阅 Vignéras [Vig80a, §II.4] 与 Weil [Weil74, Chapter XI]。

设 $G$ 是一个 Hausdorff、局部紧、第二可数的拓扑群。例如，我们可以取 $G = "SL"_2(bb(R))$ 或 $G = "SL"_n(bb(R))$（或者更一般地，取一个半单实李群）。$G$ 上的 Borel 测度是一个取值于 $[0, infinity]$ 的可数可加函数，其定义域是由 $G$ 中的开集在取补集以及有限次或可数次并集运算下生成的 $sigma$-代数。

#defn("29.3.1")[**定义 29.3.1.** $G$ 上的 Radon 测度是一个在紧集上有限的 Borel 测度。$G$ 上的左 Haar 测度是一个非零 Radon 测度 $mu$，它在左平移下不变，即对于所有 Borel 子集 $E subset.eq G$ 以及所有 $g in G$，都有 $mu(g E) = mu(E)$。]

右 Haar 测度的概念类似地定义。

#rem("29.3.2")[**注 29.3.2.** 由于 $G$ 是第二可数且局部紧的，$G$ 的每个开子集都是 $sigma$-紧的（即为可数个紧子空间的并），所以 Radon 测度必然是正则的；也就是说，Borel 集的测度等于其开超集的测度的下确界，而开集的测度等于其紧子集的测度的上确界：见 Rudin [Rud87, Theorem 2.18]。]

#prop("29.3.3")[**命题 29.3.3.** $G$ 存在左 Haar 测度，并且它在乘以 $bb(R)_(>0)$ 中元素的意义下唯一。]

*证明.* 见例如 Deitmar–Echterhoff [DE2009, Theorem 1.3.4] 或 Diestel–Spalsbury [DS2014, §7.2]。□

我们将根据需要显式构造 Haar 测度，因此除了唯一性这一点之外，不必诉诸命题 29.3.3 的一般结果；而唯一性本身也很容易建立：见习题 29.4。

#ex("29.3.4")[**例 29.3.4.** 在加法群 $G = bb(R)^n$ 上，通常的 Lebesgue 测度给出了一个左（也是右）Haar 测度。]

#ex("29.3.5")[**例 29.3.5.** 假设 $G$ 具有离散拓扑（所有集合都是开集）。那么计数测度
$
  mu(E) = \#E in bb(Z)_(ge 0) union {infinity}
$
是一个左（也是右）Haar 测度。]

从现在起，令 $mu$ 为 $G$ 上的一个左 Haar 测度。

*29.3.6.* 一般而言，左 Haar 测度不必同时具有右平移不变性。对于 $g in G$，由
$
  mu_g(E) := mu(E g)
$
定义的测度（其中 $E$ 是 Borel 集）又是一个左 Haar 测度，因此由命题 29.3.3，对于某个 $Delta_G(g) in bb(R)_(>0)$，有
$
  mu_g = Delta_G(g) mu.
$
由于 $mu$ 在乘以正实数的意义下唯一，函数 $Delta_G(g)$ 与 $mu$ 的选择无关。

#defn("29.3.7")[**定义 29.3.7.** 映射 $Delta_G : G arrow.r bb(R)_(>0)$ 称为 $G$ 的模函数。若 $Delta_G$ 恒等于 $1$，则称 $G$ 是幺模的。]

由 29.3.6，$G$ 是幺模的，当且仅当每个左 Haar 测度都是右 Haar 测度。

#lem("29.3.8")[**引理 29.3.8.** 模函数 $Delta_G$ 是一个同态。]

*证明.* 习题 29.5。□

#ex("29.3.9")[**例 29.3.9.** 若 $G$ 是阿贝尔群或离散群（见例 29.3.5），则 $G$ 是幺模的：每个左 Haar 测度都是右 Haar 测度。（还有许多其他重要的幺模群类，包括离散群（例如有限群）、紧群，以及我们将在下文讨论的其他群。）]

*29.3.10.* 在本段中，我们简要回顾所需的积分理论；更多细节见 Deitmar–Echterhoff [DE2009, Appendix B.1]。设 $f : G arrow.r bb(C)$ 是 $G$ 上的复值函数。称 $f$ 是可测的，如果对于所有 Borel 集 $E subset.eq bb(C)$，子集 $f^(-1)(E)$ 都是可测的；如果 $f(G) subset.eq bb(R)$，则称 $f$ 是实值的；如果 $f(G) subset.eq bb(R)_(ge 0)$，则称 $f$ 是非负的。

若 $E$ 是可测集，则 $E$ 的示性函数 $1_E$（在 $E$ 上等于 $1$，在外部等于 $0$）的积分定义为
$
  integral_G 1_E(x) d i f mu(x) := mu(E) = integral_E d i f mu(x).
$（29.3.11）

阶梯函数是可测集的示性函数的有限个 $bb(C)$-线性组合；我们利用 (29.3.11) 通过线性性定义阶梯函数的积分。

若 $f$ 可测且非负，则定义
$
  integral_G f(x) d i f mu(x)
  := sup { integral_G g(x) d i f mu(x) : g "为非负阶梯函数""，""且对于所有" x in G "都有" g(x) le f(x) }"，"
$
并称 $f$ 可积，如果
$
  integral_G f(x) d i f mu(x) < infinity.
$

若 $f$ 是实函数，则称 $f$ 可积，如果 $f^+ := max(f, 0)$ 与 $f^- := -min(f, 0)$ 都可积。若 $f$ 是实函数且可积，则定义
$
  integral_G f(x) d i f mu(x)
  := integral_G f^+(x) d i f mu(x) - integral_G f^-(x) d i f mu(x).
$（29.3.12）

最后，一般的 $f$ 在 $R e f$ 与 $I m f$ 都可积时称为可积；此时定义
$
  integral_G f(x) d i f mu(x)
  := integral_G R e f(x) d i f mu(x)
   + i integral_G I m f(x) d i f mu(x).
$

*29.3.13.* 设 $H$ 是另一个 Hausdorff、局部紧、第二可数的拓扑群，且 $phi : G arrow.r H$ 是连续满射，核为 $N := ker phi$。于是有正合列
$
  1 arrow.r N arrow.r G o v e r s e t(phi) arrow.r H arrow.r 1.
$

称 $G$、$N$、$H$ 上的左 Haar 测度彼此相容，如果对于所有可积函数 $f : G arrow.r bb(C)$，都有
$
  integral_G f(x) d i f mu(x)
  = integral_H integral_N f(z y) d i f mu(z) d i f mu(phi(y)).
$（29.3.14）

给定其中两项上的测度，存在唯一的、与之相容的第三项测度——但要注意，这个测度取决于正合列（习题 29.7）。

== 29.4　模与 Fourier 反演

我们继续回顾背景知识，沿用上一节的记号；现在讨论自同构的模，并给出 Fourier 反演公式。

*29.4.1.* 设 $phi in "Aut"(G)$ 是一个连续自同构。由
$
  mu_phi(E) := mu(phi(E))
$
定义的测度又是一个左 Haar 测度。由命题 29.3.3，存在唯一的 $norm(phi) in bb(R)_(>0)$，使得对于所有可测集 $E$，
$
  mu(phi E) = norm(phi) mu(E).
$（29.4.2）

特别地，对于 $G$ 上所有可积函数 $f$，都有
$
  integral_G f(x) d i f mu(x)
  = integral_G f(phi(x)) d i f mu(phi(x))
  = norm(phi) integral_G f(phi(x)) d i f mu(x).
$（29.4.3）

#defn("29.4.4")[**定义 29.4.4.** $phi in "Aut"(G)$ 的模是由 (29.4.2) 定义的 $norm(phi) in bb(R)_(>0)$。]

模的定义与 Haar 测度的选择无关，因为 Haar 测度在乘以标量的意义下唯一，而该标量在 (29.4.2) 中相互抵消。

#ex("29.4.5")[**例 29.4.5.** 设 $g in G$；则共轭自同构 $phi_g(x) = g^(-1) x g$ 满足
$
  norm(phi_g) = Delta_G(g),
$
因为 $mu$ 在左平移下不变。特别地，$G$ 是幺模的，当且仅当所有共轭映射的模都是平凡的。]

现在设 $A$ 是一个 Hausdorff、局部紧、第二可数的拓扑环，且 $mu$ 是 $A$ 的加法群上的左 Haar 测度。由于 $A$ 是阿贝尔群，$A$ 是幺模的，因此 $mu$ 也是右 Haar 测度。

*29.4.6.* 设 $a in A^times$。由 $x mapsto a x$ 给出的左乘映射
$
  lambda_a : A arrow.r A
$
是 $A$ 作为加法阿贝尔群的一个连续自同构，因此我们可以通过 (29.4.2) 定义其模 $norm(a) := norm(lambda_a)$；符号上写作
$
  norm(a) = frac(d mu(a x), d mu(x)).
$（29.4.7）

对于所有 $a, b in A^times$，都有
$
  norm(a b) = norm(a) norm(b)
$
（习题 29.6）。

*29.4.8.* 在 $A^times$ 上定义的测度
$
  d mu^times(x) := frac(d mu(x), norm(x))
$（29.4.9）
由 29.4.6 可知是一个（乘法）Haar 测度。

我们以 Fourier 反演公式结束这一介绍性小节。

*29.4.10.* 令
$
  C_1 := { z in bb(C) : abs(z) = 1 }
$
为圆群。$A$ 的一个酉特征标是一个连续同态
$
  chi : A arrow.r C_1,
$
其中把 $A$ 看作加法群。令
$
  A^v e e := "Hom"(A, C_1)
$
为 $A$ 的酉特征标群，群运算为逐点乘法，并在 $A^v e e$ 上赋予紧开拓扑（将其视为所有连续映射 $A arrow.r C_1$ 所成集合的闭子集）。

#rem("29.4.11")[**注 29.4.11.** 我们保留“特征标”一词，用于表示到 $K^times$ 的连续群同态 $A arrow.r K^times$，其中 $K$ 是特征标的取值域。这个概念对任意域 $K$ 都有意义。有些作者将酉特征标直接称为特征标，而将我们这里的特征标称为拟特征标。]

现在假设存在 $psi in A^v e e$，使映射
$
A arrow.r A^v e e, quad x mapsto (y mapsto psi(x y))
$
是拓扑群同构。（这是关于 $A$ 的一个假设，并且可能依赖于某种选择；在下面考虑的情形中，我们将确定一个标准的此类 $psi$。）

#defn("29.4.12")[对于连续可积函数 $f: A arrow.r bb(C)$，$f$（相对于 $psi, mu$）的傅里叶变换是函数
$
f^v e e: A arrow.r bb(C), quad f^v e e(x) = integral_A f(y) psi(x y) d mu(y).
$]

#thm("29.4.13", title: [傅里叶反演])[存在唯一的 Haar 测度 $tau$（依赖于 $psi$），使得对任意连续可积函数 $f: A arrow.r bb(C)$，只要 $f^v e e$（相对于 $tau$ 定义）连续且可积，就有
#eqn("29.4.14")[$f(x) = integral_A f^v e e(y) psi(x y) d tau(y).$]]

*证明.* 本定理的证明超出本教材的范围，我们将其作为黑箱使用；参见例如 Deitmar–Echterhoff [DE2009, Theorem 3.5.8] 或 Folland [Fol95, Theorems 4.32–4.33]。□

定理 29.4.13 中的归一化测度 $tau$ 称为 $A$ 上关于 $psi$ 的自对偶测度。

== 29.5　局部测度与 ζ 函数：阿基米德情形

设 $B$ 是局部域 $F = bb(R)$ 上的有限维单代数。接下来三节的一个很好的总参考文献是 Weil [Weil82, Chapter II]。

*29.5.1.* $B$ 上的（加法）Haar 测度 $mu$ 是通常的（勒贝格）测度，按如下方式归一化：令 $n = dim_bb(R) B$，取 $B$ 的一个 $bb(R)$-基 $e_1, dots, e_n$，于是可写 $x = sum_i x_i e_i in B$，其中 $x_i$ 是 $B$ 上的坐标，并定义
$
d x := |d(e_1, dots, e_n)|^(1/2) d x_1 dots d x_n,
$
其中 $d$ 是由 (15.2.1) 定义的判别式，约化迹取在作为 $bb(R)$-代数的 $B$ 上。由引理 15.2.5 可知，该测度与基 $e_i$ 的选择无关。

再应用引理 15.2.5，可得对所有 $alpha in B^times$，
#eqn("29.5.2")[$norm(alpha) = |N_(B|bb(R))(alpha)|.$]

#ex("29.5.3")[我们计算得：
$
d x &= d x && "当" x in bb(R);
d z &= 2 d x d y && "当" z = x + y i in bb(C);
d alpha &= 4 d t d x d y d z && "当" alpha = t + x i + y j + z k in bb(H);
d alpha &= p r o d_(i,j) d x_(i,j) && "当" alpha = (x_(i,j))_(i,j) in op("Mat")_n(bb(R));
d alpha &= 2^(n^2) p r o d_(i,j) d x_(i,j) d y_(i,j) && "当" alpha = (x_(i,j) + y_(i,j) i)_(i,j) in op("Mat")_n(bb(C)).
$
并且：
$
norm(x) &= |x| && "当" x in bb(R)^times;
norm(z) &= |z|^2 && "当" z in bb(C)^times;
norm(alpha) &= op("nrd")(alpha)^2 && "当" alpha in bb(H)^times;
norm(alpha) &= |det(alpha)|^n && "当" alpha in op("GL")_n(bb(R));
norm(alpha) &= |det(alpha)|^(2n) && "当" alpha in op("GL")_n(bb(C)).
$
$bb(R)$ 上的模是通常的绝对值，而 $bb(C)$ 上的模是绝对值的平方（参见注 12.2.3）；这也解释了乘积公式 14.4.6 中归一化绝对值的约定。]

*29.5.4.* 如同 (29.4.9)，$B^times$ 上的（乘法）Haar 测度 $mu^times$ 定义为
#eqn("29.5.5")[$d mu^times(alpha) := (d mu(alpha))/(norm(alpha)).$]

*29.5.6.* 我们定义标准酉特征
$
psi: B arrow.r bb(C)^1, quad alpha mapsto exp(-2 pi i op("trd")(alpha)),
$
其中约化迹取在作为 $bb(R)$-代数的 $B$ 上。注意，对所有 $alpha, beta in B$，都有 $psi(alpha beta) = psi(beta alpha)$。

标准傅里叶分析中的一个基本结果（推广了 $B = bb(R), bb(C)$ 的情形，并且可用相同方式由这些情形推出）是以下命题。

#prop("29.5.7")[标准酉特征诱导出拓扑群同构 $B arrow.r B^v e e$，且 29.5.1 中定义的测度 $mu$ 是自对偶的（相对于 $psi$）。]

鉴于命题 29.5.7，我们也将上文定义的测度记作 $tau = mu$。

*29.5.8.* 正合列
$
1 arrow.r H^1 arrow.r H^times o v e r s e t("nrd")arrow.r bb(R)_(>0) arrow.r 1
$
通过相容性定义了 $H^1$ 上的测度 $tau_1$，其中 $H^times$ 和 $bb(R)_(>0) subset.eq bb(R)^times$ 上的测度 $tau^times$ 均取归一化测度。

#lem("29.5.9")[$tau_1(H^1) = 4 pi^2$.]

*证明.* 令 $rho > 0$，并设
$
E = { alpha in H^times : op("nrd")(alpha) le rho^2 }
$
为半径 $rho$ 的去心球。令 $f$ 在 $E$ 上取值 $norm(alpha)$，在其他地方取值零。一方面，
$
integral_(H^times) f(alpha) d tau^times(alpha)
= integral_E norm(alpha) (d tau(alpha))/(norm(alpha))
= tau(E).
$
回忆 $tau$ 是勒贝格测度的 $4$ 倍，而半径为 $rho$ 的球的勒贝格体积为 $pi^2 rho^4/2$，故 $tau(E) = 2 pi^2 rho^4$。另一方面，由相容性，该积分等于
$
integral_(bb(R)_(>0)) integral_(H^1) f(alpha_1 r) d tau_1(alpha_1) d^times(r^2)
= integral_0^rho integral_(H^1) norm(alpha_1 r) d tau_1(alpha_1) (2 r d r)/(r^2)
= 2 tau_1(H^1) integral_0^rho r^3 d r
= tau_1(H^1) rho^4/2.
$
因此 $tau_1(H^1) = 4 pi^2$。□

我们还需要更多函数来进行积分，因此作如下定义。考虑 $B$ 上的函数时，可选择 $B$ 的一个 $bb(R)$-基 $e_1, dots, e_n$，将 $B$ 识别为 $bb(R)^n$，并写作 $x = sum_i x_i e_i in B$；我们的定义与该基的选择无关。

#defn("29.5.10")[$f: B arrow.r bb(C)$ 称为快速衰减的，如果对所有 $n ge 0$，当 $max_i |x_i| arrow.r infinity$ 时，都有 $|f(x)| = O((max_i |x_i|)^(-n))$。

函数 $f: B arrow.r bb(C)$ 称为 Schwartz（–Bruhat）函数，如果 $f$ 无限次可微，且 $f$ 的每个偏导数都快速衰减。]

*29.5.11.* 令 $s t a r: B arrow.r B$ 为 $B$ 上的共轭转置对合（见 8.4.3）。对 $alpha in B$，令 $Q(alpha) := op("trd")(alpha alpha^*)$。计算可得
#eqn("29.5.12")[$Q(x) &= x^2 && "当" x in bb(R);
Q(z) &= 2 |z|^2 = 2(x^2 + y^2) && "当" z = x + y i in bb(C);
Q(alpha) &= 2 op("nrd")(alpha) && "当" alpha in bb(H);
Q(alpha) &= sum_(i,j) x_(i,j)^2 && "当" alpha = (x_(i,j))_(i,j) in op("Mat")_n(bb(R));
Q(alpha) &= 2 sum_(i,j) |z_(i,j)|^2 && "当" alpha = (z_(i,j))_(i,j) in op("Mat")_n(bb(C)).$]

#defn("29.5.13")[$B$ 上的标准函数为
$
Psi: B arrow.r bb(C),
$
#eqn("29.5.14")[$Psi(alpha) = exp(-pi Q(alpha)).$]]

直接验证可知，标准函数是 Schwartz 函数。

#defn("29.5.15")[对于 Schwartz 函数 $Phi$，定义（局部）ζ 函数
#eqn("29.5.16")[$Z_B^Phi(s) := integral_(B^times) Phi(alpha) norm(alpha)^s d tau^times(alpha)$]
只要该积分收敛。对于 $Phi = Psi$，即标准函数，我们简记 $Z_B^Psi(s) = Z_B(s)$。]

如同 (26.8.3)，定义
#eqn("29.5.17")[$Gamma_R(s) := pi^(-s/2) Gamma(s/2),
quad
Gamma_C(s) := 2(2 pi)^(-s) Gamma(s).$]

#lem("29.5.18")[我们有
$
Z_R(s) &= Gamma_R(s),
Z_C(s) &= pi Gamma_C(s),
Z_H(s) &= pi(2s - 1) Gamma_R(2s) Gamma_R(2s - 1) = 2 pi^2 Gamma_R(2s) Gamma_R(2s + 1),
Z_(op("Mat")_2(bb(R)))(s) &= pi Gamma_R(2s) Gamma_R(2s - 1),
Z_(op("Mat")_2(bb(C)))(s) &= 2 pi^3 Gamma_C(2s) Gamma_C(2s - 1).
$]

*证明.* 有
$
Z_R(s) = 2 integral_0^infinity x^s e^(-pi x^2) (d x)/x.
$
作代换 $x mapsto pi x^2$ 即得结论。用极坐标作类似计算可得 $Z_C(s)$。其余积分颇有趣，因此留作习题 29.8。□

引理 29.5.18 说明了 (26.8.3) 中 $Gamma_R(s), Gamma_C(s)$ 这些定义的由来，以及它们最终出现在 (26.8.14) 中的原因。通过检验 $Z_B(1) = 1$，可以快速核对前面的常数；这些特定常数的选择遵循惯例。作为比较，引理 29.5.18 还表明，一般而言，$Z_B^Phi(s)$ 可亚纯延拓到 $bb(C)$。

== 29.6　局部测度：交换的非阿基米德情形

现在令 $F$ 为非阿基米德局部域，其赋值为 $v$，赋值环为 $R$，极大理想为 $p = pi R subset.eq R$。令 $q := \# (R/p)$。

我们先定义 Haar 测度，使 $R$ 的测度为 $1$；随后将其扩展，以确定一种相对于标准酉特征自对偶的归一化。

*29.6.1.* 有
$R = lim_(arrow.l n) R / frak(p)^n$，
其投影映射为
$pi_n : R arrow.r R / frak(p)^n$。对于子集 $E subset.eq R$，当下述极限存在时，我们定义 $R$ 上的（加性）测度 $mu$ 为
$mu(E) := lim_(n arrow.r infinity) ( \#pi_n(E) ) / q^n$。
容易验证，$mu$ 是 $R$ 上的 Haar 测度，并且该测度通过可加性延拓到 $F$。在此归一化下，我们有 $mu(R) = 1$，更一般地，对于 $a in R$ 以及 $n ge 0$，有
$mu(a + frak(p)^n) = 1 / q^n$。

令 $| |$ 为优选的绝对值（见 14.4.12），其中 $|pi| = 1/q$。

#lem("29.6.2")[对于所有 $x in F^times$，都有
#eqn("29.6.3")[$norm(x) = |x|;$]
特别地，如果 $x in R$，则
$|x| = N(R x)^(-1)$，其中 $N$ 是计数范数（16.4.7）。]

*证明.* 由乘法性，不妨设 $x in R$。于是
$[R : x R] = q^(v(x)) = N(R x)$。
将 $R$ 分解为 $x R$ 在 $R$ 中的陪集之并，得到
$mu(R) = [R : x R] mu(x R) = q^(v(x)) mu(x R)$；
因此
$norm(x) = mu(x R) / mu(R) = q^(-v(x)) = |x|$，结论得证。□

#ex("29.6.4")[由于 $mu(R^times) = mu(R) - mu(f r​​a k(p))$，且
$mu(f r​​a k(p)) = norm(pi) mu(R) = 1/q$，
所以
#eqn("29.6.5")[$mu(R^times) = 1 - 1/q.$]]

*29.6.6.* 我们通过定义
$ d mu^times(x) := 1 / mu(R^times) dot d mu(x) / norm(x) = (1 - 1/q)^(-1) d mu(x) / norm(x)$
来归一化 $F^times$ 上的（乘法）Haar 测度 $mu^times$，从而
$mu^times(R^times) = 1$。

接下来，我们在此背景下考虑 Fourier 变换。

*29.6.7.* 我们首先定义一个加性同态
$chevron.l chevron.r_F : F arrow.r RR / ZZ$
如下。

(a) 如果 $F = QQ_p$，我们定义 $chevron.l x chevron.r_(QQ_p) in QQ$，使得 $0 le chevron.l x chevron.r_(QQ_p) < 1$ 且
$x - chevron.l x chevron.r_(QQ_p) in ZZ_p$。

(b) 如果 $F = FF_q((t))$ 且 $x = sum_i a_i t^i$，则取
$chevron.l x chevron.r_F := "Tr"_(FF_q / FF_p)(a_(-1)) / p$。

(c) 一般地，如果 $F supset.eq F_0$ 是域的有限可分扩张，则定义
$chevron.l x chevron.r_F := chevron.l "Tr"_(F / F_0)(x) chevron.r_(F_0)$。

#defn("29.6.8")[$F$ 的标准酉特征标为
$psi_F : F arrow.r bb(C)^1$，
其中
$psi_F(x) = exp(2 pi i chevron.l x chevron.r_F)$。]

#prop("29.6.9")[$F$ 的标准酉特征标 $psi_F$ 定义了拓扑群的一个同构
$F tilde.eq F^d u a l$，
$x mapsto (y mapsto psi(x y))$。]

*证明.* 习题 29.9。□

#prop("29.6.10")[以下陈述成立。

(a) 如果 $F$ 是局部数域（即对于某个素数 $p$，$F$ 是 $QQ_p$ 的有限扩张），则测度
$ tau := |"disc"(R)|^(1/2) mu = N("disc"(R))^(-1/2) mu$
关于 $psi$ 是自对偶的。

(b) 如果 $F$ 是局部函数域，则 $mu$ 关于 $psi$ 是自对偶的。]

*证明.* 首先考虑 (a)，并设 $F$ 是 $QQ_p$ 的有限扩张。我们希望满足 (29.4.14)；该等式在相差一个常数的意义下成立，因此可以选取适当的 $f$ 和 $x$。取 $f$ 为 $R$ 的特征函数，并令 $x = 0$，于是 $f(0) = 1$，且
#eqn("29.6.11")[$integral_F integral_F f(z) psi(y z) d mu(z) d mu(y)
  = integral_F f(z) integral_F psi(y z) d mu(y) d mu(z).$]

由特征标理论，
$integral_F psi(y z) d mu(y)
= mu({ y in F : psi(y z) = 1 })
= mu({ y in F : "Tr"_(F / QQ_p)(y z) in ZZ_p })$，
所以 (29.6.11) 等于 $mu(R^s h a r p)$，其中
$R^s h a r p = "codiff"(R) = { x in F : "Tr"_(F / QQ_p)(x R) in ZZ_p }$。

设 $x_i$ 是 $R$ 的一个 $ZZ_p$-基，而 $x_i^s h a r p$ 是对偶基，从而给出 $R^s h a r p$ 的一个 $ZZ_p$-基。由引理 15.6.17，
$"disc"(R) = [R^s h a r p : R]_(ZZ_p)$，
因此，由于 $mu(R) = 1$，我们有
$mu(R^s h a r p) = |"disc"(R)|^(-1)$。

于是
$ tau = mu(R^s h a r p)^(-1/2) mu = |"disc"(R)|^(1/2) mu$
是自对偶的。□

= 29.7　局部 ζ 函数：非阿基米德情形

继续设 $F$ 为非阿基米德局部域。令 $B$ 为 $F$ 上的有限维单代数（不一定是中心代数），其极大序为 $O$，并令
$n^2 = dim_(Z(B)) B$。

*29.7.1.* $B$ 上的（加性）Haar 测度 $mu$ 按照 29.6.1 定义为一个投射极限，并归一化为 $mu(O) = 1$。

我们计算得到
$norm(alpha)_B = norm("Nm"_(B | F)(alpha))_F$，
因此，如果 $B$ 是 $F$ 上的中心代数且 $dim_F B = n^2$，则
$norm(alpha)_B = norm("nrd"(alpha)^n)_F$。
本节余下部分我们都在 $B$ 上工作，并省略下标 $B$。

*29.7.2.* 对于 $B^times$ 上的（乘法）Haar 测度 $mu^times$，我们采用与 $F^times$ 相同的归一化因子 (29.6.5)，定义归一化测度
#eqn("29.7.3")[$d mu^times(alpha) := (1 - 1/q)^(-1) d mu(alpha) / norm(alpha).$]

*29.7.4.* 我们将 29.6.7 中定义的 $F$ 上的标准酉特征标延拓为 $B$ 上的标准酉特征标：
$psi_B(alpha) := psi_F("trd"(alpha))$，
其中 $alpha in B$。同样，对于所有 $alpha, beta in B$，都有
$psi(alpha beta) = psi(beta alpha)$。

如果 $F$ 是包含 $QQ_p$ 的局部数域，令 $R_0 = ZZ_p$；如果 $F$ 是局部函数域，令 $R_0 = R$。

#defn("29.7.5")[$B$ 的绝对判别式为
$D(B) := N("disc"_(R_0)(O)) = |"disc"_(R_0)(O)|^(-1) in ZZ_(>0)$。
]

绝对判别式是良定义的，与极大序的选择无关。

#ex("29.7.6")[如果 $B$ 是 $F$ 上的四元数代数，则
$D(B) = N("disc"_(R_0)(O))
= N("disc"_(R_0)(R))^4 N("disc"_"rd"(O))^2$。]

#prop("29.7.7")[$B$ 的标准酉特征标 $psi$ 定义了拓扑群的一个同构
$B tilde.eq B^d u a l$，
并且测度
#eqn("29.7.8")[$tau := D(B)^(-1/2) mu$]
关于 $psi$ 是自对偶的。]

*证明.* 命题 29.6.9 和命题 29.6.10 中的相同论证适用，只需作适当修改。□

*29.7.9.* 在归一化乘法测度 $mu^times$ 并注意到 (29.7.8) 中的相应修改后，与 $B = F$ 的情形一样，我们定义
#eqn("29.7.10")[$tau^times := D(B)^(-1/2) mu^times.$]

现在我们可以在非阿基米德背景下定义局部 ζ 函数。

#defn("29.7.11")[函数 $f : B arrow.r bb(C)$ 称为 Schwartz–Bruhat 函数，如果 $f$ 是局部常值的（对于每个 $alpha in B$，存在一个开邻域 $U n i alpha$，使得 $f |_U$ 为常数）并且具有紧支集。$B$ 上的标准函数 $Psi$ 是某个极大序的特征函数。]

取支集的一个开覆盖，可以看出每个 Schwartz–Bruhat 函数都能表示为紧开子集的特征函数的一个（有限）$bb(C)$-线性组合。

#defn("29.7.12")[对于 Schwartz–Bruhat 函数 $Phi$，我们定义（局部）ζ 函数
#eqn("29.7.13")[$Z_Phi^B(s) := integral_(B^times) norm(alpha)^s Phi(alpha) d tau^times(alpha).$]]

我们记
#eqn("29.7.14")[$Z^B(s) := Z_Psi^B(s)
  = integral_(O c a p B^times) norm(alpha)^s d tau^times(alpha)$]
为关于标准函数 $Psi$ 的 ζ 函数；它是良定义的（与 $Psi$ 无关），因为任意两个极大序都是共轭的，而由 29.7.1，$norm(alpha)$ 在共轭类上是良定义的。

我们从一个基本的收敛估计开始。

#lem("29.7.15")[$Z_Phi^B(s)$ 在 $R e(s) > 1$ 时收敛。]

*证明.* 由于 $Phi$ 是这类函数的一个（有限）$bb(C)$-线性组合，我们将情形约化为 $Phi$ 是某个紧开集 $U$ 的特征函数。由于 $U$ 是紧的，$norm(alpha)$ 在 $U$ 上有界，因此对于固定的 $R e(s) > 1$，$norm(alpha)^(s-1)$ 也有界。于是
$integral_(U c a p B^times) norm(alpha)^s d tau^times(alpha)
= (1 - 1/q)^(-1) integral_(U c a p B^times) norm(alpha)^(s-1) d tau(alpha)$
被 $tau(U) < infinity$ 的某个常数倍所控制，因此由比较判别法，$Z_Phi^B(s)$ 有界。□

这一积分表示恢复了我们此前在数域情形中研究的经典 ζ 函数（第 26.4 节）。

*29.7.16.* 由于对于每个 $e ge 0$，$R$ 中恰有一个绝对范数为 $q^e$ 的理想，我们有
$ zeta_F(s) = sum_(e=0)^infinity 1 / q^(e s) = (1 - q^(-s))^(-1)$。

同样地，对于 $e ge 0$，令
$a_p^e = a_p^e(O)$ 为 $O$ 中约化范数为 $p^e$、因而绝对范数为 $q^(n e)$ 的（必为主）右理想的数目。于是我们定义
$ zeta_B(s) := sum_(e=0)^infinity a_p^e / q^(n e s)
= sum_(I subset.eq O) 1 / N(I)^s$，
其中后一求和按通常方式遍历 $O$ 的所有非零右理想。

#lem("29.7.17")[
以下陈述成立。

(a) 我们有
$ Z_B(s) = tau^times(O^times) zeta_B(s) $；
特别地，$Z_B(s)$ 与 $zeta_B(s)$ 的收敛域相同。

(b) 若 $B$ 是四元数代数，则当 $R e(s) > 1/2$ 时，$zeta_B(s)$ 收敛，并且
$ 
zeta_B(s) =
cases(
  zeta_F(2s) & "若 B 是除环；",
  zeta_F(2s) zeta_F(2s - 1) & "若" B tilde.eq M_2(F) "。"
)
$

(c) "若" $B tilde.eq M_n(F)$"，""则当" $Re(s) > 1 - 1/n$ "时""，"$zeta_B(s)$ "收敛""，""并且"
$ zeta_B(s) = sum_(i=0)^(n-1) zeta_F(n s - i). $
]

*"证明".* "先证" (a)"。""对于" $e ge 0$"，""在" $O / O^times$ "中选取约化范数为" $p^e$ "的" $a_(p^e) = a_(p^e)(O)$ "个类的代表元""。""每个元素" $alpha in O intersection B^times$ "都可以写成某个代表元与" $O^times$ "中元素的乘积""；""由于" $norm(alpha) = abs(nrd(alpha))^n$"，""我们有"
#eqn("29.7.18")[$Z_B(s)
= integral_(O intersection B^times) norm(alpha)^s dif tau^times(alpha)
= tau^times(O^times) sum_(e=0)^infinity a_(p^e) / q^(e s)
= tau^times(O^times) zeta_B(s).$]
"这就证明了所述结论""。""对于" (b) "与" (c)"，""我们已经在习题" 26.12 "中给出了" $B = M_n(F)$ "时" $a_(p^e)$ "的公式""，""并在推论" 26.4.7 "中给出了" $B$ "为四元数代数时的公式"（"该公式无需改变即可推广到函数域情形"）"。""当然""，""这些恒等式只在各自的收敛域内成立""；""而对于" $zeta_F(s) = (1 - q^(-s))^(-1)$"，""收敛域是" $Re(s) > 0$"，""因此得到其余结论""。"$square$

"在证明函数方程时""，""我们将需要以下命题""；""回忆对偶性"（"第" 15.6 "节"）"。"

#prop("29.7.19")[
"设" $Psi$ "为" $O$ "的特征函数""，""则"
$
Psi^vee(alpha) =
cases(
  tau(O) = D(B)^(-1/2) & "若" alpha in O^s h a r p "；",
  0 & "否则"。
)
$

"此外""，"
#eqn("29.7.20")[$Z_(Psi^vee)_B(s) = D(B)^(s - 1/2) Z_Psi_B(s).$]
]

*"证明".* "对于第一个陈述""，""根据定义有"
$ Psi^vee(alpha) = integral_O psi(alpha beta) dif tau(beta). $

"若" $alpha in O^sharp$"，""则对于所有" $beta in O$ "都有" $psi(alpha beta) = 1$"，""从而"
$ Psi^vee(alpha) = tau(O) = D(B)^(-1/2) mu(O) = D(B)^(-1/2). $

"否则""，"$alpha notin O^sharp$"，""由特征标理论可知" $Psi^vee(alpha) = 0$"。"

"由于" $O$ "是极大序""，""我们有" $O^sharp = O delta$"，""其中" $delta in B^times$ "且" $norm(delta) = D(B)$"。""因此"
#eqn("29.7.21")[$Z_(Psi^vee)_B(s)
= D(B)^(-1/2) integral_(O^sharp intersection B^times) norm(alpha)^s dif tau^times(alpha)
= D(B)^(-1/2) integral_(O intersection B^times) norm(alpha delta)^s dif tau^times(alpha)
= D(B)^(s - 1/2) integral_(O intersection B^times) norm(alpha)^s dif tau^times(alpha)
= D(B)^(s - 1/2) Z_Psi_B(s),$]
"这就证明了第二个陈述""。"$square$

"我们以一些希望能够说明测度的计算结束本节""。"

#lem("29.7.22")[
"设" $B$ "是" $F$ "上的四元数代数""，""则"
#eqn("29.7.23")[$mu^times(O^times) =
cases(
  1 + 1/q & "若" B "是除环；",
  1 - 1/q^2 & 若 B tilde.eq M_2(F) "。"
)$]
]

*"证明".* "若" $B$ "是除环""，""则" $O$ "是赋值环""；""令" $J subset.eq O$ "为极大理想""，""则" $O / J tilde.eq bb(F)_(q^2)$"，""因而" $mu(J) = 1/q^2$"，""于是"
$
mu^times(O^times)
= (1 - 1/q)^(-1) (mu(O) - mu(J))
= (1 - 1/q^2) / (1 - 1/q)
= 1 + 1/q.
$

"类似地""，""若" $B tilde.eq M_2(F)$"，""则" $O tilde.eq M_2(R)$"。""由正合列"
$ 1 arrow.r 1 + frak(p) M_2(R) arrow.r GL_2(R) arrow.r GL_2(k) arrow.r 1 $
"其中" $k = R / frak(p)$"，""我们计算得到"
$ mu(1 + frak(p) M_2(R)) = mu(frak(p) M_2(R)) = 1/q^4 $
"以及"
$
mu^times(GL_2(R))
= (1 - 1/q)^(-1) mu(1 + frak(p) O) \# GL_2(k)
= ((q^2 - 1)(q^2 - q)) / (q^4 (1 - 1/q))
= 1 - 1/q^2.
$
$ square$

*29.7.24.* "设" $B$ "是四元数代数""。""约化范数给出正合列"
$ 1 arrow.r O^1 arrow.r O^times arrow.r^(nrd) R^times arrow.r 1 $
"因此""，""在" $O^1$ "上诱导出一个相容的测度" $tau^1$"。""于是"
$
tau^1(O^1)
= tau^times(O^times) / tau^times(R^times)
= D(B)^(-1/2) mu^times(O^times) / (D(R)^(-1/2) mu^times(R^times))
$
$
= (d_F^4 disc(O)^2)^(-1/2) mu^times(O^times) / (d_F^(-1/2) (q - 1)^(-1))
$
#eqn("29.7.25")[$= d_F^(-3/2)
cases(
  (q - 1)^(-1) & "若" B "是除代数；",
  1 - 1/q^2 & 若 B tilde.eq M_2(F) "。"
)$]

= "第"29"章"　"伊代尔" ζ "函数"

== 29.8　"伊代尔" ζ "函数"

"在本节中""，""我们将在伊代尔背景下定义"（"整体"）ζ "函数""。""设" $F$ "是整体域""，"$B$ "是" $F$ "上的中心单代数""。"

"我们首先定义经典" ζ "函数""，""然后再将其推广为伊代尔" ζ "函数""。""定义"
#eqn("29.8.1")[$zeta_B(s) := product_(v not| infinity) zeta_(B_v)(s),$]
"其中乘积遍历所有非阿基米德位""，"$zeta_(B_v)(s)$ "是在" 29.7.16 "中定义的局部" ζ "函数""。""我们已经在第" 25 "章和第" 26 "章中研究了数域上的这些"（"整体"）ζ "函数""。"

#ex("29.8.2")[
"由引理" 29.7.17(c)"，""我们有"
$ zeta_(M_n(F))(s) = sum_(i=0)^(n-1) zeta_F(n s - i). $
]

"基于这一点""，""我们按照乘积测度与特征标""，""将伊代尔" ζ "函数构造为局部" ζ "函数的乘积""，""具体如下""。"

*29.8.3.* "对于" $v in P l(F)$"，""我们在" 29.5.1 "中为阿基米德位""、""在" 29.7.1 "中为非阿基米德位定义了" $B_v$ "上的测度" $mu_v$"。""我们在" $B$ "上定义测度"
$ mu := product_v mu_v $
"为乘积测度"（"定义在受限直积上"）"。""特别地""，""对于位的每个适格集合" $S subset.eq P l(F)$ "以及" $B$ "中的每个" $R(S)$-"序""，""测度" $mu$ "限制为"
$ product_(v in S) B_v times product_(v notin S) O_v $
"上的"（"收敛的"）"乘积测度""；""这唯一地定义了" $B$ "上的一个" H a a r "测度" $mu$"。"

#defn("29.8.4")[
$B$ "的绝对判别式" $D(B)$ "定义为所有非阿基米德位处局部绝对判别式的乘积""："
$ D(B) := product_(v not| infinity) D(B_v). $

"绝对判别式定义良好""，""因为除有限多个" $v$ "以外都有" $D(B_v) = 1$"。"
]

#ex("29.8.5")[
"若" $F$ "是数域""，""令" $d_F in bb(Z)$ "为" $F$ "的判别式""。""将" 29.7.6 "中的因子相乘""，""若" $B$ "是四元数代数""，""我们得到"
$
D(B)
= product_(frak(p) in Ram(B)) N(frak(p))^2 times
cases(
  abs(d_F)^4 & "若" F "是数域；",
  1 & "若" F "是函数域。"
)
$
"其中乘积遍历所有非阿基米德分歧位""。"
]

*29.8.6.* "鉴于命题" 29.7.7"，""我们在" $B$ "上定义" T a m a g a w a "测度"
#eqn("29.8.7")[$tau := D(B)^(-1/2) mu = product_v tau_v,$]
"其中""，""当" $v$ "为阿基米德位时" $tau_v = mu_v$"，""当" $v$ "为非阿基米德位时""，"$tau_v = D(B_v)^(-1/2) mu_v$"，""后者在" (29.7.8) "中定义""。"

#rem("29.8.8")[
T a m a g a w a "测度有一个与局部规范化无关的内在定义" [W e i l 82, C h a p t e r I I]"。""除其他方面之外""，""这一内在定义对于推广是重要的"（"推广范围相当广""，""见注" 29.11.9）"。""然而""，""要展开各种定义并验证" T a m a g a w a "测度的一般概念归结为上述定义""，""并非易事""。""我们将在以下的刻画" 29.8.12 "中止步于此""。"
]

*29.8.9.* "若" $F$ "是数域""，""我们在" $B$ "上定义乘积特征标"
$ psi := product_v psi_v. $

"若" $F$ "是函数域""，""我们如下协调局部特征标""：""令"
$ omega in Omega_(F / bb(F)_q) $
"为一个非零亚纯" 1-"形式""；""对于位" $v in P l(F)$"，""令"
$ psi_v(alpha) = exp(2 pi i chevron.l trd(alpha) omega / d t_v chevron.r_(F_v)) $
"其中" $t_v$ "是" $t$ "处的一个均匀化元""；""我们再次定义"
$ psi := product_v psi_v. $

"在两种情况下""，""对于所有" $alpha, beta in B$"，""都有"
$ psi(alpha beta) = psi(beta alpha) $"，"
"因为对所有" $v$"，"$psi_v$ "都具有这一性质""。"

"在所有情况下""，""我们定义函数"
$ Phi := product_v Phi_v $"，"
"其中""，""当" $v$ "为非阿基米德位时""，"$Phi_v$ "是极大序" $O_v$ "的特征函数""；""当" $v$ "为阿基米德位时""，"$Phi_v$ "是标准函数"（"定义" 29.5.13）"。"

#prop("29.8.10")[
"乘积特征标" $psi$ "具有以下性质""。"

(a) "映射"
#eqn("29.8.11")[$B arrow.r B^vee tilde.eq B^vee, quad
alpha mapsto (beta mapsto psi(alpha beta))$]
"是拓扑群的同构""。"

(b) $B$ "在" (29.8.11) "下的像""，""是在" $B$ "上恒等为" $1$ "的酉特征标所成的群""。"

(c) "乘积测度" $tau$ "关于" $psi$ "是自对偶的""。"
]

*"证明略述".* "在数域情形中""，""该陈述由局部版本与乘积公式推出""；""在函数域情形中""，""同样可得""，""并归结为留数之和为零这一事实""。"$square$

*29.8.12.* "坦川量" $tau$ "也因此被刻画为" $B$ "上关于与标准特征标相联系的傅里叶变换自对偶的唯一" H a a r "测度。"

*29.8.13.* "现在从加法转向乘法，我们在" $B^times$ "上定义归一化的" H a a r "测度"
#eqn("29.8.14")[$mu^times = p r o d_v mu^times_v$]
"其中，当" $v$ "为阿基米德位时，"$mu^times_v$ "在" 29.5.5 "中定义；当" $v$ "为非阿基米德位时，"$mu^times_v$ "在式" (29.7.3) "中定义。最后，我们在" $B^times$ "上定义坦川测度"
#eqn("29.8.15")[$tau^times := D(B)^(-1/2) mu^times = p r o d_v tau^times_v$]
"其中，当" $v$ "为阿基米德位时，"$tau^times_v = mu^times_v$"；当" $v$ "为非阿基米德位时，"$tau^times_v = D(B_v)^(-1/2)mu^times_v$"，如式" (29.7.10) "所述。"

"现在终于有了测度，我们可以用它们对函数作阿代尔积分。"

#defn("29.8.16")[
$B$ "上的" S c h w a r t z–B r u h a t "函数是形如" $Phi : B arrow.r bb(C)$ "的函数的有限线性组合，其中"
$ Phi = p r o d_v Phi_v $"，"
"每个" $Phi_v$ "都是" S c h w a r t z–B r u h a t "函数，并且除有限多个" $v$ "外，均有" $Phi_v = Psi_v$"，其中" $Psi_v$ "是标准函数。"
]

#thm("29.8.17", title: ["泊松求和"])[
"对于" S c h w a r t z–B r u h a t "函数" $Phi$"，有"
$ sum_(beta in B) Phi(beta) = sum_(beta in B) Phi^v e e(beta) $"。"
]

*"证明".* "对其作对称化，得到"
#eqn("29.8.18")[$(Sigma Phi)(alpha) := sum_(beta in B) Phi(alpha + beta)$]"。"

"利用命题" 29.8.10"，通过" $psi$ "将" $B$ "与" $B/B$ "的对偶空间相识别"（"并仔细处理相关的分析问题"）"，对称化后的函数等于其傅里叶级数"
#eqn("29.8.19")[$(Sigma Phi)(alpha) = sum_(beta in B) a_beta psi(-beta alpha)$]
"其中"
#eqn("29.8.20")[$a_beta
= integral_(B slash B) (Sigma Phi)(alpha) psi(beta alpha) d tau(alpha)
= integral_(B slash B) sum_(gamma in B) Phi(alpha + gamma) psi(beta (alpha + gamma)) d tau(alpha)
= integral_B Phi(alpha) psi(beta alpha) d tau(alpha)
= Phi^v e e(beta)$]
"因为对所有" $gamma in B$ "都有" $psi(gamma) = 1$"。因此"
$ sum_(beta in B) Phi(beta) = (Sigma Phi)(0) = sum_(beta in B) Phi^v e e(beta) $"。"$square$

#rem("29.8.21")[
"当" $F$ "是函数域时，"$psi$ "中的对齐关系蕴含了函数域为" $F$ "的曲线的黎曼"–"罗赫定理：见习题" 29.13"。"
]

#defn("29.8.22")[
"对于" S c h w a r t z–B r u h a t "函数" $Phi$"，定义其"（"阿代尔"）ζ "函数为"
$ Z_B(s)Phi := integral_(B^times) Phi(alpha) norm(alpha)^s d tau^times(alpha) $"；"
"当" $Phi = Psi$ "是标准函数时，简记为" $Z_B(s)$"。"
]

"我们有"
#eqn("29.8.23")[$Z_B(s)Phi = p r o d_(v in P l(F)) Z_(B_v)(s)Phi_v$]
"只要该乘积绝对收敛即可；局部" ζ "函数" $Z_(B_v)(s)$ "在阿基米德位的情形下由" 29.5.16 "定义，在非阿基米德位的情形下由" 29.7.13 "定义。"

"我们可以如下将其与经典" ζ "函数" (29.8.1) "的比较明确到一个阿代尔体积因子。"

#lem("29.8.24")[
"以下陈述成立。"

(a) "如果" $F$ "是数域，那么"
$ Z_B(s) = tau^times(O^times) zeta_B(s) p r o d_(v | infinity) Z_(B_v)(s) $"；"
"如果" $F$ "是函数域，那么"
$ Z_B(s) = tau^times(O^times) zeta_B(s) $"。"

(b) "假设" $B$ "是四元数代数。如果" $F$ "是数域，令" $D := disc B$"，那么"
#eqn("29.8.25")[$tau^times(O^times)^(-1) = |d_F|^2 zeta_F(2) varphi(D)$]
"其中"
$ varphi(D) = p r o d_(frak(p) | D) (Nm(frak(p)) - 1) $"。"
"如果" $F$ "是函数域，那么"
$ tau^times(O^times)^(-1) = zeta_F(2) p r o d_(v in Ram(B)) (1 - 1/q_v) $"。"
]

*"证明".* "对于" (a)"，我们使用引理" 29.7.17 "给出的" ζ "函数之间的关系。对于" (b)"，我们结合引理" 29.5.18 "和引理" 29.7.17(b)"，并使用引理" 29.7.22 "对测度的局部计算，以及数域情形下的等式"
$ p r o d_(frak(p) | D) (1 - Nm(frak(p))^(-1)) D(B) = |d_F|^2 varphi(D) $"。"$square$

*29.8.26.* "对于模" $norm(-)$"，我们得到"
$ norm(alpha) = p r o d_v norm(alpha_v)_v $"。"
"特别地，回忆" 27.6.11"，我们有群"
$ B(1) = { alpha in B^times : norm(alpha) = 1 } $"，"
"并且由乘积公式有" $B^times subset.eq B(1)$"。"

"现在我们将" $B(1)$ "上的测度限制到" $B^times$"。令" $n^2 = dim_F B$"。于是"
$ norm(alpha)_B = norm(nrd(alpha))_F^n $"。"

"我们有正合序列"
#eqn("29.8.27")[$1 arrow.r B(1) arrow.r B^times arrow.r^(norm) norm(B^times) arrow.r 1$]"。"

"注意到，当" $F$ "是数域时，"$norm(B^times) = bb(R)_(>0)$"；当" $F$ "是常数域为" $bb(F)_q$ "的函数域时，"$norm(B^times) subset.eq q^bb(Z)$"。据此，在两种情形下，我们都取" $norm(B^times)$ "上由" $n^(-1) d t/t$ "定义的测度。由相容性"（"见" 29.3.13）"，我们在" $B(1)$ "上得到测度" $tau^(1)$"。"

= "第"29"章"　"阿代尔" ζ "函数"

== 29.9　"收敛性与留数"

"本节建立阿代尔" ζ "函数的收敛性质，并计算其在" $s = 1$ "处的留数。始终设" $F$ "是整体域，"$B$ "是" $F$ "上的中心单代数。令" $n^2 = dim_F B$"；允许" $n = 1$"，此时" $B = F$"。"

#prop("29.9.1")[
"令" $Phi$ "是" $B$ "上的" S c h w a r t z–B r u h a t "函数。则以下陈述成立。"

(a) "当" $R e(s) > 1$ "时，"$Z_B(s)Phi$ "绝对收敛。"

(b) $Z_B(s)Phi$ "在" $s = 1$ "处有一个简单极点，且留数为"
$ r e s_(s=1) Z_B(s)Phi = Phi^v e e(0) zeta_F^a s t(1) / n $"，"
"其中" $zeta_F^a s t(1) = r e s_(s=1) zeta_F(1)$"。"
]

*"证明".* "简言之，我们将本命题与矩阵环的经典" ζ "函数" $zeta_(M_n(F))(s)$ "作比较；对于后者，我们可以将其与一个狄利克雷级数明确比较。"

"不失一般性，可设" $Phi = p r o d_v Phi_v$"，因为按照定义，"$Phi$ "是这类函数的线性组合。令" $S subset.eq P l(F)$ "为满足下列任一条件的" $F$ "的位" $v$ "所组成的"（"有限"）"集合："

- $v$ "是阿基米德位"（"若" $F$ "是数域"）"；"
- $B_v tilde.eq M_n(F_v)$"；或"
- $Phi_v ne Psi_v$"，即" $Phi_v$ "不是标准函数。"

"于是"
#eqn("29.9.2")[$Z_B(s)Phi = p r o d_(v in S) Z_(B_v)(s)Phi_v p r o d_(v n o t i n S) Z_(M_n(F_v))(s)$]"。"

"其中第一个乘积是有限的。由引理" 29.7.15（"对" $v in S$ "为阿基米德位时"）"以及与阿基米德位情形下引理" 29.5.18 "的比较，第一个乘积在" $R e(s) > 1$ "时绝对收敛。对于第二个"（"无限"）"乘积，由引理" 29.7.17(c)"，有"
#eqn("29.9.3")[$Z_(M_n(F_v))(s) = p r o d_(i=0)^(n-1) zeta_(F_v)(n s - i)
= p r o d_(i=0)^(n-1) (1 - q_v^(i - n s))^(-1)$]
"其中" $q_v$ "是" $F_v$ "的剩余域的大小；注意"
$Z_(M_n(F_v))(s)^(-1) = p r o d_(i=0)^(n-1) (1 - q_v^(i - n s))$
"是全纯的。将这些结合起来，得到"
$ p r o d_(v n o t i n S) Z_(M_n(F_v))(s)
= tau^times(O^times) zeta_(M_n(F))(s)
p r o d_(v in S) Z_(M_n(F_v))(s)^(-1) $"，"
"因此归结为证明当" $R e(s) > 1$ "时，"$zeta_(M_n(F))(s)$ "绝对收敛。但将式" (29.9.3) "相乘得到"
$ zeta_(M_n(F))(s) = p r o d_(i=0)^(n-1) zeta_F(n s - i) $"，"
"当"
$ n R e(s) - (n - 1) = n R e(s) - n + 1 > 1 $"，"
"即" $R e(s) > 1$ "时，该函数绝对收敛"（"通过与调和级数比较"）"。这就证明了" (a)"。"

"为了证明" (b)"，我们进一步深入考察。观察式" (29.9.3)"，我们找出在" $s = 1$ "处对极点有贡献的项" $zeta_(F_v)(n s - n + 1)$"；当" $R e(s) > 1$ "时，由绝对收敛性，有"
#eqn("29.9.4")[$Z_B(s)Phi
= p r o d_(v | infinity) Z_(B_v)(s)Phi_v
  p r o d_(v in S) tau^times_v(O^times_v)
  p r o d_(v n o t i n S, v not| infinity)
  p r o d_(i=0)^(n-2) zeta_(F_v)(n s - i)
  . zeta_F(n s - n + 1)
  p r o d_(v n o t i n S)
  frac(zeta_(F_v)(n s - n + 1), zeta_(F_v)(n s - n + 1))$]
"其中前两个乘积是有限的，并且在" $s = 1$ "处有定义；第三个"（"无限"）"乘积现在在" $R e(s) > 1 - 1/n$ "时绝对收敛，因而在" $s = 1$ "的某个邻域内绝对收敛。因此，为了计算所求留数，我们可以计算一个极限。"

"令" $v$ "是" $F$ "的非阿基米德位，令" $q_v$ "是其剩余域的大小。当" $R e(s) > 1$ "时，有"
#eqn("29.9.5")[$Z_(B_v)(s)Phi_v
= integral_(B_v^times) Phi_v(alpha_v) norm(alpha_v)^s d^times alpha_v
= integral_(B_v^times) Phi_v(alpha_v) norm(alpha_v)^(s-1) d alpha_v (1 - q_v^(-1))^(-1)$]
"这里的因子来自非阿基米德位处加法" H a a r "测度与乘法" H a a r "测度之间的归一化因子，其中" $q_v$ "是剩余域的大小。"

"因此"
#eqn("29.9.6")[$lim_(s s e a r r o w 1)frac(Z_(B_v)(s,Phi_v), zeta_(F_v)(n s-n+1))
=lim_(s s e a r r o w 1)frac(Phi_v(alpha_v), 1-q_v^(-1))
i n t_(B_v^times) Phi_v(alpha_v)norm(alpha_v)^(s-1)d^t i m e s a l p h a_v$]$
=i n t_(B_v)Phi_v(alpha_v)d a l p h a_v=Phi_v^v e e(0). $

"类似地，如果" $v$ "是阿基米德位，则有"（"没有烦琐的归一化因子"）
#eqn("29.9.7")[$lim_(s s e a r r o w 1)Z_(B_v)(s,Phi_v)
=i n t_(B_v)Phi_v(alpha_v)d a l p h a_v
=Phi_v^v e e(0).$]"应用式" (29.9.6)"，我们得到"
$
lim_(s s e a r r o w 1)
frac(Z_B(s,Phi), zeta_F(n s-n+1))
=
p r o d_(v m i d i n f i n i t y)lim_(s s e a r r o w 1)Z_(B_v)(s,Phi_v)
p r o d_(v n m i d i n f i n i t y)
lim_(s s e a r r o w 1)
frac(Z_(B_v)(s,Phi_v), zeta_(F_v)(n s-n+1))
$
$
=p r o d_v P h i_v^v e e(0)=Phi^v e e(0). $

"交换乘积与极限是合理的，因为在" $s=1$ "的某个邻域内该乘积绝对收敛。因此"
#eqn("29.10.2")[$m a t h o p{r m r e s}_(s=1)Z_B(s,Phi)
=
Phi^v e e(0)m a t h o p{r m r e s}_(s=1)zeta_F(n s-n+1)
=
frac(Phi^v e e(0)zeta_F^*(1), n),$]"这正是所要证明的结论，"(b) "得证。"$square$

== 29.10　"主定理"

"现在我们建立伊代尔" ζ "函数的主要解析性质，包括亚纯延拓以及留数的计算。我们的基本参考文献是" W e i l [W e i l82, S e c t i o n I I I.1]"；关于历史评论及更多参考文献，见注" 29.10.24"。本证明采用与第" 29.2 "节相同的策略，其中泊松求和起着关键作用，而伊代尔方法则带来了概念上的清晰性。"

#thm("29.10.1", title: ["主定理"])["设" $F$ "是一个整体域，"$B$ "是" $F$ "上的中心除代数，且" $n^2=dim_F B$"。设" $Phi$ "是" $B$ "上的" S c h w a r t z–B r u h a t "函数。则以下结论成立。"

(a) "函数" $Z_B(s,Phi)$ "可以亚纯延拓到整个复平面" $C$"。此外："

(i) "如果" $F$ "是数域，则" $Z_B(s,Phi)$ "在" $C\\{0,1\\}$ "上全纯，在" $s=0,1$ "处有简单极点，并且其留数为"
$
m a t h o p{r m r e s}_(s=1)Z_B(s,Phi)
=frac(Phi^v e e(0)zeta_F^*(1), n),
quad quad
m a t h o p{r m r e s}_(s=0)Z_B(s,Phi)
=-frac(Phi(0)zeta_F^*(1), n).
$

(i i) "如果" $F$ "是常数域为" $F_q$ "的函数域，则" $Z_B(s,Phi)$ "在"
$C\\{s:q^s=q^0,q^1\\}$ "上全纯，在满足" $q^s=q^0,q^1$ "的点处有简单极点，并且"
$
m a t h o p{r m r e s}_(q^s=q^1)Z_B(s,Phi)
=frac(Phi^v e e(0)zeta_F^*(1), n),
quad quad
m a t h o p{r m r e s}_(q^s=q^0)Z_B(s,Phi)
=-frac(Phi(0)zeta_F^*(1), n).
$

(b) $Z_B(s,Phi)$ "满足函数方程"
$
Z_B(1-s,Phi)=Z_B(s,Phi^v e e). $]

(c) "有"
#eqn("29.10.5")[$tau^((1))(B^t i m e s b a c k s l a s h B(1))=zeta_F^*(1).$]

$zeta_F^*(1)$ "的值由解析类数公式"（"定理" 26.2.3）"给出。取" $n=1$"，得到以下重要的特殊情形"（"不需要将其作为输入"）"。"

#cor("29.10.3")["设" $F$ "是一个整体域，并令"
$
zeta_F(s):=p r o d_(v n m i d i n f i n i t y)(1-q_v^(-s))^(-1),
$
"其中乘积遍及" $F$ "的所有非阿基米德位，而" $q_v$ "是位" $v$ "处剩余域的基数。则以下结论成立。"

(a) "如果" $F$ "是绝对判别式为" $d_F$ "的数域，令" $xi_F(s)$ "为式" (26.8.4) "中定义的完备" D e d e k i n d ζ "函数。则" $xi_F(s)$ "在" $C\\{0,1\\}$ "上全纯，在" $s=0,1$ "处有简单极点，并满足函数方程"
$
xi_F(1-s)=xi_F(s).
$

(b) "如果" $F$ "是亏格为" $g$"、常数域为" $F_q$ "的函数域，令"
$
xi_F(s):=q^((g-1)s)zeta_F(s).
$
"则" $zeta_F(s)$ "在" $C\\{s:q^s=q^0,q^1\\}$ "上全纯，在满足" $q^s=q^0,q^1$ "的点处有简单极点，并满足函数方程"
$
xi_F(1-s)=xi_F(s).
$]

*"证明".* "取" $n=1$"，则" $B=F$"；我们取" $Phi=Psi=p r o d_v P s i_v$ "为标准函数。"

"在数域情形中，有"
$
xi(s)=abs(d_F)^(s/2)Z_F(s).
$
"由引理" 29.8.24 "以及引理" 29.5.18 "中关于阿基米德部分的结论，我们看到"
$
xi_F(s)=c_F a b s(d_F)^(s/2)Z_F(s),
$
"其中" $c_F$ "是一个取决于" $F$ "的常数。因此，由主定理" 29.10.1(a) "可得全纯性。对于函数方程，由式" (29.7.20) "有"
$
Z_(F_v)(s)=D(F_v)^(s-1/2)Z_(F_v)(s).
$
"取乘积并应用主定理" 29.10.1(b)"，得到"
$
xi(1-s)
=c_F a b s(d_F)^((1-s)/2)Z_F(1-s)
=abs(d_F)^((1-s)/2+s-1/2)Z_F(s)
=c_F a b s(d_F)^(s/2)Z_F(s)
=xi(s).
$

"函数域情形的证明类似，但更为直接。"$square$

"主定理" 29.10.1 "也可推广到矩阵代数"（"定义在除代数之上"）"的情形；由于零因子的存在，需要处理一些额外困难：当" $B=M_2(F)$ "时，见定理" 29.10.20"。正如我们将看到的，数域与函数域情形的证明基本上是统一的；为使陈述清晰，我们在定理中将这两种情形分开，因此特别地，函数域情形中的极点出现在"
$
sin 2pi i(log q)Z
quad quad"以及"quad quad
sin 1+2pi i(log q)Z
$
"处。"

#rem("29.10.4")[W e i l [W e i l82] "采用了不同的归一化，得到将" $s$ "与" $n-s$ "联系起来的函数方程；在" $s=0$ "和" $s=n$ "处的留数分别为" $Phi^v e e(0)zeta_F^*(1)$ "和" $-Phi(0)zeta_F^*(1)$"。"]

*"主定理" 29.10.1 "的证明".* "我们始终使用" T a m a g a w a "测度；为简化记号，记" $d^times:=d t a u^times$"。为拆分积分，我们定义"
$
lambda(t):=
b e g i n{cases}
1,&0<t<1,\\
1/2,&t=1,\\
0,&t>1.
e n d{cases} $

"我们根据范数用" $lambda$ "拆分" $B^times$"：对于" $a l p h a i n B^times$"，定义"
#eqn("29.10.6")[$f_+(alpha):=lambda(norm(alpha)^(-1)),$]
#eqn("29.10.7")[$f_-(alpha):=lambda(norm(alpha)).$]"于是，对于所有" $a l p h a i n B^times$"，有"
$
f_+(alpha^(-1))=f_-(alpha),
quad quad
f_+(alpha)+f_-(alpha)=1.
$
"因此，定义"
$
Z_B^pm(s,Phi)
=
i n t_(B^times)f_pm(alpha)norm(alpha)^s P h i(alpha)d^t i m e s a l p h a, $
"我们得到"
#eqn("29.10.8")[$Z_B(s,Phi)=Z_B^+(s,Phi)+Z_B^-(s,Phi).$]

"我们断言，函数" $Z_B^+(s,Phi)$ "是全纯的。事实上，由命题" 29.9.1"，"$Z_B(s,Phi)$ "在" $R e(s)>1$ "时绝对收敛；因此" $Z_B^+(s,Phi)$ "也如此。但是，如果" $Z_B^+(s,Phi)$ "在" $s=s_0$ "处绝对收敛，那么对于所有" $R e(s)le R e(s_0)$ "它也绝对收敛，所以" $Z_B^+(s,Phi)$ "在" $C$ "上全纯。"

"对于剩下的部分" $Z_B^-(s,Phi)$"，有"
#eqn("29.10.9")[$Z_B^-(s,Phi)
=
i n t_(B^t i m e s b a c k s l a s h B^times)
f_-(alpha)norm(alpha)^s
sum_(b e t a i n B^times)Phi(b e t a a l p h a)d^t i m e s a l p h a.$]

"泊松求和"（"定理" 29.8.17）"给出"
#eqn("29.10.10")[$sum_(b e t a i n B)Phi(beta)
=
sum_(b e t a i n B)Phi^v e e(beta).$]"对于" $a l p h a i n B^times$"，令"
$
Phi_alpha(beta):=Phi(b e t a a l p h a).
$
"则"
$
Phi_alpha^v e e(beta)
=
i n t_B P h i(g a m m a a l p h a)psi(b e t a g a m m a)d t a u(gamma)
$
$
=
frac(1, norm(alpha))
i n t_B P h i(g a m m a a l p h a)psi(b e t a g a m m a a l p h a^(-1))d t a u(gamma)
=
frac(1, norm(alpha))Phi^v e e(alpha^(-1)beta). $

"最后一个等式使用了" $psi$ "在共轭类上是良定义的这一事实。将此代入定理" 29.8.17"，得到"
#eqn("29.10.11")[$sum_(b e t a i n B)Phi(b e t a a l p h a)
=
frac(1, norm(alpha))
sum_(b e t a i n B)Phi^v e e(alpha^(-1)beta).$]

"此时我们使用" $B$ "是" $F$ "上的除代数这一假设。在此假设下，"
#eqn("29.10.12")[$sum_(b e t a i n B^times)Phi(b e t a a l p h a)
=
sum_(b e t a i n B)Phi(b e t a a l p h a)-Phi(0).$]"将式" (29.10.11) "应用于式" (29.10.9) "中的求和，我们得到"
$
Z_B^-(s,Phi)
=
i n t_(B^t i m e s b a c k s l a s h B^times)
f_-(alpha)norm(alpha)^(s-1)
(
sum_(b e t a i n B^times)Phi^v e e(alpha^(-1)beta)
+Phi^v e e(0)-Phi(0)norm(alpha)
)
d^t i m e s a l p h a. $
"该式在" $R e(s)>1$ "时成立。"

"接下来，在" $Z_B^+(s,Phi^v e e)$ "的定义"（"式" (29.10.7)）"中作代换"
#eqn("29.10.13")[$s a r r o w 1-s,quad quad a l p h a a r r o w a l p h a^(-1).$]T a m a g a w a "测度" $d^t i m e s a l p h a$ "在取逆变换" $a l p h a a r r o w a l p h a^(-1)$ "下不变，因此"
$
Z_B^+(1-s,Phi^v e e)
=
i n t_(B^times)
f_+(alpha^(-1))norm(alpha)^(-(1-s))
Phi^v e e(alpha^(-1))d^t i m e s a l p h a
$
$
=
i n t_(B^times)
f_-(alpha)norm(alpha)^(s-1)
Phi^v e e(alpha^(-1))d^t i m e s a l p h a. $

"我们按照它对" $B^times$ "的依赖来拆分这个积分。写成"
#eqn("29.10.14")[$Z_B^+(1-s,Phi^v e e)
=
i n t_(B^t i m e s b a c k s l a s h B^times)
f_-(alpha)norm(alpha)^(s-1)
sum_(b e t a i n B^times)Phi^v e e(alpha^(-1)beta)d^t i m e s a l p h a,$]
"其中我们在求和中作了代换" $beta^(-1)a r r o w b e t a$"。以这种方式写积分时，我们在任意一个可测集合" $B^times$ "上积分，该集合在连续商映射"
#eqn("29.10.15")[$B^t i m e s l o n g a r r o w B^t i m e s b a c k s l a s h B^times$]"下单射映射。"

"结合式" (29.10.12) "与式" (29.10.14)"，得到"
$
Z_B^-(s,Phi)-Z_B^+(1-s,Phi^v e e)
=
i n t_(B^t i m e s b a c k s l a s h B^times)nu(norm(alpha))d^t i m e s a l p h a, $
"其中"
#eqn("29.10.16")[$nu(t):=(Phi^v e e(0)t^(s-1)-Phi(0)t^s)lambda(t).$]"函数" $nu$ "只依赖于" $B^times$ "中元素的长度。回顾" 29.8.26"，特别是其中的正合列" (29.8.27)"，我们得到"
$
i n t_(B^t i m e s b a c k s l a s h B^times)nu(norm(alpha))d^t i m e s a l p h a
=
tau^((1))(B^t i m e s b a c k s l a s h B(1))
i n t_(norm(B^times))nu(t)frac(d^times t, norm(B^times)). $

"如前一段所述，"
$ integral_(B^times " / " B(1)) d tau^(1)_alpha = tau^(1)(B^times " / " B(1)) $
"是" $B(1)$ "中任一在商映射下映射为单射的可测集的体积。"

"当" $F$ "是数域时，"
#eqn("29.10.17")[$integral_(norm(B^times)) nu(t) d^times t = integral_0^1 (frac(Phi^v e e(0), n) t^(-s) - frac(Phi(0), n) t^(s-1)) (d t)/t = -frac(Phi^v e e(0), n(1-s)) + frac(Phi(0), n s).$]

"当" $F$ "是常数域为" $F_q$ "的函数域时，"
#eqn("29.10.18")[$integral_(norm(B^times)) nu(t) d t = frac(Phi^v e e(0), 2n) + frac(Phi^v e e(0), n) sum_(d=1)^infinity q^(-d(s-1)) - frac(Phi(0), 2n) + frac(Phi(0), n) sum_(d=1)^infinity q^(-d s) = -frac(Phi^v e e(0), 2n) frac(1, 1-q^(s-1)) + frac(Phi(0), 2n) frac(1, 1-q^(-s)).$]

"现在我们完成证明，先考虑" $F$ "为数域的情形。结合式" (29.10.8)"、"(29.10.15) "和" (29.10.17)"，得到"
#eqn("29.10.19")[$Z_B^Phi(s) = Z_B^(Phi,+)(s) + Z_B^(Phi^v e e,+)(1-s) - frac(Phi^v e e(0), n tau^(1)(B^times " / " B(1))) frac(1, 1-s) + frac(Phi(0), n tau^(1)(B^times " / " B(1))) frac(1, s).$]

"代换" $s arrow.l 1-s$ "会交换" $Phi$ "与" $Phi^v e e$"，因为" $(Phi^v e e)^v e e(s)=Phi(s)$"；由此可得函数方程" (b)"，并且" $Z_B^Phi(s)$ "有亚纯延拓。由于" $Z_B^(Phi,+)(s)$ "和" $Z_B^(Phi^v e e,+)(s)$ "都是整函数，我们得出" $Z_B^Phi(s)$ "在" $m a t h b b C$ "中除" $s=0,1$ "外全纯。由命题" 29.9.1(b) "得到"
$ r e s_(s=1) Z_B^Phi(s) = frac(Phi^v e e(0) zeta_F^*(1), n), $
"这证明了" (a)"；另一方面，式" (29.10.19) "告诉我们"
$ r e s_(s=1) Z_B^Phi(s) = frac(tau^(1)(B^times " / " B(1)) Phi^v e e(0), n). $
"因此" $tau^(1)(B^times " / " B(1)) = zeta_F^*(1)$"，这就证明了" (c)"。"

$F$ "为函数域的情形可类似证明。"$square$

"上述结果可以推广到除代数上的矩阵代数情形，但会带来额外的复杂性。为聚焦于主要目标，我们只讨论" $B=M_2(F)$ "的情形。"

#thm("29.10.20")["设" $F$ "是整体域，且" $B=M_2(F)$"。设" $Phi$ "是" $B$ "上的" S c h w a r t z–B r u h a t "函数。那么主定理" 29.10.1 "的结论均成立，但" $Z_B^Phi(s)$ "还可能在" $s=1/2$（"若" $F$ "是数域"）"或" $q^s=q^(1/2)$（"若" $F$ "是函数域"）"处不全纯。"]

*"证明".* "设" $B_1=(a,b_1 | F)$ "和" $B_2=(a,b_2 | F)$ "是两个不同构的除四元数代数，满足" $Ram(B_1) sect Ram(B_2)=emptyset$"，且在任何阿基米德位都不分歧；并令" $B_3=(a,b_1 b_2 | F)$"。由希尔伯特符号的乘法性可知，"$Ram(B_3)=Ram(B_1) union Ram(B_2)$"。对" $i=1,2,3$ "及每个" $v$"，令" $Phi_(i,v)=Phi_v$"，若" $v n o t i n Ram(B_i)$"；令" $Phi_(i,v)=Psi_v$"，若" $v in Ram(B_i)$"，其中" $Psi_v$ "是标准函数；并令" $Phi_i=product_v Phi_(i,v)$"。于是"
#eqn("29.10.21")[$Z_B^Phi(s) = frac(Z_(B_1)^(Phi_1)(s) Z_(B_2)^(Phi_2)(s), Z_(B_3)^(Phi_3)(s)).$]
$Z_B^Phi$ "的亚纯延拓和函数方程随即由" $Z_(B_i)^(Phi_i)(s)$ "的相应性质及式" (29.10.21) "得出；我们也得出" $Z_B^Phi(s)$ "有所述的简单极点，并且留数处的取值满足所述结论，因为在每个" $v$ "处都成立，剥去因子" $zeta_F^*(1)/2$ "即可。"

"为证明" (a) "和" (b)"，我们说明" $Z_B^Phi(s)$ "在" $s=0,1/2,1$ "之外全纯"（"若" $F$ "是数域"）"，而在" $q^s=q^0,q^(1/2),q^1$ "之外全纯"（"若" $F$ "是函数域"）"。将求和分解后，不妨假设除有限多个位外均有" $Phi_v=Psi_v$"，其中" $Psi_v$ "是标准函数。取一个除四元数代数" $B'$"，使其在阿基米德位以及所有满足" $Phi_v ne Psi_v$ "的位都不分歧。则"
#eqn("29.10.22")[$Z_B^Phi(s) = Z_(B')^(Phi')(s) product_(v in Ram(B')) frac(Z_(B_v)^(Phi_v)(s), Z_(B'_v)^(Psi'_v)(s)).$]

"由引理" 29.7.17"，"
$ frac(Z_(B_v)^(Psi_v)(s), Z_(B'_v)^(Psi'_v)(s)) = zeta_(F_v)(2s-1) = (1-q_v^(1-2s))^(-1), $
"它除" $q_v^s=q_v^(1/2)$ "外全纯。当进一步假设" $F$ "是数域时，改变" $B'$ "可得其除" $s=1/2$ "外全纯"（"习题" 29.10）"。"

"为使叙述简洁，我们将在定理" 29.11.3 "中完成定理" 29.10.1 "中" (c) "的证明。"$square$

"回顾例" 29.8.5 "中对" $D(B)$ "的计算，我们得到以下重要特例。"

#thm("29.10.23")["设" $B$ "是" $F$ "上的四元数代数，且" $D(B) in m a t h b b Z_(>0)$ "是" $B$ "的绝对判别式。那么" ζ "函数" $Z_B(s)$ "具有以下性质。"

(a) $Z_B(s)$ "有到" $m a t h b b C$ "的亚纯延拓。更具体地："

(i) "若" $F$ "是数域，则" $Z_B(s)$ "在" $s=0,1/2,1$ "之外全纯，在" $s=0,1$ "处有简单极点，且留数为"
$ r e s_(s=1) Z_B(s)=frac(zeta_F^*(1), 2 sqrt(D(B))), quad r e s_(s=0) Z_B(s)=-frac(zeta_F^*(1), 2); $
"此外，"$Z_B(s)$ "在" $s=1/2$ "处全纯，当且仅当" $B$ "是除代数。"

(i i) "若" $F$ "是亏格为" $g$"、常数域为" $F_q$ "的曲线的函数域，则" $Z_B(s)$ "在" $q^s=q^0,q^(1/2),q^1$ "之外全纯，在" $q^s=q^0,q^1$ "处有简单极点，且留数为"
$ r e s_(q^s=q^1) Z_B(s)=frac(zeta_F^*(1), 2 q^(2(2-2g)) sqrt(D(B))), quad r e s_(q^s=q^0) Z_B(s)=-frac(zeta_F^*(1), 2); $
"此外，"$Z_B(s)$ "在" $q^s=q^(1/2)$ "处全纯，当且仅当" $B$ "是除代数。"

(b) $Z_B(s)$ "满足函数方程。更具体地："

(i) "若" $F$ "是数域，则"
$ Z_B(1-s)=D(B)^(1/2-s) Z_B(s). $

(i i) "若" $F$ "是函数域，则"
$ Z_B(1-s)=q^(4(2-2g)) D(B)^(1/2-s) Z_B(s). $]

*"证明".* "将主定理" 29.10.1 "和定理" 29.10.20 "应用于例" 29.8.9 "中的" $Phi$"；其中，当" $v$ "是非阿基米德位时，"$Phi_v$ "取极大序的示性函数；当" $v$ "是阿基米德位时，"$Phi_v$ "取标准函数。因此" $Phi(0)=1$"。"

"在数域情形，当" $v$ "是阿基米德位时，"$Phi_v^v e e=Phi_v$"，即" $Phi_v$ "自对偶；而由式" (29.7.20) "得到"
$ Z_(B_v)^(Phi_v^v e e)(s)=D(B_v)^(1/2-s) Z_(B_v)^(Phi_v)(s), $
"并且当" $v$ "是非阿基米德位时，"$Phi_v^v e e(0)=D(B_v)^(-1/2)$"。将这些等式相乘并应用定理" 29.10.1(c)"，得到"
$ Z_B(1-s)=Z_B^(Phi^v e e)(s)=D(B)^(1/2-s) Z_B(s). $

"在函数域情形，可作类似论证，但要像例" 29.8.9 "中那样，用一个整体微分来修改特征；相关的额外因子见习题" 29.13"。"

"最后注意，当" $B tilde.eq M_2(F)$ "时，由引理" 29.8.24 "可知，"$Z_B(s)$ "的非阿基米德部分为" $zeta_F(2s) zeta_F(2s-1)$"，这在" $s=1/2$ "处有二阶极点"（"相应地，"$q^(s-1/2)=1$ "处亦然"）"。"$square$

#rem("29.10.24")[1929 "年，在她的博士论文中，"H e y [H e y29] "定义了" $m a t h b b Q$ "上除代数的" ζ "函数，并证明它具有欧拉乘积和函数方程"——"这在代数数论和解析数论方面都是一项非凡成就，尤其考虑到当时的时代背景！"]

"关于" H e y "的贡献及其在类域论发展中的作用，可参阅" R o q u e t t e [R o q2006, §9] "的回顾，其中包括" Z o r n "的观察：函数方程给出了除代数分类的解析证明。"H e y "的论文从未出版"（"不过其内容见于" D e u r i n g [D e u68, V I I, §8]）"，而关于" ζ "函数的经典论述大多随着" C h e v a l l e y "的阿代尔和伊代尔理论的发展而被取代。"

T a t e "的论文" [T a t e67]（"写于" 1950 "年，发表于" 1967 "年"）"通常被视为上述整体域" ζ "函数和" $L$ "函数的阿代尔化表述的标准参考文献：其中给出了与局部域、可积函数和拟特征相关的" ζ "函数的一般定义" [T a t e67, §2]"；另见" W e i l "的" B o u r b a k i "研讨班报告" [W e i l66]"。然而早在" 1946 "年，"M a t c h e t t（"同样是" E m i l A r t i n "的学生"）"就在印第安纳大学完成了一篇博士论文" [Mat46]"，开启了用阿代尔和伊代尔重新发展" H e c k e "的" ζ "函数和" $L$ "函数理论。当时" I w a s a w a "也对这一理论的发展有所贡献；参见他最近发表的致" D i e u d o n né "的信" [I w a92]"。"

G o d e m e n t [G o d58a, G o d58b]"、"F u j i s a k i [F u j58] "和" W e i l [W e i l82, C h a p t e r I I I]（"以及" W e i l [W e i l74, C h a p t e r X I]）"以与" I w a s a w a "和" T a t e "相同的方式，将这些结果推广到局部域上的中心单代数；随后" G o d e m e n t–J a c q u e t [G J72] "又将其进一步推广"（"允许表示"）"，为朗兰兹纲领提供了动机。"

"作为注" 29.10.24 "所述推广的一个例子，我们以一个稍一般的表述作结。"

#thm("29.10.25")["设" $F$ "是整体域，"$B$ "是" $F$ "上的中心除代数，"$Phi$ "是" $B$ "上的" S c h w a r t z–B r u h a t "函数，且" $chi: B^times arrow.r m a t h b b C$ "是一个酉特征，其在" $F^times$ "上的限制平凡。定义"
$ L_B(s,Phi,chi) := integral_(B^times) Phi(alpha) chi(alpha) norm(alpha)^s d tau^times(alpha). $
"那么，当" $op("Re") s>1$ "时，函数" $L_B(s,Phi,chi)$ "绝对收敛。若" $chi$ "非平凡，则" $L_B(s,Phi,chi)$ "可全纯延拓到" $m a t h b b C$"，并满足函数方程"
$ L_B(s,chi)=L_B^(Phi^v e e)(s,chi^(-1)). $]

*"证明".* "证明方法与主定理" 29.10.1 "相同，只需追踪特征" $chi$"。在" $s=0,1$ "处"（"函数域情形中更一般地在" $q^s=q^0,q^1$ "处"）"可能出现的留数会乘上"
$ integral_(B(1)/F^times) chi^(-1)(alpha) d tau^(1)(alpha), $
"当" $chi$ "非平凡时，由特征理论该积分为零，因此" $L$ "函数实际上在这些点全纯。"$square$

== 29.11　T a m a g a w a "数"

"以主定理" 29.10.1 "为基础，本节将计算相对于上述归一化伊代尔测度的某些商的测度。设" $B$ "是整体域" $F$ "上的一个四元数代数。"

#lem("29.11.1")[
"设" $Omega$ "是" $B$ "中的实分歧位的集合，并令"
$ F_(Omega)^(1) := { x in F^(1) : x_v > 0 "for all" v in Omega } $"。"
"则序列"
$ 1 arrow.r B^1 arrow.r B^(1) o v e r s e t(op("nrd")) arrow.r F_(Omega)^(1) arrow.r 1 $
"是正合的，从而在" $B^1$ "上给出一个相容的测度，记为" $tau_1$"。在此测度下，有"
#eqn("29.11.2")[$tau^(1)(B^times backslash B^(1)) = tau_1(B^1 backslash B^1) tau^(1)(F^times backslash F^(1)).$]
]

*"证明".* "约化范数的满射性是在局部建立的，而其核按定义就是" $B^1$"。根据范数的哈塞"–"席林定理"（"主定理" 14.7.4）"，"$B^times$ "在约化范数下的像是" $F_(Omega)^(times)$"，其核为" $B^1$"。此外，自然包含"
$ F_(Omega)^(times) backslash F_(Omega)^(1) arrow.r F^times backslash F^(1) $
"由弱逼近也是满射的。将这些事实合在一起，就得到式" (29.11.2)"。我们也许会想把它概括为带基点集合的正合序列"
$ 1 arrow.r B^1 backslash B^1 arrow.r B^times backslash B^(1) o v e r s e t(op("nrd")) arrow.r F^times backslash F^(1) arrow.r 1 $"，"
"但我们将抵制这种诱惑。"□

"现在我们证明本章的最终结果。"

#thm("29.11.3")[
"设" $B$ "是整体域" $F$ "上的一个四元数代数。则"
$ tau^(1)(B^times backslash B^(1)) = tau^(1)(F^times backslash F^(1)) = zeta_F^*(1) $
"以及"
$ tau_1(B^1 backslash B^1) = 1 $"。"
]

*"证明".* "等式" $tau^(1)(F^times backslash F^(1)) = zeta_F^*(1)$ "是将主定理" 29.10.1(c) "应用于" $B = F$ "所得到的结论。若" $B$ "是除代数，则等式" $tau^(1)(B^times backslash B^(1)) = zeta_F^*(1)$ "再次由主定理" 29.10.1(c) "得出，随后由式" (29.11.2) "得到" $tau_1(B^1 backslash B^1) = 1$"。"

"最后，我们对剩下的情形作适当修改，并设" $B = M_2(F)$"。此时" $B^1 = SL_2(F)$"，类似地" $B^1 = SL_2(F)$"。由正合序列" (29.11.2)"，我们可以证明"
$ tau_1(SL_2(F) backslash SL_2(F)) = tau_1(SL_2(F) / SL_2(F)) = 1 $"。"

"我们将在带有自对偶测度" $tau$ "和特征标" $psi$ "的" $F^2$（"从" $F$ "扩张而来"）"上进行傅里叶分析。设" $Phi$ "是" $F^2$ "上的一个" S c h w a r t z "函数。其傅里叶变换为"
#eqn("29.11.3")[$Phi^v e e(y) = integral_(F^2) Phi(x) psi(y^t dot x) d tau(x),$]
"而泊松求和公式为"
#eqn("29.11.4")[$sum_(x in F^2) Phi(x) = sum_(y in F^2) Phi^v e e(y).$]

"群" $SL_2(F)$ "通过左乘作用在列向量" $F^2 backslash {0}$ "上，而" $F^2 backslash {0}$ "中任一点的稳定子是" $SL_2(F)$"。因此"
#eqn("29.11.5")[$Phi^v e e(0) = integral_(F^2) Phi(x) d tau(x)
= integral_(SL_2(F) backslash SL_2(F))
  (sum_(x in F^2) Phi(alpha x) - Phi(0)) d tau_1(alpha).$]

"由式" (29.11.4)"，我们得到"
#eqn("29.11.6")[$sum_(x in F^2) Phi(alpha x)
= 1 / norm(alpha) sum_(y in F^2) Phi^v e e((alpha^t)^(-1) y),$]
"并且" $norm(alpha)_(SL_2(F)) = 1$"。将式" (29.11.6)"代入式" (29.11.5)"，得到"
#eqn("29.11.7")[$integral_(F^2) Phi(x) d tau(x)
= integral_(SL_2(F) backslash SL_2(F))
  (sum_(y in F^2) Phi^v e e((alpha^t)^(-1) y) - Phi(0))
  d tau_1(alpha).$]

"在式" (29.11.7) "中替换" $Phi arrow.l Phi^v e e$ "以及" $alpha arrow.l (alpha^t)^(-1)$（"测度保持不变"）"，得到"
#eqn("29.11.8")[$Phi(0) = integral_(F^2) Phi^v e e(x) d tau(x)
= integral_(SL_2(F) backslash SL_2(F))
  (sum_(y in F^2) Phi(alpha y) - Phi^v e e(0))
  d tau_1(alpha).$]

"用式" (29.11.8) "减去式" (29.11.5)"，得到"
$ Phi^v e e(0) - Phi(0)
= integral_(SL_2(F) backslash SL_2(F))
  (Phi^v e e(0) - Phi(0)) d tau_1(alpha) $
$ = tau_1(SL_2(F) backslash SL_2(F))(Phi^v e e(0) - Phi(0)). $

"取满足" $Phi(0) ne Phi^v e e(0)$ "的" $Phi$"，便得到"
$ tau_1(SL_2(F) backslash SL_2(F)) = 1 $"。"□

#rem("29.11.9")[
"我们回到注" 29.8.8"。一般而言，对于数域" $F$ "上的半单代数群" $G$ "的阿代尔点，存在一种自然的内在测度，称为" T a m a g a w a "测度。相对于" T a m a g a w a "测度，体积" $vol(G(F) backslash G(F))$ "是有限的，而" $G$（"在" $F$ "上"）"的" T a m a g a w a "数定义为"
$ tau(G) := vol(G(F) backslash G(F)). $

"例如，在上文中，我们计算了与约化范数为" $1$ "的四元数" $B^1$ "相关的群" $G$ "的体积。"

"在" 20 "世纪" 50 "年代后期，"T a m a g a w a "定义了" T a m a g a w a "测度" [T a m66]"。"W e i l [W e i l82]（"以" 1959—1960 "年在普林斯顿讲课的笔记为基础"）"计算出，对于经典的半单单连通群" $G$"，有" $tau(G) = 1$"；这一结论在一般情形下成立的猜想被称为" W e i l "关于" T a m a g a w a "数的猜想。这一困难的猜想经过许多人的努力才得以证明：历史请参见" S c h a r l a u [S c h a2009, §2]"。特别地，二次型的正交群的" T a m a g a w a "数的计算，重新得到计算格的一个属的质量的" S m i t h–M i n k o w s k i–S i e g e l "质量公式。"
]

== "习题"

#exer("29.1")[
"设" $mu_p$ "是" $bb(Q)_p$ "上的标准" H a a r "测度。"

(a) "令" $D(a, delta) := { x in bb(Q)_p : abs(x - a) < delta }$"，其中" $delta in bb(R)_(>0)$"，且" $a in bb(Q)_p$"。计算开球" $D(a, delta)$ "的测度，并对半径为" $delta in bb(R)_(ge 0)$ "的闭球重复此计算。"

(b) "证明"
$ integral_(bb(Z)_p) log(abs(x)_p) d mu_p(x) = - log(p) / (p - 1) $"。"
]

#exer("29.2")[
"令" $F := bb(F)_q(T)$"；则" $F$ "是" $bb(P)^1$ "的函数域，而" $bb(P)^1$ "是一个亏格为" $g = 0$ "的曲线，并且"
$ zeta_F(s) = 1 / ((1 - q^(-s))(1 - q^(1-s))) $"。"
"令" $B := M_2(F)$"。直接验证按式" (29.8.1) "定义的" $zeta_B(s)$ "满足"
$ zeta_B(1 - s) = q^(4 - 8s) zeta_B(s) $"，"
"然后将此结果与定理" 29.10.23 "比较。"
]

#exer("29.3")[
"设" $G$ "是一个局部紧、第二可数的拓扑群，且" $H le G$ "是一个子群。"

(a) "证明" $G / H$ "是局部紧的。"["提示：使用习题" 12.4"。"]

(b) "若" $H$ "是闭的，证明" $G / H$ "是" H a u s d o r f f "的"（"重复习题" 12.5）"。"
["本习题中不要求" $G$ "是" H a u s d o r f f "的。"]
]

#exer("29.4")[
"设" $G$ "是一个" H a u s d o r f f"、局部紧、第二可数的拓扑群。"

(a) "设" $mu, mu' $ "是" $G$ "上的两个" H a a r "测度。证明存在" $kappa in bb(R)_(>0)$"，使得" $mu' = kappa mu$"。"

(b) "设" $mu$ "是" $G$ "上的左" H a a r "测度。证明" $mu(G) < infinity$ "当且仅当" $G$ "是紧的。"["提示：使用习题" 12.4"。"]
]

#exer("29.5")[
"设" $G$ "是一个" H a u s d o r f f"、局部紧、第二可数的拓扑群。设" $mu$ "是" $G$ "上的左" H a a r "测度。证明模函数"
$ Delta_G : G arrow.r bb(R)_(>0) $
"是群同态。"
]

#exer("29.6")[
"设" $A$ "是一个" H a u s d o r f f"、局部紧、第二可数的拓扑环，且" $a, b in A^times$"。证明"
$ norm(a b) = norm(a) norm(b) $"。"
]

#exer("29.7")[
"考虑正合序列"
$ 1 arrow.r { plus.minus 1 } arrow.r bb(R)^times o v e r s e t(phi) arrow.r bb(R)_(>0)^times arrow.r 1 $"，"
"其中映射" $phi$ "可以取为对" $plus.minus 1$ "的商"（"等价地，取绝对值"）"，也可以取为映射" $x arrow.r x^2$"。给" $bb(R)^times$ "和" $bb(R)_(>0)^times$ "配备标准" H a a r "测度" $d x / abs(x)$"。对于" $phi$ "的这两种取法，计算在" $ { plus.minus 1 } $ "上唯一的相容测度，并证明它们相差一个因子" $2$"。"
]

#exer("29.8")[
"完成引理" 29.5.18 "的证明。"["提示：使用" I w a s a w a "分解"（"命题" 33.4.2 "和引理" 36.2.7）"可能会有所帮助。"]
]

#exer("29.9")[
"如下证明命题" 29.6.9"。设" $F$ "是一个非阿基米德局部域，且" $psi : F arrow.r bb(C)^1$ "是" $F$ "的一个非平凡酉特征标，例如标准酉特征标。对每个" $x in F$"，定义" $psi_x : F arrow.r bb(C)^1$ "为"
$ psi_x(y) = psi(x y) $"。"

(a) "证明" $psi_x$ "仍然是" $F$ "的一个酉特征标，并且" $psi_x$ "是平凡的当且仅当" $x = 0$"。"

(b) "证明"
$ Psi : F arrow.r F^v e e, quad x arrow.r psi_x $
"定义了一个连续的单射群同态。"["提示：回忆" $F^v e e$ "继承了紧开拓扑，因此单位元的邻域基由"
$ { f in F^v e e : f(K) subset.eq V } $
"给出，其中" $K subset.eq F$ "是紧集，"$V subset.eq F^v e e$ "是" $1$ "的一个开邻域。给定这样的" $K,V$"，证明存在" $0$ "的一个开邻域" $U subset.eq F$"，使得对所有" $x in U$ "都有" $x K subset.eq psi^(-1)(V)$"。"]

(c) "证明" $Psi(F)$ "在" $F^v e e$ "中稠密。"["提示：若对所有" $x in F$ "都有" $psi_x(y) = 0$"，则" $y = 0$"。"]

(d) "证明" $Psi^(-1)$ "连续"（"在其像上"）"。"["提示：沿着" (b) "中的相反方向进行。"]

(e) "证明" $Psi(F)$ "是完备的，从而是" $F^v e e$ "的闭子群。得出结论："$Psi$ "是拓扑群的同构。"
]

#exer("29.10")[
"如下完成数域" $F$ "情形下定理" 29.10.20 "的证明。根据" $B'$ "的选取，我们已经证明" $Z_(Phi B)(s)$ "除了" $s = 0,1$ "以外都是全纯的，并且当对某个" $v in Ram(B')$ "有" $q_v^s = q_v^(1/2)$ "时也可能例外。证明通过改变" $B'$ "的选取，"$Z_(Phi B)(s)$ "在" $s = 0, 1/2, 1$ "之外都是全纯的。"
]

#exer("29.11")[
"设" $B$ "是整体域" $F$ "上的一个四元数代数。证明存在紧集" $E subset.eq B$"，使得映射" $B arrow.r B backslash B$ "在" $E$ "上不是单射。"["提示：接受第" 29.3 "节的结果，并取满足" $mu(E) > mu(B backslash B)$ "的" $E$"，然后进行积分。"]
]

#exer("29.12")[
"沿着定理" 29.11.3 "的证明，证明当" $B = M_n(F)$ "时"
$ tau^(1)(B^times backslash B^(1)) = tau^(1)(F^times backslash F^(1)) = zeta_F^*(1) $
"以及"
$ tau_1(B^1 backslash B^1) = 1 $"。"
]

== "习题"

#exer("29.13")[
"本习题假设读者具备代数曲线的一些背景知识，参见例如" S i l v e r m a n [S i l2009, C h a p t e r I I]"；更广泛的综述可参见" R o s e n [R o s2002]"。设" $F$ "是定义在" $bb(F)_q$ "上的曲线" $X$ "的函数域。除子群" $D i v X$ "是由位" $v$ "的集合生成的自由阿贝尔群；它带有次数映射" $deg: D i v X arrow.r bb(Z)$"，其中"
$deg v = [k_v : bb(F)_q]$"，"
"这里" $k_v$ "是" $v$ "处的剩余域。一个非零元素" $f in F^times$ "的除子为"
$d i v f = sum_v op("ord")_v(f)v$"。"
$X$ "上的一个非零亚纯微分" $omega$ "也有除子"
$K := sum_v a_v v$"，"
"其中"
$a_v = op("ord")_v(omega/d t_v)$"，"
"而" $t_v$ "是" $v$ "处的局部参数；我们称" $K$ "为典范除子。给定"
$D = sum_v d_v v in D i v X$"，"
"令"
$cal(L)(D) := product_v frak(p)_v^(-d_v) subset.eq bb(A)_F$"，"
"并令"
$L(D) := cal(L)(D) sect F = { f in F : op("ord")_v(f) ge -d_v }$"，"
"最后令"
$e l l(D) := dim_(bb(F)_q) L(D)$"。定义" $X$ "或" $F$ "的亏格为"
$g := e l l(K) in bb(Z)_(ge 0)$"。"

(a) "证明，"$L(D)$ "的特征函数" $Phi$ "是" $q^(deg D - deg K/2)$ "倍的" $L(K-D)$ "的特征函数。"

(b) "对" $Phi$ "应用泊松求和公式，得到"
$ q^(e l l(D)) = q^(deg D - deg K/2) q^(e l l(K-D)) $"，"
"从而"
$e l l(D) = deg D - 1/2 deg K + e l l(K-D)$"。"

(c) "在" (b) "中代入" $D = 0$"，得到" $L(0) = bb(F)_q$"，即常值函数，并推出"
$deg K = 2g - 2$"。"

(d) "推出黎曼"–"罗赫定理"
#eqn("29.11.10")[$e l l(D) - e l l(K-D) = deg D + 1 - g$]
]

#exer("29.14")[
"证明定理" 29.10.25"。"
]
