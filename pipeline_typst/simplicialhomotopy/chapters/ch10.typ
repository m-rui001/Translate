#import "../template.typ": *

#chapter-head("10", "Reedy 范畴与空间图表", "Reedy Categories and Diagrams of Spaces")

后续章节将发展单纯与树状空间的同伦理论，即以 $Delta^op$ 与 $Omega^op$ 为指标的单纯集图表。除投射模型结构外，这类图表范畴有另一种标准模型结构（具有相同弱等价），称 Reedy 模型结构，其优点是纤维化与上纤维化都易控制。本章介绍 Reedy 范畴、Reedy 模型结构及其基本性质；它对一般模型范畴中的（余）单纯对象很有用，为几何实现及任意模型范畴对象的“分解”提供灵活框架（下一章重要）。10.5 节以 Bousfield–Kan 一般构造说明余单纯对象用于同伦余极限；10.6 节讨论 Quillen 定理 A、B（从单纯同伦角度研究范畴的基本工具，其证明展示双单纯集与同伦余极限的用法）。

#sec("10.1　Reedy 范畴")

回忆例 7.46：若 $cal(E)$ 上纤维生成且 $C$ 小，则 $C$-指标图表范畴 $cal(E)^C$ 有投射模型结构（纤维化、弱等价逐点判定）。但上纤维化较不显式（由关于平凡纤维化的左提升性质定义），数量较少。本节引入 Reedy 范畴，使 $cal(E)^C$ 上有纤维化与上纤维化更对称的模型结构（弱等价不变，上纤维化更多）。

#defn("10.1", [
Reedy 范畴是范畴 $cal(R)$ 连同度函数 $d : "ob"(cal(R)) -> NN$ 及两子范畴 $cal(R)^+$、$cal(R)^-$（正、负态射），满足：(a) 每个 $f : r -> s$ 可唯一到同构地分解为 $f = p ∘ n$（$p$ 正、$n$ 负）；(b) $f in cal(R)^+$ 则 $d(r) <= d(s)$，除非 $f$ 是同构否则严格；$f in cal(R)^-$ 则 $d(r) >= d(s)$，除非同构否则严格；(c) 逆地，任何同构既正又负；(d) 若 $f : r -> s$ 正且 $theta$ 是 $r$ 自同构使 $f theta = f$，则 $theta = "id"$；对偶地若 $f$ 负且 $theta f = f$（$theta$ 为 $s$ 自同构）则 $theta = "id"$。（直观：同构把正映射看作单态射、负映射看作满态射。）
])

#rem("10.2", [
(1) 常记 $d(r) = |r|$，用 $r -> s$、$r ->^+ s$ 表示负、正态射。(2) 唯一性条件 (a) 意味任一实线交换方形 $q -> r -> s -> t$（$q -> r$ 负、$r -> s$ 同构、$s -> t$ 正，或类似）存在唯一同构使三角交换（由 (d) 唯一）。(3) $cal(R)^op$ 通过交换正负态射角色也是 Reedy 范畴（但尽量对给定 $cal(R)$ 只保留一种正负解释）。
])

#ex("10.3", [
(1) 原始例子单形范畴 Δ：$Delta^+$ 为单射、$Delta^-$ 为满射，$d([n]) = n$，无平凡自同构。(2) 每个群或广群是 Reedy 范畴（每态射既正又负）。(3) 范畴 Ω：$d(T)$ 为树 $T$ 顶点数；$Omega^+$ 由面与同构的复合组成，$Omega^-$ 由退化与同构的复合组成；分解公理 (a) 由命题 3.9。(4) 有限集范畴 $"F"$：单射正、满射负，度为基数。(5) 有限集与部分映射范畴 $"F"_"part"$：部分映射 $f : A -> B$ 是 $(A' subset.eq A, f : A' -> B)$，$A' = "dom"(f)$；任意 $f$ 分解为 $A -> "dom"(f) -> "im"(f) -> B$，第一是“惰性”映射（在 $"dom"(f)$ 上恒等、外未定义）；度取基数，部分满射负、全定义单射正。$"F"_"part" ≃ "F"_*$（有限带点集，加不交基点，把部分映射延拓为 $f^+ : A ⨿ {*} -> B ⨿ {*}$ 把定义域外送基点）。(6) 3.5.7 节的 Γ 是 $"F"_"part"$（或 $"F"_*$）的相反范畴，故为 Reedy 范畴（Γ 中态射正/负当且仅当其相反在 $"F"_"part"$ 中负/正）。取树顶点集定义函子 $V : Omega -> Gamma$，保持 Reedy 结构：如 $S -> T$ 是 Ω 中面映射，$S$ 每个顶点 $v$ 映到 $T$ 的子树 $T_v$，定义部分满射 $V(T) -> V(S)$（把 $T_v$ 中顶点送回 $v$）。
])

#ex("10.4", [
(1) span 范畴 $bullet <- bullet -> bullet$ 有三种方式成为 Reedy 范畴（依次标正负边）；其对偶同。(2) 自然数偏序范畴 $"N"$ 及其对偶有唯一方式使度函数为恒等：$0 ->^+ 1 ->^+ 2 -> dots.c$ 及对偶负。
])

#prop("10.5", [
若 $phi : cal(R) -> cal(S)$ 是范畴等价且 $cal(S)$ 是 Reedy 范畴，则 $cal(R)$ 有唯一 Reedy 结构使 $phi$ 保持 Reedy 结构。
])

#cor("10.6", [
每个 Reedy 范畴等价于骨架 Reedy 范畴。
])

#sec("10.2　Reedy 纤维化")

固定模型范畴 $cal(E)$。对 Reedy 范畴 $cal(R)$，考虑 $cal(E)$-值预层范畴 $cal(E)^(cal(R)^op)$。如 $"sSets"$（Kan–Quillen）时得双单纯集范畴 $"sSets"^(Delta^op)$ 与树状单纯集范畴 $"sSets"^(Omega^op)$，称单纯空间、树状空间范畴。对 Reedy 范畴 $cal(R)$，态射 $r -> s$ 称严格正，若正且非同构。对 $cal(E)$-值预层 $X$，写
$ X(partial r) = lim_(arrow.l) X_s $
（极限沿所有严格正态射 $s ->^+ r$，等价地沿经严格正态射分解的 $t -> r$）。$X(partial r)$ 对 $r$ 函子化，带 $"Aut"(r)$ 的右作用，且有 $"Aut"(r)$-等变映射 $X(r) -> X(partial r)$。对 $cal(E)^(cal(R)^op)$ 中 $Y -> X$，得每个 $r$ 的 $"Aut"(r)$-等变映射 $Y(r) -> Y(partial r) times_(X(partial r)) X(r)$，对 $r$ 自然；称匹配映射。

#defn("10.7", [
$cal(E)^(cal(R)^op)$ 中 $Y -> X$ 称 Reedy（平凡）纤维化，如果对每个 $r$，匹配映射是 $cal(E)$ 中（平凡）纤维化。
])

若 $P$ 是 $cal(R)$ 上集合预层、$A in cal(E)$，定义 $A ⊠ P in cal(E)^(cal(R)^op)$：$(A ⊠ P)(r) := A times P(r) = ⨿_(x in P(r)) A$。取 $P = cal(R)(-,r)$（简记 $r$）及 $cal(R)^+(-,r)$（记 $partial r$）。有自然双射 $"Hom"(A ⊠ r, X) = "Hom"(A, X(r))$ 与 $"Hom"(A ⊠ partial r, X) = "Hom"(A, X(partial r))$。

#lemma("10.8", [
$Y -> X$ 是 Reedy（平凡）纤维化当且仅当对每个 $r$ 与 $cal(E)$ 中每个平凡上纤维化（相应地上纤维化）$A -> B$，$Y -> X$ 关于 $A ⊠ r union_(A ⊠ partial r) B ⊠ partial r -> B ⊠ r$ 有右提升性质。
])

#rem("10.9", [
若 $cal(E)$ 上纤维生成，只需考虑生成（平凡）上纤维化。
])

称预层 $V subset.eq cal(R)(-,r)$ 正，如果 $V$ 中每个 $s -> r$ 经 $V$ 中某个严格正 $t -> r$ 分解；$partial r$ 是最大正子预层。

#lemma("10.10", [
设 $V subset.eq cal(R)(-,r)$ 是正子预层。则对任意不属于 $V$ 的严格正 $f : s -> r$，拉回 $f^(-1)(V)$ 是 $cal(R)(-,s)$ 的正子预层。
])

#pf([
$f^(-1)(V)$ 由使复合 $t -> s -> r$ 属于 $V$ 的 $t -> s$ 组成，故经 $V$ 中某严格正 $m : x -> r$ 分解；取 $t -> r$ 的负正分解中正部为 $m$。将 $t -> s$ 分解为 $t ->^"负" y ->^+ s$；由分解唯一性存在同构 $x ≃ y$ 使图表交换；若 $y -> s$ 非严格正则是同构，于是 $f$ 同构于 $m$ 从而属于 $V$，矛盾。
])

对上述 $V$，写 $X(V) := lim_(arrow.l,(s -> r) in V) X(s)$（推广 $X(partial r)$），由双射 $"Hom"(A ⊠ V, X) = "Hom"(A, X(V))$ 刻画。

#prop("10.11", [
(i) 若 $Y -> X$ 是 Reedy（平凡）纤维化，则对每个 $r$ 与每个正子预层 $V subset.eq partial r$，广义匹配映射 $Y(r) -> Y(V) times_(X(V)) X(r)$ 是 $cal(E)$ 中（平凡）纤维化；特别 $Y(r) -> X(r)$ 也是。(ii) 若 $Y -> X$ 是 Reedy 纤维化，则它是 Reedy 平凡纤维化当且仅当每个 $Y(r) -> X(r)$ 是 $cal(E)$ 中弱等价。
])

#pf([
(i) 特别情形 $V = emptyset$。其余对 $r$ 度数与 $V$ 大小归纳：$|r| = 0$ 时 $partial r = emptyset$。设对更小度数的 $s$ 与所有 $V subset.eq partial s$ 成立。若 $V subset W subset.eq partial r$ 且 $W$ 由向 $V$ 添加单个严格正 $f : s -> r$ 生成，考虑拉回方形图表（$Y(W) times_(X(W)) X(r)$、$Y(V) times_(X(V)) X(r)$、$Y(W)$、$Y(V) times_(X(V)) X(W)$、$Y(V) times_(Y(f^(-1) V)) Y(s)$、$Y(V) times_(X(f^(-1) V)) X(s)$、$Y(s)$、$Y(f^(-1) V) times_(X(f^(-1) V)) X(s)$）；每方形是拉回，底水平由归纳假设与引理 10.10 是（平凡）纤维化，故顶也。对可数 $cal(R)$（本书例子皆可数），$partial r = union_n V_n$（$V_(n+1)$ 由加单个严格正 $s -> r$ 得），$Y(partial r) times_(X(partial r)) X(r)$ 是塔 $"Y(r)"$、$Y(partial r) times dots.c$、$dots.c$、$Y(V_n) times dots.c$" 的极限；塔中映射为（平凡）纤维化故极限投影也，从而复合 $Y(r) -> Y(V) times_(X(V)) X(r)$ 也。任意 Reedy 范畴用适当序数指标更高塔替代。 (ii) 正向由 (i)；反之设 $Y -> X$ Reedy 纤维化且每个 $Y(r) -> X(r)$ 弱等价，倒读 (i) 归纳得塔中映射实际为平凡纤维化，故极限投影也平凡纤维化；取 $V_0 = emptyset$，对方形 $Y(r)$、$Y(partial r) times_(X(partial r)) X(r)$、$Y(emptyset) times_(X(emptyset)) X(r)$、$X(r)$ 用三选二得 $Y(r) -> Y(partial r) times dots.c$ 弱等价。
])

#cor("10.12", [
每个 Reedy（平凡）纤维化是投射模型结构中（平凡）纤维化。
])

#sec("10.3　Reedy 模型结构")

若 $cal(E)$ 上纤维生成，则带右 $G$-作用的 $cal(E)$ 对象范畴 $cal(E)^G$ 有投射模型结构（纤维化、弱等价即 $cal(E)$ 中相应；上纤维化有额外自由性）。

#ex("10.13", [
$cal(E) = "sSets"$（Kan–Quillen）时，$X -> Y$ in $"sSets"^G$ 是投射上纤维化当且仅当它是单态射且 $G$ 在像补集上自由作用：这样的单态射可表为 $partial Delta[n] times G -> Delta[n] times G$ 推出版超限复合（即生成上纤维化）。
])

#thm("10.14", [
设 $cal(E)$ 上纤维生成，$cal(R)$ Reedy 范畴。则 $cal(E)^(cal(R)^op)$ 有上纤维生成模型结构，纤维化为 Reedy 纤维化，弱等价为每个 $r$ 的 $X(r) -> Y(r)$ 是 $cal(E)$ 中弱等价（即投射弱等价）。
])

#pf([
由命题 10.11(ii)，Reedy 纤维化兼弱等价即 Reedy 平凡纤维化。定义上纤维化为关于 Reedy 平凡纤维化有左提升性质的映射；(M1–3) 显然；分解公理由引理 10.8 与小对象论证，只需注意形如 $A ⊠ r union_(A ⊠ partial r) B ⊠ partial r -> B ⊠ r$（$A -> B$ 是 $cal(E)$ 中平凡上纤维化）的映射集饱和化含于弱等价类：在固定 $s$ 处它是映射 $⨿_(s -> r) A union (⨿_(s ->^+ r) B?) -> ⨿_(s -> r) B$（分别按所有 $s -> r$、经严格正映射分解的 $s -> r$、所有 $s -> r$ 取余积）为弱等价；小对象论证还表明任意映射分解为（平凡）纤维化前接关于所有（平凡）纤维化有左提升性质的映射。(M4) 一半由定义，另一半收缩论证。
])

上纤维化有对偶显式描述。对 $cal(E)$-值预层 $U$ 与对象 $r$，定义退化元对象
$ "deg"(U)(r) = lim_(arrow.r, r ->^- s) U(s) $
（余极限沿所有从 $r$ 出发的严格负态射；$cal(R) = Delta$ 时即 $U(n)$ 中退化单形集）。有显然映射 $"deg"(U)(r) -> U(r)$（自然且 $"Aut"(r)$-等变）。对 $U -> V$，得 $U(r) union_("deg"(U)(r)) "deg"(V)(r) -> V(r)$，称 latching 映射。

#prop("10.15", [
$U -> V$ 是 Reedy（平凡）上纤维化当且仅当对每个 $r$，latching 映射是 $"Aut"(r)$ 作用下的投射模型结构 $cal(E)^("Aut"(r))$ 中（平凡）上纤维化。特别若 $r$ 无非平凡自同构，则只是 $cal(E)$ 中（平凡）上纤维化。
])

#pf([
证上纤维化（平凡类似）。令 $cal(C)$ 为使每个 latching 映射为 $cal(E)^("Aut"(r))$ 上纤维化的 $U -> V$ 类；余极限逐点计算，易验证饱和。生成上纤维化 $A ⊠ r union_(B ⊠ partial r) B ⊠ r -> B ⊠ r$（$A -> B$ 上纤维化）属于 $cal(C)$：固定 $s$，$(partial r union "deg"(r))(s)$ 恰为非同构映射 $s -> r$ 集，故 latching 映射 $(A ⊠ r union B ⊠ partial r union B ⊠ "deg"(r))(s) -> (B ⊠ r)(s)$ 是 $A times "Iso"(s,r) -> B times "Iso"(s,r)$ 的推出，在 $cal(E)^("Aut"(r))$ 中是上纤维化。故 Reedy 上纤维化属于 $cal(C)$。反之可设 $cal(R)$ 骨架；取 $i : U -> V in cal(C)$，对任意方形 $U -> Y$、$U -> V$、$Y -> X$、$V -> X$（$i, alpha, p, beta$，$p$ Reedy 平凡纤维化），令 $"sk"_n$ 为限制到度数 $<= n$ 满子范畴，对 $n$ 归纳构造相容提升 $phi_n$。$n = 0$ 时 $cal(R)_(<= 0)$ 只含同构，骨架下是群 $"Aut"(r)$（度数 0 对象）的不交并；假设给投射上纤维化与平凡纤维化，提升 $phi_0$ 存在。归纳步：对度数 $n$ 的 $r$，在 $cal(E)^("Aut"(r))$ 中于方形 $U(r) union_("deg"(U)(r)) "deg"(V)(r) -> Y(r)$、$U(r) union... -> V(r)$、$Y(r) -> Y(partial r) times_(X(partial r)) X(r)$、$V(r) -> ...$（$(alpha, phi)$、提升 $phi_n$、$(phi,beta)$）中取提升；这里底 $phi : V(r) -> Y(partial r)$ 是 $V(r) -> V(partial r) ->^(phi_(n-1)) Y(partial r)$，顶 $phi : "deg"(V)(r) -> Y(r)$ 类似。由构造 $phi_n$ 对 $r$ 的自同构、所有严格负 $r -> s$ 与严格正 $t -> r$ 自然；对度数 $n$ 所有对象作此得自然于 $cal(R)_(<= n)$ 的 $phi_n : "sk"_n V -> "sk"_n Y$（因 $cal(R)_(<= n)$ 中映射要么在 $cal(R)_(< n)$，要么同构，要么分解为 $r ->^- t ->^+ s$）。
])

#cor("10.16", [
设 $U -> V$ 是 Reedy 上纤维化，则它是 Reedy 模型结构弱等价当且仅当每个 latching 映射是平凡上纤维化。
])

#rem("10.17", [
$cal(R)^op$ 也是 Reedy 范畴，故 $cal(E)^(cal(R))$（协变函子）也有 Reedy 模型结构（协变 Reedy 模型结构）。协变 Reedy 纤维化：每个 $r$，$Y(r) -> lim_(arrow.l, Y(s) times ... X(s)) X(r)$ 是 $cal(E)$ 纤维化（极限沿严格负 $r -> s$；平凡同理）。协变 Reedy 上纤维化：每个 $r$，$U(r) union_(lim_(arrow.r) U(s)) lim_(arrow.r) V(s) -> V(r)$ 是 $cal(E)^("Aut"(r))$ 投射上纤维化（余极限沿严格正 $s -> r$；平凡同理）。
])

#rem("10.18", [
假设 $cal(E)$ 上纤维生成部分为保证每个 $cal(E)^("Aut"(r))$ 投射模型结构存在；若后者存在，也可定义 Reedy 纤维化与上纤维化并用命题 10.15 归纳得模型结构；特别当每个对象自同构群平凡时无须上纤维生成假设。
])

#sec("10.4　单纯对象与几何实现")

记 $"s"cal(E) = cal(E)^(Delta^op)$ 为 $cal(E)$ 中单纯对象范畴，带 Reedy 模型结构。在许多例子中 Reedy 上纤维对象与上纤维化易辨认。称 $cal(E)$ 中余极限普遍，若对任意 $A -> B$，拉回函子 $cal(E)\/B -> cal(E)\/A$ 保持余极限（集合范畴及余极限与拉回“如集合”计算的范畴如预层、单纯集范畴成立）。

#lemma("10.19", [
设 $cal(E)$ 中余极限普遍。则对任意 $X in "s"cal(E)$，映射 $"deg"(X)_n -> X_n$ 是单态射；更一般若 $X -> Y$ 是 $"s"cal(E)$ 中单态射，则 latching 映射 $"deg"(Y)_n union_("deg"(X)_n) X_n -> Y_n$ 也是单态射。
])

#pf([
证第一断言（第二类似）。考虑拉回方形 $P -> "deg"(X)_n$、$P -> "deg"(X)_n$、$"deg"(X)_n -> X_n$、$"deg"(X)_n -> X_n$（$pi_2, pi_1$）；证显然映射 $p : "deg"(X)_n -> P$（$pi_1 ∘ p = pi_2 ∘ p = "id"$）是同构。若 $f,g : V -> "deg"(X)_n$ 复合 $"deg"(X)_n -> X_n$ 后相等，则共同定义 $v : V -> P$；$p$ 同构迫使 $f = g$。由余极限普遍，$"deg"(X)_n times_(X_n) "deg"(X)_n = lim_(arrow.r,(sigma_1,sigma_2)) X_(m_1) times_(X_n) X_(m_2)$（沿真满射 $sigma_1 : [n] -> [m_1]$、$sigma_2 : [n] -> [m_2]$）。命题 2.1：任意两这样的 $sigma_1, sigma_2$ 的推出 $[k]$ 在 Δ 中存在且绝对；特别推出诱导拉回 $X_n -> X_(m_1)$、$X_n -> X_(m_2)$、$X_(m_1) -> X_k$、$X_(m_2) -> X_k$（$sigma_1^*, sigma_2^*$）。故 $lim_(arrow.r, tau) X_k -> lim_(arrow.r,(sigma_1,sigma_2)) X_(m_1) times_(X_n) X_(m_2)$ 同构（$tau : [n] -> [k]$ 真满射）；此即 $p : "deg"(X)_n -> "deg"(X)_n times_(X_n) "deg"(X)_n$。
])

#cor("10.20", [
设 $cal(E)$ 余极限普遍且上纤维化恰为单态射，则 $"s"cal(E)$ 的 Reedy 模型结构也如此。
])

#pf([
定理假设下引理 10.19 得每个单态射是 Reedy 上纤维化；反之 Reedy 上纤维化 $f : X -> Y$ 的 $f_n$ 是 $cal(E)$ 中上纤维化（单态射），故 $f$ 是单态射。
])

#ex("10.21", [
$cal(E) = "sSets"$ 时 $"s"cal(E)$ 是双单纯集范畴 $"bisSets"$（单纯空间）；$cal(E)$ 取 Kan–Quillen 或范畴模型结构时，Reedy 上纤维化恰为单态射。
])

#rem("10.22", [
若存在投射模型结构，其纤维化（弱等价）逐点检测；对偶地 Corollary 10.20 描述上纤维化与弱等价逐点检测的情形，称内射模型结构。故 $cal(E)$ 余极限普遍且上纤维化为单态射时，Reedy 与内射模型结构在 $"s"cal(E)$ 上一致。
])

#ex("10.23", [
(1) $G$ 群，$cal(E) = "sSets"^G$（投射模型结构）：$"s"cal(E)$ 的 Reedy 上纤维化是单态射 $f : X -> Y$ 且 $G$ 在像补集自由作用。(2) $cal(E) = "dSets"$（第 9 章任一模型结构）：$X -> Y$ 是 Reedy 上纤维化当且仅当对每个树 $T in Omega$ 与 $n >= 0$，集合映射 $X(T)_n -> Y(T)_n$ 是单态射且 $"Aut"(T)$ 在像补集自由作用；即每个 $X_n -> Y_n$ 是树状集正规单态射。
])

一般“几何实现”：回忆单纯集或单纯空间的几何实现 $|X|$ 是 $X_n times Delta^n$ 副本的余极限，$Delta^n$ 构成余单纯对象 $Delta^bullet : Delta -> "Top" : [n] |-> Delta^n$。对 $"sTop" = "Top"^(Delta^op)$ 中单纯空间 $X$，可把 $|X|$ 看作右 Δ-模 $X$ 与左 Δ-模 $Delta^bullet$ 的“张量积”。一般地，若 $cal(E)$ 有适当张量积且有余极限，对单纯对象 $X in "s"cal(E)$ 与余单纯对象 $C in cal(E)^Delta$ 定义实现 $|X|_C$ 为余等化子
$ ⨿_[n] ⨿_(alpha : [n] -> [m]) X_m ⊗ C_n -> ⨿_(n >= 0) X_n ⊗ C_n -> |X|_C $
（两水平映射 $alpha^* ⊗ "id"$、$"id" ⊗ alpha^*$）。若张量积对各变量分别保持余极限，则 $|X|_C$ 有骨架滤过 $|X|_C = lim_(arrow.r,n) |X|_C^((n))$，$|X|_C^((0)) = X_0 ⊗ C_0$，$|X|_C^((n))$ 由 $|X|_C^((n-1))$ 沿推出 $("deg"(X)_n ⊗ C_n) union_(X_n ⊗ partial C_n) (X_n ⊗ C_n)$ 构造，其中 $partial C_n = lim_(arrow.r,[m] -> [n]) C_m$（严格单射 $[m] -> [n]$；即 $cal(E)^Delta$ 协变 Reedy 模型结构 latching 对象）。左上并是沿 $"deg"(X)_n ⊗ partial C_n$ 的推出；左竖来自 $X_m ⊗ C_n -> X_n ⊗ C_n$（$[n] -> [m]$ 真满射）与 $X_n ⊗ C_m -> X_n ⊗ C_n$（$[m] -> [n]$ 真单射）。若 $cal(E)$ 有关于张量积的内 hom（$cal(E)(A ⊗ B,C) ≃ cal(E)(A, "Hom"(B,C))$），则 $|dot|_C : "s"cal(E) -> cal(E)$ 有右伴随 $ "Sing"_C : cal(E) -> "s"cal(E)$，$"Sing"_C(E)_n = "Hom"(C_n,E)$。

#ex("10.24", [
对 $E in cal(E)$ 与单纯集 $M$，可形成 $E ⊠ M in "s"cal(E)$（如前）及其实现 $|E ⊠ M|_C$；特别 $|E ⊠ Delta[n]|_C = E ⊗ C_n$、$|E ⊠ partial Delta[n]|_C = E ⊗ partial C_n$。
])

在模型范畴 $cal(E)$ 中解释：余单纯对象 $C$ 对 $cal(E)^Delta$ 协变 Reedy 模型结构上纤维，如果每个边界包含 $partial C_n -> C_n$ 是上纤维化（则每个 $C_n$ 也上纤维）。称 $C^bullet$ 具有推出-乘积性质，如果对任意 $cal(E)$ 中上纤维化 $U -> V$，$U ⊗ C_n union_(U ⊗ partial C_n) V ⊗ partial C_n -> V ⊗ C_n$ 仍是上纤维化，且当 $U -> V$ 是平凡上纤维化时它是平凡上纤维化。若 $cal(E)$ 自身模型结构有两上纤维化推出-乘积仍上纤维化（一因子平凡则平凡）的性质，则 $C$ Reedy 上纤维自动推出-乘积性质。

#prop("10.25", [
设 $cal(E)$ 是带上述张量积与内 hom 的模型范畴。若 $C$ 是 $cal(E)^Delta$ 中 Reedy 上纤维对象且满足推出-乘积条件，则伴随 $|dot|_C : "s"cal(E) ⇄ cal(E) : "Sing"_C$ 是 Quillen 对。
])

#pf([
检查右伴随右 Quillen：$f : E -> D$ in $cal(E)$，$"Sing"_C(f)$ 是 Reedy（平凡）纤维化当且仅当对每个平凡上纤维化（上纤维化）$i : U -> V$，$"Sing"_C(f)$ 关于 $U ⊠ Delta[n] union_(V ⊠ partial Delta[n]) V ⊠ Delta[n] -> V ⊠ Delta[n]$（$n >= 0$）有右提升性质（引理 10.8）；由伴随与例 10.24 等价于 $E -> D$ 关于 $U ⊗ C_n union_(V ⊗ partial C_n) V ⊗ C_n$（这里映射方向按原）有右提升性质；由推出-乘积假设这些映射是（平凡）上纤维化，故 $"Sing"_C$ 保持纤维化与平凡纤维化。
])

#ex("10.26", [
对每个 $n >= 0$ 取可表单纯集 $Delta[n]$，构成余单纯对象 $Delta^bullet$ in $"sSets"$，易见在 $"sSets"^Delta$ 中 Reedy 上纤维（即 $partial Delta[n] -> Delta[n]$ 单态射）。且 $Delta^bullet$ 对笛卡尔积满足推出-乘积性质（Kan–Quillen 与范畴模型结构皆然）。故得几何实现 $|dot|_Delta : "bisSets" -> "sSets"$，两种模型结构皆左 Quillen，且可等同于对角线：对角函子 $delta : Delta -> Delta times Delta$ 诱导伴随 $"sSets" ⇄ "bisSets"$（$delta_!, delta^*, delta_*$）；对每个双单纯集 $X$ 有自然同构 $|X|_Delta ≃ delta^* X$（两函子保持余极限，只需对可表 $X = Delta[p,q]$ 验证：$delta^* Delta[p,q] = Delta[p] times Delta[q]$，而 $X = Delta[p] ⊠ Delta[q]$，同样 $|X|_Delta = Delta[p] times Delta[q]$，对 $p,q$ 自然）。
])

#cor("10.27", [
（双单纯集基本性质）设 $X -> Y$ 是双单纯集映射。若每个 $X_n -> Y_n$ 是（经典或范畴）单纯集弱等价，则对角线 $delta^* X -> delta^* Y$ 也是。
])

#pf([
在 $"bisSets"$ Reedy 模型结构中，$X -> Y$ 是 Reedy 上纤维对象间 Reedy 弱等价（例 10.21），被左 Quillen 函子保持；由命题 10.25 与 $|dot|_Delta ≃ delta^*$ 得结论。
])

#ex("10.28", [
$J[n]$ 是对象 ${0,...,n}$ 间任意两对象恰有一个同构的广群神经；有单纯集映射 $Delta[n] -> J[n]$ 在对象上恒等，对 $[n]$ 自然，即余单纯对象映射 $Delta^bullet -> J^bullet$。$Delta[n] -> J[n]$ 对 Kan–Quillen 是弱等价（都弱可缩），但对范畴模型结构不是；故对范畴模型结构及相应 Reedy 模型结构得实质不同的实现 $|dot|_J : "sSets"^(Delta^op) -> "sSets"$。
])

#ex("10.29", [
每个 $"sSets"$ 中余单纯对象 $C^bullet$ 经 $i_! : "sSets" -> "dSets"$ 得 $"dSets"^Delta$ 中余单纯对象 $i_! C^bullet$；特别得 $i_! Delta^bullet$、$i_! J^bullet$，仍 Reedy 上纤维且具推出-乘积性质。于是对任意树状空间 $X$ 得两个几何实现，由映射 $|X|_Delta -> |X|_J$ 联系，都定义左 Quillen 函子 $"sdSets" -> "dSets"$，特别保持上纤维（正规）对象间弱等价。
])

应用：对范畴 $C$，单纯预层范畴 $"sPSh"(C) = "sSets"^(C^op)$ 有投射模型结构（相对 Kan–Quillen）。
#prop("10.30", [
对每个 $C$ 上单纯预层 $X$ 存在弱等价 $P -> X$ 使每个 $n >= 0$ 的预层 $P_n$ 是可表预层之余积。
])

#rem("10.31", [
证明中构造实际给出 $"sPSh"(C)$ 投射模型结构中 $X$ 的显式上纤维替换（例 13.36(a)）。
])

#pf([
令 $cal(E) = "sSets"^(C^op)$（投射模型结构），$P_n = ⨿_(c_0 -> dots.c -> c_n) C(-,c_0) times X(c_n)$。则 $P_bullet in "s"cal(E)$（双单纯预层范畴）。（$P_bullet$ 单纯结构来自 $C$ 神经与 $C(-,c_0)$ 对 $c_0$ 协变、$X(c_n)$ 对 $c_n$ 反变。）更显式 $P_(n,m)(d) = ⨿_(c_0 -> dots.c -> c_n) C(d,c_0) times X(c_n)_m$。有典范映射 $phi : P -> "con"(X)$（常值单纯预层对象），双次数 $(n,m)$ 上定义为 $phi(d -> c_0 -> dots.c -> c_n, x in X(c_n)_m) = x|_d in X(d)_m$。固定 $m,d$，可看作 $phi : N(d\/X_m) -> X(d)_m$（$d\/X_m$ 对象是偶对 $(d ->^alpha c, x in X(c)_m)$，态射 $(alpha,x) -> (alpha',x')$ 是 $beta : c -> c'$ with $beta^* x' = x$）；此范畴有由 $alpha$ 为 $d$ 恒等的对象组成的“离散”子范畴，可识别为集合 $X(d)_m$；包含 $X(d)_m -> d\/X_m$ 有右伴随（把 $(d ->^alpha c,x)$ 送 $alpha^* x$），此伴随给出神经弱等价，表明固定 $m,d$ 时 $phi$ 弱等价。由推论 10.27，$delta^* P(d) -> X(d)$ 每个 $d$ 弱等价，即 $delta^* P -> X$ 投射弱等价。而每个 $n$，集合预层 $(delta^* P)_n = ⨿ C(-,c_0)$（遍历所有 $c_0 -> dots.c -> c_n$ 与 $x in X(c_n)_n$）是可表之和。
])

#sec("10.5　同伦余极限")

设 $cal(E)$ 上纤维生成，对任意小范畴 $C$，伴随 $lim_(arrow.r) : cal(E)^C ⇄ cal(E) : "con"$ 在投射模型结构下是 Quillen 对。记 $"hocolim" := L lim_(arrow.r)$ 为同伦余极限函子；计算 $cal(E)^C$ 中图表 $X$ 的 $"hocolim"_C X$ 时可取投射上纤维替换 $X' -> X$ 再取余极限。

#ex("10.32", [
自然数偏序范畴 $"N"$ 上图表 $X = (X_0 -> X_1 -> dots.c)$ 投射上纤维若每个 $X_i$ 上纤维且 $X_i -> X_(i+1)$ 上纤维化。一般图表 $Y_0 -> Y_1 -> dots.c$ 的同伦余极限：构造竖弱等价的下行 $Y^c_0 -> Y^c_1 -> dots.c$（逐次把 $Y^c_n -> Y_n -> Y_(n+1)$ 分解为上纤维化后接平凡纤维化得 $Y^c_(n+1)$）且底行是上纤维对象间上纤维化，则 $"hocolim"_"N" Y_bullet ≃ lim_(arrow.r,"N") Y^c_bullet$。
])

若 $"cal(E)"^C$ 上有相同弱等价的另一模型结构使 $(lim_(arrow.r), "con")$ 仍是 Quillen 对，则取左导出得等价（自然同构）同伦余极限函子。

#ex("10.33", [
span 范畴 $S$：$1 <-^- 0 ->^+ 2$，视为 Reedy 范畴（箭头标负/正），用协变 Reedy 模型结构。span 映射 $alpha : (X_1 <- X_0 -> X_2) -> (Y_1 <- Y_0 -> Y_2)$ 是 Reedy 上纤维化若 $X_0 -> Y_0$、$X_1 -> Y_1$、$X_2 union_(X_0) Y_0 -> Y_2$ 是 $cal(E)$ 上纤维化；对偶 Reedy 纤维化若 $X_1 -> Y_1$、$X_2 -> Y_2$、$X_0 -> Y_0 times_(Y_1) X_1$ 是纤维化。常数图表函子 $"con" : cal(E) -> cal(E)^S$ 保持 Reedy 纤维化与弱等价，故右 Quillen，$L lim_(arrow.r) : "Ho"(cal(E)^S) -> "Ho"(cal(E))$（Reedy）是模型结构下同伦余极限模型。计算 span 同伦推出只需替以 Reedy 上纤维弱等价 span（三个对象上纤维且向右箭头是上纤维化），恢复引理 7.51(2)。
])

一般公式（Bousfield–Kan 型）：设 $D$ 小，$X in cal(E)^D$ 每个 $X(d)$ 上纤维。对 $d in D$，令 $Y_n(d) = ⨿_(c_0 -> dots.c -> c_n -> d) X(c_0)$。则 $Y_bullet(d) in cal(E)^(Delta^op)$（单纯结构来自 $D\/d$ 神经与 $X$ 的 $D$-作用）；$Y_bullet$ 对 $d$ 协变，得函子 $Y_bullet : D -> cal(E)^(Delta^op)$。对常值单纯对象 $"con" X(d)$，有单纯映射 $Y_bullet(d) -> "con" X(d)$（$pi$ 把 $X(c_0)$ 经复合 $c_0 -> d$ 作用送 $X(d)$；$nu$ 把 $X(d)$ 送所有箭头为 $d$ 恒等的项）。$pi$ 对 $d$ 自然而 $nu$ 不。

设 $cal(E)$ 有张量积对各变量分别保持余极限、具推出-乘积性质、张量单位 1 上纤维。对余单纯对象 $C$ in $cal(E)^Delta$ 有几何实现 $|dot|_C : cal(E)^(Delta^op) -> cal(E)$。若 (1) $C$ 在 $cal(E)^Delta$ 中 Reedy 上纤维；(2) $C$ 是张量单位 1 的同伦常值消解（有弱等价 $C_0 -> 1$ 且余单纯对象 $C_0 -> C_1 -> dots.c$ 中每映射是弱等价），则
$ "hocolim"_D X ≃ lim_(arrow.r) |Y_bullet|_C. $
基本例子 $cal(E) = "sSets"$（Kan–Quillen）或 $"Top"$，条件 (2) 即每个 $C_n$ 弱可缩，标准单形是适当选择。只需验证：(a) $d |-> |Y_bullet(d)|_C$ 是 $cal(E)^D$ 投射上纤维对象；(b) 有 $cal(E)^D$ 中弱等价 $|Y_bullet|_C -> X$。由骨架滤过 (a)：$|Y_bullet|_C^((0)) = ⨿_(c_0) D(c_0,-) ⊠ (X c_0 ⊗ C_0)$（$S ⊠ E$ 表示 $S$ 份 $E$ 之余积）是投射上纤维（用 $X c_0 ⊗ C_0$ 上纤维）；归纳 $|Y_bullet|_C^((n))$ 由 $|Y_bullet|_C^((n-1))$ 沿推出 $⨿_(c_0 -> dots.c -> c_n) D(c_n,-) ⊠ (X c_0 ⊗ partial C_n) -> ⨿ ... D(c_n,-) ⊠ (X c_0 ⊗ C_n)$ 得（遍历非退化单形），再由假设是投射上纤维化。

(b)：先看 $pi nu = "id"_(X(d))$；因 $D\/d$ 有终对象，存在 $nu pi$ 与 $Y_bullet(d)$ 恒等间单纯同伦，即 $X(d)$ 是 $Y_bullet(d)$ 单纯形变收缩（收缩不对 $d$ 自然）。证单纯同伦通过 $|dot|_C$ 给出 $cal(E)$ 中左同伦。对单纯集 $K$ 与单纯对象 $Z_bullet in cal(E)$，记 $K ⊠ Z_bullet$ 为 $(K ⊠ Z_bullet)_n = K_n ⊠ Z_n$；单纯同伦可看作 $"s"cal(E)$ 中映射 $Delta[1] ⊠ Y_bullet(d) -> Y_bullet(d)$，需证其实现是 $cal(E)$ 中弱等价。一般对 Reedy 上纤维单纯对象 $Z_bullet$，证投影 $Delta[1] ⊠ Z_bullet -> Delta[0] ⊠ Z_bullet ≃ Z_bullet$ 经 $|dot|_C$ 后弱等价（即 $|Delta[1] ⊠ Z_bullet|_C$ 是 $|Z_bullet|_C$ 的柱体）。先看 $Z_bullet = Delta[n] ⊠ E$（$E$ 上纤维）：$|Delta[n] ⊠ E|_C ≃ C_n ⊗ E ->^≃ C_0 ⊗ E ->^≃ E$（例 10.24 与条件 (2)）；又 $|Delta[1] ⊠ (Delta[n] ⊠ E)|_C ≃ |(Delta[1] times Delta[n]) ⊠ E|_C ≃ lim_(arrow.r,sigma) C_(n+1) ⊗ E$（$sigma$ 遍历洗牌 $[n+1] -> [1] times [n]$）；对 $C$ 的条件 (2) 与对洗牌归纳得 $lim_(arrow.r,sigma) C_(n+1) ⊗ E -> C_0 ⊗ E -> E$ 弱等价。一般 Reedy 上纤维 $Z_bullet$ 对骨架 $"sk"_n Z$ 归纳：$"sk"_0 Z = Delta[0] ⊠ Z_0$，$"sk"_n Z$ 由 $"sk"_(n-1) Z$ 沿推出 $(partial Delta[n] ⊠ Z_n) union_(Delta[n] ⊠ "deg"(Z)_n) ...$（左上沿 $partial Delta[n] ⊠ "deg"(Z)_n$ 推出）得；左竖是 Reedy 上纤维化；由推论 7.50 与立方体引理 7.51 从 $"sk"_(n-1) Z$ 归纳到 $"sk"_n Z$（左下用 $Delta[n] ⊠ Z_n$ 的先前论证）。

#sec("10.6　Quillen 定理 B 的一个版本")

对范畴 $C$ 与单纯图表 $f : C -> "sSets"$，由上一节结果，同伦余极限可描述为双单纯集 $h(f)$ 的对角线，$(p,q)$-单形为 $h(f)_(p,q) = ⨿_(c_0 -> dots.c -> c_p) f(c_0)_q$（余积沿 $N C$ 的 $p$-单形指标）。特别有显然投影 $pi : "hocolim"_C f -> N C$。$pi$ 在顶点 $c in C$ 上的纤维正是单纯集 $f(c)$，故可视 $pi$ 为编码 $C$ 上单纯集族的纤维化类对象。

#prop("10.35", [
设对每个 $C$ 中态射 $alpha : c -> d$，$f(alpha)$ 是单纯集弱同伦等价。则存在从 $f(c)$ 到 $pi$ 在 $c$ 处同伦纤维的自然弱同伦等价。
])

#pf([
把 $c : Delta[0] -> N C$ 分解为同伦可缩 $i : Delta[0] -> U$ 后接 Kan 纤维化 $p : U -> N C$。考虑拉回方形 $f(c) -> "hofib"_c(pi)$、$f(c) -> "hocolim"_C f$、$U -> N C$、$"hocolim"_C f -> N C$（$pi, i$）；右方形由引理 7.51 对偶是同伦拉回，故左上确为同伦纤维模型。$i$ 是 $N C$ 上角包含 $Lambda_k[n] -> Delta[n]$ 推出版（超限）复合，故 $f(c) -> "hofib"_c(pi)$ 是形如 $Lambda_k[n] times_(N C) "hocolim"_C f -> Delta[n] times_(N C) "hocolim"_C f$ 的推出的复合；只需每映射是 Kan–Quillen 平凡上纤维化：显然单态射，证弱同伦等价。余定义域是双单纯集对角线（$(p,q)$-单形 $⨿_(k_0 -> dots.c -> k_p) f(sigma(k_0))_q$，不交遍 $Delta[n]$ 的 $p$-单形，$sigma : Delta[n] -> N C$ 为所在 $n$-单形）；定义域类似但 $p$-单形只在角 $Lambda_k[n]$ 中。$[n]$ 中 $0 <= k_0$ 诱导的 $f(sigma(0)) -> f(sigma(k_0))$ 按假设是弱同伦等价；取对角线并应用推论 10.27，得该映射弱等价于 $Lambda_k[n] times f(sigma(0)) -> Delta[n] times f(sigma(0))$，后者同伦可缩。
])

可推广到单纯范畴 $C$ 与单纯函子 $f : C -> "sSets"$（由单纯集族 ${f(c)}$ 连同映射 $f_(c,d) : C(c,d) times f(c) -> f(d)$ 描述，或系统普通函子 $f_p : C_p -> "Sets"$ 与单纯结构相容；对每个 $alpha : Delta[p] -> C(c,d)$ 得 $alpha^* : Delta[p] times f(c) -> f(d)$）。称 $C$ 经由 $f$ 以弱等价作用，若每个这些映射是弱同伦等价（只需 $p = 0$，因 $Delta[0] -> Delta[p]$ 弱等价）。如前定义双单纯集 $h(f)$，$(p,q)$-单形为偶对 $(c_0 -> dots.c -> c_p) in N(C_q)_p$、$x in f(c_0)_q$；令 $"hocolim"_C f = delta^* h(f)$（等价地 $("hocolim"_C(f_p))_q$ 的对角线）。有自然投影 $pi : "hocolim"_C f -> delta^* N C$（$N C$ 为双单纯集 $(N C)_(p,q) = N(C_p)_q$）。

#prop("10.36", [
设 $f : C -> "sSets"$ 是单纯函子且 $C$ 以弱等价作用。则存在 $f(c)$ 到 $pi$ 在 $c$ 处同伦纤维的自然弱同伦等价。
])

#pf([
类似命题 10.35，只需证对每个 $sigma : Delta[n] -> delta^* N C$ 与角 $Lambda_k[n]$，$Lambda_k[n] times_(delta^* N C) "hocolim"_C f -> Delta[n] times_(delta^* N C) "hocolim"_C f$ 弱同伦等价。对单纯形 $Delta[n]$，伴随 $(delta_!, delta^*)$ 的单位正是对角映射 $Delta[n] -> delta^* delta_! Delta[n] = Delta[n] times Delta[n]$；此映射有由偏序映射 $[n] times [n] -> [n] : (a,b) |-> max(a,b)$ 诱导的收缩，且此收缩表明角包含 $Lambda_k[n] -> Delta[n]$ 是映射 $delta^* delta_! Lambda_k[n] -> delta^* delta_! Delta[n]$ 的收缩。故只需证相应双单纯集映射 $delta_! Lambda_k[n] times_(N C) h(f) -> delta_! Delta[n] times_(N C) h(f)$ 经 $delta^*$ 后弱同伦等价。给定 $sigma : Delta[n] -> delta^* N C$ 对应 $C_n$ 中态射串 $sigma(0) -> dots.c -> sigma(n)$，余定义域的 $(p,q)$-单形是三元组 $([p] ->^alpha [n], [q] ->^beta [n], x in f(sigma(alpha(0)))_q)$；定义域类似但 $alpha,beta$ 经角 $Lambda_k[n]$ 分解。$f$ 以弱等价作用保证“作用映射” $f_* : delta_! Delta[n] times f(sigma(0)) -> delta_! Delta[n] times_(N C) h(f)$ 固定 $p$ 时弱同伦等价，故经 $delta^*$ 后也；把 $Delta[n]$ 换为 $Lambda_k[n]$ 同样，最终只需证 $delta_! Lambda_k[n] times f(sigma(0)) -> delta_! Delta[n] times f(sigma(0))$ 取对角线后弱等价；显然因 $delta^* delta_! Lambda_k[n]$ 与 $delta^* delta_! Delta[n]$ 都弱可缩。
])

#thm("10.37", [
（Quillen 定理 B）设 $f : C -> D$ 是单纯范畴间函子。若 $D$ 通过图表 $delta^* N(f\/-)$ 以弱等价作用，则存在 $delta^* N(f\/d)$ 与 $delta^* N f : delta^* N C -> delta^* N D$ 在 $d$ 处同伦纤维间的自然弱同伦等价。
])

#pf([
定义三单纯集 $C\/\/D$，$(p,q,r)$-单形是单纯形偶对 $(c_0 -> dots.c -> c_p) in N(C_r)_p$、$(f(c_p) -> d_0 -> dots.c -> d_q) in N(f(c_p)\/D_r)_q$。有自然映射 $N C_(p,r) <-^(pi_1) (C\/\/D)_(p,q,r) ->^(pi_2) N D_(q,r)$ 投影两因子。注意 $pi_1$ 可写为 $⨿_(c_0 -> dots.c -> c_p) N(f(c_p)\/D_r)_q -> ⨿_(c_0 -> dots.c -> c_p) Delta[0]$（余积沿 $N C_r$ 的 $p$-单形）；固定 $c_p,r$，映射 $N(f(c_p)\/D_r) -> Delta[0]$ 是弱同伦等价（$f(c_p)\/D_r$ 有初对象），故 $pi_1$ 的对角线也弱同伦等价。$pi_2$ 可写为 $⨿_(d_0 -> dots.c -> d_q) N((f\/d_0)_r)_p -> ⨿_(d_0 -> dots.c -> d_q) Delta[0]$（余积沿 $N D_r$ 的 $q$-单形）；由此其对角的可重释为投影 $pi : "hocolim"_D delta^* N(f\/-) -> delta^* N D$。考虑图表 $delta^* N C -> delta^*(C\/\/D) -> "hocolim"_D delta^* N(f\/-)$、$delta^* N D -> delta^*(D\/\/D) -> delta^* N D$ 等（含 $delta^* N f, pi_1, pi, ≃, pi_1, pi_2$）；$D\/\/D$ 关于恒等函子构造，且 $pi_2 : delta^*(D\/\/D) -> delta^* N D$ 由 $pi_1$ 论证的显然变体是弱同伦等价。由图表，确定左竖同伦纤维等价于确定 $pi$ 的同伦纤维；命题 10.36 将其识别为 $delta^* N(f\/d)$。
])

#cor("10.38", [
（Quillen 定理 A）设 $f : C -> D$ 是单纯范畴间函子。若对每个 $d in D$，$delta^* N(f\/d)$ 弱可缩，则 $f$ 诱导神经弱同伦等价 $delta^* N C -> delta^* N D$。
])

#heading(level: 2, numbering: none, outlined: true, bookmarked: true)[历史注记]

Reedy 推广 Bousfield–Kan 对单纯空间的工作，证明模型范畴中单纯对象带现称 Reedy 模型结构；其证明中使用的 Δ 性质引出 Reedy 范畴概念。Reedy 工作 [127] 未发表，叙述见 Hovey [88]、Hirschhorn [84] 书。为包括对象有非平凡自同构的范畴（如 Ω 与 Segal 范畴 Γ），[18] 引入“广义 Reedy 范畴”并证明此语境模型结构存在；对 Γ-空间，此结构已见于 Bousfield–Friedlander [31]。本书对这一更一般概念径称“Reedy 范畴”。同伦余极限模型由 Bousfield–Kan [32] 描述。Quillen 定理 B 第一版见其代数 K-理论工作 [126]；随后文献出现多种推广，特别在 McDuff–Segal 群完备化定理 [113] 语境。
