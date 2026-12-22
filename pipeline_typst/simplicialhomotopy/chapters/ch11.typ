#import "../template.typ": *

#chapter-head("11", "映射空间与 Bousfield 局部化", "Mapping Spaces and Bousfield Localizations")

回忆 8.3 节：模型范畴 $cal(E)$ 的左 Bousfield 局部化是同一范畴上另一模型结构，弱等价更多但上纤维化相同。已见例子包括 Kan–Quillen 模型结构作为单纯集范畴模型结构的局部化，以及树状集范畴上的各种模型结构。下一章需要从“基本”模型结构与希望变为弱等价的映射集出发构造这种局部化的一般方法；本章建立此技术，先需任意模型范畴中“映射空间”的一般概念。

#sec("11.1　映射空间")

对模型范畴 $cal(E)$ 中对象 $X,Y$，定义映射空间 $"Map"_cal(E)(X,Y)$（语境清楚时记 $"Map"(X,Y)$）：它是单纯集，对 $X,Y$ 同伦函子化，尊重弱等价，且在同伦范畴函子意义下有自然同构
$ pi_0 "Map"_cal(E)(X,Y) ≃ "Ho"(cal(E))(X,Y). $
后面将给几种不同但弱等价的构造；严格说“映射空间”说法有点误导，更好说“映射空间的模型”（注记 11.8）。回忆常值函子 $"con" : cal(E) -> cal(E)^Delta$ 关于 Reedy 模型结构右 Quillen，而 $"con" : cal(E) -> cal(E)^(Delta^op)$ 左 Quillen；后者很少右 Quillen（例如需纤维对象对角线为纤维化）。

#defn("11.1", [
$X in cal(E)$ 的单纯消解是 $"con"(X) -> b X_bullet$ 在 $cal(E)^(Delta^op)$（反变 Reedy 模型结构）中的纤维替换。对偶地，余单纯消解是 $q X_bullet -> "con"(X)$ 在 $cal(E)^Delta$（协变 Reedy 模型结构）中的上纤维替换。
])

#rem("11.2", [
(a) 由公理这些消解总存在；事实上可令 $"con"(X) -> b X_bullet$ 为平凡上纤维化、$q X_bullet -> "con"(X)$ 为平凡纤维化（定义只要求弱等价）。(b) 余单纯消解 $q X_bullet -> "con"(X)$ 特别含 $X$ 的上纤维替换 $q X_0 ->^"∼" X$；反之若 $X_c -> X$ 是 $X$ 上纤维替换，可构造 $q X_bullet$ 使 $q X_0 = X_c$；特别若 $X$ 已上纤维，可取 $q X_0 = X$。单纯消解对偶。(c) 若 $X -> Y$ 弱等价，$X$ 的任何余单纯消解也是 $Y$ 的；反之对任意 $X -> Y$ 与 $q X_bullet -> "con"(X)$，由 $cal(E)^Delta$ 分解公理得 $Y$ 的余单纯消解与交换方形 $q X_bullet -> "con"(X)$、$q Y_bullet -> "con"(Y)$；若 $X -> Y$ 弱等价则 $q X_bullet -> q Y_bullet$ 也弱等价；单纯消解对偶。
])

对余单纯对象 $C_bullet in cal(E)$，如标准拓扑单形，记 $partial C_n$ 为所有非恒等单射 $[k] -> [n]$ 对应 $C_k$ 之余极限；类似 $Lambda_i C_n -> C_n$ 为遗漏某个 $j != i$ 的单射对应 $C_k$ 之余极限。若 $C_bullet$ Reedy 上纤维，则由命题 10.11(i) 对偶，$Lambda_i C_n -> C_n$ 是上纤维化。

#lemma("11.3", [
(a) 设 $C_bullet$ 是 $cal(E)$ 中 Reedy 上纤维余单纯对象；若所有余单纯结构映射 $alpha^* : C_m -> C_n$ 弱等价，则 $Lambda_i C_n -> C_n$（$n > 0$、$0 <= i <= n$）是平凡上纤维化。(b) 对偶地，对 Reedy 纤维单纯对象 $Y_bullet$ 且所有结构映射弱等价时，$Y_n -> Y(Lambda_i[n])$（$0 <= i <= n$）是平凡纤维化。
])

#pf([
证 (a)。对 $n > 0$、$k <= n$ 归纳证前 $k+1$ 个面（省略 $partial_i$）之并给出平凡上纤维化 $union_(i,j <= k) C_(n-1) union_(partial_j) C_(n-1) -> C_n$。$n = 1$ 是 $C_0 -> C_1$ 之一，按假设平凡上纤维化。设对所有更小 $n$ 已证，固定 $n$ 对 $k$ 归纳，用方形 $union_(i,j <= k-1) C_(n-2) -> C_(n-1)$、$... -> union_(i,j <= k-1) C_(n-1)$、$... -> union_(i,j <= k) C_(n-1)$、$C_(n-1) -> C_n$（$partial_k$、$union partial_j$）是推出；顶水平由归纳平凡上纤维化故底也；三选二与 $k$ 归纳假设得斜映射弱等价。
])

#prop("11.4", [
(a) 设 $q A_bullet$ 是 $A in cal(E)$ 的余单纯消解。若 $X -> Y$ 是 $cal(E)$ 中（平凡）纤维化，则 $cal(E)(q A_bullet, X) -> cal(E)(q A_bullet, Y)$ 是单纯集间（平凡）Kan 纤维化。(b) 对偶地，设 $b X_bullet$ 是 $X$ 的单纯消解。若 $A -> B$ 是（平凡）上纤维化，则 $cal(E)(B, b X_bullet) -> cal(E)(A, b X_bullet)$ 是（平凡）Kan 纤维化。
])

#pf([
只证 (a)。单纯集方形 $partial Delta[n] -> cal(E)(q A_bullet,X)$、$partial Delta[n] -> Delta[n]$、$... -> cal(E)(q A_bullet,Y)$、$Delta[n] -> ...$ 的提升问题等价于 $cal(E)$ 中方形 $partial q A_n -> X$、$partial q A_n -> q A_n$、$X -> Y$、$q A_n -> Y$；故平凡纤维化情形显然。纤维化情形类似，以 $Lambda_i[n]$、$Lambda_i q A_n$ 替换 $partial Delta[n]$、$partial q A_n$，用引理 11.3 的 $Lambda_i q A_n -> q A_n$ 平凡上纤维化。
])

#cor("11.5", [
(a) 设 $q A_bullet$ 是 A 的余单纯消解，则纤维对象间弱等价 $X -> Y$ 诱导 Kan 复形弱等价 $cal(E)(q A_bullet,X) -> cal(E)(q A_bullet,Y)$。(b) 对偶地，$b X_bullet$ 是 $X$ 的单纯消解，则上纤维对象间弱等价 $A -> B$ 诱导 Kan 复形弱等价 $cal(E)(B,b X_bullet) -> cal(E)(A,b X_bullet)$。
])

#cor("11.6", [
设 $q A_bullet$ 是 A 的余单纯消解，$b X_bullet$ 是 $X$ 的单纯消解，则有单纯集弱等价 $cal(E)(q A_0, b X_bullet) ->^"∼" delta^* cal(E)(q A_bullet, b X_bullet) <-^"∼" cal(E)(q A_bullet, b X_0)$，其中 $delta^*$ 为双单纯集对角线（例 10.26）。
])

#pf([
把 $cal(E)(q A_bullet,b X_0)$ 视为第二坐标常值的双单纯集（$(p,q)$-单形 $cal(E)(q A_p,b X_0)$）。右边映射来自双单纯集映射 $cal(E)(q A_p,b X_0) -> cal(E)(q A_p,b X_q)$；由单纯消解定义，$b X_0 -> b X_q$ 的退化映射都是弱等价；故固定 $q$，命题 11.4 得 $cal(E)(q A_bullet,b X_0) -> cal(E)(q A_bullet,b X_q)$ 是单纯集弱等价；由推论 10.27 得对角线上弱等价，即右边映射。左边映射类似。
])

#defn("11.7", [
对模型范畴 $cal(E)$ 中对象 $A,X$，映射空间 $"Map"_cal(E)(A,X)$ 是与上一推论中三个单纯集都弱等价的单纯集。这样的具体选择称“映射空间的一个模型”。
])

#rem("11.8", [
(a) 定义中记号不特指某对象，但实践中一般用具体模型，例如取 $X$ 纤维替换 $X -> X_f$ 与方便余单纯消解 $q A_bullet -> A$，把 $"Map"_cal(E)(A,X)$ 解释为 Kan 复形 $cal(E)(q A_bullet,X_f)$；有时也需“模型无关”陈述（如下命题 11.9）。(b) 若 A 上纤维、$X$ 纤维，可取 $q A_0 = A$、$b X_0 = X$，此时模型顶点集恰为 $cal(E)(A,X)$。(c) 总可选模型使 $A -> B$、$Y -> X$ 诱导 $"Map"(B,Y) -> "Map"(A,Y) times_"Map"(A,X) "Map"(B,X)$ 是 Kan 复形间 Kan 纤维化，且在 $A -> B$ 或 $Y -> X$ 弱等价时为平凡纤维化：必要时替以弱等价映射，设 $A -> B$ 上纤维对象间上纤维化、$Y -> X$ 纤维对象间纤维化；选单纯消解适合方形 $"con"(Y) -> b Y_bullet$、$"con"(X) -> b X_bullet$ 且 $b Y_bullet -> b X_bullet$ 是 Reedy 纤维对象间 Reedy 纤维化；提升问题左边对应右边图表中 $A -> b Y_n$、$B -> b Y(partial Delta[n]) times_(b X(partial Delta[n])) b X_n$ 等；最右映射因 Reedy 纤维化而是 $cal(E)$ 纤维化，故 $A -> B$ 平凡上纤维化时有提升；其他情形类似。
])

#prop("11.9", [
对模型范畴 $cal(E)$ 中对象 $A,X$，有同构 $pi_0 "Map"_cal(E)(A,X) ≃ "Ho"(cal(E))(A,X)$。
])

#pf([
断言与模型选择无关。可设 A 上纤维、$X$ 纤维。若 $b X_bullet$ 是 $X$ 单纯消解，映射 $b X_0 ->^(s_0) b X_1 ->^((d_0,d_1)) b X_0 times b X_0$ 给出 $b X_0$ 的路径对象，故 $pi_0 cal(E)(A,b X_bullet)$ 恰为从 A 到 $b X_0$ 的（右）同伦类集，得结论。
])

#cor("11.10", [
模型范畴 $cal(E)$ 中 $A -> B$ 是弱等价当且仅当对每个 $X in cal(E)$，$"Map"_cal(E)(B,X) -> "Map"_cal(E)(A,X)$ 是单纯集弱等价。
])

#pf([
若 $A -> B$ 弱等价，由推论 11.5。反之若对所有 $X$ 为等价，由命题 11.9 得 $A -> B$ 在 $"Ho"(cal(E))$ 中像为同构，由注记 7.32 它是弱等价。
])

Quillen 伴随 $f_! : cal(E) ⇄ cal(F) : f^*$ 通过取导出函子诱导同伦范畴伴随 $L f_! : "Ho"(cal(E)) ⇄ "Ho"(cal(F)) : R f^*$；特别由命题 11.9 得双射 $pi_0 "Map"_cal(F)(L f_! E,F) ≃ pi_0 "Map"_cal(E)(E,R f^* F)$。下面提升为映射空间弱等价：

#prop("11.11", [
设 $f_! : cal(E) ⇄ cal(F) : f^*$ 是 Quillen 对。则对 $E in cal(E)$、$F in cal(F)$ 有单纯集弱等价 $"Map"_cal(F)(L f_! E,F) ≃ "Map"_cal(E)(E,R f^* F)$。
])

#pf([
可设 $E$ 上纤维、$F$ 纤维。若 $q E_bullet$ 是 $cal(E)^Delta$ 中 $E$ 的余单纯消解，则 $f_! q E_bullet$ 是 $cal(F)^Delta$ 中 $f_! E$ 的余单纯消解；结论由双射 $cal(F)(f_! q E_bullet,F) ≃ cal(E)(q E_bullet,f^* F)$ 立即推出。
])

#cor("11.12", [
(1) 若 $f_! : cal(E) ⇄ cal(F) : f^*$ 是 Quillen 等价，则对 $cal(E)$ 中任意 $A,X$，$"Map"_cal(E)(A,X) -> "Map"_cal(F)(L f_! A,L f_! X)$ 是单纯集弱等价（对 $cal(F)$ 中对象应用 $R f^*$ 类似）。(2) 若 $f_! : cal(E) ⇄ cal(F) : f^*$ 是左 Bousfield 局部化（8.3 节末），则对 $cal(F)$ 中 $B,Y$，$ "Map"_cal(F)(B,Y) -> "Map"_cal(E)(R f^* B,R f^* Y)$ 是单纯集弱等价；故 $R f^*$ 同伦全忠实。
])

切片范畴映射空间：设 $cal(E)$ 模型范畴、$A in cal(E)$，切片范畴 $A\/cal(E)$ 仍是模型范畴。对对象 $f : A -> X$、$g : A -> Y$，记 $"Map"_A(X,Y)$ 为 $A\/cal(E)$ 中映射空间，$"Map"(X,Y)$ 为 $cal(E)$ 中映射空间。

#prop("11.13", [
设 A 是 $cal(E)$ 中上纤维对象，$f,g$ 如上。则有单纯集同伦拉回方形 $"Map"_A(X,Y) -> "Map"(X,Y)$、$"Map"_A(X,Y) -> Delta[0]$、$"Map"(X,Y) -> "Map"(A,Y)$、$Delta[0] -> "Map"(A,Y)$（$g$）。
])

#pf([
不妨设 $f : A -> X$ 是上纤维化（特别 $X$ 上纤维）。固定 $Y$ 的单纯消解 $Y -> b Y_bullet$，它与 $g : A -> Y$ 前复合也给出 $A\/cal(E)$ 中消解。有拉回方形 $(A\/cal(E))(X,b Y_bullet) -> cal(E)(X,b Y_bullet)$、$... -> Delta[0]$、$cal(E)(X,b Y_bullet) -> cal(E)(A,b Y_bullet)$、$Delta[0] -> cal(E)(A,b Y_bullet)$（$g$）。这些单纯集是命题中模型的模型；且都是 Kan 复形，右映射由命题 11.4 是 Kan 纤维化；故方形由引理 7.51 对偶也是同伦拉回。
])

#sec("11.2　映射空间的常见模型")

先给一般构造：设 $cal(E)$ 有张量积 $ - ⊗ - : cal(E) times cal(E) -> cal(E)$ 对各变量分别保持余极限、有单位 1、满足推出-乘积性质且 1 上纤维。设 $C_bullet$ 是 1 的余单纯消解。由 1 上纤维性，弱等价 $C_bullet ->^"∼" 1$ 与任意上纤维对象 A 张量仍保持；故对任意上纤维 A，$C_bullet ⊗ A -> "con"(1 ⊗ A) ≃ "con"(A)$ 是 A 的余单纯消解。若与 $C_n$ 张量有右伴随 $"Hom"(C_n,-)$，则对偶地 $"Hom"(C_bullet,X)$ 是任意纤维对象 $X$ 的单纯消解。

#ex("11.14", [
（单纯集）(a) 取 $"sSets"$ 的 Kan–Quillen 模型结构。可表对象 $Delta[n]$ 构成终对象 $Delta[0]$ 的余单纯消解 $Delta^bullet$（因所有 $Delta[n]$ 弱可缩）。每单纯集上纤维，故 $q A_n := Delta[n] times A$ 是任意单纯集 A 的余单纯消解。于是对纤维对象（Kan 复形）$X$，映射空间模型为 $"Map"(A,X)_n = "sSets"(Delta[n] times A, X) = (X^A)_n$；即通常指数 $X^A$ 是映射空间模型。

(b) 范畴模型结构：设 $J[n]$ 是对象 ${0,...,n}$ 间任意两对象恰有一个同构的广群神经（$J[1]$ 即常用 $J$）。则 $J^bullet$ 是终对象 $Delta[0] = J[0]$ 的余单纯消解，公式 $"Map"(A,X)_n = "sSets"(J[n] times A, X)$ 对任意单纯集 A 与纤维对象（∞-范畴）$X$ 有效，且 $"Map"(A,X)$ 是 Kan 复形，而 (a) 中 $X^A$ 一般只是 ∞-范畴。显然映射 $Delta[n] -> J[n]$ 给出 $"Map"(A,X) -> X^A$；因左边 Kan 复形，此映射经 $X^A$ 中最大 Kan 复形 $k(X^A)$ 分解，且 $"Map"(A,X) -> k(X^A)$ 是平凡纤维化：记 $Z = X^A$，只需证对任意 ∞-范畴 $Z$，$"sSets"(J^bullet,Z) -> "sSets"(Delta^bullet,k Z) = k Z$ 是平凡纤维化；左边可识别为 $"sSets"(J^bullet,k Z)$，故只需对任意 Kan 复形 $K$ 证 $"sSets"(J^bullet,K) -> "sSets"(Delta^bullet,K)$ 是平凡纤维化；由 $Delta[n] -> J[n]$ 是 Kan–Quillen 平凡上纤维化得。故 $k(X^A)$ 是 Joyal 模型结构下映射空间的另一模型。

(c) $n > 0$ 时 $J[n]$ 有无穷多非退化单形。存在更小余单纯消解 $Q^bullet$ 使每个 $Q_n$ 有限，取 $Q_0 = Delta[0]$。$Q_1$ 是强制两边 $(02)$、$(13)$ 退化所得的 $Delta[3]$ 商，即推出 $Delta[1] ⨿ Delta[1] -> Delta[3]$、$... -> Delta[0] ⨿ Delta[0]$、$Delta[3] -> Q_1$、$Delta[0] ⨿ Delta[0] -> Q_1$（$(02) ⨿ (13)$）；直观是 $[3]$ 的神经中对 $1 -> 2$ 强制左右逆的商。有自然映射 $Q_1 -> J[1] = J$，像为 $3$-单形 $0 -> 1 -> 0 -> 1$，它是范畴模型结构弱等价：只需证顶点包含 $Delta[0] -> Q_1$ 关于 ∞-范畴间范畴纤维化具有左提升性质；但 $Q_1$ 任一 $1$-单形在 ∞-范畴 $X$ 中的像显然是等价；由推论 5.53、5.54、8.17，交换图表 $Delta[0] -> Y$、$Delta[0] -> Q_1$、$Y -> X$、$Q_1 -> X$ 可经 Kan 纤维化 $k Y -> k X$ 分解，故只需证 $Delta[0] -> Q_1$ 是 Kan–Quillen 平凡上纤维化；显然因 $Q_1$ 弱可缩。一般取 $Q_n$ 为把范畴 $0 -> 1 -> dots.c -> n$ 的神经中每个箭头 $i -> i + 1$ 强制左右逆所得单纯集（对 $n = 3$ 如 $a_3,a_2,a_1,a_0$ 与 $b_3,b_2,b_1,b_0$，带 $*$ 箭头退化；形式上是 $Delta^(3n)$ 把图上各 $1$-单形坍缩为 $Delta[0]$ 副本的商：把 $Delta^(3n)$ 看作有向范畴 $a_0 -> dots.c -> a_n = 0 -> dots.c -> n = b_0 -> dots.c -> b_n$ 的神经，坍缩的 $1$-单形对应态射 $a_(n-i) -> i$ 与 $i -> b_(n-i)$）。如 $n = 1$ 有映射 $Delta^(3n) -> Q_n -> J[n]$，$Q_n -> J[n]$ 由 $Delta^(3n) -> J[n]$（非退化 $3n$-单形：$n$ 偶时 $0 -> 1 -> 0 -> dots.c -> 1 -> 0$，$n$ 奇时 $0 -> 1 -> 0 -> dots.c -> 0 -> 1$）经商分解；同样为范畴等价。故对任意 ∞-范畴 $X$ 与单纯集 A，$"Map"(A,X)_n := "sSets"(Q_n times A, X)$ 是范畴模型结构另一映射空间模型。
])

#ex("11.15", [
（单纯预层）对小范畴 $C$，考虑 $"sPSh"(C) = "sSets"^(C^op)$（投射模型结构）。有常值函子 $"con" : "sSets" -> "sPSh"(C)$。若 $C$ 有终对象，则 $"con"(X)$ 是终对象可表预层与 $X$ 之积，从而投射上纤维；此时 $C_n := "con"(Delta[n])$ 是 $"sPSh"(C)$ 终对象的余单纯消解。一般 $C$ 未必；但对上纤维单纯预层 $X$，$q X_n = "con"(Delta[n]) times X$ 是 $X$ 的余单纯消解（下面证）：需证 $ "con"(partial Delta[n]) times X -> "con"(Delta[n]) times X$ 是投射上纤维化。考虑使对任意单纯集单态射 $U -> V$，$"con"(U) times B union_("con"(V) times A) "con"(V) times B$ 是投射上纤维化的映射 $A -> B$ 类 $cal(A)$；只需证其饱和且含生成上纤维化；若 $A -> B$ 是形如 $"con"(partial Delta[n]) times C(-,c) -> "con"(Delta[n]) times C(-,c)$ 的生成投射上纤维化，则所论映射是 $"con"(U times Delta[n] union_(V times partial Delta[n])) times C(-,c) -> "con"(V times Delta[n]) times C(-,c)$，显然仍是上纤维化。于是对 A 上纤维、$Y$ 纤维，映射空间模型为 $"Map"(X,Y)_n := "sPSh"(C)("con"(Delta[n]) times X, Y)$。
])

#ex("11.16", [
（树状集）嵌入 $i_! : "sSets" -> "dSets"$ 对范畴模型结构/操作子模型结构、以及 Kan–Quillen/协变模型结构都是左 Quillen；故由例 11.14 经 $i_!$ 转移得树状集余单纯消解。若 A 正规树状集、$X$ 是 ∞-操作子，则操作子模型结构下 $"Map"^J(A,X)_n := "dSets"(i_! J[n] ⊗ A,X)$、$"Map"^Q(A,X)_n := "dSets"(i_! Q_n ⊗ A,X)$ 是 $"Map"(A,X)$ 模型。如单纯集情形，$"Map"^J(A,X)$ 自然等价于 ∞-范畴 $i^* underline("Hom")(A,X)$ 中最大 Kan 复形（$underline("Hom")(A,X)$ 为张量积伴随的树状集内 hom）。协变模型结构可用标准单形，得另一模型 $"Map"^Delta(A,X)_n := "dSets"(i_! Delta[n] ⊗ A,X)$（A 正规、$X$ 协变纤维即树状左 Kan 复形）。
])

#ex("11.17", [
（风筝）对树 $T$（视为可表树状集），操作子模型结构下有小而有的上纤维消解 $"kite"_0(T) -> "kite"_1(T) -> dots.c$：$"kite"_n(T)$ 是 $T$ 加长度 $n$ 的“退化尾”，定义为推出 $Delta[n] -> Delta[0]$、$Delta[n] -> [n] ∘ T$、$Delta[0] -> "kite"_n(T)$、$[n] ∘ T -> "kite"_n(T)$；其中 $[n] ∘ T$ 是把 $T$ 嫁接到线性树 $[n]$ 顶部的树，可视为 Ω 中 span $T <-^"root" eta ->^0 [n]$ 的推出。余单纯结构由视为 $[n] ∘ T$ 的商给出。若 $T$ 叶子标 $1,...,k$，易见 $"kite"_bullet(T)$ 是 $partial C_k \/"dSets"^Delta$ 中 Reedy 上纤维对象（映射 $partial C_k -> "kite"_bullet(T)$ 选出 $T$ 的叶子与根）；其为该切片范畴中 $T$ 的余单纯消解需验证每个投影 $"kite"_n(T) -> T$（把尾坍缩为一条边）是操作子等价：考虑树状集立方体（$[n] -> [0]$ 等，$Omega[T] union_eta Delta[n] -> Omega[[n] ∘ T]$ 等）；映射 $Omega[T] union_eta [n] -> Omega[[n] ∘ T]$（把 $[n]$ 嫁接到 $T$ 根）内同伦可缩；由立方体引理（推论 7.50、引理 7.51），$Omega[T] = Omega[T] union_eta Delta[0] -> "kite"_n(T)$ 是弱等价；它是投影 $"kite"_n(T) -> T$ 的截面，故投影也弱等价。
])

#ex("11.18", [
（运算空间）与 ∞-操作子 $X$ 中运算空间 $X(x_1,...,x_k;y)$（定义 9.42）密切相关：该单纯集由拉回 $X(x_1,...,x_k;y) -> "hom"(C_k,X)$、$... -> Delta[0]$、$"hom"(C_k,X) -> "hom"(partial C_k,X) = (i^*X)^(k+1)$、$Delta[0] -> (i^*X)^(k+1)$（$(x_1,...,x_k,y)$）定义；即其 $n$-单形是切片范畴 $partial C_k \/"dSets"$ 中映射 $C_k ⊗ Delta[n] union_(partial C_k ⊗ Delta[n]) partial C_k -> X$（$X$ 经把 $C_k$ 叶子送 $x_1,...,x_k$、根送 $y$ 的映射视为 $partial C_k$ 下对象）。断言 $X(x_1,...,x_k;y)$ 是模型范畴 $partial C_k \/"dSets"$ 中映射空间 $"Map"(C_k,X)$ 的模型（记 $"Map"_(partial C_k)(C_k,X)$）。由命题 11.13，它是 $"Map"(C_k,X) -> "Map"(partial C_k,X)$（均在 $"dSets"$ 中）在顶点 $(x_1,...,x_k,y)$ 上的同伦纤维。由例 11.16，可把 $"Map"(C_k,X)$ 识别为 ∞-范畴 $"hom"(C_k,X)$ 中最大 Kan 复形，$"Map"(partial C_k,X)$ 类似。故 $"Map"_(partial C_k)(C_k,X)$ 是方形 $k "hom"(C_k,X) -> "hom"(C_k,X)$、$k "hom"(partial C_k,X) -> "hom"(partial C_k,X)$ 左竖映射的同伦纤维；左竖由定理 6.51(a) 是 Kan 纤维化，故其实际纤维为同伦纤维模型；方形是拉回（由定理 6.51(b)：$"hom"(C_k,X)$ 的边是等价当且仅当把 $C_k$ 每个颜色送 $X$ 中等价），故左竖直纤维与右竖直纤维一致；后者正是 $X(x_1,...,x_k;y)$。这也表明可用风筝余单纯消解 $"kite"_bullet(C_k)$ 计算 $"Map"_(partial C_k)(C_k,X)$，所得空间弱等价于 $X(x_1,...,x_k;y)$。
])

#sec("11.3　左 Bousfield 局部化")

见前几章实例：模型范畴 $cal(E)$ 的左 Bousfield 局部化是同一范畴上 $cal(E)_"loc"$，上纤维化相同而弱等价更多（8.3 节末初论）。此时恒等函子定义 Quillen 对 $"id"_! : cal(E) ⇄ cal(E)_"loc" : "id"^*$，诱导同伦范畴伴随 $L "id"_! : "Ho"(cal(E)) ⇄ "Ho"(cal(E)_"loc") : R "id"^*$，余单位 $L "id"_! ∘ R "id"^* -> "id"$ 为同构；即右伴随 $R "id"^*$ 把 $"Ho"(cal(E)_"loc")$ 嵌入为 $"Ho"(cal(E))$ 的反射满子范畴。一般地，给定模型范畴 $cal(E)$ 与映射类 $lambda$，问能否通过强制 $lambda$ 中元素为弱等价构造左 Bousfield 局部化（并在适当意义普遍）。下一节给充分条件；本节引入术语并收集一般观察。

设 $cal(E)$ 上纤维生成、$lambda$ 是映射集。若 $A -> B$ in $lambda$，由分解公理可找方形 $A' -> A$、$B' -> B$（水平平凡纤维化，$A' -> B'$ 上纤维对象间上纤维化）；由三选二，要求 $A -> B$ 弱等价等同于要求 $A' -> B'$ 弱等价。故不妨设 $lambda$ 由上纤维对象间上纤维化组成。

#defn("11.19", [
$E in cal(E)$ 称 $lambda$-局部（语境清楚时简称局部），如果对任意 $lambda$ 中 $A -> B$，$"Map"_cal(E)(B,E) -> "Map"_cal(E)(A,E)$ 是单纯集弱等价。若 $E$ 还在 $cal(E)$ 中纤维，称 $lambda$-纤维。
])

#rem("11.20", [
许多作者要求定义中 $E$ 纤维；本书有时需考虑非纤维局部对象，故 $lambda$-局部性对弱等价不变。
])

对纤维对象 $E$，总可安排 $"Map"(B,E) -> "Map"(A,E)$ 为 Kan 复形间 Kan 纤维化，其顶点限制为集合映射 $cal(E)(B,E) -> cal(E)(A,E)$；于是 $E$ 是 $lambda$-纤维当且仅当对每个 $A -> B$ in $lambda$ 它是这些 Kan 复形间平凡纤维化。

#defn("11.21", [
设 $lambda$ 是上纤维生成模型范畴 $cal(E)$ 中上纤维对象间上纤维化集。关于 $lambda$ 的左 Bousfield 局部化（若存在）是同一底层范畴上模型结构 $cal(E)_lambda$，其特征为与 $cal(E)$ 有相同上纤维化且纤维对象恰为 $lambda$-纤维对象。
])

例：单纯集范畴 Kan–Quillen 模型结构是范畴模型结构关于角包含 $Lambda_k[n] -> Delta[n]$（$k = 0,n$）的左 Bousfield 局部化；树状集协变（相应 Picard）模型结构是操作子模型结构关于叶角包含（相应所有角包含）的左 Bousfield 局部化。基本性质：

#prop("11.22", [
$lambda$-纤维对象间映射在 $cal(E)_lambda$ 中弱等价（纤维化）当且仅当它在 $cal(E)$ 中弱等价（纤维化）。（即引理 8.49、8.50。）
])

#prop("11.23", [
若 $cal(E)_lambda$ 是左恰当模型范畴 $cal(E)$ 的左 Bousfield 局部化，则 $cal(E)_lambda$ 仍左恰当。
])

#pf([
考虑推出 $A -> C$、$A -> B$、$C -> D$、$B -> D$（$A -> B$ 上纤维化，$A -> C$ 是 $cal(E)_lambda$ 中弱等价）。把后者分解为 $A -> X -> C$（$A -> X$ 是 $cal(E)_lambda$ 中平凡上纤维化，$X -> C$ 是 $cal(E)_lambda$ 纤维化，故也是平凡纤维化从而 $cal(E)$ 中平凡纤维化）。则 $B -> D$ 分解为 $A -> X$ 的推出与（沿上纤维化的）$X -> C$ 在 $cal(E)$ 中弱等价的推出；$cal(E)$ 左恰当故后者也弱等价（在 $cal(E)$ 与 $cal(E)_lambda$ 中），故 $B -> D$ 是 $cal(E)_lambda$ 弱等价。
])

#prop("11.24", [
设 $cal(E)_lambda$ 是模型范畴 $cal(E)$ 关于上纤维对象间上纤维化集 $lambda$ 的左 Bousfield 局部化，$f_! : cal(E) ⇄ cal(F) : f^*$ 是 Quillen 对。则以下等价：(i) 该对通过 Quillen 对 $cal(E)_lambda ⇄ cal(F)$ 分解（图表 $cal(E) -> cal(E)_lambda$（$"id"_!$）、$cal(E)_lambda -> cal(F)$（$f_!$）与 $cal(E) -> cal(F)$（$f_!$））；(ii) $f^*$ 把 $cal(F)$ 中纤维对象送 $cal(E)$ 中 $lambda$-纤维对象；(iii) $f_!$ 把 $lambda$ 中映射送 $cal(F)$ 中弱等价。
])

#pf([
(i)$=>$(ii) 显然（$f^*$ 作为 $cal(F) -> cal(E)_lambda$ 保持纤维对象）。(ii)⇔(iii)：假设 (ii) 即对任意 $A -> B$ in $lambda$ 与 $cal(F)$ 中纤维对象 $F$，$"Map"_cal(E)(B,f^* F) -> "Map"_cal(E)(A,f^* F)$ 弱等价；由伴随等价于 $"Map"_cal(F)(f_! B,F) -> "Map"_cal(F)(f_! A,F)$ 弱等价，即 $f_!$ 把 $A -> B$ 送 $cal(F)$ 弱等价。最后 (ii)$=>$(i)：把 $f_!$ 视为 $cal(E)_lambda -> cal(F)$ 仍保持上纤维化（两模型上纤维化相同）；只需证 $f^*$ 保持纤维对象间纤维化（引理 8.42），由 (ii) 与引理 8.50 显然。
])

#sec("11.4　左 Bousfield 局部化的存在性")

本节 $cal(E)$ 上纤维生成（多设左恰当）。给定 $lambda$，存在性有多种一般集合论判据；本书给较受限但足够覆盖例子的一般结果。回忆若 $cal(R)$ Reedy 范畴，投影与 Reedy 模型结构是 $cal(E)^(cal(R)^op)$ 上两个弱等价相同的 Quillen 等价模型结构，投影上纤维化更少。

#prop("11.25", [
设 $cal(E)$ 模型范畴、$lambda$ 是使左 Bousfield 局部化 $cal(E)_lambda$ 存在的映射集。假设 $cal(E)'$ 是同一范畴上另一模型结构，上纤维化更少但弱等价相同，使恒等函子 $cal(E)' -> cal(E)$ 是左 Quillen 等价。则局部化 $cal(E)'_lambda$ 也存在且 $cal(E)'_lambda -> cal(E)_lambda$ 仍是左 Quillen 等价。
])

#pf([
可设 $lambda$ 由 $cal(E)'$ 中上纤维对象间上纤维化组成；记 $j_! : cal(E)' ⇄ cal(E) : j^*$ 为恒等给出的 Quillen 等价，$j_!,j^*$ 保持并探测任意对象间弱等价。定义 $cal(E)'_lambda$：弱等价取 $cal(E)_lambda$ 的，上纤维化取 $cal(E)'$ 的，纤维化取关于 $cal(E)'_lambda$ 平凡上纤维化有右提升性质的映射。验证 (M1–5)：前三条显然；分解为 $cal(E)'$ 中上纤维化后接关于所有上纤维化有右提升性质的映射（后者是 $cal(E)'$ 弱等价从而 $cal(E)'_lambda$ 弱等价）同 $cal(E)'$。另一分解：对 $X -> Y$ 先分解为 $cal(E)_lambda$ 中平凡上纤维化后接纤维化 $X -> V -> Y$，再把 $X -> V$ 分解为 $cal(E)'_lambda$ 中上纤维化后接平凡纤维化 $X -> W -> V$；$X -> W$ 是 $cal(E)'_lambda$ 弱等价（$X -> V$、$W -> V$ 是），且 $W -> Y$ 关于 $cal(E)'_lambda$ 所有平凡上纤维化有右提升性质（$W -> V$、$V -> Y$ 都有），故得所需分解。(M5) 一半由定义，另一半因 $cal(E)'_lambda$ 与 $cal(E)'$ 平凡纤维化相同：若 $Y -> X$ 是 $cal(E)'_lambda$ 纤维化且弱等价，分解为 $Y -> V$ 上纤维化后接关于所有上纤维化有右提升性质的 $V -> X$；$Y -> V$ 也弱等价，故 $Y -> X$ 关于 $Y -> V$ 有右提升性质，表明 $Y -> X$ 是 $V -> X$ 的收缩，从而也关于所有上纤维化有右提升性质。最后证 $cal(E)'_lambda$ 纤维对象当且仅当 $cal(E)'$ 纤维且 $lambda$-局部：取 $cal(E)'$ 中纤维且 $lambda$-局部 $X$，把它在 $cal(E)$ 中分解 $X -> 1$ 为平凡上纤维化 $f : X -> Y$ 后接纤维化 $Y -> 1$（$Y$ 是 $X$ 的 $cal(E)$ 纤维替换）；则 $X -> Y$ 是 $cal(E)'$ 纤维对象间弱等价，故 $Y$ 也 $lambda$-局部且 $cal(E)_lambda$ 纤维，从而 $cal(E)'_lambda$ 纤维。再如 Brown 引理把 $(1,f) : X -> X times Y$ 分解为 $X ->^u Z ->^((p,q)) X times Y$（$u$ 是 $cal(E)'$ 平凡上纤维化，$(p,q)$ 是 $cal(E)'$ 纤维化）；$u,p,q$ 在 $cal(E)'$ 都弱等价；$X$ 是 $cal(E)'$ 纤维故 $Z -> Y$ 是 $cal(E)'$ 纤维化从而平凡纤维化（也在 $cal(E)'_lambda$ 中平凡）；$Y$ 是 $cal(E)'_lambda$ 纤维故 $Z$ 也是；$X$ 是 $Z$ 的收缩故 $X$ 是 $cal(E)'_lambda$ 纤维。
])

#prop("11.26", [
设 $lambda$ 是左恰当模型范畴 $cal(E)$ 中上纤维对象间上纤维化集。记 $overline(lambda)$ 为使 $"Map"_cal(E)(B,X) -> "Map"_cal(E)(A,X)$ 对任意 $lambda$-纤维对象 $X$ 弱等价的上纤维化 $A -> B$ 的类。则 $overline(lambda)$ 饱和。
])

#pf([
对收缩封闭显然。固定 $lambda$-纤维 $X$，用模型 $"Map"_cal(E)(A,X) = cal(E)(A_c, b X_bullet)$（$A_c$ 是 A 上纤维替换，$b X_bullet$ 是 $X$ 单纯消解，$B$ 类似）。安排上纤维替换映射 $A_c -> B_c$ 为上纤维化，则 $A -> B in overline(lambda)$ 当且仅当 $"Map"(B,X) -> "Map"(A,X)$ 是单纯集平凡纤维化（命题 11.4）。由此易得对超限复合封闭。对推出：若左边方形是 $cal(E)$ 中推出 $A -> C$、$A -> B$、$C -> D$、$B -> D$，则右边方形 $cal(E)(D,b X_bullet) -> cal(E)(B,b X_bullet)$、$cal(E)(C,b X_bullet) -> cal(E)(A,b X_bullet)$ 是单纯集拉回；若右竖平凡纤维化则左竖也；故只需把推出方形提升为上纤维替换的推出方形：先用分解公理把 $C <- A -> B$ 提升为上纤维对象间上纤维化 $C' <- A' -> B'$（竖弱等价）；取顶行推出得立方体（底顶都是推出）；由引理 7.51 与左恰当性，$D' -> D$ 也弱等价。
])

#defn("11.27", [
若 $overline(lambda)$ 容许小对象论证，称 $lambda$ 可局部化（即 $overline(lambda)$ 是某映射集的饱和化，每个定义域适当“小”；本书例子中可取有限或可数；一般固定正则基数 $kappa$，要求定义域 $D$ 是 $kappa$-紧致即 $cal(E)(D,-)$ 保持 $kappa$-滤过余极限）。
])


#prop("11.28", [
设 $cal(E)$ 是左恰当上纤维生成模型范畴。若 $lambda$ 是可局部化映射集，则左 Bousfield 局部化 $cal(E)_lambda$ 存在。
])

#pf([
定义上纤维化与 $cal(E)$ 相同，弱等价为对每个 $lambda$-纤维 $X$，$ "Map"_cal(E)(B,X) -> "Map"_cal(E)(A,X)$ 是单纯集弱等价；特别 $cal(E)$ 弱等价也是 $cal(E)_lambda$ 弱等价。纤维化为关于平凡上纤维化（即 $overline(lambda)$ 中映射）有右提升性质的映射。(M1–3) 显然；(M5)：一为 $cal(E)$ 中上纤维化后接平凡纤维化，也给出 $cal(E)_lambda$ 所需；另一由 $overline(lambda)$ 小对象论证：任意映射分解为 $overline(lambda)$ 映射（平凡上纤维化）后接关于所有 $overline(lambda)$ 有右提升性质的映射（按定义是 $cal(E)_lambda$ 纤维化）。(M4) 一半由定义，另一半收缩论证。纤维对象：若 $X$ $cal(E)_lambda$ 纤维，则 $lambda$ 中 $A -> B$ 显然为 $cal(E)_lambda$ 平凡上纤维化，故 $"Map"_cal(E)_lambda(B,X) -> "Map"_cal(E)_lambda(A,X)$ 弱等价；由推论 11.12 把 $cal(E)_lambda$ 换为 $cal(E)$ 即得 $X$ $lambda$-纤维。反之若 $X$ $lambda$-纤维，证 $X -> 1$ 关于 $cal(E)_lambda$ 中上纤维化弱等价有右提升性质：$X$ 在 $cal(E)$ 中纤维，由引理 7.43 只需对上纤维对象间平凡上纤维化 $A -> B$ 验证；可选映射空间模型使 $"Map"_cal(E)(B,X) -> "Map"(A,X)$ 为平凡纤维化且顶点集为 $cal(E)(B,X)$、$cal(E)(A,X)$；平凡纤维化顶点上满，故给定 $A -> X$ 可提升到 $B -> X$。
])

#sec("11.5　可局部化的映射集")

设 $lambda$ 是左恰当模型范畴 $cal(E)$ 中上纤维对象间上纤维化集。要应用命题 11.28，需判别 $lambda$ 可局部化。本节给判据，覆盖本书左 Bousfield 局部化实例（及更多）。论证仿 8.1 节。设 $cal(E) = "Sets"^(C^op)$，$C$ 可数；单纯集、树状集范畴皆此类，且 $"s"cal(E) = cal(E)^(Delta^op)$ 也如此。$cal(E)$ 中对象称有限表示（简称有限），若可表为可表对象的有限余极限；可数对象类似。若 $K$ 有限且 $A_0 -> A_1 -> dots.c$ 是可数单态射序列，则任意 $K -> lim_(arrow.r,n) A_n$ 经某个 $A_n$ 分解。

#rem("11.29", [
本节一切以“有限”换为“$kappa$-小”、$kappa$-滤过余极限替代可数情形成立；预层范畴假设可放宽为“可表现”（预层范畴的某类局部化），但本书不用此一般性。
])

假设 $cal(E)$ 左恰当模型结构满足四性质：(1) 每上纤维化是单态射；且若 $X subset.eq A subset.eq Y$ 且 $X -> Y$ 上纤维化，则 $A -> Y$ 也是；(2) 上纤维化由有限对象间上纤维化集生成；(3) $X$ 纤维当且仅当 $X -> 1$ 关于有限对象间平凡上纤维化有右提升性质；(4) 若 A 有限上纤维，则有余单纯消解 $q A_bullet$ 每 $q A_n$ 有限；且对有限上纤维对象间上纤维化 $A -> B$，可安排相容映射 $q A_bullet -> q B_bullet$ 是 Reedy 上纤维化。所有有限对象间平凡上纤维化集可数；本书迄今模型结构皆满足上性质（可用足够大基数去 (4)，但例子中 (4) 易成立）。

#defn("11.30", [
态射 $X -> Y$ 称有限（可数），如果对每个 $c in C$ 与每个 $C(-,c) -> X$，拉回 $Y times_X C(-,c)$ 是有限（可数）对象。
])

#lemma("11.31", [
设 $X -> Y$ 可数。则存在分解 $X -> Z -> Y$ 为上纤维化后接平凡纤维化，且 $Z -> Y$ 仍可数。
])

#pf([
按小对象论证标准构造。把 $Y$ 写成有限对象 $Y_i$ 滤过余极限，令 $X_i = Y_i times_Y X$（可数）；只需对每个 $X_i -> Y_i$ 构造分解再取滤过余极限。故可设 $Y$ 有限、$X$ 可数；此时有限对象间生成上纤维化对应交换方形 $A -> X$、$A -> B$、$X -> Y$、$B -> Y$ 只有可数多；按小对象论证沿余积 $⨿ A -> X$、$⨿ B -> X'$ 取推出，$X'$ 仍可数；可数多次重复取余极限得所需分解。
])

#ex("11.32", [
若 $X -> Y$ 上纤维化，则折叠映射 $Y ⨿_X Y -> Y$ 可分解为上纤维化后接可数平凡纤维化，得 $Y$ 相对于 $X$ 的相对柱体 $Y ⨿_X Y -> C_X(Y) ->^"∼" Y$。
])

#defn("11.33", [
设 $lambda$ 是模型范畴 $cal(E)$ 中上纤维对象间上纤维化集。称 $lambda$ 具有可数逼近性质，如果对任意 $overline(lambda)$ 中上纤维化 $X -> Y$ 与交换方形 $A -> X$、$A -> B$、$X -> Y$、$B -> Y$（$A -> B$ 是可数对象间单态射），可延拓为方形 $A -> A'$、$A -> X$、$A' -> X$、$A -> B$、$B -> B'$、$A' -> B'$、$B -> Y$、$B' -> Y$，其中 $A',B'$ 仍可数、右方形是拉回、且 $A' -> B' in overline(lambda)$。
])

#prop("11.34", [
若 $lambda$ 具有可数逼近性质，则 $overline(lambda)$ 由可数对象间 $overline(lambda)$ 映射生成；特别（同构类只有集合多）$lambda$ 可局部化。
])

#pf([
证明同推论 8.15。设 $f : X -> Y in overline(lambda)$；可设 $X subset.eq Y$ 且 $f$ 为包含。把 $Y$ 中不属于 $X$ 的元素枚举 ${y_xi | xi < alpha}$（序数 $alpha$）；构造子预层序列 $X = M_0 subset.eq M_1 subset.eq dots.c subset.eq M_xi subset.eq M_(xi+1) subset.eq dots.c subset.eq Y$，每 $M_xi -> M_(xi+1) in overline(lambda)$，且 $zeta < xi$ 时 $y_zeta in M_xi$。极限序数取并；若 $M_xi$ 已定义，取可数子预层 $B subset.eq Y$ 含 $y_xi$（$C$ 可数保证存在），令 $A = B inter M_xi$；可数逼近性质给图表 $A -> A'$、$A -> M_xi$、$A' -> M_xi$、$A -> B$、$B -> B'$、$A' -> B'$、$M_xi -> Y$、$B' -> Y$，$A' -> B' in overline(lambda)$；令 $M_(xi+1) = B' union_(A') M_xi$ 为推出；则 $M_xi -> M_(xi+1)$ 在 $overline(lambda)$ 中（因 $A' -> B'$ 在），且 $M_(xi+1) -> Y$ 是单态射（方形是拉回），故由性质 (1) 是上纤维化，又 $M_xi -> Y$、$M_xi -> M_(xi+1)$ 在 $overline(lambda)$ 故 $M_(xi+1) -> Y$ 也在。
])

#prop("11.35", [
设 $cal(E)$ 满足性质 (1)–(4)，$lambda$ 是有限上纤维对象间上纤维化集。则 $lambda$ 具有可数逼近性质。
])

若 $X in cal(E)$，$X$ 的 $lambda$-纤维替换是 $overline(lambda)$ 中上纤维化 $X -> X_lambda$ 且 $X_lambda$ 是 $lambda$-纤维对象；可用小对象论证显式构造（强制 $X_lambda -> 1$ 关于有限对象间平凡上纤维化集以及 $q A_n union_(partial q A_n) partial q B_n -> q B_n$（$A -> B in lambda$，用性质 (4) 使其有限）有右提升性质）。此构造有显然性质：

#lemma("11.36", [
(a) 若 $X$ 可数，则其 $lambda$-纤维替换 $X_lambda$ 也可数。(b) 若 $X$ 任意且 $B subset.eq X_lambda$ 可数，则存在可数 $A subset.eq X$ 使 $B subset.eq A_lambda subset.eq X_lambda$。
])

#pf([
（命题 11.35）设 $i : X -> Y in overline(lambda)$，考虑图表 $A_0 -> X$、$A_0 -> B_0$、$X -> Y$、$B_0 -> Y$（$A_0,B_0$ 可数）。先设 $X,Y$ 上纤维。取 $lambda$-纤维替换图表 $X -> X_lambda$、$Y -> Y_lambda$（$i, i_lambda$）；$i_lambda$ 是上纤维且 $lambda$-纤维对象间 $overline(lambda)$ 中映射，故是形变收缩：存在收缩 $r_lambda : Y_lambda -> X_lambda$ 与同伦（可从恒等调到 $i_lambda r_lambda$，参数化于柱体 $Y_lambda union_(X_lambda) Y_lambda -> C_(X_lambda)(Y_lambda) ->^pi Y_lambda$，其中 $pi$ 可数态射）；记同伦 $h : C_(X_lambda)(Y_lambda) -> Y_lambda$。取可数 $A' subset.eq X_lambda$、$B' subset.eq Y_lambda$ 使 $A_0 subset.eq A'$、$B_0 subset.eq B'$，且 $r_h$ 限制为 $r : B' -> A'$、$h$ 限制为 $h : C_(B') -> B'$（$C_(B') = pi^(-1) B'$）；由引理 11.36 有可数 $A'' subset.eq X$、$B'' subset.eq Y$ 使 $A' subset.eq (A_lambda)''$、$B' subset.eq (B_lambda)''$、$A_0 subset.eq A''$、$B_0 subset.eq B''$。得图表 $A'_0 -> A'' -> X$、$A' -> (A'')_lambda -> X_lambda$、$B_0 -> B'' -> Y$、$B' -> (B'')_lambda -> Y_lambda$，其中前面最右两竖为形变收缩一部分，故属于 $overline(lambda)$。令 $B_1 = B''$、$A_1 = X inter B_1$（含 $A''$），以 $A_1,B_1$ 换 $A_0,B_0$ 重复；可数迭代得序列 $A_0 -> A_1 -> dots.c$、$B_0 -> B_1 -> dots.c$（$X,Y$ 下），其 $lambda$-纤维替换被形变收缩插值；表明 $lim_(arrow.r) (A_n)_lambda -> lim_(arrow.r) (B_n)_lambda in overline(lambda)$，故 $lim_(arrow.r) A_n -> lim_(arrow.r) B_n in overline(lambda)$；图表 $A_0 -> lim A_n -> X$、$B_0 -> lim B_n -> Y$ 给出可数逼近。一般上纤维情形：用引理 11.31 找图表 $b X -> X$、$b Y -> Y$（$b X,b Y$ 上纤维，水平平凡纤维化具有可数纤维），$b X -> b Y in overline(lambda)$；令 $b A_0 = p^(-1)(A_0)$、$b B_0 = q^(-1)(B_0)$，上述证得可数对象间映射 $b A_1 -> b B_1 in overline(lambda)$；取可数子预层 $A_1 subset.eq X$、$B_1 subset.eq Y$ 使 $b A_1 subset.eq p^(-1)(A_1)$、$b B_1 subset.eq q^(-1)(B_1)$；可数迭代得图表 $b A_1 -> p^(-1)(A_1) -> dots.c$、$b B_1 -> q^(-1)(B_1) -> dots.c$，每 $b A_n -> b B_n in overline(lambda)$；于是 $p^(-1)(union A_n) -> q^(-1)(union B_n)$ 也在，故 $union A_n -> union B_n$ 也在。由此一般情形归约到上纤维情形。
])

#thm("11.37", [
设 $cal(E) = "Sets"^(C^op)$ 是计数范畴 $C$ 上预层范畴，具有满足本节开头性质 (1)–(4) 的左恰当模型结构。则任意有限上纤维对象间上纤维化集 $lambda$ 可局部化；从而 $cal(E)$ 关于 $lambda$ 的左 Bousfield 局部化 $cal(E)_lambda$ 存在。
])

#heading(level: 2, numbering: none, outlined: true, bookmarked: true)[历史注记]

局部化（及密切相关的完备化）概念最早进入同伦理论是为理解空间的有理化与 $p$-完备化，早期参考有 Quillen [124]、Sullivan 讲义 [136]、Bousfield–Kan 书 [32]。关于一般同调理论的局部化由 Adams [1] 描述；存在性（稳定与不稳定同伦）由 Bousfield [29,28] 证明，对概念进一步发展至关重要。理论由 Bousfield [30] 与 Dror-Farjoun [56] 推广到关于空间间任意映射的局部化。模型范畴语境下局部化首次系统全面叙述见 Hirschhorn 书 [84]。本章对左 Bousfield 局部化作自包含处理，区分一般理论（11.3 节）与存在性问题；只在单纯预层范畴模型结构（上纤维化为单态射）的特例证明存在性，已足够本书目的；许多自然模型范畴与此形式密切相关（Dugger [49]）。
