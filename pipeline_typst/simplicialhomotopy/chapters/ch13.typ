#import "../template.typ": *

#chapter-head("13", "左纤维化与协变模型结构", "Left Fibrations and the Covariant Model Structure")

9.5 节引入了切片范畴 $"dSets"\/B$ 上的协变模型结构,表示“B-代数”的同伦理论(见 13.5 节)。本章首先对树状空间范畴在固定树状空间 $B$ 上的切片建立类似结构,并证明若 $B$ 是完备树状 Segal 空间,则 $"dSpaces"\/B$ 上协变模型结构与 $"dSets"\/B_0$ 上协变模型结构 Quillen 等价(命题 13.7)。13.3 节建立协变结构的“同伦不变性”:树状 Segal 空间间完备弱等价 $A -> B$ 诱导 $"dSpaces"\/A$ 与 $"dSpaces"\/B$ 上协变结构的 Quillen 等价;为在所述一般性下证明,需 13.2 节关于模型范畴单纯系统的离题讨论,以把 $"dSpaces"\/B$ 的协变结构与 $"dSets"\/B_n$($n >= 0$)上的结构联系。

本章主要目标是把左纤维化与操作子代数联系。若 $P$ 为单纯操作子,$P$-代数的同伦理论可由“投射模型结构”描述(13.4 节);13.5 节建立 $P$-代数范畴上此结构与切片 $"dSpaces"\/"NP"$ 上协变结构间的 Quillen 等价,给出包括 ∞-范畴上左纤维化的“拉直–非拉直等价”等推论(见下一章末 14.8 节)。

= 13.1 树状空间上的协变模型结构

固定树状空间 $B$。切片 $"dSpaces"\/B$ 从 $"dSpaces"$ 的 Reedy 与投射模型结构继承模型结构,记为 $"dSpaces"^R\/B$ 与 $"dSpaces"^P\/B$;协变模型结构是它们的左 Bousfield 局部化。树状集的左纤维化是关于内角与叶角有右提升性质的映射;等价地,是切片 $"dSets"\/B$ 上操作子模型结构关于树之叶包含的局部化中的纤维对象。对 $"dSpaces"\/B$ 中对象 $p: X -> B$、$q: Y -> B$,记它们之间的映射空间为 $"Map"_B(X,Y)$(隐含 $p,q$)。对树 $T$,记 $ℓ[T]$ 为按 $T$ 的叶索引的 $eta$ 副本之余积。

#defn("定义 13.1")[树状空间映射 $p: X -> B$ 称左拟纤维化,若对任意树 $T$ 与任意 $T -> B$,映射 $"Map"_B(T,X) -> "Map"_B(ℓ[T],X)$ 是弱同伦等价;即 $p$ 关于 $B$ 上叶包含 $ℓ[T] -> T$ 局部。若 $X -> B$ 还是树状空间 Reedy 纤维化(投射纤维化),称 Reedy 左纤维化(投射左纤维化)。]
#rem("注 13.2")[$"dSpaces"\/B$ 上 Reedy 与投射模型结构 Quillen 等价,映射空间同伦型相同,故左拟纤维化定义与所选结构无关。]

映射空间 $"Map"_B(X,Y)$ 可具体描述:若 $Y -> B$ 为 Reedy(投射)纤维化、$X$ Reedy(投射)余纤维,则可用余单纯消解 $X ⊠ Delta[bullet]$ 计算: $"Map"_B(X,Y)_n = ("dSpaces"\/B)(X ⊠ Delta[n], Y)$。即 $"Map"_B(X,Y)_n$ 是拉回 $"dSpaces"(X ⊠ Delta[n],Y) -> "dSpaces"(X ⊠ Delta[n],B)$ 与 $Delta[0]$,下映射取复合 $X ⊠ Delta[n] -> X -> B$。若 $B$ 本身 Reedy(投射)纤维,可改写为拉回 $"Map"(X,Y) -> "Map"(X,B)$ 与 $Delta[0]$,其中映射空间在 $"dSpaces"^R$($"dSpaces"^P$)中取;右映射为 Kan 纤维化(因 $Y -> B$ 纤维且 $X$ 余纤维)。定义 13.1 中的 $T, ℓ[T]$ 既 Reedy 又投射余纤维,故上述描述适用。

#prop("引理 13.3")[树状空间映射 $X -> B$ 是左拟纤维化当且仅当对每个树 $T$,方形 $X(T) -> B(T)$, $X(ℓ[T]) -> B(ℓ[T])$ 为同伦拉回。]
*证明* 不失一般可设 $X -> B$ Reedy 纤维。映射 $"Map"_B(T,X) -> "Map"_B(ℓ[T],X)$ 可认同为引理方形中水平映射在 $B(T)$ 指定顶点(即固定 $T -> B$)上纤维间的映射;水平映射为 Kan 纤维化,故这些纤维为同伦纤维;方形为同伦拉回当且仅当诱导的同伦纤维映射为弱同伦等价。□

*例 13.4* 设 $P$ 为单纯操作子, $"NP"$ 为相伴树状空间。对单纯 $P$-代数 A,逐单纯次数用例 3.20(h) 构造 $"NP"$ 上树状空间 $N(P,A)$: $N(P,A)(T)$ 的 $n$-单形由 $T$ 的边以 $P$ 的颜色、顶点以 $P$ 的运算标号以及按叶标号的 A 中 $n$-单形组成; $N(P,A) -> "NP"$ 为遗忘后者的投影。显然 $N(P,A)(T) -> N(P,A)(ℓ[T]) ×_("NP"(ℓ[T])) "NP"(T)$ 为同构,故是“严格”左纤维化。若各运算空间 $P(c_1,...,c_n;c)$ 为 Kan 复形,则 $"NP"(T) -> "NP"(ℓ[T])$ 为 Kan 纤维化($"NP"(ℓ[T])$ 离散);由引理 7.51(1) 与命题 8.67,方形 $N(P,A)(T) -> "NP"(T)$, $N(P,A)(ℓ[T]) -> "NP"(ℓ[T])$ 也为同伦拉回,由引理 13.3 得左拟纤维化。若各 $A_c$ 也是 Kan 复形,则甚至是投射左纤维化。一般(投射或 Reedy)左纤维化 $X -> "NP"$ 可解释为相干同伦意义下的 $P$-代数。

#prop("引理 13.5")[对树状空间间 Reedy 纤维化 $X -> B$,以下等价:(1) $X -> B$ 是 Reedy 左纤维化;(2) 对任意 $T$, $X(T) -> X(ℓ[T]) ×_(B(ℓ[T])) B(T)$ 是平凡纤维化;(3) 对任意 $T$ 及任意内角或叶角 $Lambda^x[T] -> T$, $X(T) -> X(Lambda^x[T]) ×_(B(Lambda^x[T])) B(T)$ 是单纯集平凡纤维化。]
*证明* 因 $X -> B$ Reedy 纤维,(2)(3) 中映射总是 Kan 纤维化。(1)$<=>$(2) 由引理 13.3 与引理 7.51 的同伦拉回条件;(2)$<=>$(3) 由命题 6.41($ℓ[T] -> T$ 在相应意义下“生成”叶 anodyne 类)。□

由定理 11.37, $"dSpaces"\/B$ 的 Reedy 模型结构关于叶包含 $ℓ[T] -> T$($T in Omega$)的左 Bousfield 局部化存在,称 Reedy 协变模型结构,记 $("dSpaces"^R\/B)^"cov"$。同样,命题 11.25 保证投射结构的相应局部化存在,记 $("dSpaces"^P\/B)^"cov"$,称投射协变模型结构。

#thm("定理 13.6")[$("dSpaces"^R\/B)^"cov"$ 的纤维对象是 Reedy 左纤维化 $X -> B$。若 $B$ 是树状 Segal 空间,则协变模型结构是 $"dSpaces"^("RS")\/B$ 的左 Bousfield 局部化;若 $B$ 还完备,则是 $"dSpaces"^("RSC")\/B$ 的左 Bousfield 局部化。]
*证明* $("dSpaces"^R\/B)^"cov"$ 的纤维对象是作为 $"dSpaces"^R\/B$ 对象纤维且关于 $ℓ[T] -> T$ 局部化的映射 $X -> B$,即 Reedy 左纤维化。当 $B$ 为树状 Segal 空间时,需验证每个 Reedy 左纤维化 $X -> B$ 作为 $"dSpaces"^("RS")\/B$ 对象纤维;后者纤维对象是 $"dSpaces"^("RS")$ 中纤维化 $X -> B$,由引理 8.50 恰为 $X$ 局部(即树状 Segal 空间)的 Reedy 纤维化。而 $X$ 是树状 Segal 空间由 $X -> B$ 与 $B -> *$ 都是内纤维化(即关于 $T ⊠ ∂Delta[n] ∪ Lambda^e[T] ⊠ Delta[n] -> T ⊠ Delta[n]$ 有右提升性质,参引理 13.5(3))立得。类似地,若 $B$ 完备,需证 $X$ 完备;$X -> B$ 关于所有 $i_!N ⊠ ∂Delta[n] ∪ i_!M ⊠ Delta[n] -> i_!N ⊠ Delta[n]$($M -> N$ 单纯集左 anodyne)有右提升性质,特别取 ${0} -> J$ 即得。□

#prop("命题 13.7")[设 $B$ 为树状完备 Segal 空间,相伴 ∞-操作子 $B_0$。则有 Quillen 等价 $("dSets"\/B_0)^"cov" ⇄ ("dSpaces"^R\/B)^"cov"$($ "dis"_!, "dis"^*$)。]
*证明* 由定理 13.6,可把 $("dSpaces"^R\/B)^"cov"$ 视作 $"dSpaces"^("RSC")\/B$ 的左 Bousfield 局部化。定理 12.22 的 Quillen 等价 $"dSets" ⇄ "dSpaces"^("RSC")$ 切片到 $B$ 给出 $"dSets"\/B_0 ⇄ "dSpaces"^("RSC")\/B$; $"dis"_!$ 把 $B_0$ 上局部化 $ℓ[T] -> T$ 送到 $B$ 上对应映射,诱导 $("dSets"\/B_0)^"cov" ⇄ ("dSpaces"^("RSC")\/B)^"cov"$。对完备 Segal 空间 $X$,首个 Quillen 等价给出 $"Map"_("dSpaces"^("RSC"))(T,X) ≃ "Map"_("dSets")(T,"dis"^* X)$,且对 $B$、$ℓ[T]$ 同样成立。故 $X -> B$ 关于 $ℓ[T] -> T$ 局部当且仅当 $X_0 -> B_0$ 局部,即 $"dis"^*$ 也检测局部对象,最后 Quillen 对实为 Quillen 等价。□

#prop("命题 13.8")[对 $"dSpaces"\/B$ 中 Reedy 左纤维化间的映射 $X -> Y$,以下等价:(1) 它是 $B$ 上协变等价;(2) 对每个顶点 $b in B(eta)_0$,纤维映射 $X_b -> Y_b$ 是 Kan 复形弱同伦等价;(3) 映射 $X(eta) -> Y(eta)$ 是 Kan 复形弱同伦等价。]
*证明* 由引理 8.49,局部化中局部对象间弱等价与原模型结构弱等价一致;即 Reedy 左纤维化间协变等价等同于 Reedy 弱等价(每个 $T$ 上 $X(T) -> Y(T)$ 弱等价)。故 (1)$=>$(3)。(2) 来自 Kan 纤维化 $X(eta) -> B(eta)$、$Y(eta) -> B(eta)$ 纤维的考虑,显然与 (3) 等价。证 (3)$=>$(1): $X -> B$、$Y -> B$ 为 Reedy 左纤维化时, $X(T) -> Y(T)$ 弱等价当且仅当 $X(ℓ[T]) ×_(B(ℓ[T])) B(T) -> Y(ℓ[T]) ×_(B(ℓ[T])) B(T)$ 弱等价;它是 $X(ℓ[T]) -> Y(ℓ[T])$ 沿 $B(T) -> B(ℓ[T])$ 的拉回,而 $B(ℓ[T])$ 是 $B(eta)$ 按 $T$ 的叶索引的积, $X,Y$ 类似;故只需 $X(eta) -> Y(eta)$ 是 $B(eta)$ 上 Kan 纤维化间弱等价,即 (3)。□

关于投射协变结构:固定投射纤维 $B$,取其 Reedy 纤维替代 $f: B -> B'$,考虑左 Quillen 函子复合 $"dSpaces"^P\/B ->^((f_!)) "dSpaces"^P\/B' ->^("id"_!) "dSpaces"^R\/B'$。因 $f$ 是投射纤维对象间弱等价, $f_!$ 是 Quillen 等价的一部分(例 8.47(i)); $"id"_!$ 显然也是 Quillen 等价。把 $"dSpaces"^P\/B$ 局部化到 $("dSpaces"^P\/B)^"cov"$ 并推前,得 $"dSpaces"^R\/B'$ 上 Reedy 协变结构。

#prop("命题 13.9")[伴随对 $("dSpaces"^P\/B)^"cov" ⇄ ("dSpaces"^R\/B')^"cov"$($f_!, f^*$) 是 Quillen 等价。]

= 13.2 模型范畴的单纯系统

范畴 $"dSpaces"$ 可认同为 $"dSets"^(Delta^op)$,因而带两个不同 Reedy 结构(分别关于 Ω 与 Δ)。对一般 $B$, $"dSpaces"\/B$ 并非直接是单纯对象范畴:只有常值 $B = "con"(B_0)$ 时有 $"dSpaces"\/B = ("dSets"\/B_0)^(Delta^op)$。需更灵活的 Reedy 模型结构观点。

#defn("定义 13.10")[模型范畴的单纯系统是模型范畴与左 Quillen 函子的 $Delta^op$-形图 $cal(E)_0 -> cal(E)_1 -> cal(E)_2 -> dots.c$,其单纯恒等式在相干自然同构意义下成立。]
#rem("注 13.11")[(1) 关键例子:若 $X_bullet$ 是模型范畴 $cal(E)$ 的单纯对象,则切片模型结构(或使单纯结构映射诱导的伴随仍为 Quillen 对的修改)给出单纯系统 $cal(E)\/X_0 -> cal(E)\/X_1 -> dots.c$。(2) 精确定义可用从 $Delta^op$ 到“模型范畴、左 Quillen 函子、自然同构”2-范畴的伪函子表述。(3) 记 $alpha: [m] -> [n]$ 诱导的 Quillen 对为 $cal(E)_n ⇄ cal(E)_m$($cal(E)(alpha)_!, cal(E)(alpha)^*$)。]

对单纯系统 $cal(E)_bullet$,构造其全化 $"Gamma"(cal(E)_bullet)$:对象为对 $(X, theta)$,其中 $X = {X_n}_(n >= 0)$, $X_n in cal(E)_n$, $theta$ 对每个 $alpha: [m] -> [n]$ 指派 $theta_alpha: X_n -> cal(E)(alpha)^*(X_m)$,要求对 $alpha$ 函子且与 $cal(E)_bullet$ 的相干同构相容(对 $alpha: [m] -> [n]$, $beta: [n] -> [l]$,图 $X_l -> cal(E)(beta)^*(X_n) -> cal(E)(beta)^* cal(E)(alpha)^*(X_m) ≃ cal(E)(beta alpha)^*(X_m)$ 交换)。由伴随,$theta_alpha$ 对应 $hat(theta)_alpha: cal(E)(alpha)_!(X_n) -> X_m$。两对象间态射 $f: (X,theta) -> (Y,tau)$ 是 $f_n: X_n -> Y_n$ 与结构相容的序列。

*例 13.12* 对模型范畴 $cal(E)$ 中单纯对象 $X_bullet$,$"Gamma"(cal(E)\/X_bullet)$ 可认同为 $"cal(E)"^(Delta^op)\/X$。

有显然遗忘函子 $phi^*: "Gamma"(cal(E)_bullet) -> product_(n >= 0) cal(E)_n$, $(X,theta) |-> {X_n}$;其左伴随 $phi_!$ 为 $phi_!(X)_n = ⨿_(beta: [n] -> [k]) cal(E)(beta)_!(X_k)$,伴随结构映射 $hat(theta)_alpha$ 由 $cal(E)(alpha)_!(phi_!(X)_n) -> phi_!(X)_m$ 把 $beta$ 的直和项经恒等送到 $gamma = beta alpha$ 的直和项。

#prop("命题 13.13")[$"Gamma"(cal(E)_bullet)$ 带模型结构,使 $product_(n >= 0) cal(E)_n ⇄ "Gamma"(cal(E)_bullet)$($phi_!, phi^*$) 为 Quillen 伴随且 $phi^*$ 检测纤维化与弱等价;各 $cal(E)_n$ 左恰当则此结构左恰当。]
*证明* 积带逐坐标模型结构;沿 $phi_!$, $phi^*$ 迁移即得(用 $phi^*$ 保余极限)。□

定义对象 $(X,theta)$ 的 $X(∂Delta[n]) = lim_(beta: [k] -> [n]) cal(E)(beta)^*(X_k)$(沿真单射)与 $"deg"(X)_n = lim_(sigma: [n] -> [k]) cal(E)(sigma)_!(X_k)$(沿满射); $theta$ 诱导 $"deg"(X)_n -> X_n -> X(∂Delta[n])$。称 $(X,theta) -> (Y,tau)$ 为 Reedy 纤维化,若每个 $n$ 上 $X_n -> X(∂Delta[n]) ×_(Y(∂Delta[n])) Y_n$ 是 $cal(E)_n$ 中纤维化;Reedy 上纤维化若 $"deg"(Y)_n ∪_("deg"(X)_n) X_n -> Y_n$ 是上纤维化。

#thm("定理 13.14")[上述 Reedy 纤维化与上纤维化构成 $"Gamma"(cal(E)_bullet)$ 上模型结构,弱等价与投射结构相同;恒等函子是从命题 13.13 投射结构到此 Reedy 结构的左 Quillen 等价;各 $cal(E)_n$ 左恰当则此结构左恰当。]

#prop("引理 13.15")[$"Gamma"(cal(E)_bullet)$ 中映射 $X -> Y$ 同时是 Reedy 纤维化与弱等价当且仅当每个 $n$ 上 $X_n -> X(∂Delta[n]) ×_(Y(∂Delta[n])) Y_n$ 是 $cal(E)_n$ 中平凡纤维化。]
*证明* 记 $cal(M)_n$ 为 $Delta\/[n]$ 中对象为单态射 $[k] -> [n]$ 的全子范畴,它是所有态射正的 Reedy 范畴。 $(X,theta)$ 给函子 $X^((n)): cal(M)_n^op -> cal(E)_n$: $X^((n))(alpha) = cal(E)(alpha)^*(X_k)$;若 $X -> Y$ Reedy 纤维,则 $X^((n)) -> Y^((n))$ 是 Reedy 纤维化,可用命题 10.11 的类似物。若各 $X_n -> X(∂Delta[n]) × Y_n$ 平凡纤维化,则 $X^((n)) -> Y^((n))$ 是平凡 Reedy 纤维化,故弱等价,于是 $X_n -> Y_n$ 弱等价。反之设各 $X_n -> Y_n$ 弱等价;$X^((n)) -> Y^((n))$ 是 Reedy 纤维化故也是投射纤维化,即各 $cal(E)(alpha)^*(X_k) -> cal(E)(alpha)^*(Y_k)$ 为纤维化;$X_n -> Y_n$ 平凡纤维化,右 Quillen 函子保平凡纤维化,故 $cal(E)(alpha)^*(X_k) -> cal(E)(alpha)^*(Y_k)$ 平凡纤维化;于是 $X^((n)) -> Y^((n))$ 在 Reedy 结构下弱等价,故 $X^((n))(alpha) -> X^((n))(∂alpha) × Y^((n))(alpha)$ 平凡纤维化;对 $alpha = "id"$ 即所求。□

对 $A in cal(E)_n$,定义 $(A ⊠ Delta[n])_k = ⨿_(beta in Delta[n]_k) cal(E)(beta)_!(A)$, $(A ⊠ ∂Delta[n])_k = ⨿_(beta in ∂Delta[n]_k) cal(E)(beta)_!(A)$(第一个沿所有 $[k] -> [n]$,第二个仅非满射);结构映射把 $beta$ 直和项经 $cal(E)(alpha)_! cal(E)(beta)_! ≃ cal(E)(beta alpha)_!$ 送到 $beta alpha$,并限制到 $A ⊠ ∂Delta[n] -> A ⊠ Delta[n]$。令 $I$ 为形如 $A ⊠ Delta[n] ∪_(A ⊠ ∂Delta[n]) B ⊠ ∂Delta[n] -> B ⊠ Delta[n]$($A -> B$ 遍历所有 $cal(E)_n$ 生成上纤维化)的饱和类, $J$ 同理用生成平凡上纤维化。

#prop("引理 13.16")[对 $cal(E)_n$ 中(平凡)上纤维化 $A -> B$,上述映射是 $"Gamma"(cal(E)_bullet)$ 中(平凡)Reedy 上纤维化。]
*证明* 次数 $k$ 时 $"deg"(B ⊠ Delta[n])_k$ 可按 $alpha: [k] -> [n]$ 非单射写为余积;故映射的次数 $k$ 部分在 $alpha != "id"$ 时为同构,在 $alpha = "id"$ 时为 $A -> B$,由此得 Reedy 上纤维化及弱等价性。□

#prop("引理 13.17")[映射 $X -> Y$ in $"Gamma"(cal(E)_bullet)$ 是 Reedy 纤维化(平凡 Reedy 纤维化)当且仅当关于 $I$($J$)有右提升性质。]
*证明* 映射 $A ⊠ Delta[n] -> X$ 与 $A -> X_n$ 自然双射,$A ⊠ ∂Delta[n] -> X$ 与 $A -> X(∂Delta[n])$ 亦然;由此及引理 13.15 即得。□

#prop("引理 13.18")[Reedy 上纤维化与平凡 Reedy 上纤维化类饱和,分别含 $I,J$。]
*证明* 对偶地定义 $(A[n])_k = product_(beta: [n] -> [k]) cal(E)(beta)^*(A)$ 与 $(A^"deg"[n])_k = product_(beta: [n] ->^+ [k]) cal(E)(beta)^*(A)$(仅非恒等);映射 $X -> A[n]$ 与 $X_n -> A$ 双射,$X -> A^"deg"[n]$ 与 $"deg"(X)_n -> A$ 双射。故 $X -> Y$ 为 Reedy 上纤维化当且仅当对任意 $cal(E)_n$ 中平凡纤维化 $B -> A$,关于 $B[n] -> A[n] ×_(B^"deg"[n]) B^"deg"[n]$ 有左提升性质;故上纤维化类饱和并含 $I$; $J$ 的饱和显然含于平凡 Reedy 上纤维化。□

*证明(定理 13.14)* 小对象论证给出沿 $I$ 或 $J$ 的分解,由引理 13.17、13.18 得所需分解;提升公理由引理 13.15 对 $n$ 归纳构造相容提升,弱等价情形用 $J$ 分解及收缩论证。□

#rem("注 13.19")[上述论证表明 $I,J$ 分别为生成上纤维化与生成平凡上纤维化。]

设每个 $cal(E)_n$ 是左恰当、上纤维化为单态射、可局部化的有限生成模型范畴,则 $"Gamma"(cal(E)_bullet)$ 的 Reedy 结构亦然。

#prop("命题 13.20")[在上述假设下,$"Gamma"(cal(E)_bullet)$ 带模型结构,上纤维化为 Reedy 上纤维化,纤维对象为 Reedy 纤维对象 $(X,theta)$ 且对每个 $alpha: [n] -> [m]$, $theta_alpha: X_m -> cal(E)(alpha)^*(X_n)$ 为弱等价。此范畴记 $"Gamma"^w(cal(E)_bullet)$。]
*证明* 由三取二,该条件等价于每个面映射 $X_n -> cal(E)(∂_i)^*(X_(n-1))$ 为弱等价;由关于形如 $A ⊠ Delta[n] ∪_(A ⊠ ∂_i Delta[n]) B ⊠ ∂_i Delta[n] -> B ⊠ Delta[n]$ 的左 Bousfield 局部化即得。□

定义单纯系统间 Quillen 对 $cal(E)_bullet ⇄ cal(F)_bullet$ 为相容的 Quillen 对序列 $cal(E)_n ⇄ cal(F)_n$,并要求对每个 $alpha: [n] -> [m]$ 有自然同构使相应方形交换且与复合相容。

#prop("命题 13.21")[Quillen 对 $phi_!: cal(E)_bullet ⇄ cal(F)_bullet : phi^*$ 诱导 Reedy 模型范畴间 Quillen 对 $"Gamma"(phi)_!: "Gamma"(cal(E)_bullet) ⇄ "Gamma"(cal(F)_bullet) : "Gamma"(phi)^*$,与上述局部化相容并诱导 $"Gamma"^w(cal(E)_bullet) ⇄ "Gamma"^w(cal(F)_bullet)$;若各对是 Quillen 等价,则诱导对亦然。]
*证明* 定义 $("Gamma"(phi)_!(X,theta))_n = (phi_n)_!(X_n)$ 及结构映射;易验证为 Reedy 结构的 Quillen 对,且 $"Gamma"(phi)^*$ 把 $"Gamma"^w(cal(F)_bullet)$ 纤维对象送到 $"Gamma"^w(cal(E)_bullet)$ 纤维对象。□

= 13.3 协变模型结构的同伦不变性

回忆命题 9.62:若 $A -> B$ 是 ∞-操作子操作子等价,则诱导 Quillen 对 $("dSets"\/A)^"cov" ⇄ ("dSets"\/B)^"cov"$ 是 Quillen 等价。完全相同的论证适用于树状空间,得:

#prop("命题 13.22")[设 $A -> B$ 为树状 Segal 空间间映射。若 $A -> B$ 是 $"dSpaces"^("RS")$ 中弱等价(每个 $T$ 上 $A(T) -> B(T)$ 弱同伦等价),则诱导 Quillen 对 $("dSpaces"^R\/A)^"cov" ⇄ ("dSpaces"^R\/B)^"cov"$ 是 Quillen 等价。]
*证明* 由 Brown 引理,只需对树状 Segal 空间间平凡纤维化 $f: A -> B$ 证明。它诱导 Quillen 等价 $"dSpaces"^("RS")\/A ⇄ "dSpaces"^("RS")\/B$(例 8.47(i));左伴随把 A 上局部化映射 $ℓ[T] -> T$ 送到 $B$ 上局部化映射;反之 $B$ 上任意局部化 $ℓ[T] -> T$ 在函子像中(因 $T -> B$ 可沿平凡纤维化 $A -> B$ 提升)。□

为证更强结果,现将 $("dSpaces"^R\/B)^"cov"$ 认同为上一节的 $"Gamma"^w(cal(E)_bullet)$ 型模型范畴。

#thm("定理 13.23")[在范畴认同 $"dSpaces"\/B ≃ "Gamma"("dSets"\/B_bullet)$(例 13.12)下,模型结构 $"Gamma"^w(("dSets"\/B_bullet)^"cov")$ 与 $("dSpaces"^R\/B)^"cov"$ 一致。]
*证明* 记伴随为 $"Gamma"("dSets"\/B_bullet) ⇄ "dSpaces"\/B$($psi_!, psi^*$),它是范畴等价。 $psi^*(X -> B)$ 为 $(X_bullet, theta)$,其中 $X_n -> B_n$ 及结构映射由 $X,B$ 的单纯结构给出。易验证在 $psi_!$ 下, $"Gamma"("dSets"\/B_bullet)$ 上由各 $"dSets"\/B_n$ 操作子或协变结构诱导的 Reedy 上纤维化对应 $"dSpaces"\/B$ 上 Reedy 上纤维化;只需证纤维对象一致。 $("dSpaces"^R\/B)^"cov"$ 的纤维对象为 Reedy 左纤维化 $X -> B$,由引理 13.5,即关于以下两类映射有右提升性质:(a) $T ⊠ Lambda^k[n] ∪ ∂T ⊠ Delta[n] -> T ⊠ Delta[n]$($T in Omega, 0 <= k <= n$);(b) $T ⊠ ∂Delta[n] ∪ Lambda^x[T] ⊠ Delta[n] -> T ⊠ Delta[n]$($T$ 及内角或叶角 $Lambda^x[T]$)。(a) 编码 Reedy 条件,(b) 使 $p$ 为左纤维化;(b) 等价于对单纯集任意单态射 $M -> N$, $X(N) -> X(M) ×_(B(M)) B(N)$ 是树状集左纤维化。特别地 $X_n -> B_n$、$X(∂Delta[n]) ×_(B(∂Delta[n])) B_n -> B_n$、$X_n -> X(∂Delta[n]) ×_(B(∂Delta[n])) B_n$ 均为左纤维化,由定理 9.59 后者是 $"dSets"\/B_n$ 协变结构纤维化;即 $psi^* p$ 是 $"Gamma"(("dSets"\/B_bullet)^"cov")$ 的 Reedy 纤维对象。

反之若 $psi^*p$ Reedy 纤维,则 $X_n -> X(∂Delta[n]) ×_(B(∂Delta[n])) B_n$ 是 $B_n$ 上协变纤维化(特别左纤维化),故 $p$ 关于 (b) 有右提升性质。设 $p$ 具此性质,则 $p$ 关于 (a) 有右提升性质当且仅当 $psi^*p$ 是 $"Gamma"^w(("dSets"\/B_bullet)^"cov")$ 的局部对象,即对每个 $alpha: [m] -> [n]$, $theta_alpha: X_n -> X_m ×_(B_m) B_n$ 弱等价。由三取二只需考虑单态射 $alpha$(此时映射为左纤维化)。考虑使 $X(N) -> X(M) ×_(B(M)) B(N)$ 平凡纤维化的单纯集单态射 $M -> N$ 类:它饱和且单态射间三取二;若 $p$ 关于 (a) 有右提升性质,则含所有 anodyne 映射,特别各 $theta_alpha$ 弱等价;反之若面包含 $alpha = delta_i$ 时 $theta_alpha$ 弱等价,则该类含所有 anodyne 映射,故 $p$ 关于 (a) 有右提升性质。□

#prop("推论 13.24")[对 $B$ 上树状空间映射 $X -> Y$,若每个 $n >= 0$ 上 $X_n -> Y_n$ 是 $B_n$ 上协变等价,则 $X -> Y$ 是 $B$ 上协变等价。]
*证明* 假设蕴含 $psi^*(X -> Y)$ 是 $"Gamma"(("dSets"\/B_bullet)^"cov")$ 的 Reedy 弱等价,从而也是局部化 $"Gamma"^w$ 中弱等价,即 $B$ 上协变等价(定理 13.23)。□

#prop("命题 13.25")[设 $A -> B$ 为树状 Segal 空间间映射,若每个 $n >= 0$ 上 $A_n -> B_n$ 是树状集操作子等价,则诱导 Quillen 对 $("dSpaces"^R\/A)^"cov" ⇄ "dSpaces"^R\/B)^"cov"$ 是 Quillen 等价。]
*证明* $A_n,B_n$ 是 ∞-操作子,由命题 9.62,$"dSets"\/A_n ⇄ "dSets"\/B_n$ 关于协变结构为 Quillen 等价;由命题 13.21, $"Gamma"(("dSets"\/A_bullet)^"cov") ⇄ "Gamma"(("dSets"\/B_bullet)^"cov")$ 亦然,且限制到局部化 $"Gamma"^w$,由定理 13.23 得证。□

#prop("推论 13.26")[设 $A -> B$ 为树状 Segal 空间间完备弱等价,则诱导 Quillen 对 $("dSpaces"^R\/A)^"cov" ⇄ ("dSpaces"^R\/B)^"cov"$ 是 Quillen 等价。]
*证明* 若 $A,B$ 本身完备,是命题 13.22(及 13.25)特例;一般只需每个 Reedy 纤维树状空间 A 有完备化 $hat(A)$ 使各 $n$ 上 $A_n -> hat(A)_n$ 操作子等价,由推论 12.21 即得。□

#rem("注 13.27")[由命题 13.9 也可得上述推论的投射版本:若 $A -> B$ 是 $"dSpaces"^("PS")$ 中纤维对象间完备弱等价,则 $("dSpaces"^P\/A)^"cov" ⇄ ("dSpaces"^P\/B)^"cov"$ 是 Quillen 等价。]

#prop("推论 13.28")[设 $A -> B$ 为树状空间间映射且 $A,B$ 皆满足 Segal 性质;若为完备弱等价,则 $("dSpaces"^P\/A)^"cov" ⇄ ("dSpaces"^P\/B)^"cov"$ 是 Quillen 等价。]
*证明* 由注 13.27,只需证任意投射弱等价 $f: A -> A'$ 诱导的 $("dSpaces"^P\/A)^"cov" ⇄ ("dSpaces"^P\/A')^"cov"$ 是 Quillen 等价。对 $"dSpaces"^P\/A$ 与 $"dSpaces"^P\/A'$ 由例 8.47(j) 及 $"dSpaces"^P$ 右恰当得;为尊重协变局部化,只需证导出函子 $"R"f^*$ 与 $"L"f_!$ 保局部对象。对 $f^*$ 显然(左伴随 $f_!$ 把局部化 $ℓ[T] -> T$ 送到局部化映射);对 $f_!$ 保局部对象,用引理 13.3 判据:$X -> A$ 是左拟纤维化当且仅当复合 $X -> A'$ 亦然。□

= 13.4 代数的同伦理论

设 $P$ 为单纯操作子,颜色集 $C$。 $P$-代数是单纯集族 ${A_c}_(c in C)$ 配以 $P(c_1,...,c_n;c) × A_(c_1) × dots.c × A_(c_n) -> A_c$ 且满足结合、对称、单位公理。

#thm("定理 13.29")[$P$-代数范畴 $"Alg"_P$ 带有限生成模型结构:态射 $f: A -> B$ 为弱等价(纤维化),若对每个 $c in C$, $f_c: A_c -> B_c$ 是单纯集弱同伦等价(Kan 纤维化)。此结构右恰当。]
#rem("注 13.30")[此模型结构称投射模型结构。当 $P$ 仅有一元运算(即单纯范畴), $"Alg"_P$ 即单纯函子范畴 $P -> "sSets"$,此结构即例 7.46 讨论的投射结构。右恰当性由 Kan–Quillen 结构相应性质立得。]

记遗忘函子 $U: "Alg"_P -> product_(c in C) "sSets"$,其左伴随 $"Free"_P$ 给出 $C$-索引单纯集族上的自由 $P$-代数。投射结构沿 $U$ 迁移;称 $P$-代数态射为投射平凡上纤维化,若属于形如 $"Free"_P(i)$($i$ 遍历 $product_(c in C) "sSets"$ 平凡上纤维化)的类之饱和。只需验证定理 7.44 条件,即每个投射平凡上纤维化是 $"Alg"_P$ 中弱等价。

#prop("引理 13.31")[$P$-代数投射平凡上纤维化 $i: A -> B$ 是弱等价。]
*证明* 即“Quillen 路径对象论证”。只需存在保乘积的单纯集纤维替代 $R: "sSets" -> "sSets"$ 与自然映射 $alpha_X: X -> R(X)$ 满足:(1) $R(X)$ 为 Kan 复形;(2) $alpha_X$ 弱同伦等价;(3) $R$ 保有限积。例如 $R = "Sing" ∘ |-|$, $alpha$ 为单位(几何实现保积)。 $R$ 保积使 $R(A)$ 自然成为 $P$-代数。令 $(R(B)^(Delta[1]))_c = (R(B)_c)^(Delta[1])$,结构映射由 $R(B)$ 继承,各空间仍 Kan 复形;取值 0 给出平凡纤维化 $"ev"_0: R(B)^(Delta[1]) -> R(B)$,沿 $R(i): R(A) -> R(B)$ 拉回得平凡纤维化 $R(A) ×_(R(B)) R(B)^(Delta[1]) -> R(A)$,由常值路径 $R(B) -> R(B)^(Delta[1])$ 给出截面(弱等价)。该截面为方形 $A -> R(A) ×_(R(B)) R(B)^(Delta[1])$ 与 $B -> R(B)$ 的上水平映射;右竖映射取值 1,可分解为 $R(A) ×_(R(B)) R(B)^(Delta[1]) -> R(A) ×_(R(B)) R(B)^(∂Delta[1]) ≃ R(A) × R(B) -> R(B)$,首映射为纤维化拉回故纤维化,末映射因各 $R(A)_c$ Kan 复形为纤维化。故右竖为纤维化;投射平凡上纤维化关于纤维化有左提升性质,故方形有提升。水平映射皆弱等价,由弱同伦等价六取二性质(命题 7.35)所有映射皆弱等价,特别 $i$ 弱等价。□

*例 13.32* (a) 设 $S$ 为集合,考虑 $S$-颜色单纯操作子及其在颜色上为恒等的态射范畴 $"sOp"_S$。它是某颜色操作子 $cal(O)_S$(例 1.22)的单纯代数范畴,故由定理 13.29 有投射模型结构。 $cal(O)_S$ 的颜色集可取 $S$-颜色冠(1.4 节)之集,即带边标号 $E(C) -> S$ 的冠 $C$。从冠集 $C_1,...,C_k$ 到 $C$ 的运算由带 $S$-边标号的 $k$ 顶点树 $T$ 及如下数据组成:各 $1 <= i <= k$ 有 $S$-颜色冠同构 $C_(v_i) ≃ C_i$,以及 $C$ 与 $T$ 收缩所有内边所得 $S$-颜色冠的同构。操作子复合由嫁接定义;验证这些数据定义颜色操作子且其代数正是 1.4 节的无坐标 $S$-颜色操作子。在 $"sOp"_S ≃ "Alg"_(cal(O)_S)$ 的投射模型中,态射 $phi: P -> Q$ 是弱等价(纤维化)当且仅当底层 $S$-颜色族态射是弱等价(纤维化),即每个颜色序列 $c_1,...,c_n,c$ 上 $phi_(c_1,...,c_n,c): P(c_1,...,c_n;c) -> Q(c_1,...,c_n;c)$ 是弱同伦等价(Kan 纤维化)。

(b) 更特化到对象集 $S$ 的单纯范畴及对象上恒等的函子范畴 $"sCat"_S$:有颜色集 $S × S$ 的操作子 $P_S$,每当 $d_i = c_(i+1)$($1 <= i <= k-1$)时恰有一个运算 $(c_1,d_1),...,(c_k,d_k) -> (c_1,d_k)$。 $P_S$-单纯代数范畴易认同为 $"sCat"_S$,故有投射模型结构;函子 $phi: cal(C) -> cal(D)$ 弱等价(纤维化)当且仅当每对对象 $(c,d)$ 上 $phi_(c,d): cal(C)(c,d) -> cal(D)(c,d)$ 是弱同伦等价(Kan 纤维化)。

关于 $P$-代数余纤维对象:取 $P$ 为集合范畴操作子。沿迁移得生成(平凡)上纤维化为把左伴随 $"Free"_P$ 应用于 $product_S "sSets"$ 的生成(平凡)上纤维化。对 $c in S$ 与单纯集 A,记 $c ⊗ A$ 为在 $c$ 取 A、别处空集的 $S$-索引族;则 $"Free"_P(c ⊗ (∂Delta[n] -> Delta[n]))$ 与 $"Free"_P(c ⊗ (Lambda^k[n] -> Delta[n]))$($c in C, 0 <= k <= n$)构成 $"Alg"_P$ 投射结构的生成上纤维化(平凡上纤维化)集。

#defn("定义 13.33")[单纯 $P$-代数 A 称 s-自由,若对每个 $n$ 存在 $A_n$ 中元素族 $G_n$ 使:(1) $A_n$ 在 $G_n$ 上自由,即规范映射 $"Free"_P(G_n) -> A_n$ 是同构;(2) 对任意满射 $alpha: [n] -> [m]$, $alpha^*(G_m) subset.eq G_n$(生成元的退化仍是生成元)。]

任何 s-自由 A 可由初始 $P$-代数经沿 $"Free"_P(c ⊗ (∂Delta[n] -> Delta[n]))$ 的推出复合构造(每个非退化生成元一次),故余纤维;反之亦然。

#prop("引理 13.34")[单纯 $P$-代数 A 余纤维当且仅当它是 s-自由代数的收缩。]
#rem("注 13.35")[s-自由蕴含逐次数自由($A_n$ 是自由 $P$-代数),故任何余纤维 $P$-代数是逐次数自由代数的收缩。]
*证明* “若”显然。反之记 $0$ 为初始 $P$-代数(零元运算族 ${P(-;c)}_(c in S)$),设 A 余纤维。分解 $i: 0 -> A$ 为 $0 ->^j B ->^p A$,其中 $j$ 为生成上纤维化推出的复合, $p$ 关于这些映射有右提升性质;则 $B$ 是 s-自由且 $p$ 平凡纤维化。方形 $0 -> B$、$A -> A$ 中提升得 A 为 $B$ 的收缩。□

*例 13.36* (a) 对范畴 $cal(C)$ 与单纯预层范畴 $"sSets"^(cal(C)^op)$,把 $cal(C)^op$ 视作只有一元运算的操作子,自由代数于 $c$ 正是可表函子 $cal(C)(-,c)$;由引理 13.34,任何投射余纤维单纯预层是逐次数余积可表函子的收缩(命题 10.30 的消解给出显式余纤维替代)。(b) 对例 13.32(b) 的操作子 $P_S$, $S × S$-索引集合族 ${A_(c,d)}$ 正是顶点集 $S$ 的有向图,其自由 $P_S$-代数是有向图上的自由范畴;引理 13.34 刻画余纤维单纯范畴:任何余纤维单纯范畴是某单纯范畴 $cal(C)$ 的收缩,使各 $cal(C)_n$ 在有向图上自由。

= 13.5 代数与左纤维化

目标:建立 $P$ 为单纯操作子时, $"dSpaces"\/"NP"$ 上协变模型结构与单纯 $P$-代数投射模型结构之间的 Quillen 等价(定理 13.37)。

设 $P$ 为集合范畴操作子。9.5 节中代数神经构造给出伴随对 $"dSets"\/"NP" ⇄ "Alg"_P$($F_P, N(P,-)$):右伴随把 $P$-代数 A 送到左纤维化 $N(P,A) -> "NP"$,其 $T$-树段由映射 $xi: Omega[T] -> "NP"$ 及按 $T$ 的叶 $l$ 以 $A_(xi(l))$ 元素标号组成;左伴随 $F_P$ 把可表 $xi$ 送到由 $T$ 的叶及其颜色标号生成的自由 $P$-代数。若 $P$ 为单纯操作子,逐次数应用得伴随 $"dSpaces"\/"NP" ⇄ "Alg"_P$($F_P, N(P,-)$),其中 $"NP"$ 由 $("NP")_n = N(P_n)$ 定义。

#thm("定理 13.37")[设 $P$ 为 $Sigma$-自由单纯操作子,则上述伴随对 $(F_P, N(P,-))$ 是 $"dSpaces"\/"NP"$ 上投射协变模型结构与单纯 $P$-代数投射模型结构之间的 Quillen 等价。]

#prop("引理 13.38")[函子 $N(P,-): "Alg"_P -> ("dSpaces"^P\/"NP")^"cov"$ 是右 Quillen。]
*证明* $N(P,-)$ 把 $"Alg"_P$ 中纤维化与弱等价送到 $"dSpaces"^P\/"NP"$ 中相应映射;由命题 11.24 只需验证它把纤维对象送到局部对象,这恰是例 13.4。□

#prop("引理 13.39")[函子 $N(P,-): "Alg"_P -> ("dSpaces"^P\/"NP")^"cov"$ 保且检测任意弱等价。]
*证明* $P$-代数映射 $f: A -> B$ 弱等价当且仅当 $N(P,f)$ 关于 $"dSpaces"^P\/"NP"$ 投射结构弱等价。取方形 $A -> B$、$hat(A) -> hat(B)$(竖映射弱等价、$hat(A),hat(B)$ 纤维), $f$ 弱等价当且仅当 $g$ 弱等价,当且仅当 $N(P,g)$ 投射弱等价。因 $N(P,g)$ 是协变结构纤维对象间映射,由引理 8.49,它协变弱等价当且仅当 $N(P,g)$ 投射弱等价;把 $N(P,-)$ 应用于方形,即得 $f$ 协变弱等价当且仅当上述成立。□

#prop("引理 13.40")[设 $X ->^p "NP"$ 为 $"dSpaces"^P\/"NP"$ 中余纤维对象,则单位 $X -> N(P, F_P(X))$ 是 $"NP"$ 上树状空间协变弱等价。]
*证明* 由例 13.36(a),投射余纤维树状空间 $X$ 是某树状空间 $Y$ 的收缩,使每个 $Y_n$ 是可表 $Omega[T]$ 的余积;只需对这样的 $Y$ 证明。由推论 13.24,只需证每个 $n$ 上 $Y_n -> N(P_n, (F_P)_n(Y_n))$ 是 $"NP"_n$ 上树状集协变弱等价,由推论 9.68 即得。□

*证明(定理 13.37)* 设 $X -> "NP"$ 为 $"dSpaces"^P\/"NP"$ 中余纤维对象,取 $"Alg"_P$ 中纤维替代 $F_P(p) -> A$。由引理 13.39、13.40,复合 $X -> N(P,F_P(X)) -> N(P,A)$ 弱等价,故导出单位 $"id" -> R N(P,-) ∘ L F_P$ 为同构。由引理 13.39,导出余单位 $L F_P ∘ R N(P,-) -> "id"$ 为同构可在后复合 $R N(P,-)$ 后验证;由三角恒等式与三取二即得。□

#prop("推论 13.41")[设 $E_infinity$ 为任一与 $"Com"$ 等价的 $Sigma$-自由单纯操作子(如 Barratt–Eccles 操作子),则范畴 $"dSpaces"$、$"dSets"$(皆带绝对协变模型结构)与带投射模型结构的 $E_infinity$-空间范畴 $"Alg"_(E_infinity)$ 之间有 Quillen 等价之锯齿。]
*证明* 树状空间与树状集协变结构的比较由命题 13.7;定理 13.37 给出 $("dSpaces"\/N E_infinity)^"cov"$ 与 $"Alg"_(E_infinity)$ 间 Quillen 等价;最后遗忘函子 $("dSpaces"\/N E_infinity)^"cov" -> "dSpaces"^"cov"$ 由注 13.27 是 Quillen 等价之左伴随。□

树状集范畴上绝对协变结构的纤维对象正是左树状 Kan 复形。9.6 节已见对左树状 Kan 复形 $X$,范畴 $tau(i^*X)$ 自然是对称幺半群胚,特别连通分支集 $pi_0(i^*X)$ 通过认同为 $tau(i^*X)$ 对象同构类集而继承交换幺半结构。9.7 节引入了树状集范畴上的 Picard 模型结构:它是(绝对)协变结构的 Bousfield 局部化,纤维对象为树状 Kan 复形,即关于所有树之角包含 $Lambda^x[T] -> T$ 有扩张性质的树状集。命题 9.86 给出更便替描述:若 $X$ 已关于协变结构纤维(即左树状 Kan 复形),则它关于 Picard 结构纤维当且仅当 $tau(i^*X)$ 的每个对象关于张量积有逆元;即 $pi_0(i^*X)$ 实为群。称 $E_infinity$-空间 $Y$ 群状,若交换幺半群 $pi_0 Y$ 是群;记 $"Alg"_(E_infinity)^"gp"$ 为 $E_infinity$-空间范畴中群状对象的全子范畴。

#prop("推论 13.42")[上一推论的 Quillen 等价锯齿诱导同伦范畴等价 $"Ho"("dSets"_"Picard") ≃ "Ho"("Alg"_(E_infinity)^"gp")$。]
*证明* $"Ho"("dSets"_"Picard")$ 可认同为 $"Ho"("dSets"^"cov")$ 中由满足 $pi_0(i^*X)$ 为群的左树状 Kan 复形 $X$ 张成的全子范畴。对协变纤维树状空间 $Z$,底层双单纯集 $i^*Z$ 在两个单纯方向上都同伦常值(原方向由完备性,见推论 12.19;另一方向由线性树 $T$ 及其唯一叶 $l$ 使 $Z(T) -> Z(eta_l)$ 弱等价)。特别 $i^* Z_0$ 与 $Z(eta)$ 弱等价为单纯集,故连通分支集相同。若 $Y$ 是 $E_infinity$-空间,则 $pi_0 Y = pi_0(N(E_infinity,Y)(eta))$,由上述讨论与 $i^* N(E_infinity,Y)_0$ 一致,即相应树状集的连通分支集,由此两侧“群状”子范畴一致。□

#rem("注 13.43")[经典结果:群状 $E_infinity$-空间的同伦理论等价于连通谱的同伦理论([112])。故上一推论表明树状集范畴上的 Picard 模型结构给出连通谱同伦理论的另一模型。]

*历史注记* 树状集的协变模型结构可追溯至 [77],树状空间的协变模型结构首见于 [23];两文献均证明协变结构“同伦不变性”的版本(定理 13.26)。本书对此结果的证明是新的,使用模型范畴单纯系统的全化概念,令人联想到 Deligne [48] 描述的单纯空间上的层范畴。颜色单纯操作子代数的投射模型结构在文献中多处讨论:普通操作子上单纯代数情形已由 Quillen [123] 的工作得到,其论证也适用于更一般情形,由 Rezk [128] 明确指出。微分分次背景下操作子代数模型结构由 Hinich [83] 研究;更一般模型范畴中代数与操作子见 [16]。近期综述(含丰富文献目录)见 Pavlov–Scholbach [121]。$P$-代数模型范畴与 $"dSpaces"\/"NP"$ 上协变结构的关系有许多前驱;下一章历史注记中证明树状集切片协变结构相应结果后再详述。13.5 节结果首见于 [23]。

本章依 Creative Commons Attribution 4.0 International License (http://creativecommons.org/licenses/by/4.0/) 授权。
