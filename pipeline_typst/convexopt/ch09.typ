// 第 9 章 分裂方法中的对偶性
#import "style.typ": *

#counter(math.equation).update(0)
#counter("example").update(0)

= 分裂方法中的对偶性

本章介绍 Attouch–Théra 对偶，这是一个针对单调包含问题的对偶框架，它类似于但比凸对偶更简单。凸对偶有若干不同且互补的解释，Attouch–Théra 对偶取其中一个并将其推广到算子。

我们讨论 Attouch–Théra 对偶与 §2.7.1 的基本分裂方法之间的紧密联系。这是 §2.7.2 中省略的一个理论细节，而对偶性提供了更完整的理解。此外，Attouch–Théra 对偶具有算法上的用处，因为对偶解可以证验原问题解的正确性。

== Fenchel 对偶

在 Fenchel 对偶中，原问题为

#subeq("(F-P)", $ argmin_(x in RR^n) f(x) + g(x), $)

其中 $f$ 与 $g$ 是 CCP 函数，对偶问题为

#subeq("(F-D)", $ argmax_(u in RR^n) -f^*(-u) - g^*(u). $)

这对原–对偶问题由 Lagrangian

#align(center, math.equation(block: true, numbering: none, $L(x, u) = f(x) + ⟨x, u⟩ - g^*(u)$))

生成。如 §1.3.9 所讨论，Fenchel 对偶（更一般地，凸对偶）中完全对偶何时成立的问题十分微妙。

现在我们讨论 Fenchel 对偶的一种解释，稍后将把它推广到算子。为简单起见，假设完全对偶成立且 $f$、$g$、$f^*$、$g^*$ 可微。在这些假设下，原问题等价于

#align(center, math.equation(block: true, numbering: none, $"求"_(x in RR^n) quad 0 = nabla f(x) + nabla g(x),$))

我们把它解释为寻找一点 $x$，使得 $f$ 与 $g$ 在 $x$ 处的梯度之和为 0。回忆 §2.1 中 $nabla f^* = (nabla f)^(-1)$。在这些假设下，对偶问题等价于

#align(center, math.equation(block: true, numbering: none, $"求"_(u in RR^n) quad (nabla f)^(-1)(-u) = (nabla g)^(-1)(u),$))

我们把它解释为寻找梯度 $u$，使得 $nabla f$ 产生 $-u$ 的点与 $nabla g$ 产生 $u$ 的点一致。当 $f$、$g$、$f^*$、$g^*$ 不可微时，可以用次梯度作类似论证。

这是凸对偶众多观点之一：原问题的观点是寻找变量 $x$，而对偶问题的观点是寻找次梯度 $u$。

== Attouch–Théra 对偶

考虑单调包含问题

#align(center, math.equation(block: true, numbering: none, $"求"_(x in RR^n) quad 0 in (bb(A) + bb(B))x,$))

其中 $bb(A)$ 与 $bb(B)$ 极大单调。定义 $bb(A)^(- >) = (-bb(I)) bb(A)^(-1) (-bb(I))$，即 $bb(A)^(- >)(u) = -bb(A)^(-1)(-u)$。Attouch–Théra 对偶单调包含问题为

#align(center, math.equation(block: true, numbering: none, $"求"_(u in RR^n) quad 0 in (bb(A)^(- >) + bb(B)^(-1))u.$))

Attouch–Théra 对偶在某种意义下比 Fenchel 对偶更容易，因为

#align(center, math.equation(block: true, numbering: none, $Zer(bb(A) + bb(B)) != emptyset <==> Zer(bb(A)^(- >) + bb(B)^(-1)) != emptyset.$))

这来自

#align(center, math.equation(block: true, numbering: none, $exists x [0 in (bb(A) + bb(B))x] <==> exists x, u [-u in bb(A)x, u in bb(B)x] <==> exists x, u [-x in bb(A)^(- >) u, x in bb(B)^(-1) u] <==> exists u [0 in (bb(A)^(- >) + bb(B)^(-1))u].$))

换言之，原问题解存在当且仅当对偶问题解存在。这里没有强对偶的概念，因为没有函数值。

在某种意义下，Attouch–Théra 对偶推广了 Fenchel 对偶，因为单调算子推广了凸函数的次微分算子。在另一种意义下，Attouch–Théra 对偶并未推广 Fenchel 对偶，因为 Attouch–Théra 对偶未能捕捉并洞察凸对偶的微妙之处与困难。在 Fenchel 对偶中，强对偶可能失败；原问题解可能存在而对偶解不存在，反之亦然。Attouch–Théra 对偶中没有这类病态现象的类比。

*对偶解作为证书。* 当用多值算子求解单调包含问题时，对偶解可以证验原问题解的正确性。因此，希望分裂方法能同时给出原问题与对偶单调包含问题的解。给定 $(x^?, u^?)$，可以通过检查 $-u^? in bb(A)x^?$ 与 $u^? in bb(B)x^?$ 来验证它确实是原–对偶解对。如果只给出原问题解，我们必须验证 $0 in bb(A)x^? + bb(B)x^?$。若没有有效方式计算 Minkowski 和 $bb(A)x^? + bb(B)x^?$，这可能很困难。（在计算机上，我们如何表示集合 $bb(A)x^?$ 与 $bb(B)x^?$，又如何计算 Minkowski 和？）

在实践中，用于验证原–对偶解“正确性”的方法必须能处理不精确性，因为迭代算法的输出至多近似正确。这一问题与如何为迭代方法设计有效的终止准则有关。为简洁起见，我们避开这一讨论。

== 分裂方法中的对偶性

现在我们给出 §2.7.1 的基本分裂与 Attouch–Théra 对偶之间的紧密联系。我们还将证明这些分裂是原–对偶的，即它们提供对偶信息。

=== FBS

采用 FBS 的 FPI

#align(center, math.equation(block: true, numbering: none, $x^(k+1\/2) = x^k - alpha bb(A)x^k; quad x^(k+1) = bb(J)_(alpha bb(B)) x^(k+1\/2)$))

通常不被看作原–对偶方法，因为没有显式引用对偶问题或对偶变量。然而，我们可以通过写成

#align(center, math.equation(block: true, numbering: none, $x^(k+1\/2) = x^k - alpha bb(A)x^k; quad u^(k+1\/2) = -bb(A)x^k; quad x^(k+1) = bb(J)_(alpha bb(B)) x^(k+1\/2); quad u^(k+1) = alpha^(-1)(x^(k+1\/2) - x^(k+1))$))

使该方法成为原–对偶的。注意 $u^(k+1) in bb(B)x^(k+1)$。容易验证，若 $x^k -> x^?$，则

#align(center, math.equation(block: true, numbering: none, $u^(k+1\/2) -> u^?, quad u^(k+1) -> u^?, quad u^? in Zer(bb(A)^(- >) + bb(B)^(-1)).$))

=== DRS

*不动点的刻画。* 利用 Attouch–Théra 对偶，我们现在可以更具体地刻画 PRS 与 DRS 算子的不动点：

#align(center, math.equation(block: true, numbering: none, $Fix(bb(R)_(alpha bb(A)) bb(R)_(alpha bb(B))) subset.eq Zer(bb(A) + bb(B)) + alpha Zer(bb(A)^(- >) + bb(B)^(-1)).$))

这来自

#align(center, math.equation(block: true, numbering: none, $z = bb(R)_(alpha bb(A)) bb(R)_(alpha bb(B)) z <==> z + 2 bb(J)_(alpha bb(A))(2 bb(J)_(alpha bb(B)) - bb(I))z - 2 bb(J)_(alpha bb(B)) z = z, x = bb(J)_(alpha bb(B)) z <==> bb(J)_(alpha bb(A))(x - alpha u) = x, z = x + alpha u, u in bb(B)x <==> x - alpha u = x + alpha v, v in bb(A)x, z = x + alpha u, u in bb(B)x <==> v = -u, v in bb(A)x, u in bb(B)x, z = x + alpha u <==> -u in bb(A)x, u in bb(B)x, z = x + alpha u <==> -u in bb(A)x, u in bb(B)x, -x in bb(A)^(- >) u, x in bb(B)^(-1) u, z = x + alpha u ==> 0 in (bb(A) + bb(B))x, 0 in (bb(A)^(- >) + bb(B)^(-1))u, z = x + alpha u.$))

由于最后一步不是等价关系，这一刻画是包含式而非等式。进一步的讨论见注记与参考文献部分。

*原–对偶形式的 DRS。* 通过写成

#align(center, math.equation(block: true, numbering: none, $x^(k+1\/2) = bb(J)_(alpha bb(B))(z^k); quad u^(k+1\/2) = 1/alpha (z^k - x^(k+1\/2)); quad x^(k+1) = bb(J)_(alpha bb(A))(2 x^(k+1\/2) - z^k); quad u^(k+1) = 1/alpha (x^(k+1) - x^(k+1\/2) + alpha u^(k+1\/2)); quad z^(k+1) = z^k + x^(k+1) - x^(k+1\/2),$))

我们可以使采用 DRS 的 FPI 更显式地成为原–对偶的。注意 $u^(k+1\/2) in bb(B) x^(k+1\/2)$ 且 $-u^(k+1) in bb(A) x^(k+1)$。容易验证，若 $Zer(bb(A) + bb(B)) != emptyset$，则

#align(center, math.equation(block: true, numbering: none, $x^(k+1\/2) -> x^?, quad x^(k+1) -> x^?, quad x^? in Zer(bb(A) + bb(B)); quad u^(k+1\/2) -> u^?, quad u^(k+1) -> u^?, quad u^? in Zer(bb(A)^(- >) + bb(B)^(-1)); quad z^k -> x^? + alpha u^?.$))

*DRS 的自对偶性质。* 有趣的是，PRS 与 DRS 在如下意义下是自对偶的：

#align(center, math.equation(block: true, numbering: none, $bb(R)_(bb(A)) bb(R)_(bb(B)) = bb(R)_(bb(A)^(- >)) bb(R)_(bb(B)^(-1)).$))

这来自使用 $bb(J)_(bb(A)^(- >)) = bb(I) + bb(J)_(bb(A))(-bb(I))$（见习题 9.1）以及逆预解式恒等式 $bb(J)_(bb(B)^(-1)) = bb(I) - bb(J)_(bb(B))$：

#align(center, math.equation(block: true, numbering: none, $(2 bb(J)_(bb(A)^(- >)) - bb(I))(2 bb(J)_(bb(B)^(-1)) - bb(I)) = (2 bb(J)_(bb(A))(-bb(I)) + bb(I))(bb(I) - 2 bb(J)_(bb(B))) = (2 bb(J)_(bb(A))(-bb(I)) + bb(I))(-bb(I))(2 bb(J)_(bb(B)) - bb(I)) = (2 bb(J)_(bb(A)) - bb(I))(2 bb(J)_(bb(B)) - bb(I)).$))

事实上，当 $alpha = 1$ 时，我们可以把采用 DRS 的 FPI 写成

#align(center, math.equation(block: true, numbering: none, $x^(k+1\/2) = bb(J)_(bb(B))(z^k); quad u^(k+1\/2) = bb(J)_(bb(B)^(-1))(z^k) = z^k - x^(k+1\/2); quad x^(k+1) = bb(J)_(bb(A))(2 x^(k+1\/2) - z^k); quad u^(k+1) = bb(J)_(bb(A)^(- >))(2 u^(k+1\/2) - z^k) = x^(k+1) - x^(k+1\/2) + u^(k+1\/2); quad z^(k+1) = z^k + x^(k+1) - x^(k+1\/2) = z^k + u^(k+1) - u^(k+1\/2).$))

这一迭代形式很好地揭示了对称性。（在算法上无需同时使用 $x$- 与 $u$-变量。）当 $alpha != 1$ 时，我们有类似但稍欠优雅的自对偶关系。

顺便指出，这一自对偶性质解释了为什么 §3.1 的下确界后复合技巧与 §3.2 的对偶化技巧产生相同的方法 ADMM。

=== DYS

对单调包含问题

#align(center, math.equation(block: true, numbering: none, $"求"_(x in RR^n) quad 0 in (bb(A) + bb(B) + bb(C))x,$))

其中 $bb(A)$、$bb(B)$、$bb(C)$ 极大单调且 $bb(C)$ 单值，我们考虑 Attouch–Théra 对偶

#align(center, math.equation(block: true, numbering: none, $"求"_(u in RR^n) quad 0 in ((bb(A) + bb(C))^(- >) + bb(B)^(-1))u.$))

考虑 DYS 算子 $bb(I) - bb(J)_(alpha bb(B)) + bb(J)_(alpha bb(A))(bb(R)_(alpha bb(B)) - alpha bb(C) bb(J)_(alpha bb(B)))$。用与前面类似的步骤，可以刻画不动点：

#align(center, math.equation(block: true, numbering: none, $Fix(bb(I) - bb(J)_(alpha bb(B)) + bb(J)_(alpha bb(A))(bb(R)_(alpha bb(B)) - alpha bb(C) bb(J)_(alpha bb(B)))) subset.eq Zer(bb(A) + bb(B) + bb(C)) + alpha Zer((bb(A) + bb(C))^(- >) + bb(B)^(-1)).$))

通过写成

#align(center, math.equation(block: true, numbering: none, $x^(k+1\/2) = bb(J)_(alpha bb(B))(z^k); quad u^(k+1\/2) = 1/alpha (z^k - x^(k+1\/2)); quad x^(k+1) = bb(J)_(alpha bb(A))(2 x^(k+1\/2) - z^k - alpha bb(C) x^(k+1\/2)); quad u^(k+1) = 1/alpha (x^(k+1) - x^(k+1\/2) + alpha u^(k+1\/2)); quad z^(k+1) = z^k + x^(k+1) - x^(k+1\/2),$))

我们可以使采用 DYS 的 FPI 更显式地成为原–对偶的。注意 $u^(k+1\/2) in bb(B) x^(k+1\/2)$ 且 $-u^(k+1) in bb(A) x^(k+1) + bb(C) x^(k+1\/2)$。容易验证，若 $z^k -> z^?$，则

#align(center, math.equation(block: true, numbering: none, $x^(k+1\/2) -> x^?, quad x^(k+1) -> x^?, quad x^? in Zer(bb(A) + bb(B) + bb(C)); quad u^(k+1\/2) -> u^?, quad u^(k+1) -> u^?, quad u^? in Zer((bb(A) + bb(C))^(- >) + bb(B)^(-1)); quad z^k -> x^? + alpha u^?.$))

最后注意，DYS 不是自对偶的，因为它使用了 $bb(C)$ 的一次求值——一个原操作。

#unnumhead[文献注记]

Fenchel 对偶由 Fenchel 于 1949 年形式化 [153]。尽管 Attouch–Théra 对偶以 Attouch 与 Théra 1996 年的论文 [9] 命名，它最早由 Mercier 于 1980 年形式化 [274, 第 40 页]。DRS 的自对偶性质最早由 Eckstein 于 1989 年给出 [143, 引理 3.6 第 133 页]，并在 [19, 481, 51, 54] 中进一步研究。

一般地，$Fix(bb(R)_(alpha bb(A)) bb(R)_(alpha bb(B))) != Zer(bb(A) + bb(B)) + alpha Zer(bb(A)^(- >) + bb(B)^(-1))$。反例见习题 9.4，完整刻画 $Fix(bb(R)_(alpha bb(A)) bb(R)_(alpha bb(B)))$ 见习题 9.6。

若

#align(center, math.equation(block: true, numbering: none, $u in bb(A)x, v in bb(A)y, ⟨u - v, x - y⟩ = 0 => v in bb(A)x, u in bb(A)y,$))

则称单调算子是半单调的（paramonotone）。Bruck 最早提出了这一概念但未命名 [69]。Censor、Iusem 与 Zenios 把它命名为半单调性 [92]。Bauschke、Boţ、Hare 与 Moursi [19] 证明，若 $bb(A)$ 与 $bb(B)$ 是半单调的，则可以用等式刻画 PRS 与 DRS 的不动点：

#align(center, math.equation(block: true, numbering: none, $Fix(bb(R)_(alpha bb(A)) bb(R)_(alpha bb(B))) = Zer(bb(A) + bb(B)) + alpha Zer(bb(A)^(- >) + bb(B)^(-1)).$))

（CCP 函数的次微分算子是半单调的。参见习题 9.5。）

#unnumhead[习题]

#exer("9.1")[逆预解式恒等式的变体。证明 $bb(J)_(bb(A)^(- >)) - bb(J)_(bb(A))(-bb(I)) = bb(I)$。]

#exer("9.2")[证明 DYS 算子的不动点满足

  #align(center, math.equation(block: true, numbering: none, $Fix(bb(I) - bb(J)_(alpha bb(B)) + bb(J)_(alpha bb(A))(bb(R)_(alpha bb(B)) - alpha bb(C) bb(J)_(alpha bb(B)))) subset.eq Zer(bb(A) + bb(B) + bb(C)) + alpha Zer((bb(A) + bb(C))^(- >) + bb(B)^(-1)).$))]

#exer("9.3")[设 $x in RR$，

  #align(center, math.equation(block: true, numbering: none, $f(x) = cases(-sqrt(x) &"若" x >= 0, infinity &"否则",) quad g(x) = delta_({0})(x).$))

  证明：虽然原问题 $argmin_(x in RR) f(x) + g(x)$ 有解，其 Fenchel 对偶 $argmax_(u in RR) -f^*(-u) - g^*(u)$ 却没有解。再证明 $argmin(f + g) != Zer(partial f + partial g)$。]

#exer("9.4")[考虑算子

  #align(center, math.equation(block: true, numbering: none, $bb(A) = NN_(RR_+^2), quad bb(B) = mat(0, -1; 1, 0),$))

  其中 $RR_+^2 = {(x_1, x_2) in RR^2 | x_1 >= 0, x_2 >= 0}$。证明：
  (a) $Zer(bb(A) + bb(B)) = {(x_1, 0) in RR^2 | x_1 >= 0}$；
  (b) $Zer(bb(A)^(- >) + bb(B)^(-1)) = {(0, u_2) in RR^2 | u_2 >= 0}$；
  (c) $Fix(bb(R)_(bb(A)) bb(R)_(bb(B))) = {(z, z) in RR^2 | z >= 0}$；

  并得出结论 $Fix(bb(R)_(bb(A)) bb(R)_(bb(B))) != Zer(bb(A) + bb(B)) + Zer(bb(A)^(- >) + bb(B)^(-1))$。
  *提示。* 利用 $bb(B)^(-1) = -bb(B)$，$bb(J)_(bb(B)) = 1\/2 mat(1, 1; -1, 1)$，$bb(R)_(bb(B)) = -bb(B)$，以及

  #align(center, math.equation(block: true, numbering: none, $NN_(RR_+^2)(x) = cases({y in RR^2 | y_1 <= 0, y_2 <= 0, ⟨x, y⟩ = 0} &"若" x in RR_+^2, emptyset &"若" x in.not RR_+^2.)$))

  *注记。* 这一反例归功于 Bauschke、Boţ、Hare 与 Moursi [19]。]

#exer("9.5")[Fenchel 对偶下 DRS 的不动点。考虑 Fenchel 对偶设定，其原问题与对偶问题为

  #align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) f(x) + g(x), quad argmax_(u in RR^n) -f^*(-u) - g^*(u),$))

  其中 $f$ 与 $g$ 是 $RR^n$ 上的 CCP 函数，由 $L(x, u) = f(x) + ⟨x, u⟩ - g^*(u)$ 生成。假设完全对偶成立。写 $X^?$ 与 $U^?$ 为原问题与对偶问题解的集合。证明

  #align(center, math.equation(block: true, numbering: none, $Fix(bb(R)_(alpha partial f) bb(R)_(alpha partial g)) = X^? + alpha U^?.$))

  *提示。* 注意 $[x^? in X^? "且" u^? in U^?]$ 当且仅当 $[(x^?, u^?) "是" L "的鞍点"]$。]

#exer("9.6")[通过原–对偶包含刻画 DRS 的不动点。考虑 Attouch–Théra 对偶设定，其原问题与对偶问题为

  #align(center, math.equation(block: true, numbering: none, $"求"_(x in RR^n) quad 0 in (bb(A) + bb(B))x, quad "求"_(u in RR^n) quad 0 in (bb(A)^(- >) + bb(B)^(-1))u,$))

  其中 $bb(A)$ 与 $bb(B)$ 是 $RR^n$ 上的极大单调算子。写 $X^?$ 与 $U^?$ 为原问题与对偶问题解的集合。考虑原–对偶包含问题

  #align(center, math.equation(block: true, numbering: none, $"求"_(x, u in RR^n) quad mat(bb(A), bb(I); -bb(I), bb(B)^(-1)) vec(x, u) = vec(bb(A)x + u, -x + bb(B)^(-1) u) ∋ 0,$))

  并写 $Phi^? subset.eq RR^n times RR^n$ 为其解集。证明：
  (a) $mat(I, 0) Phi^? = X^?$；
  (b) $mat(0, I) Phi^? = U^?$；
  (c) $mat(I, I) Phi^? = Fix(bb(R)_(bb(A)) bb(R)_(bb(B)))$，

  其中 $0, I in RR^(n times n)$ 是零矩阵与单位矩阵。
  *说明。* 对任意 $A, B in RR^(n times n)$，$mat(A, B) Phi^? = {A x^? + B u^? | (x^?, u^?) in Phi^?}$。
  *提示。* 对 (a)，使用等价关系

  #align(center, math.equation(block: true, numbering: none, $0 in bb(A)x^? + bb(B)x^? <==> exists u^? "使" 0 in bb(A)x^? + u^?, u^? in bb(B)x^? <==> exists u^? "使" 0 in bb(A)x^? + u^?, 0 in -x^? + bb(B)^(-1) u^?.$))

  *注记。* 这一结果最早由 Bauschke、Boţ、Hare 与 Moursi [19, 定理 4.5] 建立。集合 $Phi^?$ 也称为“扩展解集”，最早由 Eckstein 与 Svaiter [150] 研究。]
