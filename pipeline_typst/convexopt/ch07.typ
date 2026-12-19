// 第 7 章 随机优化
#import "style.typ": *

#counter(math.equation).update(0)
#counter("example").update(0)

= 随机优化

考虑有限和极小化问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) 1/N sum_(i=1)^N f_i (x),$))

其中 $f_i$ 是 $RR^n$ 上的 CCP 函数，且对 $i = 1, dots, N$ 有 $dom f_i = RR^n$。当 $f_1, dots, f_N$ 可微时，可以应用著名的随机梯度下降（SGD）：

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = x^k - alpha_k nabla f_(i(k))(x^k).$))

当 $f_1, dots, f_N$ 不可微时，可以应用随机次梯度法：

#align(center, math.equation(block: true, numbering: none, $x^(k+1) in x^k - alpha_k partial f_(i(k))(x^k).$))

对两种方法，$alpha_0, alpha_1, dots in RR$ 是步长，$i(k) in {1, dots, N}$ 独立均匀随机地选取。

对更一般的问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) 1/N sum_(i=1)^N f_i (x) + g(x),$))

其中 $f_i$ 是 $RR^n$ 上的 CCP 函数且 $dom f_i = RR^n$（$i = 1, dots, N$），$g$ 是 $RR^n$ 上的 CCP 函数，可以应用随机邻近次梯度法：

#align(center, math.equation(block: true, numbering: none, $x^(k+1) in Prox_(alpha_k g)(x^k - alpha_k partial f_(i(k))(x^k)).$))

特别地，当 $g = delta_C$（$C$ 为非空闭凸集）时，即 $g$ 表示约束 $x in C$，该方法退化为随机投影次梯度法：

#align(center, math.equation(block: true, numbering: none, $x^(k+1) in Pi_C (x^k - alpha_k partial f_(i(k))(x^k)).$))

这些随机（次）梯度方法被广泛用于许多大规模优化问题，特别是机器学习中产生的问题。本节研究这些方法到单调包含设定的推广，并建立收敛性。

== 随机前向–后向法

考虑问题

#align(center, math.equation(block: true, numbering: none, $"求" quad 0 in (1/N sum_(i=1)^N bb(A)_i + bb(B))x, quad x in RR^n,$))

其中 $bb(A)_i : RR^n arrow.r.double RR^n$ 是极大单调的且 $dom bb(A)_i = RR^n$（$i = 1, dots, N$），$bb(B) : RR^n arrow.r.double RR^n$ 是极大单调的。考虑随机前向–后向法（SFB）：

#align(center, math.equation(block: true, numbering: none, $x^(k+1) in bb(J)_(alpha_k bb(B))(bb(I) - alpha_k bb(A)_(i(k))) x^k,$))

其中 $alpha_k > 0$，$i(k) in {1, dots, N}$ 独立均匀随机地选取。由于 $bb(A)_(i(k))$ 可以取多值，该方法用包含式定义。也可以等价地写成

#align(center, math.equation(block: true, numbering: none, $a^k in bb(A)_(i(k))(x^k); quad x^(k+1) = bb(J)_(alpha_k bb(B))(x^k - alpha_k a^k).$))

我们对选择 $a^k in bb(A)_(i(k))(x^k)$ 不作任何假设；可以确定性地或随机地选择集合 $bb(A)_(i(k))(x^k)$ 中的任意元素作为 $a^k$。

本节分析 SFB 的收敛性。一般地，SFB 可能不收敛，因此我们利用半正性（demipositivity）或取平均来建立收敛性。

*基本假设。* 为记号简便，定义

#align(center, math.equation(block: true, numbering: none, $bb(A) = 1/N sum_(i=1)^N bb(A)_i.$))

假设 $bb(A)_i$ 极大单调且 $dom bb(A)_i = RR^n$（$i = 1, dots, N$）。假设 $bb(B) : RR^n arrow.r.double RR^n$ 极大单调。假设 $Zer(bb(A) + bb(B)) != emptyset$。假设随机指标 $i(0), i(1), dots in {1, dots, N}$ 独立同分布且具有均匀概率。假设存在非负常数 $C_1, C_2 < infinity$ 使得

$ 1/N sum_(i=1)^N norm(bb(A)_i x)^2 <= C_1/2 norm(x)^2 + C_2 quad forall x in dom bb(B). $ <eq-sfb-bound>

假设正序列 $alpha_0, alpha_1, dots$ 满足

$ dots.c <= alpha_1 <= alpha_0, quad sum_(k=0)^infinity alpha_k = infinity, quad sum_(k=0)^infinity alpha_k^2 < infinity. $ <eq-sfb-step>

满足 (7.2) 中条件的 $alpha_k$ 的例子包括

#align(center, math.equation(block: true, numbering: none, $alpha_k = C / (k + 1)^p, quad k = 0, 1, dots,$))

其中 $1\/2 < p <= 1$。

*利用半正性的收敛性。* 若存在 $x^? in Zer bb(A)$ 使得

#align(center, math.equation(block: true, numbering: none, $⟨bb(A)x, x - x^?⟩ > 0 quad forall x in.not Zer bb(A),$))

则称极大单调算子 $bb(A) : RR^n arrow.r.double RR^n$ 是半正的（demipositive）。

强单调、余强制以及 CCP 函数的次微分算子都是半正的：对任意 $x in.not Zer bb(A)$ 与 $x^? in Zer bb(A)$，若 $bb(A)$ 是 $mu$-强单调的，则 $⟨bb(A)x, x - x^?⟩ >= mu norm(x - x^?)^2 > 0$；若 $bb(A)$ 是 $beta$-余强制的，则 $⟨bb(A)x, x - x^?⟩ >= beta norm(bb(A)x)^2 > 0$；若 $bb(A) = partial f$（$f$ 为某个 CCP 函数），则 $⟨bb(A)x, x - x^?⟩ >= f(x) - f(x^?) > 0$。

此外，若 $bb(A)$ 极大单调且 $op("int")(Zer bb(A)) != emptyset$，即 $Zer bb(A)$ 有内部，则 $bb(A)$ 是半正的。见习题 7.5。

然而，并非所有单调算子都是半正的。由下式定义的单值算子 $bb(A) : RR^2 -> RR^2$

#align(center, math.equation(block: true, numbering: none, $bb(A)(x, y) = mat(0, 1; -1, 0) vec(x, y)$))

是单调的但不是半正的。快速的数值实验表明，取该 $bb(A)$ 与 $bb(B) = 0$ 时 SFB 不收敛；迭代点在零点 $0$ 周围循环而不收敛到它。

#theorem[
  假设所述的“基本假设”成立。假设 $bb(A) + bb(B)$ 是半正的。则对任意起点 $x^0$，$x^(k+1) in bb(J)_(alpha_k bb(B))(bb(I) - alpha_k bb(A)_(i(k)))(x^k)$ 以概率 1 收敛到零点，即 $x^k -> x^? in Zer bb(A)$。
]

*利用取平均的收敛性。* 考虑同样的 SFB 迭代 $x^(k+1) in bb(J)_(alpha_k bb(B))(bb(I) - alpha_k bb(A)_(i(k))) x^k$，但计算平均迭代点：

$ overline(x)^k = (sum_(j=0)^k alpha_j x^j) / (sum_(j=0)^k alpha_j). $ <eq-polyak-ruppert>

这一技巧也称为 Polyak–Ruppert 平均。平均迭代点在不需要半正性的情况下收敛，即 $overline(x)^k -> x^? in Zer bb(A)$。

#theorem[
  假设所述的“基本假设”成立。则由 (7.3) 定义的 $x^(k+1) in bb(J)_(alpha_k bb(B))(bb(I) - alpha_k bb(A)_(i(k)))(x^k)$ 的平均迭代点 $overline(x)^k$ 对任意起点 $x^0$ 以概率 1 收敛到零点，即 $overline(x)^k -> x^? in Zer bb(A)$。
]

除无需半正性即可收敛外，取平均还有若干优点。其一是在特定设定下取平均可以提供良好的收敛速率，见习题 7.1。其二是取平均使收敛速率对步长的选择更加稳健，见习题 7.3。然而，取平均的一个缺点是当（未平均的）迭代点快速收敛到解时，它可能拖慢算法。

=== 收敛性证明

我们先给出定理 4 的证明，它依赖于与前面类似的求和性论证。

#proof[
  *定理 4 的证明。* 定义 $tilde(bb(A))_(i(k)) x^k in RR^n$ 使 $x^(k+1) = bb(J)_(alpha_k bb(B))(x^k - alpha_k tilde(bb(A))_(i(k)) x^k)$，并定义 $tilde(bb(B)) x^(k+1) = (1\/alpha_k)(x^k - x^(k+1)) - tilde(bb(A))_(i(k)) x^k$。这蕴涵 $tilde(bb(A))_(i(k)) x^k in bb(A)_(i(k)) x^k$ 且 $tilde(bb(B)) x^(k+1) in bb(B) x^(k+1)$。令 $tilde(bb(A)) x^k = EE_(i(k))[tilde(bb(A))_(i(k)) x^k] in bb(A) x^k$（$k = 0, 1, dots$）。令 $x^? in Zer(bb(A) + bb(B))$ 为半正性性质对其成立的元素。令 $tilde(bb(A)) x^? in RR^n$ 是满足 $tilde(bb(A)) x^? in bb(A) x^?$ 且 $-tilde(bb(A)) x^? in bb(B) x^?$ 的元素。令 $tilde(bb(B)) x^? = -tilde(bb(A)) x^?$。注意 $x^(k+1) = x^k - alpha_k tilde(bb(A))_(i(k)) x^k - alpha_k tilde(bb(B)) x^(k+1)$。

  则有

  #align(center, math.equation(block: true, numbering: none, $norm(x^(k+1) - x^?)^2 = norm(x^k - x^?)^2 + alpha_k^2 norm(tilde(bb(A))_(i(k)) x^k - tilde(bb(A)) x^?)^2 - alpha_k^2 norm(tilde(bb(B)) x^(k+1) - tilde(bb(B)) x^?)^2 - 2 alpha_k ⟨tilde(bb(A))_(i(k)) x^k - tilde(bb(A)) x^?, x^k - x^?⟩ - 2 alpha_k ⟨tilde(bb(B)) x^(k+1) - tilde(bb(B)) x^?, x^(k+1) - x^?⟩.$))

  由假设 (7.1)，有

  #align(center, math.equation(block: true, numbering: none, $norm(tilde(bb(A))_(i(k)) x^k - tilde(bb(A)) x^?)^2 <= 2 norm(tilde(bb(A))_(i(k)) x^k)^2 + 2 norm(tilde(bb(A)) x^?)^2 <= C_1 (norm(x^k)^2 + norm(x^?)^2) + 4 C_2 <= C_1 (2 norm(x^k - x^?)^2 + 3 norm(x^?)^2) + 4 C_2,$))

  且

  #align(center, math.equation(block: true, numbering: none, $norm(x^(k+1) - x^?)^2 <= (1 + 2 C_1 alpha_k^2) norm(x^k - x^?)^2 + 3 C_1 alpha_k^2 norm(x^?)^2 + 4 C_2 alpha_k^2 - 2 alpha_k ⟨tilde(bb(A))_(i(k)) x^k - tilde(bb(A)) x^?, x^k - x^?⟩ - 2 alpha_k ⟨tilde(bb(B)) x^(k+1) - tilde(bb(B)) x^?, x^(k+1) - x^?⟩.$))

  定义

  #align(center, math.equation(block: true, numbering: none, $V^k = norm(x^k - x^?)^2 + 2 alpha_k ⟨tilde(bb(B)) x^k - tilde(bb(B)) x^?, x^k - x^?⟩$))

  （$k = 0, 1, dots$）。则

  #align(center, math.equation(block: true, numbering: none, $V^(k+1) = norm(x^(k+1) - x^?)^2 + 2 alpha_(k+1) ⟨tilde(bb(B)) x^(k+1) - tilde(bb(B)) x^?, x^(k+1) - x^?⟩ <= norm(x^(k+1) - x^?)^2 + 2 alpha_k ⟨tilde(bb(B)) x^(k+1) - tilde(bb(B)) x^?, x^(k+1) - x^?⟩ <= (1 + 2 C_1 alpha_k^2) V^k + 3 C_1 alpha_k^2 norm(x^?)^2 + 4 C_2 alpha_k^2 - 2 alpha_k ⟨tilde(bb(A))_(i(k)) x^k + tilde(bb(B)) x^k, x^k - x^?⟩.$))

  写 $EE_k$ 为在给定 $i(k-1), i(k-2), dots, i(0)$ 的条件下关于 $i(k)$ 的条件期望。则

  #align(center, math.equation(block: true, numbering: none, $EE_k V^(k+1) <= (1 + 2 C_1 alpha_k^2) V^k + 3 C_1 alpha_k^2 norm(x^?)^2 + 4 C_2 alpha_k^2 - 2 alpha_k ⟨tilde(bb(A)) x^k + tilde(bb(B)) x^k, x^k - x^?⟩.$))

  现在应用定理 30（Robbins–Siegmund 拟鞅收敛定理），得到对任意 $x^? in Zer(bb(A) + bb(B))$：

  (i) $sum_(k=0)^infinity alpha_k ⟨tilde(bb(A)) x^k + tilde(bb(B)) x^k, x^k - x^?⟩ < infinity$；
  (ii) $lim_(k -> infinity) V^k$ 存在，

  二者以概率 1 成立。由于 $sum_k alpha_k = infinity$ 且 $⟨tilde(bb(A)) x^k + tilde(bb(B)) x^k, x^k - x^?⟩ >= 0$，由 (i) 得

  #align(center, math.equation(block: true, numbering: none, $lim inf_k ⟨tilde(bb(A)) x^k + tilde(bb(B)) x^k, x^k - x^?⟩ = 0.$))

  由于 $norm(x^k - x^?)^2 <= V^k$ 且 $V^k$ 有界，我们还得出 $x^k$ 以概率 1 有界。由 (7.1)，$x^k$ 有界蕴涵 $tilde(bb(A)) x^k in bb(A) x^k$ 有界。由 (7.1)，$x^k$ 有界蕴涵 $tilde(bb(A))_(i(k)) x^k$ 有界，进而蕴涵 $tilde(bb(B)) x^(k+1)$ 有界。因此存在子列 $k_j -> infinity$ 使得

  #align(center, math.equation(block: true, numbering: none, $x^(k_j) -> x^infinity, quad tilde(bb(A)) x^(k_j) -> a^infinity, quad tilde(bb(B)) x^(k_j) -> b^infinity, quad ⟨tilde(bb(A)) x^(k_j) + tilde(bb(B)) x^(k_j), x^(k_j) - x^?⟩ -> 0.$))

  由于 $bb(A) + bb(B)$ 极大单调，其图像是闭的（见习题 10.3），且 $a^infinity + b^infinity in (bb(A) + bb(B)) x^infinity$。因此 $0 = ⟨a^infinity + b^infinity, x^infinity - x^?⟩$ 且 $0 in ⟨(bb(A) + bb(B)) x^infinity, x^infinity - x^?⟩$。由半正性，我们得出 $x^infinity in Zer(bb(A) + bb(B))$。

  注意半正性只在最后一步被使用。通过对所有 $x^? in Zer(bb(A) + bb(B))$ 重复应用定理 30，我们可以证明 (i) 与 (ii) 对所有 $x^? in Zer(bb(A) + bb(B))$ 成立，而不仅仅是对半正性性质成立的 $x^?$ 成立。由 (i) 以及 $bb(A)$ 与 $bb(B)$ 的单调性，有

  #align(center, math.equation(block: true, numbering: none, $alpha_k ⟨tilde(bb(B)) x^k - tilde(bb(B)) x^?, x^k - x^?⟩ <= alpha_k ⟨tilde(bb(A)) x^k + tilde(bb(B)) x^k, x^k - x^?⟩ -> 0.$))

  因此 (ii) 蕴涵 $lim_(k -> infinity) norm(x^k - x^?)^2$ 存在。我们应用命题 1 得出对一切 $y in Zer(bb(A) + bb(B))$（包括 $y = x^infinity$），$lim_(k -> infinity) norm(x^k - y)^2$ 存在。因此 $norm(x^k - x^infinity) -> 0$，即整个序列收敛到 $x^infinity$。
]

接下来给出定理 5 的证明，它更为复杂，依赖于定理 4 证明中已完成的大部分步骤。我们先给出两个中间引理。

#lemma[
  设 $bb(A) : RR^n arrow.r.double RR^n$ 极大单调。若

  #align(center, math.equation(block: true, numbering: none, $inf_((x, u) in bb(A)) ⟨u, x - overline(x)⟩ >= 0,$))

  则 $overline(x) in Zer bb(A)$。
]

#proof[
  下确界可以改写为 $⟨bb(A)x - 0, x - overline(x)⟩ >= 0$ 对一切 $x in RR^n$ 成立。$bb(A)$ 的极大性蕴涵 $0 in bb(A) overline(x)$。
]

#lemma[
  设 $alpha_0, alpha_1, dots$ 是正的非可和序列（$sum alpha_k = infinity$），$x^0, x^1, dots$ 是 $RR^n$ 中的向量。按 (7.3) 定义 $overline(x)^k$。假设存在非空闭凸集 $Q$，使得 (i) $overline(x)^k$ 的任何收敛子列都收敛到 $Q$ 中的极限；(ii) 对一切 $q in Q$，$lim_(k -> infinity) norm(x^k - q)$ 存在。则 $overline(x)^k$ 收敛到 $Q$ 中的单一极限。
]

#proof[
  对任意 $q_1, q_2 in Q$，

  #align(center, math.equation(block: true, numbering: none, $norm(x^k - (q_1 + q_2)/2)^2 = norm(x^k - q_1)^2 + norm((q_1 - q_2)/2)^2 + ⟨x^k - q_1, q_1 - q_2⟩.$))

  于是 $⟨x^k - q_1, q_1 - q_2⟩$ 有极限，且由于 $alpha_0, alpha_1, dots$ 是正的非可和序列，有 $lim_(k -> infinity) ⟨x^k - q_1, q_1 - q_2⟩ = lim_(k -> infinity) ⟨overline(x)^k - q_1, q_1 - q_2⟩$。接下来，令 $sigma_1$ 与 $sigma_2$ 为 $overline(x)^k$ 的两个聚点。则

  #align(center, math.equation(block: true, numbering: none, $⟨sigma_1 - q_1, q_1 - q_2⟩ = ⟨sigma_2 - q_1, q_1 - q_2⟩,$))

  令 $q_1 = sigma_1$、$q_2 = sigma_2$ 得 $norm(sigma_1 - sigma_2)^2 = 0$。因此 $overline(x)^k$ 只有一个极限。
]

*定理 5 证明的连续时间示意。* 在证明定理 5 之前，我们给出一个确定性的连续时间分析，用以启发定理 5 的随机离散时间分析。在连续时间中分析收敛性（通常更容易），然后把分析翻译到离散时间设定，是理解和寻找证明的常用技巧。

假设 $bb(A)$ 单值且 $bb(B) = 0$。考虑微分方程 $dot(x)(t) = -bb(A)x(t)$，$x(0) = x^0$。则对任意 $y in RR^n$ 有

#align(center, math.equation(block: true, numbering: none, $dif / (dif t) 1/2 norm(x(t) - y)^2 = ⟨dot(x)(t), x(t) - y⟩ = -⟨bb(A)x(t), x(t) - y⟩ <= -⟨bb(A)y, x(t) - y⟩.$))

当 $y = x^? in Zer bb(A)$ 时，有 $dif/(dif t) 1\/2 norm(x(t) - x^?)^2 <= 0$。所以 $lim_(t -> infinity) norm(x(t) - x^?)^2$ 存在，因为 $norm(x(t) - x^?)^2$ 非增且非负，对一切 $x^? in Zer bb(A)$ 成立，且 $x(t)$ 有界。

对 $dif/(dif t) 1\/2 norm(x(t) - y)^2 <= -⟨bb(A)y, x(t) - y⟩$ 从 $t = 0$ 到 $t = T$ 积分并除以 $T$，得

#align(center, math.equation(block: true, numbering: none, $1/T (1/2 norm(x(T) - y)^2 - 1/2 norm(x(0) - y)^2) <= -⟨bb(A)y, overline(x)(T) - y⟩,$))

其中 $overline(x)(T) = 1/T integral_0^T x(t) dif t$。因此

#align(center, math.equation(block: true, numbering: none, $⟨bb(A)y, overline(x)(T) - y⟩ <= -1/T (1/2 norm(x(T) - y)^2 - 1/2 norm(x(0) - y)^2),$))

且 $lim sup_(T -> infinity) ⟨bb(A)y, overline(x)(T) - y⟩ <= 0$。由引理 1，$overline(x)(t)$ 的所有聚点都在 $Zer bb(A)$ 中。利用引理 2 的一个变体，我们得出 $overline(x)(t)$ 收敛到单一极限。

#proof[
  *定理 5 的证明。* 我们使用与定理 4 证明中相同的记号。由定理 4 证明的论证，以概率 1，对一切 $x^? in Zer(bb(A) + bb(B))$，$lim_(k -> infinity) norm(x^k - x^?)$ 存在。特别地，我们知道 $x^k$、$tilde(bb(A)) x^k$、$tilde(bb(B)) x^k$ 以概率 1 是有界序列。

  定义

  #align(center, math.equation(block: true, numbering: none, $xi^k = tilde(bb(A)) x^k - tilde(bb(A))_(i(k)) x^k,$))

  并考虑鞅 $sum_(j=0)^k alpha_j xi^j$。鞅差可和，因为

  #align(center, math.equation(block: true, numbering: none, $sum_(k=0)^infinity alpha_k^2 EE_k norm(xi^k)^2 = sum_(k=0)^infinity alpha_k^2 EE_k norm(tilde(bb(A)) x^k - tilde(bb(A))_(i(k)) x^k)^2 <= sum_(k=0)^infinity 2 alpha_k^2 EE_k [norm(tilde(bb(A)) x^k)^2 + norm(tilde(bb(A))_(i(k)) x^k)^2] <= sum_(k=0)^infinity 2 alpha_k^2 (C_1 norm(x^k)^2 + 2 C_2) < infinity,$))

  其中使用了 (7.1) 以及 $x^k$ 有界的事实。由定理 31（鞅收敛定理），$sum_(k=1)^infinity alpha_k xi^k$ 以概率 1 存在。令 $K_1 in NN_+$。定义 $y^(K_1) = x^(K_1)$，并对 $k = K_1, K_1 + 1, dots$ 定义

  #align(center, math.equation(block: true, numbering: none, $y^(k+1) = y^k - alpha_k tilde(bb(A)) x^k - alpha_k tilde(bb(B)) x^(k+1).$))

  定义

  #align(center, math.equation(block: true, numbering: none, $epsilon_(K_1) = sup_(k >= K_1) norm(y^k - x^k) = sup_(k >= K_1) norm(sum_(j=K_1)^k alpha_j xi^j).$))

  由于 $sum_(k=1)^infinity alpha_k xi^k$ 存在，当 $K_1 -> infinity$ 时 $epsilon_(K_1) -> 0$。（我们使用 $y^k$-序列是因为差 $y^(k+1) - y^k$ 是用 $tilde(bb(A)) x^k$ 而非 $tilde(bb(A))_(i(k)) x^k$ 定义的，并且因为 $x^k$ 与 $y^k$ 之差很小，被 $epsilon_(K_1)$ 界住。）

  令 $K_2 > K_1$。定义

  #align(center, math.equation(block: true, numbering: none, $overline(x)^(K_1, K_2) = (sum_(k=K_1)^(K_2) alpha_k x^k) / (sum_(k=K_1)^(K_2) alpha_k),$))

  即 $overline(x)^(K_1, K_2)$ 是从 $K_1$ 开始到 $K_2$ 结束取平均的平均迭代点。注意 $overline(x)^(K_2) = overline(x)^(0, K_2)$，且当 $K_2 -> infinity$ 时 $overline(x)^(K_1+1, K_2)$ 与 $overline(x)^(K_2)$ 具有相同的聚点。

  任取 $x in RR^n$、$tilde(bb(A)) x in bb(A)x$、$tilde(bb(B)) x in bb(B)x$。对 $k >= K_1$，有

  #align(center, math.equation(block: true, numbering: none, $norm(y^(k+1) - x)^2 = norm(y^k - x)^2 + alpha_k^2 norm(tilde(bb(A)) x^k)^2 - alpha_k^2 norm(tilde(bb(B)) x^(k+1))^2 - 2 alpha_k ⟨tilde(bb(A)) x^k, y^k - x⟩ - 2 alpha_k ⟨tilde(bb(B)) x^(k+1), y^(k+1) - x⟩ \
    = norm(y^k - x)^2 + alpha_k^2 norm(tilde(bb(A)) x^k)^2 - alpha_k^2 norm(tilde(bb(B)) x^(k+1))^2 - 2 alpha_k ⟨tilde(bb(A)) x^k, x^k - x⟩ - 2 alpha_k ⟨tilde(bb(B)) x^(k+1), x^(k+1) - x⟩ - 2 alpha_k ⟨tilde(bb(A)) x^k, y^k - x^k⟩ - 2 alpha_k ⟨tilde(bb(B)) x^(k+1), y^(k+1) - x^(k+1)⟩ \
    <= norm(y^k - x)^2 + alpha_k^2 norm(tilde(bb(A)) x^k)^2 - alpha_k^2 norm(tilde(bb(B)) x^(k+1))^2 - 2 alpha_k ⟨tilde(bb(A)) x^k, x^k - x⟩ - 2 alpha_k ⟨tilde(bb(B)) x^(k+1), x^(k+1) - x⟩ + 2 alpha_k epsilon_(K_1) norm(tilde(bb(A)) x^k) + 2 alpha_k epsilon_(K_1) norm(tilde(bb(B)) x^(k+1)),$))

  其中使用了 Cauchy–Schwarz 不等式。令 $M < infinity$ 为

  #align(center, math.equation(block: true, numbering: none, $max{norm(x^k), norm(x^?), norm(tilde(bb(A)) x^k), norm(tilde(bb(B)) x^k), sum_(k=0)^infinity alpha_k^2} <= M quad forall k = 0, 1, dots.$))

  的界。则有

  #align(center, math.equation(block: true, numbering: none, $norm(y^(k+1) - x)^2 <= norm(y^k - x)^2 + alpha_k^2 M^2 + 4 alpha_k epsilon_(K_1) M - 2 alpha_k ⟨tilde(bb(A)) x^k, x^k - x⟩ - 2 alpha_k ⟨tilde(bb(B)) x^(k+1), x^(k+1) - x⟩ <= norm(y^k - x)^2 + alpha_k^2 M^2 + 4 alpha_k epsilon_(K_1) M - 2 alpha_k ⟨tilde(bb(A)) x, x^k - x⟩ - 2 alpha_k ⟨tilde(bb(B)) x, x^(k+1) - x⟩,$))

  其中使用了 $bb(A)$ 与 $bb(B)$ 的单调性。对 $k = K_1, dots, K_2$ 求和得

  #align(center, math.equation(block: true, numbering: none, $2 sum_(k=K_1)^(K_2) alpha_k ⟨tilde(bb(A)) x, x^k - x⟩ + 2 sum_(k=K_1+1)^(K_2+1) alpha_k ⟨tilde(bb(B)) x, x^k - x⟩ <= norm(x^(K_1) - x)^2 + M^3 + 4 epsilon_(K_1) M sum_(k=K_1)^(K_2) alpha_k - 2 sum_(k=K_1)^(K_2) (alpha_k - alpha_(k+1)) ⟨tilde(bb(B)) x, x^(k+1) - x⟩.$))

  除以 $2 sum_(k=K_1+1)^(K_2) alpha_k$，得

  #align(center, math.equation(block: true, numbering: none, $⟨tilde(bb(A)) x + tilde(bb(B)) x, overline(x)^(K_1+1, K_2) - x⟩ <= O(1 \/ sum_(k=K_1+1)^(K_2) alpha_k) + 2 epsilon_(K_1) M (alpha_(K_1) \/ sum_(k=K_1+1)^(K_2) alpha_k + 1) + (M^2 alpha_(K_1)) / (sum_(k=K_1+1)^(K_2) alpha_k),$))

  其中使用了 $-⟨tilde(bb(B)) x, x^(k+1) - x⟩ <= M^2$ 以及 $sum_(k=K_1)^(K_2)(alpha_k - alpha_(k+1))$ 构成伸缩和。因此

  #align(center, math.equation(block: true, numbering: none, $lim sup_(K_2 -> infinity) ⟨tilde(bb(A)) x + tilde(bb(B)) x, overline(x)^(K_1+1, K_2) - x⟩ <= 4 epsilon_(K_1) M.$))

  右端当 $K_1 -> infinity$ 时趋于 0。由于当 $K_2 -> infinity$ 时序列 $overline(x)^(K_1+1, K_2)$ 与 $overline(x)^(K_2)$ 具有相同的聚点，我们得出

  #align(center, math.equation(block: true, numbering: none, $lim sup_(k -> infinity) ⟨tilde(bb(A)) x + tilde(bb(B)) x, overline(x)^k - x⟩ <= 0.$))

  由于 $x in RR^n$、$tilde(bb(A)) x in bb(A)x$、$tilde(bb(B)) x in bb(B)x$ 任意，引理 1 蕴涵 $overline(x)^k$ 的所有聚点都在 $Zer(bb(A) + bb(B))$ 中。最后，引理 2 表明 $overline(x)^k$ 收敛到 $Zer(bb(A) + bb(B))$ 中的单一极限。
]

== 方法

*次梯度方法。* 问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) f(x) quad "s.t." quad x in C,$))

其中 $f$ 是 $RR^n$ 上的 CCP 函数，$C subset.eq RR^n$ 是非空闭凸集，可以用（投影）次梯度法求解：

#align(center, math.equation(block: true, numbering: none, $x^(k+1) in Pi_C (x^k - alpha_k partial f(x^k)).$))

同样，问题 $argmin_(x in RR^n) f(x) + g(x)$（$f$ 与 $g$ 是 CCP 函数）可以用邻近次梯度法求解：

#align(center, math.equation(block: true, numbering: none, $x^(k+1) in Prox_(alpha_k g)(x^k - alpha_k partial f(x^k)).$))

这些次梯度方法的收敛性由定理 5 保证；若极小点存在、$norm(partial f(x))^2 <= C_1\/2 norm(x)^2 + C_2$ 对一切 $x in RR^n$ 成立且 (7.2) 成立，则 $x^k -> x^?$。注意这些方法没有随机性。

*随机邻近次梯度法。* 对随机邻近次梯度法 $x^(k+1) in Prox_(alpha_k g)(x^k - alpha_k partial f_(i(k))(x^k))$，我们应用定理 4。若极小点存在、$1\/N sum_(i=1)^N norm(partial f_i (x))^2 <= C_1\/2 norm(x)^2 + C_2$ 对一切 $x in dom g$ 成立且 (7.2) 成立，则 $x^k -> x^?$ 以概率 1 成立。

*随机邻近同时梯度法。* 再次考虑寻找鞍点的问题，其中

#align(center, math.equation(block: true, numbering: none, $L(x, u) = f(x) - g(u) + 1/N sum_(i=1)^N L_i (x, u),$))

$f$ 是 $RR^n$ 上的 CCP 函数，$g$ 是 $RR^m$ 上的 CCP 函数，$L_i : RR^(n+m) -> RR$ 是凸–凹函数（$i = 1, dots, N$）。作用于 $partial L$ 的 SFB：

#align(center, math.equation(block: true, numbering: none, $x^(k+1) in Prox_(alpha_k f)(x^k - alpha_k partial_x L_(i(k))(x^k, u^k)); quad u^(k+1) in Prox_(alpha_k g)(u^k - alpha_k partial_u(-L_(i(k)))(x^k, u^k)),$))

称为随机邻近同时次梯度法。（该方法“同时”更新 $x$ 与 $u$。）

假设鞍点存在、(7.1) 成立且 (7.2) 成立。按 (7.3) 定义的平均迭代点收敛，即 $overline(x)^k -> x^?$ 且 $overline(u)^k -> u^?$，以概率 1 成立。若 $L$ 进一步严格凸–凹，即对固定的 $u$，$L(x, u)$ 关于 $x$ 严格凸；对固定的 $x$，关于 $u$ 严格凹，则 $x^k -> x^?$ 且 $u^k -> u^?$ 以概率 1 成立。

*随机 Condat–Vũ。* 考虑问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) f(x) + g(A x) + 1/N sum_(i=1)^N h_i (x),$))

其中 $f$、$g$、$h_1, dots, h_N$ 是 CCP 函数，$h_1, dots, h_N$ 可微，$A in RR^(m times n)$。生成该原问题的 Lagrangian 为

#align(center, math.equation(block: true, numbering: none, $L(x, u) = f(x) + 1/N sum_(i=1)^N h_i (x) + ⟨u, A x⟩ - g^*(u).$))

把 $partial L$ 拆分为

#align(center, math.equation(block: true, numbering: none, $partial L(x, u) = 1/N sum_(i=1)^N underbrace(vec(nabla h_(i(k))(x), 0), = bb(H)_(i(k))(x,u)) + underbrace(mat(0, A^top; -A, 0) vec(x, u) + vec(partial f(x), partial g^*(u)), = bb(F)(x,u)).$))

以度量矩阵 $M = mat((1\/alpha)I, -A^top; -A, (1\/beta)I)$、$bb(A)_i = bb(I) - (M - bb(H)_i)(M + bb(F))^(-1)$（$i = 1, dots, N$）以及 $bb(B) = 0$ 的变度量 SFB 版本为

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = Prox_(beta f)(z^k); quad u^(k+1) = Prox_(gamma g^*)(w^k + 2 beta A x^(k+1)); quad z^(k+1) = z^k - alpha_k(z^k - x^(k+1) + beta(A^top u^(k+1) + nabla h_(i(k))(x^(k+1)))); quad w^(k+1) = w^k - alpha_k(w^k + gamma A x^(k+1)).$))

若完全对偶成立、$h_1, dots, h_N$ 是 $L$-光滑的、$beta > 0$ 且 $gamma > 0$ 满足

#align(center, math.equation(block: true, numbering: none, $beta L\/2 + beta gamma lambda_max(A^top A) < 1,$))

且 (7.2) 成立，则 $x^k -> x^?$ 且 $u^k -> u^?$ 以概率 1 成立。

#unnumhead[文献注记]

定理 4 的证明遵循如今被视为标准的论证，它最早出现在 Bottou 1991 年的法语博士论文中 [59, 第 3.3.1.4 节]，后来出现在 Bottou 1998 年的英文论文中 [60]。定理 5 的证明遵循 Andrieu、Moulines 与 Priouret 2005 年论文 [7] 以及 Bianchi 2016 年论文 [46] 中给出的技术。引理 2 最早由 Passty 于 1979 年给出 [307]。

*随机逼近。* 随机梯度法（经典文献中也称为随机逼近）可以追溯到 Robbins 与 Monro 1951 年的论文 [352]。Kushner 与 Yin 2003 年的教材 [224] 对随机逼近作了全面处理。取平均的技术最早由 Bruck 于 1977 年 [70] 与 Nemirovski 和 Yudin 于 1978 年 [299] 针对非随机设定提出，并由 Ruppert 于 1988 年 [375] 与 Polyak 于 1990 年 [324] 针对随机设定提出。非随机设定下的次梯度法最早由 Shor 在 20 世纪 60 年代提出 [386, 387, 388]。随着机器学习的兴起，随机次梯度法的文献呈爆发式增长，因为该方法被普遍用于训练神经网络。

随机邻近梯度法在机器学习中已被广泛研究。算子设定下的随机前向–后向分裂由 Rosasco、Villa 与 Vũ 于 2016 年研究 [376]。有趣的是，邻近次梯度法（无论随机与否）研究得并不多；Bello-Cruz 2017 年的论文似乎是唯一的先前工作 [24]。近来，由于 GAN 的极小极大训练，随机前向–后向法在机器学习中受到越来越多的关注 [87, 278, 377, 166, 277]。对于更一般的问题

#align(center, math.equation(block: true, numbering: none, $"求" quad 0 in (1/N sum_(i=1)^N (bb(A)_i + bb(B)_i)) x, quad x in RR^n,$))

其中 $bb(A)_i : RR^n arrow.r.double RR^n$ 是 $RR^n$ 上的极大单调算子且 $dom bb(A)_i = RR^n$，$bb(B)_i : RR^n arrow.r.double RR^n$ 是极大单调算子（$i = 1, dots, N$），方法

#align(center, math.equation(block: true, numbering: none, $x^(k+1) in bb(J)_(alpha_k bb(B)_(i(k)))(bb(I) - alpha_k bb(A)_(i(k))) x^k,$))

其中 $alpha_k > 0$，$i(k) in {1, dots, N}$ 独立均匀随机地选取，由 Bianchi 与 Hachem 于 2016 年研究 [46, 44]。

*算子的期望。* 本章聚焦于算子的有限和以避免测度论讨论。Aumann 积分最早由 Aumann 于 1965 年提出 [13]，并由 Rockafellar 于 1969 年 [357] 与 Bertsekas 于 1973 年 [34] 进一步研究，它把多值算子的有限和推广到一般积分与期望。当把有限和替换为 Aumann 积分时，定理 4、定理 5 及其证明只需作极小修改仍然有效。

*半正性。* 半正性假设最早由 Bruck 提出 [68]。我们使用的定义等价于 Peypouquet 与 Sorin 表述的定义 [328]。见习题 7.4。§9 文献注记中定义的半单调（paramonotone）算子也是半正的。

#unnumhead[习题]

#exer("7.1")[投影随机次梯度法的收敛速率。考虑问题

  #align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) 1/N sum_(i=1)^N f_i (x) quad "s.t." quad x in C,$))

  其中 $C$ 是非空闭凸集，$f_i$ 是 $RR^n$ 上的 CCP 函数且对 $i = 1, dots, N$ 有 $C subset.eq dom partial f_i$。假设对任意 $x in C$ 与 $i = 1, dots, N$ 有 $norm(partial f_i (x)) <= G$。（这一假设等价于假设 $f_1, dots, f_N$ 在 $C$ 上是 $G$-Lipschitz 连续的。）考虑投影随机次梯度法 $x^(k+1) in Pi_C(x^k - alpha_k partial f_(i(k))(x^k))$。证明

  #align(center, math.equation(block: true, numbering: none, $f(overline(x)^k) - f(x^?) <= (norm(x^0 - x^?)^2 + G^2 sum_(i=0)^k alpha_k^2) / (2 sum_(i=0)^k alpha_k),$))

  其中 $overline(x)^k$ 如 (7.3) 定义。若 $alpha_k = 1\/(k+1)^p$，则 $p$ 取什么值时 $f(overline(x)^k) - f(x^?) -> 0$？
  *提示。* 利用次梯度不等式证明 $norm(x^(i+1) - x^?)^2 <= norm(x^i - x^?)^2 - 2 alpha_i(f(x^i) - f(x^?)) + alpha^2 G^2$，然后把两边从 $i = 0$ 到 $k$ 求和。]

#exer("7.2")[强单调性下的收敛速率。在定理 4 的设定中，进一步假设 $bb(A) + bb(B)$ 是 $mu$-强单调的。证明若对某个足够大的 $C > 0$ 取 $alpha_k = C\/(k+1)$，则

  #align(center, math.equation(block: true, numbering: none, $norm(x^k - x^?)^2 <= O(1\/k).$))

  *提示。* 令 $U^0, U^1, dots$ 为非负序列，$W^0, W^1, dots$ 为非负可和序列。假设

  #align(center, math.equation(block: true, numbering: none, $U^(k+1) <= (1 - sigma\/(k+1) + tau\/(k+1)^2) U^k + W^k - W^(k-1) + rho\/(k+1)^2,$))

  其中 $sigma > 0$、$tau >= 0$。定义 $tilde(U)^k = k U^k - rho\/(sigma - 1)$，并证明

  #align(center, math.equation(block: true, numbering: none, $tilde(U)^(k+1) <= (1 - (sigma - 1)\/(k+1) + O(1\/(k+1)^2)) tilde(U)^k + O(1\/(k+1)^2) + (k+1)(W^k - W^(k+1)).$))

  对两边求和并得出结论 $U^k <= rho\/((sigma - 1)k) + o(1\/k)$。]

#exer("7.3")[稳健随机逼近。考虑问题

  #align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^n) 1/N sum_(i=1)^N f_i (x) quad "s.t." quad x in C,$))

  其中 $f_i$ 是 $RR^n$ 上的 CCP 函数且 $dom f_i = RR^n$（$i = 1, dots, N$），$C$ 是非空凸集。为记号简便，定义 $f(x) = 1\/N sum_(i=1)^N f_i (x)$。假设存在 $G < infinity$ 使得对任意 $x in C$ 与 $i = 1, dots, N$ 有 $norm(partial f_i (x)) <= G$。考虑投影随机次梯度法 $x^(k+1) in Pi_C(x^k - alpha_k partial f_(i(k))(x^k))$。

  利用习题 7.1 证明：取 $alpha_k = gamma / sqrt(k+1)$（任意 $gamma > 0$），(7.3) 定义的平均迭代点 $overline(x)^k$ 达到速率 $f(overline(x)^k) - f(x^?) <= O(1\/sqrt(k))$。

  接下来，利用习题 7.2 证明：若 $f$ 是 $mu$-强凸的且取 $alpha_k = gamma\/(k+1)$（$gamma > 0$ 足够大），则迭代点达到速率 $f(x^k) - f(x^?) <= O(1\/k)$。

  最后，考虑特定情形 $n = N = 1$、$f_1 (x) = (mu\/2) x^2$、$C = [-1, 1]$。证明取 $x^0 = 1$、$alpha_k = gamma\/(k+1)$ 且 $gamma < 1\/mu$ 时，

  #align(center, math.equation(block: true, numbering: none, $f(x^k) - f(x^?) >= O(1\/k^(mu gamma)).$))

  *注记。* 这些结果表明，不取平均的 $alpha_k = gamma\/(k+1)$ 产生的收敛速率对 $gamma$ 的选择高度敏感，而带取平均的 $alpha_k = gamma\/sqrt(k+1)$ 更稳健地给出 $O(1\/sqrt(k))$ 的速率。]

#exer("7.4")[半正性的等价定义。Peypouquet 与 Sorin [328] 定义极大单调算子 $bb(A)$ 是半正的，若存在 $x^? in Zer bb(A)$ 使得对任意序列 $(x^k, u^k) in bb(A)$，只要 $x^k -> x^infinity$ 且 $u^k$ 有界，就有 $⟨u^k, x^k - x^?⟩ -> 0 => x^infinity in Zer bb(A)$。证明 Peypouquet 与 Sorin 的这一定义与 §7.1 中的定义等价。]

#exer("7.5")[证明：若 $bb(A)$ 极大单调且 $op("int")(Zer bb(A)) != emptyset$，则 $bb(A)$ 是半正的。
  *提示。* 令 $x^? in op("int")(Zer bb(A))$。反设存在 $x in.not Zer bb(A)$、$u in bb(A)x$ 使 $⟨u, x - x^?⟩ = 0$。则对足够小的 $epsilon > 0$ 有 $x^? + epsilon u in Zer bb(A)$。]
