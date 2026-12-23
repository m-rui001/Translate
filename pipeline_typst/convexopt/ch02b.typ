#import "style.typ": *
// 第 2 章（续）

== 邻近点法

考虑问题

#align(center, math.equation(block: true, numbering: none, $"求" quad 0 in bb(A)x,$))

其中 $x in RR^n$，$bb(A)$ 是极大单调的。该问题等价于求 $bb(J)_(alpha bb(A))$ 的不动点，因为对任意 $alpha > 0$ 有 $Zer bb(A) = Fix bb(J)_(alpha bb(A))$。FPI

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = bb(J)_(alpha bb(A))(x^k),$))

称为邻近点法（PPM）或邻近极小化，只要解存在它就收敛到解，因为 $bb(J)_(alpha bb(A))$ 是平均的。

=== 乘子法

考虑由 Lagrangian $L(x, u) = f(x) + ⟨u, A x - b⟩$ 生成的 (1.6) 与 (1.7) 的原–对偶问题对：

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n, A x = b) f(x) quad "与" quad argmax_(u in RR^m) -f^*(-A^top u) - b^top u.$))

例 1.11 中讨论的相应增广 Lagrangian 为

#align(center, math.equation(block: true, numbering: none, $L_alpha (x, u) = f(x) + ⟨u, A x - b⟩ + alpha/2 norm(A x - b)^2.$))

*乘子法。* 假设 $R(A^top) inter ri dom f^* != emptyset$。记对偶函数为 $g(u) = f^*(-A^top u) + b^top u$。利用 (2.6) 与 (2.8)，可以把带 $alpha > 0$ 的 FPI $u^(k+1) = bb(J)_(alpha partial g)(u^k)$ 写成

#align(center, math.equation(block: true, numbering: none, $x^(k+1) in argmin_x L_alpha (x, u^k); quad u^(k+1) = u^k + alpha (A x^(k+1) - b),$))

这称为乘子法，也称为增广 Lagrangian 法或 ALM。第一步是极小化增广 Lagrangian，第二步是乘子更新。

若对偶解存在且 $alpha > 0$，则 $u^k -> u^?$。若进一步假设 $f$ 严格凸，则可以证明 $x^k -> x^?$。见习题 2.18 与 10.4。

*乘子邻近法。* 利用 (2.7)，可以把带 $alpha > 0$ 的 FPI $(x^(k+1), u^(k+1)) = bb(J)_(alpha partial L)(x^k, u^k)$ 写成

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = argmin_x (L_alpha (x, u^k) + 1/(2 alpha) norm(x - x^k)^2); quad u^(k+1) = u^k + alpha (A x^(k+1) - b),$))

这称为乘子邻近法，也称为增广 Lagrangian 邻近法。第一步是极小化带附加邻近项的增广 Lagrangian，第二步是乘子更新。若完全对偶成立且 $alpha > 0$，则 $x^k -> x^?$ 且 $u^k -> u^?$。

当乘子邻近法与线性化技巧结合时，它变得非常有用。我们在 §3.5 中讨论这一点。

== 算子分裂

考虑求 $x in Zer (bb(A) + bb(B))$ 或 $x in Zer (bb(A) + bb(B) + bb(C))$ 的单调包含问题，其中 $bb(A)$、$bb(B)$ 与 $bb(C)$ 极大单调。本节介绍几种基本分裂格式，它们把这些单调包含问题转化为由 $bb(A)$、$bb(B)$、$bb(C)$ 及其预解式构造的平均算子的不动点方程。

关键技术是：把给定的优化问题表述为单调包含问题，应用一种基本分裂格式，然后使用 §2.4.2 讨论的不动点迭代，或 §5 与 §6 的随机化坐标、异步变体。本书第一部分的主旨是：范围广泛的方法都可以通过这一统一途径推导和分析。

=== 基本分裂格式

*前向–后向分裂与后向–前向分裂。* 考虑问题

#align(center, math.equation(block: true, numbering: none, $"求" quad 0 in (bb(A) + bb(B))x,$))

其中 $x in RR^n$，$bb(A)$ 与 $bb(B)$ 极大单调且 $bb(A)$ 单值。则对任意 $alpha > 0$，有

#align(center, math.equation(block: true, numbering: none, $0 in (bb(A) + bb(B))x <==> 0 in (bb(I) + alpha bb(B))x - (bb(I) - alpha bb(A))x <==> (bb(I) + alpha bb(B))x ∋ (bb(I) - alpha bb(A))x <==> x = bb(J)_(alpha bb(B))(bb(I) - alpha bb(A))x.$))

因此，$x$ 是解当且仅当它是 $bb(J)_(alpha bb(B))(bb(I) - alpha bb(A))$ 的不动点。这一分裂称为前向–后向分裂（FBS）。

假设 $bb(A)$ 是 $beta$-余强制的且 $alpha in (0, 2 beta)$。则前向步 $bb(I) - alpha bb(A)$ 与后向步 $(bb(I) + alpha bb(B))^(-1)$ 都是平均的。因此复合 $bb(J)_(alpha bb(B))(bb(I) - alpha bb(A))$ 是平均算子。

采用 FBS 的 FPI

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = bb(J)_(alpha bb(B))(x^k - alpha bb(A) x^k)$))

在 $alpha in (0, 2 beta)$ 且 $Zer (bb(A) + bb(B)) != emptyset$ 时收敛。

我们也可以考虑交换次序的类似分裂：

#align(center, math.equation(block: true, numbering: none, $0 in (bb(A) + bb(B))x <==> (bb(I) + alpha bb(B))x ∋ (bb(I) - alpha bb(A))x <==> z = (bb(I) - alpha bb(A))x, z in (bb(I) + alpha bb(B))x <==> z = (bb(I) - alpha bb(A))x, bb(J)_(alpha bb(B)) z = x <==> z = (bb(I) - alpha bb(A)) bb(J)_(alpha bb(B)) z, bb(J)_(alpha bb(B)) z = x.$))

因此，$x$ 是解当且仅当存在 $z in Fix (bb(I) - alpha bb(A)) bb(J)_(alpha bb(B))$ 使得 $x = bb(J)_(alpha bb(B)) z$。这一分裂称为后向–前向分裂（BFS）。

采用 BFS 的 FPI

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = bb(J)_(alpha bb(B)) z^k; quad z^(k+1) = x^(k+1) - alpha bb(A) x^(k+1)$))

在 $alpha in (0, 2 beta)$ 且 $Zer (bb(A) + bb(B)) != emptyset$ 时收敛。

由于 BFS 就是交换了次序的 FBS，BFS 似乎是不必要的复杂化。事实上，若 FBS 的起点 $x^0$ 与 BFS 的起点 $z^0$ 满足 $x^0 = bb(J)_(alpha bb(B)) z^0$，则采用 FBS 与 BFS 的 FPI 具有相同的迭代点。然而我们后面会看到，在使用 §5 与 §6 的随机化或异步坐标不动点迭代时，BFS 使用起来可能更自然。

*Peaceman–Rachford 分裂与 Douglas–Rachford 分裂。* 考虑问题

#align(center, math.equation(block: true, numbering: none, $"求" quad 0 in (bb(A) + bb(B))x,$))

其中 $x in RR^n$，$bb(A)$ 与 $bb(B)$ 极大单调。

对任意 $alpha > 0$，有

#align(center, math.equation(block: true, numbering: none, $0 in (bb(A) + bb(B))x <==> 0 in (bb(I) + alpha bb(A))x - (bb(I) - alpha bb(B))x <==> 0 in (bb(I) + alpha bb(A))x - bb(R)_(alpha bb(B))(bb(I) + alpha bb(B))x <==> 0 in (bb(I) + alpha bb(A))x - bb(R)_(alpha bb(B)) z, z in (bb(I) + alpha bb(B))x <==> bb(R)_(alpha bb(B)) z in (bb(I) + alpha bb(A)) bb(J)_(alpha bb(B)) z, x = bb(J)_(alpha bb(B)) z <==> bb(J)_(alpha bb(A)) bb(R)_(alpha bb(B)) z = bb(J)_(alpha bb(B)) z, x = bb(J)_(alpha bb(B)) z <==> bb(R)_(alpha bb(A)) bb(R)_(alpha bb(B)) z = z, x = bb(J)_(alpha bb(B)) z,$))

其中使用了 (2.13)。因此，$x$ 是解当且仅当存在 $z in Fix bb(R)_(alpha bb(A)) bb(R)_(alpha bb(B))$ 使得 $x = bb(J)_(alpha bb(B)) z$。这一分裂称为 Peaceman–Rachford 分裂（PRS）。

由于算子 $bb(R)_(alpha bb(A)) bb(R)_(alpha bb(B))$ 仅仅是按非扩张的，采用 PRS 的 FPI

$ z^(k+1) = bb(R)_(alpha bb(A)) bb(R)_(alpha bb(B))(z^k) $ <eq-prs>

并不保证收敛。见习题 2.27。

为保证收敛，我们取平均。对任意 $alpha > 0$，有

#align(center, math.equation(block: true, numbering: none, $0 in (bb(A) + bb(B))x <==> (1/2 bb(I) + 1/2 bb(R)_(alpha bb(A)) bb(R)_(alpha bb(B)))(z) = z, x = bb(J)_(alpha bb(B))(z).$))

这一分裂称为 Douglas–Rachford 分裂（DRS）。

采用 DRS 的 FPI

#align(center, math.equation(block: true, numbering: none, $x^(k+1\/2) = bb(J)_(alpha bb(B))(z^k); quad x^(k+1) = bb(J)_(alpha bb(A))(2 x^(k+1\/2) - z^k); quad z^(k+1) = z^k + x^(k+1) - x^(k+1\/2)$))

在 $Zer (bb(A) + bb(B)) != emptyset$ 时对任意 $alpha > 0$ 收敛。见习题 2.26。

我们可以把 $x^(k+1\/2)$- 与 $x^(k+1)$-迭代点看作具有不同性质的解的估计。例如，若 $bb(J)_(alpha bb(B))$ 是到某个约束集合上的投影，则 $x^(k+1\/2)$-迭代点严格满足这些约束。

*Davis–Yin 分裂。* 考虑问题

#align(center, math.equation(block: true, numbering: none, $"求" quad 0 in (bb(A) + bb(B) + bb(C))x,$))

其中 $x in RR^n$，$bb(A)$、$bb(B)$ 与 $bb(C)$ 极大单调且 $bb(C)$ 单值。

则对任意 $alpha > 0$，有

#align(center, math.equation(block: true, numbering: none, $0 in (bb(A) + bb(B) + bb(C))x <==> 0 in (bb(I) + alpha bb(A))x - (bb(I) - alpha bb(B))x + alpha bb(C)x <==> 0 in (bb(I) + alpha bb(A))x - bb(R)_(alpha bb(B))(bb(I) + alpha bb(B))x + alpha bb(C)x <==> 0 in (bb(I) + alpha bb(A))x - bb(R)_(alpha bb(B)) z + alpha bb(C)x, z in (bb(I) + alpha bb(B))x <==> (bb(R)_(alpha bb(B)) - alpha bb(C) bb(J)_(alpha bb(B)))z in (bb(I) + alpha bb(A)) bb(J)_(alpha bb(B)) z, x = bb(J)_(alpha bb(B)) z <==> bb(J)_(alpha bb(A))(bb(R)_(alpha bb(B)) - alpha bb(C) bb(J)_(alpha bb(B)))z = bb(J)_(alpha bb(B)) z, x = bb(J)_(alpha bb(B)) z <==> (bb(R)_(alpha bb(A))(bb(R)_(alpha bb(B)) - alpha bb(C) bb(J)_(alpha bb(B))) - alpha bb(C) bb(J)_(alpha bb(B)))z = z, x = bb(J)_(alpha bb(B)) z <==> (1/2 bb(I) + 1/2 bb(T))z = z, x = bb(J)_(alpha bb(B)) z,$))

其中 $bb(T) = bb(R)_(alpha bb(A))(bb(R)_(alpha bb(B)) - alpha bb(C) bb(J)_(alpha bb(B))) - alpha bb(C) bb(J)_(alpha bb(B))$。

因此 $x$ 是解当且仅当存在 $z in Fix (1\/2 bb(I) + 1\/2 bb(T))$ 使得 $x = bb(J)_(alpha bb(B)) z$。这一分裂称为 Davis–Yin 分裂（DYS）。我们也可以写成

#align(center, math.equation(block: true, numbering: none, $(1\/2) bb(I) + (1\/2) bb(T) = bb(I) - bb(J)_(alpha bb(B)) + bb(J)_(alpha bb(A))(bb(R)_(alpha bb(B)) - alpha bb(C) bb(J)_(alpha bb(B))).$))

假设 $bb(C)$ 是 $beta$-余强制的且 $alpha in (0, 2 beta)$，则 $(1\/2) bb(I) + (1\/2) bb(T)$ 是平均的。我们将在 §13 中把这一点作为定理 28 证明。$bb(T)$ 本身未必非扩张。采用 DYS 的 FPI

#align(center, math.equation(block: true, numbering: none, $x^(k+1\/2) = bb(J)_(alpha bb(B))(z^k); quad x^(k+1) = bb(J)_(alpha bb(A))(2 x^(k+1\/2) - z^k - alpha bb(C) x^(k+1\/2)); quad z^(k+1) = z^k + x^(k+1) - x^(k+1\/2)$))

在 $alpha in (0, 2 beta)$ 且 $Zer (bb(A) + bb(B) + bb(C)) != emptyset$ 时收敛。注意当 $bb(A) = 0$ 时 DYS 退化为 BFS，当 $bb(B) = 0$ 时退化为 FBS，当 $bb(C) = 0$ 时退化为 DRS。

=== 凸优化的分裂与完全对偶

在 §3 中，我们将把基本分裂与各种技巧结合起来，推导范围广泛的方法。本节直接按原样把基本分裂应用于凸优化问题。

*邻近梯度法。* 考虑问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) f(x) + g(x),$))

其中 $f$ 与 $g$ 是 $RR^n$ 上的 CCP 函数，且 $f$ 可微。则 $x$ 是解当且仅当 $x in Zer (nabla f + partial g)$。

采用 FBS 的 FPI 为

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = Prox_(alpha g)(x^k - alpha nabla f(x^k)),$))

这也称为邻近梯度法。假设原问题解存在、$f$ 是 $L$-光滑的且 $alpha in (0, 2\/L)$，则 $x^k -> x^?$。

我们可以把邻近梯度法等价地写成

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = argmin_x (f(x^k) + ⟨nabla f(x^k), x - x^k⟩ + g(x) + 1/(2 alpha) norm(x - x^k)_2^2).$))

因此，邻近梯度法使用了 $f$ 在 $x^k$ 附近的一阶近似。

当 $g = delta_C$（对某个非空凸集 $C$）时，邻近梯度法退化为投影梯度法：

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = Pi_C (x^k - alpha nabla f(x^k)).$))

*凸优化的 DRS 与完全对偶。* 考虑原–对偶问题对

$ argmin_(x in RR^n) f(x) + g(x) $ <eq-drs-primal>

与

$ argmax_(u in RR^n) -f^*(-u) - g^*(u), $ <eq-drs-dual>

它们由 Lagrangian

$ L(x, u) = f(x) + ⟨x, u⟩ - g^*(u) $ <eq-drs-L>

生成

其中 $f$ 与 $g$ 是 $RR^n$ 上的 CCP 函数。

正如我们马上要证明的，当完全对偶成立时，原问题等价于

#align(center, math.equation(block: true, numbering: none, $"求" quad 0 in (partial f + partial g)x,$))

其中 $x in RR^n$。采用 DRS 的 FPI 为

$ x^(k+1\/2) = Prox_(alpha g)(z^k); quad x^(k+1) = Prox_(alpha f)(2 x^(k+1\/2) - z^k); quad z^(k+1) = z^k + x^(k+1) - x^(k+1\/2). $ <eq-drs-fpi>

假设完全对偶成立且 $alpha > 0$。则 $x^k -> x^?$ 且 $x^(k+1\/2) -> x^?$。在 §9 中我们进一步证明不动点具有形式 $z^? = x^? + alpha u^?$。于是 $z^k -> x^? + alpha u^?$。

采用 DRS 的 FPI 要求 $f$ 与 $g$ 是 CCP 函数，并且该方法对任意 $alpha > 0$ 都收敛。相比之下，邻近梯度法还要求 $f$ 是 $L$-光滑的，并且参数 $alpha$ 必须位于特定范围内。当计算 $Prox_(alpha f)$ 与 $Prox_(alpha g)$ 容易、而计算 $Prox_(alpha(f+g))$ 不容易时，DRS 很有用；当计算 $nabla f$ 与 $Prox_(alpha g)$ 容易时，邻近梯度法很有用；当计算 $Prox_(alpha(f+g))$ 容易时，邻近点法很有用。

注意，尽管原问题 (2.15) 关于 $f$ 与 $g$ 是对称的，对偶问题 (2.16) 却不对称。交换 $f$ 与 $g$ 的角色会改变对偶变量的符号。算法 (2.18) 关于 $f$ 与 $g$ 也不对称，交换 $f$ 与 $g$ 的角色会改变 $z^k -> x^? + alpha u^?$ 中对偶变量的符号。

*凸优化的 DYS 与完全对偶。* 考虑由 Lagrangian

#align(center, math.equation(block: true, numbering: none, $L(x, u) = f(x) + h(x) + ⟨x, u⟩ - g^*(u)$))

生成的原–对偶问题对

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) f(x) + g(x) + h(x) quad "与" quad argmax_(u in RR^n) -(f + h)^*(-u) - g^*(u).$))

采用 DYS 的 FPI 为

#align(center, math.equation(block: true, numbering: none, $x^(k+1\/2) = Prox_(alpha g)(z^k); quad x^(k+1) = Prox_(alpha f)(2 x^(k+1\/2) - z^k - alpha nabla h(x^(k+1\/2))); quad z^(k+1) = z^k + x^(k+1) - x^(k+1\/2).$))

假设完全对偶成立、$h$ 是 $L$-光滑的且 $alpha in (0, 2\/L)$，则 $x^k -> x^?$ 且 $x^(k+1\/2) -> x^?$。在 §9 中我们进一步证明不动点具有形式 $z^? = x^? + alpha u^?$。于是 $z^k -> x^? + alpha u^?$。

*完全对偶的必要性与充分性。* 下面的等价关系概括了完全对偶在分裂方法中的作用：

#align(center, math.equation(block: true, numbering: none, $argmin(f + g) = Zer (partial f + partial g) != emptyset <==> (2.15) "与" (2.16) "之间完全对偶成立."$))

因此，当完全对偶成立时，我们可以写

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) f(x) + g(x) <==> "求" 0 in (partial f + partial g)(x), quad x in RR^n.$))

这一事实解释了为什么如此多的算子分裂方法的收敛都需要完全对偶。

我们来看原因。首先，假设完全对偶成立。则 $x^? in argmin(f + g)$ 当且仅当对某个 $u^? in RR^n$，$(x^?, u^?)$ 是 $L(x, u) = f(x) + ⟨x, u⟩ - g^*(u)$ 的鞍点，且

#align(center, math.equation(block: true, numbering: none, $(x^?, u^?) "是" L "的鞍点" <==> 0 in partial L(x^?, u^?) <==> 0 in partial_x L(x^?, u^?), 0 in partial_u (-L)(x^?, u^?) <==> -u^? in partial f(x^?), u^? in partial g(x^?) <==> 0 in (partial f + partial g)(x^?).$))

我们得出结论：$argmin(f + g) = Zer (partial f + partial g) != emptyset$（注意：若 $argmin(f + g)$ 非空）。等等——这里的等价需要更仔细：上面的论证表明鞍点对应零点；对完全对偶的假设保证两个集合都非空且相等。

其次，假设 $argmin(f + g) = Zer (partial f + partial g) != emptyset$。则任意 $x^? in argmin(f + g)$ 满足 $0 in (partial f + partial g)(x^?)$。通过类似的论证链，对某个 $u^? in RR^n$，$(x^?, u^?)$ 是 $L$ 的鞍点，从而完全对偶成立。

（更精确地说，在标准对偶理论下 $argmin(f+g) = Zer(partial f + partial g)$（包括两者都为空的情形）；当该集合非空时，完全对偶成立。）

=== 讨论

*不动点编码。* 不动点编码建立了单调包含问题的解与某个相关算子的不动点之间的对应。我们讨论的分裂都是不动点编码。

阅读 §2.7.1 时，也许会问为什么没有“前向–前向”分裂。形如 $bb(I) - alpha(bb(A) + bb(B))$ 的“前向–前向分裂”是前向步法的一个实例。形如 $(bb(I) - alpha bb(A))(bb(I) - beta bb(B))$ 的“前向–前向分裂”则不是有效的不动点编码：即我们无法由 $(bb(I) - alpha bb(A))(bb(I) - beta bb(B))$ 的不动点恢复 $A + B$ 的零点。同样，形如 $bb(J)_(alpha bb(A)) bb(J)_(alpha bb(B))$ 的“后向–后向分裂”也不是有效的不动点编码。见习题 2.28。

*为什么使用预解式？* 我们讨论的分裂使用预解式或对单值算子的直接求值。为什么不用诸如 $(bb(I) - alpha bb(A))^(-1)$ 这样的其他算子呢？一个原因是计算上的便利。对许多感兴趣的算子，预解式往往容易求值，而计算 $(bb(I) - alpha partial f)^(-1)$ 之类的对象往往很困难。

另一个原因是，从某种意义上说，只有单值算子才是算法上可操作的。在计算机上，我们可以计算并存储 $RR^n$ 中的一个向量，但在大多数情况下无法存储 $RR^n$ 的一个子集。虽然多值算子是有用的数学概念，但诸如预解式这样的单值算子在算法上更有用。

*极大性的作用。* 若 FPI $x^(k+1) = bb(T)x^k$ 的迭代点一旦逃出 $bb(T)$ 的定义域，FPI 就变得无定义。在 §2.4.2 中，通过声明 $bb(T) : RR^n -> RR^n$，我们隐含假定了 $dom bb(T) = RR^n$。当算子是极大单调时，用预解式定义的 FPI 不会遇到这一问题。

因此，我们出于理论上的必要性假定极大性；但在实践中，非极大单调算子（例如非凸函数的梯度算子）通常本来也是我们无法高效计算其预解式的。换言之，无论在理论上还是实践上，都几乎没有必要考虑非极大单调算子的预解式。

*计算效率。* 当分裂中使用的算子计算高效时，这些基本分裂方法才有用。例如，尽管 DRS 迭代

#align(center, math.equation(block: true, numbering: none, $z^(k+1) = (1/2 bb(I) + 1/2 bb(R)_(alpha bb(A)) bb(R)_(alpha bb(B))) z^k$))

的收敛性与 $alpha$ 的取值无关，但只有当 $bb(R)_(alpha bb(A))$ 与 $bb(R)_(alpha bb(B))$ 能够高效计算时，它才最有用。

对给定的优化问题，往往有不止一种可用的方法。诀窍在于找到使用计算高效的分裂组件的方法。

=== 方法

*LASSO 与 ISTA。* 考虑问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) 1/2 norm(A x - b)^2 + lambda norm(x)_1,$))

其中 $A in RR^(m times n)$、$b in RR^m$、$lambda > 0$。这一特定的优化问题称为 LASSO。设 $S(x; kappa)$ 为例 1.12 的软阈值算子。

采用 DRS 的 FPI

#align(center, math.equation(block: true, numbering: none, $x^(k+1\/2) = (I + alpha A^top A)^(-1)(z^k + alpha A^top b); quad x^(k+1) = S(2 x^(k+1\/2) - z^k; alpha lambda); quad z^(k+1) = z^k + x^(k+1) - x^(k+1\/2)$))

对任意 $alpha > 0$ 收敛。

采用 FBS 的 FPI

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = S(x^k - alpha A^top (A x^k - b); alpha lambda)$))

在 $0 < alpha < 2\/lambda_max(A^top A)$ 时收敛。邻近梯度法的这一特定实例称为迭代收缩阈值算法（ISTA）。

注意 DRS 使用了矩阵逆 $(I + alpha A^top A)^(-1)$，而 FBS 不使用。当 $m$ 与 $n$ 很大时，计算矩阵逆可能昂贵得难以承受。因此，对大规模 LASSO 问题，FBS 是计算上更有效的分裂。

*共识技巧。* 考虑问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) sum_(i=1)^m g_i (x),$))

其中 $g_1, dots, g_m$ 是 $RR^n$ 上的 CCP 函数。该问题等价于

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^(n m)) sum_(i=1)^m g_i (x_i) quad "s.t." quad x in C,$))

其中 $x = (x_1, dots, x_m)$ 且

$ C = {(x_1, dots, x_m) in RR^(n m) | x_1 = dots.c = x_m} $ <eq-consensus-set>

是共识集。反过来，在假定 $inter.big_(i=1)^m op("int") dom g_i != emptyset$ 时，该问题等价于

#align(center, math.equation(block: true, numbering: none, $"求" quad 0 in mat(partial g_1 (x_1); dots.v; partial g_m (x_m)) + NN_C (x), quad x in RR^(n m).$))

到共识集的投影就是简单平均：

#align(center, math.equation(block: true, numbering: none, $Pi_C x = overline(x) = (overline(x), overline(x), dots, overline(x)), quad overline(x) = 1/m sum_(i=1)^m x_i.$))

定义 $overline(z)^k = Pi_C z^k$。此情形下采用 DRS 的 FPI 为

#align(center, math.equation(block: true, numbering: none, $x_i^(k+1) = Prox_(alpha g_i)(2 overline(z)^k - z_i^k) quad (i = 1, dots, m); quad overline(z)^(k+1) = overline(z)^k + overline(x)^(k+1) - overline(z)^k$))

若 $inter.big_(i=1)^m op("int") dom g_i != emptyset$ 且解存在，则对任意 $alpha > 0$ 收敛。由于 $Prox_(alpha g_i)$（$i = 1, dots, m$）可以独立计算，该方法非常适合并行与分布式计算，我们将在 §4.2.1 与 §11.1 中讨论。

使用共识集 (2.19) 称为共识技巧，它更一般地可以求解

#align(center, math.equation(block: true, numbering: none, $"求" quad 0 in sum_(i=1)^m bb(A)_i x, quad x in RR^n,$))

其中 $bb(A)_1, dots, bb(A)_m$ 极大单调。见习题 2.36。

*前向–Douglas–Rachford。* 考虑问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) sum_(i=1)^m (f_i (x) + g_i (x)),$))

其中 $g_1, dots, g_m$ 是 CCP 函数，$f_1, dots, f_m$ 是 $L$-光滑的。利用共识技巧，可以把问题改写为

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^(n m)) sum_(i=1)^m f_i (x_i) + sum_(i=1)^m g_i (x_i) quad "s.t." quad x in C,$))

其中记号与共识优化中相同。

此情形下采用 DYS 的 FPI 为

#align(center, math.equation(block: true, numbering: none, $x_i^(k+1) = Prox_(alpha g_i)(2 overline(z)^k - z_i^k - alpha nabla f_i (overline(z)^k)) quad (i = 1, dots, m); quad overline(z)^(k+1) = overline(z)^k + overline(x)^(k+1) - overline(z)^k,$))

这称为广义前向–后向法或前向–Douglas–Rachford 法。若完全对偶成立、$inter.big_(i=1)^m op("int") dom g_i != emptyset$ 且 $alpha in (0, 2\/L)$，则该方法收敛。

== 变度量方法

在到目前为止发展出的理论中，欧几里得范数扮演着特殊角色。在邻近算子定义

#align(center, math.equation(block: true, numbering: none, $Prox_f (x) = argmin_z (f(z) + 1/2 norm(z - x)^2)$))

中，称为邻近项的 $(1\/2) norm(z - x)^2$ 是用欧几里得范数定义的。定理 1 也是用欧几里得范数陈述的。变度量方法把目前讨论的许多概念推广到 $M$-范数。

考虑这一推广的一个原因是预条件。适当选择范数 $norm(dot)_M$ 可以减少收敛所需的迭代次数。当算子 $bb(A)$ 具有结构，并且适当选取的 $M$ 能够消去某些项从而使 $(M + bb(A))^(-1)$ 容易求值时，变度量方法也很有用。我们将在 §3.3 中深入探讨这一技巧。

尽管名为变度量方法，这一推广只对 $M$-范数有效，因为 $M$-范数是由内积 $⟨x, y⟩_M = x^top M y$ 诱导的范数。本节的分析不能推广到其他度量，例如 $ell_1$-范数。

*变度量邻近点法。* 设 $bb(A)$ 极大单调且 $M succ 0$。则 $M^(-1\/2) bb(A) M^(-1\/2)$ 极大单调，且邻近点法

#align(center, math.equation(block: true, numbering: none, $y^(k+1) = (bb(I) + M^(-1\/2) bb(A) M^(-1\/2))^(-1) y^k$))

收敛。

通过变量替换 $x^k = M^(-1\/2) y^k$，得到

#align(center, math.equation(block: true, numbering: none, $(bb(I) + M^(-1\/2) bb(A) M^(-1\/2)) y^(k+1) ∋ y^k <==> (bb(I) + M^(-1) bb(A)) x^(k+1) ∋ x^k.$))

这给出

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = bb(J)_(M^(-1) bb(A)) x^k = (M + bb(A))^(-1) M x^k.$))

我们称之为变度量 PPM。迭代点 $x^k$ 继承了 $y^k$ 的收敛性质。例如，$norm(y^k - y^?)$ 单调不增这一事实转化为 $norm(x^k - x^?)_M$ 单调不增。同样，$norm(x^(k+1) - x^k)_M -> 0$ 以 $O(1\/k)$ 的速率单调下降。

当 $bb(A) = partial f$ 时，

#align(center, math.equation(block: true, numbering: none, $bb(J)_(M^(-1) partial f)(x) = argmin_(z in RR^d) (f(z) + 1/2 norm(z - x)_M^2).$))

我们可以把变度量 PPM 解释为使用范数 $norm(dot)_M$ 而非欧几里得范数执行的 PPM。

*变度量前向–后向分裂。* 设 $bb(A)$ 与 $bb(B)$ 极大单调且 $bb(A)$ 单值。则用相同的推理，通过变量替换，可以把关于 $M^(-1\/2) bb(A) M^(-1\/2)$ 与 $M^(-1\/2) bb(B) M^(-1\/2)$ 的 FBS FPI 写成

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = (M + bb(B))^(-1)(M - bb(A)) x^k = bb(J)_(M^(-1) bb(B))(bb(I) - M^(-1) bb(A)) x^k.$))

我们称这一分裂为变度量 FBS。若 $bb(I) - M^(-1\/2) bb(A) M^(-1\/2)$ 是平均的，则该方法收敛。

当 $bb(A) = nabla f$ 且 $bb(B) = partial g$ 时，

#align(center, math.equation(block: true, numbering: none, $bb(J)_(M^(-1) partial g)(bb(I) - M^(-1) nabla f) x = argmin_(z in RR^d) (g(z) + ⟨nabla f(x), z⟩ + 1/2 norm(z - x)_M^2).$))

我们可以把变度量 FBS 解释为使用范数 $norm(dot)_M$ 而非欧几里得范数执行的邻近梯度法。

若 $bb(A)$ 是 $beta$-余强制的，则 $M^(-1\/2) bb(A) M^(-1\/2)$ 是 $(beta \/ norm(M^(-1)))$-余强制的。见习题 2.9。因此，采用变度量 FBS 的 FPI 在 $norm(M^(-1)) < 2 beta$ 时收敛。

*关于 $norm(dot)_M$ 的平均性。* 假设 $M succ 0$。若

#align(center, math.equation(block: true, numbering: none, $norm(bb(T)x - bb(T)y)_M <= norm(x - y)_M quad forall x, y in dom bb(T),$))

则称 $bb(T)$ 在 $norm(dot)_M$ 下非扩张。对 $theta in (0, 1)$，若存在在 $norm(dot)_M$ 下非扩张的 $bb(S)$ 使得 $bb(T) = (1 - theta) bb(I) + theta bb(S)$，则称 $bb(T)$ 在 $norm(dot)_M$ 下是 $theta$-平均的。若 $bb(T)$ 对某个未指定的 $theta in (0, 1)$ 在 $norm(dot)_M$ 下是 $theta$-平均的，则称它在 $norm(dot)_M$ 下是平均的。

算子 $M^(-1\/2) bb(T) M^(-1\/2)$ 在 $norm(dot)$ 下非扩张当且仅当 $M^(-1) bb(T)$ 在 $norm(dot)_M$ 下非扩张。这很容易验证，因为

#align(center, math.equation(block: true, numbering: none, $norm(M^(-1\/2) bb(T) M^(-1\/2) x - M^(-1\/2) bb(T) M^(-1\/2) y)^2 <= norm(x - y)^2$))

等价于（作变量替换 $M^(-1\/2) x = tilde(x)$、$M^(-1\/2) y = tilde(y)$）

#align(center, math.equation(block: true, numbering: none, $norm(M^(-1) bb(T) tilde(x) - M^(-1) bb(T) tilde(y))_M^2 <= norm(tilde(x) - tilde(y))_M^2.$))

*常用公式列表。* 为方便后文，列出本节推导的几个常用公式。

- 若 $g(y) = f^*(A^top y)$，其中 $f$ 是 CCP 函数且 $R(A^top) inter ri dom f^* != emptyset$，则

  #align(center, math.equation(block: true, numbering: none, $u in partial g(y) <==> cases(x in argmin_z {f(z) - ⟨y, A z⟩}, u = A x.)$))

- 若 $g(y) = f^*(A^top y)$，其中 $f$ 是 CCP 函数且 $R(A^top) inter ri dom f^* != emptyset$，则

  #align(center, math.equation(block: true, numbering: none, $v = Prox_(alpha g)(u) <==> cases(x in argmin_x (f(x) - ⟨u, A x⟩ + alpha/2 norm(A x)^2), v = u - alpha A x.)$))

- 设 $L(x, u) = f(x) + ⟨u, A x - b⟩$，且 $L_alpha$ 为 (1.11) 的增广 Lagrangian。则

  #align(center, math.equation(block: true, numbering: none, $bb(J)_(alpha partial L)(x, u) = (y, v) <==> cases(y = argmin_z (L_alpha (z, u) + 1/(2 alpha) norm(z - x)^2), v = u + alpha (A y - b).)$))

- 若 $bb(B)(x) = bb(A)(x) + t$，其中 $bb(A)$ 极大单调且 $alpha > 0$，则

  #align(center, math.equation(block: true, numbering: none, $bb(J)_(alpha bb(B))(u) = bb(J)_(alpha bb(A))(u - alpha t).$))

- 若 $bb(B)(x) = bb(A)(x - t)$，其中 $bb(A)$ 极大单调且 $alpha > 0$，则

  #align(center, math.equation(block: true, numbering: none, $bb(J)_(alpha bb(B))(u) = bb(J)_(alpha bb(A))(u - t) + t.$))

- 若 $bb(B)(x) = -bb(A)(t - x)$，其中 $bb(A)$ 极大单调且 $alpha > 0$，则

  #align(center, math.equation(block: true, numbering: none, $bb(J)_(alpha bb(B))(u) = t - bb(J)_(alpha bb(A))(t - u).$))

- 逆预解式恒等式：若 $bb(A)$ 极大单调且 $alpha > 0$，则

  #align(center, math.equation(block: true, numbering: none, $bb(J)_(alpha^(-1) bb(A))(x) + alpha^(-1) bb(J)_(alpha bb(A)^(-1))(alpha x) = x.$))

- Moreau 恒等式：若 $f$ 是 CCP 函数且 $alpha > 0$，则

  #align(center, math.equation(block: true, numbering: none, $Prox_(alpha^(-1) f)(x) + alpha^(-1) Prox_(alpha f^*)(alpha x) = x.$))

#unnumhead[文献注记]

有许多经典与近期的综述论文都基于如下核心洞见：单调算子是优化算法分析中一个优雅而统一的抽象。例如：Lemaire 与 Penot 于 1989 年 [248]、Iusem 于 1999 年 [210]、Combettes 于 2004 年 [97]、Combettes 与 Wajs 于 2005 年 [120]、Combettes 与 Pesquet 于 2011 年 [101]、Combettes、Condat、Pesquet 与 Vũ 于 2014 年 [81]、Komodakis 与 Pesquet 于 2015 年 [221]、Clason 与 Valkonen 于 2020 年 [118]，以及 Condat、Kitahara、Contreras 与 Hirabayashi 于 2020 年 [93]。本书在很大程度上受到这些先前处理方式的启发。

*早期发展：基本概念。* 单调性的概念由 Zarantonello 于 1960 年首次形式化 [487]。$RR$ 上凸函数的导数非减这一事实由 Jensen 于 1906 年建立 [211]，这一单调性质由 Kačurovskiĭ 于 1960 年 [214] 与 Minty 于 1962 年 [275] 推广到高维空间上凸函数的梯度。极大单调性的概念由 Minty 于 1962 年首次建立 [275]。Hilbert 空间（从而是 $RR^n$）上 CCP 函数次微分的极大单调性由 Minty 于 1964 年 [276] 与 Moreau 于 1965 年 [280] 建立。这一极大性结果由 Rockafellar 推广到 Banach 空间上的凸函数 [355, 359]。

Fenchel 恒等式 (2.1) 由 Fenchel 于 1951 年在其讲义中首次给出 [154, 第 5 节]。邻近算子由 Moreau 于 1962 年首次引入 [279, 280]，Moreau 恒等式于 1965 年引入 [280]。当 $bb(A)$ 极大单调时 $dom bb(J)_(bb(A)) = RR^n$ 的证明，即 Minty 满射性定理，由 Minty 于 1962 年建立 [275]。预解式的 $(1\/2)$-平均性由 Browder 与 Petryshyn 于 1967 年首次讨论 [63]。

凸–凹鞍函数及其鞍次微分的研究由 Rockafellar 开创。他的工作始于 20 世纪 60 年代 [354, 356]，“闭真”鞍次微分的极大单调性于 1970 年建立 [358]。

增广 Lagrangian 曾在 [186, 325] 中使用，后来由 Rockafellar 在 20 世纪 70 年代末研究 [365, 366]。

*早期发展：方法。* 梯度下降可以追溯到 Cauchy 1847 年 [78]。不动点迭代可以追溯到 19 世纪末 20 世纪初的 Picard、Lindelöf 与 Banach [318, 235, 15]。邻近点法最早在 20 世纪 70 年代被研究 [270, 272, 365, 49]，其关于函数值的收敛速率后来由 Güler 于 1991 年研究 [182]。乘子法由 Hestenes 与 Powell 于 1969 年首次提出 [186, 325]，并由 Rockafellar 于 1973 年解释为 PPM 的实例 [362]。对偶上升由 Uzawa 于 1972 年首次提出 [5]，后来由 Tseng、Bertsekas 与 Tsitsiklis 进一步研究 [422, 429]。投影梯度法由 Goldstein、Levitin 与 Polyak 在 20 世纪 60 年代首次提出 [177, 247]。前向步法归功于 Bruck 1977 年的工作 [70]，而算子论形式的前向–后向分裂最早由 Bruck 与 Passty 在 70 年代给出 [70, 307]。在现代文献中，应用于两个凸函数之和的 FBS 被称为邻近梯度法 [120]。

Peaceman–Rachford 与 Douglas–Rachford 分裂方法最早于 1955 年与 1956 年作为求解热方程的分裂方法提出 [326, 131]。1979 年，Lions 与 Mercier 把这一技术推广到两个极大单调算子之和 [237]。把 Douglas–Rachford 与 Forward–Backward 分裂格式结合起来的努力由 Raguet、Fadili 与 Peyré 发起 [345, 339]，由 Briceño-Arias 推广 [67]，并由 Davis 与 Yin 完成 [140]——他们证明了一般情形下（两个极大单调算子与一个余强制算子）的平均性。这一分裂方法我们称为 Davis–Yin 分裂，也称为 Forward–Douglas–Rachford 分裂。

正如我们在 §3 中进一步探讨的，许多分裂方法之间有着紧密联系。由于 DRS 算子是强非扩张的，它是某个极大单调算子的预解式；这一点最早由 Lawrence 与 Spingarn 于 1987 年指出 [251]，后来由 Eckstein 与 Bertsekas 于 1992 年指出 [142]。把梯度更新看作函数一阶近似的邻近算子（如 §2.7.2 所讨论），最早由 Polyak 于 1987 年指出 [323]。

*不动点迭代。* 定理 1 中分析的 FPI 也称为 Krasnosel'skiĭ–Mann 迭代。1953 年，Mann 证明了当 $n = 1$、$C subset RR$ 为紧区间且 $T : C -> C$ 是 $1\/2$-平均时 FPI 收敛。1955 年，Krasnosel'skiĭ 在 $C subset RR^n$ 紧且 $T : C -> C$ 为 $1\/2$-平均时建立了收敛性 [222]。1957 年，Schaefer 把 Krasnosel'skiĭ 的结果推广到 $theta in (0, 1)$ 的 $theta$-平均算子 [382]。定理 1 的一般收敛结果（不带任何紧性假设）归功于 Martinet 1972 年的工作 [271, 定理 5.5.2]。我们的（以及 Martinet 的）证明的一个关键组成部分是第二步中的子列收敛论证，它归功于 Opial 1967 年的工作 [304]。事实上，[304] 的定理 1 就包含了这一子列论证，称为 Opial 引理。平均算子的概念最早由 Baillon、Bruck 与 Reich 于 1978 年正式定义 [21]。

*无穷维分析。* 尽管本书聚焦于有限维空间，单调算子理论的许多内容是在无穷维框架下发展起来的，那里会出现一系列新的有趣挑战。例如，当底空间是无穷维 Hilbert 空间而非 $RR^n$ 时，定理 1 的收敛 $x^k -> x^?$ 会变成弱收敛。Bauschke 与 Combettes 的教材 [23] 对 Hilbert 空间上的算子作了透彻处理。其他框架的工作包括 Reich 与 Shoikhet [343, 371] 对 Banach 空间中平均算子的研究，以及 Goebel 与 Reich [179, 344] 对双曲度量下 Hilbert 球上平均算子的研究。

*前向与后向的命名以及梯度流。* 算子 $bb(I) - alpha bb(A)$ 与 $(bb(I) + alpha bb(A))^(-1)$ 分别称为前向步与后向步，这是类比于微分方程 $dot(x)(t) = -bb(A)x(t)$（对单值 $bb(A)$ 定义的连续时间微分方程）的前向与后向 Euler 离散。这一解释归功于 1989 年的 Lemaire 与 Penot [248, 228] 以及 Eckstein [143, §3.2.2]。不过，关于函数 $f$ 本身的梯度流 $dot(x)(t) = -nabla f(x(t))$ 更早由 Bruck 于 1975 年 [68] 以及 Botsaris 与 Jacobson 于 1976 年 [47] 研究过。

*共识技巧。* 共识技巧（也称为乘积空间技巧）的首次使用似乎归功于 Pierra 1984 年 [319] 与 Spingarn 1983 年通过“部分逆方法”[399, 400]。该技术在分布式优化与机器学习中的应用经由 Boyd、Parikh、Chu、Peleato 与 Eckstein 的工作而流行 [64, 310, 309]。

*变度量方法。* 变度量邻近点法可以看作 Bregman 邻近点法的特例；后者最早由 Censor 与 Zenios 针对凸函数极小化 [122] 以及 Burachik 与 Iusem 针对单调包含 [45] 提出。其他早期工作包括 Chen 与 Teboulle [112]、Bonnans、Gilbert、Lemaréchal 与 Sagastizábal [40]、Parente、Lotito 与 Solodov [321]，以及 He 与 Yuan [203]。变度量前向–后向分裂最早由 Combettes 与 Vũ 形式化 [117]。块坐标推广由 Chouzenoux、Pesquet 与 Repetti 给出 [106]。Liu 与 Yin [265] 使用变度量分析光滑非凸问题的 Davis–Yin 分裂。Vũ [444] 提出了 Tseng 前向–后向–前向分裂的变度量推广。Briceño-Arias 与 Davis [29] 提出了其前向–后向–半前向分裂的变度量推广。Burke 与 Qian [65] 引入了另一种应用变度量的途径。

*LASSO 应用。* LASSO（最小绝对收缩与选择算子）最早于 1986 年在 geophysics 文献中引入 [402]。后来它被统计学家 Tibshirani 于 1996 年独立重新发现、推广并命名为 LASSO [427]。当传感被噪声污染或待传感信号近似稀疏时，LASSO 是压缩感知的主要模型之一 [129, 114, 115]。关于 LASSO 计算的早期工作包括 [148, 159, 209, 474]。对迭代软阈值算法的 Nesterov 加速由 [73] 引入。

#unnumhead[习题]

#exer("2.1")[当 $bb(T)^(-1)$ 是 $bb(T)$ 的左逆时。证明：若 $x in dom bb(T)$ 且 $bb(T)^(-1)$ 单值，则 $bb(T)^(-1) bb(T) x = x$。]

#exer("2.2")[非极大次微分。考虑定义在 $RR$ 上的函数

  #align(center, math.equation(block: true, numbering: none, $f(x) = cases(infinity &"若" x < 0, 1 &"若" x = 0, 0 &"若" x > 0.)$))

  证明 $f$ 是凸且真的但不是闭的。证明 $partial f$ 不是极大的。]

#exer("2.3")[鞍次微分的单调性。假设 $L : RR^n times RR^m -> RR$，且 $L(x, u)$ 是凸–凹的。回忆 $partial L$ 由 (2.3) 定义。证明 $partial L$ 是单调的。
  *提示。* 把下面四个给出下界的次梯度不等式相加：
  - 用 $L(dot, u_1)$ 在 $x_1$ 处的次梯度来下界 $L(x_2, u_1)$；
  - 用 $-L(x_1, dot)$ 在 $u_1$ 处的次梯度来下界 $-L(x_1, u_2)$；
  - 用 $L(dot, u_2)$ 在 $x_2$ 处的次梯度来下界 $L(x_1, u_2)$；
  - 用 $-L(x_2, dot)$ 在 $u_2$ 处的次梯度来下界 $-L(x_2, u_1)$；
  从而证明

  #align(center, math.equation(block: true, numbering: none, $⟨partial_x L(x_1, u_1) - partial_x L(x_2, u_2), x_1 - x_2⟩ + ⟨partial_u(-L(x_1, u_1)) - partial_u(-L(x_2, u_2)), u_1 - u_2⟩ >= 0.$))]

#exer("2.4")[连续单调算子的极大性。证明：若 $bb(T) : RR^n -> RR^n$ 连续且单调，则 $bb(T)$ 是极大的。
  *提示。* 反设存在 $(y, v) in.not bb(T)$ 使得对一切 $x in RR^n$ 有 $0 <= ⟨v - bb(T)x, y - x⟩$。代入 $x = y - delta$，利用 $bb(T)$ 的连续性论证当 $delta -> 0$ 时 $0 <= ⟨v - bb(T)(y - delta), delta⟩ = ⟨v - bb(T)y, delta⟩ + o(norm(delta))$。推出 $v = bb(T)y$，得到矛盾。]

#exer("2.5")[证明：若 $f$ 是严格凸的 CCP 函数，则 (i) $partial f^*$ 单值；(ii) $f^*$ 在 $op("int") dom f^*$ 上可微。
  *注记。* 由于 $f^*$ 是 CCP 函数，$f^*$ 在 $op("int") dom f^*$ 上次可微；而 $partial f^*(u)$ 是单点集当且仅当 $f^*$ 在 $u$ 处可微。]

#exer("2.6")[从对偶解恢复原问题解。设 $f$ 是 $RR^n$ 上的严格凸 CCP 函数，$g$ 是 $RR^m$ 上的 CCP 函数，$A in RR^(m times n)$。考虑由 Lagrangian $L(x, u) = f(x) + ⟨A x, u⟩ - g^*(u)$ 生成的原问题 $argmin_(x in RR^n) f(x) + g(A x)$ 与对偶问题 $argmax_(u in RR^m) -f^*(-A^top u) - g^*(u)$。假设完全对偶成立。证明 $nabla f^*(-A^top u^?)$ 是原问题解。
  *提示。* 使用习题 2.5。
  *注记。* 若没有严格凸性，该命题不成立。$n = 1$、$m = 1$、$f(x) = 0$、$A = 1$、$g(x) = delta_({0})(x)$、$L(x, u) = x u$ 就是反例：$x^? = 0$ 与 $u^? = 0$ 是唯一的原问题解与对偶解，但 $partial f^*(-u^?) = RR$。]

#exer("2.7")[可微单调算子。证明可微算子 $bb(T) : RR^n -> RR^n$ 是单调的当且仅当对一切 $x$ 有 $D bb(T)(x) + D bb(T)(x)^top succ.eq 0$。
  *提示。* 假设 $bb(T)$ 单调，利用 $D bb(T)(x)v = lim_(h -> 0) 1/h (bb(T)(x + h v) - bb(T)(x))$ 证明对一切 $v in RR^n$ 有 $v^top D bb(T)(x) v >= 0$。反之，假设对一切 $x$ 有 $D bb(T)(x) + D bb(T)(x)^top succ.eq 0$，定义 $g(t) = ⟨x - y, bb(T)(t x + (1 - t)y)⟩$，利用中值定理证明对某个 $xi in [0, 1]$ 有 $⟨x - y, bb(T)x - bb(T)y⟩ = g(1) - g(0) = g'(xi)$。]

#exer("2.8")[可微 Lipschitz 算子。证明可微算子 $bb(T) : RR^n -> RR^n$ 是 $L$-Lipschitz 的当且仅当对一切 $x$ 有 $sigma_max(D bb(T)(x)) <= L$。
  *提示。* 假设 $sigma_max(D bb(T)(x)) <= L$，定义 $g(t) = bb(T)(t x + (1 - t)y)$，利用中值定理与 Cauchy–Schwarz 不等式得 $norm(bb(T)x - bb(T)y)^2 = ⟨bb(T)x - bb(T)y, g(1) - g(0)⟩ = ⟨bb(T)x - bb(T)y, g'(xi)⟩ <= norm(bb(T)x - bb(T)y) norm(g'(xi))$。反之，假设 $bb(T)$ 的 Lipschitz 参数为 $L$，利用 $norm(D bb(T)(x) v) = lim_(h -> 0) 1/h norm(bb(T)(x + h v) - bb(T)(x))$。]

#exer("2.9")[证明：若 $bb(T) : RR^n -> RR^n$ 是 $beta$-余强制的且 $M in RR^(n times n)$ 是对称正定的，则 $M^(-1\/2) bb(T) M^(-1\/2)$ 是 $(beta \/ norm(M^(-1)))$-余强制的。]

#exer("2.10")[Moreau 包络。设 $f$ 是 $RR^n$ 上的 CCP 函数。对 $beta > 0$，定义 $f$ 的参数为 $beta$ 的 Moreau 包络为

  #align(center, math.equation(block: true, numbering: none, ${}^beta f(x) = inf_(z in RR^n) (f(z) + 1/(2 beta) norm(z - x)^2).$))

  证明：
  (a) ${}^beta f(x)$ 是凸且真的；
  (b) $nabla {}^beta f = beta^(-1)(bb(I) - Prox_(beta f))$；
  (c) ${}^beta f(x)$ 是闭的；
  (d) ${}^beta f$ 是 $1\/beta$-光滑的。
  *提示。* 对 (a)，利用 ${}^beta f(x) = f(Prox_(beta f)(x)) + 1/(2 beta) norm(Prox_(beta f)(x) - x)^2$ 以及 $Prox_(beta f)(x)$ 良定义来建立闭性。对 (b)，注意

  #align(center, math.equation(block: true, numbering: none, ${}^beta f(x) = 1/(2 beta) norm(x)^2 - 1/beta sup_(z in RR^n) (⟨x, z⟩ - beta f(z) - 1/2 norm(z)^2),$))

  且上确界可以写成共轭。对两边求梯度。对 (c)，利用 ${}^beta f$ 可微因而连续的事实。对 (d)，利用 Moreau 恒等式证明 $beta nabla {}^beta f$ 是某个凸函数的邻近算子。]

#exer("2.11")[作为光滑逼近的 Moreau 包络。设 $f$ 是 $RR^n$ 上的 CCP 函数且 $beta > 0$。证明对一切 $x in RR^n$ 有 $lim_(beta -> 0) {}^beta f(x) -> f(x)$。
  *提示。* 先证明 $u in partial f(x)$ 当且仅当 $f(x) + f^*(u) = ⟨u, x⟩$。然后论证对任意 $x in RR^n$（可能 $x in.not dom f$）有 $f(x) = sup_u {-f^*(u) + ⟨x, u⟩} = sup_((y,u) in partial f) {f(y) + ⟨u, x - y⟩}$。因此存在 $partial f$ 中的序列 $(y^0, u^0), (y^1, u^1), dots$ 使得 $f(y^k) + ⟨u^k, x - y^k⟩ -> f(x)$。
  *注记。* 这一结果连同习题 2.10 的光滑性使我们可以把 ${}^beta f$ 看作 $f$ 的光滑逼近。把 Moreau 包络解释为光滑正则化函数归功于 Attouch [11, Lemme 1], [12, 定理 2.64]。然而，单调算子的类似概念（称为 Moreau–Yosida 逼近）更早由 Brezis 使用 [66, 引理 3]，而 Moreau 包络本身更早由 Moreau 提出 [280]。本题的结果最早由 Friedlander、Goodwin 与 Hoheisel 给出 [156, 命题 4]。]

#exer("2.12")[PPM 是 GD。证明对任意 $beta > 0$ 有 $argmin f = argmin {}^beta f$。再证明关于 $f$ 的 PPM 等价于关于某个 $beta > 0$ 的 ${}^beta f$ 的梯度下降。
  *提示。* 使用习题 2.10。
  *注记。* 本题说明 Moreau 包络也可作为建立联系的概念工具。]

#exer("2.13")[到凸集上的投影。考虑凸可行性问题

  #align(center, math.equation(block: true, numbering: none, $"求" quad x in C inter D, quad x in RR^n,$))

  其中 $C$ 与 $D$ 是非空闭凸集。假设 $C inter D != emptyset$。

  (a) 该凸可行性问题等价于优化问题 $argmin_(x in RR^n) 1/2 dist^2(x, D)$，s.t. $x in C$。证明应用于该问题的步长为 1 的邻近梯度法为 $x^(k+1) = Pi_C Pi_D x^k$，这称为交替投影法。
  (b) 该凸可行性问题也等价于优化问题 $argmin_(x in RR^n) theta/2 dist^2(x, C) + (1 - theta)/2 dist^2(x, D)$，其中 $theta in (0, 1)$。证明应用于该问题的步长为 1 的梯度法为 $x^(k+1) = theta Pi_C x^k + (1 - theta) Pi_D x^k$，这称为平行投影法。
  (c) 证明两种方法都有 $x^k -> x^? in C inter D$。
  *提示。* 注意 $1\/2 dist^2(x, C)$ 是 $delta_C$ 的 Moreau 包络。
  *注记。* 关于凸可行性问题的综述见 [16, 20, 149]。]

#exer("2.14")[Banach 不动点定理。设 $bb(T) : RR^n -> RR^n$ 是压缩的。证明 $bb(T)$ 有唯一不动点，即证明 $bb(T)$ 的不动点存在且唯一。
  *提示。* 考虑一个 FPI，并证明 $x^0, x^1, dots$ 是 Cauchy 列。
  *注记。* 这一结果称为 Banach 不动点定理 [15]。]

#exer("2.15")[强单调性与唯一零点。证明：若 $bb(A) : RR^n arrow.r.double RR^n$ 对某个 $mu > 0$ 是极大 $mu$-强单调的，则 $bb(A)$ 恰有一个零点。
  *提示。* 使用 Banach 不动点定理。]

#exer("2.16")[梯度下降的压缩因子。假设 $f$ 是 CCP、$mu$-强凸、$L$-光滑且二次连续可微的。证明对 $0 < alpha < 2\/L$，$I - alpha nabla f$ 是 $max{|1 - alpha mu|, |1 - alpha L|}$-压缩的。
  *提示。* 微积分基本定理告诉我们

  #align(center, math.equation(block: true, numbering: none, $(I - alpha nabla f)(x) - (I - alpha nabla f)(y) = integral_0^1 (I - alpha nabla^2 f(t x + (1 - t)y))(x - y) dif t.$))

  使用 Jensen 不等式的如下形式：$norm(integral_0^1 v(t) dif t) <= integral_0^1 norm(v(t)) dif t$，其中 $v(t) in RR^n$，$t in [0, 1]$。
  *注记。* 当 $f$ 不是连续可微时结果仍成立。见 §13。]

#exer("2.17")[对偶上升的收敛性。证明在所述条件下，对偶上升在 $x^k -> x^?$ 且 $u^k -> u^?$ 的意义下收敛，其中 $x^?$ 与 $u^?$ 是原问题解与对偶解。
  *提示。* 用定理 1 建立 $u^k -> u^?$，并把 $x^k$ 写成 $u^k$ 的连续函数。
  *注记。* 所述条件为：$f$ 是 CCP 且 $mu$-强凸的，完全对偶成立，且 $0 < alpha < 2 mu \/ sigma_max^2(A)$。]

#exer("2.18")[乘子法的原问题解收敛性。证明在所述条件与严格凸性下，乘子法在 $x^k -> x^?$ 的意义下收敛。使用如下事实：若 $h$ 是 CCP 函数且在 $D subset.eq RR^n$ 上可微，则 $nabla h : D -> RR^n$ 是连续函数，即对于凸函数，可微性与连续可微性一致。
  *注记。* 所述条件为：$f$ 是 CCP 函数，$R(A^top) inter ri dom f^* != emptyset$，对偶解存在，$alpha > 0$，且 $L_alpha (x, u) = f(x) + ⟨u, A x - b⟩ + alpha/2 norm(A x - b)^2$。
  *提示。* 考虑由 Lagrangian $tilde(L)(v, u, x) = f^*(v) + b^top u - ⟨x, v + A^top u⟩$ 生成的原问题 $argmin_(u in RR^m, v in RR^n) f^*(v) + b^top u$，s.t. $-v - A^top u = 0$，并利用 Slater 约束规范证明 $R(A^top) inter ri dom f^* != emptyset$ 蕴涵由 $L$ 生成的原–对偶问题对强对偶成立且原问题解存在。用习题 2.5 把 $x^k$ 写成 $x^k = sigma(u^k)$，其中 $sigma : RR^m -> RR^n$ 是连续函数。
  *注记。* (2.6) 的推导或习题 1.5 确立了 $argmin_x L_alpha (x, u^k) != emptyset$，即对任意 $u^k in RR^m$，$x^(k+1) in argmin_x L_alpha (x, u^k)$ 是良定义的。]

#exer("2.19")[对偶上升的压缩因子。考虑对偶上升。假设 $f$ 是 $mu$-强凸、$L$-光滑、CCP 的，且 $0 < alpha < 2 mu \/ sigma_max^2(A)$。利用习题 2.16，证明对偶上升以压缩因子 $max{|1 - alpha sigma_max^2(A)\/mu|, |1 - alpha sigma_min^2(A)\/L|}$ 收敛。]

#exer("2.20")[不带可和性的 Lyapunov 分析。设 $bb(T) : RR^n -> RR^n$ 是 $theta$-平均的，考虑不动点迭代 $x^(k+1) = bb(T)x^k$。考虑 Lyapunov 函数

  #align(center, math.equation(block: true, numbering: none, $V^k = (1 - theta)/theta norm(x^k - x^(k-1))^2 + norm(x^k - x^?)^2.$))

  证明对 $k = 0, 1, dots$ 有 $V^(k+1) <= V^k$。使用这一不等式（而非可和性论证）证明定理 1。]

#exer("2.21")[当不存在不动点时。假设 $bb(T) : RR^n -> RR^n$ 是平均的且 $Fix bb(T) = emptyset$。证明序列 $x^(k+1) = bb(T)x^k$ 满足 $norm(x^k) -> infinity$。
  *提示。* 反设 $norm(x^k) arrow.not infinity$，由 Bolzano–Weierstrass 定理知存在子列 $k_j -> infinity$ 使得 $x^(k_j) -> overline(x)$ 对某个极限 $overline(x)$ 成立。接下来证明 $norm(x^(k+1) - x^k) -> c$ 对某个 $c >= 0$ 成立。分别讨论 $c = 0$ 与 $c > 0$ 两种情形。在 $c > 0$ 情形，证明 $bb(T)^(k+1) overline(x) - bb(T)^k overline(x) = bb(T)^k overline(x) - bb(T)^(k-1) overline(x)$，并论证 $norm(bb(T)^k overline(x)) -> infinity$，其中 $bb(T)^k = underbrace(bb(T) compose dots.c compose bb(T), k "次")$。
  *注记。* 有趣的是，这一结果最早由 Roehrig 与 Sine 证明 [369]，它确实依赖于 $RR^n$ 的有限维性。若 $bb(T) : H -> H$ 是无穷维 Hilbert 空间 $H$ 上的平均算子，Browder 与 Petryshyn 证明了 $lim sup_(k -> infinity) norm(x^k) = infinity$ [62]，但 Edelstein 给出了 $lim inf_(k -> infinity) norm(x^k) = 0$ 的反例 [146, 41]。]

#exer("2.22")[拟非扩张算子的 FPI。若对一切 $x^? in Fix bb(S)$ 有 $norm(bb(S)x - x^?)^2 <= norm(x - x^?)^2$，则称 $bb(S)$ 是拟非扩张的。若存在拟非扩张算子 $bb(S)$ 使得 $bb(T) = (1 - theta) bb(I) + theta bb(S)$，则称 $bb(T)$ 是 $theta$-拟平均的。假设 $bb(T) : RR^n -> RR^n$ 连续且是 $theta$-拟平均的，$theta in (0, 1)$。假设 $Fix bb(T) != emptyset$。证明对任意起点 $x^0 in RR^n$，$x^(k+1) = bb(T)x^k$ 收敛到某一个不动点，即 $x^k -> x^?$ 对某个 $x^? in Fix bb(T)$ 成立。]

#exer("2.23")[变步长梯度下降。考虑极小化问题 $argmin_(x in RR^n) f(x)$，其中 $f$ 是 $L$-光滑的 CCP 函数。则 $x^(k+1) = x^k - alpha_k nabla f(x^k)$（其中 $alpha_0, alpha_1, dots in RR$）称为变步长梯度下降。假设 $argmin f != emptyset$ 且 $0 < inf_(k=0,1,...) alpha_k <= sup_(k=0,1,...) alpha_k < 2\/L$。证明 $x^k -> x^? in argmin f$。
  *提示。* 调整定理 1 的证明以适应当前情形。]

#exer("2.24")[证明 (2.9) 与 (2.10)。]

#exer("2.25")[锥规划的 DRS。考虑问题 $argmin_(x in RR^n) c^top x$，s.t. $A x = b$，$x in K$，其中 $K subset RR^n$ 是非空闭凸集。当 $K$ 是非空闭凸锥时，该问题称为锥规划。假设 $A in RR^(m times n)$ 的秩为 $m$，$b in RR^m$。证明采用 DRS 的 FPI 为

  #align(center, math.equation(block: true, numbering: none, $x^(k+1\/2) = Pi_K (z^k); quad x^(k+1) = D(2 x^(k+1\/2) - z^k) + v; quad z^(k+1) = z^k + x^(k+1) - x^(k+1\/2),$))

  其中 $D = I - A^top (A A^top)^(-1) A$，$v = A^top (A A^top)^(-1) b - alpha D c$。]

#exer("2.26")[DRS 的收敛性。考虑采用 DRS 的 FPI。若不动点存在，定理 1 蕴涵对任意 $alpha > 0$ 有 $z^k -> z^?$。证明这蕴涵 $x^k -> x^?$ 且 $x^(k+1\/2) -> x^?$。是否有 $norm(x^(k+3\/2) - x^(k+1\/2)) -> 0$ 以及 $norm(x^(k+1) - x^k) -> 0$？]

#exer("2.27")[PRS 不收敛的情形。考虑算子 $bb(A) = NN_({0})$ 与 $bb(B) = 0$。证明：尽管 PRS 的不动点确实对应解，采用 PRS 的 FPI 却不收敛。这一例子也说明采用反射预解式的 FPI 未必收敛。]

#exer("2.28")[后向–后向就是交替极小化。考虑单调包含问题 $"求" x in RR^n: 0 in (bb(A) + bb(B))x$。后向–后向方法为 $x^(k+1) = bb(J)_(alpha bb(A)) bb(J)_(alpha bb(B)) x^k$，其中 $alpha > 0$。证明当 $bb(A) = partial f$、$bb(B) = partial g$（$f, g$ 为 CCP 函数）时，有

  #align(center, math.equation(block: true, numbering: none, $y^(k+1) = argmin_(y in RR^n) (f(x^k) + g(y) + 1/(2 alpha) norm(x^k - y)^2); quad x^(k+1) = argmin_(x in RR^n) (f(x) + g(y^(k+1)) + 1/(2 alpha) norm(x - y^(k+1))^2);$))

  且不动点对应于

  $ argmin_(x, y in RR^n) f(x) + g(y) + 1/(2 alpha) norm(x - y)^2 $ <eq-bb-obj>

  的极小点。最后证明后向–后向方法收敛。
  *注记。* 这一结果最早由 Bauschke、Combettes 与 Reich 发表 [27]。]

#exer("2.29")[共识加可邻近化仍是可邻近化的。设 $r$ 是 $RR^n$ 上的 CCP 函数，$C$ 为 (2.19) 定义的共识集，且

  #align(center, math.equation(block: true, numbering: none, $g(x_1, dots, x_m) = delta_C (x_1, dots, x_m) + sum_(i=1)^m r(x_i).$))

  证明可以用

  #align(center, math.equation(block: true, numbering: none, $Prox_(alpha g)(y_1, dots, y_m) = (x, dots, x), quad x = Prox_(alpha r)(1/m sum_(i=1)^m y_i)$))

  计算 $Prox_(alpha g)$。另外，$h(x_1, dots, x_m) = delta_C (x_1, dots, x_m) + r(x_1)$ 的邻近算子是什么？]

#exer("2.30")[设 $eta in (0, 1)$，考虑单调包含问题 $"求" x in RR^n: 0 in (2(1 - eta) bb(I) + bb(A) + bb(B))x$，其中 $bb(A)$ 与 $bb(B)$ 极大单调，并假设 $bb(A) + bb(B)$ 极大。证明可以通过 FPI $z^(k+1) = bb(T) z^k$ 求解，其中

  #align(center, math.equation(block: true, numbering: none, $bb(T) = 1/2 bb(I) + 1/2 (2 eta bb(J)_(bb(A)) - bb(I))(2 eta bb(J)_(bb(B)) - bb(I)).$))

  *提示。* 证明 $Zer(2(1 - eta) bb(I) + bb(A) + bb(B)) = 1\/eta Zer(bb(A)^((eta)) + bb(B)^((eta)))$，其中 $bb(A)^((eta)) = bb(A) compose (1\/eta bb(I)) + (1 - eta)\/eta bb(I)$，$bb(B)^((eta))$ 类似定义。
  *注记。* 由于 $Zer(2(1 - eta) bb(I) + bb(A) + bb(B)) = bb(J)_(1/(2(1 - eta)) (bb(A) + bb(B)))(0)$，唯一解存在。这一方法称为平均交替修正反射（AAMR）[1, 2]。]

#exer("2.31")[邻近算子的进一步性质。设 $f$ 是 $RR^n$ 上的 CCP 函数。证明：
  (a) 对固定的 $x in RR^n$，$f(Prox_(alpha f)(x))$ 是关于 $alpha in (0, infinity)$ 的非增函数。
  (b) $lim_(alpha -> infinity) f(Prox_(alpha f)(x)) = inf_x f(x)$（包括 $inf_x f(x) = -infinity$ 的情形）。
  (c) 对任意 $alpha > 0$ 有 $f(Prox_(alpha f)(x)) <= f(x)$。
  (d) 对一切 $x in dom f$ 有 $lim_(alpha -> 0^+) f(Prox_(alpha f)(x)) = f(x)$。
  *提示。* 对 (a)，论证对 $alpha, beta in RR$ 有 $alpha f(Prox_(alpha f)(x)) + 1\/2 norm(Prox_(alpha f)(x) - x)^2 <= alpha f(Prox_(beta f)(x)) + 1\/2 norm(Prox_(beta f)(x) - x)^2$ 以及 $beta f(Prox_(beta f)(x)) + 1\/2 norm(Prox_(beta f)(x) - x)^2 <= beta f(Prox_(alpha f)(x)) + 1\/2 norm(Prox_(alpha f)(x) - x)^2$。对 (b)，令 $epsilon > 0$、$M > inf_x f(x)$，取 $x_(M, epsilon)$ 使 $f(x_(M, epsilon)) < M + epsilon\/2$，则对足够大的 $alpha$ 有 $f(x_(M, epsilon)) + 1/(2 alpha) norm(x_(M, epsilon) - x)^2 < M + epsilon$。对 (d)，证明 $alpha f(x) >= alpha f(Prox_(alpha f)(x)) + 1\/2 norm(Prox_(alpha f)(x) - x)^2$ 并令 $alpha -> 0$。
  *注记。* 当 $x in.not dom f$ 时 (d) 的结果未必成立。例如考虑 $f = delta_({0})$、$x = 1$。
  *注记。* 一般地可以证明 $lim_(alpha -> 0^+) Prox_(alpha f)(x) = Pi_(dom f)(x)$ [156, 命题 5]。]

#exer("2.32")[可邻近化的不等式约束。设 $f$ 是 $RR^n$ 上的 CCP 函数，并非正式地假设 $f$ 可邻近化。通过以下步骤证明 $delta_({x in RR^n | f(x) <= 0})$ 可邻近化。证明：
  (a) 对极大单调的 $bb(A)$ 与 $alpha, beta in (0, infinity)$，有 $bb(J)_(alpha bb(A)) x = bb(J)_(beta bb(A))((beta/alpha) x + (1 - beta/alpha) bb(J)_(alpha bb(A)) x)$ 对一切 $x in RR^n$ 成立，且 $norm(bb(J)_(alpha bb(A)) x - bb(J)_(beta bb(A)) x) <= abs(1 - beta/alpha) norm(bb(J)_(alpha bb(A)) x - x)$ 对一切 $x in RR^n$ 成立。
  (b) 对固定的 $x in RR^n$，$f(Prox_(alpha f)(x))$ 是关于 $alpha in (0, infinity)$ 的非增连续函数。
  (c) 假设 $dom f = RR^n$ 且存在 $x in RR^n$ 使 $f(x) < 0$。令 $alpha^? = inf {alpha > 0 | f(Prox_(alpha f)(x)) <= 0}$。则 $Pi_({x in RR^n | f(x) <= 0})(x) = x$（若 $f(x) <= 0$），否则为 $Prox_(alpha^? f)(x)$。
  (d) 假设 $dom f = RR^n$ 且 $f(x) > 0$。又假设 $l^0, u^0 in RR$ 满足 $f(Prox_(l^0 f)(x)) > 0 >= f(Prox_(u^0 f)(x))$。则迭代

  #align(center, math.equation(block: true, numbering: none, $(l^(k+1), u^(k+1)) = cases(((l^k + u^k)/2, (l^k + u^k)/2) &"若" f(Prox_((l^k + u^k)/2 f)(x)) <= 0, ((l^k + u^k)/2, u^k) &"否则")$))

  在 $l^k -> alpha^?$ 且 $u^k -> alpha^?$ 的意义下收敛。
  *提示。* 证明 $(Prox_(alpha^? f)(x), alpha^?)$ 是 $L(z, lambda) = 1\/2 norm(z - x)^2 + lambda f(z) - delta_(RR_+)(lambda)$ 的鞍点，这蕴涵 $Prox_(alpha^? f)(x)$ 是由 $L$ 生成的原问题的解。使用习题 2.31。
  *注记。* 本题结果最早由 Friedlander、Goodwin 与 Hoheisel 给出 [156, 推论 13]。]

#exer("2.33")[考虑问题 $argmin_(x in RR^n) f_0(x)$，s.t. $f_i(x) <= 0$（$i = 1, dots, m$），其中 $f_0, dots, f_m$ 是 CCP 函数。假设各种形式的完全对偶都成立。证明

  #align(center, math.equation(block: true, numbering: none, $x^(k+1\/2) = Prox_(alpha f_0)(1/m sum_(i=1)^m z_i^k); quad x_i^(k+1) = Pi_({x | f_i(x) <= 0})(2 x^(k+1\/2) - z_i^k); quad z_i^(k+1) = z_i^k + x_i^(k+1) - x^(k+1\/2) quad (i = 1, dots, m)$))

  在 $x^(k+1\/2) -> x^?$ 且 $x_i^(k+1) -> x^?$（$i = 1, dots, m$）的意义下收敛。
  *提示。* 使用习题 2.29。]

#exer("2.34")[子空间的指示函数。设 $V subset.eq RR^n$ 是子空间，$V^perp = {u in RR^n | ⟨u, v⟩ = 0 forall v in V}$ 是其正交补。证明：
  (a) $(delta_V)^* = delta_(V^perp)$；
  (b) 对一切 $v in V$ 有 $NN_V(v) = V^perp$；
  (c) $Pi_V + Pi_(V^perp) = bb(I)$。]

#exer("2.35")[凸锥的指示函数。设 $K subset.eq RR^n$ 是非空闭凸锥，即 $K$ 是非空闭集且对一切 $theta_1, theta_2 >= 0$，#box($x_1, x_2 in K => theta_1 x_1 + theta_2 x_2 in K$)。设 $K^* = {u in RR^n | ⟨u, x⟩ >= 0 forall x in K}$ 为 $K$ 的对偶锥。证明：
  (a) $(delta_K)^* = delta_(-K^*)$；
  (b) 对一切 $x in K$ 有 $NN_K(x) = {u in -K^* | ⟨u, x⟩ = 0}$；
  (c) $Pi_K + Pi_(-K^*) = bb(I)$。
  *注记。* 本题包含习题 2.34。]

#exer("2.36")[算子的共识技巧。证明问题 $"求" x in RR^n: 0 in sum_(i=1)^m bb(A)_i x$（其中 $bb(A)_1, dots, bb(A)_m$ 是（多值）算子）#box[等价于] $"求" x_1, dots, x_m in RR^n: 0 in mat(bb(A)_1 (x_1); dots.v; bb(A)_m (x_m)) + NN_C (x_1, dots, x_m)$，其中 #box($C = {(x_1, dots, x_m) in RR^(n m) | x_1 = dots.c = x_m}$) 是共识集。
  *提示。* 证明 $C^perp = {(u_1, dots, u_m) in RR^(n m) | u_1 + dots.c + u_m = 0}$，并使用习题 2.34。]

#exer("2.37")[变度量 DRS。考虑问题 $"求" x in RR^n: 0 in (bb(A) + bb(B))x$，其中 $bb(A)$ 与 $bb(B)$ 极大单调。假设 #box($Zer(bb(A) + bb(B)) != emptyset$)。设 $M in RR^(n times n)$ 是对称正定矩阵。证明采用变度量 DRS 的 FPI

  #align(center, math.equation(block: true, numbering: none, $x^(k+1\/2) = bb(J)_(M^(-1) bb(B))(z^k); quad x^(k+1) = bb(J)_(M^(-1) bb(A))(2 x^(k+1\/2) - z^k); quad z^(k+1) = z^k + x^(k+1) - x^(k+1\/2)$))

  收敛。]

#exer("2.38")[PPXA。考虑问题 $argmin_(x in RR^n) sum_(i=1)^m g_i (x)$，其中 $g_1, dots, g_m$ 是 $RR^n$ 上的 CCP 函数。设 #box($theta_1, dots, theta_m in RR$) 满足 $theta_i > 0$（$i = 1, dots, m$）且 $theta_1 + dots.c + theta_m = 1$。定义加权平均 $z_theta^k = theta_1 z_1^k + dots.c + theta_m z_m^k$，并记 $overline(z)_theta^k = (z_theta^k, dots, z_theta^k) in RR^(m n)$。并行邻近算法（PPXA）为

  #align(center, math.equation(block: true, numbering: none, $x_i^(k+1) = Prox_((1\/theta_i) g_i)(2 overline(z)_theta^k - z_i^k) quad (i = 1, dots, m); quad overline(z)^(k+1) = overline(z)^k + overline(x)^(k+1) - overline(z)_theta^k.$))

  假设 $inter.big_(i=1)^m op("int") dom g_i != emptyset$ 且解存在。证明 PPXA 收敛，即存在解 $x^?$ 使得 $(x_1^k, dots, x_m^k) -> (x^?, dots, x^?)$。
  *提示。* 考虑变度量 DRS，其中

  #align(center, math.equation(block: true, numbering: none, $M = mat(theta_1 I, , ; , dots.down, ; , , theta_m I) in RR^(m n times m n)$))

  （$I in RR^(n times n)$ 是单位矩阵），并使用 $bb(J)_(M^(-1) partial f)(x) = argmin_(z in RR^d) (f(z) + 1\/2 norm(z - x)_M^2)$。
  *注记。* PPXA 由 Combettes 与 Pesquet 提出 [99, 101]。]
