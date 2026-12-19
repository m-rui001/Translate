// 第 10 章 极大性与单调算子理论
#import "style.typ": *
#import "figures.typ": *

#counter(math.equation).update(0)
#counter("example").update(0)

= 极大性与单调算子理论

本章稍作离题，研究单调算子理论。凸优化理论——本书的主要研究对象——聚焦于凸优化算法的推导与分析。相比之下，单调算子理论把单调算子本身视为有趣的对象，聚焦于更好地理解它们。

本章的一个目标是提供理论上的完备性：我们证明若干在 §2 中直接断言的结果。另一个目标是让读者初步接触单调算子理论领域。觉得这一主题有趣的读者可以通过 [317, 389, 160, 50, 76, 61, 23] 等标准文献继续学习。

单调算子理论中的结果往往在无穷维 Banach 或 Hilbert 空间中建立，那里会出现一系列新的有趣挑战。这里我们把注意力限制在有限维欧几里得空间。

== 次微分的极大性

若 $gra overline(bb(A)) supset.eq gra bb(A)$，则称 $overline(bb(A)) : RR^n arrow.r.double RR^n$ 是 $bb(A) : RR^n arrow.r.double RR^n$ 的扩张。若包含 $gra overline(bb(A)) supset.neq gra bb(A)$ 为真包含，则称 $overline(bb(A))$ 是 $bb(A)$ 的真扩张。

回忆若单调算子没有真单调扩张，则称它是极大单调的。如我们在 §2 中讨论过的，并且马上要证明的：若 $bb(A) : RR^n arrow.r.double RR^n$ 极大单调，则 $dom bb(J)_(bb(A)) = RR^n$，这蕴涵使用 $bb(J)_(bb(A))$ 的不动点迭代是良定义的。

#theorem[
  若 $f : RR^n -> RR union {infinity}$ 是 CCP 函数，则 $partial f$ 极大单调。
]

#proof[
  我们知道 $partial f$ 单调。反设存在 $(tilde(x), tilde(g)) in.not partial f$ 使得 ${(tilde(x), tilde(g))} union partial f$ 单调。定义 $(x, g) in partial f$ 为

  #align(center, math.equation(block: true, numbering: none, $x = argmin_z (f(z) + 1/2 norm(z - (tilde(x) + tilde(g)))^2) = Prox_f (tilde(x) + tilde(g)), quad 0 = x - tilde(x) + g - tilde(g).$))

  由 $x$ 的 argmin 的最优性条件 $0 in x - tilde(x) + partial f(x) - tilde(g)$ 得 $g in partial f(x)$。由于我们假设 $(tilde(x), tilde(g)) in.not partial f$，或者 $x != tilde(x)$，或者 $g != tilde(g)$（或两者皆有）。利用 $x - tilde(x) = -g + tilde(g)$，有

  #align(center, math.equation(block: true, numbering: none, $⟨g - tilde(g), x - tilde(x)⟩ = -norm(x - tilde(x))_2^2 = -norm(g - tilde(g))_2^2 < 0,$))

  这与 ${(tilde(x), tilde(g))} union partial f$ 单调的假设矛盾。
]

证明的关键思想是：给定 $v in RR^n$，

#align(center, math.equation(block: true, numbering: none, $v |-> (underbrace(Prox_f (v), =x), underbrace(v - Prox_f (v), =g)) in partial f$))

给出了满足 $(x, g) in partial f$ 的唯一分解 $v = x + g$。

== Fitzpatrick 函数

对 $bb(A) : RR^n arrow.r.double RR^n$，定义 Fitzpatrick 函数 $F_(bb(A)) : RR^n times RR^n -> RR union {infinity}$ 为

#align(center, math.equation(block: true, numbering: none, $F_(bb(A)) (x, u) = ⟨x, u⟩ - inf_((y, v) in bb(A)) ⟨x - y, u - v⟩ = sup_((y, v) in bb(A)) {⟨y, u⟩ + ⟨x, v⟩ - ⟨y, v⟩},$))

当 $bb(A)$ 极大单调时它很有用。用 sup 的等价定义来自展开 inf 中的内积。

#lemma[
  假设 $bb(A) : RR^n arrow.r.double RR^n$ 极大单调。则：
  - $F_(bb(A))$ 是 CCP 函数；
  - 对一切 $x, u in RR^n$，$F_(bb(A))(x, u) >= ⟨x, u⟩$；
  - $F_(bb(A))(x, u) = ⟨x, u⟩$ 当且仅当 $(x, u) in bb(A)$。
]

我们说 $F_(bb(A))$ 是 $bb(A)$ 的代表函数，因为 $F_(bb(A))$ 是 $⟨x, u⟩$ 从 $gra bb(A)$ 到 $RR^n times RR^n$ 的凸扩张，并且进一步满足 $F_(bb(A))(x, u) >= ⟨x, u⟩$。Fitzpatrick 函数是单调算子理论文献中使用的若干代表函数之一。

单调算子理论中一个常见技巧是分析代表函数以得出关于原算子的结论。具体到我们的情形，分析 CCP 函数 $F_(bb(A))$ 比直接分析 $bb(A)$ 更容易，因为我们可以依赖凸分析的结果。

#proof[
  若 $(x, u) in bb(A)$，则由单调性，对一切 $(y, v) in bb(A)$ 有 $⟨x - y, u - v⟩ >= 0$，且下确界 $inf_((y, v) in bb(A)) ⟨x - y, u - v⟩ = 0$ 在 $(x, u)$ 处达到。所以 $F_(bb(A))(x, u) = ⟨x, u⟩$。

  假设 $(x, u) in.not bb(A)$。则由极大性，存在 $(y, v) in bb(A)$ 使得 $⟨x - y, u - v⟩ < 0$。因此 $inf_((y, v) in bb(A)) ⟨x - y, u - v⟩ < 0$，且 $F_(bb(A))(x, u) > ⟨x, u⟩$。

  定义 $f_(y,v)(x, u) = ⟨y, u⟩ + ⟨x, v⟩ - ⟨y, v⟩$，它对所有 $(y, v) in bb(A)$ 是闭凸函数。则 $epi F_(bb(A)) = inter.big_((y, v) in bb(A)) epi f_(y,v)$ 是闭凸集，因为它是闭凸集的交。

  由于对任意 $(y, v) in bb(A)$ 有 $F_(bb(A))(x, u) >= f_(y,v)(x, u) > -infinity$，我们总有 $F_(bb(A)) > -infinity$。另一方面，对任意 $(x, u) in bb(A)$ 有 $F_(bb(A))(x, u) = ⟨x, u⟩ < infinity$。所以 $F_(bb(A))$ 是真的。
]

定理 8（Minty 满射性定理）是算子分裂方法的基础，因为它确保使用预解式的方法是良定义的。若 $ran(bb(I) + bb(A)) = RR^n$，即对任意 $u in RR^n$ 存在 $x in RR^n$ 使得 $u in (bb(I) + bb(A))x$，则称算子 $bb(I) + bb(A)$ 是满射的。若 $bb(I) + bb(A)$ 满射，则 $dom bb(J)_(bb(A)) = RR^n$。

#theorem(title: [Minty 满射性定理])[
  若 $bb(A) : RR^n arrow.r.double RR^n$ 极大单调，则 $ran(bb(I) + bb(A)) = RR^n$。
]

#proof[
  我们要证明对任意 $u in RR^n$ 与极大单调的 $bb(A)$，$u in ran(bb(I) + bb(A))$。为此先对任意极大单调的 $bb(A)$ 建立 $0 in ran(bb(I) + bb(A))$。然后极大单调算子 $bb(B)(x) = bb(A)(x) - u$ 满足 $0 in ran(bb(I) + bb(B))$，这蕴涵对任意 $u in RR^d$ 有 $u in ran(bb(I) + bb(A))$。

  现在通过证明 $0 in ran(bb(I) + bb(A))$ 来完成证明。定义 $(y, v) in RR^n times RR^n$ 为

  #align(center, math.equation(block: true, numbering: none, $(y, v) = argmin_((x, u) in RR^n times RR^n) (F_(bb(A))(x, u) + 1/2 norm(x)^2 + 1/2 norm(u)^2) = Prox_(F_(bb(A)))(0, 0).$))

  这蕴涵 $vec(-y, -v) in partial F_(bb(A))(y, v)$。

  由于 $F_(bb(A))$ 凸，次梯度不等式告诉我们

  #align(center, math.equation(block: true, numbering: none, $⟨vec(-y, -v), vec(x, u) - vec(y, v)⟩ <= F_(bb(A))(x, u) - F_(bb(A))(y, v) quad forall (x, u) in RR^n times RR^n.$))

  由引理 3，对一切 $(x, u) in bb(A)$ 有 $F_(bb(A))(x, u) - F_(bb(A))(y, v) <= ⟨x, u⟩ - ⟨y, v⟩$。把两个不等式结合并整理，得

  $ norm(y + v)^2 <= ⟨x + v, u + y⟩ quad forall (x, u) in bb(A). $ <eq-minty-core>

  由于 $0 <= norm(y + v)^2$ 且 $bb(A)$ 极大单调，这蕴涵 $(-v, -y) in bb(A)$。在 (10.1) 中令 $(x, u) = (-v, -y)$，得 $v = -y$。于是 $(y, -y) in bb(A)$，且 $0 in (bb(A) + bb(I))(y)$。
]

定理 8 的逆命题也成立。因此我们可以证明：若 $dom bb(J)_(bb(A)) = RR^n$，则单调算子 $bb(A) : RR^n arrow.r.double RR^n$ 是极大的。

#theorem[
  若 $bb(A) : RR^n arrow.r.double RR^n$ 单调，且对某个对称正定矩阵 $J in RR^(n times n)$ 有 $ran(J + bb(A)) = RR^n$，则 $bb(A)$ 极大单调。
]

#proof[
  首先考虑 $J = bb(I)$ 的情形。假设 ${(x, u)} union bb(A)$ 单调，即对一切 $(z, w) in bb(A)$ 有 $0 <= ⟨x - z, u - w⟩$。为建立极大性，只需证明 $(x, u) in bb(A)$。由于 $ran(bb(I) + bb(A)) = RR^n$，存在 $y$ 使得 $x + u in (bb(I) + bb(A))y$。令 $v = x + u - y in bb(A)y$。则

  #align(center, math.equation(block: true, numbering: none, $0 <= ⟨x - y, u - v⟩ = -norm(x - y)^2 = -norm(u - v)^2.$))

  所以 $x = y$ 且 $u = v$，这蕴涵 $(x, u) in bb(A)$。

  当 $J != bb(I)$ 时，$J^(-1\/2) bb(A) J^(-1\/2)$ 单调，且因为 $J + bb(A)$ 满射，$ran(bb(I) + J^(-1\/2) bb(A) J^(-1\/2)) = RR^n$。这蕴涵 $J^(-1\/2) bb(A) J^(-1\/2)$ 极大，从而 $bb(A)$ 也极大。
]

#theorem[
  设 $bb(A) : RR^n arrow.r.double RR^n$ 极大单调，$f : RR^n -> RR union {infinity}$ 是 CCP 函数。若 $0 in op("int")(dom bb(A) - dom f)$，则 $bb(A) + partial f$ 极大单调。
]

定理 10 很有用，因为定理 11 与 12 容易从中推出。定理 10 的证明与定理 8 的证明类似，但稍复杂。见习题 10.9。

#theorem[
  设 $bb(A) : RR^n arrow.r.double RR^n$ 与 $bb(B) : RR^n arrow.r.double RR^n$ 极大单调。若 $dom bb(A) inter op("int") dom bb(B) != emptyset$，则 $bb(A) + bb(B)$ 极大单调。
]

#proof[
  定义 $C = {(x, x) | x in RR^n}$。则对任意 $x in RR^n$ 有 $NN_C (x, x) = {(v, -v) | v in RR^n}$。（记住 $NN_C$ 是法锥算子，且 $NN_C = partial delta_C$，其中 $delta_C$ 是指示函数。）

  考虑算子 $bb(F) : RR^d times RR^d arrow.r.double RR^d times RR^d$，定义为

  #align(center, math.equation(block: true, numbering: none, $bb(F)(x, y) = vec(x, y) + underbrace(vec(bb(A)(x), bb(B)(y)), = bb(E)(x,y)) + NN_C (x, y).$))

  任取 $x_0 in dom A inter op("int") dom B$。则存在 $epsilon > 0$，使得对任意满足 $norm(delta_1) < epsilon$ 与 $norm(delta_2) < epsilon$ 的 $delta_1, delta_2 in RR^n$，有 $x_0 + delta_1 - delta_2 in dom B$。于是对任意 $norm(delta_1) < epsilon$、$norm(delta_2) < epsilon$ 与 $y in RR^n$，有 $(x_0 - y, x_0 + delta_1 - delta_2 - y) in dom bb(E) - dom NN_C$。令 $y = x_0 - delta_2$，得对任意 $norm(delta_1) < epsilon$、$norm(delta_2) < epsilon$ 有 $(delta_2, delta_1) in dom bb(E) - dom NN_C$。所以 $0 in op("int")(dom bb(E) - dom NN_C)$，且定理 10 与定理 8 告诉我们 $ran(bb(F)) = RR^n times RR^n$。

  对任意 $u in RR^n$，存在 $x in RR^n$ 使得

  #align(center, math.equation(block: true, numbering: none, $vec(u, 0) in vec((bb(A) + bb(I))x, (bb(B) + bb(I))x) + vec(v, -v), quad vec(v, -v) in NN_C (x).$))

  左乘矩阵 $mat(bb(I), bb(I))$ 得 $u in (bb(A) + bb(B) + 2 bb(I))x$。所以 $ran(bb(A) + bb(B) + 2 bb(I)) = RR^n$，由定理 9，$bb(A) + bb(B)$ 极大。
]

#theorem[
  设 $bb(A) : RR^n arrow.r.double RR^n$ 极大单调，$M in RR^(n times m)$。若 $op("int") dom bb(A) inter R(M) != emptyset$，则 $M^top bb(A) M : RR^m arrow.r.double RR^m$ 极大单调。
]

证明与定理 11 的证明类似。见习题 10.8。

== 极大性与扩张定理

设 $P$ 是算子的某种性质，如单调性、$theta$-平均性或 $L$-Lipschitz 连续性。若不存在具有性质 $P$ 的真扩张 $overline(bb(A))$，则称算子 $bb(A) : RR^n arrow.r.double RR^n$ 是“极大 $P$”的。需要说明，若 $bb(A)$ 已经是极大 $P$ 的，则它的极大 $P$“扩张”$overline(bb(A))$ 不是真扩张，即 $overline(bb(A)) = bb(A)$。本节刻画若干算子类的极大扩张。

给定算子能否在保持某些性质的同时被扩张，是分析中的经典问题。经典扩张结果的例子包括 Hahn–Banach 定理（子空间 $V subset.eq RR^n$ 上的线性算子可以扩张到整个 $RR^n$ 且保持范数）以及 Kirszbraun–Valentine 定理（子集 $S subset.eq RR^n$ 上的 $L$-Lipschitz 算子可以扩张为整个 $RR^n$ 上的 $L$-Lipschitz 算子）。

#theorem[
  单调算子有极大单调扩张。
]

#proof[
  设 $bb(A) : RR^n arrow.r.double RR^n$ 单调，令

  #align(center, math.equation(block: true, numbering: none, $cal(P) = {bb(B) : RR^n arrow.r.double RR^n | bb(B) "单调且" gra bb(A) subset.eq gra bb(B)},$))

  它非空。我们在 $cal(P)$ 上赋予偏序：对一切 $bb(B)_1, bb(B)_2 in cal(P)$，$bb(B)_1 prec.eq bb(B)_2$ 当且仅当 $gra bb(B)_1 subset.eq gra bb(B)_2$。$cal(P)$ 中的每个链 $cal(C)$ 都有上界 $overline(bb(B)) in cal(P)$，由 $gra overline(bb(B)) = union.big_(bb(B) in cal(C)) gra bb(B)$ 给出。

  由 Zorn 引理，$cal(P)$ 中存在极大元 $overline(bb(A))$。由 $cal(P)$ 的定义，该元扩张 $bb(A)$，且由于它在 $cal(P)$ 中极大，不能被真扩张。
]

#theorem[
  对 $mu > 0$，$mu$-强单调算子有极大 $mu$-强单调扩张。此外，若 $bb(A) : RR^n arrow.r.double RR^n$ 是 $mu$-强单调的，则 $bb(A)$ 是极大 $mu$-强单调的当且仅当 $ran(bb(A)) = RR^n$。
]

#proof[
  由于 $bb(A)$ 的 $mu$-强单调性定义为对一切 $x, y in RR^n$ 有 $⟨bb(A)x - bb(A)y, x - y⟩ >= mu norm(x - y)^2$，故 $bb(A)$ 是 $mu$-强单调的当且仅当 $bb(B) = bb(A) - mu bb(I)$ 是单调的。

  扩张 $bb(A)$ 与扩张 $bb(B)$ 在如下意义下等价：若 $overline(bb(A))$ 是 $bb(A)$ 的 $mu$-强单调扩张，则 $overline(bb(A)) - mu bb(I)$ 是 $bb(B)$ 的单调扩张；若 $overline(bb(B))$ 是 $bb(B)$ 的单调扩张，则 $overline(bb(B)) + mu bb(I)$ 是 $bb(A)$ 的 $mu$-强单调扩张。由定理 13，$bb(B)$ 有极大单调扩张 $overline(bb(B))$，$bb(A)$ 有极大 $mu$-强单调扩张 $overline(bb(B)) + mu bb(I)$。

  此外，$bb(A)$ 是极大 $mu$-强单调的当且仅当 $bb(B)$ 是极大单调的。由定理 8 与 9，$bb(B)$ 极大单调当且仅当 $ran(bb(A)) = ran(bb(B) + mu bb(I)) = RR^n$。最后，串联这些等价关系即得第二个结论。
]

#theorem[
  对 $beta > 0$，$beta$-余强制算子有极大 $beta$-余强制扩张。此外，若 $bb(A) : RR^n arrow.r.double RR^n$ 是 $beta$-余强制的，则 $bb(A)$ 是极大 $beta$-余强制的当且仅当 $dom bb(A) = RR^n$。
]

#proof[
  注意 $bb(A)$ 是 $beta$-余强制的当且仅当 $bb(A)^(-1)$ 是 $beta$-强单调的。

  扩张 $bb(A)$ 与扩张 $bb(A)^(-1)$ 在如下意义下等价：若 $overline(bb(A))$ 是 $bb(A)$ 的 $beta$-余强制扩张，则 $overline(bb(A))^(-1)$ 是 $bb(A)^(-1)$ 的 $beta$-强单调扩张；若 $overline(bb(A)^(-1))$ 是 $bb(A)^(-1)$ 的 $beta$-强单调扩张，则 $(overline(bb(A)^(-1)))^(-1)$ 是 $bb(A)$ 的 $beta$-余强制扩张。由定理 14，$bb(A)^(-1)$ 有极大 $beta$-强单调扩张 $overline(bb(A)^(-1))$，$bb(A)$ 有极大 $beta$-余强制扩张 $(overline(bb(A)^(-1)))^(-1)$。

  此外，$bb(A)$ 是极大 $beta$-余强制的当且仅当 $bb(A)^(-1)$ 是极大 $beta$-强单调的。由定理 14，$bb(A)^(-1)$ 极大 $beta$-强单调当且仅当 $ran(bb(A)^(-1)) = RR^n$，这成立当且仅当 $dom(bb(A)) = RR^n$。最后，串联这些等价关系即得第二个结论。
]

记住 $beta$-余强制算子必须是单值的。由定理 15，$[bb(A) : RR^n arrow.r.double RR^n "是极大" beta "-余强制的"]$ 等价于 $[bb(A) : RR^n -> RR^n "是" beta "-余强制的"]$，因为 $bb(A) : RR^n -> RR^n$ 蕴涵 $dom bb(A) = RR^n$。为简洁起见，我们通常避免前一种表述。

#theorem[
  对 $L > 0$，$L$-Lipschitz 算子有极大 $L$-Lipschitz 扩张。此外，若 $bb(A) : RR^n arrow.r.double RR^n$ 是 $L$-Lipschitz 的，则 $bb(A)$ 是极大 $L$-Lipschitz 的当且仅当 $dom bb(A) = RR^n$。
]

这一结果称为 Kirszbraun–Valentine 定理。我们把证明留到习题 10.10。

#unnumhead[文献注记]

Minty 对满射性定理的原始证明 [275] 依赖 Kirszbraun–Valentine 定理 [220, 439, 440] 而非 Fitzpatrick 函数。我们改用 Fitzpatrick 函数证明 Minty 满射性定理，并在习题 10.10 中把 Kirszbraun–Valentine 定理作为推论得到。

Rockafellar 最先证明了在正则性条件下两个极大单调算子之和极大，但其证明相当复杂 [360]。习题 10.9 中概述的证明归功于 Simons、Zălinescu 与 Borwein [418, 486, 419, 58]。定理 12 所述正则性条件下 $M^top bb(A) M$ 的极大性最早由 Robinson 建立 [353]。

用凸函数表示极大单调算子的思想最早由 Krauss 探索 [223]。Fitzpatrick 很快给出了一种不同的构造，我们现在称之为 Fitzpatrick 函数 [158]。然而 Fitzpatrick 构造的用处很久以后才由 Penot、Simons 与 Zălinescu 发现 [315, 316, 418, 486, 419]。

单调算子理论中有大量工作研究超越 Hahn–Banach 定理或 Kirszbraun–Valentine 定理的扩张定理。§10.3 的具体扩张定理由 Ryu、Taylor、Bergeling 与 Giselsson 给出 [374]，但其核心思想已存在于 Bauschke 与 Wang [77] 以及 Minty [275] 的先前工作中。

人们也许想知道对 CCP 函数 $f$，$F_(partial f)$ 是否有简单形式。Bauschke、McLaren 与 Sendov 刻画了若干特殊情形下的 $F_(partial f)$，包括

#align(center, math.equation(block: true, numbering: none, $F_(partial norm(dot)) (x, u) = cases(norm(x) &"若" norm(u) <= 1, infinity &"否则",)$))

#align(center, math.equation(block: true, numbering: none, $F_(partial (1\/2) norm(dot)^2)(x, u) = 1/4 norm(x + u)^2; quad F_(partial delta_C)(x, u) = delta_C (x) + delta_C^*(u),$))

其中 $C$ 是非空闭凸集；但一般地 $F_(partial f)$ 似乎是一个复杂的对象 [55]。

#fig("10.1", [Hahn–Banach 夹逼定理的示意。], fig-hahn-banach())

#unnumhead[习题]

#exer("10.1")[极大性的基本练习。设 $bb(A) : RR^n arrow.r.double RR^n$ 极大单调。证明：
  (a) $bb(A)^(-1)$ 极大单调；
  (b) 当 $M in RR^(n times n)$ 可逆时，$M^top bb(A) M$ 极大单调；
  (c) $[⟨u - v, x - y⟩ >= 0 "对一切" (x, u) in bb(A)]$ 当且仅当 $[(y, v) in bb(A)]$；
  (d) 对一切 $y in RR^n$ 有 $inf_((x, u) in bb(A)) ⟨u, x - y⟩ <= 0$，且 $inf_((x, u) in bb(A)) ⟨u, x - y⟩ = 0$ 当且仅当 $y in Zer bb(A)$。
  *注记。* 我们已经知道当 $R(M) inter op("int") dom bb(T) != emptyset$ 时 $M^top bb(T) M$ 极大，这立即蕴涵 (b)。然而请给出不依赖这一结果的 (b) 的直接证明。本题不需要本章的任何新工具。]

#exer("10.2")[非扩张性与单调性。证明若 $bb(T)$ 极大非扩张（即按定理 16，非扩张且 $dom bb(T) = RR^n$），则 $bb(A) = (1\/2 bb(T) + 1\/2 bb(I))^(-1) - bb(I)$ 极大单调。
  *注记。* 反之，若 $bb(A)$ 是极大单调算子，则 $2 bb(J)_(bb(A)) - bb(I)$ 极大非扩张。因此，变换 $bb(A) |-> 2 bb(J)_(bb(A)) - bb(I)$ 及其逆 $bb(T) |-> (1\/2 bb(T) + 1\/2 bb(I))^(-1) - bb(I)$ 给出了极大单调算子与极大非扩张算子之间的一一对应。]

#exer("10.3")[极大单调算子的闭图像定理。设 $bb(A) : RR^n arrow.r.double RR^n$ 极大单调。证明 $bb(A)$ 是上半连续的：即若 $x^k -> x^infinity$、$u^k -> u^infinity$ 且 $u^k in bb(A)x^k$，则 $u^infinity in bb(A)x^infinity$。（$bb(A)$ 的上半连续性等价于 $gra bb(A) subset RR^n times RR^n$ 是闭集。）
  *提示。* 利用 $F_(bb(A))(x^infinity, u^infinity) <= lim inf_(k -> infinity) F_(bb(A))(x^k, u^k)$ 与引理 3，一行即可完成证明。]

#exer("10.4")[无严格凸性的乘子法原问题解收敛性。在所述条件下考虑乘子法。证明 $x^0, x^1, dots$ 的任何聚点都是原问题解。
  *提示。* 使用习题 10.3，并注意习题 2.18。
  *注记。* 所述条件为：$f$ 是 CCP 函数，$R(A^top) inter ri dom f^* != emptyset$，对偶解存在，$alpha > 0$，且 $L_alpha (x, u) = f(x) + ⟨u, A x - b⟩ + alpha/2 norm(A x - b)^2$。]

#exer("10.5")[通过满射性证明极大性。考虑 $L(x, nu) = f(x) + ⟨nu, A x - b⟩$，它是 (1.5) 的 Lagrangian。假设 $f$ 是 CCP 函数。利用定理 9 证明 $partial L$ 极大。
  *提示。* 使用 (2.7)。]

#exer("10.6")[部分逆。给定算子 $bb(A) : RR^(m+n) arrow.r.double RR^(m+n)$，$bb(A)$ 的部分逆是算子 $bb(A)_(1,-1) : RR^(m+n) arrow.r.double RR^(m+n)$，定义为

  #align(center, math.equation(block: true, numbering: none, $gra bb(A)_(1,-1) = {((x, v), (u, y)) | (u, v) in A(x, y)}.$))

  注意当 $n = 0$ 时 $bb(A)_(1,-1) = A$，当 $m = 0$ 时 $bb(A)_(1,-1) = bb(A)^(-1)$。证明若 $bb(A)$ 极大单调，则 $bb(A)_(1,-1)$ 极大单调。]

#exer("10.7")[带部分逆的鞍次微分极大性。设 $L(x, nu)$ 是凸–凹鞍函数。则 $bb(F)(x, y) = sup_v {L(x, nu) + ⟨y, v⟩}$ 称为 $L$ 的部分共轭。证明若 $bb(F)$ 是 CCP 函数，则 $partial L$ 极大。
  *提示。* 证明 $partial L$ 是 $partial bb(F)$ 的部分逆。]

#exer("10.8")[证明定理 12。
  *提示。* 考虑 $C = {(x, M x) | x in RR^n}$ 与 $NN_C$。左乘 $mat(I, M^top)$。]

#exer("10.9")[证明定理 10。
  *提示。* Hahn–Banach 夹逼定理指出：若 $f$ 与 $g$ 凸、$f >= -g$，且 $0 in op("int")(dom f - dom g)$，则存在仿射函数使 $f(x) >= a(x) >= -g(x)$。示意见图 10.1。Fenchel–Young 不等式指出对任意 $x, u in RR^n$ 有 $⟨x, u⟩ <= f(x) + f^*(u)$，且取等号当且仅当 $(x, u) in partial f$。定义 $f_1 (x) = f(x) + 1\/2 norm(x)^2$。证明 $F_(bb(A))(x, u) >= ⟨x, u⟩ >= -f_1 (x) - f_1^*(-u)$。由 Hahn–Banach 夹逼定理，存在 $mu, nu in RR^d$ 使得对任意 $x, u, y, v in RR^n$ 有 $F_(bb(A))(x, u) + f_1 (y) + f_1^*(-v) >= ⟨nu, x - y⟩ + ⟨mu, u - v⟩$。这蕴涵对任意 $(x, u) in bb(A)$ 与任意 $y, v in RR^n$ 有

  #align(center, math.equation(block: true, numbering: none, $⟨x - mu, u - nu⟩ >= -⟨y, v⟩ - f_1 (y) - f_1^*(-v) + ⟨y - mu, v - nu⟩.$)) <eq-hb-core>

  取 $(y, v)$ 使 $v = nu$ 且 $-nu in partial f_1 (y)$（由定理 7 与 8 是可能的），表明对一切 $(x, u) in bb(A)$ 有 $⟨x - mu, u - nu⟩ >= 0$。这告诉我们 $(mu, nu) in bb(A)$，从而 $(mu, -nu) in partial f_1$。把 $x = mu$、$u = nu$ 代入 (10.2) 得对任意 $y, v in RR^n$ 有 $0 >= ⟨y, -nu⟩ - f_1 (y) + ⟨mu, -v⟩ - f_1^*(-v) + ⟨mu, nu⟩$。关于 $y$ 与 $v$ 取极大得 $0 >= f_1^*(-nu) + f_1 (mu) + ⟨mu, nu⟩$。这蕴涵 $(mu, -nu) in partial f_1$，从而 $0 in (bb(I) + bb(A) + partial f)(mu)$。]

#exer("10.10")[极大 Lipschitz 算子。证明定理 16。
  *提示。* 利用事实：$bb(A)$ 单调当且仅当 $2 bb(J)_(bb(A)) - I$ 非扩张。]
