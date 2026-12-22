#import "../template.typ": *

#chapter-head("8", "单纯集范畴上的模型结构", "Model Structures on the Category of Simplicial Sets")

本章把上一章的 Quillen 模型范畴形式应用于单纯集范畴。Quillen 早已证明单纯集范畴有模型结构，其纤维对象是 Kan 复形、纤维化是 Kan 纤维化（称 Kan–Quillen 模型结构）；弱等价由几何实现诱导同伦群同构的映射定义。这与 7.3 节拓扑空间的弱等价一致，且几何实现与奇异复形给出的伴随对实际上诱导相应同伦范畴的等价：在这个意义上单纯集与拓扑空间是同一同伦理论的模型。另一方面，这一对应为单纯集理论提供拓扑直观，同时表明单纯集构成研究空间同伦理论的完整组合框架。

单纯集范畴还有晚得多发现的模型结构，其纤维对象恰是 ∞-范畴（Joyal 模型结构或范畴模型结构）；它与前述模型结构有相同上纤维化，但弱等价类更小。本书采取时代错置的方法，先发展范畴模型结构以刻画 ∞-范畴的同伦理论，再以同样方式构造 Quillen 模型结构并强调二者关系。方法统一且内在于单纯集范畴，无需与拓扑空间的关系；除第 5 章外自包含，并可推广到树状集（下一章）。

8.1、8.2 节构造这两个模型结构；8.3 节一般讨论模型范畴间的伴随函子，之后建立 Kan–Quillen 模型结构与 7.3 节拓扑空间模型结构的等价（用到极小纤维化及 Quillen 证明的 Kan 纤维化几何实现是 Serre 纤维化）。8.7 节回到范畴模型结构，用第 5 章结果给出 Joyal 弱等价的等价刻画（特别是本质满且全忠实函子）；8.8 节描述切片范畴 $"sSets"\/V$ 上的协变模型结构（为 $V$-指标单纯集图表同伦理论的模型，见 14.8 节）。

#sec("8.1　单纯集上的范畴模型结构")

本节证明单纯集范畴有模型结构，其上纤维化为单态射、纤维对象恰为内 Kan 复形（即 ∞-范畴）；由命题 7.34 这唯一决定模型结构。称范畴模型结构或 Joyal 模型结构。存在性证明依赖第 5 章内 Kan 复形与内同伦可缩映射性质；用小对象论证把任意态射分解为单态射后接关于单态射有右提升性质的映射，并把映射分解为平凡上纤维化后接该模型结构意义的纤维化；关键是找生成平凡上纤维化集使其饱和化恰为所有平凡上纤维化类。

先定义弱等价：用 $tau : "sSets" -> "Cat"$（神经的左伴随，2.4 节）。

#defn("8.1", [
单纯集间映射 $A -> B$ 称为范畴弱等价，如果对任意 ∞-范畴 $X$，诱导映射 $tau(X^B) -> tau(X^A)$ 是范畴等价。
])

由 5.38 节，若 $X$ 是 ∞-范畴，则 $X^B, X^A$ 也是，故引理 5.6 中对 ∞-范畴 $tau$ 的描述适用。

#thm("8.2", [
单纯集范畴有模型结构，其上纤维化恰为单态射，弱等价为范畴弱等价，纤维对象恰为 ∞-范畴。
])

此模型结构的纤维化（关于所有平凡上纤维化具有右提升性质的映射）称范畴纤维化。

#rem("8.3", [
此模型结构每个对象上纤维性，故左恰当（注记 7.42）。对上纤维化（单态射）$A -> B$，函子 $tau X^B -> tau X^A$ 是范畴间等纤维化（定理 5.55、推论 5.54），故 $A -> B$ 是平凡上纤维化当且仅当对每个 ∞-范畴 $X$，$tau X^B -> tau X^A$ 是 7.1 节末例 (a) 模型结构中范畴间平凡纤维化。一般纤维化不易更显式描述，但纤维对象间纤维化后面命题 8.16 有更多说明。
])

证定理 8.2。

#lemma("8.4", [
(a) 若 $X -> Y$ 是 ∞-范畴间 $J$-同伦等价，则 $tau X -> tau Y$ 是范畴等价。
(b) 特别地，若 $X -> Y$ 是 ∞-范畴间关于所有单态射具有右提升性质的映射，则 $tau X -> tau Y$ 是范畴等价。
])

#pf([
(a) $tau J$ 是两对象间有同构的广群；$tau$ 保持乘积，故对 ∞-范畴间 $J$-同伦映射应用 $tau$ 得自然同构函子。(b) 若 $f : X -> Y$ 关于所有单态射具有右提升性质，则在两个方形 $X -> J times Y union_(partial J times X) ...$ 中逐次提升，得 $J$-同伦等价。
])

#lemma("8.5", [
单纯集间任何 $J$-同伦等价是范畴等价。
])

#pf([
设 $f : A ⇄ B : g$，$h : J times A -> A$ 是 $g f$ 与 $"id"_A$ 间的 $J$-同伦，$k : J times B -> B$ 是 $f g$ 与 $"id"_B$ 间的 $J$-同伦。则对任意单纯集 $X$，诱导 $g^* : X^A ⇄ X^B : f^*$ 也 $J$-同伦：$f^* g^*$ 与恒等的同伦 $h^* : J times X^A -> X^A$ 是复合 $J times X^A times A ≃ X^A times (J times A) ->^(id times h) X^A times A ->^"ev" X$ 的伴随；$k^*$ 类似。由引理 8.4(a) 得结论。
])

#cor("8.6", [
关于单态射具有右提升性质的单纯集映射是范畴等价。
])

#pf([
如引理 8.4(b)，这样的映射特别 $J$-同伦等价。
])

#lemma("8.7", [
单纯集间任何内同伦可缩映射是平凡上纤维化。
])

#pf([
若 $A -> B$ 内同伦可缩且 $X$ 是 ∞-范畴，则由推论 5.39(ii)，$X^B -> X^A$ 关于所有单态射具有右提升性质，故由引理 8.4 得结论。
])

#cor("8.8", [
对单纯集 $X$，映射 $X -> Delta[0]$ 是范畴纤维化当且仅当 $X$ 是 ∞-范畴。
])

#pf([
若该映射关于平凡上纤维化具有右提升性质，则由引理 8.7 $X$ 是 ∞-范畴。反之，若 $X$ 是 ∞-范畴且 $A -> B$ 是平凡上纤维化，则 $tau X^B -> tau X^A$ 是范畴间平凡纤维化，特别对象上满，故任意 $A -> X$ 可延拓到 $B$。
])

#lemma("8.9", [
∞-范畴间单态射 $A -> B$ 是平凡上纤维化当且仅当它是强 $J$-形变收缩。
])

#pf([
强 $J$-形变收缩是范畴等价由引理 8.5。反之设 $i : A -> B$ 是 ∞-范畴间平凡上纤维化。则 $i_A^* : tau A^B -> tau A^A$ 是范畴间平凡纤维化（注记 8.3），故对象上满，得 $r : B -> A$ 使 $r i = "id"_A$。又 $i_B^* : tau B^B -> tau B^A$ 是范畴间平凡纤维化，且 $i_B^*("id"_B) = i_B^*(i r)$，故 $"id"_B$ 与 $i r$ 是 $tau(B^B)$ 中同构对象，同构位于 $i_B^*$ 在 $i$ 上的纤维中。于是存在 $h : J -> B^B$ 使 $h_0 = "id"_B$、$h_1 = i r$，且 $i_B^* ∘ h : J -> B^A$ 相对于 $J$ 端点 $J$-同伦于常值 $i$（推论 5.57）。记此同伦 $H : J times J -> B^A$，$H(0,-) = i_B^* ∘ h$，$H(1,-) = H(-,1) = H(-,0) = "const"_i$。修改 $h$：在图表 $V -> k(B^B)$、$V -> J times J$、$k(B^B) -> k(B^A)$、$J times J -> k(B^A)$（$G, i_B^*, H$）中取提升 $L$，其中 $V = (J times partial J) union ({0} times J)$，$G(0,-) = h$、$G(-,0) = "id"_B$、$G(-,1) = i r$；提升存在因 $k(B^B) -> k(B^A)$ 由定理 5.55 是 Kan 纤维化且 $V -> J$ 同伦可缩。令 $l := L(1,-)$，它是从 $"id"_B$ 到 $i r$ 且 $i_B^*(l) = H(1,-) = "const"_i$ 的同伦，即相对于 A 的同伦。
])

小对象论证把任意单纯集 A 函子化替换为 ∞-范畴 $b A$：定义 $A'$ 为推出 $⨿ Lambda_k[n] -> A$、$⨿ Lambda_k[n] -> ⨿ Delta[n]$、$A -> A'$、$⨿ Delta[n] -> A'$（余积遍历所有 $0 < k < n$ 与所有 $Lambda_k[n] -> A$），再构造 $A_0 = A$、$A_(n+1) = (A_n)'$，令 $b A = lim_(arrow.r) A_n$。显然：

#lemma("8.10", [
(a) $A -> b A$ 内同伦可缩，$b A$ 是 ∞-范畴；$b A$ 构造函子化且保持单态射。
(b) 若 A 可数，则 $b A$ 可数。
(c) 若 $B subset.eq b A$ 可数，则存在可数 $U subset.eq A$ 使 $B subset.eq b U subset.eq b A$。
])

#cor("8.11", [
单态射 $i : A -> B$ 是范畴等价当且仅当它适合图表 $A -> A'$、$A -> B$、$A' -> B'$、$B -> B'$（$u, i, j, v$），其中 $u, v$ 是同伦可缩映射分别映入 ∞-范畴 $A', B'$，且 $j$ 是强 $J$-形变收缩。
])

#cor("8.12", [
平凡上纤维化类饱和（对推出、收缩与（可能超限）复合封闭）。
])

#pf([
若 $A -> B$ 是 $C -> D$ 的收缩，则 $tau X^B -> tau X^A$ 是 $tau X^D -> tau X^C$ 的收缩，故对收缩封闭。平凡上纤维化超限复合 $A_0 -> A_1 -> dots.c -> A_xi -> dots.c$ 有余极限 A 时，对任意 ∞-范畴 $X$ 得范畴间平凡纤维化塔 $tau X^(A_0) <- tau X^(A_1) <- dots.c <- tau X^(A_xi) <- dots.c$，极限为 $tau X^A$；每个投影 $tau X^A -> tau X^(A_xi)$ 仍是平凡纤维化（7.1 节末例 (a)），故每个 $A_xi -> A$ 是平凡上纤维化。最后考虑推出 $A -> C$、$A -> B$、$C -> D$、$B -> D$（$u$ 平凡上纤维化）。由推论 8.11 补成 diagram（$A -> b A$、$B -> b B$ 内同伦可缩，$b u : b A -> b B$ 是强 $J$-形变收缩，$C', D'$ 由顶、底面推出构造）；前面也是推出；$C' -> D'$ 是强形变收缩的推出从而是平凡上纤维化；$C -> C'$、$D -> D'$ 是内同伦可缩映射的推出从而也是平凡上纤维化；由 $"Cat"$ 中弱等价三选二得 $C -> D$ 平凡上纤维化。
])

#lemma("8.13", [
考虑强形变收缩：映射 $u : A -> B$、$r : B -> A$ 满足 $r u = "id"_A$，同伦 $h : J times B -> B$ 相对于 A 从 $u r$ 到 $"id"_B$。则对任意可数 $U subset.eq A$ 与 $V subset.eq B$，存在可数 $U' subset.eq A$、$V' subset.eq B$ 使 $U subset.eq U'$、$V subset.eq V'$、$U' = u^(-1)(V')$、$r(V') subset.eq U'$、$h(J times V') subset.eq V'$。特别 $U'$ 是 $V'$ 的强 $J$-形变收缩。
])

#pf([
构造可数单纯子集序列 $U = U_0 subset.eq U_1 subset.eq dots.c subset.eq A$、$V = V_0 subset.eq V_1 subset.eq dots.c subset.eq B$，使 $u(U_n) subset.eq V_(n+1)$、$r(V_n) subset.eq U_(n+1)$、$h(J times V_n) subset.eq V_(n+1)$：从 $U_0, V_0$ 开始，选可数 $V_1$ 含 $u(U_0)$ 与 $h(J times V_0)$，令 $U_1 = r(V_1)$，重复。令 $U' = union_n U_n$、$V' = union_n V_n$ 即可。
])

#lemma("8.14", [
设 $u : A -> B$ 是平凡上纤维化，$U subset.eq A$、$V subset.eq B$ 可数，则存在可数 $U' subset.eq A$、$V' subset.eq B$ 使 $U subset.eq U'$、$V subset.eq V'$、$U' = u^(-1)(V')$，且 $u$ 限制为平凡上纤维化 $U' -> V'$。
])

#pf([
把 $u : A -> B$ 置于推论 8.11 的图表（$A -> b A$、$B -> b B$、$u, b u, j, r$）。反复应用引理 8.10、8.13，构造可数子对象间映射序列 $U = U_0 subset.eq dots.c subset.eq A$、$V = V_0 subset.eq dots.c subset.eq B$ 及 $U_1 subset.eq dots.c subset.eq b A$、$V_1 subset.eq dots.c subset.eq b B$，使 $b A$ 与 $b B$ 间强形变收缩限制到 $U_n, V_n$ 间强形变收缩，且 $b U_n subset.eq U_n subset.eq b U_(n+1)$、$b V_n subset.eq V_n subset.eq b V_(n+1)$，并安排 $b u^(-1)(V_n) = U_n$、$b u^(-1)(V_n) = U_n$。令 $U' = union_n U_n$、$V' = union_n V_n$，则 $b U' = union_n b U_n = union_n U_n$，$b V' = union_n b V_n = union_n V_n$，故 $b U'$ 是 $b V'$ 强形变收缩；于是图表 $U' -> b U'$、$V' -> b V'$ 水平内同伦可缩、右边是强形变收缩一部分，特别 $U' -> V'$ 平凡上纤维化。
])

#cor("8.15", [
任何平凡上纤维化是可数单纯集间平凡上纤维化推出的超限复合。
])

#pf([
设 $A -> B$ 平凡上纤维化，把 A 与其像等同，可设 $A subset.eq B$ 为包含。设 $E$ 为 $B$ 中不属于 A 的非退化单形集，给 $E$ 良序。对序数归纳构造子对象序列 $A_0 subset.eq A_1 subset.eq dots.c subset.eq A_xi subset.eq dots.c subset.eq B$，使每个 $A_xi subset.eq B$ 平凡上纤维化、每个 $A_xi -> A_(xi+1)$ 是可数单纯集间平凡上纤维化的推出、$union A_xi = B$。$A_0 = A$；极限序数取并；若 $A_zeta = B$ 完成；否则取 $b in B$ 为 $E$ 中不属于 $A_zeta$ 的首元，$V_b subset.eq B$ 为 $b$ 生成的单纯子集，$U_b = A_zeta inter V_b$。由引理 8.14，存在更大仍可数 $U'_b subset.eq A_zeta$、$V'_b subset.eq B$ 使 $A_zeta -> B$ 限制为平凡上纤维化 $U'_b -> V'_b$，且 $V'_b inter A_zeta = U'_b$。定义 $A_(zeta+1)$ 为 $U'_b -> A_zeta$、$U'_b -> V'_b$、$A_zeta -> A_(zeta+1)$、$V'_b -> A_(zeta+1)$ 的推出；推出映射 $A_zeta -> A_(zeta+1)$ 仍是平凡上纤维化，且由 $V'_b inter A_zeta = U'_b$ 可把 $A_(zeta+1)$ 与 $A_zeta union V'_b subset.eq B$ 等同。
])

#pf([
（定理 8.2 的证明）(M1) 显然；(M2)、(M3) 由范畴中对应事实。小对象论证给出每个 $f : X -> Y$ 的两个分解：一为上纤维化 $u : X -> Z$ 后接关于所有上纤维化有右提升性质的 $p : Z -> Y$；一为平凡上纤维化 $v : X -> W$ 后接关于所有平凡上纤维化有右提升性质（即纤维化）的 $q : W -> Z$。小对象论证可用因为上纤维化构成边界包含集 ${partial Delta[n] -> Delta[n] | n >= 0}$ 的饱和化，平凡上纤维化由可数单纯集间平凡上纤维化集生成（推论 8.15）。因 $p : Z -> Y$ 由推论 8.6 是弱等价，得 (M5)。(M4)：方形中 $i$ 上纤维化、$f$ 纤维化；若 $i$ 也弱等价，由纤维化定义提升存在；若 $f$ 弱等价，用标准收缩论证：把 $f$ 分解为上纤维化 $u : X -> Z$ 后接关于上纤维化有右提升性质的 $p : Z -> Y$；$u$ 由 $f,p$ 弱等价；$p$ 关于 $i$ 有右提升性质；在两个方形 $A -> Z$、$A -> X$、$Z -> X$、$Z -> Y$ 与 $B -> Z$、$X -> B$、$Y -> Z$、$Y -> Y$ 中两次提升并复合得所需提升 $B -> X$（或注意右方形表明 $f$ 是 $p$ 的收缩）。
])

#prop("8.16", [
设 $f : X -> Y$ 是 ∞-范畴间内纤维化，则以下等价：(1) $f$ 是 Joyal 模型结构中纤维化；(2) $f$ 具有 $J$-路径提升（关于 ${0} -> J$ 具有右提升性质）；(3) 函子 $tau X -> tau Y$ 是等纤维化；(4) 对每个单纯集单态射 $A -> B$，$f$ 关于 $(J times A) union_({0} times B) J times B -> J times B$ 有右提升性质；(5) $f$ 关于任何强 $J$-形变收缩有右提升性质。
])

#cor("8.17", [
Joyal 模型结构的纤维对象恰为 ∞-范畴；∞-范畴间映射 $X -> Y$ 是纤维化当且仅当它是具有 $J$-路径提升的内纤维化。
])

#pf([
（命题 8.16 的证明）(2) 与 (3) 等价是推论 5.54 的一部分。证 (2) 推出 (4) 推出 (5) 推出 (1) 推出 (2)。(2) 推出 (4)：$f$ 关于 $(J times A) union ({0} times B) J times B -> J times B$ 有右提升性质当且仅当 $X^B -> Y^A times_(X^A) X^B$ 关于 ${0} -> J$ 有右提升性质，且只需最大 Kan 复形诱导映射 $k(X^B) -> k(Y^A) times_(k(X^A)) k(X^B)$ 有此性质（定理 5.56）。(4) 推出 (5)：设 $i : A -> B$ 是强 $J$-形变收缩一部分（收缩 $r : B -> A$、同伦 $h : J times B -> B$ 相对于 A 从 $i r$ 到 $"id"_B$）。给定方形 $A -> X$、$A -> B$、$X -> Y$、$B -> Y$（$i, alpha, f, beta$），尝试 $gamma = alpha r$，它可能不使与 $beta$ 的下三角交换；在图表 $(J times A) union ({0} times B) -> X$、$(J times A) union... -> J times B$、$X -> Y$、$J times B -> Y$（$alpha pi_2 union gamma, f, beta h$）中提升 $k$，以 $k_1$ 替换 $gamma$ 即可。(5) 推出 (1)：证 $f$ 关于任意平凡上纤维化 $u : A -> B$ 有右提升性质。由推论 8.11，$u$ 适合方形 $A -> b A$、$B -> b B$、$u, i, b u, j$，其中 $i, j$ 内同伦可缩、$b u$ 是 ∞-范畴间强形变收缩。给定后方方形，因 $X,Y$ 是 ∞-范畴且 $f$ 是内纤维化，可补成交换图表；由 (5) 右面有对角填充，与 $B -> b B$ 复合得后方所需提升。(1) 推出 (2)：${0} -> J$ 是平凡上纤维化（是 $J$-形变收缩），故 $f$ 关于其有右提升性质。
])

#sec("8.2　单纯集上的 Kan–Quillen 模型结构")

上一节建立上纤维化为单态射、纤维对象为 ∞-范畴的模型结构，定义弱等价为对每个 ∞-范畴 $X$ 使 $tau X^B -> tau X^A$ 为范畴等价的映射 $A -> B$。证明基于 $tau : "sSets" -> "Cat"$ 的良好性质以及每个单纯集以“大小受控”方式内同伦可缩映入 ∞-范畴。现同样构造上纤维化仍为单态射、但纤维对象为 Kan 复形的模型结构。

#defn("8.18", [
映射 $A -> B$ 称弱同伦等价，如果对每个 Kan 复形 $K$，诱导映射 $tau K^B -> tau K^A$ 是范畴等价。
])

注意 $K^B, K^A$ 仍是 Kan 复形（推论 5.38），故 $tau K^B, tau K^A$ 是广群（引理 5.48）。若 $A -> B$ 是单态射，则 $K^B -> K^A$ 是 Kan 纤维化且 $tau K^B -> tau K^A$ 是广群间纤维化（推论 5.39、引理 5.48）。故 $A -> B$ 是平凡上纤维化当且仅当对每个 Kan 复形 $K$，$tau K^B -> tau K^A$ 是广群间平凡纤维化。

#thm("8.19", [
单纯集范畴有模型结构，上纤维化为单态射、弱等价为上述弱同伦等价，其纤维化恰为 Kan 纤维化，特别纤维对象是 Kan 复形。
])

称 Kan–Quillen 模型结构。因每个 Kan 复形特别是 ∞-范畴，每个范畴等价也是弱同伦等价；故与 Joyal 模型结构相比，二者有相同上纤维化（从而相同平凡纤维化），但 Kan–Quillen 弱等价更多、纤维对象更少。此模型结构也左恰当（每对象上纤维性），且与范畴模型结构不同，它还是右恰当。

#cor("8.20", [
单纯集映射是 Kan–Quillen 模型结构中平凡上纤维化当且仅当它同伦可缩；特别角包含 $Lambda_k[n] -> Delta[n]$（$0 <= k <= n$）构成此模型结构的生成平凡上纤维化集。
])

#pf([
映射是平凡上纤维化当且仅当关于纤维化有左提升性质，得第一句；第二句由推论 5.21。
])

在 Kan 复形与 Kan 纤维化语境中，可把“区间” $J$ 替换为小得多的可表单纯集 $Delta[1]$：对任意单纯集 A，$i_0, i_1 : A -> Delta[1] times A$ 同伦可缩（特别平凡上纤维化），故投影 $Delta[1] times A -> A$ 由三选二是弱等价；于是 $A ⨿ A -> Delta[1] times A -> A$ 是弱柱体，足以定义同伦关系。故模仿上一节策略时用 $Delta[1]$ 代替 $J$。

#lemma("8.21", [
(a) 若 $X -> Y$ 是 Kan 复形间 $Delta[1]$-同伦等价，则 $tau X -> tau Y$ 是广群等价。
(b) 特别地，若 $X -> Y$ 是 Kan 复形间关于所有单态射有右提升性质的映射，则 $tau X -> tau Y$ 是广群等价。
])

#lemma("8.22", [任何 $Delta[1]$-同伦等价是弱同伦等价。])
#lemma("8.23", [任何同伦可缩映射是弱同伦等价。])
#lemma("8.24", [Kan 复形间单态射是平凡上纤维化当且仅当它是强 $Delta[1]$-形变收缩（也当且仅当它是强 $J$-形变收缩）。])

用上一节小对象论证，但现在关于所有角包含（不只内角），得到 $A |-> b A$ 满足：

#lemma("8.25", [
(a) $A -> b A$ 同伦可缩，$b A$ 是 Kan 复形；构造函子化且保持单态射。
(b) A 可数则 $b A$ 可数。
(c) 若 $B subset.eq b A$ 可数，则存在可数 $U subset.eq A$ 使 $B subset.eq b U subset.eq b A$。
])

#rem("8.26", [
Kan 的 $"Ex"^infinity$ 函子给出显式替换为 Kan 复形的方法（迭代 Ex，其为重心重分的右伴随）。
])

#cor("8.27", [
单态射 $i : A -> B$ 是弱同伦等价当且仅当它适合图表 $A -> X$、$A -> B$、$X -> Y$、$B -> Y$（$u, i, j, v$），其中 $u,v$ 同伦可缩映入 Kan 复形 $X,Y$，$j$ 是强 $Delta[1]$-形变收缩。
])

推论 8.12、引理 8.13、8.14 逐字移植，得：
#cor("8.28", [
任何平凡上纤维化（即同时为弱同伦等价的单态射）是可数单纯集间平凡上纤维化推出的超限复合。
])

定理 8.19 的证明（除纤维化最后陈述）如 8.1 节定理 8.2。

现证 Kan–Quillen 纤维化恰为 Kan 纤维化。对应命题 8.16：
#prop("8.29", [
设 $f : X -> Y$ 是 Kan 复形间内纤维化，则以下等价：(1) $f$ 是 Kan–Quillen 模型结构中纤维化；(2) $f$ 具有路径提升（关于 ${0} -> Delta[1]$ 具有右提升性质）；(3) $tau X -> tau Y$ 是等纤维化；(4) 对每个单纯集单态射 $A -> B$，$f$ 关于 $(Delta[1] times A) union_({0} times B) Delta[1] times B -> Delta[1] times B$ 有右提升性质；(5) $f$ 关于任何强 $Delta[1]$-形变收缩有右提升性质。
])

#prop("8.30", [
Kan–Quillen 模型结构的纤维化恰为 Kan 纤维化。
])

#pf([
由引理 8.23 每纤维化是 Kan 纤维化。反之，5.8 节每个 Kan 纤维化可分解为平凡纤维化后接极小纤维化；平凡纤维化特别是纤维化，且纤维化对拉回封闭，故由命题 8.29 与下引理完成。
])

#lemma("8.31", [
每个极小纤维化是 Kan 复形间极小纤维化的拉回。
])

#pf([
设 $M -> X$ 极小纤维化；由推论 5.76 局部平凡。逐个连通分支处理，可设 $X$ 连通，固定表示纤维的极小 Kan 复形 $F$。对任意角映射 $alpha : Lambda_k[n] -> X$，考虑推出 $Lambda_k[n] -> X$、$Lambda_k[n] -> Delta[n]$、$X -> Y$、$Delta[n] -> Y$（$alpha$）；把 $M -> X$ 延拓为极小 Kan 纤维化 $N -> Y$ 置于拉回 $M -> N$、$M -> X$、$X -> Y$、$N -> Y$ 中即可；迭代（小对象论证风格）得所需拉回且 $X -> Y$ 同伦可缩映入 Kan 复形 $Y$。构造 $N -> Y$：因 $M -> X$ 局部平凡，沿 $alpha$ 拉回同构于乘积 $Lambda_k[n] times F -> Lambda_k[n]$。取立方体顶面的推出：$Lambda_k[n] times F -> M$、$Lambda_k[n] times F -> Delta[n] times F$、$M -> N$、$Delta[n] times F -> N$；再结合 $Lambda_k[n] -> X$、$Lambda_k[n] -> Delta[n]$、$X -> Y$、$Delta[n] -> Y$ 得唯一映射 $N -> Y$ 使立方体交换。断言这仍是极小纤维化：对图表 $Lambda_i[m] -> N$、$Lambda_i[m] -> Delta[m]$、$N -> Y$、$Delta[m] -> Y$（$gamma, beta$），$beta$ 要么落到 $X subset.eq Y$，要么经 $Delta[n] -> Y$ 分解；于是 $Delta[m] -> N$ 的提升存在性及极小纤维化所需唯一性立即由除 $N -> Y$ 外三个竖直映射已知是极小纤维化推出。右侧面是拉回方形留读者验证。
])

#sec("8.3　Quillen 伴随与导出函子")

#defn("8.32", [
设 $cal(E), cal(D)$ 是模型范畴。它们之间的 Quillen 伴随（Quillen 对）是一对伴随函子 $f_! : cal(E) ⇄ cal(D) : f^*$（左伴随在左），使 $f_!$ 保持上纤维化、$f^*$ 保持纤维化。$f_!$ 称左 Quillen 函子，$f^*$ 称右 Quillen 函子。
])

#rem("8.33", [
(a) 因伴随，此条件有多种等价表述：$f^*$ 保持纤维化当且仅当 $f_!$ 保持平凡上纤维化；对偶地，$f_!$ 保持上纤维化当且仅当 $f^*$ 保持平凡纤维化。
(b) $f^*$ 保持平凡纤维化，由 Brown 引理保持纤维对象间弱等价（命题 7.38）；对偶地 $f_!$ 保持上纤维对象间弱等价。
(c) 若 $cal(E)$ 上纤维生成，上纤维化与平凡上纤维化分别是生成元集的饱和化；左伴随保持饱和化中的构造，故只需检查 $f_!$ 把生成（平凡）上纤维化送到 $cal(D)$ 中（平凡）上纤维化。
])

先描述何时函子 $G : cal(E) -> cal(D)$ 诱导同伦范畴间函子（$G$ 的导出函子）。记 $eta_E : cal(E) -> "Ho"(cal(E))$ 为 7.5 节函子，$G = eta_D ∘ G$。

#defn("8.34", [
(i) $G$ 的左导出函子是函子 $L G : "Ho"(cal(E)) -> "Ho"(cal(D))$ 连同自然变换 $epsilon : L G ∘ eta_E => G$，具有普遍性：对任意 $H : "Ho"(cal(E)) -> "Ho"(cal(D))$ 与自然变换 $nu : H ∘ eta_E => G$，存在唯一 $mu : H => L G$ 使 $nu = epsilon (mu ∘ eta_E)$。
(ii) 对偶地，右导出函子是 $R G : "Ho"(cal(E)) -> "Ho"(cal(D))$ 连同 $epsilon : G => R G ∘ eta_E$，具有对偶普遍性。
])

#rem("8.35", [
上述普遍性正是 Kan 扩张：左导出函子是 $G$ 沿 $eta_E$ 的右 Kan 扩张，右导出函数是左 Kan 扩张；故若存在则自然同构唯一。
])

#lemma("8.36", [
若 $G$ 保持上纤维对象间上纤维化与平凡上纤维化，则 $G$ 有左导出函子。
])

#pf([
构造函数 $g : cal(E) -> "Ho"(cal(D))$ 把弱等价送同构：对 $X$ 选上纤维替换 $X_c ->^"∼" X$，定义 $g(X) = G(X_c)$；对 $alpha : X -> Y$，通过沿平凡纤维化 $X_c -> Y_c$ 提升找到 $alpha_c : X_c -> Y_c$，其选择左同伦意义唯一，定义 $g(alpha) = G(alpha_c)$。为验证 $g$ 良定义，需证它把定义域 $X_c$ 上两条左同伦映射送同一态射：因 $G$ 保持上纤维化及上纤维对象间弱等价（命题 7.38 对偶），把 $X_c$ 的弱柱体送 $G(X_c)$ 的弱柱体，故送出左同伦。$g$ 把弱等价送同构；由定理 7.31，$g$ 必须（自然同构意义下）分解为 $cal(E) ->^(eta_E) "Ho"(cal(E)) -> "Ho"(cal(D))$，第二函子记 $L G$。再补普遍自然变换 $epsilon$：替代 $g => G$，回顾 $G(X) = (G(X)_c)_f$，在图表 $0 -> G(X)_c$、$0 -> (G(X)_c)_f$、$G(X)_c -> G(X)$、$(G(X)_c)_f -> G(X)$（$G(q_X)$，竖直弱等价）中提升得 $epsilon_X : g(X) = G(X_c) -> (G(X)_c)_f$，提升同伦唯一故良定义自然；由任意分解 $cal(E) ->^(eta_E) "Ho"(cal(E)) -> "Ho"(cal(D))$ 把 $q_X : X_c -> X$ 送同构验证普遍性。
])

#cor("8.37", [
若 $f_! : cal(E) -> cal(D)$ 左 Quillen，则有左导出函子 $L f_!$；同样右 Quillen 函子 $f^*$ 有右导出函子 $R f^*$。
])

#rem("8.38", [
由引理 8.36 证明，$L f_! ∘ eta_E$ 在 $alpha : X -> Y$ 上的值是 $f_!(alpha_c) : f_!(X_c) -> f_!(Y_c)$ 在 $"Ho"(cal(D))$ 中的像。实际中常有函子化上纤维替换 $Q : cal(E) -> cal(E)$ 连同自然变换 $Q -> "id"_E$（在每对象处平凡纤维化）；此时 $eta_D ∘ f_! ∘ Q$ 与 $L f_! ∘ eta_E$ 自然同构。有函子化分解时，引理 8.36 只需 $f_!$ 把上纤维对象间平凡上纤维化送弱等价（由 Brown 引理保持上纤维对象间弱等价）。
])

#rem("8.39", [
若 $cal(E)$ 所有对象上纤维性（如单纯集的两个模型结构），则 $f_!$ 保持任意对象间弱等价，可直接令 $L f_!(X)$ 为 $f_!(X)$ 的像，无需导出；对偶地若 $cal(D)$ 所有对象纤维性（如拓扑空间模型结构）。
])

#lemma("8.40", [
若 $(f_!, f^*)$ 是 Quillen 对，则 $(L f_!, R f^*)$ 是同伦范畴间伴随函子对。
])

#pf([
若 $eta : "id"_E => f^* f_!$ 是伴随单位，构造 $(L f_!, R f^*)$ 的单位：对 $X in "Ho"(cal(E))$（既纤维又上纤维对象），考虑 $X ->^(eta_X) f^* f_!(X) ->^(f^* i_(f_!(X))) f^*(f_!(X)_f)$，其中 $i_(f_!(X))$ 是纤维替换；右边计算 $R f^*$ 的值，选择同伦唯一故得良定义自然映射；余单位类似并验证三角恒等式。
])

#lemma("8.42", [
设 $f_! : cal(E) -> cal(D)$ 有右伴随 $f^*$。若 $f_!$ 保持上纤维化且 $f^*$ 保持纤维对象间纤维化，则 $(f_!, f^*)$ 是 Quillen 伴随。
])

#lemma("8.43", [
模型范畴 $cal(E)$ 中上纤维化 $i : A -> B$ 是平凡上纤维化当且仅当它关于纤维对象间纤维化具有左提升性质。
])

#pf([
唯一非平凡方向：设 $i$ 有该提升性质。取纤维替换 $B -> B_f$，把复合 $A -> B -> B_f$ 分解为平凡上纤维化 $A -> A_f$ 后接纤维化 $A_f -> B_f$，得方形 $A -> A_f$、$A -> B$、$A_f -> B_f$、$B -> B_f$（水平弱等价）；由假设有提升 $l$。水平映射弱等价，方形表明 $l$ 在 $"Ho"(cal(E))$ 中像有左右逆，从而同构，故 $l$ 弱等价；由三选二方形中每个映射（包括 $i$）弱等价。
])

#defn("8.44", [
模型范畴 $cal(E), cal(D)$ 间 Quillen 伴随 $(f_!, f^*)$ 是 Quillen 等价，如果 $(L f_!, R f^*)$ 是同伦范畴间伴随等价。
])

#rem("8.45", [
Quillen 等价不对称（依赖左伴随方向）。称 $cal(E), cal(D)$ Quillen 等价，如果存在左 Quillen 函子之字形 $cal(E) -> dot <- dot dots.c -> cal(D)$，每个都是 Quillen 等价的一部分；粗略说它们“模型同一同伦理论”。
])

#lemma("8.46", [
对左 Quillen 函子 $f_! : cal(E) -> cal(D)$（右伴随 $f^*$），以下等价：(1) $(f_!, f^*)$ 是 Quillen 等价；(2) 对每个上纤维 $X in cal(E)$ 存在纤维替换 $i_(f_!(X)) : f_!(X) -> f_!(X)_f$ 使复合 $X -> f^* f_!(X) -> f^*(f_!(X)_f)$ 弱等价，且对每个纤维 $Y in cal(D)$ 存在上纤维替换 $q_(f^*(Y)) : f^*(Y)_c -> f^*(Y)$ 使复合 $f_!(f^*(Y)_c) -> f_! f^*(Y) -> Y$ 弱等价；(3) 对任意上纤维 $X in cal(E)$ 与纤维 $Y in cal(D)$，映射 $alpha : f_!(X) -> Y$ 是弱等价当且仅当其伴随 $hat(alpha) : X -> f^*(Y)$ 是弱等价。
])

#pf([
(2)$=>$(1) 由导出单位、余单位为等价；(1)$=>$(2) 在 $X$ 还纤维、$Y$ 还上纤维时成立，一般情形由纤维替换 $X -> X_f$ 的方形 $X -> f^*(f_!(X)_f)$、$X -> X_f$、$f^*(f_!(X)_f) -> f^*(f_!(X_f)_f)$ 归约（$f^*$ 保持纤维间弱等价）。(3)$=>$(1)：任意 $alpha : L f_!(X) -> Y$ 为同构当且仅当伴随 $X -> R f^*(Y)$ 为同构，故单位、余单位同构。(2)$=>$(3)：设 $alpha : f_!(X) -> Y$ 等价，取 $f_!(X)$ 纤维替换并提升 $beta : f_!(X)_f -> Y$（$beta$ 是纤维对象间弱等价故 $f^*(beta)$ 弱等价）；$hat(alpha)$ 是复合 $X -> f^* f_!(X) -> f^*(f_!(X)_f) ->^(f^*(beta)) f^*(Y)$，前两映射复合按假设弱等价，故全复合弱等价；逆方向类似。
])

#ex("8.47", [
(a) 包含 $i_* : "Gpd" -> "Cat"$ 有左右伴随：右伴随 $i^*$ 把范畴 $C$ 送到其最大子广群 $i^* C$（所有同构）；左伴随 $i_!$ 把 $C$ 送 $i_! C = C[C^(-1)]$（反转所有态射），也可描述为分类空间的基本广群 $pi_1(B C, "ob"(C))$。$i^*$ 显然保持弱等价、纤维化、上纤维化，故 $(i_!, i^*)$ 与 $(i^*, i^*)$ 都是 Quillen 对。两模型范畴所有对象皆纤维且上纤维，故 $"Ho"("Gpd")$ 对象同 "Gpd"、态射为函子自然同构类；$"Ho"("Cat")$ 类似。

(b) 伴随 $|dot| : "sSets" ⇄ "Top" : "Sing"$（几何实现与奇异复形）：$"Sing"$ 把 Serre 纤维化送 Kan 纤维化（例 5.15、7.2 节），边界包含 $partial Delta[n] -> Delta[n]$ 的几何实现是拓扑空间上纤维化，故 $|dot|$ 保持上纤维化，($|dot|, "Sing"$）在 $"sSets"$ 取 Kan–Quillen 模型结构时是 Quillen 伴随。每单纯集上纤维、每拓扑空间纤维，故 $|dot|$ 与 $"Sing"$ “已导出”：保持任意对象间弱等价；单位 $A -> "Sing" |A|$ 与余单位 $"Sing"(X)| -> X$ 也表示导出单位、余单位。8.6 节将证二者弱等价，即此 Quillen 对是 Quillen 等价（定理 8.65）。

(c) 伴随对 $tau : "sSets" ⇄ "Cat" : N$：神经函子把范畴纤维化（等纤维化）送 Joyal 模型结构纤维化，也保持平凡纤维化（事实上所有弱等价），故是 Quillen 伴随。$"Cat"$ 所有对象纤维、Joyal 模型结构中所有对象上纤维，故 $tau, N$ 已导出；对范畴 $C$ 与单纯集 A，导出单位、余单位由普通单位、余单位 $A -> N tau(A)$、$tau N C -> C$ 表示。余单位是同构，故全嵌入 $N : "Cat" -> "sSets"$ 看作函子 $"Ho"("Cat") -> "Ho"("sSets"_"cat")$ 仍全忠实；$tau$ 保持任意单纯集间范畴等价。

(d) 记两个单纯集模型范畴为 $"sSets"_"cat"$ 与 $"sSets"_"KQ"$。它们上纤维化相同，而 $"sSets"_"KQ"$ 弱等价更多（从而纤维化更少）。恒等函子与自身伴随，记作 $"id"_! : "sSets"_"cat" ⇄ "sSets"_"KQ" : "id"^*$，是 Quillen 对。$"id"_!$ 已导出（每对象上纤维），$"id"^*$ 未导出。对单纯集 A，导出单位 $A -> R "id"^*("id"_! A)$ 由同伦可缩映射 $A -> b A$ 映入 Kan 复形 $b A$ 表示；对 Kan 复形 $K$，导出余单位 $L "id"_! R "id"^*(K) -> K$ 由恒等表示。故在同伦范畴层面，$"Ho"("sSets"_"KQ")$ 是 $"Ho"("sSets"_"cat")$ 的满子范畴，包含有左伴随；这是左 Bousfield 局部化的实例。

(e) 左 Quillen 函子可复合，如 $i_! ∘ tau : "sSets"_"cat" -> "Gpd"$。

(f) 复合伴随 $tau : "sSets" ⇄ "Cat" : N$ 与 $i_! : "Cat" ⇄ "Gpd" : i^*$ 所示配对在 $"sSets"$ 取 Kan–Quillen 模型结构时也是 Quillen 对（尽管 $tau$ 本身不是 $"sSets"_"KQ" -> "Cat"$ 左 Quillen）。直接验证神经把广群纤维化送 Kan 纤维化；或注意复合左 Quillen 函子 $"sSets"_"cat" -> "Gpd"$ 经 $"sSets"_"KQ"$ 分解（$tau$ 与 $i_!$ 的图表）——因为广群神经是 Kan 复形。要验证分解存在，只需证 $i_! tau$ 把弱同伦等价 $A -> B$ 送广群弱等价：对每个 Kan 复形 $K$，诱导 $[B,K] -> [A,K]$ 双射；特别对 $K = N G$（$G$ 为广群），由伴随 $[tau(B), G] -> [tau(A), G]$ 也是同构，由 Yoneda 引理作用于 $"Ho"("Gpd")$ 得 $tau(A) -> tau(B)$ 是广群弱等价。

(g) 更一般，同样论证表明 Quillen 对 $f_! : "sSets"_"cat" ⇄ cal(E) : f^*$ 经 $"id"_!$ 分解当且仅当 $f^*$ 把 $cal(E)$ 的纤维对象送 Kan 复形；这是 Bousfield 局部化一般理论实例（11 章详述）。

(h) 迁移模型结构总给出 Quillen 对：若上纤维生成 $cal(E)$ 与伴随 $f_! : cal(E) ⇄ cal(A) : f^*$ 满足迁移条件（定理 7.44），把 $cal(A)$ 赋予迁移模型结构，则此伴随对按构造是 Quillen 对。

(i) 模型范畴 $cal(E)$ 中态射 $phi : X -> Y$ 给出切片范畴间 Quillen 伴随 $phi_! : cal(E)\/X ⇄ cal(E)\/Y : phi^*$（$phi_!$ 把 $A -> X$ 与 $phi$ 复合，$phi^*$ 沿 $phi$ 拉回）；$phi_!$ 保持上纤维化与平凡上纤维化故左 Quillen。若 $phi$ 是平凡纤维化，则此对是 Quillen 等价：对上纤维对象 $A -> X$，导出单位由图表 $A -> X times_Y A$、$A -> X$、$X -> X$、$A -> Y$（$phi$）中顶行第一箭头描述，由三选二是弱等价；对纤维对象 $B -> Y$，导出余单位由方形 $X times_Y B -> B$、$X times_Y B -> X$、$B -> Y$、$X -> Y$（$phi$）中顶水平箭头计算，是平凡纤维化。由 Brown 引理 7.37，若 $phi$ 是纤维对象间弱等价，切片范畴间 Quillen 伴随也是 Quillen 等价。

(j) 若 $cal(E)$ 右恰当，上一例可加强：若 $phi : X -> Y$ 是任意对象间弱等价，则 $phi_! : cal(E)\/X ⇄ cal(E)\/Y : phi^*$ 是 Quillen 等价。取 $cal(E)\/X$ 上纤维对象 $A -> X$，把复合 $A -> Y$ 分解为弱等价 $A -> A'$ 后接纤维化 $A' -> Y$；导出单位由 $A -> X times_Y A'$ 描述；由右恰当（拉回沿纤维化 $A' -> Y$ 保弱等价）$X times_Y A' -> A'$ 弱等价，故 $A -> X times_Y A'$ 由三选二弱等价。对纤维对象 $B -> Y$，导出余单位由拉回方形 $X times_Y B -> B$、$X times_Y B -> X$、$B -> Y$、$X -> Y$（$phi$）直接弱等价。

(k) (i) 的变体：若 $f_! : cal(E) ⇄ cal(F) : f^*$ 是模型范畴间 Quillen 对，$Y in cal(F)$，则诱导 Quillen 对 $f_! : cal(E)\/f^*Y ⇄ cal(F)\/Y : f^*$（$f^*$ 作用于态射，$f_!(X -> f^*Y)$ 是复合 $f_! X -> f_! f^* Y ->^epsilon Y$）。若 $Y$ 纤维且原对是 Quillen 等价，则新对也是 Quillen 等价：$f_!$ 探测上纤维对象间弱等价，故 $L f_!$ 探测同构；只需证导出余单位为同构（由三角 $L f_! R f^* L f_! -> L f_!$ 得导出单位同构）。对 $cal(F)$ 中纤维化 $Z -> Y$ 与上纤维替换 $W ->^"∼" f^* Z$，导出余单位由伴随映射 $f_! W -> Z$（在 $Y$ 上）描述，它正是原伴随在纤维对象 $Z$ 处的导出余单位，按假设弱等价。
])

#rem("8.48", [
上一 (h) 的逆：设 $f_! : cal(E) ⇄ cal(A) : f^*$ 是模型范畴间 Quillen 对，若忽略 $cal(A)$ 已有模型结构而满足迁移条件，则定义新模型范畴 $cal(A)_"tr"$ 同底层范畴 $cal(A)$，并有 Quillen 对图（只画左 Quillen 函子）$cal(E) -> cal(A)$、$cal(A)_"tr" -> cal(A)$（$id_A$）、$cal(E) -> cal(A)_"tr"$（$g_!$）。$id_A$ 从 $cal(A)_"tr"$ 到 $cal(A)$ 是左 Quillen。若 $f^*$ 保持且探测弱等价与平凡纤维化（如 $g^*$ 按迁移定义），则 $cal(A)$ 与 $cal(A)_"tr"$ 中弱等价与平凡纤维化一致，从而上纤维化一致；于是 $cal(A)_"tr" = cal(A)$。特别 $cal(A)$ 中（平凡）上纤维化由 $f_!$ 作用于 $cal(E)$ 中（平凡）上纤维化生成。
])

最后简要讨论左 Bousfield 局部化（11.3 节详述）。设 $cal(E)$ 模型范畴，常有另一模型结构 $cal(E)_"loc"$ 有相同上纤维化但弱等价类更大（从而纤维化类更小）；称后者局部弱等价、局部纤维化。每弱等价是局部弱等价，每局部纤维化是纤维化。恒等给出 Quillen 对 $"id"_! : cal(E) ⇄ cal(E)_"loc" : "id"^*$。诱导伴随 $L "id"_! : "Ho"(cal(E)) ⇄ "Ho"(cal(E)_"loc") : R "id"^*$ 使余单位 $L "id"_! R "id"^*(E) -> E$ 为同构（$E$ 局部纤维且上纤维时 $R "id"^*(E) = E = L "id"_!(E)$）。对 $cal(E)$ 中纤维上纤维对象 $E$，单位 $E -> R "id"_! L "id"_!(E)$ 是 $cal(E)_"loc"$ 中 $E$ 的纤维替换即局部弱等价映入局部纤维对象。特别右伴随 $R "id"^*$ 全忠实，故可把 $"Ho"(cal(E)_"loc")$ 看作 $"Ho"(cal(E))$ 的满子范畴；左伴随 $L "id"_!$ 是局部弱等价类处的局部化（定义 7.30）：它把每个局部弱等价送 $"Ho"(cal(E)_"loc")$ 中同构，且由导出单位是局部弱等价而普遍。称 $cal(E)_"loc"$ 为 $cal(E)$ 的左 Bousfield 局部化。

尽管 $cal(E)_"loc"$ 弱等价更多，纤维对象间弱等价不变：
#lemma("8.49", [
对如上左 Bousfield 局部化 $cal(E)_"loc"$，局部纤维对象间每个局部弱等价已是（$cal(E)$ 中）弱等价。
])

#pf([
由 Brown 引理（命题 7.38 形式），只需证 $cal(E)_"loc"$ 中纤维对象间每个平凡纤维化也是 $cal(E)$ 中纤维对象间平凡纤维化；但 $cal(E)$ 与 $cal(E)_"loc"$ 上纤维化相同，故平凡纤维化相同。
])

#lemma("8.50", [
局部纤维对象间映射 $f : X -> Y$ 是 $cal(E)$ 中纤维化当且仅当它是局部纤维化（$cal(E)_"loc"$ 中纤维化）。
])

#pf([
局部纤维化特别是纤维化（$cal(E)_"loc"$ 有更多平凡上纤维化）。反之设 $f$ 是局部纤维对象间纤维化。考虑方形（$i$ 上纤维化且局部弱等价、$u, f, v$）。把 $u$ 分解为局部平凡上纤维化 $j : A -> A'$ 后接局部纤维化 $p : A' -> X$；$A'$ 局部纤维。把 $j$ 沿 $i$ 推出得更大图表 $A -> A'$、$A -> B$、$A' -> P$、$B -> P$ 及 $A' -> X$、$P -> Y$ 等；再把 $P -> Y$ 分解为局部平凡上纤维化 $k : P -> B'$ 后接局部纤维化 $q : B' -> Y$；$B'$ 也局部纤维，复合 $A' -> P -> B'$ 得图表 $A -> A'$、$A -> B$、$A' -> X$、$B -> B'$、$X -> Y$、$B' -> Y$（$i, j, f, q$）。中间竖映射 $A' -> B'$ 是局部纤维对象间局部平凡上纤维化，由引理 8.49 也是 $cal(E)$ 中平凡上纤维化，故右方形有提升；与 $B -> B'$ 前复合得原方形提升。
])

#prop("8.51", [
设 $cal(E)_"loc"$ 是 $cal(E)$ 的左 Bousfield 局部化，则 $cal(E)$ 中纤维对象间弱等价 $f : X -> Y$ 诱导 Quillen 等价 $f_! : cal(E)_"loc"\/X ⇄ cal(E)_"loc"\/Y : f^*$。
])

#pf([
如例 8.47(i)，用 Brown 引理归约到 $f$ 是 $cal(E)$ 中平凡纤维化；但此时 $f$ 也是 $cal(E)_"loc"$ 中平凡纤维化，回到例 8.47(i)。
])

#sec("8.4　单纯集的同伦群")

本节固定 Kan–Quillen 模型结构（“弱等价”“纤维化”分别指弱同伦等价、Kan 纤维化），证定理 8.58：单纯集映射是弱同伦等价当且仅当在所有可能基点上诱导同伦群同构。带点单纯集是偶对 $(X,x_0)$（$x_0 in X_0$），态射保持基点；带点单纯集范畴 $"sSets"_* = Delta[0]\/"sSets"$ 有诱导模型结构。记单纯 $n$-球 $S^n = Delta[n]\/partial Delta[n]$（几何实现同胚于通常 $n$-球），自然带点（基点为坍缩的边界像）。对带点单纯集定义
$ pi_n(X,x_0) = "Hom"_("Ho"("sSets"_*)) (S^n, (X,x_0)). $
此集在把 $S^n$、$(X,x_0)$ 换为弱等价对象时不变；当 $X$ 是 Kan 复形时它是带点映射同伦类集，且显式地 $pi_n(X,x_0) = [S^n,(X,x_0)] = [(Delta[n],partial Delta[n]), (X,x_0)]$（第二为偶对映射同伦类）。偶对 $(M,A)$ 的映射 $f : (M,A) -> (N,B)$ 是 $f : M -> N$ 且 $f(A) subset.eq B$；称弱等价如果 $f : M -> N$ 与其限制 $f : A -> B$ 都是 Kan–Quillen 弱等价。

#lemma("8.52", [
设 $f : (M,A) -> (N,B)$ 是偶对弱等价。则对任意带点 Kan 复形 $(X,x_0)$，前复合诱导双射 $f^* : [(N,B),(X,x_0)] -> [(M,A),(X,x_0)]$。
])

#pf([
把 $f$ 看作箭头范畴 $"Ar"("sSets")$ 投射模型结构中上纤维对象间弱等价（例 7.47）；上述映射同伦类集即相应同伦范畴中的同态集。
])

#prop("8.53", [
对带点 Kan 复形 $(X,x_0)$，有自然双射 $pi_n(X,x_0) ≃ [(Delta[1]^n, partial(Delta[1]^n)), (X,x_0)]$，其中 $partial(Delta[1]^n) = union_(i=1)^n Delta[1]^(i-1) times partial Delta[1] times Delta[1]^(n-i)$ 是立方体边界。
])

#lemma("8.54", [
偶对 $(Delta[n], partial Delta[n])$ 与 $(Delta[1]^n, partial(Delta[1]^n))$ 弱等价：存在弱等价之字形 $(Delta[n], partial Delta[n]) ->^"∼" dot <-^"∼" (Delta[1]^n, partial(Delta[1]^n))$。
])

#rem("8.55", [
两者几何实现显然同胚，故若知几何实现探测弱等价则引理显然；但这里仍在建立单纯集与拓扑空间同伦理论关系，须给较精细组合证明。
])

#pf([
用记号 $(M,A) and (N,B) := (M times N, M times B union A times N)$，于是 $(Delta[1]^n, partial(Delta[1]^n))$ 是 $n$ 个 $(Delta[1], partial Delta[1])$ 的楔积。对 $n$ 归纳构造弱等价之字形；$n = 0,1$ 显然。对 $n > 1$ 构造 $(Delta[n], partial Delta[n]) ->^"∼" dot <-^"∼" (Delta[1], partial Delta[1]) and (Delta[n-1], partial Delta[n-1])$。写 $Delta[1] times Delta[n-1] = union_(i=0)^(n-1) A_i$，$A_i$ 是洗牌 $alpha_i : Delta[n] -> Delta[1] times Delta[n-1]$（顶点上：$j <= i$ 时 $alpha_i(j) = (0,j)$，$j > i$ 时 $(1,j-1)$）的像；写 $B := partial(Delta[1] times Delta[n-1]) = (partial Delta[1] times Delta[n-1]) union (Delta[1] times partial Delta[n-1])$；对 $A_i$ 用 $partial_j A_i$、$Lambda_k A_i$、$partial A_i$、$Lambda^E A_i$ 记号。注意 $B inter A_0 = Lambda_1 A_0$，$B inter A_i = Lambda_(i,i+1) A_i$（$0 < i < n-1$），$B inter A_(n-1) = Lambda_(n-1) A_(n-1)$，$partial_(i+1) A_i = partial_(i+1) A_(i+1)$，对 $i < j$ 有 $A_i inter A_j = partial_(i+1) A_i inter dots.c inter partial_j A_i = partial_(i+1) A_j inter dots.c inter partial_j A_j$。由 $partial A_(n-1) subset.eq B union A_(n-2)$ 得映射 $(Delta[n], partial Delta[n]) ->^alpha_(n-1) (Delta[1] times Delta[n-1], B union A_(n-2) union dots.c union A_0) -> (Delta[1] times Delta[n-1], B)$。$alpha_(n-1)$ 显然是弱同伦等价（定义域、余定义域都 $Delta[1]$-同伦等价于 $Delta[0]$），故只需证 $partial A_(n-1) -> B union A_(n-2) union dots.c union A_0$ 与 $B -> B union A_(n-2) union dots.c union A_0$ 都是弱同伦等价。对第一：由恒等式 $B union A_(n-2) union dots.c union A_0 = partial A_(n-1) union A_(n-2) union dots.c union A_0$；对 $i$ 从 $n-2$ 向下归纳证每步加入 $A_i$ 是平凡上纤维化，第一步用 $partial A_(n-1) inter A_(n-2) = partial_(n-1) A_(n-1) ≃ Delta[n-2]$ 可缩，推出中左可缩故两水平映射平凡上纤维化；后续用 $(partial A_(n-1) union dots.c union A_(i+1)) inter A_i = partial_(i+1) A_i = partial_(i+1) A_(i+1)$ 可缩。对第二：证 $B -> B union A_0 -> B union A_0 union A_1 -> dots.c -> B union A_0 union dots.c union A_(n-2)$ 每步弱等价。第一步是 $B inter A_0 -> A_0$ 的推出，$B inter A_0 = Lambda_1 A_0$，故同伦可缩（平凡上纤维化）；$0 < i < n-1$ 时 $B union A_0 union dots.c union A_(i-1) -> B union ... union A_i$ 是 $(B union ... union A_(i-1)) inter A_i -> A_i$ 的推出，左边可改写为 $Lambda_(i+1) A_i$，弱可缩，故同伦可缩，推出也同伦可缩。注意此论证在 $i = n-1$ 失效，正应如此。
])

回到立方体描述。$n = 0$ 时 $pi_0(X,x_0)$ 是 $X$ 连通分支集，即 $X_0$ 按“存在 $1$-单形 $alpha$ 使 $alpha_0 = x, alpha_1 = y$”的等价关系之商。$n = 1$ 时 $pi_1(X,x_0)$ 是范畴 $tau X$ 中从 $x_0$ 到自身的态射集；$X$ Kan 复形时此范畴为广群，故 $pi_1$ 是群。$n > 1$ 时环路空间 $Omega(X,x_0)$ 是拉回 $Omega(X,x_0) -> X^(Delta[1])$、$Omega(X,x_0) -> Delta[0]$、$X^(Delta[1]) -> X times X = X^(partial Delta[1])$、$Delta[0] -> X times X$（$(x_0,x_0)$）；右边限制映射由推论 5.39 是 Kan 纤维化，故 $Omega(X,x_0)$ 是 Kan 复形；由立方体描述得 $pi_n(X,x_0) = pi_(n-1) Omega(X,x_0)$。$n > 1$ 时 $pi_n(X,x_0)$ 交换（同拓扑）。

#prop("8.56", [
设 $p : E -> B$ 是带点 Kan 复形间 Kan 纤维化，$F$ 为 $B$ 基点上的纤维，则有同伦群长正合列 $dots.c -> pi_n F -> pi_n E -> pi_n B ->^delta pi_(n-1) F -> dots.c$。
])

#pf([
只需描述 $delta$：取 $[alpha] in pi_n B$，用 $alpha : Delta[1]^n -> B$（把 $partial(Delta[1]^n)$ 送基点 $b_0$）表示；令 $U = Delta[1] times partial(Delta[1]^(n-1)) union ({0} times Delta[1]^(n-1))$。由推论 5.28，$U -> Delta[1]^n$ 左同伦可缩（平凡上纤维化），故在 $U -> E$、$U -> Delta[1]^n$、$E -> B$、$Delta[1]^n -> B$（$e_0, alpha$）中取提升 $beta$；$beta$ 在 ${1} times Delta[1]^(n-1)$ 的限制定义 $Delta[1]^(n-1) -> E$（边界送基点），表示 $delta[alpha]$。良定义、同态性（$n >= 2$）、正合性同拓扑 Serre 纤维化。
])

#lemma("8.57", [
设 $M$ 是极小 Kan 复形，$x_0 in M$ 任意基点。若对每个 $n >= 0$ 有 $pi_n M ≃ {0}$，则 $M ≃ Delta[0]$。
])

#pf([
由 $pi_0 M = {0}$，$M$ 连通；连通极小 Kan 复形只有一个顶点，即 $M_0 = {x_0}$。设对给定 $n > 0$ 已证所有 $k < n$ 时 $M_k$ 单元素。$M_n$ 非空（含来自 $M_(n-1)$ 的退化单形）。若 $x, y in M_n$，则它们在 $partial Delta[n]$ 上常值（同值），故表示 $pi_n(M,x_0)$ 的元素；该同伦群平凡蕴含 $x, y$ 相对于 $partial Delta[n]$ 同伦；$M$ 极小故 $x = y$。对 $n$ 归纳完成。
])

#thm("8.58", [
映射 $f : X -> Y$ 是弱同伦等价当且仅当对每个基点 $x_0 in X_0$ 与每个 $n >= 0$，诱导同构 $pi_n(X,x_0) -> pi_n(Y,f(x_0))$。
])

#rem("8.59", [
只需对 $X_0$ 每个道路分支中一个基点验证；若 $x_0, x_1$ 由道路 $alpha : Delta[1] -> X$ 相连，则 $(X,x_0) -> (X,"im"(alpha)) <- (X,x_1)$ 是 $"Ar"("sSets")$ 中弱等价，得同构 $pi_n(X,x_0) ≃ pi_n(X,x_1)$。
])

#pf([
“仅若”由定义。反之，先取平凡上纤维化 $Y -> Y'$（$Y'$ Kan 复形），把复合 $X -> Y -> Y'$ 分解为平凡上纤维化后接纤维化，得方形 $X -> Y$、$X -> Y'$、$X' -> Y'$、$X' -> Y'$（$f$，竖直平凡上纤维化，$f'$ 为 Kan 复形间 Kan 纤维化）；$f'$ 仍满足假设。只需证 $f'$ 结论。把它分解为平凡纤维化 $p : X' -> Z$ 后接极小纤维化 $q : Z -> Y'$；$p$ 显然诱导同伦群同构，故 $q$ 也；归约到 Kan 复形间极小纤维化。由 $pi_0(Z) ≃ pi_0(Y')$ 得 $Z -> Y'$ 在顶点上满射；取基点 $y_0 in Y$ 及 $z_0 in Z$ 使 $q(z_0) = y_0$，$M$ 为 $y_0$ 上纤维；由 $q$ 长正合列得 $pi_n(M,z_0)$ 对所有 $n >= 0$ 平凡；由引理 8.57，$M$ 是一点。$q$ 局部平凡故对与 $y_0$ 同道路分支的任意单形 $alpha : Delta[n] -> Y$ 有拉回方形 $Delta[n] times M -> Z$、$Delta[n] times M -> Delta[n]$、$Z -> Y$、$Delta[n] -> Y$（$q, alpha$）；因 $M ≃ Delta[0]$，左竖直是同构；$y_0, alpha$ 任意，故 $q$ 本身是同构，特别弱同伦等价。
])

#sec("8.5　几何实现与纤维化")

#thm("8.60", [
Kan 纤维化的几何实现是 Serre 纤维化。
])

#pf([
每个 Kan 纤维化可分解为平凡纤维化后接极小纤维化，极小纤维化局部平凡，拓扑空间局部平凡纤维丛是 Serre 纤维化；故由下面两命题推出。
])

#prop("8.61", [
单纯集间平凡纤维化的几何实现是拓扑空间间平凡 Serre 纤维化。
])

#prop("8.62", [
极小纤维化的几何实现是局部平凡纤维丛。
])

（局部平凡：单纯集映射 $f : X -> Y$ 对每个 $n$-单形 $alpha : Delta[n] -> X$ 沿 $alpha$ 的拉回同构于投影 $Delta[n] times F -> Delta[n]$；拓扑空间映射 $p : A -> B$ 若每点 $a in A$ 有邻域 $U$ 使 $p^(-1)U -> U$ 在 $U$ 上同胚于投影。）

#pf([
（命题 8.61）设 $f : X -> Y$ 平凡纤维化。断言 $f$ 是投影 $Y times X -> Y$ 的收缩：在方形 $X -> X$、$X -> Y times X$、$Y times X -> Y$、$X -> Y$（$(f,"id")$、$f$、$pi_1$）中，左竖是单态射（上纤维化）故有提升，表明 $f$ 是 $pi_1$ 的收缩。于是 $|f|$ 是 $|Y| times |X| -> |Y|$ 的收缩（几何实现保持乘积），从而是 Serre 纤维化。
])

对拓扑空间映射 $p : A -> B$，子集 $U subset.eq A$ 上（纤维 $F$）的平凡化是 $U$ 上同胚 $alpha : U times F -> p^(-1)U$（$pi_1$）。

#lemma("8.63", [
设 $U subset.eq V subset.eq A$ 开，$alpha : U times F -> B$、$beta : V times F -> B$ 是两个纤维 $F$ 的平凡化。若包含 $U -> V$ 有收缩，则 $alpha$ 延拓为 $V$ 上平凡化（即 $beta$ 可修改为在 $U$ 上与 $alpha$ 一致）。
])

#pf([
考虑 $U times F -> A$、$V times F -> B$（$pi_1, alpha, beta, pi_1$），写 $theta : U -> "Aut"(F)$，$theta(a)(x) = pi_2 beta^(-1) alpha(a,x)$；因 $U -> V$ 是收缩，$theta$ 延拓为 $tau : V -> "Aut"(F)$；令 $gamma(a,x) = beta(a,tau(a)(x))$ 即为所需延拓。
])

回忆单纯集 $X$ 的几何实现 $|X|$ 是 CW-复形，其 CW-分解 $|X|^((0)) subset.eq |X|^((1)) subset.eq dots.c$ 对应骨架滤过 $"sk"_0 X subset.eq dots.c$，即 $|"sk"_n X| = |X|^((n))$；每点 $xi in |X|$ 唯一写作 $xi = x ⊗ t$（$x in X_n$ 非退化、$t in Delta^n$ 内部）。

#lemma("8.64", [
设 $xi in |X|^((n)) - |X|^((n-1))$。则 $xi$ 有任意小闭邻域 $V subset.eq |X|$，使 $V_m := V inter |X|^((m))$ 满足：$m < n$ 时 $V_m = emptyset$；$V_n$ 同胚于 $n$ 维圆盘；$m >= n$ 时 $V_m$ 是 $V_(m+1)$ 的形变收缩，特别每个 $V_m$（$m >= n$）可缩。
])

#pf([
写 $xi = x ⊗ t$，令 $V_n$ 是小闭球在 $hat(x) : Delta^n -> |X|^((n))$ 下的像（$hat(x)$ 在内部为开嵌入）。向 $V_(n+1)$ 延拓：对非退化 $(n+1)$-单形 $z in X_(n+1)$ 及 $hat(z) : Delta^(n+1) -> |X|^((n+1))$，$V_n(z) := hat(z)^(-1)(V_n) subset.eq partial Delta^(n+1)$ 是若干 $V_n$ 副本的不交并，每个落在 $Delta^(n+1)$ 一个面上；设 $b$ 为 $Delta^(n+1)$ 重心，$V_(n+1)(z) = {t b + (1-t) a | a in V_n(z), 0 <= t <= epsilon}$（小 $epsilon > 0$），即对 $V_n(z)$ 每个分支的“带状”并；令 $V_(n+1) = union_z hat(z)(V_(n+1)(z)) subset.eq |X|^((n+1))$。则 $V_(n+1) inter |X|^((n)) = V_n$，且 $V_n subset.eq V_(n+1)$ 有上述性质；同法构造整个序列 $V_n subset.eq V_(n+1) subset.eq dots.c$，$V = union_n V_n$。
])

#pf([
（命题 8.62）设 $f : X -> Y$ 是单纯集局部平凡映射；逐个 $Y$（从而 $|Y|$）连通分支处理，可设 $Y$ 连通并固定纤维模型 $F$。对 $Y$ 中每个非退化 $m$-单形 $z$，有拉回方形 $Delta[m] times F -> X$、$Delta[m] times F -> Delta[m]$、$X -> Y$、$Delta[m] -> Y$（$tau_z, f, z$）；也写 $tau_z : Delta^m times |F| -> |X|$ 为平凡化的几何实现。取 $xi in |Y|$（如 $xi = x ⊗ t in |Y|^((n)) - |Y|^((n-1))$），取引理 8.64 的邻域 $V$。需在 $V = union_m V_m$ 上构造 $|X| -> |Y|$ 平凡化；只需构造相容平凡化序列 $alpha_m : V_m times |F| -> |X|$（$m >= n$）。$V_n$ 是 $Delta^n$ 内部小球的像（$hat(x)$ 在像上同胚），取 $alpha_n$ 为 $tau_x$ 限制。设 $alpha_m$ 已构造，给出 $V_m$ 上同胚 $V_m times |F| -> |f|^(-1)(V_m)$。对每个非退化 $(m+1)$-单形 $z in Y$，$alpha_m$ 限制并拉回为 $V_m(z) subset.eq partial Delta^(m+1)$ 上平凡化；用引理 8.63（对 $V_m(z)$ 上由 $alpha_m$ 诱导的平凡化与 $V_(m+1)(z)$ 上由 $tau_z$ 给出的平凡化）可延拓为 $V_(m+1)(z)$ 上平凡化；不同 $z$ 的 $V_(m+1)(z)$ 只在 $V_m$ 相交，故给出 $V_(m+1)$ 上良定义平凡化，归纳完成。
])

#sec("8.6　单纯集与拓扑空间的等价")

#thm("8.65", [
几何实现与奇异复形函子 $|dot| : "sSets" ⇄ "Top" : "Sing"$ 在 $"sSets"$ 的 Kan–Quillen 模型结构与 $"Top"$ 的 7.3 节模型结构之间构成 Quillen 等价。
])

#pf([
即诱导同伦范畴等价 $"Ho"("sSets"_"KQ") ≃ "Ho"("Top")$。每单纯集上纤维、每拓扑空间纤维，故函子“已导出”；等价等价于：(1) 对每个 Kan 复形 $K$，单位 $eta : K -> "Sing"(|K|)$ 是单纯集弱同伦等价；(2) 对每个拓扑空间 $X$，余单位 $|"Sing"(X)| -> X$ 是拓扑空间弱同伦等价。拓扑空间 $X$ 与基点 $x_0$ 的同伦群与 $"Sing"(X)$ 的单纯同伦群一致，$pi_n(X,x_0) ≃ pi_n("Sing"(X),x_0)$；由定理 8.58，$X -> Y$ 弱等价当且仅当 $"Sing"(X) -> "Sing"(Y)$ 弱等价，即 $"Sing"$ 探测弱等价。三角形恒等式表明只需证单位 $eta : K -> "Sing"(|K|)$ 对每个 Kan 复形 $K$ 弱等价：然后第二三角表明对每个 $X$，$eta_("Sing"(X))$、$"Sing"(epsilon_X)$ 及 $epsilon_X$ 弱等价。下引理表明 $eta$ 的确在同伦群上同构：$pi_n(K,x_0) ->^(pi_n eta) pi_n(|K|,x_0) ≃ pi_n("Sing"(|K|),x_0)$，完成证明。
])

#lemma("8.66", [
对任意 Kan 复形 $K$、顶点 $x_0 in K_0$、$n >= 0$，自然映射 $pi_n(K,x_0) -> pi_n(|K|,x_0)$（从单纯到拓扑同伦群；$n = 0$ 为带点集）是同构。
])

#pf([
$K$ 连通则 $|K|$ 连通且 $|dot|$ 保持余积，故 $n = 0$ 显然。对 $m < n$ 归纳假设对所有 $K$ 成立。考虑 Kan 纤维化 $"ev" = ("ev"_0,"ev"_1) : K^(Delta[1]) -> K^(partial Delta[1]) = K times K$，$P K = P(K,x_0)$ 为拉回 $P K -> K^(Delta[1])$、$P K -> K = Delta[0] times K$、$K^(Delta[1]) -> K times K$、$Delta[0] times K -> K times K$（$"ev"$、$x_0 times "id"$）；$P K -> K$ 是 Kan 纤维化，纤维 $Omega(K,x_0)$；且 $P K$ 本身可缩 Kan 复形（是平凡纤维化 $"ev"_0$ 的拉回）。由定理 8.60，$|P K| -> |K|$ 是 Serre 纤维化，纤维 $|Omega(K,x_0)|$；$P K$ 可缩故 $|P K|$ 可缩，两纤维化长正合列给出同构，与引理自然映射比较：$pi_n(K,x_0) ≃ pi_(n-1) Omega(K,x_0)$、$pi_n(|K|,x_0) ≃ pi_(n-1)(|Omega(K,x_0)|)$；映射与长正合列边界 $delta$ 相容；由归纳右边映射同构，故左边也同构。
])

#prop("8.67", [
单纯集范畴的 Kan–Quillen 模型结构右恰当：弱同伦等价沿纤维化拉回仍弱同伦等价。
])

#pf([
Quillen 等价的左伴随探测上纤维对象间弱等价；Kan–Quillen 模型结构中每对象上纤维，故几何实现探测任意弱等价。由命题 2.6 它保持拉回，由定理 8.60 把 Kan 纤维化送 Serre 纤维化；由 $"Top"$ 模型结构右恰当（注记 7.14、推论 7.41）得结论。
])

#sec("8.7　∞-范畴间的范畴弱等价")

Kan–Quillen 模型结构比 Joyal 模型结构更易操作：有显式纤维化描述与生成平凡上纤维化集，且与拓扑空间的 Quillen 等价有助于迁移结果与直观。本节回到 Joyal 模型结构，用 Kan 复形与弱同伦等价知识刻画纤维对象间弱等价；主要结果（定理 8.74）把 ∞-范畴间范畴等价刻画为本质满且全忠实，如同普通范畴。对范畴 $C$，记 $pi_0 C$ 为对象同构类集（也等于极大子广群的连通分支集）。

#lemma("8.68", [
对单纯集 A 与 ∞-范畴 $X$，有自然双射 $[A,X] ≃ pi_0 tau(X^A)$，其中左边是 $"Ho"("sSets"_"cat")$ 中从 A 到 $X$ 的态射集（即范畴模型结构意义下的同伦类集）。
])

#pf([
映射 $partial J times A -> J times A -> A$ 表明 $J times A$ 是 A 的柱体；故 $f, g : A -> X$ 关于范畴模型结构同伦当且仅当它们 $J$-同伦；由定理 5.55，这当且仅当 $f,g$ 是 ∞-范畴 $X^A$ 中等价对象，即 $tau(X^A)$ 中同构对象。
])

#prop("8.69", [
对 ∞-范畴间映射 $X -> Y$，以下等价：(1) 是范畴等价；(2) 是 $J$-同伦等价；(3) 对每个单纯集 A，$X^A -> Y^A$ 是范畴等价；(4) 对每个单纯集 A，$k(X^A) -> k(Y^A)$ 是 Kan 复形间弱同伦等价；(5) 对每个单纯集 A，$tau(X^A) -> tau(Y^A)$ 是范畴等价。
])

#pf([
在任何模型结构中纤维上纤维对象间弱等价即同伦等价（命题 7.27）；由引理 8.68 证明中的观察，此同伦等价可等同于 $J$-同伦等价，故 (1)⇔(2)。若 $X -> Y$ 是 $J$-同伦等价，则 (3)(4) 也成立：对 (4)，若 $Y^A -> X^A$ 是同伦逆，则 $k(Y^A)$ 的像必含于 $k(X^A)$。(3)$=>$(5) 由 $tau$ 把单纯集间范畴等价送范畴等价（例 8.47(c)）。若 (4) 或 (5) 成立，则引理 8.68 与 Yoneda 引理得 $X -> Y$ 在 $"Ho"("sSets"_"cat")$ 中表示同构（同伦类可等同于 $tau(X^A)$ 中对象同构类或 $k(X^A)$ 连通分支），故由注记 7.32 是范畴等价。
])

#lemma("8.70", [
若对每个 $n >= 0$，$A = Delta[n]$ 时命题 8.69 条件 (4) 成立，则对每个单纯集 A 条件 (4) 成立。
])

#pf([
把 ∞-范畴间 $f : X -> Y$ 分解为平凡上纤维化后接范畴纤维化；条件 (4) 对范畴间平凡上纤维化成立，故可设 $f$ 是范畴纤维化。取 $A = Delta[0]$ 的条件 (4)，得 $k(X) -> k(Y)$ 是平凡纤维化。对 A 的维数 $n$（$A = "sk"_n A$）作骨架归纳证 (4) 对任意 A 成立：$n = 0$（离散）时 $X^A -> Y^A$ 是 $f$ 按 A 顶点标号的乘积的若干副本，给出平凡纤维化 $k(X^A) -> k(Y^A)$。$n > 0$ 时有推出 $⨿ partial Delta[n] -> "sk"_(n-1) A$、$⨿ partial Delta[n] -> ⨿ Delta[n]$、$"sk"_(n-1) A -> A$、$⨿ Delta[n] -> A$（遍历 A 非退化 $n$-单形）；记左竖直 $partial N -> N$，考虑立方体 $k(X^A) -> k(X^N) -> k(Y^A) -> k(Y^N)$ 与 $k(X^("sk"_(n-1) A)) -> k(X^(partial N)) -> k(Y^("sk"_(n-1) A)) -> k(Y^(partial N))$（前后两面为拉回）；对应 $"sk"_(n-1) A$、$partial N$、$N$ 的三个后到前映射为弱同伦等价（前两由归纳、第三由假设）；竖直映射纤维化，故由引理 7.51 与推论 7.50 的对偶，对应 A 的第四映射也是弱同伦等价。一般单纯集 $A = union_n "sk"_n A$：$k(X^A) -> k(Y^A)$ 是平凡纤维化 $k(X^("sk"_n A)) -> k(Y^("sk"_n A))$ 的逆极限，本身平凡纤维化。
])

#cor("8.71", [
对 ∞-范畴间映射 $f : X -> Y$，$f$ 是范畴弱等价当且仅当 $k(X^(Delta[1])) -> k(Y^(Delta[1]))$ 与 $k(X) -> k(Y)$ 都是 Kan 复形间弱同伦等价。
])

#pf([
$n$-单形脊包含 $"Sp"[n] -> Delta[n]$ 内同伦可缩，故 $X^(Delta[n]) -> X^("Sp"[n])$ 是平凡纤维化（$Y$ 类似）；且 $k(X^("Sp"[n])) = k(X^(Delta[1])) times_(k(X)) dots.c times_(k(X)) k(X^(Delta[1]))$（$Y$ 类似）；两求值映射 $k(X^(Delta[1])) -> k(X)$ 是 Kan 纤维化，故这些拉回是同伦拉回（引理 7.51）。于是 $k(X^(Delta[n])) -> k(Y^(Delta[n]))$ 弱等价当且仅当 $k(X^("Sp"[n])) -> k(Y^("Sp"[n]))$ 弱等价，由上述描述后者当且仅当 $k(X^(Delta[1])) -> k(Y^(Delta[1]))$ 与 $k(X) -> k(Y)$ 都弱等价。
])

#defn("8.72", [
(a) 对 ∞-范畴 $X$ 与顶点 $x, y$，从 $x$ 到 $y$ 的态射空间 $X(x,y)$ 是拉回 $X(x,y) -> X^(Delta[1])$、$X(x,y) -> Delta[0]$、$X^(Delta[1]) -> X^(partial Delta[1]) = X times X$、$Delta[0] -> X times X$（$(x,y)$）。
(b) ∞-范畴间映射 $f : X -> Y$ 全忠实，如果对任意顶点 $x,y$，诱导 $X(x,y) -> Y(f(x),f(y))$ 是弱同伦等价。
(c) $f : X -> Y$ 本质满，如果 $tau f : tau X -> tau Y$ 是本质满函子。
])

#rem("8.73", [
因 $partial Delta[1] -> Delta[1]$ 顶点上双射，$X(x,y) -> k(X^(Delta[1]))$、$X(x,y) -> X^(Delta[1])$、$k(X^(Delta[1])) -> Delta[0]$、$X^(Delta[1]) -> k(X^(partial Delta[1]))$ 等方形是拉回（因 $X^(Delta[1])$ 中等价正是点态等价，定理 5.55）；故左方形也是拉回；中竖直映射是 Kan 纤维化，故每个 $X(x,y)$ 是 Kan 复形。由推论 5.57 易得 $(tau X)(x,y) ≃ pi_0 X(x,y)$。
])

#thm("8.74", [
∞-范畴间映射 $f : X -> Y$ 是范畴弱等价当且仅当它全忠实且本质满。
])

#pf([
左到右由命题 8.69。反之设 $f$ 本质满且全忠实，验证推论 8.71。先证 $k(X) -> k(Y)$ 诱导所有同伦群同构。因 $(tau X)(x,y) = pi_0 X(x,y)$（$Y$ 类似），首先 $tau X -> tau Y$ 是范畴等价；$tau X$ 的极大子广群恰为 $tau k(X)$（$Y$ 类似），故 $pi_0 k(X) -> pi_0 k(Y)$ 双射（两端连通分支集同于广群分支集）。证 $n >= 1$ 时 $pi_n(k(X),x) -> pi_n(k(Y),f(x))$ 同构：$Omega(k(X),f(x)) subset.eq X^(Delta[1])$ 恰由 $X$ 中作为等价的 $x$ 上环路组成，即立方体前后面 $Omega(k(X),x) -> Omega(X,x)$、$Omega(k(Y),f(x)) -> Omega(Y,f(x))$ 与 $(tau k(X))(x,x) -> (tau X)(x,x)$、$(tau k(Y))(f(x),f(x)) -> (tau Y)(f(x),f(x))$ 是拉回；底面是集合方形，上面向右水平包含是连通分支集的包含。$X -> Y$ 全忠实则 $Omega(X,x) -> Omega(Y,f(x))$ 弱同伦等价，故 $Omega(k(X),x) -> Omega(k(Y),f(x))$ 也弱等价；故 $k(X) -> k(Y)$ 弱同伦等价。再证 $k(X^(Delta[1])) -> k(Y^(Delta[1]))$ 弱同伦等价：方形 $k(X^(Delta[1])) -> k(Y^(Delta[1]))$、$k(X^(Delta[1])) -> k(X) times k(X)$、$k(Y^(Delta[1])) -> k(Y) times k(Y)$ 的竖直箭头纤维化；底水平映射刚才已证弱等价；对任意 $(x,y) in k(X) times k(X)$，相应竖直纤维映射是 $X(x,y) -> Y(f(x),f(y))$，按假设弱等价；由纤维化长正合列得顶水平映射弱同伦等价。
])

#sec("8.8　协变模型结构")

设 $V$ 是单纯集。Joyal 与 Kan–Quillen 模型结构通过切片范畴 $"sSets"\/V$ 定义相应模型结构：$V$ 上单纯集映射 $X -> Y$ 是纤维化、上纤维化或弱等价当且仅当 $X -> Y$ 在相应 $"sSets"$ 模型结构中如此。对 Joyal 模型结构，纤维对象是范畴纤维化 $X -> V$；对 Kan–Quillen，纤维对象是 Kan 纤维化 $X -> V$。本节讨论第三种模型结构，其纤维对象是左纤维化 $X -> V$；它一般不由 $"sSets"$ 上模型结构取切片得到。协变模型结构的相关性见 14.8 节与由 $V$ 指标的空间图表的同伦理论的 Quillen 等价。

为避免重复论证，多数证明推迟到 9.5 节（树状集对应模型结构）；该节结果通过把切片范畴 $"dSets"\/i_! V$ 与 $"sSets"\/V$ 等同得到单纯集版本。对后者两对象 $f : A -> V$、$g : X -> V$，定义映射对象 $"hom"_V(A,X)$ 为单纯集，其 $n$-单形是映射 $Delta[n] times A -> X$ 使图表 $Delta[n] times A -> X$、$Delta[n] times A -> A$、$X -> V$、$A -> V$（$g,f$）交换；即拉回 $"hom"_V(A,X) -> X^A$、$Delta[0] -> V^A$、$X^A -> V^A$、$Delta[0] -> V^A$（$-∘g$、$f$ 的伴随）。若 $X -> V$ 是左纤维化，则 $"hom"_V(A,X)$ 事实上是 Kan 复形（注记 9.60）。下面定理的模型结构称 $V$ 上协变模型结构，是定理 9.59 特例。

#thm("8.75", [
设 $V$ 是单纯集。则 $"sSets"\/V$ 有左恰当上纤维生成模型结构，具有：(a) 上纤维化是 $V$ 上单态射；(b) 纤维对象是左纤维化 $X -> V$；(c) 纤维对象间纤维化是左纤维化；(d) $V$ 上单纯集间映射 $A -> B$ 是弱等价当且仅当对任意左纤维化 $X -> V$，映射 $"hom"_V(B,X) -> "hom"_V(A,X)$ 是 Kan 复形间弱同伦等价。
])

纤维对象间弱等价可方便刻画为纤维弱同伦等价（定理 9.63 的单纯集特例）：
#thm("8.76", [
考虑单纯集左纤维化 $X -> V$ 与 $Y -> V$ 间映射 $f : X -> Y$（在 $V$ 上）。以下等价：(1) $f$ 是 $V$ 上协变模型结构中弱等价；(2) $f$ 是 $V$ 上纤维同伦等价；(3) 对任意单纯集映射 $A -> V$，$"hom"_V(A,X) -> "hom"_V(A,Y)$ 是 Kan 复形间弱同伦等价；(4) 对每个顶点 $v in V_0$，纤维间映射 $X_v -> Y_v$ 是 Kan 复形间弱同伦等价。
])

#prop("8.77", [
若 $V$ 是 Kan 复形，则 $"sSets"\/V$ 上协变模型结构与 Kan–Quillen 模型结构一致：其纤维对象是 Kan 纤维化 $X -> V$。
])

#pf([
由推论 5.50，Kan 复形上左纤维化 $X -> V$ 事实上是 Kan 纤维化。
])

最后证左同伦可缩映射类若干有用事实。它们特别是协变模型结构中的平凡上纤维化：
#lemma("8.78", [
考虑单纯集映射 $X ->^i Y -> V$，若 $i$ 左同伦可缩，则 $i$ 是 $V$ 上协变模型结构中平凡上纤维化。
])

#pf([
由引理 8.43，只需证 $i$ 关于纤维对象间纤维化有左提升性质；由定理 8.75(c)，纤维对象间纤维化恰为左纤维化。
])

#lemma("8.79", [
考虑 $X ->^i Y ->^f V$。若 $f$ 是左纤维化且 $i$ 是 $V$ 上协变模型结构中平凡上纤维化，则 $i$ 左同伦可缩。
])

#pf([
把 $i$ 分解为左同伦可缩 $u : X -> Z$ 后接左纤维化 $p : Z -> Y$；由定理 8.75(b)(c)，$p$ 是协变模型结构中纤维对象间纤维化；故在图 $X -> Z$、$X -> Y$、$Z -> Y$、$Y -> Y$（$i, u, p$）中有提升，表明 $i$ 是 $u$ 的收缩，从而左同伦可缩。
])

#cor("8.80", [
左同伦可缩映射类在单态射中具有右消去性质：若 $A ->^i B ->^j C$ 是单态射且 $i, j i$ 左同伦可缩，则 $j$ 左同伦可缩。
])

#pf([
由引理 8.78，$i, j i$ 是 $C$ 上协变模型结构中平凡上纤维化；由三选二 $j$ 也是平凡上纤维化；作为 $"sSets"\/C$ 中映射，其余定义域是 $C$ 的恒等映射，特别是 $C$ 上协变模型结构中纤维对象；故引理 8.79 得 $j$ 左同伦可缩。
])

#lemma("8.81", [
考虑单纯集单态射 $i : A -> B$ 及其左形变收缩：映射 $r : B -> A$ 满足 $r i = "id"_A$，同伦 $h : Delta[1] times B -> B$ 相对于 A 从 $i r$ 到 $"id"_B$（即 $h|_({0} times B) = i r$、$h|_({1} times B) = "id"_B$、$h|_(Delta[1] times A) = i ∘ pi_A$，$pi_A : Delta[1] times A -> A$ 为投影）。则 $i$ 左同伦可缩。
])

#rem("8.82", [
由证明可见，同伦从 $i r$ 到 $"id"_B$ 的方向至关重要。
])

#pf([
$i$ 与包含 ${0} -> Delta[1]$ 的推出-乘积给出映射 $Delta[1] times A union_({0} times A) ({0} times B) -> Delta[1] times B$，由引理 6.29（其单纯集版本更容易）左同伦可缩。图表 $A -> Delta[1] times A union ... -> A$、$A -> B$、$A -> B$、$B -> Delta[1] times B -> B$（$i, {1} times "id"_A, pi_A union r, i, {1} times "id"_B, h$）表明 $i$ 是中间左同伦可缩映射的收缩。
])

回忆对单纯集 $X$ 与顶点 $x in X_0$，切片 $X_(x\/)$ 是 $n$-单形为 $X$ 中初始顶点为 $x$ 的 $(n+1)$-单形的单纯集，有 distinguised 顶点 $"id"_x : Delta[0] -> X_(x\/)$（对应 $x$ 处退化 $1$-单形）。

#lemma("8.83", [
设 $X$ 是单纯集，$x in X_0$。则包含 $Delta[0] ->^("id"_x) X_(x\/)$ 左同伦可缩。
])

#pf([
有唯一收缩 $r : X_(x\/) -> Delta[0]$。定义同伦 $h : Delta[1] times X_(x\/) -> X_(x\/)$ 使 $Delta[0]$ 成为 $X_(x\/)$ 的左形变收缩：$Delta[1] times X_(x\/)$ 的 $n$-单形是偶对 $(tau, f)$（$tau : Delta[n] -> Delta[1]$，$f : Delta[0] ⋆ Delta[n] -> X$ 把第一个顶点 $Delta[0]$ 送 $x$）。把第一个顶点标 $-1$，$Delta[n]$ 顶点标 $0,...,n$；定义 $phi_tau : Delta[0] ⋆ Delta[n] -> Delta[0] ⋆ Delta[n]$，顶点上 $phi_tau(-1) = -1$，$i >= 0$ 时 $phi_tau(i) = -1$（若 $tau(i) = 0$）、$= i$（若 $tau(i) = 1$）。则 $h(tau,f) = f ∘ phi_tau$ 为所需同伦。
])

#heading(level: 2, numbering: none, outlined: true, bookmarked: true)[历史注记]

Quillen 伴随与 Quillen 等价概念源于 [123]（术语不同）；该书已证单纯集范畴与拓扑空间范畴都有模型结构且几何实现、奇异复形给出二者 Quillen 等价。本书证明该等价主要遵循 [61]。Kan 纤维化的几何实现是 Serre 纤维化由 Quillen 证明。单纯集范畴模型结构由 Joyal 建立；虽建立此结构所需技术结果多已见于 [92]，Joyal 模型结构许多方面的最早发表叙述是 Lurie 书 [105]。8.7 节 ∞-范畴间等价与 8.8 节协变模型结构的结果同时见于 [105] 与 [90]。

单纯集 Kan–Quillen 模型结构是文献中最中心的模型结构之一；大多数存在性证明如 Quillen 用几何实现。本书叙述时代错置：先陈述范畴模型结构，再从中推 Kan–Quillen 模型结构。我们未依赖 Smith 组合模型范畴一般理论或 Cisinski 预层范畴模型结构理论（Joyal、Lurie 所用），而直接手工构造范畴模型结构；替代这些一般理论的关键步骤是引理 8.14 中的“梯子论证”。采取这种直接方法是为自包含，且可应用于树状集（下一章）；后面处理 Bousfield 局部化时也将使用此论证。
