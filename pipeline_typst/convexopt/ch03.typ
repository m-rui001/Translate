// 第 3 章 原–对偶分裂方法
#import "style.typ": *

#counter(math.equation).update(0)
#counter("example").update(0)

= 原–对偶分裂方法

本章介绍推导一系列原–对偶方法的技巧；这些方法显式地维护并更新原变量与对偶变量。§2.7.2 的分裂方法局限于形如极小化 $f(x) + g(x)$ 或 $f(x) + g(x) + h(x)$ 的优化问题。本章的原–对偶方法可以求解更广泛的问题，并能以很高的自由度利用问题结构。

利用我们给出的技巧，可以把范围广泛的经典与现代方法归约为其他方法的实例，而这些方法我们已经建立过收敛性。这些联系中有许多远非显然，事实上它们是在原方法发表数年之后才被发现的。然而验证起来很直接；一旦完成归约，收敛分析就只剩下记账式的核对。

对许多方法，我们给出多种推导。例如，我们把 PDHG 推导为变度量 PPM、利用 BCV 技巧推导，以及作为线性化 ADMM 的实例。不同推导提供了相关而又有区别的解释，并揭示了各种原–对偶方法之间紧密的联系。

== 下确界后复合技巧

下确界后复合技巧利用我们即将定义的下确界后复合 $A □ f$，把形如

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^p) f(x) + dots.c quad "s.t." quad A x + dots.c$))

的线性约束问题改写为不含约束的等价形式

#align(center, math.equation(block: true, numbering: none, $argmin_(z in RR^n) (A □ f)(z) + dots.c,$))

然后应用 §2.7.2 的基本分裂。

*下确界后复合。* 给定 $RR^n$ 上的函数 $f$ 与矩阵 $A in RR^(m times n)$，定义 $RR^m$ 上的函数 $A □ f$ 为

#align(center, math.equation(block: true, numbering: none, $(A □ f)(z) = inf_(x in {x | A x = z}) f(x).$))

这称为 $f$ 经 $A$ 的下确界后复合，或 $f$ 在 $A$ 下的像。若 $f$ 是 CCP 函数且 $R(A^top) inter ri dom f^* != emptyset$，则 $A □ f$ 是 CCP 函数。

下确界后复合的出现源于公式

$ (A □ f)^*(u) = f^*(A^top u), $ <eq-inf-post>

它来自

#align(center, math.equation(block: true, numbering: none, $(A □ f)^*(u) = sup_(z in RR^m) (⟨u, z⟩ - inf_(x in RR^n) (f(x) + delta_({x | A x = z})(x))) \
  = - inf_(z in RR^m) (-⟨u, z⟩ + inf_(x in RR^n) (f(x) + delta_({x | A x = z})(x))) \
  = - inf_(x in RR^n, z in RR^m) (f(x) + delta_({x | A x = z})(x) - ⟨u, z⟩) \
  = - inf_(x in RR^n) {f(x) - ⟨u, A x⟩} = f^*(A^top u).$))

若 $R(A^top) inter ri dom f^* != emptyset$，则

$ cases(x in argmin_x (f(x) + 1/2 norm(A x - y)^2), z = A x) <==> z = Prox_(A □ f)(y), $ <eq-prox-infpost>

且左端的 argmin 存在。（argmin 中的 $x$ 可能不唯一，但 $z = A x$ 唯一。）证明见习题 3.1。

*交替方向乘子法（ADMM）。* 设 $f$ 与 $g$ 是 CCP 函数，$A in RR^(n times p)$，$B in RR^(n times q)$，$c in RR^n$。考虑原问题

$ argmin_(x in RR^p, y in RR^q) f(x) + g(y) quad "s.t." quad A x + B y = c $ <eq-admm-primal>

与对偶问题

$ argmax_(u in RR^n) -f^*(-A^top u) - g^*(-B^top u) - c^top u, $ <eq-admm-dual>

它们由 Lagrangian

$ L(x, y, u) = f(x) + g(y) + ⟨u, A x + B y - c⟩ $ <eq-admm-L>

生成。假设正则性条件

$ R(A^top) inter ri dom f^* != emptyset; quad R(B^top) inter ri dom g^* != emptyset. $ <eq-admm-reg>

我们将使用增广 Lagrangian：

$ L_rho (x, y, u) = f(x) + g(y) + ⟨u, A x + B y - c⟩ + rho/2 norm(A x + B y - c)^2. $ <eq-admm-aug>

原问题 (3.3) 等价于

#align(center, math.equation(block: true, numbering: none, $argmin_(z in RR^n) underbrace((A □ f)(z), = tilde(f)(z)) + underbrace((B □ g)(c - z), = tilde(g)(z)),$))

它正是所需的形式。我们对等价的原问题应用 DRS。关于 $1\/2 bb(I) + 1\/2 bb(R)_(alpha^(-1) partial tilde(f)) bb(R)_(alpha^(-1) partial tilde(g))$ 的 FPI 为

#align(center, math.equation(block: true, numbering: none, $z^(k+1\/2) = Prox_(alpha^(-1) tilde(g))(zeta^k); quad z^(k+1) = Prox_(alpha^(-1) tilde(f))(2 z^(k+1\/2) - zeta^k); quad zeta^(k+1) = zeta^k + z^(k+1) - z^(k+1\/2).$))

我们引入并代换由 $z^(k+1\/2) = c - B y^(k+1)$、$z^(k+1) = A x^(k+2)$、$zeta^k = alpha^(-1) u^k + A x^(k+1)$ 隐式定义的变量 $x^k$、$y^k$、$u^k$，并利用 (3.2) 得

#align(center, math.equation(block: true, numbering: none, $y^(k+1) in argmin_y {g(y) + ⟨u^k, A x^(k+1) + B y - c⟩ + alpha/2 norm(A x^(k+1) + B y - c)^2}; \
  x^(k+2) in argmin_x {f(x) + ⟨u^(k+1), A x + B y^(k+1) - c⟩ + alpha/2 norm(A x + B y^(k+1) - c)^2}; \
  u^(k+1) = u^k + alpha (A x^(k+1) + B y^(k+1) - c).$))

调整更新次序以得到正确的依赖关系，得

#align(center, math.equation(block: true, numbering: none, $x^(k+1) in argmin_x {f(x) + ⟨u^k, A x + B y^k - c⟩ + alpha/2 norm(A x + B y^k - c)^2}; \
  y^(k+1) in argmin_y {g(y) + ⟨u^k, A x^(k+1) + B y - c⟩ + alpha/2 norm(A x^(k+1) + B y - c)^2}; \
  u^(k+1) = u^k + alpha (A x^(k+1) + B y^(k+1) - c).$))

利用增广 Lagrangian（见例 1.11），可以把更新更简洁地写成

#counter(math.equation).step()
#subeq("(3.8a)")[$ x^(k+1) in argmin_x L_alpha (x, y^k, u^k) $]
#subeq("(3.8b)")[$ y^(k+1) in argmin_y L_alpha (x^(k+1), y, u^k) $]
#subeq("(3.8c)")[$ u^(k+1) = u^k + alpha (A x^(k+1) + B y^(k+1) - c). $]

该方法称为交替方向乘子法（ADMM）。

至此，我们已经完成了收敛分析的核心：把 ADMM 归约为应用于 (3.3) 的一个等价变换的 DRS 实例。剩下的只是记账，即检查必要条件是否满足，并把 DRS 的收敛性翻译为 ADMM 的收敛性。

*收敛性分析。* 当把 DRS 应用于凸优化时，我们需要针对某个特定 Lagrangian 定义的完全对偶来保证收敛。在目前的情形中，我们需要完全对偶的 Lagrangian 并不是 $L$。

应用于等价原问题的 DRS 要求下面两问题之间完全对偶：

#align(center, math.equation(block: true, numbering: none, $argmin_(z in RR^n) underbrace((A □ f)(z), = tilde(f)(z)) + underbrace((B □ g)(c - z), = tilde(g)(z))$))

与

#align(center, math.equation(block: true, numbering: none, $argmax_(u in RR^n) -f^*(-A^top u) - g^*(-B^top u) - c^top u,$))

它们由 Lagrangian

#align(center, math.equation(block: true, numbering: none, $tilde(L)(z, u) = (A □ f)(z) + ⟨z, u⟩ - g^*(-B^top u) - c^top u$))

生成。

若原问题与对偶问题有解 $(x^?, y^?)$ 与 $u^?$ 且强对偶成立，则由 $tilde(L)(z, u)$ 生成的等价原问题与对偶问题有解 $A x^?$ 与 $u^?$ 且强对偶成立。换言之，原问题的完全对偶蕴涵等价问题的完全对偶。完全对偶蕴涵采用 DRS 的 FPI 收敛，这翻译为如下收敛结果：

若 (3.3) 与 (3.4) 之间完全对偶成立、正则性条件 (3.6) 成立且 $alpha > 0$，则 ADMM 良定义，$A x^k -> A x^?$，且 $B y^k -> B y^?$。

*正则性条件。* 所假设的正则性条件 (3.6) 有两个作用：确保 $A □ f$ 与 $B □ g$ 是 CCP 函数，并确保定义迭代的极小点存在。（把 DRS 应用于非 CCP（但凸）的函数可能遭遇病态情形。）虽然 (3.6) 是确保我们分析有效的一个充分条件，但它并非必要。进一步的讨论见文献注记、习题 3.1 以及 §8。

== 对偶化技巧

对偶化技巧是把基本分裂应用于对偶问题。某些带线性等式约束的原问题，其对偶问题已经具有极小化 $tilde(f)(u) + tilde(g)(u)$ 的形式。我们已经在乘子法的推导中见过这一技巧。

*交替方向乘子法（ADMM）。* 利用对偶化技巧，我们给出 ADMM 的另一种推导与分析。再次考虑由 Lagrangian (3.5) 生成的问题 (3.3) 与 (3.4)。对对偶问题应用 DRS。写 $tilde(f)(u) = f^*(-A^top u)$ 与 $tilde(g)(u) = g^*(-B^top u) + c^top u$，关于 $1\/2 bb(I) + 1\/2 bb(R)_(alpha partial tilde(f)) bb(R)_(alpha partial tilde(g))$ 的 FPI 为

#align(center, math.equation(block: true, numbering: none, $mu^(k+1\/2) = bb(J)_(alpha partial tilde(g))(psi^k); quad mu^(k+1) = bb(J)_(alpha partial tilde(f))(2 mu^(k+1\/2) - psi^k); quad psi^(k+1) = psi^k + mu^(k+1) - mu^(k+1\/2).$))

利用 (2.6) 与 (2.8)，更显式地写出预解式求值：

#align(center, math.equation(block: true, numbering: none, $tilde(y)^(k+1) in argmin_y {g(y) + ⟨psi^k - alpha c, B y⟩ + alpha/2 norm(B y)_2^2}; quad mu^(k+1\/2) = psi^k + alpha (B tilde(y)^(k+1) - c); \
  tilde(x)^(k+1) in argmin_x {f(x) + ⟨psi^k + 2 alpha (B tilde(y)^(k+1) - c), A x⟩ + alpha/2 norm(A x)_2^2}; quad mu^(k+1) = psi^k + alpha A tilde(x)^(k+1) + 2 alpha (B tilde(y)^(k+1) - c); \
  psi^(k+1) = psi^k + alpha (A tilde(x)^(k+1) + B tilde(y)^(k+1) - c).$))

消去 $mu^(k+1\/2)$ 与 $mu^(k+1)$，因为它们不再有显式依赖。整理得

#align(center, math.equation(block: true, numbering: none, $tilde(y)^(k+1) in argmin_y {g(y) + ⟨psi^k - alpha A tilde(x)^k, B y⟩ + alpha/2 norm(A tilde(x)^k + B y - c)_2^2}; \
  tilde(x)^(k+1) in argmin_x {f(x) + ⟨psi^k + alpha (B tilde(y)^(k+1) - c), A x⟩ + alpha/2 norm(A x + B tilde(y)^(k+1) - c)_2^2}; \
  psi^(k+1) = psi^k + alpha (A tilde(x)^(k+1) + B tilde(y)^(k+1) - c).$))

接下来代换 $u^k = psi^k - alpha A tilde(x)^k$：

#align(center, math.equation(block: true, numbering: none, $tilde(y)^(k+1) in argmin_y {g(y) + ⟨u^k, B y⟩ + alpha/2 norm(A tilde(x)^k + B y - c)_2^2}; \
  tilde(x)^(k+1) in argmin_x {f(x) + ⟨u^(k+1), A x⟩ + alpha/2 norm(A x + B tilde(y)^(k+1) - c)_2^2}; \
  u^(k+1) = u^k + alpha (A tilde(x)^k + B tilde(y)^(k+1) - c).$))

最后交换 $u^(k+1)$ 与 $tilde(x)^(k+1)$ 更新的次序以得到正确的依赖关系，并代换 $x^(k+1) = tilde(x)^k$、$y^k = tilde(y)^k$，恢复出 ADMM：

#align(center, math.equation(block: true, numbering: none, $x^(k+1) in argmin_x L_alpha (x, y^k, u^k); quad y^(k+1) in argmin_y L_alpha (x^(k+1), y, u^k); quad u^(k+1) = u^k + alpha (A x^(k+1) + B y^(k+1) - c).$))

若完全对偶、(3.6) 与 $alpha > 0$ 成立，则 $u^k -> u^?$、$A x^k -> A x^?$ 且 $B y^k -> B y^?$。

*收敛性分析。* §3.1 先前的分析已经确立了 $A x^k -> A x^?$ 与 $B y^k -> B y^?$。由于 $mu^(k+1\/2) -> u^?$，这蕴涵 $psi^k -> u^? + alpha A x^?$。因此我们得出 $u^k -> u^?$。

*交替极小化算法（AMA）。* 再次考虑由 Lagrangian (3.5) 生成的问题 (3.3) 与 (3.4)。同样，对偶问题 (3.4) 为

#align(center, math.equation(block: true, numbering: none, $argmax_(u in RR^n) -underbrace(f^*(-A^top u), = tilde(f)(u)) - underbrace((g^*(-B^top u) + c^top u), = tilde(g)(u)).$))

我们进一步假设 $f$ 是 $mu$-强凸的。这蕴涵 $f^*(-A^top u)$ 是 $(lambda_max(A^top A)\/mu)$-光滑的。假设正则性条件 (3.6)。

我们对对偶问题应用 FBS。关于 $(bb(I) + alpha partial tilde(g))^(-1)(bb(I) - alpha nabla tilde(f))$ 的 FPI 为

#align(center, math.equation(block: true, numbering: none, $u^(k+1\/2) = u^k - alpha nabla tilde(f)(u^k); quad u^(k+1) = (I + alpha partial tilde(g))^(-1)(u^(k+1\/2)).$))

利用 (2.2)、(2.6) 与 (2.8)，并假设 $R(B) inter ri dom g^* != emptyset$，把迭代写成

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = argmin_x (f(x) + ⟨u^k, A x⟩); quad u^(k+1\/2) = u^k + alpha A x^(k+1); \
  y^(k+1) in argmin_y {g(y) + ⟨u^(k+1\/2) - alpha c, B y⟩ + alpha/2 norm(B y)^2}; quad u^(k+1) = u^(k+1\/2) + alpha B y^(k+1) - alpha c.$))

消去 $u^(k+1\/2)$，并利用 Lagrangian (3.5) 与增广 Lagrangian (3.7)，把迭代写成

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = argmin_x L(x, y^k, u^k); quad y^(k+1) in argmin_y L_alpha (x^(k+1), y, u^k); quad u^(k+1) = u^k + alpha (A x^(k+1) + B y^(k+1) - c).$))

该方法称为交替极小化算法（AMA）或对偶邻近梯度法。若完全对偶、(3.6) 的正则性条件、$f$ 的 $mu$-强凸性以及 $alpha in (0, 2 mu \/ lambda_max(A^top A))$ 成立，则 $u^k -> u^?$、$x^k -> x^?$ 且 $B y^k -> B y^?$。

*收敛性分析。* 在所述假设下，FBS 的收敛性告诉我们 $u^k -> u^?$。由于 $(x^?, y^?, u^?)$ 是鞍点，有 $x^? = argmin_x L(x, y^?, u^?)$，这蕴涵 $0 in partial f(x^?) + A^top u^?$，进而蕴涵 $x^? = nabla f^*(-A^top u^?)$。由于 $x^(k+1) = nabla f^*(-A^top u^k)$，且 $nabla f^*$ 是连续算子，$u^k -> u^?$ 蕴涵 $x^k -> x^?$。最后，$u^k -> u^?$ 蕴涵 $u^(k+1) - u^k -> 0$，进而蕴涵 $A x^(k+1) + B y^(k+1) - c -> 0$。结合 $x^k -> x^?$ 即得 $B y^k -> B y^?$。

== 变度量技巧

在 §3.1 与 §3.2 中，我们把给定的优化问题变换为另一个等价优化问题并应用分裂。在接下来的两节中，我们把分裂应用于鞍次微分。

本节介绍变度量技巧。其关键洞见是：使用变度量 PPM 或变度量 FBS，并精心选择度量 $M$ 以消去某些项，从而简化更新。

*PDHG。* 设 $f$ 与 $g$ 是 CCP 函数，$A in RR^(m times n)$。考虑由 Lagrangian (1.8) $L(x, u) = f(x) + ⟨u, A x⟩ - g^*(u)$ 生成的问题对 (1.9) 与 (1.10)：

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) f(x) + g(A x), quad argmax_(u in RR^m) -f^*(-A^top u) - g^*(u).$))

我们对鞍次微分

#align(center, math.equation(block: true, numbering: none, $partial L(x, u) = mat(A^top x, 0; -A, 0) vec(x, u) + vec(partial f(x), partial g^*(u))$))

应用变度量 PPM。矩阵

$ M = mat((1\/alpha)I, -A^top; -A, (1\/beta)I) $ <eq-pdhg-M>

在 $alpha, beta > 0$ 且 $alpha beta lambda_max(A^top A) < 1$ 时满足 $M succ 0$。

关于 $(M + partial L)^(-1) M$ 的 FPI 为

#align(center, math.equation(block: true, numbering: none, $vec(x^(k+1), u^(k+1)) = mat((1\/alpha)I, 0; -2A, (1\/beta)I)^(-1) (vec(partial f, partial g^*) + mat((1\/alpha)x^k - A^top u^k, -A x^k + (1\/beta)u^k)),$))

它等价于

#align(center, math.equation(block: true, numbering: none, $mat((1\/alpha)I, 0; -2A, (1\/beta)I) vec(x^(k+1), u^(k+1)) + vec(partial f(x^(k+1)), partial g^*(u^(k+1))) ∋ mat((1\/alpha)x^k - A^top u^k, -A x^k + (1\/beta)u^k).$))

由于预解式的线性系统是下三角的，我们可以由上方包含式算出 $x^(k+1)$，再把 $x^(k+1)$ 代入下方包含式算出 $u^(k+1)$：

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = Prox_(alpha f)(x^k - alpha A^top u^k); quad u^(k+1) = Prox_(beta g^*)(u^k + beta A(2 x^(k+1) - x^k)).$))

该方法称为原–对偶混合梯度（PDHG）或 Chambolle–Pock 方法。若完全对偶成立、$alpha > 0$、$beta > 0$ 且 $alpha beta lambda_max(A^top A) < 1$，则 $x^k -> x^?$ 且 $u^k -> u^?$。

还有另一个版本的 PDHG，它使用相似但不同的 $M$，先算出 $u^(k+1)$ 再算出 $x^(k+1)$。见习题 3.5。

*度量的选择。* 尽管 PDHG 是由 PPM 推导出来的（严格来说 PPM 并不是算子分裂），但 PDHG 是一种分裂，因为它分别处理 $f$ 与 $g$。利用变度量 $M$ 得到下三角系统是至关重要的。例如，尽管 FPI $(x^(k+1), u^(k+1)) = (bb(I) + partial L)^(-1)(x^k, u^k)$ 在理论上会收敛，但它在计算上并无用处：$partial L$ 的非对角项 $A^top$ 与 $-A$ 把 $x^(k+1)$ 与 $u^(k+1)$ 的更新耦合在一起，因此必须同时计算它们。没有分裂，单次迭代并不比求解整个问题更容易。

*Condat–Vũ。* 考虑原问题

$ argmin_(x in RR^n) f(x) + h(x) + g(A x) $ <eq-cv-primal>

及其对偶问题

$ argmax_(u in RR^m) -(f + h)^*(-A^top u) - g^*(u), $ <eq-cv-dual>

其中 $f$、$g$、$h$ 是 CCP 函数，$h$ 可微，$A in RR^(m times n)$。生成这些问题的是 Lagrangian

$ L(x, u) = f(x) + h(x) + ⟨u, A x⟩ - g^*(u). $ <eq-cv-L>

它推广了 PDHG 的设定，因为它允许附加的可微函数 $h$。

我们把变度量 FBS 应用于鞍次微分 $partial L$，度量矩阵取为 (3.9) 中定义的 $M$。把鞍次微分拆分为

#align(center, math.equation(block: true, numbering: none, $partial L(x, u) = underbrace(vec(nabla h(x), 0), = bb(H)(x,u)) + underbrace(mat(0, A^top; -A, 0) vec(x, u) + vec(partial f(x), partial g^*(u)), = bb(F)(x,u)).$))

关于 $(x^(k+1), u^(k+1)) = (M + bb(F))^(-1)(M - bb(H))(x^k, u^k)$ 的 FPI 为

#align(center, math.equation(block: true, numbering: none, $vec(x^(k+1), u^(k+1)) = mat((1\/alpha)I, 0; -2A, (1\/beta)I)^(-1) (vec(partial f, partial g^*) + vec((1\/alpha)x^k - A^top u^k - nabla h(x^k), -A x^k + (1\/beta)u^k)),$))

我们把它写成

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = Prox_(alpha f)(x^k - alpha A^top u^k - alpha nabla h(x^k)); quad u^(k+1) = Prox_(beta g^*)(u^k + beta A(2 x^(k+1) - x^k)).$))

该方法称为 Condat–Vũ。（另一个版本的 Condat–Vũ见习题 3.5。）若完全对偶成立、$h$ 是 $L$-光滑的、$alpha > 0$、$beta > 0$ 且

$ alpha L\/2 + alpha beta lambda_max(A^top A) < 1, $ <eq-cv-step>

则 $x^k -> x^?$ 且 $u^k -> u^?$。

*收敛性分析。* 首先注意在 $alpha, beta > 0$ 与 (3.13) 下 $M succ 0$。经基本计算得

#align(center, math.equation(block: true, numbering: none, $M^(-1) = mat(alpha(I - alpha beta A^top A)^(-1), alpha beta A^top (I - alpha beta A A^top)^(-1); alpha beta A(I - alpha beta A^top A)^(-1), beta(I - alpha beta A A^top)^(-1)).$))

令

#align(center, math.equation(block: true, numbering: none, $theta = 2/L (1/alpha - beta lambda_max(A^top A)) > 1.$))

注意条件 $theta > 1$ 等价于 $alpha L\/2 + alpha beta lambda_max(A^top A) < 1$。则

#align(center, math.equation(block: true, numbering: none, $theta (1/alpha I - beta A^top A)^(-1) - (theta/alpha - 2/L beta lambda_max(A^top A)) I = I.$))

若 $bb(I) - theta M^(-1) bb(H)$ 在 $norm(dot)_M$ 下非扩张，则 $bb(I) - M^(-1) bb(H)$ 在 $norm(dot)_M$ 下平均，从而作为变度量 FBS 的 Condat–Vũ 收敛。（关于 $norm(dot)_M$ 下的非扩张性与平均性已在 §2.8 中讨论。）$bb(I) - theta M^(-1) bb(H)$ 在 $norm(dot)_M$ 下的非扩张性来自

#align(center, math.equation(block: true, numbering: none, $norm((bb(I) - theta M^(-1) bb(H))(x, u) - (bb(I) - theta M^(-1) bb(H))(y, v))_M^2 = norm((x, u) - (y, v))_M^2 - 2 theta ⟨(x, u) - (y, v), bb(H)(x, u) - bb(H)(y, v)⟩ + theta^2 norm(bb(H)(x, u) - bb(H)(y, v))_(M^(-1))^2 \
  = norm((x, u) - (y, v))_M^2 - 2 theta ⟨x - y, nabla h(x) - nabla h(y)⟩ + theta^2 norm(nabla h(x) - nabla h(y))_(alpha(I - alpha beta A^top A)^(-1))^2 \
  <= norm((x, u) - (y, v))_M^2 - (2 theta\/L) norm(nabla h(x) - nabla h(y))^2 + theta^2 norm(nabla h(x) - nabla h(y))_((alpha^(-1) I - beta A^top A)^(-1))^2 <= norm((x, u) - (y, v))_M^2.$))

#example[
  在计算机断层扫描（CT）中，医疗设备测量患者的 Radon 变换。Radon 变换是线性算子 $R in RR^(m times n)$，$b in RR^m$ 是测量值。通常 $m < n$，即未知数多于测量数，并且 $b approx R x_"true"$，即测量受到小噪声污染。给定测量 $b$，通过求解优化问题

  #align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) 1/2 norm(R x - b)^2 + lambda norm(D x)_1$))

  重建图像，其中优化变量 $x in RR^n$ 表示待恢复的二维或三维图像，$D$ 是二维或三维有限差分算子，$lambda > 0$。尽管 $R$ 与 $D$ 都是非常大的矩阵，但与 $R$、$D$、$R^top$、$D^top$ 的矩阵–向量乘积计算是高效的。为求解该问题，我们可以把给定问题变换为

  #align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) f_0 (x) + g(A x),$))

  其中对任意 $alpha, beta > 0$，

  #align(center, math.equation(block: true, numbering: none, $A = mat(R, (beta\/alpha) D), quad f_0 (x) = 0, quad g(y, z) = 1/2 norm(y - b)^2 + ((lambda alpha)\/beta) norm(z)_1,$))

  并应用 PDHG 得

  #align(center, math.equation(block: true, numbering: none, $x^(k+1) = x^k - (1\/alpha)(alpha R^top u^k + beta D^top v^k); \
    u^(k+1) = 1/(1 + alpha) (u^k + alpha R(2 x^(k+1) - x^k) - alpha b); \
    v^(k+1) = Pi_([-lambda alpha\/beta, lambda alpha\/beta])(v^k + beta D(2 x^(k+1) - x^k)),$))

  其中 $Pi_([-lambda alpha\/beta, lambda alpha\/beta])$ 逐元素作用。该算法的计算瓶颈是计算 $R^top u^k$ 与 $R(2 x^(k+1) - x^k)$。（计算 $D^top v^k$ 与 $D(2 x^(k+1) - x^k)$ 的代价小得多。）特别地，该算法不使用任何矩阵逆。进一步说明：$x in RR^n$ 是展平为长度 $n$ 向量的二维或三维图像。显式构造矩阵 $R$ 与 $D$ 不可行，因为它们太大，但存在计算与 $R$、$D$、$R^top$、$D^top$ 的矩阵–向量乘积的高效算法。特别地，应用 $R^top$ 称为反投影。
]

== 高斯消元技巧

高斯消元技巧通过两边同乘可逆矩阵，把包含系统化为上三角或下三角形式。然后以分裂的方式顺序求解该下三角或上三角系统。

*带函数线性化的乘子邻近法。* 考虑约束问题

$ argmin_(x in RR^n) f(x) + h(x) quad "s.t." quad A x = b, $ <eq-pmmfl-primal>

其中 $A in RR^(m times n)$、$b in RR^m$、$f$ 与 $h$ 是 CCP 函数且 $h$ 可微。

相应的 Lagrangian 为 $L(x, u) = f(x) + h(x) + ⟨u, A x - b⟩$。我们把鞍次微分拆分为

$ partial L(x, u) = underbrace(vec(nabla h(x), b), = bb(H)(x,u)) + underbrace(mat(0, A^top; -A, 0) vec(x, u) + vec(partial f(x), 0), = bb(G)(x,u)). $ <eq-pmmfl-split>

关于 $(bb(I) + alpha bb(G))^(-1)(bb(I) - alpha bb(H))$ 的 FPI 由下式描述：

#align(center, math.equation(block: true, numbering: none, $mat(I, alpha A^top; -alpha A, I) vec(x^(k+1), u^(k+1)) + vec(alpha partial f(x^(k+1)), 0) ∋ vec(x^k - alpha nabla h(x^k), u^k - alpha b).$))

乍看之下这一系统似乎没有用处，因为 $x^(k+1)$ 与 $u^(k+1)$ 的更新看似耦合。然而，用可逆矩阵 $mat(I, -alpha A^top; 0, I)$ 左乘该系统（这对应于高斯消元），得

#align(center, math.equation(block: true, numbering: none, $mat(I + alpha^2 A^top A, 0; -alpha A, I) vec(x^(k+1), u^(k+1)) + vec(alpha partial f(x^(k+1)), 0) ∋ mat(x^k - alpha nabla h(x^k) - alpha A^top (u^k - alpha b), u^k - alpha b),$))

这是一个下三角系统。现在先计算 $x^(k+1)$，再计算 $u^(k+1)$：

#counter(math.equation).step()
#subeq("(3.16a)")[$ x^(k+1) = argmin_x (f(x) + ⟨nabla h(x^k), x⟩ + ⟨u^k, A x - b⟩ + alpha/2 norm(A x - b)^2 + 1/(2 alpha) norm(x - x^k)^2) $]
#subeq("(3.16b)")[$ u^(k+1) = u^k + alpha (A x^(k+1) - b). $]

这称为带函数线性化的乘子邻近法。若完全对偶成立、$h$ 是 $L$-光滑的且 $alpha in (0, 2\/L)$，则 $x^k -> x^?$ 且 $u^k -> u^?$。

*使用包含式进行高斯消元。* 要记住，高斯消元的行变换只能使用单值算子的行。给定包含系统

#align(center, math.equation(block: true, numbering: none, $bb(A)z ∋ b; quad bb(B)z = c,$))

其中 $bb(B)$ 单值，我们可以用 $M$ 乘第二行的等式并加到第一行，得到

#align(center, math.equation(block: true, numbering: none, $bb(A)z + M bb(B)z ∋ b + M c; quad bb(B)z = c.$))

这与原包含系统等价，因为可以用 $-M$ 乘第二行并加到第一行来恢复原系统。

给定包含系统

#align(center, math.equation(block: true, numbering: none, $bb(A)z ∋ b; quad bb(B)z ∋ c,$))

其中 $bb(B)$ 不一定单值，我们可以用 $M$ 乘第二行的包含式并加到第一行，得到

#align(center, math.equation(block: true, numbering: none, $bb(A)z + M bb(B)z ∋ b + M c; quad bb(B)z ∋ c.$))

然而，虽然这一包含式是原包含式的推论，它却不等价：若用 $-M$ 乘第二行并加到第一行，得到

#align(center, math.equation(block: true, numbering: none, $bb(A)z + M bb(B)z - M bb(B)z ∋ b; quad bb(B)z ∋ c,$))

这并不等价于原系统。

*PAPC/PDFP2O。* 考虑 $f = 0$ 的特殊情形下的 Lagrangian (3.12)。这给出问题

$ argmin_(x in RR^n) h(x) + g(A x) quad argmax_(u in RR^m) -h^*(-A^top u) - g^*(u), $ <eq-papc-primal>

其中 $h$ 可微，以及 Lagrangian

#align(center, math.equation(block: true, numbering: none, $L(x, u) = h(x) + ⟨u, A x⟩ - g^*(u).$))

我们把变度量 FBS 应用于鞍次微分 $partial L$，并用高斯消元技巧计算预解式。（因此我们结合了两种技巧。）把鞍次微分拆分为

#align(center, math.equation(block: true, numbering: none, $partial L(x, u) = underbrace(vec(nabla h(x), 0), = bb(H)(x,u)) + underbrace(mat(0, A^top; -A, 0) vec(x, u) + vec(0, partial g^*(u)), = bb(G)(x,u)).$))

矩阵

#align(center, math.equation(block: true, numbering: none, $M = mat((1\/alpha)I, 0; 0, (1\/beta)I - alpha A A^top)$))

在 $alpha beta lambda_max(A^top A) < 1$ 时满足 $M succ 0$。

关于 $(M + bb(G))^(-1)(M - bb(H))$ 的 FPI 由下式描述：

#align(center, math.equation(block: true, numbering: none, $mat((1\/alpha)I, A^top; -A, (1\/beta)I - alpha A A^top) vec(x^(k+1), u^(k+1)) + vec(0, partial g^*(u^(k+1))) ∋ mat((1\/alpha)x^k - nabla h(x^k), (1\/beta)u^k - alpha A A^top u^k).$))

用可逆矩阵 $mat(I, 0; alpha A, I)$ 左乘该系统（对应于高斯消元），得

#align(center, math.equation(block: true, numbering: none, $mat((1\/alpha)I, A^top; 0, (1\/beta)I) vec(x^(k+1), u^(k+1)) + vec(0, partial g^*(u^(k+1))) ∋ mat((1\/alpha)x^k - nabla h(x^k), A x^k - alpha A nabla h(x^k) + (1\/beta)u^k - alpha A A^top u^k).$))

现在预解式的线性系统是上三角的，所以可以先计算 $u^(k+1)$，再计算 $x^(k+1)$：

#align(center, math.equation(block: true, numbering: none, $u^(k+1) = Prox_(beta g^*)(u^k + beta A(x^k - alpha A^top u^k - alpha nabla h(x^k))); quad x^(k+1) = x^k - alpha A^top u^(k+1) - alpha nabla h(x^k).$))

该方法称为邻近交替预测–校正（PAPC）或基于邻近算子的原–对偶不动点算法（PDFP2O）。若完全对偶成立、$h$ 是 $L$-光滑的、$alpha > 0$、$beta > 0$、$alpha beta lambda_max(A^top A) < 1$ 且 $alpha < 2\/L$，则 $x^k -> x^?$ 且 $u^k -> u^?$。

#example[
  在保序回归中，回归量的各分量被约束为非减。带 Huber 损失的保序回归求解

  #align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) ell(A x - b) quad "s.t." quad x_(i+1) - x_i >= 0 quad (i = 1, dots, n - 1),$))

  其中 $A in RR^(m times n)$、$b in RR^m$，且

  #align(center, math.equation(block: true, numbering: none, $ell(y) = sum_(i=1)^m h(y_i), quad h(r) = cases(r^2\/2 &"若" abs(r) <= 1, 2 abs(r) - 1 &"若" abs(r) > 1.)$))

  为简单起见，假设 $n$ 为偶数。

  一种求解方法是把问题变换为

  #align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) underbrace(sum_(i=1,3,...,n-1) delta_(RR_+)(x_(i+1) - x_i), "可邻近化") + underbrace(sum_(i=2,4,...,n-2) delta_(RR_+)(x_(i+1) - x_i), "可邻近化") + underbrace(ell(A x - b), "可微")$))

  并使用采用 DYS 的 FPI：

  #align(center, math.equation(block: true, numbering: none, $x^(k+1\/2) = Pi_"odd" (z^k); quad x^(k+1) = Pi_"even" (2 x^(k+1\/2) - z^k - alpha A^top nabla ell(A x^(k+1\/2) - b)); quad z^(k+1) = z^k + x^(k+1) - x^(k+1\/2),$))

  其中 $Pi_"odd" = Prox_(sum_(i=1,3,...,n-1) delta_(RR_+))$ 与 $Pi_"even" = Prox_(sum_(i=2,4,...,n-2) delta_(RR_+))$ 可由习题 1.7 高效计算。

  另一种求解方法是把问题变换为

  #align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) ell(A x - b) + delta_(RR_+^((n-1)))(D x),$))

  其中 $RR_+^((n-1)) = {(u_1, dots, u_(n-1)) in RR^(n-1) | u_i >= 0, i = 1, dots, n - 1}$ 是非负象限，且

  #align(center, math.equation(block: true, numbering: none, $D = mat(-1, 0, dots, 0; 1, -1, 0, dots, 0; 0, 1, -1, dots, 0; dots.v, , dots.down, , ; 0, 0, dots, -1, 1) in RR^((n-1) times n),$))

  并使用 PAPC：

  #align(center, math.equation(block: true, numbering: none, $u^k = Pi_((-infinity, 0])(u^k + beta D(x^k - alpha D^top u^k - alpha A^top nabla ell(A x^k - b))); quad x^k = x^k - alpha D^top u^k + alpha A^top nabla ell(A x^k - b),$))

  其中 $Pi_((-infinity, 0])$ 逐元素作用。注意由习题 2.35，$(delta_(RR_+^((n-1))))^* = delta_(-RR_+^((n-1)))$。
]

== 线性化技巧

线性化技巧利用邻近项消去一个计算上不便的二次项。更具体地说，考虑方法的更新由下式定义的情形：

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = argmin_(x in RR^n) (f(x) + alpha/2 norm(A x - b)^2 + 1/2 norm(x - x^k)_M^2).$))

若 $f$ 可邻近化且我们可以自由选择 $M succ 0$，则可以选择 $M = (1\/beta)I - alpha A^top A$，其中 $1\/beta > alpha lambda_max(A^top A)$，得到

#align(center, math.equation(block: true, numbering: none, $f(x) + alpha/2 norm(A x - b)^2 + 1/2 norm(x - x^k)_M^2 = f(x) - alpha ⟨A x, b⟩ - x^top M x^k + alpha/2 x^top A^top A x + 1/2 x^top M x + "常数" \
  = f(x) + alpha ⟨A x^k - b, A x⟩ - 1/beta ⟨x^k, x⟩ + 1/(2 beta) norm(x)^2 + "常数" \
  = f(x) + alpha ⟨A x^k - b, A x⟩ + 1/(2 beta) norm(x - x^k)^2 + "常数" \
  = f(x) + 1/(2 beta) norm(x - x^k - alpha beta A^top (A x^k - b))^2 + "常数",$))

并且有

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = Prox_(beta f)(x^k - alpha beta A^top (A x^k - b)).$))

我们称 $norm(x - x^k)_M^2$ 项为“邻近项”，并精心选择 $M$ 以消去来自 $norm(A x - b)^2$ 的二次项 $x^top A^top A x$。线性化技巧之所以得名，是因为其结果就好像我们把二次项

#align(center, math.equation(block: true, numbering: none, $alpha/2 norm(A x - b)^2 approx alpha ⟨A x, A x^k - b⟩ + "常数"$))

线性化，并加上 $(2 beta)^(-1) norm(x - x^k)^2$ 以确保收敛。

*线性化乘子法。* 考虑原问题 (1.6)：

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) f(x) quad "s.t." quad A x = b.$))

令 $M succ 0$，$K = alpha^(-1\/2) M^(-1\/2)$。用 $x = K y$ 重新参数化问题：

#align(center, math.equation(block: true, numbering: none, $argmin_(y in RR^n) f(K y) quad "s.t." quad A K y = b.$))

把 §2.6.1 的乘子邻近法应用于重新参数化的问题，得

#align(center, math.equation(block: true, numbering: none, $y^(k+1) = argmin_y (f(K y) + ⟨u^k, A K y⟩ + alpha/2 norm(A K y - b)^2 + 1/(2 alpha) norm(y - y^k)^2); quad u^(k+1) = u^k + alpha (A K y^(k+1) - b).$))

现在代回 $x = K y$，得

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = argmin_x (f(x) + ⟨u^k, A x⟩ + alpha/2 norm(A x - b)^2 + 1/2 norm(x - x^k)_M^2); quad u^(k+1) = u^k + alpha (A x^(k+1) - b).$))

令 $M = (1\/beta)I - alpha A^top A$，其中 $alpha beta lambda_max(A^top A) < 1$ 使 $M succ 0$。则得

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = argmin_x (f(x) + ⟨u^k + alpha (A x^k - b), A x⟩ + 1/(2 beta) norm(x - x^k)^2); quad u^(k+1) = u^k + alpha (A x^(k+1) - b),$))

并可写成

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = Prox_(beta f)(x^k - beta A^top (u^k + alpha (A x^k - b))); quad u^(k+1) = u^k + alpha (A x^(k+1) - b).$))

该方法称为线性化乘子法。若完全对偶成立、$alpha > 0$、$beta > 0$ 且 $alpha beta lambda_max(A^top A) < 1$，则 $x^k -> x^?$ 且 $u^k -> u^?$。

当 $Prox_(beta f)$ 计算上容易求值，而 $argmin_x {f(x) + 1\/2 norm(A x - b)^2}$ 不容易求值时，线性化乘子法可能比（原始的）乘子法有效得多。

=== BCV 技巧

使用线性化技巧时，邻近项 $(1\/2) norm(x - x^k)_M^2$ 必须有来源。有时我们可以使用已经带有邻近项的方法，例如乘子邻近法或习题 3.2 的邻近 ADMM。另一种办法是用 BCV 技巧构造邻近项；该技巧因 Bertsekas、O'Connor 与 Vandenberghe 而得名。

*PDHG。* 考虑问题 (1.9)：

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) f(x) + g(A x).$))

对任意 $M succ 0$，该问题等价于

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n, tilde(x) in RR^m) underbrace(f(x) + delta_({0})(tilde(x)), = tilde(f)(x, tilde(x))) + underbrace(g(A x + M^(1\/2) tilde(x)), = tilde(g)(x, tilde(x))).$))

这一变换就是 BCV 技巧，它将为我们提供一个可用于线性化的邻近项。

考虑采用 DRS 的 FPI：

#align(center, math.equation(block: true, numbering: none, $(z^(k+1), tilde(z)^(k+1)) = (1/2 bb(I) + 1/2 bb(R)_(alpha partial tilde(g)) bb(R)_(alpha partial tilde(f)))(z^k, tilde(z)^k).$))

利用 (2.6)，在正则性条件 $ri dom g inter R([A M^(1\/2)]) != emptyset$ 下，有

#align(center, math.equation(block: true, numbering: none, $Prox_(alpha tilde(g))(x, tilde(x)) = (y, tilde(y)) <==> u in argmin_u {g^*(u) - ⟨vec(x, tilde(x)), mat(A, M^(1\/2)) u⟩ + alpha/2 norm(mat(A, M^(1\/2)) u)^2}, quad y = x - alpha A^top u, quad tilde(y) = tilde(x) - alpha M^(1\/2) u,$))

并且我们写出

#align(center, math.equation(block: true, numbering: none, $x^(k+1\/2) = argmin_x (f(x) + 1/(2 alpha) norm(x - z^k)^2); quad tilde(x)^(k+1\/2) = 0; \
  u^(k+1) = argmin_u {g^*(u) - ⟨A(2 x^(k+1\/2) - z^k) - M^(1\/2) tilde(z)^k, u⟩ + alpha/2 norm(A^top u)^2 + alpha/2 norm(M^(1\/2) u)^2}; \
  x^(k+1) = 2 x^(k+1\/2) - z^k - alpha A^top u^(k+1); quad tilde(x)^(k+1) = -tilde(z)^k - alpha M^(1\/2) u^(k+1); \
  z^(k+1) = x^(k+1\/2) - alpha A^top u^(k+1); quad tilde(z)^(k+1) = -alpha M^(1\/2) u^(k+1).$))

进一步化简得

#align(center, math.equation(block: true, numbering: none, $x^(k+1\/2) = argmin_x (f(x) + 1/(2 alpha) norm(x - (x^(k-1\/2) - alpha A^top u^k))^2); \
  u^(k+1) = argmin_u {g^*(u) - ⟨A(2 x^(k+1\/2) - x^(k-1\/2)), u⟩ + alpha/2 norm(u - u^k)_((A A^top + M))^2}.$))

现在通过令 $M = (beta alpha)^(-1) I - A A^top$ 进行线性化，其中 $alpha beta lambda_max(A^top A) <= 1$ 使 $M succ 0$，得到

#align(center, math.equation(block: true, numbering: none, $x^(k+1\/2) = Prox_(alpha f)(x^(k-1\/2) - alpha A^top u^k); quad u^(k+1) = Prox_(beta g^*)(u^k + beta A(2 x^(k+1\/2) - x^(k-1\/2))).$))

若 (1.9) 与 (1.10) 之间完全对偶、正则性条件 $ri dom g inter R([A M^(1\/2)]) != emptyset$、$alpha > 0$、$beta > 0$ 且 $alpha beta lambda_max(A^top A) <= 1$ 成立，则 $x^(k+1\/2) -> x^?$。

*收敛性分析。* 注意本推导中的 DRS 先应用 $bb(R)_(alpha partial tilde(f))$ 再应用 $bb(R)_(alpha partial tilde(g))$，这与 §2.7.2 中先应用 $Prox_(alpha g)$ 再应用 $Prox_(alpha f)$ 的通常次序不一致。记住这一相反次序，注意 Lagrangian

#align(center, math.equation(block: true, numbering: none, $tilde(L)(x, tilde(x), mu, tilde(mu)) = g(A x + M^(-1\/2) tilde(x)) + ⟨x, mu⟩ + ⟨tilde(x), tilde(mu)⟩ - f^*(mu),$))

即 (2.17) 的类似物，生成所述的等价原问题与对偶问题

#align(center, math.equation(block: true, numbering: none, $argmax_(mu in RR^n, tilde(mu) in RR^m) -mat(A; M^(1\/2)) □ g^*(-mu, -tilde(mu)) - f^*(mu).$))

若 (1.9) 与 (1.10) 有解 $x^?$ 与 $u^?$ 且强对偶成立，则等价的原–对偶问题对有解 $(x^?, 0)$ 与 $(-A^top u^?, -M^(1\/2) u^?)$ 且强对偶成立。换言之，原问题的完全对偶蕴涵等价问题的完全对偶。因此在所述假设下采用 DRS 的 FPI 收敛，从而 $x^(k+1\/2) -> x^?$。

*PD3O。* 考虑原问题 (3.10)

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) f(x) + h(x) + g(A x),$))

即在 Condat–Vũ 中考虑的问题。特别地，假设 $h$ 是 $L$-光滑的。该问题等价于

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n, tilde(x) in RR^m) underbrace(f(x) + delta_({0})(tilde(x)), = tilde(f)(x, tilde(x))) + underbrace(g(A x + M^(1\/2) tilde(x)), = tilde(g)(x, tilde(x))) + underbrace(h(x), = tilde(h)(x, tilde(x))).$))

DYS FPI 为

#align(center, math.equation(block: true, numbering: none, $(z^(k+1), tilde(z)^(k+1)) = (bb(I) - bb(J)_(alpha partial tilde(f)) + bb(J)_(alpha partial tilde(g))(bb(R)_(alpha partial tilde(f)) - alpha nabla tilde(h) bb(J)_(alpha partial tilde(f))))(z^k, tilde(z)^k).$))

令 $M = (beta alpha)^(-1) I - A A^top$，得

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = Prox_(alpha f)(x^k - alpha A^top u^k - alpha nabla h(x^k)); quad u^(k+1) = Prox_(beta g^*)(u^k + beta A(2 x^(k+1) - x^k + alpha nabla h(x^k) - alpha nabla h(x^(k+1)))).$))

该方法称为原–对偶三算子分裂（PD3O）。若完全对偶成立、$alpha > 0$、$beta > 0$、$alpha beta lambda_max(A^top A) <= 1$ 且 $alpha < 2\/L$，则 $x^(k+1\/2) -> x^?$。见习题 3.12。

*与 Condat–Vũ 的比较。* Condat–Vũ 与 PD3O 求解同一问题。Condat–Vũ 推广 PDHG，PD3O 推广 PAPC 与 PDHG。把两种方法并排比较，它们非常相似，每次迭代的计算代价本质相同。

两种方法的收敛准则略有不同。Condat–Vũ 要求更严格的条件 $alpha beta lambda_max(A^top A) + alpha L\/2 < 1$，而 PD3O 要求 $alpha beta lambda_max(A^top A) <= 1$ 且 $alpha L\/2 < 1$。这一差异使 PD3O 可以使用粗略地说大两倍的步长。在某些情形下，这导致 PD3O 的收敛速度是 Condat–Vũ 的两倍。

*邻近 ADMM。* 考虑原问题 (3.3)：

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^p, y in RR^q) f(x) + g(y) quad "s.t." quad A x + B y = c.$))

令 $M succ 0$、$N succ 0$、$P = alpha^(-1\/2) M^(1\/2)$、$Q = alpha^(-1\/2) N^(1\/2)$。该问题等价于

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^p, y in RR^q, tilde(x) in RR^q, tilde(y) in RR^p) f(x) + g(y) quad "s.t." quad mat(A, 0; P, 0; 0, I) vec(x, tilde(x)) + mat(B, 0; 0, I; Q, 0) vec(y, tilde(y)) = vec(c, 0, 0).$))

对该问题应用 ADMM 得

#align(center, math.equation(block: true, numbering: none, $x^(k+1) in argmin_(x in RR^p) {L_alpha (x, y^k, u^k) + ⟨tilde(u)_1^k, P x⟩ + alpha/2 norm(P x + tilde(y)^k)^2}; quad tilde(x)^(k+1) = argmin_(tilde(x) in RR^q) {⟨tilde(u)_2^k, tilde(x)⟩ + alpha/2 norm(tilde(x) + Q y^k)^2} = -Q y^k - (1\/alpha) tilde(u)_2^k; \
  y^(k+1) in argmin_(y in RR^q) {L_alpha (x^(k+1), y, u^k) + ⟨tilde(u)_2^k, Q y⟩ + alpha/2 norm(tilde(x)^(k+1) + Q y)^2}; quad tilde(y)^(k+1) = argmin_(tilde(y) in RR^p) {⟨tilde(u)_1^k, tilde(y)⟩ + alpha/2 norm(P x^(k+1) + tilde(y))^2} = -P x^(k+1) - (1\/alpha) tilde(u)_1^k; \
  u^(k+1) = u^k + alpha (A x^(k+1) + B y^(k+1) - c); quad tilde(u)_1^(k+1) = tilde(u)_1^k + alpha (P x^(k+1) + tilde(y)^(k+1)) = 0; quad tilde(u)_2^(k+1) = tilde(u)_2^k + alpha (tilde(x)^(k+1) + Q y^(k+1)) = alpha Q(y^(k+1) - y^k).$))

化简为

#align(center, math.equation(block: true, numbering: none, $x^(k+1) in argmin_x (L_alpha (x, y^k, u^k) + 1/2 norm(x - x^k)_M^2); quad y^(k+1) in argmin_y (L_alpha (x^(k+1), y, u^k) + 1/2 norm(y - y^k)_N^2); quad u^(k+1) = u^k + alpha (A x^(k+1) + B y^(k+1) - c).$))

该方法称为邻近交替方向乘子法或邻近 ADMM。若完全对偶成立、$M succ 0$、$N succ 0$、$(R(A^top) + R(M)) inter ri dom f^* != emptyset$、$(R(B^top) + R(N)) inter ri dom g^* != emptyset$ 且 $alpha > 0$，则 $u^k -> u^?$、$A x^k -> A x^?$、$M x^k -> M x^?$、$B y^k -> B y^?$ 且 $N y^k -> N y^?$。

*收敛性分析。* Lagrangian

#align(center, math.equation(block: true, numbering: none, $L(x, y, u, tilde(u)_1, tilde(u)_2) = f(x) + g(y) + ⟨u, A x + B y - c⟩ + ⟨tilde(u)_1, P x + tilde(y)⟩ + ⟨tilde(u)_2, tilde(x) + Q y⟩$))

生成等价原问题。$L$ 生成对偶问题

#align(center, math.equation(block: true, numbering: none, $argmax_(u in RR^n) -f^*(-A^top u - P tilde(u)_1) - delta_({0})(-tilde(u)_2) - g^*(-B^top u - Q tilde(u)_2) - delta_({0})(-tilde(u)_1) - c^top u.$))

若原问题 (3.3) 与 (3.4) 有解 $(x^?, y^?)$ 与 $u^?$ 且强对偶成立，则等价问题有解 $(x^?, y^?)$ 与 $(u^?, 0)$ 且强对偶成立。换言之，原问题的完全对偶蕴涵等价问题的完全对偶。因此在所述假设下，应用于等价问题的 ADMM 收敛，我们得到所述的收敛结果。

最后注意，等价的对偶问题类似于我们对 PDHG 应用 BCV 技巧时得到的对偶问题。我们所做的就是把 BCV 技巧应用于对偶。

*线性化 ADMM。* 考虑原问题 (3.3)：

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^p, y in RR^q) f(x) + g(y) quad "s.t." quad A x + B y = c.$))

令 $M = (1\/beta)I - alpha A^top A$，$N = (1\/gamma)I - alpha B^top B$。应用于此设定的邻近 ADMM 为

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = argmin_x (f(x) + ⟨u^k, A x⟩ + alpha ⟨A x, A x^k + B y^k - c⟩ + 1/(2 beta) norm(x - x^k)^2); \
  y^(k+1) = argmin_y (g(y) + ⟨u^k, B y⟩ + alpha ⟨B y, A x^(k+1) + B y^k - c⟩ + 1/(2 gamma) norm(y - y^k)^2); \
  u^(k+1) = u^k + alpha (A x^(k+1) + B y^(k+1) - c),$))

也可写成

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = Prox_(beta f)(x^k - beta A^top (u^k + alpha (A x^k + B y^k - c))); \
  y^(k+1) = Prox_(gamma g)(y^k - gamma B^top (u^k + alpha (A x^(k+1) + B y^k - c))); \
  u^(k+1) = u^k + alpha (A x^(k+1) + B y^(k+1) - c).$))

该方法称为线性化 ADMM。若完全对偶成立、$alpha > 0$、$beta > 0$、$gamma > 0$、$alpha beta lambda_max(A^top A) <= 1$ 且 $alpha gamma lambda_max(B^top B) <= 1$，则 $x^k -> x^?$、$y^k -> y^?$ 且 $u^k -> u^?$。

*收敛性分析。* 在所述假设下，邻近 ADMM 的收敛结果告诉我们 $u^k -> u^?$。我们进一步有 $A x^k -> A x^?$，这蕴涵 $alpha A A^top x^k -> alpha A A^top x^?$，以及 $M x^k -> M x^?$。由于 $alpha A^top A + M = beta^(-1) I$，把两个收敛结果相加得 $x^k -> x^?$。类似论证可证 $y^k -> y^?$。

*PDHG。* 考虑问题

#align(center, math.equation(block: true, numbering: none, $argmin_(y in RR^m, x in RR^n) g(y) + f(x) quad "s.t." quad -I y + A x = 0,$))

它等价于 (1.9)，即 PDHG 的原问题。

应用于该问题的线性化 ADMM 为

#align(center, math.equation(block: true, numbering: none, $y^(k+1) = Prox_(beta g)(y^k + beta(u^k - alpha(y^k - A x^k))); quad x^(k+1) = Prox_(gamma f)(x^k - gamma A^top (u^k - alpha(y^(k+1) - A x^k))); quad u^(k+1) = u^k - alpha(y^(k+1) - A x^(k+1)).$))

令 $beta = 1\/alpha$ 并利用 Moreau 恒等式得

#align(center, math.equation(block: true, numbering: none, $y^(k+1) = (1\/alpha)u^k + A x^k - (1\/alpha) underbrace(Prox_(alpha g^*)(u^k + alpha A x^k), = mu^(k+1)); quad x^(k+1) = Prox_(gamma f)(x^k - gamma A^top mu^(k+1)); quad u^(k+1) = mu^(k+1) + alpha A(x^(k+1) - x^k),$))

由此恢复出 PDHG：

#align(center, math.equation(block: true, numbering: none, $mu^(k+1) = Prox_(alpha g^*)(mu^k + alpha A(2 x^k - x^(k-1))); quad x^(k+1) = Prox_(gamma f)(x^k - gamma A^top mu^(k+1)).$))

若完全对偶成立、$alpha > 0$、$gamma > 0$ 且 $alpha gamma lambda_max(A^top A) <= 1$，则 $mu^k -> u^?$ 且 $x^k -> x^?$。

*讨论。* 本节通过把范围广泛的分裂方法归约为我们已经建立收敛性的另一方法，推导并确立了它们的收敛性。在细节层面，这些技巧并不显然，执行过程往往跨越许多行计算。然而在高层次上，这一进路在概念上很简单，因为收敛性的理论基础全部归结为定理 1。

至此，自然会问：在已经讨论的众多优化方法中，应如何选择合适的方法？在实践中，给定的问题通常至多只有少数几种方法可以方便地应用。在可能的选择中，一个良好的经验法则是首先考虑每次迭代代价低的方法。

#unnumhead[文献注记]

本章的一个关键信息是：许多算子分裂方法之间紧密相连。这种相互联系已在先前的工作中得到研究，包括 Combettes、Condat、Pesquet 与 Vũ 2014 年 [81]、Yan 与 Yin 2016 年 [481]、Moursi 与 Zinchenko 2018 年 [285]、O'Connor 与 Vandenberghe 2020 年 [305]，以及 Condat、Kitahara、Contreras 与 Hirabayashi 2020 年 [93]。

*方法。* 2011 年，Chambolle 与 Pock 发表了 PDHG（本章呈现的形式）[100] 并使该方法流行起来。该方法在该文中未命名，因此许多人称之为 Chambolle–Pock 方法。然而，类似的方法更早由 Pock、Cremers、Bischof 与 Chambolle [313, 式 (21)] 于 2009 年以及 Esser、Zhang 与 Chan [152, 式 (2.18) $alpha_k equiv 1$] 于 2010 年提出。更精确地说，我们（以及 Chambolle 与 Pock）考虑的算法对应于 [152] 中的“PDHGMu”与“PDHGMp”。“原–对偶混合梯度（PDHG）”这一名称最早由 Zhu 与 Chan 在 2008 年的工作 [489] 中用来描述一个类似但不同的方法。如今，该方法更常被称为 PDHG 而非 Chambolle–Pock，甚至 Chambolle 与 Pock 本人也如此称呼 [103, 第 5.1 节]。PDHG 及其变体起初并未作为变度量 PPM 的实例提出；这一解释归功于 He 与 Yuan 2012 年的工作 [203]。Boţ、Csetnek、Heinrich 与 Hendrich 2015 年的工作 [26] 以及 Chambolle 与 Pock 2016 年的工作对 PDHG 给出了进一步精细的分析 [104]。

PAPC/PDFP2O 被三个不同的团队独立提出：Loris 与 Verhoeven 于 2011 年针对 $h$ 为二次函数的情形 [259]；Chen、Huang 与 Zhang 于 2013 年以 PDFP2O 之名 [259]；以及 Drori、Sabach 与 Teboulle 于 2015 年以 PAPC 之名 [133]。Combettes、Condat、Pesquet 与 Vũ 于 2014 年把该方法重新解释为变度量 FBS 的实例 [81]。Li 与 Yan [264] 改进了 PDFP2O/PAPC 的收敛分析，并把步长要求放宽到 $alpha beta lambda_max(A^top A) <= 4\/3$。

Condat–Vũ 方法由 Condat 与 Vũ 于 2013 年独立提出 [98, 443]。PD3O 由 Yan 于 2018 年提出 [470]，并由 O'Connor 与 Vandenberghe 于 2020 年重新解释为 DYS 的实例 [305]。

关于 ADMM 的历史讨论，见 §8 的文献注记。

*ADMM 的正则性条件。* 为使 ADMM 迭代良定义，必须或者假设某些正则性条件，或者直接假设子问题可解。Boyd 等人有影响力的综述论文 [64] 把 ADMM 介绍给了广泛的机器学习社区，却错误地声称当 $f$ 与 $g$ 是 CCP 函数时 ADMM 迭代良定义。这一错误由 Chen、Sun 与 Toh [110] 指出。

*技巧。* 据我们所知，下确界后复合技巧的第一个已发表实例归功于 Yan 与 Yin 2016 年的工作 [481]，但该技巧很可能更早就已被知晓。特别是，这一洞见出现在 Boyd 于 2015 年或更早编写的一道作业题中 [28, 问题 7.1]。关于下确界后复合的透彻处理可见 [361, 第 39 节] 或 [23, §12.5]。这一概念也称为“凸函数的像”。对偶化技巧的最早实例包括：Rockafellar 1976 年的工作，表明线性约束凸问题的增广 Lagrangian 法是对其对偶问题应用 PPM [365]；Gabay 1983 年的工作，表明 ADMM 是对对偶应用 DRS [163]；以及 Tseng 1990 年的工作，把 AMA 推导为对对偶应用 FBS [430, 431]。关于变度量技巧的历史讨论，见 §2 的文献注记。高斯消元技巧的起源并不清楚；据我们所知，本章是首次明确阐述高斯消元技巧的文献，这一名称由我们给出。然而，这一思想很可能在本书写作之前就已被知晓。关于线性化技巧的历史讨论，见 §8 的文献注记。BCV 技巧由 Bertsekas 著作 2016 年版 [37, 第 7.4.2 章] 与 O'Connor 和 Vandenberghe 2020 年的论文 [305] 独立给出：前者用该技巧从常规 ADMM 得到邻近 ADMM 的一个版本，后者用它从 DRS 得到 PDHG。尽管两种推导乍看不同，但粗略地说，它们在对偶下是等价的。

#unnumhead[习题]

#exer("3.1")[下确界后复合的邻近算子。设 $f$ 是 CCP 函数。证明：若 $R(A^top) inter ri dom f^* != emptyset$，则

  #align(center, math.equation(block: true, numbering: none, $cases(x in argmin_x (f(x) + 1/2 norm(A x - y)^2), z = A x) <==> z = Prox_(A □ f)(y),$))

  且左端的 argmin 存在。
  *提示。* 使用习题 1.5，并证明 $argmin_z inf_(x in {x | A x = z}) (f(x) + 1\/2 norm(A x - y)^2) = Prox_(A □ f)(y)$。]

#exer("3.2")[从 KKT 算子得到邻近 ADMM。考虑由 (3.5) 的 Lagrangian $L$ 生成的原–对偶问题对 (3.3) 与 (3.4)。把 Lagrangian 拆分为

  #align(center, math.equation(block: true, numbering: none, $L(x, y, u) = underbrace(f(x) + ⟨u, A x⟩, = L_1 (x,y,u)) + underbrace(g(y) + ⟨u, B y - c⟩, = L_2 (x,y,u)).$))

  证明采用 DRS 的 FPI

  #align(center, math.equation(block: true, numbering: none, $(xi^(k+1), zeta^(k+1), omega^(k+1)) = (1/2 I + 1/2 bb(R)_(alpha partial L_1) bb(R)_(alpha partial L_2))(xi^k, zeta^k, omega^k)$))

  化简为

  #align(center, math.equation(block: true, numbering: none, $x^(k+1) = argmin_x (L_alpha (x, y^k, u^k) + 1/(2 alpha) norm(x - x^k)_2^2); quad y^(k+1) = argmin_y (L_alpha (x^(k+1), y, u^k) + 1/(2 alpha) norm(y - y^k)_2^2); quad u^(k+1) = u^k + alpha (A x^(k+1) + B y^(k+1) - c),$))

  其中 $L_alpha$ 是 (3.7) 的增广 Lagrangian。证明若完全对偶成立且 $alpha > 0$，则 $x^k -> x^?$、$y^k -> y^?$ 且 $u^k -> u^?$。]

#exer("3.3")[ADMM 的原问题收敛性。在 ADMM 的设定中，证明若除所述收敛条件外 $g$ 与 $f$ 还严格凸，则 $y^k -> y^?$ 且 $x^k -> x^?$，其中 $(x^?, y^?)$ 是原问题解。使用如下事实：若 $h$ 是 CCP 函数且在 $D subset.eq RR^n$ 上可微，则 $nabla h : D -> RR^n$ 是连续函数，即对于凸函数，可微性与连续可微性一致。
  *注记。* 所述条件为：$f$ 与 $g$ 是 CCP 函数，$R(A^top) inter ri dom f^* != emptyset$，$R(B^top) inter ri dom g^* != emptyset$，$L(x, y, u) = f(x) + g(y) + ⟨u, A x + B y - c⟩$ 有鞍点，且 $alpha > 0$。]

#exer("3.4")[用 DYS 的三块 ADMM 推广。考虑问题

  #align(center, math.equation(block: true, numbering: none, $argmin_(x, y, z) f(x) + g(y) + h(z) quad "s.t." quad A x + B y + C z = d,$))

  其中 $x in RR^p$、$y in RR^q$、$z in RR^r$ 是优化变量，$A in RR^(n times p)$、$B in RR^(n times q)$、$C in RR^(n times r)$、$d in RR^n$。这是由 Lagrangian $L(x, y, z, u) = f(x) + g(y) + h(z) + ⟨u, A x + B y + C z - d⟩$ 生成的原问题。假设 $f$、$g$、$h$ 是 CCP 函数，并进一步假设 $h$ 是 $mu$-强凸的。证明对偶化技巧与 DYS 导出方法

  #align(center, math.equation(block: true, numbering: none, $z^(k+1) = argmin_z L(x^k, y^k, z, u^k); quad y^(k+1) in argmin_y (L(x^k, y, z^(k+1), u^k) + alpha/2 norm(A x^k + B y + C z^(k+1) - d)^2); \
    x^(k+1) in argmin_x (L(x, y^(k+1), z^(k+1), u^k) + alpha/2 norm(A x + B y^(k+1) + C z^(k+1) - d)^2); quad u^(k+1) = u^k + alpha (A x^(k+1) + B y^(k+1) + C z^(k+1) - d).$))

  该方法在什么条件下收敛？]

#exer("3.5")[Condat–Vũ 的另一版本。在 Condat–Vũ 的推导中，证明若改用

  #align(center, math.equation(block: true, numbering: none, $M = mat((1\/alpha)I, A^top; A, (1\/beta)I),$))

  则得到方法

  #align(center, math.equation(block: true, numbering: none, $u^(k+1) = Prox_(beta g^*)(u^k + beta A x^k); quad x^(k+1) = Prox_(alpha f)(x^k - alpha A^top (2 u^(k+1) - u^k) - alpha nabla h(x^k)).$))

  再证明若完全对偶成立、$h$ 是 $L$-光滑的、$alpha > 0$、$beta > 0$ 且 (3.13) 成立，则 $x^k -> x^?$ 且 $u^k -> u^?$。
  *注记。* 对 $h = 0$ 做同样的事，得到 PDHG 的另一版本：$u^(k+1) = Prox_(beta g^*)(u^k + beta A x^k)$，$x^(k+1) = Prox_(alpha f)(x^k - alpha A^top (2 u^(k+1) - u^k))$。]

#exer("3.6")[PDHG 推广 DRS。取 $A = I$、$beta = 1\/alpha$ 的 PDHG 为

  #align(center, math.equation(block: true, numbering: none, $x^(k+1) = Prox_(alpha f)(x^k - alpha u^k); quad u^(k+1) = Prox_((1\/alpha)g^*)(u^k + (1\/alpha)(2 x^(k+1) - x^k)).$))

  先应用 $Prox_(alpha f)$ 的 DRS 为

  #align(center, math.equation(block: true, numbering: none, $x^(k+1\/2) = Prox_(alpha f)(z^k); quad x^(k+1) = Prox_(alpha g)(2 x^(k+1\/2) - z^k); quad z^(k+1) = z^k + x^(k+1) - x^(k+1\/2).$))

  证明两种方法在如下意义下等价：经过变量替换后它们生成完全相同的迭代点序列。
  *提示。* 对 PDHG，定义 $tilde(z)^k = x^k - alpha u^k$。
  *注记。* BCV 技巧建立了逆命题，即 DRS 推广 PDHG。]

#exer("3.6-2")[PD3O 推广 DYS。取 $A = I$、$beta = 1\/alpha$ 的 PD3O 为

  #align(center, math.equation(block: true, numbering: none, $x^(k+1) = Prox_(alpha f)(x^k - alpha u^k - alpha nabla h(x^k)); quad u^(k+1) = Prox_((1\/alpha)g^*)(u^k + (1\/alpha)(2 x^(k+1) - x^k) + nabla h(x^k) - nabla h(x^(k+1))).$))

  先应用 $Prox_(alpha f)$ 的 DYS 为

  #align(center, math.equation(block: true, numbering: none, $x^(k+1\/2) = Prox_(alpha f)(z^k); quad x^(k+1) = Prox_(alpha g)(2 x^(k+1\/2) - z^k - alpha nabla h(x^(k+1\/2))); quad z^(k+1) = z^k + x^(k+1) - x^(k+1\/2).$))

  证明两种方法在如下意义下等价：经过变量替换后它们生成完全相同的迭代点序列。
  *注记。* BCV 技巧建立了 DYS 推广 PD3O。]

#exer("3.7")[预条件 PDHG。考虑问题 $argmin_(x in RR^n) f(x) + g(A x)$，其中 $A in RR^(m times n)$ 且 $f$、$g$ 是 CCP 函数。证明

  $ x^(k+1) = (N + partial f)^(-1)(N x^k - A^top u^k) = argmin_x (f(x) + 1/2 norm(x - (x^k - N^(-1) A^top u^k))_N^2); quad u^(k+1) = (M + partial g^*)^(-1)(M u^k + A(2 x^(k+1) - x^k)) = argmin_u (g^*(u) + 1/2 norm(u - (u^k + M^(-1) A(2 x^(k+1) - x^k)))_M^2), $ <eq-precond-pdhg>

  其中 $N in RR^(n times n)$ 与 $M in RR^(m times m)$ 对称正定，在 $mat(N, -A^top; -A, M) succ.eq 0$ 时收敛。
  *注记。* 当 $N != I$ 或 $M != I$ 时，(3.18) 称为预条件 PDHG。当 $N$ 与 $M$ 为对角矩阵且 $N != I$ 或 $M != I$ 时，(3.18) 称为对角预条件 PDHG。预条件对于 PDHG 在实践中表现良好至关重要 [312]。]

#exer("3.8")[双线性化乘子法。考虑由 Lagrangian $L(x, u) = f(x) + h(x) + ⟨u, A x - b⟩$ 生成的原问题 $argmin_(x in RR^n) f(x) + h(x)$，s.t. $A x = b$，其中 $A in RR^(m times n)$、$b in RR^m$、$f$ 与 $h$ 是 CCP 函数且 $h$ 可微。证明取 (3.15) 中定义的 $bb(G)$、$bb(H)$ 以及

  #align(center, math.equation(block: true, numbering: none, $M = mat((1\/alpha)I - beta A^top A, 0; 0, (1\/beta)I)$))

  时，关于 $(M + bb(G))^(-1)(M - bb(H))$ 的 FPI 给出

  #align(center, math.equation(block: true, numbering: none, $x^(k+1) = Prox_(alpha f)(x^k - alpha nabla h(x^k) - alpha A^top (u^k + beta(A x^k - b))); quad u^(k+1) = u^k + beta(A x^(k+1) - b).$))

  该方法在什么条件下收敛？注意 Condat–Vũ 与 PD3O 可用于求解该问题。算法及其收敛条件如何比较？
  *注记。* 该方法在 [264, 第 3 节] 中给出。当 $f$ 可邻近化而 $f + h$ 不可邻近化时，该方法很有用。]

#exer("3.9")[约束松弛。约束 $A x = b$ 等价于目标函数 $delta_({0})(A x - b)$。当我们不期望 $A x = b$ 严格成立（由于误差或噪声）时，可以用某个损失函数 $ell$ 极小化其违反量 $ell(A x - b)$。考虑 $argmin_(x in RR^n) f(x) + h(x) + ell(A x - b)$，其中 $f$ 是 CCP 函数，$h$ 是 CCP 且 $L$-光滑，$ell$ 是 CCP 且 $mu$-强凸。原问题由 Lagrangian $L(x, u) = f(x) + h(x) + ⟨u, A x - b⟩ - ell^*(u)$ 生成。考虑分解

  #align(center, math.equation(block: true, numbering: none, $partial L(x, u) = underbrace(vec(nabla h(x), nabla ell^*(u) + b), = bb(H)(x,u)) + underbrace(mat(0, A^top; -A, 0) vec(x, u) + vec(partial f(x), 0), = bb(G)(x,u)).$))

  证明关于 $(M + bb(G))^(-1)(M - bb(H))$（其中 $M = mat((1\/alpha)I - beta A^top A, 0; 0, (1\/beta)I)$）的 FPI 给出

  #align(center, math.equation(block: true, numbering: none, $x^(k+1) = Prox_(alpha f)(x^k - alpha nabla h(x^k) - alpha A^top (u^k + beta(A x^k - b - nabla ell^*(u^k)))); quad u^(k+1) = u^k + beta(A x^(k+1) - b - nabla ell^*(u^k)).$))

  该方法在什么条件下收敛？
  *注记。* 该方法在 [264, 第 2 节] 中给出。当 $ell^*$ 不可邻近化时，该方法可用，而 Condat–Vũ 与 PD3O 不可用。当 $ell = delta_({0})$ 且 $ell^* = 0$ 时 $nabla ell^*$ 消失，所以该方法推广习题 3.8 的方法。]

#exer("3.10")[带 BCV 的线性化乘子法。我们用线性化技巧与乘子邻近法，在 $alpha beta lambda_max(A^top A) < 1$ 下证明了线性化乘子法的收敛性。利用 BCV 技巧，证明事实上当 $alpha beta lambda_max(A^top A) <= 1$ 时 $u^k -> u^?$。
  *提示。* 对问题 $argmin_(x in RR^p, tilde(y) in RR^p) f(x)$，s.t. $mat(A; P) x + mat(0; I) tilde(y) = vec(b, 0)$ 应用 ADMM。]

#exer("3.11")[PD3O 推广 PAPC/PDFP2O。取 $f = 0$ 的 PD3O 为

  #align(center, math.equation(block: true, numbering: none, $x^(k+1) = x^k - alpha A^top u^k - alpha nabla h(x^k); quad u^(k+1) = Prox_(beta g^*)(u^k + beta A(2 x^(k+1) - x^k + alpha nabla h(x^k) - alpha nabla h(x^(k+1)))).$))

  PAPC/PDFP2O 为

  #align(center, math.equation(block: true, numbering: none, $u^(k+1) = Prox_(beta g^*)(u^k + beta A(x^k - alpha A^top u^k - alpha nabla h(x^k))); quad x^(k+1) = x^k - alpha A^top u^(k+1) - alpha nabla h(x^k).$))

  证明两种方法在如下意义下等价：经过变量替换后它们生成完全相同的迭代点序列。]

#exer("3.12")[PD3O。补全 PD3O 被省略的推导。并证明在所述条件下 $u^k -> u^?$，即证明对偶变量收敛到最优对偶解。
  *注记。* 所述条件为：$f$ 与 $h$ 是 $RR^n$ 上的 CCP 函数，$h$ 是 $L$-光滑的，$g$ 是 $RR^m$ 上的 CCP 函数，$A in RR^(m times n)$，完全对偶成立，$alpha > 0$，$beta > 0$，$alpha beta lambda_max(A^top A) <= 1$ 且 $alpha < 2\/L$。]

#exer("3.13")[改写为 LASSO。设 $h$ 是 CCP 且可微的，$A in RR^(n times p)$，$c in RR^n$。考虑问题

  $ argmin_(x in RR^p) mu norm(x)_1 + h(A x - b), $ <eq-recast-lasso>

  其中 $mu > 0$ 是罚参数。应用下确界后复合技巧得到等价问题 $argmin_z (A □ mu norm(dot)_1)(z) + h(z - b)$。采用 FBS 的 FPI 为 $z^(k+1) = Prox_(alpha A □ mu norm(dot)_1)(z^k - alpha nabla h(z^k - b))$。证明它等价于

  #align(center, math.equation(block: true, numbering: none, $c^k = A x^k - alpha nabla h(A x^k - b); quad x^(k+1) in argmin_x (mu norm(x)_1 + 1/(2 alpha) norm(A x - c^k)^2).$))

  该方法在什么条件下收敛？
  *注记。* $x^(k+1)$-迭代点的子问题是 LASSO，我们已在 §2.7.4 中讨论。（事实上，若 $h = norm(dot)_2$，当前问题就是 LASSO。）许多成熟的软件包能有效求解非常大的 LASSO 问题，所给方法可以受益于这些软件包。]

#exer("3.14")[线性化乘子法与 PDHG。证明线性化乘子法等价于 $g = delta_({b})$ 的特殊情形下的 PDHG。
  *提示。* 从线性化乘子法出发，定义 $v^0 = u^0 + alpha(A x^0 - b)$ 与 $v^(k+1) = v^k + alpha(A(2 x^(k+1) - x^k) - b)$，并消去 $u^k$。]

#exer("3.15")[Chen–Teboulle 是变度量 PPM。考虑原问题 $argmin_(x in RR^n) f(x) + g(A x)$，其中 $f$ 是 $RR^n$ 上的 CCP 函数，$g$ 是 $RR^m$ 上的 CCP 函数，$A in RR^(m times n)$，它由 Lagrangian（关于 $(x, z)$ 凸、关于 $u$ 凹）$L(x, z, u) = f(x) + g(z) + ⟨u, A x - z⟩$ 生成。证明 Chen–Teboulle 方法

  #align(center, math.equation(block: true, numbering: none, $p^(k+1) = u^k + alpha(A x^k - z^k); quad x^(k+1) = Prox_(alpha f)(x^k - alpha A^top p^(k+1)); quad z^(k+1) = Prox_(alpha g)(z^k + alpha p^(k+1)); quad u^(k+1) = u^k + alpha(A x^(k+1) - z^(k+1))$))

  等价于作用于 $partial L$ 的变度量邻近点法的实例，其中

  #align(center, math.equation(block: true, numbering: none, $M = mat(alpha^(-1) I, 0, -A^top; 0, alpha^(-1) I, I; -A, I, alpha^(-1) I).$))

  *注记。* Chen–Teboulle 方法于 1994 年发表 [113]，这一联系由 Becker 于 2019 年指出 [32]。]

#exer("3.16")[Chen–Teboulle 是线性化乘子法。考虑问题 $argmin_(x in RR^n, z in RR^m) f(x) + g(z)$，s.t. $A x - z = 0$，其中 $f$ 是 $RR^n$ 上的 CCP 函数，$g$ 是 $RR^m$ 上的 CCP 函数，$A in RR^(m times n)$。证明习题 3.15 的 Chen–Teboulle 方法等价于线性化乘子法的实例。
  *注记。* Chen–Teboulle 方法于 1994 年发表 [113]，这一联系由 Ma 于 2020 年指出 [268]。]

#exer("3.17")[PAPC/PDFP2O 与 Condat–Vũ 的统一。考虑由 Lagrangian $L(x, u) = h(x) + ⟨u, A x⟩ - g^*(u)$ 生成的原–对偶问题对 $argmin_(x in RR^n) h(x) + g(A x)$ 与 $argmax_(u in RR^m) -h^*(-A^top u) - g^*(u)$，其中 $g$ 是 $RR^m$ 上的 CCP 函数，$h$ 是 $RR^n$ 上可微的 CCP 函数，$A in RR^(m times n)$。PAPC/PDFP2O 方法

  #align(center, math.equation(block: true, numbering: none, $u^(k+1) = Prox_(beta g^*)(u^k + beta A(x^k - alpha A^top u^k - alpha nabla h(x^k))); quad x^(k+1) = x^k - alpha A^top u^(k+1) - alpha nabla h(x^k)$))

  可以推导为以度量矩阵 $M = mat((1\/alpha)I, 0; 0, (1\/beta)I - alpha A A^top)$ 的变度量 FBS。Condat–Vũ 的第二版本（参见习题 3.5）

  #align(center, math.equation(block: true, numbering: none, $u^(k+1) = Prox_(beta g^*)(u^k + beta A x^k); quad x^(k+1) = x^k - alpha A^top (2 u^(k+1) - u^k) - alpha nabla h(x^k)$))

  可以推导为以度量矩阵 $M = mat((1\/alpha)I, A^top; A, (1\/beta)I)$ 的变度量 FBS。设 $B in RR^(m times n)$ 满足 $A B^top = B A^top$。在本题中，使用度量矩阵

  #align(center, math.equation(block: true, numbering: none, $M = mat((1\/alpha)I, B^top; B, (1\/beta)I + alpha(B B^top - A A^top))$))

  推导

  #align(center, math.equation(block: true, numbering: none, $u^(k+1) = Prox_(beta g^*)(beta A x^k + (I + alpha beta(B - A)A^top)u^k + alpha beta(B - A) nabla h(x^k)); quad x^(k+1) = x^k - alpha A^top u^(k+1) - alpha nabla h(x^k) - alpha B^top (u^(k+1) - u^k)$))

  为变度量 FBS 的实例。注意当 $B = 0$ 时恢复 PAPC，当 $B = A$ 时恢复 Condat–Vũ。证明若完全对偶成立、$h$ 是 $L$-光滑的、$alpha > 0$、$beta > 0$、$alpha < L\/2$ 且

  #align(center, math.equation(block: true, numbering: none, $alpha beta lambda_max(B^top B) < (2/(alpha L) - 1)(1 - alpha beta lambda_max(A^top A)),$))

  则该方法收敛。可以使用（不必证明）

  #align(center, math.equation(block: true, numbering: none, $M^(-1) = mat(alpha I + alpha^2 beta B^top (I - alpha beta A A^top)^(-1) B, -alpha beta B^top (I - alpha beta A A^top)^(-1); -alpha beta(I - alpha beta A^top A)^(-1) B, beta(I - alpha beta A A^top)^(-1)).$))

  *提示。* $A B^top = B A^top$ 蕴涵 $B B^top - A A^top = (B - A)(A + B)^top$。
  *注记。* 这一统一由 Ko、Yu 与 Won 于 2019 年提出 [225]。]

#exer("3.18")[变度量 DYS。考虑三算子分裂问题 $"求" x in RR^d: 0 in (bb(A) + bb(B) + bb(C))x$，其中 $bb(A)$、$bb(B)$、$bb(C)$ 是 $RR^d$ 上的极大单调算子，且 $Zer(bb(A) + bb(B) + bb(C)) != emptyset$。证明若 $M in RR^(d times d)$ 对称正定且 $M^(-1\/2) bb(C) M^(-1\/2)$ 是 $gamma$-余强制的，则当 $alpha in (0, 2 gamma)$ 时，

  #align(center, math.equation(block: true, numbering: none, $x^(k+1\/2) = bb(J)_(alpha M^(-1) bb(B)) z^k; quad x^(k+1) = bb(J)_(alpha M^(-1) bb(A))(2 x^(k+1\/2) - z^k - alpha M^(-1) bb(C) x^(k+1\/2)); quad z^(k+1) = z^k + x^(k+1) - x^(k+1\/2)$))

  收敛。]

#exer("3.19")[通过变度量 DYS 推导 PD3O。考虑问题 $argmin_(x in RR^n) f(x) + h(x) + g(A x)$，其中 $h : RR^n -> RR$ 是 CCP 且 $L$-光滑的，$f$ 是 $RR^n$ 上的 CCP 函数，$g$ 是 $RR^m$ 上的 CCP 函数，$A in RR^(m times n)$。假设 $L(x, u) = f(x) + h(x) + ⟨u, A x⟩ - g^*(u)$ 有鞍点。考虑 $partial L$ 的如下分解：

  #align(center, math.equation(block: true, numbering: none, $partial L(x, u) = underbrace(mat(A^top u, -A x + partial g^*(u)), = bb(A)(x,u)) + underbrace(vec(partial f(x), 0), = bb(B)(x,u)) + underbrace(vec(nabla h(x), 0), = bb(C)(x,u)).$))

  设 $alpha > 0$、$beta > 0$，考虑度量矩阵

  #align(center, math.equation(block: true, numbering: none, $M = mat(I\/alpha, 0; 0, beta I - alpha^2 A^top A).$))

  (a) $M$ 在什么条件下正定？
  (b) 在什么条件下，带给定 $partial L$ 分解的变度量 DYS

  #align(center, math.equation(block: true, numbering: none, $y^(k+1\/2) = bb(J)_(alpha M^(-1) bb(B)) z^k; quad y^(k+1) = bb(J)_(alpha M^(-1) bb(A))(2 y^(k+1\/2) - z^k - alpha M^(-1) bb(C) y^(k+1\/2)); quad z^(k+1) = z^k + y^(k+1) - y^(k+1\/2)$))

  收敛？
  (c) 证明 (b) 中的变度量 DYS 等价于 PD3O：

  #align(center, math.equation(block: true, numbering: none, $x^(k+1) = Prox_(alpha f)(x^k - alpha A^top u^k - alpha nabla h(x^k)); quad u^(k+1) = Prox_(beta g^*)(u^k + beta A(2 x^(k+1) - x^k + alpha nabla h(x^k) - alpha nabla h(x^(k+1)))).$))

  *提示。* 对 (c)，使用 $z^k = vec(p^k, q^k)$、$y^(k+1\/2) = vec(x^k, w^k)$、$y^(k+1) = vec(r^k, u^k)$。
  *注记。* 在习题 3.12 中，我们通过 BCV 技巧推导 PD3O，得到了步长要求 $alpha beta lambda_max(A A^top) <= 1$ 与 $alpha < 2\/L$。由于本题的目的是得到另一种推导，回答时可以不引用先前的分析。
  *注记。* 把 PD3O 推导为变度量 DYS 的工作最早由 Yan 在其报告幻灯片中给出 [471]，后来由 Salim、Condat、Mishchenko 与 Richtárik 于 2020 年正式发表 [383]。]
