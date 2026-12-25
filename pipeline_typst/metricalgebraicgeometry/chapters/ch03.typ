// 第 3 章 计算
#import "../style.typ": *
#import "../figures.typ": *

= 计算

本章研究求解多项式方程组的两种计算方法。$n$ 个变量中的 $m$ 个多项式方程组成的方程组可以写成

#dmath[$ F(x) := mat(f_1 (x); dots.v; f_m (x)) = 0, $]

其中

#dmath[$ f_1, ..., f_m in CC[x] := CC[x_1, ..., x_n]. $]

若 $n = m$，称 $F(x)$ 为*方方程组*。若 $n > m$，称 $F(x)$ 为*欠定的*。若 $n < m$，称 $F(x)$ 为*超定的*。这里，我们主要关注方方程组。

#ex("3.1")[
  上一章考虑了形如 $min_(x in RR^n : g(x) = 0) f(x)$ 的约束优化问题，其中 $f$ 与 $g$ 是 $n$ 个变量 $x = (x_1, ..., x_n)$ 的多项式。为求解该问题，可以计算临界方程

  #dmath[$ g(x) = (partial f)/(partial x_1)(x) + lambda · (partial g)/(partial x_1)(x) = ··· = (partial f)/(partial x_n)(x) + lambda · (partial g)/(partial x_n)(x) = 0 $]

  的解。这是 $n+1$ 个变量 $(x, lambda)$ 中的方方程组，其中 $lambda$ 是 Lagrange 乘子。 ⋄
]

求解方程组 $F(x) = 0$ 意味着计算所有满足 $F(z) = 0$ 的点 $z = (z_1, ..., z_n) in CC^n$。第一步是找到合适的数据结构来表示解。事实上，$F(z) = 0$ 已经由其方程隐式表示。从这种表示中可以读出一些信息。例如，若 $F$ 具有有理系数，并且已知 $F(z) = 0$ 只有有限多个复解，则 $z$ 的每个坐标 $z_i$ 都是代数数。另一方面，更多信息（例如是否存在实解 $z in RR^n$）不能直接从这种隐式表示中获得。

本章的目的是介绍表示多项式方程组解的两种数据结构：第一种是 Gröbner 基，第二种是近似零点。熟悉这些概念的读者可以直接跳到下一章。

#rem("3.2")[
  在第 2 章中，我们为 ED 问题 (2.1) 等优化问题建立了临界方程。本章介绍求解这些方程的方法。多项式优化领域建立在另一种方法之上，即使用基于矩与平方和的松弛，并用半定规划求解。关于多项式优化的入门，可参考著作 [143]。
]

== Gröbner 基

对由指数向量 $alpha = (alpha_1, ..., alpha_n) in NN^n$ 定义的单项式，使用记号 $x^alpha := x_1^(alpha_1) ··· x_n^(alpha_n)$。我们可以把单项式与其指数向量等同。于是 $CC[x]$ 上的*单项式序* $>$ 由 $NN^n$ 上的全序 $>$ 定义，它满足：(1) 若 $alpha > beta$，则对每个 $gamma in NN^n$，有 $alpha + gamma > beta + gamma$；(2) $NN^n$ 的每个非空子集在 $>$ 下都有最小元（参见 [52, 第 2 章 §2, 定义 1]）。

#ex("3.3")[
  $n$ 个变量的单项式集合上的 *Lex（字典）序*定义为：对 $alpha, beta in NN^n$，若 $alpha_j - beta_j > 0$，则 $alpha > beta$，其中 $j := min {i divides alpha_i != beta_i}$ 是 $alpha$ 与 $beta$ 第一个不相等的指标。例如，$x_1^2 x_2 > x_1 x_2 x_3^3$。直观地说，Lex 序把多项式 $f in CC[x]$ 视为关于 $x_1$ 的多项式，其系数是关于 $x_2$ 的多项式，而后者的系数又是关于 $x_3$ 的多项式，依此类推。 ⋄
]

单项式序诱导*首项*的概念。设 $f = c_alpha x^alpha + c_beta x^beta + ··· + c_gamma x^gamma$，其中 $alpha > beta > ··· > gamma$ 且 $c_alpha != 0$。则 $f$ 的首项为 $op("LT")(f) := c_alpha x^alpha$。$CC[x]$ 中理想 $I$ 的*首项理想*定义为

#dmath[$ op("LT")(I) := ⟨{ op("LT")(f) divides f in I \\ {0} }⟩. $]

#defn("3.4", title: [Gröbner 基])[
  固定理想 $I subset CC[x]$ 与单项式序 $>$。有限子集 ${g_1, ..., g_s} subset I$ 是 $I$ 关于 $>$ 的 *Gröbner 基*，如果其首项生成首项理想：

  #dmath[$ ⟨op("LT")(g_1), ..., op("LT")(g_s)⟩ = op("LT")(I). $]
]

若 $G$ 是理想 $I$ 的 Gröbner 基，则 $G$ 生成 $I$，即 $I = ⟨G⟩$。这为“基”这一名称提供了依据，这里“基”意为“生成集”。（见 [52, 第 2 章 §5, 推论 6]。）

下一个例子与 [52, 第 2 章 §8, 例 2] 相同。它说明如何用 Gröbner 基求解多项式方程组。

#ex("3.5")[
  考虑三个变量中三个方程组成的下述方程组：

  #dmath[$ F(x, y, z) = mat(x^2 + y^2 + z^2 - 1; x^2 + z^2 - y; x - z) = 0. $]

  我们使用 Macaulay2 [73] 计算理想 $I = ⟨x^2 + y^2 + z^2 - 1, x^2 + z^2 - y, x - z⟩$ 关于 Lex 序 $x > y > z$ 的 Gröbner 基。代码如下：

  #raw(block: true, lang: "macaulay2", "R = QQ[x, y, z, MonomialOrder => Lex];
f = x^2 + y^2 + z^2 - 1;
g = x^2 + z^2 - y;
h = x - z;
I = ideal {f, g, h};
G = gb I;
gens G")

  由此算出 Gröbner 基 $G = {x - z, y - 2z^2, 4z^4 + 2z^2 - 1}$。由于 $I = ⟨G⟩$，我们可以通过求解 $G$ 给出的方程来求解 $F(x, y, z) = 0$。注意 $G$ 中的第三个多项式只依赖于 $z$，第二个只依赖于 $y$ 与 $z$，第一个只依赖于 $x$ 与 $z$。因此，求解 $F(x, y, z) = 0$ 归结为求解三个一元方程。这给出四个解 $(a, 2a^2, a)$，其中 $a$ 是 $4z^4 + 2z^2 - 1$ 的四个根之一。 ⋄
]

例 3.5 中使用 Lex 序效果很好的原因在于*消元定理*。为陈述它，考虑任意理想 $I subset CC[x]$。对每个 $0 <= j < n$，交 $I_j := I inter CC[x_(j+1), ..., x_n]$ 是多项式子环中的一个理想。它由 $I$ 中只含变量 $x_(j+1), ..., x_n$ 的多项式组成。我们称 $I_j$ 为 $I$ 的第 $j$ 个*消元理想*。下一定理的证明见 [52, 第 3 章 §1, 定理 1]。

#thm("3.6", title: [消元定理])[
  设 $I subset CC[x]$ 是理想，$G$ 是 $I$ 关于 Lex 序 $x_1 > ··· > x_n$ 的 Gröbner 基。则 $G inter CC[x_(j+1), ..., x_n]$ 是 $I$ 的第 $j$ 个消元理想的 Gröbner 基。
]

对我们而言，消元定理最重要的推论是：若多项式方程组 $F(x) = (f_1 (x), ..., f_m (x)) = 0$ 只有有限多个解，则对 $0 <= j < n$，第 $j$ 个消元理想不会为空。因此，我们可以通过计算 Lex 序的 Gröbner 基，再依次求解一元方程来求解 $F(x) = 0$。我们可以通过计算相伴友矩阵的特征值 $lambda$ 来求一元多项式的零点。若 $f(x) = x^d + sum_(i=0)^(d-1) c_i x^i$ 是一元多项式，则 $f(lambda) = 0$ 当且仅当 $lambda$ 是友矩阵

#dmath[$ mat(0, ···, 0, -c_0; 1, ···, 0, -c_1; dots.v, dots.down, dots.v, dots.v; 0, ···, 1, -c_(d-1)) in CC^(d times d) $]

的特征值。

有时我们并不关心 $F(x) = 0$ 的解本身，而只关心解的数目。Gröbner 基自然地携带这一信息：设 $I subset CC[x]$ 是理想，$>$ 是单项式序。回忆若单项式 $x^alpha in.not op("LT")(I)$，则称它为 $I$ 关于 $>$ 的*标准单项式*。下一定理说明如何从 Gröbner 基得到 $F(x) = 0$ 的解数；见 [164, 命题 2.1]。

#prop("3.7")[
  设 $I subset CC[x]$ 是理想，$>$ 是单项式序，$cal(B)$ 是 $I$ 关于 $>$ 的标准单项式集合。则 $cal(B)$ 有限当且仅当 $V(I)$ 有限，并且 $abs(cal(B))$ 等于 $V(I)$ 中计重数的点数。
]

#ex("3.8")[
  在例 3.5 中，有四个标准单项式，即 $1, z, z^2$ 与 $z^3$。这就是方程组 $F(x, y, z) = 0$ 有四个解的原因。我们可以把命题 3.7 视为代数基本定理的 $n$ 维版本，后者说 $d$ 次一元多项式有 $d$ 个零点。 ⋄
]

现在我们已经理解如何用 Gröbner 基求解具有有限多个零点的多项式方程组。那么具有正维分支的簇的方程组又如何呢？在这种情况下，第 $n$ 个消元理想必为零理想。为处理这种情况，可以用理想饱和化去除正维分支。设 $I, J subset CC[x]$ 是两个理想。$I$ 关于 $J$ 的*饱和化*是理想

#eqn("3.1")[$ I : J^infinity := { f in CC[x] divides "存在" ell > 0 "使得对一切" g in J "有" f · g^ell in I }. $]

饱和化是簇层面上去除分支的理想类比。我们有

#eqn("3.2")[$ V(I : J^infinity) = V(I) \\ V(J); $]

见 [52, 第 4 章 §4, 推论 11]。

回忆方方程组 $F(x) = (f_1 (x), ..., f_n (x)) = 0$ 的解称为*正则解*，如果 Jacobian 行列式 $det(partial f_i \/ partial x_j)_(1 <= i, j <= n)$ 在该解处不为零。多项式方程组的方方程组只能有有限多个正则零点，而有限点集是 Zariski 闭的。因此，若用理想 $J = ⟨det(partial f_i \/ partial x_j)⟩$ 对 $I = ⟨f_1, ..., f_n⟩$ 作饱和化，就可以用上述策略求解 $F(x) = 0$。

#ex("3.9")[
  考虑两个变量中两个多项式的下述方程组：

  #dmath[$ F(x, y) = mat((x - 1) · (x - 2) · (x^2 + y^2 - 1); (y - 1) · (y - 3) · (x^2 + y^2 - 1)) = 0. $]

  该方程组有四个正则解，即 $(1, 1), (1, 3), (2, 1), (2, 3)$。此外，方程组有圆周 $x^2 + y^2 - 1$ 作为正维分支。我们使用 Macaulay2 [73] 对 $F$ 生成的理想作饱和化，如下：

  #raw(block: true, lang: "macaulay2", "R = QQ[x, y, MonomialOrder => Lex];
f = (x-1) * (x-2) * (x^2+y^2-1);
g = (y-1) * (y-3) * (x^2+y^2-1);
I = ideal {f, g};
Jac = matrix{{diff(x, f), diff(x, g)}, {diff(y, f), diff(y, g)}};
J = ideal det(Jac);
K = saturate(I,J)")

  这段代码返回理想 $K = ⟨y^2 - 4y + 3, x^2 - 3x + 2⟩$。两个生成元构成 $K$ 的 Gröbner 基，首项分别为 $y^2$ 与 $x^2$。 ⋄
]

下面给出两个关于带参数理想的消元与饱和化的命题，以及一个关于参数理想 Gröbner 基的引理。为此，设 $x = (x_1, ..., x_n)$ 与 $p = (p_1, ..., p_k)$ 是两组变量，并记

#dmath[$ CC[x, p] := CC[x_1, ..., x_n, p_1, ..., p_k]. $]

我们把 $p$ 的坐标 $p_i$ 视为参数。对固定参数向量 $q in CC^k$，考虑满射环同态

#eqn("3.3")[$ phi_q : CC[x, p] -> CC[x], quad f(x; p) |-> f(x; q). $]

#prop("3.10")[
  考虑理想 $I subset CC[x, p]$，设 $G = {g_1, ..., g_s}$ 是 $I$ 关于 Lex 序 $x_1 > ··· > x_n > p_1 > ··· > p_k$ 的 Gröbner 基。对 $1 <= i <= s$ 且 $g_i in.not CC[p]$，把 $g_i$ 写成形式 $g_i = c_i (p) x^(alpha_i) + h_i$，其中 $h_i$ 的所有项在 Lex 序下都严格小于 $x^(alpha_i)$。设 $q in V(I inter CC[p]) subset.eq CC^k$，且对所有 $g_i in.not CC[p]$ 有 $c_i (q) != 0$。则下述集合是理想 $phi_q (I) subset CC[x]$ 的 Gröbner 基：

  #dmath[$ phi_q (G) = { phi_q (g_i) divides g_i in.not CC[p] }. $]
]

#proof[ 例如见 [52, 第 4 章 §7, 定理 2]。  ]

#ex("3.11", title: [再访心脏线])[
  作为例证，固定 $n = k = 2$，设 $I$ 是由三次多项式 (2.4) 与 (2.2) 的行列式生成的理想，其中 $u_1, u_2$ 替换为 $p_1, p_2$。该理想的字典序 Gröbner 基 $G$ 有 15 个元素。15 个首项系数 $c_i (p)$ 相当复杂，其中三个为

  #align(center)[
    #block(width: 96%, par(first-line-indent: 0pt, leading: 0.78em)[#set text(size: 8.7pt)
      $(4 p_1^2 + 4 p_2^2 + 4 p_2 + 1)^2,$ \
      $32 p_2^2 r (3 p_2 + 1)(3 p_2 + 2)^3 (2 p_2 + 1)^3 (4 p_2^2 + 5 p_2 + 2)^3 (1 + p_2)^5,$ \
      $p_1 p_2^2 r (8 p_1^4 + 8 p_1^2 p_2^2 - 10 p_1^2 p_2 - 18 p_2^3 - 7 p_1^2 - 21 p_2^2 - 8 p_2 - 1)(p_1 + p_2 + 1)^3 (p_1 - p_2 - 1)^3,$
    ])
  ]

  其中 $r = 4p^2 + 3$。假设把未知量 $p_1, p_2$ 替换为任意复数 $q_1, q_2$，使得对所有 $i$ 有 $c_i (q_1, q_2) != 0$。则特化 $phi_q (G)$ 仍是具有相同首项的 Gröbner 基。特别地，零点 $(x_1, x_2)$ 的数目（计重数时为六）与参数 $q_1, q_2$ 的选择无关。 ⋄
]

在许多应用中，多项式系统带有非退化约束。这些约束通常表示为多项式不等式 $h != 0$。下面说明在求解多项式系统时如何纳入这种约束。

#prop("3.12")[
  设 $I subset CC[x, p]$ 是理想，$J = ⟨h⟩$ 是同一多项式环中的主理想。设 $u$ 是附加变量，$K := ⟨1 - u · h⟩$。则

  #dmath[$ I : J^infinity = (I + K) inter CC[x, p]. $]

  若 $G$ 是 $I + K$ 关于 Lex 序 $u > x_1 > ··· > x_n > p_1 > ··· > p_k$ 的 Gröbner 基，则 $G inter CC[x, p]$ 是饱和理想 $I : J^infinity$ 的 Gröbner 基。
]

#proof[ 例如见 [52, 第 4 章 §4, 定理 14]。  ]

#ex("3.13")[
  固定例 3.11 中的 $I$。取 $K = ⟨1 - u · h⟩$，其中 $h = x_1 x_2$，因为心脏线 (2.4) 在原点处奇异。Gröbner 基 $G$ 有 27 个元素，但首项系数更友好：$p_1 p_2^5 (p_1 + p_2 + 1)(p_1 - p_2 - 1)$、$p_2^5 (p_2 + 1)^2$、$p_1 p_2^3$、$p_2^2 (9 p_1^4 + p_2^4 + 2 p_2^3 - 9 p_1^2 + p_2^2)$、$p_2^2 (p_2 + 1)$，等等。这些系数非零确保方程组有 3 个复解（计重数）。 ⋄
]

现在把上述技术应用于识别带参数多项式系统的判别式 $Delta$。下述结果在 [23] 中证明。

#lem("3.14")[
  设 $I subset CC[x, p]$ 是理想，$J = ⟨h⟩ subset CC[x, p]$ 是主理想，使得 $(I : J^infinity) inter CC[p] = {0}$。设 ${g_1, ..., g_s}$ 是 $I : J^infinity$ 关于 Lex 序 $x_1 > ··· > x_n > p_1 > ··· > p_k$ 的 Gröbner 基。则存在真子簇 $Delta subset.neq CC^k$，使得对所有 $q in.not Delta$，集合 ${phi_q (g_1), ..., phi_q (g_s)}$ 是 $phi_q (I) : phi_q (J)^infinity$ 的 Gröbner 基，并且 $g_1, ..., g_s$ 的首项在 $q$ 处取值时都不为零。特别地，对所有 $q in.not Delta$，有

  #dmath[$ phi_q (I : J^infinity) = phi_q (I) : phi_q (J)^infinity. $]
]

#proof[
  设 $u$ 为附加变量。如命题 3.12 那样，考虑理想 $K := ⟨1 - u · h⟩$。于是有 $I : J^infinity = (I + K) inter CC[x, p]$。利用假设 $(I : J^infinity) inter CC[p] = {0}$，我们得出

  #eqn("3.4")[$ V((I + K) inter CC[p]) = CC^k. $]

  因此可以对 $I + K$ 应用命题 3.10，而不需要对 $q$ 作任何限制。如命题 3.12 那样，通过令 $u$ 为最大变量来扩充 Lex 序。设 $G := {g_1, ..., g_r}$ 是 $I + K$ 关于该序的 Gröbner 基。由 (3.4)，有 $g_1, ..., g_r in.not CC[p]$。把每个 $g_i$ 写成 $g_i = c_i (p) u^beta x^(alpha_i) + h_i$，其中 $h_i$ 的所有项都严格小于 $u^beta x^(alpha_i)$，并定义超曲面

  #eqn("3.5")[$ Delta := { q in CC^k divides c_1 (q) ··· c_r (q) = 0 }. $]

  现在设 $q in CC^k \\ Delta$。由命题 3.10，集合 $phi_q (G) = {phi_q (g_1), ..., phi_q (g_r)}$ 是理想

  #dmath[$ phi_q (I + K) = phi_q (I) + phi_q (K) = phi_q (I) + (1 - u · phi_q (h)) $]

  的 Gröbner 基。不失一般性，设 $G$ 中前 $s <= r$ 个元素不依赖变量 $u$。定义 $tilde(G) := {g_1, ..., g_s} = G inter CC[x, p]$。由命题 3.12 可知 $tilde(G)$ 是 $I : J^infinity$ 的 Gröbner 基。由于 $q in.not Delta$，$tilde(G)$ 中的首项在 $q$ 处取值时都不为零。因此 $phi_q (tilde(G)) inter CC[x] = phi_q (G) inter CC[x]$。所以由命题 3.12，$phi_q (tilde(G)) = {phi_q (g_1), ..., phi_q (g_s)}$ 是 $phi_q (I) : phi_q (J)^infinity$ 的 Gröbner 基。 
]

我们称 $Delta$ 为对 $(I, h)$ 的*判别式*。式 (3.5) 引出下述结果：

#cor("3.15")[
  固定理想 $I = ⟨f_1, ..., f_n⟩ subset CC[x, p]$ 与 $J = ⟨h⟩ subset CC[x, p]$。引理 3.14 中的判别式 $Delta$ 可通过计算 $I + ⟨1 - u · h⟩$ 关于 $u > x_1 > ··· > x_n > p_1 > ··· > p_k$ 的 Lex Gröbner 基 $G$ 得到。也就是说，$Delta$ 是 $G$ 中首项系数 $c_i (p)$ 的乘积。
]

#ex("3.16", title: [超行列式])[
  设 $k = 8$，$n = 2$，考虑一对一般的双线性方程。它们的理想是 $I = ⟨f_1, f_2⟩$，其中

  #dmath[$ f_1 = p_1 x_1 x_2 + p_2 x_1 + p_3 x_2 + p_4 quad "且" quad f_2 = p_5 x_1 x_2 + p_6 x_1 + p_7 x_2 + p_8. $]

  我们的非退化约束是 $h = partial f_1 \/ partial x_1 · partial f_2 \/ partial x_2 - partial f_1 \/ partial x_2 · partial f_2 \/ partial x_1$。这是 $f_1$ 与 $f_2$ 的 Jacobian 行列式。推论 3.15 中的 Gröbner 基 $G$ 有 11 个元素。最有趣的 Gröbner 基元素的首项系数为

  #align(center)[
    #block(width: 96%, par(first-line-indent: 0pt, leading: 0.78em)[#set text(size: 8.7pt)
      $c(p) = p_1^2 p_8^2 - 2 p_1 p_2 p_7 p_8 - 2 p_1 p_3 p_6 p_8 - 2 p_1 p_4 p_5 p_8 + 4 p_1 p_4 p_6 p_7 + p_2^2 p_7^2 + 4 p_2 p_3 p_5 p_8 - 2 p_2 p_3 p_6 p_7 - 2 p_2 p_4 p_5 p_7 + p_3^2 p_6^2 - 2 p_3 p_4 p_5 p_6 + p_4^2 p_5^2.$
    ])
  ]

  这个系数是判别式 $Delta$ 的主要因子。这个四次多项式是元素为 $p_1, p_2, ..., p_8$ 的 $2 times 2 times 2$ 张量的*超行列式*。 ⋄
]

== 参数延拓定理

本节要证明的定理指出，带参数的方多项式方程组具有一个良定义的次数。该次数是一般参数选择下的复解数目。这个结果就是 Morgan 与 Sommese [135] 提出的*参数延拓定理*。我们将给出一个依赖上一节 Gröbner 基结果的证明。为此，再次考虑多项式环 $CC[x, p] = CC[x_1, ..., x_n, p_1, ..., p_k]$。把 $x$ 解释为变量，$p$ 解释为参数。

#defn("3.17")[
  设 $f_1 (x; p), ..., f_n (x; p) in CC[x, p]$。考虑映射

  #dmath[$ CC^k |-> CC[x]^n, quad p_0 |-> F(x; p_0) = mat(f_1 (x; p_0); dots.v; f_n (x; p_0)). $]

  的像。该像记为 $cal(F) = { F(x; p) divides p in CC^k }$。注意这是一族大小为 $n$ 的方多项式系统。换言之，族 $cal(F)$ 由 $n$ 个变量中的 $n$ 个多项式组成，这些多项式多项式地依赖于 $k$ 个参数。
]

在例 3.11、3.13 与 3.16 中，我们研究了 $n = 2$ 个变量中的多项式系统族，其中参数个数 $k$ 分别为 2、2 与 8。这些族的次数分别为 6、3 与 2。这些次数计算了对一般参数 $p$ 满足所有 $c_i (p) != 0$ 的复零点数目。

现在固定一个依赖于 $k$ 个参数 $p = (p_1, ..., p_k)$ 的族 $cal(F)$。设 $z in CC^n$ 是 $F(x; p) = (f_1 (x; p), ..., f_n (x; p)) in cal(F)$ 对某个特定参数 $p in CC^k$ 的零点。若 Jacobian 行列式 $det(partial f_i \/ partial x_j)_(1 <= i, j <= n)$ 在点 $z$ 处不为零，则称 $z$ 是*正则零点*。下一定理是本节的主要结果。它表明，对几乎所有参数 $p$，正则解的数目相同。

#thm("3.18", title: [参数延拓定理])[
  设 $cal(F)$ 是由 $n$ 个变量中的 $n$ 个多项式组成、依赖于 $k$ 个参数的多项式系统族。对 $p in CC^k$，记 $N(p)$ 为 $F(x; p)$ 的正则零点数目，$N := sup_(p in CC^k) N(p)$。则 $N < infinity$，并且存在真代数子簇 $Delta subset.neq CC^k$（称为系统 $cal(F)$ 的判别式），使得对所有 $p in.not Delta$ 有 $N(p) = N$。
]

#proof[
  我们回顾 [23] 中的证明。另一个证明也可在教材 [161] 中找到。

  设 $cal(F) = {F(x; p) divides p in CC^k}$，其中 $F(x; p) = (f_1 (x; p), ..., f_n (x; p)) in cal(F)$。令

  #dmath[$ I = ⟨f_1, ..., f_n⟩ quad "且" quad J := ⟨det(partial f_i \/ partial x_j)⟩. $]

  若 $N = 0$，则 $cal(F)$ 中没有系统具有正则零点。此时命题成立。现在假设 $N > 0$。由 (3.2)，簇 $V(I : J^infinity)$ 由所有满足 $x$ 是 $F(x; q)$ 的正则零点的对 $(x, q) in CC^n times CC^k$ 组成。因为 $N > 0$，所以有 $V(I : J^infinity) != emptyset$。取 $(x, q) in V(I : J^infinity)$。隐函数定理保证存在 $q$ 的欧几里得开邻域 $U$，使得对所有 $q in U$，$F(x; q)$ 有正则零点。因此，

  #dmath[$ (I : J^infinity) inter CC[p] = {0}, $]

  于是可在我们的情形中应用引理 3.14。

  令 $I_q = phi_q (I)$，$J_q = phi_q (J)$。设 $G = {g_1, ..., g_s}$ 是 $I : J^infinity$ 关于 Lex 序 $x_1 > ··· > x_n > p_1 > ··· > p_k$ 的 Gröbner 基。由引理 3.14，存在真代数子簇 $Delta subset.neq CC^k$，使得 $phi_q (G) = {phi_q (g_1), ..., phi_q (g_s)}$ 是 $I_q : J_q^infinity$ 的 Gröbner 基，且 $g_1, ..., g_s$ 的首项在 $q$ 处取值时都不为零。这意味着 $I_q : J_q^infinity$ 的首项单项式在 $CC^k \\ Delta$ 上为常数。

  考虑标准单项式集合，即不在字典序初始理想中的单项式。记该集合为

  #dmath[$ cal(B)_q := I_q : J_q^infinity "的标准单项式". $]

  我们已经证明 $cal(B)_q$ 在 $CC^k \\ Delta$ 上为常数。另一方面，由 (3.2) 以及有限点集是 Zariski 闭的，有 $V(I : J^infinity) = V(I) \\ V(J)$。命题 3.7 以及正则零点重数为 1 的事实蕴涵：对所有不在判别式 $Delta$ 中的参数 $q$，有 $N(q) = abs(cal(B)_q)$。这表明 $N(q)$ 在 $CC^k \\ Delta$ 上为常数。隐函数定理蕴涵，对每个 $q in CC^k$，存在 $q$ 的欧几里得邻域 $U$，使得对所有 $q' in U$ 有 $N(q) <= N(q')$。由于 $Delta$ 是 $CC^k$ 的真子簇，因而维数更低，所以对 $q in CC^k \\ Delta$，有 $N = N(q) < infinity$。 
]

我们可以用推论 3.15 中的算法计算判别式。然而，这不一定产生具有定理 3.18 中性质的最小超曲面。

不过，当 $F(x; p) = 0$ 对所有参数 $p$ 都有非正则解时，推论 3.15 中的算法仍会返回判别式。基于结式的方法在这种情况下会失败，因为结式将恒为零。下面是一个说明该现象的简单例子。

#ex("3.19")[
  稍作修改例 3.9 中的系统，考虑

  #dmath[$ F(x, y; a) = mat((x - 1) · (x - 2) · (x^2 + y^2 - 1); (y - 1) · (y - a) · (x^2 + y^2 - 1)) = 0, $]

  其中 $a in CC$ 是参数。若 $a in.not {0, 1, plus.minus sqrt(-3)}$，则有 $N = 4$ 个正则解。

  我们用推论 3.15 中的算法计算多项式系统 $F(x, y; a)$ 的判别式。使用 [23] 中的 Macaulay2 代码：

  #raw(block: true, lang: "macaulay2", "R = QQ[u, x, y, a, MonomialOrder => Lex];
f = (x-1) * (x-2) * (x^2+y^2-1);
g = (y-1) * (y-a) * (x^2+y^2-1);
I = ideal {f, g};
Jac = matrix{{diff(x, f), diff(x, g)}, {diff(y, f), diff(y, g)}};
K = ideal {1 - u * det(Jac)};
G = gens gb (I+K);
E = (entries(G))#0;
P = QQ[a][u, x, y, MonomialOrder => Lex];
result = apply(E, t -> leadCoefficient(sub(t, P)));
factor(product result)")

  结果为多项式 $3538944 · a^4 · (a - 1)^4 · (a^2 + 3)^2$。 ⋄
]

#ex("3.20")[
  (2.1) 中 ED 问题的临界方程带有参数 $u$。在许多情形下，临界方程构成方方程组，定理 3.18 适用。次数 $N$ 就是欧几里得距离度。例如，在例 2.3 中，我们有 $n = 3$ 个变量、$k = 3$ 个参数的方方程组，ED 度等于 $N = d_1 d_2 (d_1 + d_2 + 1)$。此时判别式 $Delta$ 是什么？ ⋄
]

#ex("3.21", title: [相切不变量])[
  考虑 $n = 2$ 个变量中的两个一般二次方程。每个方程有六个系数，所以总共有 $k = 12$ 个参数：

  #raw(block: true, lang: "macaulay2", "R = QQ[x,y,a20,a11,a02,a10,a01,a00,b20,b11,b02,b10,b01,b00];
f = a20*x^2 + a11*x*y + a02 * y^2 + a01*x + a10*y + a00;
g = b20*x^2 + b11*x*y + b02 * y^2 + b01*x + b10*y + b00;")

  对一般参数 $q$，字典序标准单项式集合为 $cal(B)_q = {1, y, y^2, y^3}$。因此方程组的解数为 $N = 4$。判别式 $Delta$ 的主要因子是 12 个系数的多项式，称为*相切不变量*（tact invariant）。该多项式可用下述 Macaulay2 代码计算：

  #raw(block: true, lang: "macaulay2", "I = ideal(f, g, diff(x,f)*diff(y,g) - diff(y,f)*diff(x,g));
tact = eliminate({x,y}, I)")

  相切不变量的次数为 12，是 3210 个单项式之和。另见 [156, §96]。 ⋄
]

== 多项式同伦延拓

在 3.1 节中，我们已经看到如何用 Gröbner 基把求解 $F(x) = 0$ 归约为依次计算一元多项式的零点。另一种方法是*多项式同伦延拓*（PHC）。这是一种计算方多项式方程组正则零点的数值方法。Sommese 与 Wampler 的教材 [161] 详细介绍了多项式同伦延拓理论。还可参考综述文章 [15]。这一学科领域称为*数值代数几何*，本节给出闪电式入门。

多项式同伦延拓的目标是计算近似零点。下述定义可追溯到 Smale（见 [21, §8, 定义 1]）。它建立在数值分析中的 Newton 法之上。

#defn("3.22", title: [近似零点])[
  设 $F(x)$ 是 $n$ 个变量中的方多项式方程组，记 $J_F (x)$ 为其（方）Jacobian 矩阵。若从 $z_0 := z$ 出发的 Newton 迭代序列

  #dmath[$ z_(k+1) := z_k - J_F (z_k)^(-1) F(z_k) $]

  收敛到 $F$ 的一个零点，则称点 $z in CC^n$ 为 $F$ 的*近似零点*。
]

多项式系统 $F$ 的近似零点 $z$ 在精确意义下接近真实零点 $x$。对 $z$ 应用 Newton 算子，我们可以任意接近 $x$。我们可以把 $x$ 逼近到任意所需精度。

设我们要解的方程组为 $F(x) = 0$。同伦延拓的思想是找到族 $cal(F)$ 与参数 $p, q in CC^k$，使得 $F(x) = F(x; p)$，且 $G(x) := F(x; q)$ 是一个解已知或可用其他方法计算的系统。对 $CC^k$ 中从 $gamma(1) = q$ 到 $gamma(0) = p$ 的分段光滑路径 $gamma(t)$，定义*参数同伦*

#dmath[$ H(x, t) := F(x; gamma(t)), $]

并沿同伦 $H$ 把 $F(x; q) = 0$ 的解追踪到 $F(x; p) = 0$。这种追踪涉及一个常微分方程（ODE）。也就是说，我们用数值算法求解 ODE 初值问题

#eqn("3.6")[$ (d)/(d x) H(x, t) (d x)/(d t) + (d)/(d t) H(x, t) = 0, quad x(1) = z. $]

这里初值 $z$ 是 $G(x)$ 的零点。在此设置中，$G(x) = F(x; q)$ 称为*起始系统*，$F(x) = F(x; p)$ 称为*目标系统*。数值求解器的输出就是 $F(x)$ 的近似零点。在实现中，常使用分段线性路径，如下所述。

#rem("3.23")[
  (3.6) 中的左因子 $(d)/(d x) H(x, t)$ 是 $n times n$ Jacobian 矩阵。在整个追踪过程中，该矩阵可逆至关重要。几何上，这意味着我们的路径必须远离多项式系统的判别式 $Delta$。这是可能的，因为 $Delta$ 是参数空间 $CC^k$ 的真子簇。$Delta$ 在实数域 $RR$ 上的维数是偶数，且小于环境空间 $RR^(2k) = CC^k$ 的实维数 $2k$。这确保空间 $CC^k \\ Delta$ 连通。
]

有若干个基于同伦延拓求解多项式系统的软件包。本书使用软件 HomotopyContinuation.jl [31]。

#ex("3.24")[
  求解例 3.5 中的多项式方程组。回忆这些方程为 $x^2 + y^2 + z^2 - 1 = x^2 + z^2 - y = x - z = 0$。

  以下是 HomotopyContinuation.jl 所基于的编程语言 Julia [20] 中的命令：

  #raw(block: true, lang: "julia", "using HomotopyContinuation
@var x y z;
f = x^2 + y^2 + z^2 - 1;
g = x^2 + z^2 - y;
h = x - z;
F = System([f; g; h], variables = [x; y; z]);
solve(F)")

  这段代码返回四个解（这里只显示 4 位有效数字）：

  #dmath[$ (0.556, 0.618, 0.556), quad (0.556 i, -1.618, 0.556 i), quad (-0.556, 0.618, -0.556), quad (-0.556 i, -1.618, -0.556 i). $]

  这些是例 3.5 中解的数值近似。 ⋄
]

#rem("3.25")[
  HomotopyContinuation.jl 的能力已在例 2.7 中展示：我们求解了一些完全交上 ED 问题的临界方程。
]

#rem("3.26")[
  数值计算不是精确计算，因此可能产生误差。多项式同伦延拓（PHC）也是如此。不过，可以对 PHC 的输出进行认证。认证意味着我们获得一个计算机证明，证明我们确实计算出了一个近似零点。认证方法有多种。当前的实现有 [30, 83, 122]。
]

下一定理解释多项式同伦延拓为何有效，以及 (3.6) 中的初值问题何时是适定的。其证明关键依赖于参数延拓定理（定理 3.18）以及注记 3.23 中的连通性结果。

#prop("3.27")[
  设 $cal(F)$ 是带 $k$ 个参数的多项式系统族。设 $N >= 2$，$Delta$ 如定理 3.18 中所述。给定 $q in CC^k \\ Delta$ 与 $p in CC^k$，对几乎所有 $p_"divides" in CC^k$ 的选择，分段线性路径

  #dmath[$ gamma(t) = cases((2t - 1) q + 2(1 - t) p_"divides" & "若" 1/2 <= t <= 1, 2t p_"divides" + (1 - 2t) p & "若" 0 < t <= 1/2) $]

  满足：

  (a) $gamma((0, 1]) inter Delta = emptyset$。

  (b) 同伦 $H(x, t) := F(x; gamma(t))$ 定义了 $N$ 条光滑曲线 $x(t)$，具有性质：对 $0 < t <= 1$ 有 $H(x(t), t) = 0$。这些曲线称为*解路径*。

  (c) 当 $t -> 0$ 时，解路径的极限包含 $F(x; p) = 0$ 的所有正则解。

  (d) 若进一步有 $gamma(0) in.not Delta$，则每条解路径 $x(t)$ 在 $t -> 0$ 时收敛到 $F(x; p)$ 的一个正则零点。
]

#proof[
  因为 $N >= 2$，判别式 $Delta subset.neq CC^k$ 是真复子簇。因此 $Delta$ 的复余维至少为 1，从而实余维至少为 2。这是对注记 3.23 的重述。它蕴涵，对一般参数 $p_"divides" in CC^k$，路径 $gamma(t)$ 在 $t in (0, 1]$ 时不与 $Delta$ 相交。这证明了第一项。

  因为 $q = gamma(1) in.not Delta$，隐函数定理保证存在 $q$ 的欧几里得邻域 $U_0 subset CC^k$ 及光滑解映射 $s_0 : U_0 -> CC^n$，使得对所有 $p in U_0$ 有 $F(s_0 (p), p) = 0$。令

  #dmath[$ t_0 := min { t in [0, 1] divides gamma(t) in overline(U_0) }, $]

  其中 $overline(U_0)$ 是 $U_0$ 的欧几里得闭包。若 $t_0 > 0$，则 $gamma(t_0) in.not Delta$，我们可以对新的起始系统 $F(x; gamma(t_0))$ 重复该构造。最终，我们得到开覆盖

  #dmath[$ (0, 1] = union_(i in I) U_i, $]

  其中 $I$ 为某个指标集，以及光滑解映射 $s_i : U_i -> CC^n$。取关于该覆盖的单位分解 $(rho_i (t))_(i in I)$（见 [121, 第 2 章]），令

  #dmath[$ x(t) := sum_(i in I) rho_i (t) · (s_i compose gamma)(t), quad t in (0, 1]. $]

  路径 $x(t)$ 光滑且满足 $H(x(t), t) = 0$。此外，当 $t -> 0$ 时，解路径 $x(t)$ 要么收敛到一点 $z$，要么以 $norm(x_i (t)) -> infinity$ 发散。在第一种情形下，由连续性，$z$ 是 $F(x, gamma(0)) = F(x, p)$ 的零点，但它不一定是正则的。

  由定理 3.18，系统 $F(x; q)$ 有 $N$ 个正则零点。上述构造给出 $N$ 条解路径 $x_1 (t), ..., x_N (t)$。光滑性蕴涵，对所有 $t in (0, 1]$ 及 $i != j$，有 $x_i (t) != x_j (t)$。这证明了第二项。此外，对 $F(x; q)$ 的每个正则零点，我们也找到一个（局部）解映射，它恰好连接到光滑路径 $x_1 (t), ..., x_N (t)$ 中的一条。这蕴涵第三和第四项。 
]

#cor("3.28")[
  $n$ 个变量中的 $n$ 个多项式 $F(x) = (f_1 (x), ..., f_n (x))$（其中 $d_i = deg f_i$）组成的一般系统在 $CC^n$ 中有

  #dmath[$ N = d_1 ··· d_n $]

  个孤立零点。（数 $d_1 ··· d_n$ 称为 $F$ 的 *Bézout 数*。）
]

#proof[
  考虑满足 $d_i = deg f_i$ 的多项式系统族 $cal(F)_"Bézout"$，其中 $F(x) = (f_1 (x), ..., f_n (x))$。参数是多项式 $f_1, ..., f_n$ 的系数。这里可以使用起始系统

  #dmath[$ G(x) = mat(x_1^(d_1) - 1; dots.v; x_n^(d_n) - 1). $]

  该系统有 $d_1 ··· d_n$ 个不同复零点，即 $(xi_1^(k_1), ..., xi_n^(k_n))$，其中 $xi_i := exp(2 pi sqrt(-1) \/ d_i)$ 是 $d_i$ 次单位根，$k_i$ 从 1 到 $d_i$。称 $G(x)$ 为*全次数起始系统*。它的所有零点都是正则的，并且在无穷远处没有零点。结合命题 3.27，这蕴涵系统 $G(x)$ 在 $cal(F)_"Bézout"$ 中具有最大数目的正则零点 $N = d_1 ··· d_n$。 
]

#rem("3.29")[
  推论 3.28 只断言：对判别式之外的系统，解的数目等于 $d_1 ··· d_n$。Bézout 定理的完整版本也适用于系统 $F in Delta$，它断言计重数的零点数目为 $d_1 ··· d_n$。推论 3.28 并未证明这个完整版本。
]

推论 3.28 蕴涵，对具有固定次数模式的多项式系统族，可以使用全次数起始系统进行同伦延拓。

#ex("3.30")[
  例 3.24 中的系统 $F(x, y, z) = (x^2 + y^2 + z^2 - 1, x^2 + z^2 - y, x - z)$ 由次数为 $d_1 = 2$、$d_2 = 2$、$d_3 = 1$ 的三个多项式组成。$F$ 的零点数目是 Bézout 数 $N = d_1 · d_2 · d_3 = 4$。在 HomotopyContinuation.jl [31] 中，可以通过设置下述标志使用全次数起始系统：

  #raw(block: true, lang: "julia", "solve(F; start_system = :total_degree)")

  HomotopyContinuation.jl 中的默认选项是多面体同伦。此时起始系统由 Newton 多胞形构造，并服从混合体积。 ⋄
]

下面介绍稀疏系统、其混合体积以及多面体同伦。

#ex("3.31")[
  设 $A subset NN^n$ 是有限集，记 $cal(F)_A := { sum_(alpha in A) c_alpha x^alpha divides c_alpha in CC }$。$cal(F)_A$ 中的元素称为*稀疏多项式*，因为只有指数向量在 $A$ 中的单项式出现。对有限子集 $A_1, ..., A_n subset NN^n$，考虑族

  #dmath[$ cal(F)_"sparse" := cal(F)_(A_1) times ··· times cal(F)_(A_n). $]

  该族中的参数是 $cal(F)_"sparse"$ 中一个系统的 $n$ 个稀疏多项式的系数。对 $1 <= i <= n$，设 $P_i$ 是 $A_i$ 的凸包。多胞形 $P_i$ 是 $cal(F)_(A_i)$ 中稀疏多项式的 *Newton 多胞形*。记 $op("MV")(P_1, ..., P_n)$ 为这 $n$ 个多胞形的混合体积。BKK 定理 [19] 断言，一般 $F in cal(F)_"sparse"$ 在环面 $(CC^*)^n$ 中有 $op("MV")(P_1, ..., P_n)$ 个零点。假设这样的 $F$ 只有非零坐标的零点，则 $cal(F)_"sparse"$ 中正则零点的最大数目因此为

  #dmath[$ N = op("MV")(P_1, ..., P_n). $]

  若支撑集 $A_i$ 全都相同，则只有一个 Newton 多胞形。记它为 $P := P_1 = ··· = P_n$。在这种实践中经常出现的情形下，混合体积 $op("MV")(P, ..., P)$ 等于 $P$ 的体积的 $n!$ 倍。这个乘积是非负整数，称为 $P$ 的*归一化体积*。因此，对非混合方系统，BKK 界就是 Newton 多胞形的归一化体积。 ⋄
]

#rem("3.32")[
  文章 [98] 引入了一种计算 $cal(F)_"sparse"$ 显式起始系统的组合算法，称为*多面体起始系统*。另见 [15, 第 3 节]。使用多面体起始系统是 HomotopyContinuation.jl 中的默认选项。
]

我们以对两个变量中两个二次方程的简要讨论结束本章。一般系统出现在例 3.21 中，我们计算了作为判别式的相切不变量。相切不变量非零确保两个方程有四个不同复解。假设我们从全次数起始系统 $x_1^2 = x_2^2 = 1$ 开始，它有四个解 $(plus.minus 1, plus.minus 1)$。命题 3.27 中的同伦保证找到我们想解的系统的四个解。

相反，假设现在两个方程是稀疏的，系统具有形式

#dmath[$ F(x, y) = mat(a + b x + c y + d x y; alpha + beta x + gamma y + delta x y) in cal(F)_"sparse". $]

这里 $p = (a, b, c, d, alpha, beta, gamma, delta) in CC^8$ 是参数向量。$F(x, y)$ 中的两个多项式具有相同的 Newton 多胞形 $P$，即单位正方形。单位正方形的归一化体积等于 $op("MV")(P) = 2$。因此 BKK 定理告诉我们，对一般参数 $p in CC^8$，$F(x, y) = 0$ 有 $N = 2$ 个解。

全次数起始系统 $x_1^2 = x_2^2 = 1$ 不适合稀疏族 $F(x, y)$，因为它有太多解。两个起始解 $(plus.minus 1, plus.minus 1)$ 在同伦运行时会导向发散路径。相反，多面体起始系统 [98] 恰好有两个解。多面体起始系统通过把正方形 $P$ 分成两个归一化面积均为 1 的三角形得到。当判别式在 $p$ 处不为零时，$F(x, y)$ 的两个零点是不同的。系统 $F(x, y)$ 的判别式是格式为 $2 times 2 times 2$ 的超行列式，我们在例 3.16 中已见过它。换言之，两个稠密二次曲线的相切不变量如今由我们的超行列式扮演。更大张量的超行列式以及张量的谱理论将在第 12 章重点介绍。
