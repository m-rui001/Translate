#import "../template.typ": *

#chapter-head("12", "树状空间与 ∞-操作子", "Dendroidal Spaces and ∞-Operads")

回忆:树状集 $X$ 若满足内 Kan 条件(对树的每个内角包含有扩张性质)便是 ∞-操作子。此条件保证把 $X(T)$ 视作以树 $T$ 参数化的“运算集”时,树 $T,T'$ 嫁接后可定义运算的复合(同伦意义下良定)。12.1 节为树状空间引入类似条件——Segal 条件;满足此条件的树状空间称树状 Segal 空间,同样有同伦意义下良定的“运算复合”。12.2 节引入树状 Segal 空间的完备性:本质上是把群胚区间 $J$ 强制变为弱可缩的局部化。完成局部化后,将构造树状空间范畴上某模型结构与树状集范畴上操作子模型结构之间的 Quillen 等价,从而证明完备树状 Segal 空间的同伦理论与 ∞-操作子等价。12.3 节把完备性进一步刻画为树状 Segal 空间同伦理论关于全忠实本质满射映射的局部化。12.4 节证明树状空间(而非树状集)的 Boardman–Vogt 张量积与新同伦理论相容,可在 ∞-操作子同伦范畴上赋予对称幺半结构;尤其树状集张量积关于上纤维化的微妙行为在树状空间情形不再成问题。随后两节分别引入闭与约化树状空间,对应零元运算空间可缩、所有一元运算可逆的较简单 ∞-操作子同伦理论。12.7 节说明树状空间理论如何特化到单纯空间,特别得到 Rezk 完备 Segal 空间。

= 12.1 树状 Segal 空间

树状空间按定义为从树范畴 Ω 到单纯集范畴的反变函子 $X: Omega^op -> "sSets"$。这里“空间”指单纯集(由 Kan–Quillen 模型结构与拓扑空间经典模型结构的 Quillen 等价所提示)。以自然变换为态射,得范畴 $"dSpaces" := "sSets"^(Omega^op)$,它是本书多次讨论的那类单纯预层范畴。

树状空间范畴在单纯集范畴上自然有张量:若 $X$ 是树状空间、$M$ 是单纯集,记 $(X ⊠ M)(T) = X(T) × M$。记 $X^M$ 为由 $(X^M)(T)_n = "sSets"(M × Delta[n], X(T)) = "dSpaces"(T ⊠ (M × Delta[n]), X)$ 定义的树状空间;这里把 $T$ 与其可表树状集或离散树状空间认同,故 $(T ⊠ M)(S)_n = Omega(S,T) × M_n$。每个树状空间 $X$ 经由 Kan 延拓定义函子 $X: "dSets"^op -> "sSets"$,它是与给定 $X$ 在可表对象上一致且保所有小极限的唯一函子。于是 $X(A)$ 由 $"sSets"(M, X(A)) ≅ "dSpaces"(A ⊠ M, X) ≅ "dSpaces"(A, X^M)$ 刻画;把 A 写成可表对象的余极限得 $X(A) = lim_(T -> A) X(T)$。

包含 $i: Delta -> Omega$ 诱导伴随 $i_! : "sSpaces" ⇄ "dSpaces" : i^ast$,类似树状集与单纯集的伴随;$i_!$ 相当于遗忘函子,左范畴可识别为切片 $"dSpaces"\/eta$。

作为单纯预层范畴,$"dSpaces"$ 带关于 Kan–Quillen 模型结构的投射模型结构 $"dSpaces"^P$:映射 $X -> Y$ 为纤维化(或弱等价)当且仅当每个树 $T$ 上 $X(T) -> Y(T)$ 是 Kan 纤维化(或弱同伦等价)。生成(平凡)上纤维化为 $T ⊠ M -> T ⊠ N$($M -> N$ 为 $"sSets"$ 的生成(平凡)上纤维化)。因 Ω 是 Reedy 范畴,$"dSpaces"$ 也带 Reedy 模型结构 $"dSpaces"^R$。它弱等价同投射结构,但纤维化更少、上纤维化更多。Reedy 上纤维化由 $T ⊠ ∂Delta[n] ∪ ∂T ⊠ Delta[n] -> T ⊠ Delta[n]$($T in Omega, n >= 0$)生成; $X -> Y$ 为 Reedy 纤维化当且仅当每个 $T$ 上 $X(T) -> Y(T) ×_(Y(∂T)) X(∂T)$ 是 Kan 纤维化,其中 $X(∂T) = lim_(S -> T) X(S)$ 沿真单态射取极限。由命题 10.11,对任意树状子集 $U subset.eq ∂T$,映射 $X(T) -> Y(T) ×_(Y(U)) X(U)$ 也是 Kan 纤维化;取 $U = emptyset$ 得任意 Reedy 纤维化都是投射纤维化。恒等函子给出 Quillen 等价 $"dSpaces"^P ⇄ "dSpaces"^R$。

#lemma("12.1")[树状空间映射 $X -> Y$ 是 Reedy 上纤维化当且仅当对每个单纯次数 $k$,树状集映射 $X_k -> Y_k$ 是正规单态射。]
称具引理性质的映射为树状空间的正规单态射。

*证明* 逐次数正规单态射类是饱和类,显然包含上述生成 Reedy 上纤维化,故 Reedy 上纤维化均为正规单态射。反之设各 $X_k -> Y_k$ 是树状集正规单态射。需证 $"deg" Y(T) ∪_("deg" X(T)) X(T) -> Y(T)$ 是 $"sSets"^("Aut"(T)^op)$ 中上纤维化。由假设 $"Aut"(T)$ 自由作用在 $Y(T)_k - X(T)_k$ 上,只需证此映射为单射;若 $x in X(T)_k$ 在 $Y(T)_k$ 中退化,则 $x$ 自身已退化。设 $x$ 退化给出方形 $T ⊠ Delta[k] <- S ⊠ Delta[k]$ 与 $X <- Y$;推出 $X -> P -> Y$ 中首映射满射,复合单射故首映射同构,于是 $x$ 经 $S ⊠ Delta[k]$ 分解。□

#cor("12.2")[函子 $"dSets" -> "dSets"^R$ 把每个树状集对应到离散树状空间,它保上纤维化。然而(虽有右伴随)它不是左 Quillen 函子:例如它不把内角包含 $Lambda^e[T] -> T$ 送到 Reedy 弱等价。此情形将由适当局部化 Reedy 模型结构“纠正”(见定理 12.22)。]

#defn("12.3")[称树状空间 $X$ 满足 Segal 条件,若对每个树 $T$,映射 $"Map"(T, X) -> "Map"("Sp"[T], X)$ 是单纯集的弱同伦等价。]

#rem("12.4")[表达式 $"Map"$ 依托 $"dSpaces"$ 上模型结构(投射或 Reedy)的余单纯消解定义;两种结构 Quillen 等价,故 Segal 条件与选择无关。]

#lemma("12.5")[对树状空间 $X$,以下等价:(1) $X$ 满足 Segal 条件;(2) 对任意树 $T$ 及其任意内边 $e$, $"Map"(T,X) -> "Map"(Lambda^e[T],X)$ 为弱同伦等价;(3) 对树状集任意内 anodyne 态射 $A -> B$, $"Map"(B,X) -> "Map"(A,X)$ 为弱同伦等价。]
*证明* 满足该性质的树状集正规单态射 $A -> B$ 构成饱和类且具三取二性质,由命题 6.39 即得。□

一般 Bousfield 局部化理论(第 11 章,尤其定理 11.37)表明:存在 Reedy 模型结构(及投射结构,见命题 11.25)的左 Bousfield 局部化,其局部对象恰为满足 Segal 条件的树状空间。以下图中下标 $S$ 表示关于 Segal 条件的局部化,所有箭头为恒等函子(视作左 Quillen):
$"dSpaces"^P -> "dSpaces"^("PS")$
$"dSpaces"^R -> "dSpaces"^("RS")$
且横向 Quillen 等价。

在 $"dSpaces"^R$ 中,内角包含 $Lambda^e[T] -> T$ 与脊包含 $"Sp"[T] -> T$ 是余纤维对象间上纤维化(引理 12.1;投影结构中通常不然)。对余纤维 A 与纤维 $X$, $"Map"(A,X)$ 可由余单纯消解 $A ⊠ Delta[n]$ 计算: $"Map"(A,X)_n = "Hom"(A ⊠ Delta[n], X)$。于是对 Reedy 纤维树状空间 $X$,可取 $"Map"(A,X) = X(A)$。且对正规单态射 $A -> B$,限制 $X(B) -> X(A)$ 是 Kan 纤维化。

#lemma("12.6")[对 Reedy 纤维树状空间 $X$,以下等价:(1) $X$ 满足 Segal 条件;(2) 对每个 $T$, $X(T) -> X("Sp"[T])$ 是 Kan 复形间平凡纤维化;(3) 对每个 $T$ 及内边 $e$, $X(T) -> X(Lambda^e[T])$ 是平凡纤维化;(4) 对正规树状集间每个内 anodyne $A -> B$, $X(B) -> X(A)$ 是平凡纤维化;(5) $X$ 是 $"dSpaces"^("RS")$ 的纤维对象。]

#lemma("12.7")[设 $T = T_1 ∘_e T_2$ 是把 $T_2$ 嫁接到 $T_1$ 的叶边 $e$ 上所得。若对任意如此嫁接分解,方形
$X(T) <- X(T_1)$, $X(T_2) <- X(eta)$
(纵向为 $e^ast$ 限制)为同伦拉回,则 $X$ 满足 Segal 条件。]
#rem("12.8")[对 $T$ 的大小归纳亦得:若 $X(T)$ 等价于 $X$ 在组成脊 $"Sp"[T]$ 的冠与边上的值的迭代同伦拉回,则 $X$ 满足 Segal 条件。]
*证明* 设 $X$ 具引理性质。性质在同伦等价下不变,取 Reedy 纤维替代 $Y$。因 $Y(T_i) -> Y(eta)$ 是 Kan 纤维化,由引理 7.51 的对偶,相应方形为同伦拉回当且仅当 $Y(T) -> Y(T_1) ×_(Y(eta)) Y(T_2) ≃ Y(T_1 ∪_e T_2)$ 为弱等价。又 $"Sp"[T] = "Sp"[T_1] ∪_e "Sp"[T_2]$;归纳假设 $Y(T_i) -> Y("Sp"[T_i])$ 平凡纤维化,故 $Y(T) -> Y("Sp"[T])$ 也平凡纤维化,再由上一引理得尔。□

#defn("12.9")[树状 Segal 空间是满足上述等价条件的 Reedy 纤维树状空间。]

故任意树状空间 $X$ 满足 Segal 性质当且仅当它有 Reedy 纤维替代为树状 Segal 空间。

#lemma("12.10")[设 $X$ 为 Reedy 纤维树状空间。则 $X$ 是树状 Segal 空间当且仅当对单纯集每个单态射 $M -> N$,映射 $(X^N)_0 -> (X^M)_0$ 是树状集间内纤维化。特别地若 $X$ 是树状 Segal 空间,则每个 $X_k$ 是 ∞-操作子。]
*证明* 由定义立即得 $(X^N)_0 -> (X^M)_0$ 关于树状集映射 $A -> B$ 有右提升性质当且仅当 $X(B) -> X(A)$ 关于 $M -> N$ 有右提升性质。对内 anodyne $A -> B$ 应用即得首论断;取 $M -> N$ 为 $emptyset -> Delta[k]$ 得次论断。□

*例 12.11* (i) 设 $P$ 是以颜色集 $C$ 为索引的单纯操作子,若每个运算空间 $P(c_1,...,c_n;c)$ 是 Kan 复形,则 $"NP"$ 是投射纤维树状空间。固定平面结构有 $"NP"(T) = ⨿_alpha ∏_v P(alpha(v))$,其中余积沿 $alpha: E(T) -> C$,积沿顶点 $v$。显然右边是 Kan 复形。由 $"NP"(T) -> "NP"("Sp"[T])$ 实为同构;虽 $"NP"$ 未必 Reedy 纤维,仍可用引理 12.7。写 $T = T_1 ∘_e T_2$,方形 $"NP"(T) <- "NP"(T_i)$, $"NP"(T_2) <- "NP"(eta)$ 为拉回; $"NP"(eta)$ 离散故下、右映射为 Kan 纤维化,由引理 7.51 此方形也是同伦拉回。

(ii) 设 $X$ 为 ∞-操作子。定义树状空间 $hat(X)$ 为 $hat(X)(T)_n = "dSets"(J[n] ⊗ T, X)$。由例 11.16, $J[-] ⊗ T$ 给出 $T$ 的余单纯消解(操作子模型结构),故可写 $hat(X)(T) = "Map"(T,X)$。由映射空间的同伦不变性,利用 $X$ 自身是 ∞-操作子立得 $hat(X)$ 是树状 Segal 空间。

(iii) 对运算空间为 Kan 复形的单纯操作子 $P$,已定义 ∞-操作子 $w^(ast)P(T) = "sOp"(W(T), P)$,其中 $W(T)$ 是自由操作子 $Omega(T)$ 的 Boardman–Vogt 消解。由 (ii) 可为每个单纯操作子定义树状 Segal 空间 $hat("NP") := hat(w^(ast)P)$;它与普通神经 $"NP"$ 的关系见 14.6 节。

树状 Segal 空间间的弱等价及同伦操作子:对 Reedy 纤维树状空间 $X$, $X$ 的对象是 $X(eta)$ 的顶点。对对象 $x_1,...,x_n,x$,记 $X(x_1,...,x_n;x)$ 为拉回
$X(x_1,...,x_n;x) -> X(C_n)$, $Delta[0] <- X(∂C_n)$,
下映射取输入顶点 $x_i$ 与输出 $x$。因 $X(C_n) -> X(∂C_n)$ 是 Kan 纤维化,此纤维是 Kan 复形且方形实为同伦拉回;视 $X(x_1,...,x_n;x)$ 为 $x_1,...,x_n$ 到 $x$ 的“运算空间”。

#defn("12.12")[树状 Segal 空间间映射 $f: X -> Y$ 是全忠实的,若对每个对象序列 $x_1,...,x_n,x$,诱导映射 $X(x_1,...,x_n;x) -> Y(f(x_1),...,f(x_n);f(x))$ 是 Kan 复形弱同伦等价。]

#prop("12.13")[设 $f: X -> Y$ 为树状 Segal 空间间映射。以下等价:(1) $f$ 是 $"dSpaces"^R$ 中弱等价(即每个 $T$ 上 $X(T) -> Y(T)$ 是弱同伦等价);(2) 对至多一个顶点的树 $T$($eta$ 或冠), $X(T) -> Y(T)$ 是弱同伦等价;(3) $f$ 全忠实且 $X(eta) -> Y(eta)$ 是弱同伦等价。]
*证明* (1)$=>$(2) 显然。(2)$=>$(3):方形 $X(C_n) -> Y(C_n)$ 与 $X(∂C_n) -> Y(∂C_n)$ 中下映射由假设为弱等价;上映射等价当且仅当在每个 $(x_1,...,x_n,x)$ 的纤维上诱导等价(竖映射 Kan 纤维化,用同伦群长正合列)。(2)$=>$(1):方形 $X(T) -> Y(T)$ 与 $X("Sp"[T]) -> Y("Sp"[T])$ 中竖映射为平凡纤维化,故上映射弱等价当且仅当下者;而 $X("Sp"[T]) = X(C_(v_1)) ×_(X(eta)) dots.c ×_(X(eta)) X(C_(v_n))$,每个因子为 Kan 纤维化,故为同伦拉回; $Y$ 亦然,于是 $X("Sp"[T]) -> Y("Sp"[T])$ 弱等价,从 $X(T) -> Y(T)$ 亦然。□

对树状 Segal 空间 $X$,其同伦操作子 $"ho"(X)$ 是集合范畴中的操作子,颜色为 $X(eta)_0$ 的对象,运算集为 $"ho"(X)(x_1,...,x_n;x) := pi_0 X(x_1,...,x_n;x)$。复合由 Segal 性质定义:若 $xi_1 in X(C_m)$、$xi_2 in X(C_n)$ 表示运算且 $xi_1$ 的根对应 $xi_2$ 的叶 $e$,则 Segal 性质保证存在 $zeta in X(C_n ∘_e C_m)$ 限制到 $xi_1,xi_2$,复合 $xi_2 ∘_e xi_1$ 由内面 $∂_e zeta$ 表示。良定义性与结合性直接验证(由三冠树情形 $X(T) -> X("Sp"[T])$ 平凡纤维化保证),细节留给读者。

= 12.2 完备树状 Segal 空间

上一节引入了 ∞-操作子在树状空间范畴的类比——树状 Segal 空间。但 $"dSets"$(操作子模型结构)与 $"dSpaces"^("RS")$ 尚非 Quillen 等价;需进一步关于完备性局部化。

#defn("12.14")[树状空间 $X$ 是完备的,若它关于端点包含 $eta -> J$(视作离散树状空间态射)局部,即 $"Map"(J,X) -> "Map"(eta,X)$ 是弱同伦等价。]
#rem("12.15")[完备性只依赖底层单纯空间 $i^(ast)X$,因 $eta -> J$ 在 $i_!$ 像中。若 $X$ Reedy 纤维,可将 $"Map"(A,X)$ 认同为 $X(A)$,包括 $A=J,eta$。]

由定理 11.37, $"dSpaces"^("RS")$ 关于 $eta -> J$ 有左 Bousfield 局部化 $"dSpaces"^("RSC")$,其纤维对象恰为完备树状 Segal 空间。因 $eta -> J$ 在树状集范畴中是操作子等价,自然应取此局部化以使 $"dSpaces"^("RS")$ 与 $"dSets"$ 操作子结构 Quillen 等价。

#prop("12.16")[树状空间 $X$ 是完备树状 Segal 空间当且仅当它关于以下三类映射有扩张性质:(a) $T ⊠ Lambda^k[n] ∪ ∂T ⊠ Delta[n] -> T ⊠ Delta[n]$, $T in Omega, n >= 1, 0 <= k <= n$;(b) $T ⊠ ∂Delta[n] ∪ Lambda^e[T] ⊠ Delta[n] -> T ⊠ Delta[n]$, $T$ 与内边 $e$, $n >= 0$;(c) $J ⊠ ∂Delta[n] ∪ {0} ⊠ Delta[n] -> J ⊠ Delta[n]$, $n >= 0$。]
*证明* Reedy 纤维当且仅当每个 $X(T) -> X(∂T)$ 是 Kan 纤维化,即关于 (a) 有扩张性质;Segal 条件当且仅当 $X(T) -> X(Lambda^e[T])$ 是弱同伦等价,即关于 (b);完备性当且仅当 Kan 纤维化 $X(J) -> X(eta)$ 是弱等价,即关于 (c)。□

#lemma("12.17")[对树状空间 $X$,以下等价:(1) $X$ 是完备树状 Segal 空间;(2) 对单纯集任意单态射 $M -> N$, $(X^N)_0 -> (X^M)_0$ 是树状集操作子纤维化,且当 $M -> N$ anodyne 时为平凡纤维化;(3) 对每个 $n >= 0$, $X^(Delta[n]) -> X^(∂Delta[n])$ 是操作子纤维化,且对 $n > 0$ 与 $0 <= i <= n$,面映射 $d_i: X_n -> X_(n-1)$ 是平凡纤维化。]
*证明* (1)$=>$(2): $X(T) -> X(∂T)$ 为 Kan 纤维化等价于对任意 anodyne $M -> N$ 方形 $M -> X(T)$, $N -> X(∂T)$ 有提升;此提升问题等价于 $∂T -> (X^N)_0$, $T -> (X^M)_0$。若 $X$ Reedy 纤维,同理 $(X^N)_0 -> (X^M)_0$ 是 ∞-操作子间内纤维化当且仅当 $X$ 有 Segal 性质(引理 12.10),且完备当且仅当有 $J$-路线提升;由定理 9.32(c), ∞-操作子间操作子纤维化恰是有 $J$-路线提升的内纤维化。(2)$=>$(3) 显然;反之利用单态射类饱和、三取二,由 $∂Delta[n] -> Delta[n]$ 生成所有单态射、$∂_i$ 生成所有 anodyne 得 (3)$=>$(2)。□

范畴 $"dSpaces" = "sSets"^(Omega^op) = "dSets"^(Delta^op)$。将树状空间 $X$ 作为单纯对象 $Delta^op -> "dSets"$ 记为 $"tw"(X)$,满足 $"tw"(X)_n(T) = X(T)_n$。给 $"dSets"^(Delta^op)$ 带关于 Δ 的 Reedy 模型结构与 $"dSets"$ 操作子结构,得不同于 $"dSpaces"^R$ 的模型结构。

#cor("12.18")[树状空间 $X$ 是完备树状 Segal 空间当且仅当 $X$ 在 $"sSets"^(Omega^op)$ 中 Reedy 纤维且 $"tw"(X)$ 在 $"dSets"^(Delta^op)$ 中 Reedy 纤维。]
*证明* 前者等价于关于命题 12.16 (a) 有扩张性质,后者等价于关于 (b),(c) 有扩张性质。□

#cor("12.19")[树状空间 $X$ 是完备树状 Segal 空间当且仅当 $"tw"(X)$ 在 $"dSets"^(Delta^op)$ 中 Reedy 纤维且同伦常值,即对任意 $alpha: [m] -> [n] in Delta$,映射 $alpha^ast: X_n -> X_m$ 是树状集操作子等价。]

#lemma("12.20")[$"dSpaces"$ 上由 $"sSets"^(Omega^op)$ 与 $"dSets"^(Delta^op)$ 两种认同所得的两个 Reedy 模型结构有相同上纤维化。]
*证明* 两者上纤维化均由 $T ⊠ ∂Delta[n] ∪ ∂T ⊠ Delta[n] -> T ⊠ Delta[n]$ 生成。□

由模型结构由上纤维化与纤维对象唯一决定,及推论 12.19, $"dSpaces"^("RSC")$ 也可刻画为 $"dSets"^(Delta^op)$ 上 Reedy 结构关于同伦常值对象的左 Bousfield 局部化。

#cor("12.21")[设 $X$ 为(关于 Ω Reedy 结构)Reedy 纤维树状空间。则在 $"dSpaces"^("RSC")$ 中 $X$ 有由完备树状 Segal 空间 $hat(X)$ 给出的纤维替代,使对每个 $n >= 0$, $X_n -> hat(X)_n$ 是树状集操作子等价。]
*证明* 引理 12.17 证明中已见 $"tw"(X)$ 的面映射 $d_i: X_n -> X_(n-1)$ 是平凡纤维化,故同伦常值。Reedy 纤维替代 $"tw"(X) -> Y$ 诱导 $X_n -> Y_n$ 操作子等价,故 $Y$ 也同伦常值;由推论 12.19 对应完备树状 Segal 空间。□

伴随对 $"dSets" ⇄ "dSpaces"$: $"dis"^ast(Y) = Y_0$, $"dis_!"(X)(T)_n = X(T)$(作为单纯对象恒常)。——

#thm("12.22")[伴随对 $("dis"_!, "dis"^ast)$ 是 $"dSets"$ 上操作子模型结构与完备树状 Segal 空间模型范畴 $"dSpaces"^("RSC")$ 之间的 Quillen 等价。]

#lemma("12.23")[设 $cal(E)$ 为模型范畴,$s cal(E)$ 带 Reedy 模型结构。则常值单纯对象函子 $"con": cal(E) -> s cal(E)$ 是左 Quillen 函子;若关于同伦常值对象的左 Bousfield 局部化存在,它成为 Quillen 等价。]
*证明* Reedy 结构下取值于 0 的函子 $"ev"_0$ 保纤维化与平凡纤维化,故构成 Quillen 对。对 $E$,取 Reedy 纤维替代 $"con"(E) -> hat(E)$;则 $E -> hat(E)_n$ 为弱等价,由三取二各面映射也为弱等价, $hat(E)$ 同伦常值故局部,导出单位等价。对纤维 $X$,导出余单位 $"con"(X_0) -> X$ 在 0 次为弱等价,由 $X$ 同伦常值故所有次数为弱等价。□

*例 12.24* 对 ∞-操作子 $X$,例 12.11(ii) 的树状空间 $hat(X)$ 满足 $hat(X)(T)$ 是 $"Map"(T,X)$ 的模型;因 $eta -> J$ 是操作子等价,$"Map"(J,X) -> "Map"(eta,X)$ 弱等价,故 $hat(X)$ 完备。更具体地 $hat(X)(T)_n = "dSets"(J[n] ⊗ T, X)$,可视为关于余单纯对象 $J[bullet]$ 的“几何实现–奇异复形”伴随 $|dot|_J : "dSets"^(Delta^op) ⇄ "dSets" : "Sing"_J$,由命题 10.25 为 Quillen 伴随,对引理中局部化为 Quillen 等价;且 $|dot|_J ∘ "dis"_! = "id"$,因 $"dis"_!$ 的导出为等价, $|dot|_J$ 亦然。于是 Quillen 对可写为 $"dSpaces"^("RSC") ⇄ "dSets"$。

*例 12.25* 设 $X$ 为树状 Segal 空间,若 $X(C_1) -> X(eta)$ 弱等价则 $X$ 完备。事实上,考虑使 $X(i_!N) -> X(i_!M)$ 弱等价的单纯集单态射 $M -> N$ 类;它饱和且三取二,含所有内角包含(Segal 性质)及由假设含两个包含 $Delta[0] -> Delta[1]$,故含所有单纯 anodyne 映射,特别含 $Delta[0] -> J$。

#rem("12.26")[有时用投射模型结构 $"dSpaces"^P$ 及其 Segal 局部化 $"dSpaces"^("PS")$、完备局部化 $"dSpaces"^("PSC")$ 更方便。由命题 11.25 这些局部化存在,得左 Quillen 函子与左 Quillen 等价图:
$"dSpaces"^P -> "dSpaces"^("PS") -> "dSpaces"^("PSC")$,
$"dSpaces"^R -> "dSpaces"^("RS") -> "dSpaces"^("RSC")$,
所有函子为恒等。投射纤维对象 $X$ 对 PSC 局部化局部当且仅当其 Reedy 纤维替代是完备树状 Segal 空间。]

*例 12.27* 设 $P$ 为单纯操作子且各运算空间为 Kan 复形。例 12.11 已见 $"NP"$ 是投射纤维且满足 Segal 条件。许多例子(如小 $n$-立方操作子 $E_n$ 的单纯版本、Barratt–Eccles 操作子)中 $P$ 仅一颜色且一元运算空间 $P(1)$ 可缩。此时 $"NP"(C_1) -> "NP"(eta)$ 是 $P(1) -> Delta[0]$,弱等价;对 $"NP"$ 的 Reedy 纤维替代亦然,故为完备树状 Segal 空间。因此 $"NP"$ 自身是 $"dSpaces"^("PSC")$ 中纤维对象,但未必是 $"dSpaces"^("RSC")$ 中纤维对象。

*例 12.28* 设 $P$ 为离散操作子(集合范畴),颜色集 $C$。构造离散操作子的单纯对象 $hat(P)$:单纯次数 $n$ 时, $hat(P)_n$ 的颜色集是 $P$(底层范畴)中同构串 $c: c_0 tilde(->) c_1 tilde(->) dots.c tilde(->) c_n$ 的集合。对颜色串 $c_1,...,c_k$ 与 $c$, $hat(P)_n(c_1,...,c_k;c)$ 中的运算 $alpha$ 是序列 $alpha_i in P(c_1^i,...,c_k^i;c^i)$($i=0,...,n$)且与给定同构相容。单纯结构映射如同范畴的神经, $d_i$ 删去第 $i$ 个分量,显然在颜色上满射、在运算上全忠实。对固定 $n$,树状集 $N(hat(P)_n)$ 是离散操作子的神经,因而是树状严格内 Kan 复形; $N hat(P)(partial Delta[n])$ 亦然,且 $N hat(P)(Delta[n]) -> N hat(P)(partial Delta[n])$ 是 ∞-操作子间纤维化。因 $hat(P)_n -> hat(P)_(n-1)$ 本质满且全忠实, $N hat(P)_n -> N hat(P)_(n-1)$ 是 ∞-操作子弱等价,故 $N hat(P)$ 是 $"dSpaces"^("RSC")$ 中纤维对象,即完备树状 Segal 空间。又 $"con"("NP") -> N hat(P)$ 在每个单纯次数为树状集弱等价,故是 $"dSets"^(Delta^op)$ 弱等价,从而也是 $"dSpaces"^("RSC")$ 弱等价:这给出 $"NP"$ 在 $"dSpaces"^("RSC")$ 中的显式纤维替代(或“完备化”)。直接展开定义可见 $N hat(P)_n(T) = "dSets"(J[n] ⊗ T, "NP")$,故这实为例 12.24 的特例。

= 12.3 完备弱等价

称树状空间映射 $f: X -> Y$ 为完备弱等价,若它是 $"dSpaces"^("RSC")$ 中弱等价。该模型范畴是 $"dSpaces"^R$ 左 Bousfield 局部化,也可看作 $"dSets"^(Delta^op)$ Reedy 结构的左 Bousfield 局部化。

#prop("12.29")[若映射 $f: X -> Y$ 在每个单纯次数 $n >= 0$ 上 $f_n: X_n -> Y_n$ 都是树状集操作子弱等价,则 $f$ 是完备弱等价。]

#prop("12.30")[设 $f: X -> Y$ 为完备树状 Segal 空间间映射,以下等价:(1) $f$ 是完备弱等价;(2) 对每个树 $T$, $f$ 诱导 Kan 复形弱同伦等价 $X(T) -> Y(T)$;(3) 对每个 $n >= 0$, $f$ 诱导 ∞-操作子操作子等价 $X_n -> Y_n$;(4) $f$ 诱导操作子等价 $X_0 -> Y_0$。]
*证明* 前三者等价由将 $"dSpaces"^("RSC")$ 分别视作 $"sSets"^(Omega^op)$ 与 $"dSets"^(Delta^op)$ 上 Reedy 结构的左 Bousfield 局部化所得;(4) 等价于 (3),因对完备树状 Segal 空间 $X$,各面映射 $d_i: X_n -> X_(n-1)$ 是平凡纤维化。□

定理 9.45 把 ∞-操作子间操作子等价刻画为全忠实本质满射。现对(完备)树状 Segal 空间寻找类似刻画。对 ∞-操作子 $X$,其“运算空间”是拉回 $X(x_1,...,x_n;y) -> "Map"(C_n,X)$, $Delta[0] <- "Map"(∂C_n,X)$。

#lemma("12.31")[(i) 设 $Y$ 为完备树状 Segal 空间。则对任意对象序列 $y_1,...,y_n,y in Y(eta)_0$,存在自然弱同伦等价 $Y_0(y_1,...,y_n;y) ≃ Y(y_1,...,y_n;y)$。(ii) 从而完备树状 Segal 空间间映射 $f: X -> Y$ 全忠实当且仅当 $f_0: X_0 -> Y_0$ 是 ∞-操作子间全忠实映射。]
*证明* 由命题 11.11 应用于伴随对 $("dis"_!, "dis"^ast)$。□

#rem("12.32")[由 (i),对完备树状 Segal 空间 $Y$,同伦操作子 $"ho"(Y)$ 自然同构于树状集 $Y_0$ 的同伦操作子 $tau(Y_0)$。]

本质满射性:映射 $f: X -> Y$ 间的 $f_0: X_0 -> Y_0$ 本质满,若对每个 $y in Y_0(eta)$ 存在 $x in X_0(eta)$ 及连接 $f(x)$ 到 $y$ 的“路径” $J -> Y_0$,等价地存在提升方形 $Y(J) <- Delta[0]$, $Y(eta) × Y(eta) <- (f(x),y)$。 $Y$ 的完备性蕴含 $Y(J)$ 是 Kan 复形 $Y(eta)$ 的路径对象:图中水平映射由完备性为弱等价,竖直映射由 Reedy 纤维性为纤维化;另一路径对象显然是 $Y(eta)^(Delta[1])$。

#defn("12.33")[完备树状 Segal 空间间映射 $f: X -> Y$ 本质满,若以下等价条件之一成立:(1) 对任意 $y in Y(eta)_0$,存在 $x in X(eta)_0$ 与连接 $f(x),y$ 的路径 $Delta[1] -> Y(eta)$;(2) 对任意 $y in Y(eta)_0$,存在 $x in X(eta)_0$ 与路径 $J -> Y_0$ 连接 $f(x),y$;(3) 诱导同伦操作子态射 $"ho"(X) -> "ho"(Y)$ 本质满。]

#cor("12.34")[设 $f: X -> Y$ 为完备树状 Segal 空间间映射,以下等价:(1) $f$ 是完备弱等价;(2) $f$ 是完备树状 Segal 空间间全忠实且本质满的映射;(3) $f_0: X_0 -> Y_0$ 是 ∞-操作子间全忠实且本质满的映射。]
*证明* (1)$<=>$(3) 由命题 12.30 与 ∞-操作子操作子等价的全忠实本质满刻画。 (2)$<=>$(3):由引理 12.31, $f$ 全忠实当且仅当 $f_0$ 全忠实;本质满性由定义形式 (1),(2) 等价。□

更困难(也略出人意料)的是,当 $X,Y$ 只是(未必完备的)树状 Segal 空间时 (1) 与 (2) 仍等价。无完备性时不能把 $X(x_1,...,x_n;x)$ 与树状集 $X_0$ 的相应空间认同,定义 12.33 的不同版本也不再等价;故除已引入的全忠实外,本质满性采定义 12.33 (3)。

#defn("12.35")[树状 Segal 空间映射 $f: X -> Y$ 本质满,若诱导同伦操作子态射 $"ho"(X) -> "ho"(Y)$ 本质满。]

#thm("12.36")[树状 Segal 空间映射 $f: X -> Y$ 是完备弱等价当且仅当 $f$ 全忠实且本质满。]
#rem("12.37")[此定理可解释为:完备树状 Segal 空间模型范畴 $"dSpaces"^("RSC")$ 是树状 Segal 空间模型范畴 $"dSpaces"^("RS")$ 关于全忠实本质满映射的局部化。]

树状 Segal 空间映射 $f$ 全忠实且本质满当且仅当 $f$ 全忠实且诱导同伦操作子等价;此类映射显然关于三取二封闭。定理对完备情形已成立,故只需证每个树状 Segal 空间 $X$ 有经由全忠实本质满映射的完备化(即 $"dSpaces"^("RSC")$ 中纤维替代)。由下述命题即得。

#prop("12.38")[设 $X$ 为树状 Segal 空间。则存在完备化 $u: X -> hat(X)^f$,它是全忠实映射且在对象上是双射 $X(eta)_0 tilde(->) hat(X)^f(eta)_0$。]
*证明* 如例 12.24,对每个 ∞-操作子 $X_n$ 可配完备树状 Segal 空间 $"Sing"_J(X_n)(T)_m = "dSets"(J[m] ⊗ T, X_n)$。于是 $"Sing"_J(X_bullet)$ 是树状空间中的单纯对象(双单纯树状集),令 $hat(X)_n(T) := "Sing"_J(X_n)(T)_n$ 为其对角。操作子等价 $J[n] -> J[0] = eta$ 定义树状空间映射 $X -> hat(X)$,其在单纯次数 $n$ 上为操作子等价 $X_n(-) -> "dSets"(J[n] ⊗ -, X_n)$。由命题 12.29 它是完备弱等价。取 Reedy 纤维替代 $hat(X) -> hat(X)^f$,令 $u: X -> hat(X)^f$ 为复合,则 $u$ 也是完备弱等价。此 Reedy 纤维替代由小对象论证沿命题 12.16 (a) 型映射推出构成,这些映射在“双次数” $(eta,0)$ 上是同构(不添新对象)。因 $X(eta)_0 -> hat(X)(eta)_0$ 同构,故 $X(eta)_0 -> hat(X)^f(eta)_0$ 也同构。于是只需引理 12.39、12.40。□

#lemma("12.39")[树状 Segal 空间 $hat(X)^f$ 完备。]
#lemma("12.40")[映射 $u: X -> hat(X)^f$ 全忠实。]
*证明(引理 12.39)* 固定 $n,T$,面映射 $"Sing"_J(X_n)(T) -> "Sing"_J(X_(n-1))(T)$ 是单纯集平凡纤维化:写 $∂J[m]$ 为子对象 $∂_i: J[m-1] -> J[m]$ 的并,则左边方形中的提升问题等价于右边方形中的提升问题:
$∂Delta[m] -> "Sing"_J(X_n)(T)$ 与 $Delta[m] -> "Sing"_J(X_(n-1))(T)$;
$Delta[n-1] -> X(J[m] ⊗ T)$ 与 $Delta[n] -> X(∂J[m] ⊗ T)$。
最右映射是 Kan 纤维化,因 $X$ Reedy 纤维且 $∂J[m] ⊗ T -> J[m] ⊗ T$ 是树状集正规单态射;故提升存在。由双单纯集基本性质(推论 10.27),对任意树 $T$,单纯集 $hat(X)(T)$ 弱等价于 $hat(X)_0(T)$;后者由例 12.24 在 $"dSpaces"^("RSC")$ 中局部。故 $hat(X)$ 的任意 Reedy 纤维替代都是完备树状 Segal 空间。□

*证明(引理 12.40)* 记树状集间“内部 hom”为 $"Hom"(A,Y)(T) = "dSets"(A ⊗ T,Y)$。分三步。先以等价对象替代 $hat(X)$: $"Sing"_J(X_n)(T)$ 是 $"Map"(T,X_n)$ 的模型,由例 11.16 与 11.14(b),它经平凡纤维化自然等价于映射对象 $k i^ast "Hom"(T,X_n)$;故由推论 10.27,对任意 $T$, $hat(X)(T) -> "diag"(k i^ast "Hom"(T, X_bullet))$ 是弱等价。令 $X'$ 为树状空间 $T ↦ "diag"(k i^ast "Hom"(T, X_bullet))$ 的 Reedy 纤维替代。只需证 $X' -> X'$ 即 $u$ 全忠实。该树状空间也是双单纯树状集 $"Hom"(Delta[bullet], X_bullet)$ 的对角之子对象:记 $X^([m])$ 为 $n$-单形由 $X^([m])(T)_n = (k i^ast "Hom"(T, X_n))_m$ 描述的树状空间,则 $X'$ 是 $(X^([bullet])_bullet)$ 对角的 Reedy 纤维替代。由定理 6.51(“等价逐点决定”),可把 $X^([m])(T)_n$ 的元素看作映射 $xi: Delta[m] ⊗ T -> X_n$,使对 $T$ 的每条边 $e$,限制 $xi_e: Delta[m] -> X_n$ 把 $Delta[m]$ 的每条边送到 $X_n$ 中的等价。

第二步把问题化归为“常值路径映射” $X' -> X^([1])$ 全忠实。若如此,则到 $m$ 重拉回 $X^([1]) ×_(X') dots.c ×_(X') X^([1])$ 的迭代映射也全忠实;而由 $Delta[m]$ 的“区间” $(i,i+1)$ 的包含诱导的 $X^([m]) -> X^([1]) ×_(X') dots.c ×_(X') X^([1])$ 由 Segal 条件为平凡纤维化,故 $X' -> X^([m])$ 也全忠实。对所有 $m$ 成立,由推论 10.27 立得 $X' -> "diag"(X^([bullet])_bullet) tilde(->) X'$ 全忠实。

第三步固定 $X'$ 的对象序列 $x_1,...,x_k,x$。 $X'(x_1,...,x_k;x)$ 是拉回 $X'(x_1,...,x_k;x) -> X'(C_k)$, $Delta[0] <- X'(∂C_k)$。考虑 $X^([1])$ 的类似拉回及方形 $X^([1])(x_1,...,x_k;x) -> X^([1])(C_k)$, $Delta[0] <- X^([1])(∂C_k)$;右方形 $X^([1])(C_k) -> X'(C_k ⊗ C_1)$, $X^([1])(∂C_k) -> X'(∂C_k ⊗ C_1)$ 也是拉回(因等价逐点决定)。若外矩形
$X'(x_1,...,x_k;x) -> X^([1])(x_1,...,x_k;x)$,
$X'(C_k ⊗ C_1) <- Delta[0]$,
$Delta[0] <- X'(∂C_k ⊗ C_1)$
为同伦拉回,则左方形为同伦拉回,从而 $X'(x_1,...,x_k;x) -> X^([1])(x_1,...,x_k;x)$ 弱等价,得证。

现 $C_k ⊗ C_1$ 是两个洗牌 $G,H$ 之并,其交(即某 $k$-冠 $C_k$)记为 $F$,故 $X(C_k ⊗ C_1) = X(G) ×_(X(F)) X(H)$。Segal 条件给出同伦等价 $X(H) ≃ X(C_1) ×_(X(eta)) X(C_k)$,$X(G) ≃ X(C_k) ×_(X(eta)^k) X(C_1)^k$。沿取 $x_1,...,x_k,x$ 的 $Delta[0]$ 映射拉回得同伦拉回方形:
$X(x_1,...,x_k;x) -> X(H)$, $Delta[0] <- X(C_1) ×_(X(eta)) X(∂C_k)$;
$X(x_1,...,x_k;x) -> X(G)$, $Delta[0] <- X(∂C_k) ×_(X(eta)^k) X(C_1)^k$。
结合 $X(C_1) ×_(X(eta)) X(∂C_k) ×_(X(∂C_k)) X(∂C_k) ×_(X(eta)^k) X(C_1)^k = X(∂C_k ⊗ C_1)$ 得方形
$X(x_1,...,x_k;x) -> X(G) ×_(X(F)) X(H)$,
$Delta[0] <- X(∂C_k ⊗ C_1)$
为同伦拉回,即上述外矩形。故 $X' -> X^([1])$ 全忠实。□

= 12.4 树状空间的张量积

本节证明树状空间张量积与新模型结构相容,从而是导出函子并在同伦范畴 $"Ho"("dSpaces"^("RSC"))$ 上定义对称幺半结构;由定理 12.22 此范畴等价于操作子模型结构的 $"Ho"("dSets")$,故后者也继承对称幺半结构。这可改进此前“张量积在开树状集同伦范畴上良定对称幺半结构”的结论。

对可表树状空间 $S ⊠ Delta[m]$ 与 $T ⊠ Delta[n]$,张量积为 $(S ⊠ Delta[m]) ⊗ (T ⊠ Delta[n]) = (S ⊗ T) ⊠ (Delta[m] × Delta[n])$,且张量积对每个变元保余极限。对模型范畴 $cal(C), cal(D), cal(E)$,称函子 $F: cal(C) × cal(D) -> cal(E)$ 为左 Quillen 双函子,若它对每个变元保余极限且对上纤维化 $i: K -> L$ 与 $j: M -> N$,推出-积 $F(K,N) ⨿_(F(K,M)) F(L,M) -> F(L,N)$ 是上纤维化,并在 $i$ 或 $j$ 平凡时平凡。

#thm("12.41")[树状空间张量积定义 Quillen 双函子 $"dSpaces"^("PSC") × "dSpaces"^("PSC") -> "dSpaces"^("RSC")$。]
注意定义域用完备树状 Segal 空间的投射结构,目标用 Reedy 版本;同伦范畴层面无关紧要。

#cor("12.42")[树状空间张量积在同伦范畴 $"Ho"("dSpaces"^("RSC"))$ 上定义对称幺半结构。]

#lemma("12.43")[树状空间张量积定义左 Quillen 双函子 $"dSpaces"^P × "dSpaces"^P -> "dSpaces"^R$。]
*证明* 投射结构生成(平凡)上纤维化为 $T ⊠ M -> T ⊠ N$。另一 $S ⊠ K -> S ⊠ L$,推出-积为 $(S ⊗ T) ⊠ (K × N ∪_(K × M) L × M) -> (S ⊗ T) ⊠ (L × N)$,它是 Reedy 上纤维化(因 $S ⊗ T$ 正规从而 Reedy 余纤维),且在 $K -> L$ 或 $M -> N$ 为弱等价时为弱等价。□

#rem("12.44")[上述证明说明目标为何须用 Reedy 结构:一般 $S ⊗ T$ 不可表,无理由为投射余纤维树状空间。定义域用投射结构仍必要,因它使生成上纤维化族足够小。]

张量积与 Segal 及完备性局部化的交互仍需 6.3 节洗牌组合。对树 $S,T$,其洗牌集有偏序,极小元是把 $S$ 的副本嫁接到 $T$ 顶部所得,极大元是把 $T$ 的副本嫁接到 $S$ 顶部所得;偏序由将 $S$ 的顶点“向下洗牌”通过 $T$ 的顶点定义。

#lemma("12.45")[树状空间张量积与 Segal 条件相容,即定义左 Quillen 双函子 $"dSpaces"^("PS") × "dSpaces"^("PS") -> "dSpaces"^("RS")$。]
*证明* 由引理 12.7, $"dSpaces"^("PS")$ 可看作 $"dSpaces"^P$ 关于“嫁接映射” $(S ∪_e R) ⊠ Delta[n] ∪ (S ∘_e R) ⊠ ∂Delta[n] -> (S ∘_e R) ⊠ Delta[n]$($S,R$ 为树, $e$ 为 $S$ 的叶同时为 $R$ 的根, $n >= 0$)的局部化。由引理 12.43,只需证此映射与生成上纤维化 $T ⊠ M -> T ⊠ N$ 的推出-积是 $"dSpaces"^("RS")$ 中弱等价。该推出-积形如 $X ⊠ V ∪_(X ⊠ U) Y ⊠ U -> Y ⊠ V$,其中 $X = (S ∪_e R) ⊗ T$, $Y = (S ∘_e R) ⊗ T$, $U -> V$ 为 $∂Delta[n] × N ∪_(∂Delta[n] × M) Delta[n] × M -> Delta[n] × N$。只需证 $(S ∪_e R) ⊗ T -> (S ∘_e R) ⊗ T$ 是树状集内 anodyne 映射。

先注意它是正规单态射:余定义域正规,且方形 ${e} ⊗ T -> R ⊗ T$, $S ⊗ T -> (S ∘_e R) ⊗ T$ 易见为拉回,故视 $(S ∪_e R) ⊗ T$ 为 $(S ∘_e R) ⊗ T$ 子对象(此处比引理 6.24 更简单且更一般)。记 $v_e$ 为 $R$ 的根顶点(也是 $S ∘_e R$ 中边 $e$ 的顶顶点)。 $(S ∘_e R) ⊗ T$ 的任意洗牌 $Q$ 有一个或多个形如 $v_e ⊗ t$($t$ 为 $T$ 的边)的顶点,称其出边 $e ⊗ t$ 为特殊边。现对 $(S ∘_e R) ⊗ T$ 的洗牌按与上述洗牌偏序相容的顺序逐个添加,得过滤 $(S ∪_e R) ⊗ T =: A_0 subset.eq A_1 subset.eq A_2 subset.eq dots.c$, $union_i A_i = (S ∘_e R) ⊗ T$。若 $A_(i+1)$ 由 $A_i$ 添加某洗牌 $Q$ 得到,再按包含偏序逐个添加 $Q$ 的所有外面 $P$(可能高余维)得进一步过滤 $A_i =: A_i^0 subset.eq A_i^1 subset.eq dots.c$。考虑一步 $A_i^j subset.eq A_i^(j+1)$ 添加外面 $P$。记 $I(P)$ 为 $P$ 的内边集, $Sigma_P subset.eq I(P)$ 为特殊边 $e ⊗ t$ 子集;$Sigma_P$ 非空可不失一般性(否则 $P$ 完全包含于 $S ⊗ T$ 或 $R ⊗ T$,该包含为恒等)。令 $J(P) = I(P) - Sigma_P$;对 $H subset.eq J(P)$,记 $P_H$ 为 $P$ 收缩 $J(P) - H$ 中所有边所得。按子集包含偏序把 $P_H$ 逐个添加到 $A_i^j$ 得过滤 $A_i^j =: A_i^(j,0) subset.eq A_i^(j,1) subset.eq dots.c$, $union_k A_i^(j,k) = A_i^j ∪ P = A_i^(j+1)$。断言每个 $A_i^(j,k) subset.eq A_i^(j,k+1)$(添加某 $P_H$)内 anodyne:若 $P_H$ 尚未含于 $A_i^(j,k)$,则 (1) $P_H$ 的任意外面由对 $P$ 大小的归纳含于 $A_i^j$;(2) 收缩 $J(P)$ 中边的任意内面由对 $H$ 大小的归纳含于 $A_i^(j,k)$;(3) 收缩 $Sigma_P$ 中特殊边(或多条)的任意内面 $F$ 不能含于 $A_i^(j,k)$:若 $F$ 在 $A^0$ 则 $P_H$ 已在 $A^0$,且 $F$ 不能经更早洗牌 $P'$ 分解(收缩特殊边只会在 $v_e$ 被进一步向下洗牌的洗牌中产生重叠)。由引理 6.22,该包含是内 anodyne 映射 $Lambda^(Sigma_P)[P_H] -> P_H$ 的推出。□

*证明(定理 12.41)* 由引理 12.45,只剩证张量积尊重完备性局部化。只需证映射 $J ⊠ ∂Delta[n] ∪ {0} ⊠ Delta[n] -> J ⊠ Delta[n]$ 与生成投射上纤维化 $T ⊠ M -> T ⊠ N$ 的推出-积在 $"dSpaces"^("RSC")$ 中弱等价。该推出-积可改写为 $X ⊠ V ∪_(X ⊠ U) Y ⊠ U -> Y ⊠ V$, $X = {0} ⊗ T$, $Y = J ⊗ T$;只需证 ${0} × T -> J ⊗ T$ 是 $"dSets"$ 操作子模型结构中平凡上纤维化,由命题 9.28 即得。□

*证明(推论 12.42)* 由定理 12.41 张量积在同伦范畴上良定;验证对称幺半结构还需结合性。结合映射 $(X ⊗ Y) ⊗ Z -> X ⊗ Y ⊗ Z$ 在 $X,Y,Z$ 为 $"dSpaces"^("PSC")$ 余纤维对象时为弱等价(参注 9.48)。由通常骨架归纳只需对树 $T_1,T_2,T_3$ 表示的树状集验证;因 $"Sp"[T] -> T$ 平凡上纤维化,可进一步化归冠情形;该情形结合映射为内 anodyne 已在命题 6.32 显式验证。□

= 12.5 闭树状空间

对许多(单纯或拓扑)操作子 $P$,零元运算空间 $P(0)$ 可缩甚至单点(如小 $n$-立方操作子 $E_n$)。本节研究计入此条件的理论变体;证明零元运算空间均可缩的树状 Segal 空间可弱等价替换为这些空间为单点的,且此 ∞-操作子同伦理论可由闭树范畴 $overline(Omega)$ 上的预层呈示。

#defn("12.46")[闭树状空间范畴是闭树范畴上的单纯预层范畴:$"cdSpaces" := "sSets"^(overline(Omega)^("op"))$。]
#defn("12.47")[树状空间 $X$ 弱闭,若对每个树 $T in Omega$ 及其闭包 $overline(T) subset.eq T$,限制 $X(T) -> X(overline(T))$ 弱等价。]
#rem("12.48")[弱闭在投射或 Reedy 弱等价下不变;故任何弱闭 $X$ 有仍弱闭的 Reedy 纤维替代 $Y$,且对这样的 $Y$, $Y(T) -> Y(overline(T))$ 是平凡纤维化。]

#prop("12.49")[设 $X$ 为树状 Segal 空间,以下等价:(1) $X$ 弱闭;(2) 对树 $T$ 中每个零元顶点 $v$,映射 $X(T) -> X(∂_v T)$ 是平凡纤维化;(3) $X(eta) -> X(overline(eta))$ 是平凡纤维化。]
*证明* (3) 是 (2) 取 $T = eta$ 的特例;(1) 由对 $T - overline(T)$ 的零元顶点反复应用 (2) 得到;(2) 由注意到 $X(T) -> X(∂_v T) ×_(X(overline(eta))) X(overline(T))$ 由 Segal 条件为弱等价而由 (3) 得到。□

由命题,弱闭树状 Segal 空间是 $"dSpaces"^("RS")$ 关于 $eta -> overline(eta)$ 的左 Bousfield 局部化的纤维对象,记局部化为 $"dSpaces"^("RS", "wcl")$;类似记 $"dSpaces"^("RSC")$, $"dSpaces"^("PS")$, $"dSpaces"^("PSC")$ 的类似局部化。注意 $eta -> overline(eta)$ 是 Reedy 上纤维化但非投射上纤维化。

闭树与一般树范畴间有伴随对 $Omega ⇄ overline(Omega)$(包含与闭包 $overline(T) = "cl"(T)$),诱导单纯预层的伴随对:
$"cdSpaces" ⇄ "dSpaces"$ ($"incl"_!, "cl"_!$ 与 $"incl"^ast$, $"cl"^ast$),
满足 $"cl"_! "incl"_! = "id"$, $"cl"^ast = "incl"_!$。 $"incl"_!$ 全忠实,把 $"cdSpaces"$ 嵌入为全子范畴,其本质像恰为使 $X(T) -> X(overline(T))$ 为同构的树状空间。这些伴随对关于投射结构是 Quillen 对。 $"cdSpaces"$ 也带 Reedy 结构,生成上纤维化为 $∂_"cl" T ⊠ Delta[n] ∪ overline(T) ⊠ ∂Delta[n] -> overline(T) ⊠ Delta[n]$($overline(T)$ 为闭树, $∂_"cl" T$ 为其所有闭面之并——内面加上根面若存在)。这些映射在 $"dSpaces"$ 中也是 Reedy 上纤维化,易证 $"incl"_!$ 关于 Reedy 结构也是左 Quillen;但 $"cl"_!$ 不然(它不保正规单态射)。

对闭树 $T$,其内部顶点对应的闭冠之并构成闭脊 $"Sp"_"cl"[T] = union_v C_v -> overline(T)$。投射与 Reedy 范畴 $"cdSpaces"^P$、$"cdSpaces"^R$ 关于闭脊包含局部化得 $"cdSpaces"^("PS")$、$"cdSpaces"^("RS")$;后者的纤维对象称闭树状 Segal 空间。

#prop("12.50")[函子 $"incl"_!$, $"cl"_!$ 定义左 Quillen 函子 $"incl"_!: "cdSpaces"^("PS") -> "dSpaces"^("PS")$,$"incl"_!: "cdSpaces"^("RS") -> "dSpaces"^("RS")$,$"cl"_!: "dSpaces"^("PS") -> "cdSpaces"^("PS")$。]
*证明* 关于投射与 Reedy 结构已见为左 Quillen;只需证它们把局部化映射送到弱等价。对 $"incl"_!$,须证闭脊包含 $"Sp"_"cl"[T] -> overline(T)$ 在 $"dSpaces"^("RS")$ 中平凡上纤维化;对 $T$ 大小归纳由闭冠到闭树的嫁接性质即得:把 $T$ 的零元顶点 $v$ 所附边 $e$ 与闭冠 $C_k$ 根边认同,嫁接到 $∂_v T$ 得新树 $T'$,则闭脊包含分解为 $"Sp"_"cl"[T'] -> T ∪_eta C_k -> T'$;首映射是归纳假设的推出故平凡上纤维化,次映射位于方形 $(∂_v T ∪_eta eta) ∪_eta C_k -> ∂_v T ∪_eta C_k$, $T ∪_eta C_k -> T'$,竖映射内 anodyne,故下映射平凡上纤维化。

对 $"cl"_!$ 略复杂(需用投射结构):对树 $S$ 的叶 $e$ 与闭冠 $C_k$,证导出 $"L cl"_!$ 把 $S ∪_e C_k -> S$ 送到 $"cdSpaces"^("PS")$(等价地 $"cdSpaces"^("RS")$)中弱等价。由 $eta ⊠ ∂Delta[1] -> S ⨿ C_k$(上映射取 $S$ 中边 $e$ 与 $C_k$ 根)与 $eta ⊠ Delta[1]$ 的推出 A 是 $S ∪_e C_k$ 的投射余纤维替代; $"cl"_!(A)$ 即同一描述的推出 $A'$。 $A'$ 是 $S ∪_eta C_k$ 的投射余纤维替代,而 $S ∪_eta C_k -> S'$ 由引理 12.7 的闭类比是 $"dSpaces"^("RS")$ 弱等价。□

#thm("12.51")[(a) 左 Quillen 函子 $"incl"_!: "cdSpaces"^("RS") -> "dSpaces"^("RS")$ 与局部化 $"dSpaces"^("RS") -> "dSpaces"^("RS", "wcl")$ 的复合是 Quillen 等价;(b) 左 Quillen 函子 $"cl"_!: "dSpaces"^("PS") -> "cdSpaces"^("PS")$ 诱导 Quillen 等价 $"dSpaces"^("PS", "wcl") -> "cdSpaces"^("PS")$。]
*证明* Reedy 结构与投射结构 Quillen 等价,两论断可同时借图
$"cdSpaces"^("PS") -> "dSpaces"^("PS") -> "dSpaces"^("PS", "wcl")$,
$"cdSpaces"^("PS") -> "dSpaces"^("PS") -> "dSpaces"^("PS", "wcl")$
(映射 $"incl"_!, "f"_!, "id"_!, "cl"_!, "g"_!$)证明。 $f_!$ 为 $"id"_! "incl"_!$; $"cl"_!$ 把局部化映射 $eta -> overline(eta)$ 送到同构,故经左 Quillen 函子 $g_!$ 分解; $g_! f_! = "id"$,且对 $X$ 与 $T$,$g^ast f^ast X(T) = X(overline(T))$, 自然映射 $g^ast f^ast(X) -> X$(实为 $( "incl"_!, "incl"^ast )$ 的余单位)在 $X$ 为 $"dSpaces"^("PS", "wcl")$ 中局部对象时为弱等价。□

#cor("12.52")[每个弱闭树状 Segal 空间弱等价于某个使 $X(T) -> X(overline(T))$ 对每个 $T$ 为同构的树状 Segal 空间 $X$。]
*证明* 由定理及此类 $X$ 恰为 $"incl"_! = "cl"^ast$ 本质像中的对象。□

由注 4.14,树状集张量积限制到闭树状集, $"cl"_!$ 尊重张量积。逐次数定义闭树上的单纯预层张量积,得 $"cdSpaces"$ 上张量积, $"incl"_!$, $"cl"_!$ 仍幺半:$"cl"_!(X ⊗ Y) ≅ "cl"_!(X) ⊗ "cl"_!(Y)$,$"incl"_!(X ⊗ Y) ≅ "incl"_!(X) ⊗ "incl"_!(Y)$。但 $"incl"_!$ 不保单位($"cdSpaces"$ 中单位为 $overline(eta)$, $"dSpaces"$ 中为 $eta$)。由命题 4.26,张量积在闭树状集上行为优于一般情形:对闭树状集正规单态射 $A -> B$ 与 $C -> D$,推出-积 $A ⊗ D ∪_(B ⊗ C) B ⊗ D$ 仍为正规单态射。故 $"cdSpaces"^("RS")$ 行为很像对称幺半模型范畴,唯一缺陷是结合映射对余纤维对象只是平凡上纤维化而非同构。

#thm("12.53")[闭树状空间张量积满足:(a) 若 $A -> B$、$C -> D$ 为正规单态射则 $A ⊗ D ∪_(B ⊗ C) B ⊗ D$ 亦然;若其中之一还是弱等价,则它是弱等价。(b) 对正规闭树状空间 $A_1,...,A_n$,结合映射 $A_1 ⊗ dots.c ⊗ (A_i ⊗ dots.c ⊗ A_j) ⊗ dots.c ⊗ A_n -> A_1 ⊗ dots.c ⊗ A_n$ 是 $"cdSpaces"^("RS")$ 中平凡上纤维化。]

= 12.6 约化树状空间

上节考虑零元运算空间 $X(-;x)$ 对每个颜色 $x$ 可缩的 ∞-操作子,并以闭树上的单纯预层呈示。本节进一步要求一元运算可逆,将它们与闭树范畴 $overline(Omega)$ 的满子范畴 $overline(Omega)^"red"$(闭且无一元顶点的树,称约化闭树)上的单纯预层联系。

#defn("12.54")[约化树状空间范畴是约化闭树范畴上的单纯预层范畴:$"rcdSpaces" := "sSets"^((overline(Omega)^"red")^("op"))$。]
#defn("12.55")[树状空间 $X$ 弱约化,若它弱闭且对 Ω 中每个退化 $sigma: T -> S$,映射 $sigma^ast: X(S) -> X(T)$ 弱等价。]
#rem("12.56")[对(无色)操作子术语更严格:单纯或拓扑操作子 $P$ 称约化(弱约化),若 $P(0)$ 与 $P(1)$ 为单点(弱可缩)。如 $E_n$ 弱约化。]
#rem("12.57")[弱约化在弱等价下不变。]

范畴 $"rcdSpaces"$ 在若干方面更简单: $overline(Omega)^"red"$ 组合更简单;且对弱约化树状空间,完备性冗余,在此理论中不起作用。

#prop("12.58")[设 $X$ 为弱闭树状 Segal 空间,以下等价:(1) $X$ 弱约化;(2) 由退化 $C_1 -> overline(eta)$ 给出的 $X(overline(eta)) -> X(C_1)$ 是弱等价;(3) 对 Ω 中每个从树 $T$ 到无一元顶点树 $S$ 的满射 $T -> S$, $X(S) -> X(T)$ 弱等价。]
*证明* (3) 中映射是退化复合,故由 (1) 得 (3);(2) 是 (3) 与 (1) 的特例;只需证 (2)$=>$(1)。设 $sigma_v: T -> S$ 删去 $T$ 的一元顶点 $v$ 的退化,写 $T = T_1 ∘ C_v ∘ T_2$($C_v$ 为顶点 $v$ 的一元冠)。由 Segal 条件,图中水平映射 $X(S) -> X(T_1) ×_(X(eta)) X(T_2)$ 与 $X(T) -> X(T_1) ×_(X(eta)) X(C_1) ×_(X(eta)) X(T_2)$ 为弱等价;右映射是弱等价 $X(eta) -> X(C_1)$ 沿投影 $X(T_1) ×_(X(eta)) X(C_1) ×_(X(eta)) X(T_2) -> X(C_1)$ 的拉回,由 $X$ Reedy 纤维该投影为纤维化,故拉回也弱等价。□

由命题,弱约化树状 Segal 空间是 $"dSpaces"^("RS", "wcl")$ 关于 $C_1 -> overline(eta)$ 的左 Bousfield 局部化的纤维对象,记 $"dSpaces"^("RS", "wred")$。它事实上也是完备树状 Segal 空间模型范畴的局部化:

#prop("12.59")[每个弱约化树状 Segal 空间完备。]
*证明* 考虑使 $X(i_!N) -> X(i_!M)$ 为平凡纤维化的单纯集单态射 $M -> N$ 类;它由 Segal 含内 anodyne,由命题含两个包含 $Delta[0] -> Delta[1]$,饱和故含所有 anodyne 映射,特别含 $Delta[0] -> J$;故 $X(J) -> X(eta)$ 平凡纤维化, $X$ 完备。□

$Omega^"red"$ 从 Ω 继承 Reedy 结构, $"rcdSpaces"$ 有投射与 Reedy 结构,并可关于闭脊包含局部化得方形 $"rcdSpaces"^P -> "rcdSpaces"^R$、$"rcdSpaces"^("PS") -> "rcdSpaces"^("RS")$ 且横向 Quillen 等价。包含函子 $"incl": overline(Omega)^"red" -> overline(Omega)$ 有左伴随 $"red": overline(Omega) -> overline(Omega)^"red"$,把闭树 $T$ 送到约化 $"red"(T)$,单位 $T -> "incl"("red"(T))$ 是收缩所有一元顶点的最大退化。这些函子诱导投射结构的 Quillen 对:
$"rcdSpaces"^P ⇄ "cdSpaces"^P$($"incl"_!, "incl"^ast$),
$"cdSpaces"^P ⇄ "rcdSpaces"^P$($"red"_!, "red"^ast$),
且 $"red"_! "incl"_! = "id"$; $"incl"_!$ 显然保 Reedy 上纤维化(事实上保闭树的闭边界),故也诱导 Quillen 对 $"rcdSpaces"^R ⇄ "cdSpaces"^R$。

#thm("12.60")[上述 Quillen 对经过 Segal 条件局部化,并诱导 Quillen 等价 $"rcdSpaces"^("RS") ⇄ "cdSpaces"^("RS", "wred")$ 与 $"cdSpaces"^("PS", "wred") ⇄ "rcdSpaces"^("PS")$。]
*证明* 先验证与 Segal 条件局部化相容。 $"incl"_!$ 显然保闭脊,故给左 Quillen 函子 $"incl"_!: "rcdSpaces"^("RS") -> "cdSpaces"^("RS")$。为证 $"red"_!$ 同理给出 $"cdSpaces"^("PS") -> "rcdSpaces"^("PS")$,如命题 12.50 考虑投射余纤维替代;归纳只需证对闭树 $T$ 及把零元顶点 $v$ 换成闭冠 $C_n$ 所得嫁接 $T' = T ∘_eta C_n$,$"L red"_!$ 把 $T ∪_eta C_n -> T'$ 送到 $"rcdSpaces"^("PS")$ 弱等价。取 $A -> T ∪_eta C_n$ 的投射余纤维替代为 $eta ⊠ ∂Delta[1] -> T ⨿ C_n$, $eta ⊠ Delta[1] -> B$ 的推出。若 $n = 1$, $"red"_!$ 把它送到推出 $eta ⨿ eta -> "red"_! T ⨿ eta$, $eta ⊠ Delta[1] -> B'$; $B'$ 还位于方形 $eta -> "red"_! T$,$eta ⊠ Delta[1] -> B'$(同构标记),而 $"red"_!(T') = "red"_!(T)$,故 $B' -> "red"_!(T')$ 弱等价。若 $n > 1$,$"red"_!(B)$ 为推出 $eta ⊠ ∂Delta[1] -> "red"_! T ⨿ C_n$, $eta ⊠ Delta[1] -> B''$。 $B''$ 恰定义 $"red"_!(T')$ 的投射余纤维替代; $B'' -> "red"_!(T')$ 弱等价。考虑图
$"rcdSpaces"^("PS") -> "cdSpaces"^("PS") -> "cdSpaces"^("PS", "wred")$,
$"rcdSpaces"^("PS") -> "cdSpaces"^("PS") -> "cdSpaces"^("PS", "wred")$
(映射 $"incl"_!, "f"_!, "id"_!, "red"_!, "g"_!$)。 $"red"_!$ 把局部化映射 $C_1 -> overline(eta)$ 送到同构,故经左 Quillen 函子 $g_!$ 分解; $"red"_! "incl"_! = "id"$,且对 $X in "cdSpaces"$ 与闭树 $T$,$"incl"_! "incl"^ast (X)(T) = "red"^ast "incl"^ast (X)(T) = X("red"(T))$;对局部 $X$,余单位 $"incl"_! "incl"^ast (X) -> X$ 由定义为弱等价。故 $"L f"_!$ 与 $"L g"_!$ 互为准逆。□

#cor("12.61")[伴随对 $"rcdSpaces"^("RS") ⇄ "dSpaces"^("RS", "wred")$ 与 $"dSpaces"^("PS", "wred") ⇄ "rcdSpaces"^("PS")$ 是 Quillen 等价。]

上述所有陈述对开树状空间有显然变体:记 $Omega°_"red"$ 为无一元顶点的开树范畴,定义约化开树状空间范畴 $"rodSpaces" := "sSets"^((Omega°_"red")^("op"))$;开树状空间 $X in "odSpaces"$ 称弱约化,若每个 Ω 中退化 $sigma: T -> S$ 的 $sigma^ast: X(S) -> X(T)$ 弱等价。

#thm("12.62")[伴随对 $"rodSpaces"^("RS") ⇄ "odSpaces"^("RS", "wred")$ 与 $"odSpaces"^("PS", "wred") ⇄ "rodSpaces"^("PS")$ 是 Quillen 等价。]

= 12.7 单纯空间

本节总结当限制到单纯(而非树状)空间时结果如何特化,本质得到 Rezk 完备 Segal 空间理论(作为高阶范畴论模型)。定理 12.66 表明带完备 Segal 空间纤维对象的单纯空间模型范畴与带 Joyal 模型结构的单纯集范畴 Quillen 等价;即完备 Segal 空间同伦理论与 ∞-范畴同伦理论等价。

切片 $"dSets"\/eta ≃ "sSets"$;把 $eta$ 视作离散树状空间得范畴等价 $"dSpaces"\/eta ≃ "sSpaces"$,右边即双单纯集范畴。但保留两个单纯方向(范畴方向与空间方向)很重要:本节模型结构不对称对待两坐标。本节结果虽由前述一般树状空间结果平凡特化得到,仍为便利收集于此。

以下视 $"sSpaces"$ 的对象为函子 $X: Delta^op -> "sSets"$。

#defn("12.63")[单纯空间 $X$ 满足 Segal 条件,若对每个 $n >= 2$,映射 $X(Delta[n]) -> "Map"("Sp"[n], X)$ 是弱同伦等价。Segal 空间是满足 Segal 条件的 Reedy 纤维单纯空间。]

等价地, $X(Delta[n])$ 等价于 $X(Delta[0,1]),...,X(Delta[n-1,n])$ 的迭代同伦拉回,此为文献中常见形式。由引理 12.7,Segal 条件有如下重述:对 $n >= 2$ 与 $0 < k < n$,记 $Delta[0,k]$、$Delta[k,n]$ 为 $Delta[n]$ 中顶点 $0,...,k$ 与 $k,...,n$ 张成的子单纯形。

#lemma("12.64")[单纯空间 $X$ 满足 Segal 条件,若对任意 $n >= 2$ 与 $0 < k < n$,方形 $X(Delta[n]) -> X(Delta[0,k])$, $X(Delta[k,n]) -> X(Delta[0])$(映射 $k^ast$)为同伦拉回。]

#defn("12.65")[单纯空间 $X$ 完备,若单纯集映射 $J -> Delta[0]$ 诱导弱同伦等价 $"Map"(Delta[0], X) -> "Map"(J,X)$。]
记 $"sSpaces"^("RSC")$ 为单纯空间范畴带 Reedy 结构的左 Bousfield 局部化,其纤维对象为完备 Segal 空间。

伴随对 $"sSets" ⇄ "sSpaces"$: $"dis"^ast(X) = X_0$, $"dis"_!$ 把单纯集对应到离散单纯空间。

#thm("12.66")[伴随对 $("dis"_!, "dis"^ast)$ 是 $"sSets"$ 上 Joyal 模型结构与完备 Segal 空间模型范畴 $"sSpaces"^("RSC")$ 之间的 Quillen 等价。]

#thm("12.67")[单纯 Segal 空间映射 $f: X -> Y$ 是完备弱等价当且仅当 $f$ 全忠实且本质满。]

*例 12.68* 若 $cal(C)$ 为小范畴,其神经 $N cal(C)$ 是 ∞-范畴。如例 12.24,有相伴单纯空间 $hat(N cal(C))$: $hat(N cal(C))([n])_bullet = "sSets"(J[bullet] × Delta[n], N cal(C))$,右边也可写 $"sSets"(J[bullet], N(cal(C)^([n])))$. 对范畴 $cal(D)$,记 $"iso"(cal(D))$ 为其中最大群胚(丢弃所有非同构态射),则 $hat(N cal(C))([n]) = N "iso"(cal(C)^([n]))$;右边是群胚神经从而是 Kan 复形,且由例 12.24 是完备 Segal 空间。此空间常称 $cal(C)$ 的分类图。

*例 12.69* 上例可推广:设 $cal(C)$ 为小范畴,$cal(W)$ 为子范畴(扮演“弱等价”),若自然变换 $alpha$ 在函子 $F,G: [n] -> cal(C)$ 间每个分量 $alpha_c: F(c) -> G(c)$ 属于 $cal(W)$ 则称 $alpha$ 为弱等价。记 $cal(W)(cal(C)^([n]))$ 为 $cal(C)^([n])$ 中由弱等价态射组成的子范畴,定义单纯空间 $N(cal(C), cal(W))([n]) = N cal(W)(cal(C)^([n]))$。取 $cal(W) = "iso"(cal(C))$ 即上例 $N(cal(C), "iso"(cal(C))) = hat(N cal(C))$。一般 $N(cal(C), cal(W))$ 未必完备 Segal;但若 $cal(E)$ 为模型范畴且 $cal(W)$ 为其弱等价类,则 $N(cal(E), cal(W))$ 的任意 Reedy 纤维替代都是完备 Segal 空间,且对 $cal(E)$ 的对象 $x,y$,映射空间 $op("Map")_E (x,y)$ 与 $op("N")(cal(E),cal(W))(x,y)$(定义 12.12 之上定义)弱等价(见 [129])。

*历史注记* 本章大部分材料改写自论文 [40,41],所有结果都特化为此前证明的单纯空间类似结果。完备 Segal 单纯空间理论由 Rezk [129] 引入,他亦证明了 Segal 空间间完备弱等价刻画的单纯版本(定理 12.36)。完备 Segal 空间与单纯集 Joyal 模型结构的等价由 Joyal–Tierney [94] 证明。

本章依 Creative Commons Attribution 4.0 International License (http://creativecommons.org/licenses/by/4.0/) 授权,允许在适当署名、提供许可链接并说明是否修改的前提下以任何媒介或格式共享、改编、分发与复制。
